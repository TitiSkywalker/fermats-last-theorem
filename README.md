# Treant performance — 09-dead_modules

This run uses modularization with `proofs_in_public = "all"`. Each row covers all measured modules after the stage passed its Lake build.

| Stage | Modules | User instructions | Mean peak RSS (GiB) | p99 peak RSS (GiB) | Build (GiB) |
|---|---:|---:|---:|---:|---:|
| 05-modularize | 60,475 | 2,929,040,514,064,019 | 3.840 | 6.111 | 419.51 |
| 06-privatize | 60,475 | 2,928,867,976,605,020 | 3.842 | 6.133 | 405.16 |
| 07-merge | 55,800 | 2,890,562,562,921,407 | 3.866 | 6.217 | 395.56 |
| 08-imports | 55,800 | 2,888,201,061,418,404 | 3.842 | 6.210 | 388.69 |
| 09-dead_modules | 55,800 | 2,888,299,089,999,508 | 3.843 | 6.212 | 388.69 |

Measurements use `det_cost --async`, one Lean thread per module, and `perf instructions:u`. RSS is the peak for each module. Disk includes the allocated Lean library and IR build directories, including linked artifacts.
