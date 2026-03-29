#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: Noynika Asrani
# Registration Number: 24MIM10237
# Course: Open Source Software
# Chosen Software: Python
# ============================================================

# --- Set the package name to inspect ---
PACKAGE="python3"

# --- Detect the package manager available on this system ---
# Different Linux distros use different package managers
if command -v rpm &>/dev/null; then
    PKG_MANAGER="rpm"
elif command -v dpkg &>/dev/null; then
    PKG_MANAGER="dpkg"
else
    PKG_MANAGER="unknown"
fi

echo "========================================================"
echo "           FOSS PACKAGE INSPECTOR                      "
echo "========================================================"
echo "  Package to inspect : $PACKAGE"
echo "  Package manager    : $PKG_MANAGER"
echo "--------------------------------------------------------"

# --- Check if the package is installed using if-then-else ---
if [ "$PKG_MANAGER" = "rpm" ]; then
    # RPM-based check (Fedora, RHEL, CentOS)
    if rpm -q $PACKAGE &>/dev/null; then
        echo "  STATUS: $PACKAGE is INSTALLED"
        echo ""
        echo "  Package Details:"
        # Use grep with pipe to filter only relevant fields
        rpm -qi $PACKAGE | grep -E 'Version|License|Summary|Vendor'
    else
        echo "  STATUS: $PACKAGE is NOT installed on this system."
        echo "  To install: sudo dnf install python3"
    fi

elif [ "$PKG_MANAGER" = "dpkg" ]; then
    # DEB-based check (Ubuntu, Debian)
    if dpkg -l $PACKAGE &>/dev/null 2>&1; then
        echo "  STATUS: $PACKAGE is INSTALLED"
        echo ""
        echo "  Package Details:"
        # Use grep with pipe to filter only relevant fields
        dpkg -l $PACKAGE | grep -E '^ii' | awk '{print "  Name: "$2"\n  Version: "$3"\n  Arch: "$4}'
    else
        echo "  STATUS: $PACKAGE is NOT installed on this system."
        echo "  To install: sudo apt install python3"
    fi
else
    # Fallback: try 'which' to check if binary exists in PATH
    if which python3 &>/dev/null; then
        echo "  STATUS: python3 binary found in PATH."
        echo "  Version: $(python3 --version 2>&1)"
    else
        echo "  STATUS: python3 not found on this system."
    fi
fi

echo ""
echo "--------------------------------------------------------"
echo "  PHILOSOPHY NOTE (via case statement)"
echo "--------------------------------------------------------"

# --- case statement: print philosophy note based on package name ---
case $PACKAGE in
    python3|python)
        echo "  Python: Born from a community, shaped by consensus."
        echo "  Guido van Rossum's gift to the world — free, readable,"
        echo "  and endlessly powerful. The PSF ensures it stays that way."
        ;;
    httpd|apache2)
        echo "  Apache: The web server that helped build the open internet."
        echo "  Collaborative, robust, and free for everyone to use."
        ;;
    mysql|mariadb)
        echo "  MySQL: Open source at the heart of millions of apps worldwide."
        echo "  A dual-license model that sparked debate about commercial use."
        ;;
    firefox)
        echo "  Firefox: A nonprofit browser fighting for an open, private web."
        echo "  Proof that community can compete with corporate giants."
        ;;
    vlc)
        echo "  VLC: Built by students in Paris who just wanted to stream video."
        echo "  Plays anything — licensed freely for the world to enjoy."
        ;;
    git)
        echo "  Git: Linus Torvalds built this when proprietary SCMs failed him."
        echo "  Now the backbone of nearly all software development on Earth."
        ;;
    *)
        echo "  This is a FOSS tool — free to use, study, share, and improve."
        echo "  Open source makes the world's software ecosystem possible."
        ;;
esac

echo "========================================================"
