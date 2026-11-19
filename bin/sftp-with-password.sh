#! /bin/bash

# Wrapper around sftp that will prompt you for a password (bypasses all the openssh ~/.ssh/config stuff)

# Usage:
#   sftp-with-password.sh <usual sftp args>
sftp -F /dev/null -o PubkeyAuthentication=no -o IdentityAgent=none "$@"
