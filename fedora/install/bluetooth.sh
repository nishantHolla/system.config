#!/bin/sh

set -euo pipefail
set -x


sudo dnf install bluez bluez-tools
sudo systemctl enable --now bluetooth.service
