# AI Coding Assistant Container
# Optimized for OrbStack on macOS
# Based on Ubuntu LTS with Claude Code and essential development tools

FROM ubuntu:24.04

# Prevent interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Set locale
ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8

# Install essential packages
RUN apt-get update && apt-get install -y \
    # Core utilities
    curl \
    wget \
    ca-certificates \
    gnupg \
    lsb-release \
    # Git and version control
    git \
    git-lfs \
    # Build essentials for various development tasks
    build-essential \
    # Locale support
    locales \
    # Shell and terminal utilities
    bash-completion \
    # SDKMAN! requirements
    zip \
    unzip \
    # Clean up
    && locale-gen en_US.UTF-8 \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root user for running containers securely
RUN useradd -m -s /bin/bash developer && \
    echo "developer ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Set up working directory
WORKDIR /workspace

# Change ownership of workspace
RUN chown -R developer:developer /workspace

# Switch to non-root user
USER developer

# Set up shell environment and PATH
RUN echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc && \
    git config --global init.defaultBranch main

# Install Claude Code CLI as the developer user
RUN curl -fsSL https://claude.ai/install.sh | bash

# Install uv (Python package and project manager)
RUN curl -LsSf https://astral.sh/uv/install.sh | sh

# Install Python 3.14 using uv
RUN /home/developer/.local/bin/uv python install 3.14

# Install SDKMAN!
RUN curl -s "https://get.sdkman.io" | bash

# Install Java 25 and Maven using SDKMAN!
RUN bash -c "source $HOME/.sdkman/bin/sdkman-init.sh && \
    sdk install java 25-open && \
    sdk install maven 3.9.11 && \
    sdk default java 25-open && \
    sdk default maven 3.9.11"

# Add SDKMAN! to bashrc so it's available in interactive shells
RUN echo 'export SDKMAN_DIR="$HOME/.sdkman"' >> ~/.bashrc && \
    echo '[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"' >> ~/.bashrc

# Default command
CMD ["/bin/bash"]

# Labels for metadata
LABEL org.opencontainers.image.title="AI Coding Assistant Container"
LABEL org.opencontainers.image.description="Secure container for running AI coding assistants with Claude Code"
LABEL org.opencontainers.image.vendor="Custom"
LABEL org.opencontainers.image.base.name="ubuntu:24.04"
