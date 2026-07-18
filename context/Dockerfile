# ==========================================
# Google Antigravity CLI Isolated Sandbox
# ==========================================
FROM node:22-bookworm

# Avoid interactive prompts during apt package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install core utilities and agent runtime dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    ca-certificates \
    git \
    sudo \
    vim \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root developer user for safe agent execution
ARG USERNAME=developer
ARG USER_UID=1000
ARG USER_GID=1000

RUN userdel node && groupadd --gid $USER_GID $USERNAME \
    && useradd --uid $USER_UID --gid $USER_GID -m $USERNAME \
    && echo "$USERNAME ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/$USERNAME \
    && chmod 0440 /etc/sudoers.d/$USERNAME

USER $USERNAME
WORKDIR /workspace

# Install the Antigravity CLI via the official installation wrapper script
RUN curl -fsSL https://antigravity.google/cli/install.sh | bash

# Ensure the agy binary path is explicitly exposed to the environment
ENV PATH="/home/${USERNAME}/.local/bin:${PATH}"

# Default entry point fires up the TUI environment directly
CMD ["agy"]
