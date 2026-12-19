# Repertoire

Repertoire is a Bash command-line application for adding, listing, searching and deleting contacts using local text files.

## Features

- Add contacts with optional emails.
- Validate names, phone numbers and emails.
- Prevent duplicate phone numbers.
- List contacts alphabetically in aligned columns.
- Search by name without case sensitivity.
- Delete contacts without reusing IDs.
- Handle invalid input with clear error messages.

## Requirements

- Linux or a Unix-like environment.
- Bash and standard command-line utilities.
- ShellCheck for code quality checks.

## Installation

```bash
git clone https://github.com/Nteinpraises/bash-capstone-Praises-2.git
cd bash-capstone-Praises-2
git switch feature/capstone2
chmod +x repertoire.sh
```

## Usage

### Add a contact

```bash
./repertoire.sh add "Ana Bell" 677123456 ana@example.com
./repertoire.sh add "John Doe" 655111227
```

Output:

```text
contact added successfully
```

### List contacts

```bash
./repertoire.sh list
```

Output:

```text
ID    NAME                      PHONE           EMAIL
-----------------------------------------------------------------------
1     Ana Bell                  677123456       ana@example.com
2     John Doe                  655111227
```

### Search contacts

```bash
./repertoire.sh search "ANA"
```

Output:

```text
1|Ana Bell|677123456|ana@example.com
```

### Delete a contact

```bash
./repertoire.sh delete 1
```

Output:

```text
Contact with ID 1 deleted successfully.
```

### Help

```bash
./repertoire.sh help
```

Output:

```text
Repertoire - Terminal Contact Book

Usage: ./repertoire.sh COMMAND [ARGUMENTS]

Commands:
    add NAME PHONE [EMAIL]  Add a new contact
    list                    List all contacts
    search WORD             Search contacts by name
    delete ID               Delete a contact by ID
    help                    Display this help message
```

## Data Format

Contacts are stored in `contacts.txt`:

```text
ID|NAME|PHONE|EMAIL
```

Example:

```text
1|Ana Bell|677123456|ana@example.com
2|John Doe|655111227|
```

The `contacts.nextid` file prevents deleted IDs from being reused. Both files are stored in the script's directory and ignored by Git.

See `contacts.example.txt` for sample records.

## Quality Checklist

- [x] All commands tested.
- [x] Names containing spaces supported.
- [x] Invalid input and duplicate numbers rejected.
- [x] Empty and missing data files handled.
- [x] Special search characters handled.
- [x] Unique IDs preserved.
- [x] Missing final newlines handled.
- [x] Bash syntax and ShellCheck passed.

## Testing

```bash
bash -n repertoire.sh
shellcheck repertoire.sh
git diff --check
```

All three checks passed.

## Known Limitations

- Data is stored in plain text.
- Contact editing is not supported.
- Concurrent access is not supported.
- Long names may affect column alignment.

## Author

NTEIN Praises Ankinimbom
