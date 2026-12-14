#Feature 1: Main menu, Getting input folder from the user by Ayush
main_menu() {

    while true; do

        clear

        echo "======================================"
        echo "       AUTOMATIC FILE ORGANIZER"
        echo "======================================"
        echo
        echo "Enter the directory containing your files (q = quit):"
        read -r -p "> " INPUT_DIR

        # return if user enters q
        if [[ "$INPUT_DIR" == "q" ]]; then
            QUIT=true
            return
        fi

        # return if directory doesn't exist
        if [[ ! -d "$INPUT_DIR" ]]; then
            echo
            echo "ERROR: Directory does not exist!"
            read -r -p "Press Enter to try again..."
            continue
        fi

        # return if directory cant be read or executed
        if [[ ! -r "$INPUT_DIR" || ! -x "$INPUT_DIR" ]]; then
            echo
            echo "ERROR: Directory cannot be accessed!"
            read -r -p "Press Enter to try again..."
            continue
        fi

        # return if directory is empty
        has_files=false

        for file in "$INPUT_DIR"/* "$INPUT_DIR"/.[!.]* "$INPUT_DIR"/..?*; do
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

        break

    done
}