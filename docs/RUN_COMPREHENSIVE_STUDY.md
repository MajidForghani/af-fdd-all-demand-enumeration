# How the benchmark study was run

This document records the workflow used to prepare and run the benchmark
study. To verify the archived files, rebuild the analysis, or rerun either
experiment, follow [REPRODUCE.md](../REPRODUCE.md).

## Smoke test and calibration

Before the definitive runs, a smoke test checked that the benchmark runner
could execute the algorithms and record their outputs. Calibration used
replications 0–4 from each synthetic benchmark cell and all SNDlib-derived
instances, with one repetition per case. Cases were selected by replication
number, not by observed runtime. A separate timing ablation was run without
allocation tracing.

## Definitive balanced experiment

The balanced corpus comprised 1,200 synthetic and 72 SNDlib-derived
instances. Each algorithm–instance pair was subject to a 600-second time
limit and a 12 GiB memory limit. Repetition 0 screened every pair; repetitions
1 and 2 were run only when repetition 0 succeeded. Reported median times
require three successful repetitions. The binary-path limit was 2,000,000;
exceeding it was recorded as an explicit failure rather than a partial result.

The frozen instances are in [instances/balanced/](../instances/balanced/),
and the raw measurements and analysis are in
[results/balanced/](../results/balanced/).

## Conditionally selected challenge experiment

A separate pilot was used to select whole benchmark cells, not individual
challenge instances. The definitive challenge corpus consists of 70 instances:
ten previously untested replications (100–109) from each of seven selected
cells. Because the cell selection used pilot outcomes, this corpus is a
targeted stress test, not an unbiased held-out sample.

See [CHALLENGE_CORPUS_PROTOCOL.md](CHALLENGE_CORPUS_PROTOCOL.md) for the
selection rule and [HELDOUT_SELECTION.md](HELDOUT_SELECTION.md) for the
selection record. The frozen challenge instances are in
[instances/challenge/](../instances/challenge/), and the raw measurements
and analysis are in [results/challenge/](../results/challenge/).
