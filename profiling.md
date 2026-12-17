# Задача: Инструментация и профилирование OpenCL-приложения

Цель: добавить профилирование **всех** OpenCL-кернелов алгоритма mxm-opencl в spla (включая вложенные: сортировка, scan, fill, биннинг и т.д.), операций с памятью и хост-части, прогнать бенчмарк и сгенерировать отчеты. Нужно увидеть, где именно mxm тормозит.

Запуск: 5 полуколец × 7 графов (см. бенчмарк файлы). Прогрев: 5 итераций, замер: 10 итераций. Все делается в `bench/` (примеры там же). Все параметры задаются через CLI: `--warmup 5 --iters 10 --graph <name> --semiring <name>`.

**Скрипт ты не запускаешь.** Только пишешь код и сообщаешь пользователю команды сборки и запуска, чтобы он выполнил их сам.

## 1. Правила изоляции кода
- Всю логику профилирования оборачивай в `#ifdef OCL_PROFILE` (или header-only класс `OclProfiler`), чтобы в release-сборке не было оверхеда.
- Не меняй математику, логику кернелов и порядок зависимостей между событиями.

## 2. Настройка командных очередей
Найди все вызовы создания очередей и включи флаг профилирования:
- OpenCL 1.2: `clCreateCommandQueue(ctx, dev, properties | CL_QUEUE_PROFILING_ENABLE, &err)`
- OpenCL 2.0+: добавь `CL_QUEUE_PROFILING_ENABLE` в массив `cl_queue_properties` для `clCreateCommandQueueWithProperties`.
- Записать в мету: сколько очередей используется, in-order или out-of-order.

## 3. Сбор событий (КРИТИЧНО: без искажения таймингов)

### 3.1 Единая точка входа
- Все `clEnqueue*` внутри spla (включая вспомогательные: сортировка, scan, fill, reduce, биннинг) пропустить через одну обертку `ocl_enqueue(name, ...)`. Профилировщик должен видеть любой кернел, а не только верхнеуровневые.
- Найти grep'ом все прямые вызовы `clEnqueue*` и убедиться, что ни один не обходит обертку.
- Если сортировка/scan идут из внешней библиотеки (Boost.Compute, clpp и т.п.) и события недоступны: ставить `clEnqueueMarkerWithWaitList` до и после вызова и мерить интервал целиком как один псевдокернел (тип `EXT`).

### 3.2 Иерархия фаз
- RAII-скоуп `OCL_PROFILE_SCOPE("name")` со стеком. Пример пути: `mxm/spgemm_part/sort`.
- Скоупы на фазы: `analysis`, `symbolic`, `alloc`, `numeric`, `sort_cols`, `compute_spgemm_part` и вложенные.
- В `ProfileRecord` пишется полный путь скоупа (`phase`, `parent`).

### 3.3 Структура записи
```cpp
struct ProfileRecord {
    std::string name;     // имя кернела или операции
    std::string type;     // KERNEL, H2D, D2H, D2D, FILL, MAP, UNMAP, MARKER, EXT
    std::string phase;    // путь скоупа
    cl_event event;
    size_t gws[3];
    size_t lws[3];
    bool   lws_null;      // LWS не задан (NULL)
    size_t items;         // число строк/элементов, которые обрабатывает вызов
    size_t bytes;
    int    iter;
};
```

### 3.4 События
- Передавай `cl_event` последним аргументом во все вызовы:
  - `clEnqueueNDRangeKernel` / `clEnqueueTask` (тип `KERNEL`, имя через `clGetKernelInfo(..., CL_KERNEL_FUNCTION_NAME, ...)` или явно).
  - `clEnqueueWriteBuffer` / `clEnqueueReadBuffer` / `clEnqueueCopyBuffer` (типы `H2D`, `D2H`, `D2D`, размер в `bytes`).
  - `clEnqueueMapBuffer` / `clEnqueueUnmapMemObject` (`MAP`, `UNMAP`). На встроенной графике H2D/D2H часто сводятся к map/unmap, считать их отдельно. Blocking-map включает ожидание.
  - `clEnqueueFillBuffer` (`FILL`), `clEnqueueMarker*` / `clEnqueueBarrier*` (`MARKER`), SVM-операции, если есть.
