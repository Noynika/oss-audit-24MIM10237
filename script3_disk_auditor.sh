#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: Noynika Asrani
# Registration Number: 24MIM10237
# Course: Open Source Software
# Chosen Software: Python
# ============================================================

# --- List of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

# --- Python-specific directories to additionally check ---
# These are common install paths for Python on Linux
PYTHON_DIRS=("/usr/lib/python3" "/usr/local/lib/python3" "/etc/python3")

echo "========================================================"
echo "           DISK AND PERMISSION AUDITOR                 "
echo "========================================================"
echo ""
echo "  Auditing standard system directories..."
echo "--------------------------------------------------------"
printf "  %-20s %-25s %-10s\n" "Directory" "Permissions / Owner" "Size"
echo "--------------------------------------------------------"

# --- for loop: iterate over each directory in DIRS array ---
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Extract permissions, owner, and group using ls -ld and awk
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3"/"$4}')
        # Get human-readable disk usage; suppress permission errors with 2>/dev/null
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        printf "  %-20s %-25s %-10s\n" "$DIR" "$PERMS" "$SIZE"
    else
        # Directory does not exist on this system
        printf "  %-20s %s\n" "$DIR" "[does not exist on this system]"
    fi
done

echo ""
echo "--------------------------------------------------------"
echo "  Auditing Python installation directories..."
echo "--------------------------------------------------------"
printf "  %-35s %-25s %-10s\n" "Python Directory" "Permissions / Owner" "Size"
echo "--------------------------------------------------------"

# --- for loop: check Python-specific config directories ---
PYTHON_FOUND=0
for PDIR in "${PYTHON_DIRS[@]}"; do
    # Use wildcard expansion to find versioned directories like /usr/lib/python3.10
    for MATCH in ${PDIR}*; do
        if [ -d "$MATCH" ]; then
            PERMS=$(ls -ld "$MATCH" | awk '{print $1, $3"/"$4}')
            SIZE=$(du -sh "$MATCH" 2>/dev/null | cut -f1)
            printf "  %-35s %-25s %-10s\n" "$MATCH" "$PERMS" "$SIZE"
            PYTHON_FOUND=1
        fi
    done
done

# --- if-then: handle case where Python dirs were not found ---
if [ $PYTHON_FOUND -eq 0 ]; then
    echo "  No Python installation directories found at standard paths."
    echo "  Python may have been installed via pyenv or a custom prefix."
fi

echo ""
echo "--------------------------------------------------------"
echo "  Python Binary Location"
echo "--------------------------------------------------------"
# Locate the python3 binary and show its permissions
if which python3 &>/dev/null; then
    PY_BIN=$(which python3)
    PY_PERMS=$(ls -l "$PY_BIN" | awk '{print $1, $3"/"$4}')
    echo "  Binary : $PY_BIN"
    echo "  Perms  : $PY_PERMS"
    echo "  Version: $(python3 --version 2>&1)"
else
    echo "  python3 binary not found in PATH."
fi

echo "========================================================"
