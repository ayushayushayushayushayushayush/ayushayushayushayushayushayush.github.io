
#!/bin/bash

# ==========================================
# FEATURE 1: ORGANIZING FILES
# By Andrew
# ==========================================

organize_files() {

    clear

    echo "======================================"
    echo "          ORGANIZING FILES"
    echo "======================================"
    echo

    # Initialize counters
    success=0
    failed=0

    # Process files in the source directory
    for file in "$directory"/* "$directory"/.[!.]* "$directory"/..?*; do

        # Ignore directories and nonexistent files
        [[ -f "$file" ]] || continue

        # Ignore files that cannot be read
        if [[ ! -r "$file" ]]; then
            echo "Cannot read file: $(basename "$file")"
            ((failed++))
            continue
        fi

        filename=$(basename "$file")
        extension=$(get_extension "$file")

        # Determine destination folder
        case "$SORT_METHOD" in

            # Sort by file size
            size)

                size=$(get_file_size "$file")

                if [[ $? -ne 0 ]]; then
                    echo "Could not determine size: $filename"
                    ((failed++))
                    continue
                fi

                if (( size < 1048576 )); then
                    folder="Small"

                elif (( size < 10485760 )); then
                    folder="Medium"

                else
                    folder="Large"

                fi

                ;;

            # Sort by file type
            type)

                folder=$(get_file_type "$extension")

                ;;

            # Sort by file extension
            extension)

                folder=$(echo "$extension" | tr ' ' '_')

                ;;

            *)
                echo "Invalid sorting method!"
                return 1
                ;;

        esac

        # Create destination folder
        destination_folder="$output_dir/$folder"

        if ! mkdir -p "$destination_folder"; then
            echo "Failed to create folder: $folder"
            ((failed++))
            continue
        fi

        # Move file into destination folder
        if move_file "$file" "$destination_folder"; then

            echo "Successfully moved: $filename -> $folder"

            ((success++))

        else

            echo "Failed to move: $filename"

            ((failed++))

        fi

    done

    echo
    echo "File organization process finished!"

}
