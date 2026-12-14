
#!/bin/bash

# ==========================================
# AUTOMATIC FILE ORGANIZER
# MAIN PROGRAM
# ==========================================

# Find project directory
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
MODULE_DIR="$SCRIPT_DIR/modules"

# Import all modules
source "$MODULE_DIR/utils.sh"
source "$MODULE_DIR/main_menu.sh"
source "$MODULE_DIR/sorting.sh"
source "$MODULE_DIR/output.sh"
source "$MODULE_DIR/organizer.sh"
source "$MODULE_DIR/completion.sh"

# ==========================================
# MAIN APPLICATION LOOP
# ==========================================

while true; do

    QUIT=false

    # Step 1: Get and validate directory
    if ! main_menu; then
        if [[ "$QUIT" == true ]]; then
            break
        fi
        continue
    fi

    # Step 2: Select sorting method
    if ! sorting_menu; then
        if [[ "$QUIT" == true ]]; then
            break
        fi
        continue
    fi

    # Step 3: Select output directory
    if ! output_menu; then
        continue
    fi

    # Step 4: Organize files
    organize_files

    # Step 5: Display completion screen
    completion_screen

done

echo ""
