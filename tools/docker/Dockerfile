FROM eclipse-temurin:21-jdk-jammy AS builder

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    python3 \
    build-essential \
    mosquitto mosquitto-clients \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /opt && cd /opt \
    && git clone https://github.com/whitepail/sedona64.git

WORKDIR /opt/sedona64

SHELL ["/bin/bash", "-c"]
RUN source adm/unix/init.sh; python3 adm/makedev.py --test none --platform platforms/src/generic/unix/generic-unix64.xml --scode scode/unix64-test.xml
RUN source adm/unix/init.sh; python3 adm/testreport.py --suite sedonac -- bin/sedonac.sh -test
RUN mosquitto -d; source adm/unix/init.sh; python3 adm/testreport.py --suite svm -- bin/svm scode/unix64-test.scode -test

FROM eclipse-temurin:21-jdk-jammy
COPY --from=builder /opt/sedona64 /opt/sedona64
SHELL ["/bin/bash", "-c"]
RUN mkdir -p /app; chmod +x /opt/sedona64/tools/docker/entrypoint.sh
ENTRYPOINT ["/opt/sedona64/tools/docker/entrypoint.sh"]
WORKDIR /app
EXPOSE  8080 1876/udp