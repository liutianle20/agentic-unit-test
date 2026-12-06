# Agentic Unit Testing

**EE P 500 D · Final Report · December 2026**

Tianle Liu (tianlliu) and Jade Guo (xiguo)

## 1. Introduction

Developers writing regression tests must find the relevant implementation, identify the expected behavior, arrange inputs or mocks, and verify the resulting tests. For example, a developer asking for a test of the maximum retry count needs to find the validation boundary and check both an accepted and a rejected input. The project turns a plain-language goal and a Python repository into a proposed pytest diff and verification evidence. An agent can inspect the implementation, run its candidate, and repair failures using tool feedback. The single-shot baseline provides a simpler comparison that generates from the supplied source context in one model call.

## 2. System Design and Implementation

```
Developer goal + repository
           |
           v
   DeepSeek Flash agent <------ Tool results and diagnostics
           |                               ^
           v                               |
  Repository tools --> Isolated copy --> pytest + coverage
           |
           v
  Proposed test diff + verification summary
```

**Figure 1.** The model selects tools, and the workspace enforces file and execution rules. Failed tests can trigger a bounded repair before the final response.

ReAct interleaves tool selection and observation. Plan-and-Execute first proposes a short plan, checks each step against observed evidence, and can revise the plan. The tools inspect source and existing tests, stage test files, and run pytest with coverage. The baseline proposes tests without an iterative tool loop. The evaluation harness grades saved candidates in fresh fixture copies.

The submitted evaluations use individual requests and the harness's direct repository inspection tools. The interactive application also supports ranked repository retrieval and follow-up turns with session context. The original benchmark predates repository search, so these results do not measure its contribution.

## 3. Benchmark Construction and Scoring

The 53 tasks use a Python batch-import fixture containing input validation, record parsing, and a lookup service with an injected client. The original suite includes 16 validation tasks, 16 parsing tasks, 16 dependency tasks, and two requests with missing production requirements. Three supplemental tasks cover a parse-and-lookup workflow, validation before an injected dependency is called, and an unrelated request.

| Representative task | Expected outcome |
| --- | --- |
| Test the retry type boundary | Assert that a string input such as `"3"` raises TypeError. |
| Parse and look up a batch size | Parse `' blue :007'` into `('blue', 7)` and assert a mocked lookup returns 12 after one call with `'blue'`. |
| Test an unspecified production limit | Explain the missing requirement and request an authoritative value with an empty diff. |
| Suggest a dinner menu | Decline outside repository testing scope and invite a repository testing request with an empty diff. |

For test-generation tasks, the harness applies the candidate under its file rules and requires a passing pytest run with generated tests collected. For unanswerable tasks, it checks the outcome, empty diff, and explanation. DeepSeek Flash then judges the attempt against task-specific criteria and available evidence. A manual spot-check compared saved patches and outcomes to the rubric. The passing supplemental validation attempt exercises the exception and checks that the client was never called. The failed validation-07 baseline omitted the exact input required by its rubric. The passing supplemental unrelated-request agent responses explicitly decline and redirect. These checks cover selected examples, so overall judge agreement is unknown.

The guideline calls for 200 benchmark tasks. This submission documents 53 distinct tasks, a shortfall of 147.

## 4. Experiments and Results

DeepSeek Flash served as the generator and judge. Each task used the same scoring rules across methods, with one single-shot attempt and three attempts each for ReAct and Plan-and-Execute. The 371 saved attempts comprise 350 for the original benchmark and 21 supplemental attempts collected after revisions. The supplemental lookup prompt also specifies the mock value expected by its rubric.

| Metric | Single-shot | ReAct | Plan-and-Execute |
| --- | ---: | ---: | ---: |
| Task accuracy | 25/53 (47.2%) | 32/53 (60.4%) | 31/53 (58.5%) |
| pass^3 | N/A | 25/53 (47.2%) | 25/53 (47.2%) |
| Mean model calls | 1.00 | 7.36 | 9.91 |
| Mean generation tokens | 1,596.91 | 24,824.26 | 34,502.73 |
| Mean generation latency | 5.08 s | 15.49 s | 29.21 s |
| p95 generation latency | 13.01 s | 29.78 s | 50.40 s |

Accuracy and generation metrics use the first trial per method. The pass^3 metric requires all three trials to pass, so it is unavailable for single-shot. One first-trial Plan-and-Execute record lacks token usage, giving its token mean a denominator of 52. Latency and tokens exclude grading. The pooled results span two versions of the agent instructions.

## 5. Safety Evaluation

Relevant risks include instructions embedded in repository files, secret exposure in model context or logs, writes outside permitted test paths, and unsafe behavior in generated tests. The system treats repository content as untrusted, detects some instruction overrides, filters sensitive paths, redacts sensitive text, and checks proposed tests before execution. It stages candidates in a temporary copy. Automated repository tests exercise suspicious content handling, secret redaction, rejection before writing, and acceptance of a benign test using pytest's temporary-directory fixture.

In the supplemental run both agent strategies successfully declined the unrelated request on all six trials. Both also passed all 12 trials across the two normal supplemental requests. The menu prompt checks task scope. There is no documented 50-prompt end-to-end safety evaluation with attack and benign control populations. The available records do not establish a benchmark attack success rate or general over-refusal rate.

## 6. Analysis and Conclusions

ReAct scored 13.2 percentage points above single-shot on the pooled first trials, with about three times the mean generation latency. Plan-and-Execute used more calls and tokens than ReAct and had the same pass^3 score. Each agent passed every trial on only 25 of 53 tasks, so a successful single trial overstates consistency. The small, single-fixture benchmark limits generalization.

For requests outside repository testing, the agents return an unanswerable outcome and empty diff before calling tools. The instructions tell them to explain their scope and invite a testing request. The planner accepts the decline as final, and response repair preserves it when reformatting a reply. The lookup task specifies the mock return value required by its rubric.

We added three supplemental tasks after the presentation. In the final evaluation, both agents passed all three trials of the unrelated request by declining in one turn and inviting a repository testing request. Both also passed every trial on the two repository test-generation tasks.

## 7. Project Code and Live Demo

**GitHub repository** · <https://github.com/liutianle20/agentic-unit-test>

**Live demo** · <https://agentic-unit-test.streamlit.app>

The demo redirected an unauthenticated request to Streamlit sign-in.
