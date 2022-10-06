ARG RELEASE=release
ARG DISSECT_VERSION=${RELEASE}

FROM python:3.9-slim as builder

ARG RELEASE
ARG DISSECT_VERSION
ARG ACQUIRE_VERSION
ARG PIP_EXTRA_INDEX_URL
ARG PIP_INDEX_URL

# Install requirements to install yara-python
RUN apt-get update\
    && apt-get install -y build-essential\
    && rm -rf /var/lib/apt/lists

# Create dissect virtual environment
RUN python3 -m venv /opt/${DISSECT_VERSION}

# Install dissect and its dependencies
COPY requirements-${RELEASE}.txt .
RUN sed -i 's|{{version}}|${DISSECT_VERSION}|g' requirements-${RELEASE}.txt \
    && /opt/${DISSECT_VERSION}/bin/pip install wheel\
    && /opt/${DISSECT_VERSION}/bin/pip install -r requirements-${RELEASE}.txt

FROM python:3.9-slim as runner

ARG DISSECT_VERSION

RUN apt-get update \
    && apt-get install -y libfuse2 fuse file\
    && rm -rf /var/lib/apt/lists

# Copy previously created venv
COPY --from=builder /opt/${DISSECT_VERSION} /opt/${DISSECT_VERSION}
COPY entrypoint.sh /entrypoint.sh

# Set variables upon login
RUN echo "source /opt/${DISSECT_VERSION}/bin/activate" >> /etc/profile\
    && echo "source /opt/${DISSECT_VERSION}/autocompletion/target_bash_completion.sh" >> /etc/profile\
    && echo "user_allow_other" >> /etc/fuse.conf

# Create a user workspace for adding files and the like
RUN mkdir /workspace\
    && useradd user\
    && chown user:user /workspace

WORKDIR /workspace
USER user

ENTRYPOINT ["/entrypoint.sh"]
