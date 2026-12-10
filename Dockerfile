ARG ACCOUNT_ID=1
FROM ${ACCOUNT_ID}.dkr.ecr.eu-west-1.amazonaws.com/echo/dynamic:latest

RUN apt-get update && apt-get upgrade -y libssl3t64 perl-base && apt-get clean && rm -rf /var/lib/apt/lists/*

COPY assets/ /assets

ENTRYPOINT ["/usr/bin/port-k8s-exporter"]

COPY port-k8s-exporter /usr/bin/port-k8s-exporter