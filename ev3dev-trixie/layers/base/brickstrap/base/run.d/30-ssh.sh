#!/bin/bash

set -e

# Allow passing ALL environment variables via ssh
sed 's/\(AcceptEnv\).*/\1 \*/' -i /etc/ssh/sshd_config

# Allow keyboard-interactive passwords (for VS Code extension)
sed 's/^#\?\(KbdInteractiveAuthentication\).*/\1 yes/' -i /etc/ssh/sshd_config
grep -q '^KbdInteractiveAuthentication yes' /etc/ssh/sshd_config
