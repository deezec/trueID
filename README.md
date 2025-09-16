# trueID

## Overview

trueID is a decentralized identity verification smart contract that allows users to register personal details, while only the contract owner can verify identities. It ensures user control over identity creation and deletion with strong authorization checks.

## Features

* **Identity Registration**: Users can register with a name and email.
* **Identity Verification**: Contract owner can mark users as verified.
* **Identity Retrieval**: Anyone can query identity details of a user.
* **Identity Deletion**: Users can delete their own registered identity.
* **Error Handling**: Prevents duplicate registration, unauthorized actions, and invalid lookups.

## Data Structures

* **identities**: Maps a user principal to:

  * `name`: User’s name
  * `email`: User’s email
  * `verified`: Boolean status of verification

## Error Codes

* **u1001**: Unauthorized action
* **u1002**: User already registered
* **u1003**: Identity not found

## Key Functions

* **register-identity (user-name, user-email)**
  Registers a new identity for the caller. Fails if already registered.

* **verify-identity (target-user)**
  Marks an identity as verified. Only the contract owner can call this.

* **get-identity (target-user)**
  Retrieves identity details of a specified user.

* **delete-identity**
  Deletes the identity of the caller if one exists.

## Usage Flow

1. **Users** call `register-identity` to create their profile.
2. **Contract Owner** calls `verify-identity` to mark trusted users.
3. **Anyone** can call `get-identity` to view user details and verification status.
4. **Users** can remove their identity with `delete-identity`.
