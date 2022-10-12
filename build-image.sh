#!/bin/bash

set -eEuo pipefail

DISSECT_VERSION=${DISSECT_VERSION:-}

if [[ -z "${DISSECT_VERSION}" ]]; then
    echo "Please define DISSECT_VERSION"
    exit 1
fi

if [[ "${DISSECT_VERSION}" == "devel" ]]; then
    docker build --build-arg PIP_INDEX_URL=${PIP_INDEX_URL:-} --build-arg RELEASE=devel -f ./Dockerfile -t dissect:devel .
else
    docker build --build-arg PIP_INDEX_URL=${PIP_INDEX_URL:-} --build-arg DISSECT_VERSION=${DISSECT_VERSION} -f ./Dockerfile -t dissect:${DISSECT_VERSION} -t dissect:latest .
fi
