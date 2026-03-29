#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: Noynika Asrani
# Registration Number: 24MIM10237
# Course: Open Source Software
# Chosen Software: Python
# ============================================================

# --- Alias concept demonstration ---
# In a real shell session, you could run: alias today='date "+%d %B %Y"'
# Here we demonstrate the same idea using a function (aliases don't export to scripts)
today() {
    date '+%d %B %Y'    # Returns formatted date like "29 March 2026"
}

echo "========================================================"
echo "         OPEN SOURCE MANIFESTO GENERATOR               "
echo "========================================================"
echo ""
echo "  Answer three questions to generate your personal"
echo "  open source philosophy statement."
echo ""
echo "--------------------------------------------------------"

# --- Read user input interactively using read -p ---
read -p "  1. Name one open-source tool you use every day: " TOOL
echo ""
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
echo ""
read -p "  3. Name one thing you would build and share freely: " BUILD
echo ""

# --- Capture current date using command substitution ---
DATE=$(today)

# --- Output filename: personalised with current username ---
OUTPUT="manifesto_$(whoami).txt"

# --- String concatenation: compose manifesto paragraph ---
# The >> operator appends to file; > creates/overwrites
LINE1="OPEN SOURCE MANIFESTO"
LINE2="Generated on: $DATE"
LINE3=""
LINE4="I believe in the power of open software. Every day, I rely on $TOOL —"
LINE5="a tool built freely by people who believed that knowledge belongs to everyone."
LINE6="To me, freedom means $FREEDOM. Not just the freedom to use software, but the"
LINE7="freedom to understand it, to change it, and to share those changes with the world."
LINE8=""
LINE9="In the spirit of the open source movement, I commit to one day building $BUILD"
LINE10="and releasing it under a free and open license — so that others may stand on"
LINE11="my work as I have stood on the work of those before me."
LINE12=""
LINE13="Open source is not just a development model. It is a philosophy."
LINE14="It is the belief that humanity progresses faster when it builds together."
LINE15=""
LINE16="Signed: $(whoami) | $DATE"

# --- Write the manifesto to the output file ---
# First clear/create the file with >, then append lines with >>
echo "$LINE1" > "$OUTPUT"
echo "$LINE2" >> "$OUTPUT"
echo "$LINE3" >> "$OUTPUT"
echo "$LINE4" >> "$OUTPUT"
echo "$LINE5" >> "$OUTPUT"
echo "$LINE6" >> "$OUTPUT"
echo "$LINE7" >> "$OUTPUT"
echo "$LINE8" >> "$OUTPUT"
echo "$LINE9" >> "$OUTPUT"
echo "$LINE10" >> "$OUTPUT"
echo "$LINE11" >> "$OUTPUT"
echo "$LINE12" >> "$OUTPUT"
echo "$LINE13" >> "$OUTPUT"
echo "$LINE14" >> "$OUTPUT"
echo "$LINE15" >> "$OUTPUT"
echo "$LINE16" >> "$OUTPUT"

echo "--------------------------------------------------------"
echo "  Manifesto saved to: $OUTPUT"
echo "--------------------------------------------------------"
echo ""

# --- Display the saved manifesto using cat ---
cat "$OUTPUT"

echo ""
echo "========================================================"
