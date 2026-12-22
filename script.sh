#!/bin/bash
set -euo pipefail
#
# Beskrivning: Samlar in grundläggande systeminformation för Linux
# Author: Anders
# Last Update: 2026-12-08
#
# DATAINSAMLING:
# Skriptet skriver ut systemdata till terminalen (stdout).
# Ingen data lagras permanent eller skickas över nätverket.
# - Användaridentitet: $USER, id
# - Systemstatus: uptime
# - Konto-inventering: /etc/passwd (konton med shell)
# - Session: who
# - System fingerprint: uname -a, hostnamectl
# - Lagring: lsblk
# - Nätverk: ip a, ss -tulpn
#
# OBS: Skriptet samlar inte in hemligheter (t.ex. lösenord, tokens).
#      Dela inte skriptets utdata offentligt/externt.

# Färgkoder för utdata i terminalen
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'  # Återställer färg

# Rensa skärmen och skriv ut en tydlig banner
clear 2>/dev/null || true

# ASCII-banner för SYSTEMINFO LINUX
printf '%b%s%b\n' "$CYAN"   '  +--------------------------------------------------------------------------+' "$NC"
printf '%b%s%b\n' "$GREEN"  '  |   ___  __   __  ___   _____   ___   __  __   ___   _   _   ___    ___    |' "$NC"
printf '%b%s%b\n' "$CYAN"   '  |  / __| \ \ / / / __| |_   _| | __| |  \/  | |_ _| | \ | | | __|  / _ \   |' "$NC"
printf '%b%s%b\n' "$GREEN"  '  |  \__ \  \ V /  \__ \   | |   | _|  | |\/| |  | |  |  \| | | _|  | (_) |  |' "$NC"
printf '%b%s%b\n' "$CYAN"   '  |  |___/   |_|   |___/   |_|   |___| |_|  |_| |___| |_|\__| |_|    \___/   |' "$NC"
printf '%b%s%b\n' "$GREEN"  '  |                              L  I  N  U  X                               |' "$NC"
printf '%b%s%b\n' "$CYAN"   '  +--------------------------------------------------------------------------+' "$NC"

printf '\n%b%s%b\n' "$GREEN"   '[*] --- AKTIV ANVÄNDARE --- [*]' "$NC"
printf '%b%s%b\n' "$YELLOW" "${USER:-unknown}" "$NC"

printf '\n%b%s%b\n' "$GREEN"   '[*] --- ID OCH GRUPPER --- [*]' "$NC"
id

printf '\n%b%s%b\n' "$GREEN"   '[*] --- SYSTEMETS UPTIME --- [*]' "$NC"
uptime

printf '\n%b%s%b\n' "$GREEN"   '[*] --- KONTON MED SHELL --- [*]' "$NC"
grep "sh$" /etc/passwd || true

printf '\n%b%s%b\n' "$GREEN"   '[*] --- INLOGGADE ANVÄNDARE --- [*]' "$NC"
who

printf '\n%b%s%b\n' "$GREEN"   '[*] --- SYSTEMINFORMATION --- [*]' "$NC"
uname -a

printf '\n%b%s%b\n' "$GREEN"   '[*] --- VÄRDNAMN OCH OS --- [*]' "$NC"
hostnamectl

printf '\n%b%s%b\n' "$GREEN"   '[*] --- LAGRINGSENHETER --- [*]' "$NC"
lsblk

printf '\n%b%s%b\n' "$GREEN"   '[*] --- NÄTVERK OCH IP --- [*]' "$NC"
ip a

printf '\n%b%s%b\n' "$GREEN"   '[*] --- NÄTVERKSANSLUTNINGAR --- [*]' "$NC"
ss -tulpn

printf '\n%b%s%b\n' "$CYAN"   '==========================================================================' "$NC"
printf '%b%s%b\n' "$CYAN"   '                                 KLART!                                   ' "$NC"
printf '%b%s%b\n' "$CYAN"   '==========================================================================' "$NC"
