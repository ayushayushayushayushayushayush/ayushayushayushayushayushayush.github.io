
#!/bin/bash

# ==========================================
# FEATURE 2: COMPLETION SCREEN
# By Matthew
# ==========================================

completion_screen() {

    clear
    echo
    echo "========================================="
    echo "             SORTING RESULTS"
    echo "========================================="
    echo

    echo "Files successfully sorted in:"
    echo "$output_dir"

    echo
    echo "Sorting method: $SORT_OPTION"
    echo


    echo "Successfully sorted: $success files"
    echo "Failed to sort: $failed files"

    echo "========================================="

    if (( failed == 0 )); then

        echo "All files were sorted successfully!"

    else

        echo "Some files could not be sorted."

    fi

    echo "========================================="

    read -r -p "Press ENTER to return to Main Menu..."

}
