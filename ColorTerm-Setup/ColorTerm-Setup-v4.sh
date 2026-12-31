#!/usr/bin/env bash

# shellcheck source=/dev/null

# Get the directory where this script lives to find the helper file
SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"

# Define Function Library
CT_LIBFILE="ColorTerm-Setup-v2.bfunc"

# Source the color setup functions
if [ -f "$SCRIPT_DIR/$CT_LIBFILE" ]; then
    source "$SCRIPT_DIR/$CT_LIBFILE"
else
    echo "Error: $SCRIPT_DIR/$$CT_LIBFILE not found." >&2
    exit 1
fi

usage() {
    echo "Usage: $0 [EnableColors | DisableColors | UnsetColors]"
    exit 1
}

# Ensure at least one argument is passed
if [ $# -eq 0 ]; then
    usage
fi

# Dynamically call the function if it matches our allowed list
case "$1" in
    EnableColors|DisableColors|UnsetColors)
        # Call the function directly by the name provided in the argument
        "$1"
        ;;
    *)
        echo "Invalid option: $1"
        usage
        ;;
esac

# Example output to demonstrate the current state
# echo -e "${RED}This text is conditionally red.${NC}"
