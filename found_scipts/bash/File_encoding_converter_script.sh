#!/bin/bash
# ==============================================================================
# File Encoding Converter Script
# ==============================================================================
# Description: Batch convert files from one character encoding to another
# Basic usage for single file:
#   iconv -f source_encoding -t target_encoding input_file > output_file
# ==============================================================================

# Configuration
FILE_TYPES="*.txt"    # File patterns to process (e.g., "*.log" or "*.txt")
SOURCE_ENCODING='cp1251'  # Source encoding (from)
TARGET_ENCODING='utf8'    # Target encoding (to)
FILE_SUFFIX='.utf8'       # Suffix added to converted files

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Display usage information
show_usage() {
    echo -e "${BLUE}File Encoding Converter${NC}"
    echo
    echo -e "Usage: ${YELLOW}$0 /path/to/directory/${NC}"
    echo
    echo -e "This script will convert all ${GREEN}${FILE_TYPES}${NC} files"
    echo -e "from ${RED}${SOURCE_ENCODING}${NC} to ${GREEN}${TARGET_ENCODING}${NC} encoding"
    echo
    echo -e "Converted files will have suffix: ${YELLOW}${FILE_SUFFIX}${NC}"
    echo
}

# Main conversion function
convert_files() {
    local directory="$1"

    echo -e "${BLUE}Starting file encoding conversion...${NC}"
    echo -e "Directory: ${YELLOW}${directory}${NC}"
    echo -e "File types: ${GREEN}${FILE_TYPES}${NC}"
    echo -e "Conversion: ${RED}${SOURCE_ENCODING}${NC} → ${GREEN}${TARGET_ENCODING}${NC}"
    echo

    # Count files to process
    local file_count=$(find "$directory" -name "$FILE_TYPES" -type f | wc -l)

    if [ "$file_count" -eq 0 ]; then
        echo -e "${RED}No files found matching pattern: ${FILE_TYPES}${NC}"
        return 1
    fi

    echo -e "${BLUE}Found ${file_count} files to process${NC}"
    echo

    # Process files
    local processed=0
    local errors=0

    while IFS= read -r -d '' source_file; do
        echo -e "${BLUE}Processing:${NC} ${source_file}"

        if iconv -f "$SOURCE_ENCODING" -t "$TARGET_ENCODING" "$source_file" > "${source_file}${FILE_SUFFIX}"; then
            echo -e "${GREEN}✓ Successfully converted: ${source_file}${FILE_SUFFIX}${NC}"
            ((processed++))
        else
            echo -e "${RED}✗ Failed to convert: ${source_file}${NC}"
            # Remove failed conversion file if it was created
            [ -f "${source_file}${FILE_SUFFIX}" ] && rm "${source_file}${FILE_SUFFIX}"
            ((errors++))
        fi
        echo

    done < <(find "$directory" -name "$FILE_TYPES" -type f -print0)

    # Summary
    echo -e "${BLUE}Conversion Summary:${NC}"
    echo -e "${GREEN}Successfully processed: ${processed} files${NC}"
    if [ "$errors" -gt 0 ]; then
        echo -e "${RED}Failed conversions: ${errors} files${NC}"
    fi
    echo -e "${BLUE}Total files found: ${file_count} files${NC}"
}

# Main script execution
main() {
    # Check if directory parameter is provided
    if [ -z "$1" ]; then
        show_usage
        exit 1
    fi

    local target_dir="$1"

    # Validate directory exists
    if [ ! -d "$target_dir" ]; then
        echo -e "${RED}Error: Directory '${target_dir}' does not exist${NC}"
        exit 1
    fi

    # Confirm action
    echo -e "${YELLOW}Are you sure you want to convert all ${FILE_TYPES} files in:${NC}"
    echo -e "${YELLOW}${target_dir}${NC}"
    echo -e "${YELLOW}from ${SOURCE_ENCODING} to ${TARGET_ENCODING}?${NC}"
    read -p "Type 'yes' to continue: " confirmation

    if [ "$confirmation" != "yes" ]; then
        echo -e "${RED}Conversion cancelled${NC}"
        exit 0
    fi

    echo

    # Run conversion
    convert_files "$target_dir"
}

# Run main function with all arguments
main "$@"
