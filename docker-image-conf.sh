#!/bin/bash
set -euEo pipefail

DISSECT_VERSION=$1

if [[ -z "${DISSECT_VERSION}" ]]; then
    echo "Please define DISSECT_VERSION"
    exit 1
fi

source ./opt/${DISSECT_VERSION}/bin/activate

dissect_target_dir=$(dirname $(python3 -c "import dissect.target; print(dissect.target.__file__)")); 

echo "source /opt/${DISSECT_VERSION}/bin/activate" >> /etc/profile
echo "source ${dissect_target_dir}/tools/autocompletion/target_bash_completion.sh" >> /etc/profile
echo "user_allow_other" >> /etc/fuse.conf

# Create a user workspace for adding files and the like
mkdir /workspace
useradd user
chown user:user /workspace

sed -i 's|{{version}}|'"${DISSECT_VERSION}"'|g' entrypoint.sh
