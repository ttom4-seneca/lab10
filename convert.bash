#!/bin/bash
# Author:Tony Tom
# Date:12 December 2026
# Purpose: To convert all .jpg files in the current directory to .png.
# Usage: ./convert.bash
#

# Populate the array images with all the filenames of all .jpg files in the current directory (without their extension).
images=($(ls *.jpg | cut -d"." -f1))

# For each filename in the array images
for image in "${images[@]}"
do

    # Convert the .jpg file to a .png file
    convert "$image.jpg" "$image.png"

    # Remove the .jpg file
    rm "$image.jpg"

# End for
done

# Indicate that the conversion is complete
echo "Conversion complete."
