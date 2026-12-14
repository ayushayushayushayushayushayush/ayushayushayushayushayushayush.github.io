#Feature1: Organizing files individually by Andrew Estrada

get_file_size() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
    stat -f%z "$1"
    else
    stat -c%z "$1"
    fi
}

get_file_type() {
    local="$1"

    case "extension" in
    jpg|jpeg|png|gif|bmp|svg) echo "Images" ;;
        pdf|doc|docx|txt|ppt|pptx|xls|xlsx) echo "Documents" ;;
        mp4|mov|avi|mkv) echo "Videos" ;;
        mp3|wav|aac|flac) echo "Audio" ;;
        zip|rar|7z|tar|gz) echo "Archives" ;;
        html|css|js|java|py|sh|cpp|c) echo "Code" ;;
        *) echo "Other" ;;
    esac
}

get_extension() {
    local filename
    filename=$(basename "$1")

    if [[ "$filename" == *.* && "$filename" != .* ]]; then
    echo "${filename##*.}" | tr '[:upper:]' '[:lower:]'
    else
    echo "No Extension"
    fi
}

move_file() {
    local file="$1"
    local destination="$2"
    local filename
    local new_path
    local counter=1

    filename=$(basename "$file1")
    new_path="$destination/$filename"

    #Prevention for overwriting files with the same name
    while [[ -e "$new_path" ]]; do
    new_path="$destination/${filename%.*}_$counter.${filename##*.}"
    ((counter++))
    done
    mv "$file" "$new_path"
}

organize_files() {

    echo "================================="
    echo "       FILE ORGANIZER"
    echo "================================="

    read -r -p "Enter directory path: " directory

    # Validate directory.
    if [[ ! -d "$directory" ]]; then
        echo "Error: Directory does not exist."
        read -r -p "Press ENTER to return to Main Menu..."
        return
    fi

    echo ""
    echo "Choose sorting option:"
    echo "1. File Size"
    echo "2. File Type"
    echo "3. File Extension"

    read -r -p "Enter your option: " choice

    case "$choice" in
        1) option="File Size" ;;
        2) option="File Type" ;;
        3) option="File Extension" ;;
        *)
            echo "Invalid option."
            read -r -p "Press ENTER to return to Main Menu..."
            return
            ;;
    esac

    # Process files in the selected directory.
    for file in "$directory"/* "$directory"/.[!.]* "$directory"/..?*; do

        # Ignore directories and nonexistent matches.
        [[ -f "$file" ]] || continue

        filename=$(basename "$file")
        extension=$(get_extension "$file")

        case "$choice" in

            1)
                size=$(get_file_size "$file")

                if (( size < 1048576 )); then
                    folder="Small"
                elif (( size < 10485760 )); then
                    folder="Medium"
                else
                    folder="Large"
                fi
                ;;

            2)
                folder=$(get_file_type "$extension")
                ;;

            3)
                folder="$extension"
                folder=$(echo "$folder" | tr ' ' '_')
                ;;
        esac

        destination="$directory/$folder"

        # Create destination folder if necessary.
        mkdir -p "$destination"

        # Move file into its destination.
        move_file "$file" "$destination"

    done
}
