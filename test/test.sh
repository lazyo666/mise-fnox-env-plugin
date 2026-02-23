#!/bin/bash
# test/test.sh
set -e

echo "Testing plugin functionality..."

# Install plugin locally
mise plugin install mise-fnox-env-plugin .

# Test basic functionality
if [[ "$(mise ls-remote mise-fnox-env-plugin)" == "" ]]; then
    echo "ERROR: No versions available"
    exit 1
fi

# Test installation
echo "Testing installation..."
mise install mise-fnox-env-plugin@latest

# Test execution
echo "Testing execution..."
mise exec mise-fnox-env-plugin:tool -- --version

# Clean up
echo "Cleaning up..."
mise plugin remove mise-fnox-env-plugin

echo "All tests passed!"