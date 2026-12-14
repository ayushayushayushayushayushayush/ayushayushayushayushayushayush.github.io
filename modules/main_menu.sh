
#!/bin/bash

# ==========================================
# FEATURE 1: MAIN MENU
# Getting input folder from the user
# By Ayush
# ==========================================

main_menu() {

    while true; do

        clear

        echo "======================================"
        echo "       AUTOMATIC FILE ORGANIZER"
        echo "======================================"
        echo
        echo "Enter the directory containing your files (q = quit):"
        read -r -p "> " INPUT_DIR

        # Return if user enters q
        if [[ "$INPUT_DIR" == "q" || "$INPUT_DIR" == "Q" ]]; then
            QUIT=true
            return 1
        fi

        # Check if directory exists
        if [[ ! -d "$INPUT_DIR" ]]; then
            echo
            echo "ERROR: Directory does not exist!"
            read -r -p "Press Enter to try again..."
            continue
        fi

        # Check if directory can be accessed and written to
        if [[ ! -r "$INPUT_DIR" || ! -x "$INPUT_DIR" || ! -w "$INPUT_DIR" ]]; then
            echo
            echo "ERROR: Directory cannot be accessed or modified!"
            read -r -p "Press Enter to try again..."
            continue
        fi

        # Convert directory to absolute path
        directory="$(cd -- "$INPUT_DIR" && pwd -P)"

        # Check if directory contains readable files
        has_files=false

        for file in "$directory"/* "$directory"/.[!.]* "$directory"/..?*; do

            if [[ -f "$file" && -r "$file" ]]; then
                has_files=true
                break
            fi

        done

        if [[ "$has_files" == false ]]; then
            echo
            echo "ERROR: No readable files found!"
            read -r -p "Press Enter to try again..."
            continue
        fi

        echo
        echo "Directory successfully validated!"
        sleep 1

        return 0

    done
}
