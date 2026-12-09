#!/bin/bash
#!/bin/bash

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
