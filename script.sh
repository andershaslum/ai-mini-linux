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

echo
echo -e "${GREEN}[*] --- Aktiv user --- [*]${NC}"
echo -e "${YELLOW}${USER:-unknown}${NC}"

echo
echo -e "${GREEN}[*] --- ID och grupper --- [*]${NC}"
id

echo
echo -e "${GREEN}[*] --- Systemets uptime --- [*]${NC}"
uptime

echo
echo -e "${GREEN}[*] --- Konton med shell --- [*]${NC}"
grep "sh$" /etc/passwd || true

echo
echo -e "${GREEN}[*] --- Visar inloggade användare --- [*]${NC}"
who

echo
echo -e "${GREEN}[*] --- Information om kernel, OS, arkitektur --- [*]${NC}"
uname -a

echo
echo -e "${GREEN}[*] --- Visar värdnamn, arkitektur, OS, VM(?) m.m. --- [*]${NC}"
hostnamectl

echo
echo -e "${GREEN}[*] --- Listar lagringsenheter --- [*]${NC}"
lsblk

echo
echo -e "${GREEN}[*] --- Visar IP, nätverkskort, Default Gateway --- [*]${NC}"
ip a

echo
echo -e "${GREEN}[*] --- Visar nätverksanslutningar & portar som lyssnar lokalt --- [*]${NC}"
ss -tulpn

echo
echo -e "${CYAN}==================================${NC}"
echo -e "${CYAN}          KLART!${NC}"
echo -e "${CYAN}==================================${NC}"
