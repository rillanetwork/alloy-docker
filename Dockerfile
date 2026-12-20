ARG ALLOY_TAG=latest
FROM grafana/alloy:${ALLOY_TAG}

# Patch OS packages in the base image that the upstream tag has not yet picked up.
# The build cache reuses this layer until the base image changes; bump the date to pull newer updates.
ARG OS_UPDATES_DATE=2026-12-22
RUN echo "OS updates as of ${OS_UPDATES_DATE}" \
 && apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get upgrade -y --no-install-recommends \
 && rm -rf /var/lib/apt/lists/*

COPY alloy-config.yaml /etc/alloy/config.alloy

ENV LOG_LEVEL=info
ENV ATTR_DEPLOYMENT_ENVIRONMENT_NAME=local
ENV OTLP_ENDPOINT=
# Basic auth credentials for the upstream collector
ENV OTLP_BASIC_AUTH_USERNAME=
ENV OTLP_BASIC_AUTH_PASSWORD=

# Bearer token for the incoming collector
ENV OTLP_RECEIVER_BEARER_TOKEN=

EXPOSE 4317 4318

CMD ["run", "/etc/alloy/config.alloy"]