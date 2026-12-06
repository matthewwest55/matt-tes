FROM alpine:3.18 AS fetcher
RUN apk add --no-cache curl tar perl-utils
ENV FUNNEL_VERSION=0.11.12
WORKDIR /workspace
RUN curl -fsSL https://raw.githubusercontent.com/calypr/funnel/develop/install.sh | sh -s -- v${FUNNEL_VERSION} /workspace

FROM ubuntu:22.04
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*
COPY --from=fetcher /workspace/funnel /usr/local/bin/funnel
RUN chmod +x /usr/local/bin/funnel
RUN mkdir -p /opt/funnel/funnel-work-dir /opt/funnel/db
WORKDIR /opt/funnel
EXPOSE 8000 9090
ENTRYPOINT ["funnel"]
