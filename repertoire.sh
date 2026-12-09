#!/bin/bash

# slice 1: definition of the data file format

helpfxn() {
    cat <<EOF
helpfxn: $0 
    add name phone email 
    list 
    search a word
    delete id
    help

EOF
}

die(){
    echo " there is an error : $*" >&2
    exit 1
}
