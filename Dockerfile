
FROM ubuntu:22.04


RUN apt-get update && apt-get install -y \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*


WORKDIR /app

CMD ["sh", "-c", "curl -sSf https://sshx.io/get | sh && sshx -s run"]
