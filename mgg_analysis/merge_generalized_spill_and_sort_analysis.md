# Анализ spill и стоимости `spla_mgg_sort_index` в `mxm_merge_generalized`

## 1. Где сидит spill (`PerThreadScratchSpace = 4096 B`)

**Spill целиком находится в основном цикле слияния, а не в `spla_mgg_sort_index`.**

### A/B-тест IGC
Прогон `test_opencl_mxm_merge_generalized --gtest_filter="*SingleChunkWithDuplicateColumns"` с переменными `NEO_CACHE_PERSISTENT=0 IGC_ShaderDumpEnable=1`:

- **Baseline:**
  - `_1_simd16_entry_0008.asm`: `//.private memory size 2048`, `.instCount 3813`
  - `_1_simd16_entry_0008.isaasm`: `.kernel_attr SpillMemOffset=2048`, **70** операций `%scratch`
  - `simd16_entry_0008.asm`: `//.spill size 320`, `.instCount 6576`
- **Без вызова `spla_mgg_sort_index`:**
  - `_1_simd16_entry_0008.asm`: `//.private memory size 2048`, `.instCount 3511`
  - `_1_simd16_entry_0008.isaasm`: `.kernel_attr SpillMemOffset=2048`, **70** операций `%scratch`
  - `simd16_entry_0008.asm`: `//.spill size 544`, `.instCount 5764`

Отключение `spla_mgg_sort_index` не уменьшило ни `private memory size` (`2048`), ни `SpillMemOffset` (`2048`), ни число обращений к `%scratch` (`70`).

### Локализация по строкам с `-g`
В `_1_simd16_entry_0008.isaasm` (с флагом `-g` и маппингом `LOC` на препроцессированный `.cl`) зафиксировано **69** операций `%scratch`:

| Участок кода | Операций `%scratch` | Строки (`LOC` в препроцессированном `.cl`) |
| --- | ---: | --- |
| `spla_mgg_sort_index` | **0** | — |
| `work_distribution` (`work_element_out[i]`, `within_element_id[i]`) | **28** | `LOC 1902–1952` |
| `sort_and_combine_device` (`spla_sac_radix_sort`, `states[i]`, `keys[i]`, `values[i]`, `entries[i]`) | **29** | `LOC 2188–2508` |
| Основной цикл `mxm_merge_generalized` (`work_chunk[i]`, `work_element[i]`, `keys[i]`, `values[i]`, `entries[i]`) | **12** | `LOC 3065–3145` |

---

## 2. VTune по строкам и доля барьеров

### VTune `gpu-hotspots`
- **Статус запуска:** сбор аппаратных метрик GPU заблокирован системными правами (`/proc/sys/dev/i915/perf_stream_paranoid = 1`, пользователь не входит в группу `render`; требуется `perf_stream_paranoid=0` + `render`, либо `root`). Режим `source-analysis` без этих прав не собирает GPU computing-task семплы.
- **По существующим отчётам в `bench/`:**
  - На `cit-Patents/plus_times` (`bench/mxm_report_report.md`): `spla_mxm_merge_generalized_kernel` занимает **0.13% GPU-времени** (`0.844 ms` за вызов, `GWS = 640`, `LWS = 128` — 5 workgroup).
  - На `coPapersDBLP/plus_times` (`bench/vtune_mxm_report.md`): `spla_mxm_merge_generalized_kernel` занимает `4351.746 ms` (`GWS = 2449152`, `LWS = 128` → `19134` workgroup, `153072` EU-потоков, `GPU Barriers = 263604308`).

### Доля барьеров в `spla_mgg_sort_index`
В `spla/src/opencl/kernels/sort_radix.cl` на Intel UHD (`subgroups:1 sg_shuffle_rel:1`) один 4-битный проход `SPLA_DEFINE_BLOCK_RADIX_SORT` содержит:
- 4 барьера `barrier(CLK_LOCAL_MEM_FENCE)` внутри тела прохода (`L91`, `L115`, `L121`, `L129`);
- 1 барьер внутри `spla_block_scan_sum_uint_scalar` (`spla/src/opencl/kernels/prefix_sum.cl`, `L233`);
- 1 барьер на границе проходов при `bit > 0` (`L68`).

Итого за 8 проходов (`MGG_KEY_BITS = 32`) `spla_mgg_sort_index` выполняет **5 + 7 × 6 = 47 барьеров** на workgroup (вызывается 1 раз на workgroup до цикла слияния).

Для сравнения с `coPapersDBLP/plus_times` (`bench/vtune_mxm_report.md`):
- На 1 workgroup приходится `263604308 / (19134 × 8) ≈ 1722.1` барьера.
- Все 47 барьеров сортировки составляют **~2.7%** от общего числа барьеров кернела (сокращение с 8 до 4 проходов уберёт 24 барьера, или **~1.4%**).
