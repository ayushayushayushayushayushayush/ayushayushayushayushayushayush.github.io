
#!/bin/bash

# ==========================================
# FEATURE 2: SORTING MENU
# Input of type of sorting from the user
# By Ayush
# ==========================================

sorting_menu() {

    while true; do

        clear

        echo "======================================"
        echo "           SORTING OPTIONS"
        echo "======================================"
        echo
        echo "1. Sort by File Type"
        echo "2. Sort by File Size"
        echo "3. Sort by File Extension"
        echo "Q. Quit"
        echo

        read -r -p "Select an option: " SORT_CHOICE

        case "$SORT_CHOICE" in

            1)
                SORT_METHOD="type"
                SORT_OPTION="File Type"
                return 0
                ;;

            2)
                SORT_METHOD="size"
                SORT_OPTION="File Size"
                return 0
                ;;

            3)
                SORT_METHOD="extension"
                SORT_OPTION="File Extension"
                return 0
                ;;

            q|Q)
                QUIT=true
                return 1
                ;;

            *)
                echo
                echo "Invalid selection!"
                read -r -p "Press Enter to try again..."
                ;;

        esac

    done
}
