# Repertoire 

## 1. Project Overview

Repertoire is a command-line contact management application built with Bash. It allows users to add, list, search, and delete contacts directly from the terminal.

The application stores contact information in a local text file and assigns each contact a unique ID.

## 2. Objectives

The application should:

- Allow users to add new contacts.
- Validate phone numbers and email addresses.
- Prevent duplicate phone numbers.
- Display contacts alphabetically by name.
- Search contacts by name without case sensitivity.
- Delete contacts using their unique IDs.
- Preserve contact IDs when other contacts are deleted.

## 3. Functional Requirements

### 3.1 Add Contact

Command:

`./repertoire.sh add NAME PHONE [EMAIL]`

Requirements:

- Name is required.
- Phone number is required.
- Email is optional.
- Phone numbers must contain exactly 9 digits.
- Phone numbers must start with 6 or 2.
- Duplicate phone numbers are not allowed.
- If an email is provided, it must follow a valid-looking email format.
- Every contact must receive a unique ID.
- Successfully added contacts must be saved to the data file.

### 3.2 List Contacts

Command:

`./repertoire.sh list`

Requirements:

- Display all saved contacts.
- Sort contacts alphabetically by name.
- Display the contact ID, name, phone number, and email.
- Preserve original contact IDs.
- Display an appropriate message when no contacts exist.

### 3.3 Search Contacts

Command:

`./repertoire.sh search WORD`

Requirements:

- Search contacts by name.
- Search must be case-insensitive.
- Display complete records for matching contacts.
- Support multiple matching contacts.
- Display a message when no matches are found.
- Display an error when no search word is provided.

### 3.4 Delete Contact

Command:

`./repertoire.sh delete ID`

Requirements:

- Accept a numeric contact ID.
- Reject missing or invalid IDs.
- Check whether the contact exists.
- Delete only the contact matching the specified ID.
- Preserve the IDs of all remaining contacts.
- Display a success or error message.

### 3.5 Help

Command:

`./repertoire.sh help`

Requirements:

- Display available commands.
- Explain the expected arguments for each command.

## 4. Data Storage

Contacts are stored in `contacts.txt`.

Each contact follows this format:

`ID|NAME|PHONE|EMAIL`

Example:

`1|John Doe|677123456|john@gmail.com`

The application uses `contacts.nextid` to track the next available contact ID and prevent deleted IDs from being reused.

## 5. Non-Functional Requirements

- The application must run in a Bash environment.
- The application should provide clear error messages.
- The application should validate input before saving records.
- The application should maintain existing contact records when adding or deleting contacts.
- The script should be free of Bash syntax errors and ShellCheck warnings.
