FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y \
    python3 python3-pip python3-venv git openssh-server curl sudo \
    && rm -rf /var/lib/apt/lists/*
RUN echo "PermitRootLogin yes" >> /etc/ssh/sshd_config && \
    echo "PasswordAuthentication yes" >> /etc/ssh/sshd_config
RUN echo 'root:rahasia123' | chpasswd
EXPOSE 22
CMD ["/usr/sbin/sshd", "-D"]
