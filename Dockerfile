FROM ubuntu:24.04 AS builder

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl ca-certificates clang lld git \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh -o /tmp/install.sh \
    && sh /tmp/install.sh \
    && rm -f /tmp/install.sh

ENV PATH="/root/.blood/bin:${PATH}"
ENV BLOOD_CC="clang"

WORKDIR /app
COPY package.blood package.lock main.blood index.html why-blood-in-ai.html ./

RUN blood pkg fetch && blood check && blood test && blood build hello.main -o /app/server

FROM ubuntu:24.04

RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY --from=builder /app/server /app/server
COPY --from=builder /app/index.html /app/index.html
COPY --from=builder /app/why-blood-in-ai.html /app/why-blood-in-ai.html

ENV PORT=8080
EXPOSE 8080

CMD ["/app/server"]
