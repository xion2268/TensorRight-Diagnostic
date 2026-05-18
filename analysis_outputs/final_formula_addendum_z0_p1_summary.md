# Final Formula Addendum: Z0 vs P1

| Variant | Meaning | Status | Wall (s) | Success runtime (s) | Last timing marker |
|---|---|---|---:|---:|---|
| Z0 | newMap(rcSize) + sz == 0 | SUCCESS_60S | 1.71 | 0.8214821000001393 | `[TASK-END]: ndim=fromList [(rclass,1)], elapsed=0.16422586200133082s` |
| P1 | newMap(rcSize) + sz >= 2 | SUCCESS_60S | 2.04 | 1.1609821890015155 | `[TASK-END]: ndim=fromList [(rclass,1)], elapsed=0.27116501800264814s` |

## Started stages

- **Z0**: precondition-weakest-check | precondition-valid-input-check | main-left-to-right-check | precondition-weakest-check | precondition-valid-input-check | main-left-to-right-check | precondition-weakest-check | precondition-valid-input-check | main-left-to-right-check
- **P1**: precondition-weakest-check | precondition-valid-input-check | main-left-to-right-check | precondition-weakest-check | precondition-valid-input-check | main-left-to-right-check | precondition-weakest-check | precondition-valid-input-check | main-left-to-right-check

## Completed stages

- **Z0**: precondition-weakest-check:8.22538229986094e-2s | precondition-valid-input-check:5.1487877000909066e-2s | main-left-to-right-check:5.7127453001157846e-2s | precondition-weakest-check:7.194862500182353e-2s | precondition-valid-input-check:4.559447999781696e-2s | main-left-to-right-check:4.9105568999948446e-2s | precondition-weakest-check:6.648140999823227e-2s | precondition-valid-input-check:4.551707499922486e-2s | main-left-to-right-check:4.973320999852149e-2s
- **P1**: precondition-weakest-check:7.58738340009586e-2s | precondition-valid-input-check:0.11900089900154853s | main-left-to-right-check:0.10006726199935656s | precondition-weakest-check:6.554695000158972e-2s | precondition-valid-input-check:0.10579079700255534s | main-left-to-right-check:9.377353600211791e-2s | precondition-weakest-check:6.980377500076429e-2s | precondition-valid-input-check:0.10391428100047051s | main-left-to-right-check:9.478672000113875e-2s
