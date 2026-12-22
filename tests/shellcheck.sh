#!/bin/bash
set -euo pipefail
echo "Running shellcheck on all shell scripts..."
shellcheck ./*.sh
echo "ShellCheck passed!"
