# Dockerfile
FROM jenkins/jenkins:lts

# Switch to root to install extra tools (optional)
USER root

# Install useful tools inside Jenkins container (optional)
RUN apt-get update && apt-get install -y \
    docker.io \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

# Switch back to Jenkins user
USER jenkins
