FROM ghcr.io/dargmuesli/jobber:1.4.9-alpine@sha256:10e79e8c7a1b4e39839a3468ceb0c312bfbf48db9c01eba503bd67d8bf569288

# Allow package installations.
# hadolint ignore=DL3066
USER root

# renovate: datasource=repology depName=alpine_3_19/ca-certificates
ARG CA_CERTIFICATES_VERSION="20261020-r0"
# renovate: datasource=repology depName=alpine_3_19/msmtp
ARG MSMTP_VERSION="1.8.25-r0"
# renovate: datasource=repology depName=alpine_3_19/py3-pip
ARG PY3_PIP_VERSION="23.3.1-r0"
# renovate: datasource=repology depName=alpine_3_19/curl
ARG CURL_VERSION="8.14.1-r2"
RUN apk --no-cache add \
        ca-certificates="${CA_CERTIFICATES_VERSION}" \
        msmtp="${MSMTP_VERSION}" \
        py3-pip="${PY3_PIP_VERSION}" \
        curl="${CURL_VERSION}" \
    && rm -rf /var/cache/apk/* \
    && python3 -m venv .venv \
    && . .venv/bin/activate \
    && python3 -m pip install --no-cache-dir awscli==1.46.3 \
    && python3 -m pip install --no-cache-dir awscli-plugin-endpoint==0.4 \
    && ln -sf /usr/bin/msmtp /usr/sbin/sendmail

# Switch back to the original user.
# hadolint ignore=DL3066
USER jobberuser