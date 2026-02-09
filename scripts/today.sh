#!/bin/bash
# today.sh - Temporal context for Claude at session start
# Provides date, time, day of week, and week number

NOW=$(date '+%Y-%m-%d %H:%M %Z')
DAY_NAME=$(date '+%A')
WEEK_NUM=$(date '+%V')
YEAR=$(date '+%Y')
DAY_OF_WEEK=$(date '+%u')  # 1=Monday, 7=Sunday

echo "=== Temporal Context ==="
echo "Now: $NOW ($DAY_NAME)"
echo "Week $WEEK_NUM of $YEAR"
echo "Day $DAY_OF_WEEK of week (1=Mon, 7=Sun)"
