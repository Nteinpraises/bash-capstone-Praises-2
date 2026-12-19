# Repertoire - Project Specification

## 1. Overview

Repertoire is a Bash command-line contact management application that stores contacts in local text files.

## 2. Functional Requirements

### Add

Command: `./repertoire.sh add NAME PHONE [EMAIL]`

- Reject empty names and names containing pipes.
- Support names containing spaces.
- Phone numbers must contain 9 digits and start with 6 or 2.
- Reject duplicate phone numbers.
- Validate optional email addresses.
- Assign a unique ID to every contact.

Example:

```bash
./repertoire.sh add "Ana Bell" 677123456 ana@example.com
```

Output:

```text
contact added successfully
```

### List

Command: `./repertoire.sh list`

- Sort contacts alphabetically, ignoring case.
- Display ID, name, phone and email in aligned columns.
- Handle empty contact books.

Output:

```text
ID    NAME                      PHONE           EMAIL
-----------------------------------------------------------------------
1     Ana Bell                  677123456       ana@example.com
2     John Doe                  655111227
```

### Search

Command: `./repertoire.sh search WORD`

- Search contact names without case sensitivity.
- Treat special characters as plain text.
- Display matching records or a no-match message.

Example:

```bash
./repertoire.sh search "ANA"
```

Output:

```text
1|Ana Bell|677123456|ana@example.com
```

### Delete

Command: `./repertoire.sh delete ID`

- Accept a valid numeric ID.
- Reject missing or nonexistent IDs.
- Preserve the IDs of remaining contacts.

Example:

```bash
./repertoire.sh delete 1
```

Output:

```text
Contact with ID 1 deleted successfully.
```

### Help

Command: `./repertoire.sh help`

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

## 3. Data Storage

File: `contacts.txt`

Format:

```text
ID|NAME|PHONE|EMAIL
```

- Each contact occupies one line.
- Email may be empty.
- `contacts.nextid` preserves unique IDs.
- Data files are stored in the script's directory.
- Runtime data files are ignored by Git.
- Missing final newlines must be handled.

## 4. Error Handling

- Reject unknown commands and invalid arguments.
- Reject invalid contact information.
- Handle empty and missing data files.
- Send errors to stderr.
- Return nonzero exit statuses for invalid input.

## 5. Quality Requirements

- Consistent indentation and quoted variables.
- Clear functions and error messages.
- No unused functions.
- Complete README documentation.
- Bash syntax and ShellCheck must pass.

## 6. Test Results

```text
Bash syntax: PASS
ShellCheck: PASS
Git diff: PASS
```
