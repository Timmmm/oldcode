FROM ubuntu:20.04

# Prevent interactive prompts during installation
ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies. This is probably way more than needed; ChatGPT made this list.
RUN apt-get update && apt-get install -y \
    wget \
    ca-certificates \
    libgtk-3-0 \
    libnotify4 \
    libnss3 \
    libxss1 \
    libxtst6 \
    xdg-utils \
    libatspi2.0-0 \
    libdrm2 \
    libgbm1 \
    libxcb-dri3-0 \
    libxshmfence1 \
    gpg \
    && rm -rf /var/lib/apt/lists/*

# Download old VSCode.
ARG VSCODE_VERSION=1.73.0
RUN wget -O /tmp/vscode.deb "https://update.code.visualstudio.com/${VSCODE_VERSION}/linux-deb-x64/stable" \
    && apt-get update \
    && apt-get install -y /tmp/vscode.deb \
    && rm /tmp/vscode.deb

# Create a volume for extensions
WORKDIR /extensions

# And for vscode's user-data-dir.
WORKDIR /user
