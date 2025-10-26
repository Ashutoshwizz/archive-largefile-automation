# 🧩 Archive Large Files Automation Script

This project automates the process of finding, compressing, and archiving large files in a specified directory using a Bash script and a daily cron job.

---

## 🚀 Project Overview

The script performs the following tasks:

1. **Checks** if the given directory exists.
2. **Creates** an `archive` folder inside it (if not already present).
3. **Finds all files larger than 20MB** (excluding files already in `archive`).
4. **Compresses** these files using `gzip`.
5. **Moves** the compressed files into the `archive` folder.
6. Optionally, the script can be **scheduled with cron** to run automatically every day.

This is a simple yet effective Linux automation example for file management and system maintenance.

---

## 🧠 How It Works

### Script: `archive_big_files.sh`

```bash
#!/bin/bash

# give your directory path here
DIRPATH="/home/yyyyyy/xxxxxx"

# Checking if directory exists
if [ ! -d "$DIRPATH" ]; then
    echo "Directory $DIRPATH does not exist!"
    exit 1
fi

# Making archive folder in your give directory path
archivedir="$DIRPATH/archive"
mkdir -p "$archivedir"

# Find files larger than 20MB excluding archive folder
largefiles=$(find "$DIRPATH" -type f -size +20M ! -path "$archivedir/*")

# Loop through each file
for file in $largefiles; do
    gzip "$file"
    if [ $? -eq 0 ]; then
        mv "$file.gz" "$archivedir/"
        echo "Compressed and moved: $file"
    else
        echo "Failed to compress: $file"
    fi
done

echo "All files larger than 20MB have been compressed and moved to $archivedir"
