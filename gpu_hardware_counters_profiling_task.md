# Задача: Сбор аппаратных счётчиков GPU через Intel VTune (`gpu-hotspots`)

Цель: написать скрипты для сбора аппаратных счётчиков Intel GPU для кернелов `mxm` в `spla` и генерации читаемого сводного отчёта в Markdown. Никакого анализа и автоматических выводов делать не нужно — только корректный сбор и аккуратное форматирование сырых метрик.

**Скрипты и VTune ты не запускаешь.** Только пишешь код в `bench/` и в конце выдаёшь пользователю готовые команды установки, сборки и запуска.

## 1. Конфигурация прогонов

Запуск на **3 графах × 2 полукольцах = 6 прогонов** (короткие итерации, так как аппаратные счётчики стабильны и не требуют 10 прогонов):

* **Графы:** `belgium_osm`, `amazon-2008`, `coPapersDBLP`

* **Полукольца:** `plus_times`, `pair_plus`

* **Итерации:**

  * `belgium_osm`, `amazon-2008`: `--warmup 2 --iters 2`

  * `coPapersDBLP`: `--warmup 1 --iters 1`

* Все параметры (список графов, полуколец, путь к бинарнику) должны легко переопределяться через аргументы или переменные окружения в скрипте.

## 2. Требования к сборке

* Обычный **Release с отладочными символами** (`-O3 -g`).

* **Строго без `-DOCL_PROFILE`** (и без `CL_QUEUE_PROFILING_ENABLE`), чтобы OpenCL-профилирование не конфликтовало с перехватом VTune.

* Код библиотеки `spla` и кернелы не менять.

## 3. Скрипт сбора данных (`bench/run_vtune_mxm.sh`)

Написать bash-скрипт (`chmod +x`), который:

1. Проверяет, что `vtune` доступен в `PATH` (иначе выводит подсказку про `source /opt/intel/oneapi/vtune/latest/vtune-vars.sh`).

2. Проверяет `/proc/sys/dev/i915/perf_stream_paranoid` (если `!= 0`, выводит предупреждение с командой `sudo sysctl -w dev.i915.perf_stream_paranoid=0`).

3. Создаёт директорию `vtune_results/` (очищая старую для конкретной пары перед прогоном, иначе VTune упадёт на существующем `result-dir`).

4. Для каждой пары `(graph, semiring)` запускает сбор:

   ```
   vtune -collect gpu-hotspots \
     -knob characterization-mode=overview \
     -knob enable-gpu-opencl-source-analysis=false \
     -result-dir "vtune_results/mxm_${graph}_${semiring}" \
     -- "${BENCH_BIN}" --graph "${graph}" --semiring "${semiring}" --warmup "${warmup}" --iters "${iters}"
   
   ```

   *(Опционально: поддержать флаг `--mem-access` для запуска с `-knob characterization-mode=global-local-accesses` в отдельную папку).*

5. Сразу после сбора экспортирует результаты в CSV через CLI:

   ```
   vtune -report summary \
     -result-dir "vtune_results/mxm_${graph}_${semiring}" \
     -format csv -csv-delimiter comma \
     -report-output "vtune_results/summary_${graph}_${semiring}.csv"
   
   vtune -report hotspots \
     -result-dir "vtune_results/mxm_${graph}_${semiring}" \
     -group-by computing-task \
     -format csv -csv-delimiter comma \
     -report-output "vtune_results/kernels_${graph}_${semiring}.csv"
   
   ```

## 4. Скрипт генерации отчёта (`bench/parse_vtune_mxm.py`)

Написать Python-скрипт (только стандартная библиотека: `csv`, `pathlib`, `re`, `argparse`), который парсит `vtune_results/*.csv` и формирует один читаемый файл `vtune_mxm_report.md`.

### Правила парсинга

* Имена колонок в CSV у разных версий VTune могут отличаться — матчить по подстрокам (без учёта регистра), например:

  * Task / Kernel name (`Computing Task`, `Function`)

  * `Total Time`, `Instance Count`

  * `EU Array Active`, `EU Array Stalled`, `EU Array Idle`

  * `EU Thread Occupancy` / `Occupancy`

  * `L3 Bandwidth`, `GTI Read`, `GTI Write`, `DRAM`, `SLM`

  * `SIMD Width`, `Global Size`, `Local Size`

* Если какая-то колонка отсутствует в CSV — ставить `-`, скрипт не должен падать.

* Числа форматировать аккуратно: время в `ms` (3 знака после запятой), проценты `XX.X%`, пропускную способность `XX.XX GB/s`.

* Сортировать кернелы по `Total Time (ms)` по убыванию.

### Ожидаемый формат `vtune_mxm_report.md`

```
# Intel VTune GPU Hotspots Report (`spla` mxm)

## Overview (Top Kernels)

| Run | Kernel | Calls | Total (ms) | EU Active | EU Stalled | EU Idle | Occupancy | L3 BW (GB/s) | GTI/DRAM R+W (GB/s) |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| belgium_osm/plus_times | `compute_spgemm_part` | 4 | ... | ...% | ...% | ...% | ...% | ... | ... |
| ... | ... | ... | ... | ... | ... | ... | ... | ... | ... |

## <graph>/<semiring>

### Summary (Device / Run)
- **GPU Time (ms):** ...
- **EU Active / Stalled / Idle:** ...% / ...% / ...%
- **Average Occupancy:** ...%
- **Peak / Avg L3 & GTI/DRAM BW:** ...

### Kernels Breakdown
| Kernel | Calls | Total (ms) | Avg (ms) | EU Active | EU Stalled | EU Idle | Occupancy | SLM BW (GB/s) | L3 BW (GB/s) | GTI/DRAM BW (GB/s) | SIMD | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `compute_spgemm_part` | ... | ... | ... | ...% | ...% | ...% | ...% | ... | ... | ... | ... | ... | ... |

```

*(В таблице `Overview` выводить главный кернел `compute_spgemm_part` для каждого прогона, а для `coPapersDBLP` дополнительно строки для `merge_generalized` и `merge_max_chunks`.)*

## 5. Верификация и вывод для пользователя

* Убедиться, что оба скрипта не имеют синтаксических ошибок (`bash -n`, `python3 -m py_compile`).

* В конце ответа выдать пользователю команды:

  1. Установка VTune (если ещё не установлен) и настройка `sudo sysctl -w dev.i915.perf_stream_paranoid=0`.

  2. Сборка бенчмарка в Release (`-O3 -g`) без `-DOCL_PROFILE`.

  3. Запуск `./bench/run_vtune_mxm.sh`.

  4. Запуск `python3 bench/parse_vtune_mxm.py` для создания `vtune_mxm_report.md`.