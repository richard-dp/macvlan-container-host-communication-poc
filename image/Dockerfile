FROM ubuntu:latest AS network-test

# Download external dependencies
RUN <<EOF
    apt-get update
    apt-get upgrade -y
    apt-get install -y apt-utils bash
EOF

RUN apt-get install -y iputils-ping
RUN apt-get install -y curl
RUN apt-get install -y nmap ncat

WORKDIR /root

SHELL [ "/bin/bash" ]

ENTRYPOINT [ "/bin/bash" ]
