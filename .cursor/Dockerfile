# Dockerfile for Cloud Agents
# This provides the base environment for cloud agents.
# Code will be cloned by the agent, so we don't copy it here.

FROM node:20-slim

# Install system dependencies and development tools
RUN apt-get update && apt-get install -y \
    git \
    curl \
    wget \
    vim \
    build-essential \
    python3 \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root user with home directory
RUN useradd -m -s /bin/bash ubuntu

# Set user and working directory to home
USER ubuntu
WORKDIR /home/ubuntu

# Install global npm tools that might be useful
USER root
RUN npm install -g npm@latest typescript tsx concurrently

# Switch back to ubuntu user
USER ubuntu

# Default command
CMD ["/bin/bash"]

