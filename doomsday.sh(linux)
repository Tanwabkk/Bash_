#!/usr/bin/env bash

# Stored release date for Avengers: Doomsday
TARGET_DATE="2026-12-18"
TODAY=$(date +%Y-%m-%d)

read -rp "Enter a start date (YYYY-MM-DD) [default: $TODAY]: " START_DATE

# Default to today's date if the user just presses Enter
START_DATE=${START_DATE:-$TODAY}

# Convert both dates to seconds since Unix epoch
start_sec=$(date -d "$START_DATE" +%s 2>/dev/null)
target_sec=$(date -d "$TARGET_DATE" +%s 2>/dev/null)

# Validate the user's input
if [ -z "$start_sec" ]; then
  echo "Invalid date format. Please use YYYY-MM-DD."
  exit 1
fi

# Calculate days remaining
diff_days=$(( (target_sec - start_sec) / 86400 ))

# Print ASCII Doctor Doom mask using a quoted heredoc
cat << 'EOF'
          .-""""""""-.
        .'            '.
       /   .-""""""-.   \
      |   /  _    _  \   |
      |  |  (o)  (o)  |  |
      |  |     /\     |  |
      |  |   .----.   |  |
       \  \  |====|  /  /
        '. '-.____.-' .'
          '-..____..-'
       [  DOOM AWAITS  ]
EOF

echo ""
echo "Avengers: Doomsday Release : $TARGET_DATE"
echo "Start Date                 : $START_DATE"

if [ "$diff_days" -gt 0 ]; then
  echo "Time Remaining             : $diff_days day(s) until Doomsday!"
elif [ "$diff_days" -eq 0 ]; then
  echo "Time Remaining             : 0 days — Doomsday is TODAY!"
else
  past_days=$(( -diff_days ))
  echo "Status                     : Avengers: Doomsday released $past_days day(s) ago."
fi
