#!/bin/bash

DATA_FILE="contacts.txt"

# slice 1: definition of the data file format

helpfxn() {
    cat <<EOF
how to use: after writing $0 , give a command and an argument

here are the commands:
    add name phone email 
    list 
    search a word
    delete id
    help

EOF
}

# section for adding arguments

addcontact(){

    touch "$DATA_FILE"


    local name="$1"
    local number="$2"
    local email="${3:-}"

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
            die "Invalid email format: '$email'"
        fi
    fi


# get last id
    local last_id
    last_id=$(tail -n 1 "$DATA_FILE" | cut -d '|' -f 1)

    if [[ -z "$last_id" ]]; then
        id=1
    else
        id=$((last_id + 1))
    fi
    
    local record="$id|$name|$number|$email"


# save the record
    echo "$record" >> "$DATA_FILE"

    echo "contact added succesfully"

}

alphabetcontact(){
    local file="$DATA_FILE"

    if [[ ! -s "$file" ]]; then
        echo "No contacts found."
        return 0
    fi

    sort -t'|' -k2,2 -f "$file"
}

# adding search property

search() {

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
    'tolower($2) ~ tolower(query) {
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

die(){
    echo " there is an error : $*" >&2
    exit 1
}

main (){
    if (( $# < 1 )); then
    helpfxn >&2
    exit 1
    fi 

    local firstarg="$1"
    case "$firstarg" in
    
    help)     helpfxn ;;
     add)     addcontact "${@:2}" ;;
    list)     alphabetcontact ;;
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
