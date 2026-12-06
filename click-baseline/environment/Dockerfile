FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        git ca-certificates python3 python3-venv python3-pip \
    && rm -rf /var/lib/apt/lists/*

# Click 8.2.1: tag object d444369..., peeled commit below.
ARG CLICK_COMMIT=fd183b2ced1cb5857784fe7fb22f4982f671f098
WORKDIR /app
RUN git clone https://github.com/pallets/click.git /app/click \
    && git -C /app/click checkout --detach ${CLICK_COMMIT} \
    && test "$(git -C /app/click rev-parse HEAD)" = "${CLICK_COMMIT}"

WORKDIR /app/click