- **Если в коде уже передается свой `cl_event`:** не перезатирай его, делай `clRetainEvent(existing_event)` и сохраняй в вектор профилировщика.
- **ЗАПРЕЩЕНО** вставлять `clFinish()` или `clWaitForEvents()` после каждого кернела внутри измеряемого цикла: это ломает конвейеризацию и искажает время.
- Складывай `ProfileRecord` в заранее зарезервированный `std::vector` (`reserve()`).
- `clFinish(queue)` (на каждой очереди) вызывай **один раз в конце каждой итерации**: один mxm создает сотни событий, и иначе можно упереться в лимит хендлов драйвера.
- Только после `clFinish` извлекай таймстемпы, сохраняй сырые числа в буфер/CSV и сразу вызывай `clReleaseEvent(rec.event)`.

### 3.5 Хост-сторона (в GPU-таймстемпах не видна)
CPU-таймеры (`std::chrono::steady_clock`) вокруг:
- `clCreateBuffer` / `clReleaseMemObject` (время, число вызовов, суммарные байты, peak device memory).
- `clBuildProgram` / `clCreateKernel` (если выполняются вне прогрева).
- `clSetKernelArg`.
- Хост-код между кернелами (биннинг, префиксные суммы на CPU, подготовка параметров).
- **Blocking-вызовы** (`CL_TRUE`, `clFinish`, `clWaitForEvents`), которые уже есть в алгоритме (например, чтение `nnz(C)` или размеров бинов для аллокации): число вызовов и суммарное время ожидания. Они сериализуют конвейер.
Хост-замеры тоже под `#ifdef OCL_PROFILE`, пишутся в CSV с типом `HOST`.

## 4. Метрики, которые нужно снять

### A. По каждому событию (`clGetEventProfilingInfo`, `cl_ulong`, наносекунды)
- `t_queued` (`CL_PROFILING_COMMAND_QUEUED`)
- `t_submit` (`CL_PROFILING_COMMAND_SUBMIT`)
- `t_start` (`CL_PROFILING_COMMAND_START`)
- `t_end` (`CL_PROFILING_COMMAND_END`)

Проверяй код возврата == `CL_SUCCESS` и `t_end >= t_start`. Вычисляй:
- `exec_us = (t_end - t_start) / 1000.0` (чистое время на GPU)
- `queue_delay_us = (t_submit - t_queued) / 1000.0` (задержка хоста/драйвера)
- `submit_delay_us = (t_start - t_submit) / 1000.0` (ожидание планировщика GPU)

### B. Статические параметры кернелов (1 раз на каждый уникальный `cl_kernel`, `clGetKernelWorkGroupInfo`)
- `CL_KERNEL_WORK_GROUP_SIZE`
- `CL_KERNEL_PREFERRED_WORK_GROUP_SIZE_MULTIPLE`
- `CL_KERNEL_LOCAL_MEM_SIZE`
- `CL_KERNEL_PRIVATE_MEM_SIZE` (индикатор register spilling)

### C. Информация о среде (`clGetDeviceInfo`, `clGetPlatformInfo`)
- Платформа, версия драйвера, версия OpenCL.
- Название устройства, `CL_DEVICE_MAX_COMPUTE_UNITS`, `CL_DEVICE_MAX_CLOCK_FREQUENCY`, объем Global/Local памяти.
- Версия spla и коммит, флаги сборки, режим питания (от сети / батарея), по возможности частота GPU во время прогона (троттлинг искажает StdDev).

### D. Метрики самого SpGEMM (на каждый граф)
- `nnz(A)`, `nnz(B)`, `flops` (число промежуточных произведений), `nnz(C)`, compression ratio `flops / nnz(C)`.
- Гистограмма `flops_row` и распределение строк по бинам: сколько строк в бине и каким кернелом они обрабатываются.
- Для каждого кернела: `items` (число строк/элементов), отсюда время на строку и GFLOPS.
- Оценка байт чтения/записи на кернел (по возможности) для сравнения с пропускной способностью памяти.
- Число кернелов с пустым GWS (пропущенные бины).

### E. Таймлайн и простои
- Отсортировать события по `t_start`, посчитать зазоры `t_start[i+1] - t_end[i]`: суммарный idle GPU и его доля внутри mxm.
- Доля фаз (analysis / symbolic / alloc / numeric / sort) в % от wall-clock для каждой пары граф × полукольцо.

