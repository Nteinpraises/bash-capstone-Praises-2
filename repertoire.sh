#!/bin/bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DATA_FILE="$SCRIPT_DIR/contacts.txt"
ID_FILE="$SCRIPT_DIR/contacts.nextid" 

# slice 1: definition of the data file format

helpfxn() {
    cat <<EOF
Repertoire - Terminal Contact Book

Usage: $0 COMMAND [ARGUMENTS]

Commands:
    add NAME PHONE [EMAIL]  Add a new contact
    list                    List all contacts
    search WORD             Search contacts by name
    delete ID               Delete a contact by ID
    help                    Display this help message
EOF
}

# section for adding arguments

addcontact(){

    if (( $# < 2 || $# > 3 )); then
        echo "Usage: $0 add NAME PHONE [EMAIL]" >&2
        return 1
    fi

    touch "$DATA_FILE"


    local name="$1"
    local number="$2"
    local email="${3:-}"

# Validate contact name
if [[ -z "$name" ]]; then
    echo "Error: Contact name cannot be empty." >&2
    return 1
fi

if [[ "$name" == *"|"* ]]; then
    echo "Error: Contact name cannot contain the pipe character (|)." >&2
    return 1
fi

# validate phone number
    if [[ ! "$number" =~ ^[62][0-9]{8}$ ]]; then
        echo "Error: Phone number must contain exactly 9 digits and start with 6 or 2." >&2
        return 1
    fi

# check for duplicate numbers
    if cut -d '|' -f 3 "$DATA_FILE" | grep -Fxq -- "$number"; then
        echo "Error: This phone number already exists." >&2
        return 1
    fi

# validate email
    if [[ -n "$email" ]]; then
        local email_format='^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
        if [[ ! "$email" =~ $email_format ]]; then
            echo "Error: Invalid email format: '$email'" >&2
            return 1
        fi
    fi


# Generate a unique ID
local id next_id max_next

# Find the next ID after the highest existing contact ID
max_next=$(awk -F'|' 'BEGIN {max=0} $1 ~ /^[0-9]+$/ && $1 > max {max=$1} END {print max+1}' "$DATA_FILE")

# Read the saved counter if it exists
if [[ -s "$ID_FILE" ]]; then
    read -r next_id < "$ID_FILE"
else
    next_id="$max_next"
fi

# Validate the counter and prevent ID reuse
if [[ ! "$next_id" =~ ^[0-9]+$ ]] || (( next_id < max_next )); then
    next_id="$max_next"
fi

id="$next_id"

# Construct the record
local record="$id|$name|$number|$email"

# Save the record
if ! printf '%s\n' "$record" >> "$DATA_FILE"; then
    echo "Error: Could not save contact." >&2
    return 1
fi

if [[ -s "$DATA_FILE" ]] && [[ -n "$(tail -c 1 "$DATA_FILE")" ]]; then
    printf '\n' >> "$DATA_FILE"
fi

# Save the next available ID
if ! printf '%s\n' "$((id + 1))" > "$ID_FILE"; then
    echo "Error: Could not update ID counter." >&2
    return 1
fi

echo "contact added successfully"

}

alphabetcontact() {

    if (( $# != 0 )); then
        echo "Usage: $0 list" >&2
        return 1
    fi


    local file="$DATA_FILE"

    if [[ ! -s "$file" ]]; then
        echo "No contacts found."
        return 0
    fi

    printf "%-5s %-25s %-15s %s\n" "ID" "NAME" "PHONE" "EMAIL"
    printf '%s\n' "-----------------------------------------------------------------------"

    sort -t'|' -k2,2 -f "$file" |
    while IFS='|' read -r id name phone email || [[ -n "$id" ]]; do
        printf "%-5s %-25s %-15s %s\n" "$id" "$name" "$phone" "$email"
    done
}

# adding search property

search() {

    if (( $# != 1 )); then
        echo "Usage: $0 search WORD" >&2
        return 1
    fi


    local query="$1"
    local file="$DATA_FILE"

    if [[ -z "$query" ]]; then
        echo "Please provide a word to search." >&2
        return 1
    fi

    if [[ ! -s "$file" ]]; then
        echo "No matching contacts found."
        return 0
    fi

    awk -F'|' -v query="$query" \
    'index(tolower($2), tolower(query)) > 0 {
        print $0
        found=1
    }
    END {
        if (!found) {
            print "No matching contacts found."
        }
    }' "$file"
}

# delete property
deletecontact() {

    if (( $# != 1 )); then
        echo "Usage: $0 delete ID" >&2
        return 1
    fi

    local id="$1"
    local file="$DATA_FILE"

    if [[ -z "$id" || ! "$id" =~ ^[0-9]+$ ]]; then
        echo "Error: Please provide a valid numeric contact ID." >&2
        return 1
    fi

    if ! cut -d '|' -f 1 "$file" | grep -Fxq -- "$id"; then
        echo "Error: Contact with ID $id not found." >&2
        return 1
    fi

    local temp_file="${file}.tmp"

    if awk -F'|' -v id="$id" '$1 != id' "$file" > "$temp_file"; then
        mv "$temp_file" "$file"
        echo "Contact with ID $id deleted successfully."
    else
        rm -f "$temp_file"
        echo "Error: Could not delete contact." >&2
        return 1
    fi

}


main (){
    if (( $# < 1 )); then
        helpfxn >&2
        exit 1
    fi 

    local firstarg="$1"

    case "$firstarg" in
    
    help)
              if (( $# != 1 )); then
                  echo "Usage: $0 help" >&2
                  return 1
              fi
              helpfxn ;;
    list)     alphabetcontact "${@:2}" ;;
     add)     addcontact "${@:2}" ;;
  search)     search "${@:2}" ;;
  delete)     deletecontact "${@:2}" ;;
      "")     
              echo  "error: no command provide" >&2
              helpfxn >&2
              exit 1 
              ;;
       *)     echo "error: unknown command '$firstarg'" >&2
              helpfxn >&2
              exit 1 ;;

    esac
}

main "$@"
