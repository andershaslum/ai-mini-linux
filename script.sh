#!/bin/bash
set -euo pipefail
#
# Description: Collect basic Linux system information
# Author: Anders
# Last Update: 2026-12-22
#
# DATA COLLECTION:
# The script prints system data to the terminal (stdout).
# No data is stored persistently or sent over the network.
# - User identity: $USER, id
# - System status: uptime
# - Account inventory: /etc/passwd (lists system accounts with shell access)
# - Session: who
# - System fingerprint: uname -a, hostnamectl
# - Storage: lsblk
# - Network: ip a, ss -tulpn (requires root for full details)
#
# NOTE: The script does not collect secrets (e.g., passwords, tokens).
#       Do not share the script's output publicly.

# ANSI Color codes
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'  # Reset color

# Clear screen if possible
clear 2>/dev/null || true

# ASCII banner
printf '%b%s%b\n' "$CYAN"   '  +--------------------------------------------------------------------------+' "$NC"
printf '%b%s%b\n' "$GREEN"  '  |   ___  __   __  ___   _____   ___   __  __   ___   _   _   ___    ___    |' "$NC"
printf '%b%s%b\n' "$CYAN"   '  |  / __| \ \ / / / __| |_   _| | __| |  \/  | |_ _| | \ | | | __|  / _ \   |' "$NC"
printf '%b%s%b\n' "$GREEN"  '  |  \__ \  \ V /  \__ \   | |   | _|  | |\/| |  | |  |  \| | | _|  | (_) |  |' "$NC"
printf '%b%s%b\n' "$CYAN"   '  |  |___/   |_|   |___/   |_|   |___| |_|  |_| |___| |_|\__| |_|    \___/   |' "$NC"
printf '%b%s%b\n' "$GREEN"  '  |                              L  I  N  U  X                               |' "$NC"
printf '%b%s%b\n' "$CYAN"   '  +--------------------------------------------------------------------------+' "$NC"

printf '\n%b%s%b\n' "$GREEN"   '[*] --- ACTIVE USER --- [*]' "$NC"
printf '%b%s%b\n' "$YELLOW" "${USER:-unknown}" "$NC"

printf '\n%b%s%b\n' "$GREEN"   '[*] --- ID AND GROUPS --- [*]' "$NC"
id

printf '\n%b%s%b\n' "$GREEN"   '[*] --- SYSTEM UPTIME --- [*]' "$NC"
uptime

printf '\n%b%s%b\n' "$GREEN"   '[*] --- SHELL ACCOUNTS --- [*]' "$NC"
grep "sh$" /etc/passwd || true

printf '\n%b%s%b\n' "$GREEN"   '[*] --- LOGGED IN USERS --- [*]' "$NC"
who

printf '\n%b%s%b\n' "$GREEN"   '[*] --- SYSTEM INFORMATION --- [*]' "$NC"
uname -a

printf '\n%b%s%b\n' "$GREEN"   '[*] --- HOSTNAME AND OS --- [*]' "$NC"
hostnamectl

printf '\n%b%s%b\n' "$GREEN"   '[*] --- STORAGE DEVICES --- [*]' "$NC"
lsblk

printf '\n%b%s%b\n' "$GREEN"   '[*] --- NETWORK AND IP --- [*]' "$NC"
ip a

printf '\n%b%s%b\n' "$GREEN"   '[*] --- NETWORK CONNECTIONS --- [*]' "$NC"
if [[ $EUID -ne 0 ]]; then
   printf '%b%s%b\n' "$YELLOW" "[!] Note: Run as root to see process information for connections" "$NC"
   ss -tuln 2>/dev/null || true
else
   ss -tulpn
fi

printf '\n%b%s%b\n' "$CYAN"   '==========================================================================' "$NC"
printf '%b%s%b\n' "$CYAN"   '                                 DONE!                                    ' "$NC"
printf '%b%s%b\n' "$CYAN"   '==========================================================================' "$NC"
