#!/bin/bash

set -eEuo pipefail

function main() {
    if [[ ! $# -eq 0 ]]; then
        source /opt/{{version}}/bin/activate
        "$@"
        exit 0
    fi
}

main "$@"

/bin/bash -l
