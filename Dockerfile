ARG RELEASE=release
ARG DISSECT_VERSION=${RELEASE}
ARG PYTHON_VERSION=${PYTHON_VERSION:-3.11}

FROM python:${PYTHON_VERSION}-slim AS builder

ARG RELEASE
ARG DISSECT_VERSION
ARG PIP_EXTRA_INDEX_URL
ARG PIP_INDEX_URL

# Install requirements to install yara-python
RUN apt-get update\
    && apt-get install -qq build-essential libssl-dev liblzo2-dev\
    && rm -rf /var/lib/apt/lists

# Create dissect virtual environment
RUN python3 -m venv /opt/${DISSECT_VERSION}

# Install dissect and its dependencies
COPY requirements-${RELEASE}.txt .
RUN sed -i 's|{{version}}|${DISSECT_VERSION}|g' requirements-${RELEASE}.txt \
    && /opt/${DISSECT_VERSION}/bin/pip install wheel\
    && /opt/${DISSECT_VERSION}/bin/pip install -r requirements-${RELEASE}.txt

FROM python:${PYTHON_VERSION}-slim AS runner

ARG DISSECT_VERSION

RUN apt-get update \
    && apt-get install -qq libfuse2 fuse file liblzo2-2\
    && rm -rf /var/lib/apt/lists

# Copy previously created venv and scripts
COPY --from=builder /opt/${DISSECT_VERSION} /opt/${DISSECT_VERSION}
COPY entrypoint.sh docker-image-conf.sh /

# Run script to configure the image
RUN bash /docker-image-conf.sh ${DISSECT_VERSION}

WORKDIR /workspace
USER user

ENTRYPOINT ["/entrypoint.sh"]
