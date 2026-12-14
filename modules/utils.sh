
#!/bin/bash

# ==========================================
# FEATURE 2: SHARED UTILITY FUNCTIONS
# By Andrew
# ==========================================

# Get file size in bytes
get_file_size() {

    if [[ "$OSTYPE" == "darwin"* ]]; then
        stat -f%z "$1"
    else
        stat -c%s "$1"
    fi

}

# Get file extension
get_extension() {

    local filename
    filename=$(basename "$1")

    if [[ "$filename" == *.* && "$filename" != .* ]]; then
        echo "${filename##*.}" | tr '[:upper:]' '[:lower:]'
    else
        echo "No Extension"
    fi

}

# Identify file type using extension
get_file_type() {

    local extension="$1"

    case "$extension" in

        jpg|jpeg|png|gif|bmp|svg|webp)
            echo "Images"
            ;;

        pdf|doc|docx|txt|ppt|pptx|xls|xlsx)
            echo "Documents"
            ;;

        mp4|mov|avi|mkv|wmv)
            echo "Videos"
            ;;

        mp3|wav|aac|flac|ogg)
            echo "Audio"
            ;;

        zip|rar|7z|tar|gz)
            echo "Archives"
            ;;

        html|css|js|java|py|sh|cpp|c)
            echo "Code"
            ;;

        *)
            echo "Other"
            ;;

    esac

}

# Move files without overwriting existing files
move_file() {

    local file="$1"
    local destination="$2"
    local filename
    local new_path
    local base
    local ext
    local counter=1

    filename=$(basename "$file")

    new_path="$destination/$filename"

    # Separate filename and extension
    if [[ "$filename" == *.* && "$filename" != .* ]]; then
        base="${filename%.*}"
        ext=".${filename##*.}"
    else
        base="$filename"
        ext=""
    fi

    # Check for duplicate filenames
    while [[ -e "$new_path" ]]; do

        new_path="$destination/${base}_${counter}${ext}"

        ((counter++))

    done

    # Move file
    mv "$file" "$new_path"

}
