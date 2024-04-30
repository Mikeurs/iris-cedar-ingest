#!/bin/bash
pylint iris_cedar_ingest
mypy iris_cedar_ingest
bandit iris_cedar_ingest -r -c pyproject.toml