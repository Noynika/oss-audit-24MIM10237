#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: NOYNIKA ASRANI
# Registration Number: 24MIM10237
# Course: Open Source Software
# Chosen Software: Python
# ============================================================

# --- Student and project details ---
STUDENT_NAME="NOYNIKA ASRANI"
REG_NO="24MIM10237"
SOFTWARE_CHOICE="Python"

# --- Gather system information using command substitution ---
KERNEL=$(uname -r)                          # Kernel version string
DISTRO=$(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')  # Distro name
USER_NAME=$(whoami)                         # Current logged-in user
HOME_DIR=$HOME                             # Home directory of current user
UPTIME=$(uptime -p)                        # Human-readable uptime
CURRENT_DATE=$(date '+%d %B %Y')           # Formatted current date
CURRENT_TIME=$(date '+%H:%M:%S')           # Current time in HH:MM:SS

# --- Determine the OS license ---
# Linux distributions are typically licensed under GPL v2
OS_LICENSE="GNU General Public License v2 (GPL v2)"

# --- Display the welcome banner ---
echo "========================================================"
echo "          OPEN SOURCE AUDIT — SYSTEM IDENTITY          "
echo "========================================================"
echo ""
echo "  Student   : $STUDENT_NAME"
echo "  Software  : $SOFTWARE_CHOICE"
echo ""
echo "--------------------------------------------------------"
echo "  SYSTEM INFORMATION"
echo "--------------------------------------------------------"
echo "  Distribution : $DISTRO"
echo "  Kernel Ver.  : $KERNEL"
echo "  Current User : $USER_NAME"
echo "  Home Dir     : $HOME_DIR"
echo "  Uptime       : $UPTIME"
echo "  Date         : $CURRENT_DATE"
echo "  Time         : $CURRENT_TIME"
echo ""
echo "--------------------------------------------------------"
echo "  LICENSE INFORMATION"
echo "--------------------------------------------------------"
echo "  This Linux OS is covered under:"
echo "  $OS_LICENSE"
echo ""
echo "  Python (your chosen software) is covered under:"
echo "  Python Software Foundation License (PSF License v2)"
echo "  — a permissive, OSI-approved open source license."
echo "========================================================"
