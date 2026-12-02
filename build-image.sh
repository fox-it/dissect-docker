#!/usr/bin/env bash

set -eEuo pipefail

DISSECT_VERSION=${DISSECT_VERSION:-}
PYTHON_VERSION=${PYTHON_VERSION:-3.11}

if [[ -z "${DISSECT_VERSION}" ]]; then
    echo "Please define DISSECT_VERSION"
    exit 1
fi

DEFAULT_BUILD_ARGS=("--build-arg PIP_INDEX_URL=${PIP_INDEX_URL:-}" "--build-arg PYTHON_VERSION=${PYTHON_VERSION}")


if [[ "${DISSECT_VERSION}" == "devel" ]]; then
    docker build ${DEFAULT_BUILD_ARGS[@]} --build-arg RELEASE=devel -f ./Dockerfile -t dissect:devel .
else
    docker build ${DEFAULT_BUILD_ARGS[@]} --build-arg DISSECT_VERSION=${DISSECT_VERSION} -f ./Dockerfile -t dissect:${DISSECT_VERSION}-py${PYTHON_VERSION} -t dissect:latest .
fi
