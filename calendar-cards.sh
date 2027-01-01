#!/bin/bash

# Hello World!
# This project parses given iCalendar link/file and generates calendar cards.

# Usage:
# ./calendar-cards.sh <path>

# Copyright (c) 2026, Ömer Rasim Sak <contact@oemersak.me>, All rights reserved.

# ToDo: Check Dependencies

# Check Arguments
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <path>"
    exit 1
fi

# Parse Argument
# Chec Argument Type
if [[ "$1" =~ ^https?:// ]]; then
    # Argument is a URL
    echo "Fetching iCalendar data from URL: $1"
    ical_data=$(curl -s "$1")
    if [ $? -ne 0 ]; then
        echo "Failed to fetch iCalendar data from URL: $1"
        exit 1
    fi
elif [ -f "$1" ]; then
    # Check file existence
    echo "Reading iCalendar data from file: $1"
    ical_data=$(cat "$1")
else
    echo "Enter a valid iCal path"
    exit 1
fi
