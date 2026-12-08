---
layout: page
title: Sleep dynamics and learned representations
description: When is a learned sleep state a measurement of sleep regulation?
importance: 1
related_publications: false
---

Sleep is one of the best-modelled processes in physiology. Two-process models describe how homeostatic pressure and circadian phase time sleep, flip-flop and reciprocal-interaction models describe switching between wake, NREM and REM sleep, and thalamocortical models describe how slow waves and spindles are generated. At the same time, foundation models trained on polysomnography now produce embeddings that predict sleep stages and future disease.

This work connects the two. It treats the night's recording as a measurement of a hidden regulatory state and the encoder as an observer, and asks which layers of regulation an embedding can make observable at a given timescale. The review surveys regulation models, observation and annotation, supervised and self-supervised sleep encoders, and recent work that forecasts sleep trajectories or fits effective stochastic laws to learned coordinates. It closes with a validation framework that matches each claim, from predictive utility to mechanistic constraint, with a test that could fail.

**Publication:** C. Tse. *From Sleep Regulation to Learned Representations: A Critical Review of Sleep Dynamics and Foundation Models.* Preprint.