## 5. Протокол замера
1. **Прогрев:** 5 полных итераций, не записываются в статистику (JIT, ленивая аллокация буферов, холодные кэши).
2. **Основной прогон:** 10 итераций. Значения по умолчанию, переопределяются через `--warmup` / `--iters`.
3. Для каждой итерации замерь wall-clock на CPU (`steady_clock`) и сравни с суммой `exec_us` и с перекрытием `max(t_end) - min(t_start)`, чтобы оценить долю простоя GPU.
4. Сбрось сырые данные в `raw_profile.csv`, метаданные в `profile_meta.json`.

Колонки `raw_profile.csv`:
`graph, semiring, iter, phase, name, type, gws, lws, lws_null, items, bytes, t_queued, t_submit, t_start, t_end`

`profile_meta.json`: среда (п. 4C), метрики SpGEMM (п. 4D), размеры бинов, параметры кернелов (п. 4B), число итераций, число очередей.

## 6. Генерация отчетов
Python-скрипт парсит `raw_profile.csv` + `profile_meta.json` и пишет:
- по одному отчету на каждую пару граф × полукольцо: `reports/mxm_<graph>_<semiring>.md` (9 штук);
- сводный отчет `mxm_report.md` с таблицей сравнения всех пар (wall-clock, % GPU, % трансферов, % idle, compression ratio).

Структура каждого отчета:

1. **Environment:** устройство, драйвер, число CU, объем памяти, число итераций прогрева/замера, граф и его SpGEMM-метрики (п. 4D).
2. **Summary:**
   - Wall-clock на 1 итерацию (ms).
   - Суммарное время кернелов на GPU (ms) и % от wall-clock.
   - Суммарное время трансферов H2D/D2H/D2D/MAP/UNMAP (ms) и % от wall-clock.
   - Суммарный оверхед очередей (`queue_delay + submit_delay`).
   - Суммарный idle GPU (п. 4E) и % от wall-clock.
   - Хост-время: аллокации, `clSetKernelArg`, blocking-ожидания, CPU-код между кернелами.
3. **Phases Breakdown:** дерево фаз (`mxm` → `analysis` → `symbolic` → `numeric` → `sort` ...) с временем и долей в %.
4. **Kernels Breakdown** (плоская таблица, сортировка по `Total (ms)` по убыванию; группировка по `name` + `GWS` + `LWS`; включает все вложенные кернелы: сортировка, scan, fill и т.д.):
   | Kernel | Phase | Calls | Items | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
5. **Memory Transfers** (по типам `H2D`, `D2H`, `D2D`, `FILL`, `MAP`, `UNMAP`):
   | Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
6. **Kernel Resources:**
   | Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
7. **Bins:** таблица распределения строк по бинам (бин, число строк, суммарные flops, кернел, время).
8. **Host Overhead:** таблица `HOST`-замеров (аллокации, blocking-вызовы, CPU-код между кернелами).
9. **Automated Bottleneck Flags** (по порогам):
   - Топ-3 самых тяжелых кернела (если дают > 50% времени).
   - Трансферы > 20% от общего времени (PCIe bottleneck).
   - `Private Mem > 0` (риск register spilling).
   - `LWS` не кратен `Pref WG Multiple` или не задан (`NULL`).
   - Средняя задержка (`queue_delay + submit_delay`) > 30% от `exec_us` (слишком мелкие кернелы / launch overhead).
   - Высокий разброс (`StdDev / Avg > 0.15`: троттлинг или нестабильное время).
   - Idle GPU > 20% от wall-clock.
   - Хост-время (аллокации + blocking-ожидания) > 20% от wall-clock.

## 7. Верификация
- Приложение завершается с кодом 0, результаты вычислений не изменились: сверять `nnz(C)` и контрольную сумму с эталоном (CPU или GraphBLAS) для каждой пары граф × полукольцо.
- В `raw_profile.csv` нет отрицательных длительностей и пропущенных событий (число записанных событий == число enqueue-вызовов).
- Ни один `clEnqueue*` в mxm не обходит обертку `ocl_enqueue`.
- Сборка без `-DOCL_PROFILE` проходит чисто и не содержит кода профилировщика.
- В конце ответа выдай пользователю команды: сборка с `-DOCL_PROFILE`, запуск бенчмарка (для всех 9 пар), запуск Python-скрипта отчета.
