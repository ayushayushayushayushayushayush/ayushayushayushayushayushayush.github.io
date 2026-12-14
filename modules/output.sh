
#!/bin/bash

# ==========================================
# FEATURE 2: OUTPUT DIRECTORY
# By Matthew
# ==========================================

output_menu() {

    clear

    echo "======================================"
    echo "          OUTPUT DIRECTORY"
    echo "======================================"
    echo
    echo "1. Select Existing Output Directory"
    echo "2. Automatically Create Output Directory"
    echo

    while true; do

        read -r -p "Select an option: " OUTPUT_CHOICE

        case "$OUTPUT_CHOICE" in

            # User-selected output directory
            1)

                while true; do

                    read -e -r -p "Enter output directory: " output_dir

                    if [[ ! -d "$output_dir" ]]; then
                        echo "ERROR: Directory does not exist!"
                        continue
                    fi

                    if [[ ! -w "$output_dir" || ! -x "$output_dir" ]]; then
                        echo "ERROR: Directory cannot be modified!"
                        continue
                    fi

                    # Convert to absolute path
                    output_dir="$(cd -- "$output_dir" && pwd -P)"

                    # Prevent output from being source directory
                    if [[ "$output_dir" == "$directory" ]]; then
                        echo "ERROR: Output cannot be the source directory!"
                        continue
                    fi

                    # Prevent output from being inside source directory
                    if [[ "$output_dir" == "$directory/"* ]]; then
                        echo "ERROR: Output cannot be inside the source directory!"
                        continue
                    fi

                    break

                done

                break
                ;;

            # Automatically create output directory
            2)

                output_dir="$directory/Organized_Files"

                if ! mkdir -p "$output_dir"; then
                    echo "ERROR: Unable to create output directory!"
                    return 1
                fi

                echo
                echo "Output directory created successfully!"
                echo "$output_dir"

                break
                ;;

            *)
                echo "Invalid selection! Please choose 1 or 2."
                ;;

        esac

    done

    echo
    read -r -p "Press Enter to begin organizing..."

    return 0
}
