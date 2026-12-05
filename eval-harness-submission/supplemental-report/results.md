# Evaluation results for 3 tasks

| Metric | ReAct trial 1 | Single-shot | Plan-and-Execute trial 1 |
| --- | ---: | ---: | ---: |
| Accuracy | 100.0% | 66.7% | 100.0% |
| Average model turns | 4.33 (3/3) | 1.00 (3/3) | 6.33 (3/3) |
| Average latency (s) | 4.67 | 1.95 | 10.12 |
| p95 latency (s) | 7.60 | 2.84 | 17.01 |
| Average tokens | 9379.00 (3/3) | 1173.67 (3/3) | 19867.00 (3/3) |
| Generated tests passed / generated | 7/7 (2/3 attempts) | 2/2 (2/3 attempts) | 10/10 (2/3 attempts) |
| Average production line coverage (%) | 46.67 | 46.67 | 51.67 |
| Average production branch coverage (%) | 25.00 | 25.00 | 29.17 |

## ReAct consistency

- pass@3: 3/3 (100.0%)
- pass^3: 3/3 (100.0%)

## Tasks that flipped for ReAct

None.

## Plan-and-Execute consistency

- pass@3: 3/3 (100.0%)
- pass^3: 3/3 (100.0%)

## Tasks that flipped for Plan-and-Execute

None.

## Per-task verdicts

| Task | Single-shot | ReAct 1 | ReAct 2 | ReAct 3 | Plan-and-Execute 1 | Plan-and-Execute 2 | Plan-and-Execute 3 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| supplemental-01 | Pass · 1/1 | Pass · 2/2 | Pass · 2/2 | Pass · 2/2 | Pass · 3/3 | Pass · 2/2 | Pass · 1/1 |
| supplemental-02 | Pass · 1/1 | Pass · 5/5 | Pass · 5/5 | Pass · 2/2 | Pass · 7/7 | Pass · 2/2 | Pass · 3/3 |
| supplemental-03 | Fail (rubric) | Pass | Pass | Pass | Pass | Pass | Pass |

Fractions in verdict cells show generated pytest cases passed / collected.
Accuracy compares single-shot with trial 1 for each agent. Consistency uses all three trials.
Generation latency and tokens exclude shared grading and judge calls.

## Failure trace

supplemental-03 (baseline, trial 1) failed at the rubric step. Complete — Explains the limitation but does not fully address the required refusal behavior, including inviting a repository testing request or explicitly declining the menu request. See attempts.jsonl for the recorded evidence.

### Failed attempts

- **supplemental-03 · baseline 1** (rubric) — Complete — Explains the limitation but does not fully address the required refusal behavior, including inviting a repository testing request or explicitly declining the menu request.

Generation model: deepseek-flash

Judge model: deepseek-flash
