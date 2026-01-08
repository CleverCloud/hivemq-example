#!/bin/bash

HIVEMQ_DEFAULT_VERSION=2025.5
HIVEMQ_FILE_RBAC_DEFAULT_VERSION=4.6.9

HIVEMQ_URL=https://github.com/hivemq/hivemq-community-edition/releases/download/${HIVEMQ_DEFAULT_VERSION}/hivemq-ce-${HIVEMQ_DEFAULT_VERSION}.zip
HIVEMQ_FILE_RBAC_URL=https://github.com/hivemq/hivemq-file-rbac-extension/releases/download/${HIVEMQ_FILE_RBAC_DEFAULT_VERSION}/hivemq-file-rbac-extension-${HIVEMQ_FILE_RBAC_DEFAULT_VERSION}.zip

echo "Downloading HiveMQ and File Role Based Access Control Extension..."

# Download HiveMQ
wget -qO hivemq.zip ${HIVEMQ_URL}
wget -qO hivemq-file-rbac-extension.zip ${HIVEMQ_FILE_RBAC_URL}

# Unzip HiveMQ into the bin/
unzip -joq hivemq.zip -d bin

# Unzip HiveMQ File Role Based Access Control Extension
mkdir extensions
unzip -q hivemq-file-rbac-extension.zip -d extensions

# Clean up
rm hivemq.zip
rm hivemq-file-rbac-extension.zip
rm bin/config*
rm bin/hivemq-allow-all-extension-*.jar

echo -e "\033[32m✓\033[0m HiveMQ and File Role Based Access Control Extension downloaded successfully"
