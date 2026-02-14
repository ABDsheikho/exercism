# Exercism Solutions & Submissions

This repository contains [my work](https://exercism.org/profiles/ABDsheikho)
on solving the programming exercises on [exercism.org](https://exercism.org).

## Requirement

This repo's workflow requires:
- git
- [exercism-cli](https://exercism.org/docs/using/solving-exercises/working-locally)
- [just](https://just.systems/man/en/)
- [yq](https://github.com/mikefarah/yq)

## Workflow

This repo uses `Just` command as a wrapper for `exercism-cli`, `git`, and `yq`.

### Download an Exercise

```shell
just download <track-name> <exercise-name>
```

### Submit an Exercise

A space-separated list of submitted files related to the exercise.
_(submit one exercise at a time)_

```shell
just submit <file1> <file2> ...
```
