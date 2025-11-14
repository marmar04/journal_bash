#!/usr/bin/env bash

# Get today's date and filename
today_date=$(date +"%A, %x")
today_filename="$(date +'%Y.%m.%d').md"

# Specify which folder to use
#folder=$(pwd)/journal
folder=$HOME/journal

echo "Journal folder would be in $folder"

# Create the folder if it doesn't exist
if [[ ! -d $folder ]]; then
    echo "Folder doesn't exist"
    echo "Would you like to create the folder? (y/n)"
    read create_folder

    if [[ $create_folder =~ [y,Y] ]]; then
        echo "Creating folder at $folder"
        mkdir -p "$folder"
    fi
fi

# Create a markdown file in the format of yyyy.mm.dd (if not created)
if [[ ! -f "$folder/$today_filename" ]]; then
    echo "Today's file has not been created"
    touch "$folder/$today_filename"
fi

# add first line ($today_date) if empty
if [[ ! -s "$folder/$today_filename" ]]; then
    echo "The file is empty"
    # add first line
    echo -e "$today_date\n\n" >> "$folder/$today_filename"
fi

# open today's date in editor to add entry
$EDITOR $folder/$today_filename
