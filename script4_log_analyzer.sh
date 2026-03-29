#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: Noynika Asrani
# Registration Number: 24MIM10237
# Course: Open Source Software
# Chosen Software: Python
# Usage: ./script4_log_analyzer.sh /path/to/logfile [keyword]
# Example: ./script4_log_analyzer.sh /var/log/syslog error
# ============================================================

# --- Accept command-line arguments ---
# $1 = path to log file
# $2 = keyword to search for (defaults to "error" if not provided)
LOGFILE=$1
KEYWORD=${2:-"error"}   # Default keyword is 'error' if not supplied

# --- Counters for matched and total lines ---
COUNT=0
TOTAL=0

echo "========================================================"
echo "               LOG FILE ANALYZER                       "
echo "========================================================"

# --- Validate that a log file argument was passed ---
if [ -z "$LOGFILE" ]; then
    echo "  ERROR: No log file specified."
    echo "  Usage: $0 /path/to/logfile [keyword]"
    exit 1
fi

# --- do-while style retry: check for empty or missing file ---
# Attempt to locate file up to 2 fallback paths if first is missing
RETRY=0
MAX_RETRY=2
FALLBACKS=("/var/log/syslog" "/var/log/messages")

while [ ! -f "$LOGFILE" ] && [ $RETRY -lt $MAX_RETRY ]; do
    echo "  WARNING: '$LOGFILE' not found. Trying fallback $((RETRY+1))..."
    LOGFILE="${FALLBACKS[$RETRY]}"   # Try next fallback path
    RETRY=$((RETRY + 1))
done

# --- Final check after retries ---
if [ ! -f "$LOGFILE" ]; then
    echo "  ERROR: No valid log file found after $MAX_RETRY retries."
    echo "  Please provide a valid log file path as the first argument."
    exit 1
fi

echo "  Log file : $LOGFILE"
echo "  Keyword  : '$KEYWORD'"
echo "--------------------------------------------------------"

# --- while-read loop: read the log file line by line ---
while IFS= read -r LINE; do
    TOTAL=$((TOTAL + 1))    # Increment total line count

    # --- if-then: check if this line contains the keyword (case-insensitive) ---
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))   # Increment match counter
    fi

done < "$LOGFILE"

# --- Print summary ---
echo ""
echo "  RESULTS"
echo "  -------"
echo "  Total lines scanned : $TOTAL"
echo "  Keyword matches     : $COUNT"
echo ""

# --- Show last 5 matching lines using grep and tail ---
echo "--------------------------------------------------------"
echo "  LAST 5 LINES MATCHING '$KEYWORD':"
echo "--------------------------------------------------------"
MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" 2>/dev/null | tail -5)

# --- if-then: handle case where no matches were found ---
if [ -z "$MATCHES" ]; then
    echo "  No lines matched the keyword '$KEYWORD'."
else
    # Print each matching line with indentation
    echo "$MATCHES" | while IFS= read -r MATCH_LINE; do
        echo "  >> $MATCH_LINE"
    done
fi

echo "========================================================"
