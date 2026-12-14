#Feature 1: Input of type of sorting from the user by Ayush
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
                break
                ;;

            2)
                SORT_METHOD="size"
                break
                ;;

            3)
                SORT_METHOD="extension"
                break
                ;;
            q|Q)
                QUIT=true
                return
                ;;
            *)
                echo
                echo "Invalid selection!"
                read -r -p "Press Enter to try again..."
                ;;

        esac

    done
}
