FROM ubuntu:24.04

RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    python3-pip python3-venv sshpass lftp rsync openssh-client && \
    rm -rf /var/lib/apt/lists/*

RUN python3 -m venv /opt/ansible
ENV PATH="/opt/ansible/bin:$PATH"

RUN pip install --no-cache-dir ansible-core==2.18.20 pywinrm==0.5.0

COPY ./ansible/requirements_311.yml requirements.yml

RUN ansible-galaxy install -r requirements.yml
