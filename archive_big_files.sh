#!/bin/bash

DIRPATH="/home/ashutosh/project"

# checking id directory exists or not

if [ ! -d "$DIRPATH" ];
then
	echo "Directory $DIRPATH does not exists!"
	exit 1
fi

#making archive folder
#
archivedir="$DIRPATH/archive"
mkdir -p "$archivedir"

largefiles=$(find "$DIRPATH" -type f -size +20M ! -path "$archivedir/*")


for file in $largefiles; do
	gzip "$file"
  if [ $? -eq 0 ]; 
  then
    echo "Compressed: $file"
    mv "$file.gz" "$archivedir/"
  else
    echo "Failed to compress: $file"
  fi
done

echo "All files larger than 20MB have been compressed and moved to $archivedir"


