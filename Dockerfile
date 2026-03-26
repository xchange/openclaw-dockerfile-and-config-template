FROM debian:trixie-slim

ENV TZ="Asia/Shanghai"
ENV DEBIAN_FRONTEND=noninteractive
RUN sed -i 's|deb.debian.org|mirrors.aliyun.com|g' /etc/apt/sources.list.d/debian.sources && \
    sed -i 's|security.debian.org|mirrors.aliyun.com|g' /etc/apt/sources.list.d/debian.sources && \
    apt-get update && \
    apt-get upgrade -y && \
    apt-get install -y --no-install-recommends curl ca-certificates gnupg sudo bash tzdata && \
    ln -fs /usr/share/zoneinfo/Asia/Shanghai /etc/localtime && \
    dpkg-reconfigure --frontend noninteractive tzdata && \
    curl -fsSL https://deb.nodesource.com/setup_24.x | bash - && \
    apt-get install -y --no-install-recommends nodejs && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash claw
RUN mkdir -p /home/claw/.openclaw && \
    chown -R claw:claw /home/claw/.openclaw
USER claw
WORKDIR /home/claw
ENV PATH="/home/claw/.openclaw/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

RUN npm config set prefix ~/.npm-global && \
    export PATH="$HOME/.npm-global/bin:$PATH" && \
    npm install -g openclaw
ENV PATH="/home/claw/.npm-global/bin:${PATH}"

CMD ["openclaw", "gateway", "--port", "23456"]

