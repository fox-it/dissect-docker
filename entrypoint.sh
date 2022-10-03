#!/bin/bash -l

set -eEuo pipefail

function main() {
    if [[ ! $# -eq 0 ]]; then
        "$@"
        exit 0
    fi
}

main "$@"

/bin/bash -l
