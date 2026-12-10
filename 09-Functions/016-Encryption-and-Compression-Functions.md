

# Encryption and Compression Functions in MySQL

## 1. Introduction

MySQL provides encryption and compression functions to protect sensitive information and reduce the storage size of data.

These functions are useful for:

- Encrypting sensitive information.
- Decrypting previously encrypted information.
- Generating cryptographic hashes.
- Verifying data integrity.
- Compressing large strings or binary data.
- Decompressing previously compressed data.

MySQL encryption and compression functions can be divided into two major categories:

1. Encryption and hashing functions.
2. Compression and decompression functions.

## 2. Encryption Functions

Encryption converts readable information (plaintext) into an unreadable form (ciphertext) using an encryption algorithm and, in most cases, a key.

Decryption converts encrypted information back into its original readable form using the appropriate key.

### 2.1 AES_ENCRYPT()

**Purpose:** Encrypts a string using the AES (Advanced Encryption Standard) algorithm.

**Syntax:**

```sql
AES_ENCRYPT(str, key_str)
```

**Example:**

```sql
SELECT HEX(AES_ENCRYPT('Hello MySQL', 'my_secret_key'));
```

**Explanation:**

- `'Hello MySQL'` is the original text.
- `'my_secret_key'` is the encryption key.
- `AES_ENCRYPT()` encrypts the original text.
- `HEX()` converts the binary encrypted result into hexadecimal text for display.

**Important points:**

- Returns binary data.
- The encrypted output may contain non-printable bytes.
- Use `HEX()` or `TO_BASE64()` when displaying or storing encrypted binary data in a text-friendly representation.
- The key must be protected and managed securely.

### 2.2 AES_DECRYPT()

**Purpose:** Decrypts data previously encrypted using `AES_ENCRYPT()`.

**Syntax:**

```sql
AES_DECRYPT(crypt_str, key_str)
```

**Example:**

```sql
SELECT CAST(
    AES_DECRYPT(
        AES_ENCRYPT('Hello MySQL', 'my_secret_key'),
        'my_secret_key'
    ) AS CHAR
) AS decrypted_text;
```

**Output:**

| decrypted_text |
|---|
| Hello MySQL |

**Explanation:**

1. `AES_ENCRYPT()` encrypts the original text.
2. `AES_DECRYPT()` decrypts the encrypted data using the same key.
3. `CAST(... AS CHAR)` converts the decrypted binary result into readable character data.

**Important points:**

- The correct key is required to decrypt the data.
- An incorrect key or invalid encrypted data can produce `NULL` or an unusable result.
- The encrypted data and key must be handled carefully.
- AES encryption is reversible, unlike hashing.

### 2.3 AES_ENCRYPT() and AES_DECRYPT() Difference

| AES_ENCRYPT() | AES_DECRYPT() |
|---|---|
| Encrypts readable data | Decrypts encrypted data |
| Converts plaintext into ciphertext | Converts ciphertext back into plaintext |
| Requires original string and key | Requires encrypted string and key |
| Returns binary encrypted data | Returns decrypted binary data |

## 3. Hashing Functions

Hashing converts input data into a fixed-length digest using a hash algorithm.

Unlike encryption, hashing is designed to be one-way. The original input cannot practically be recovered from a secure hash digest.

Hashing is commonly used for:

- Data integrity verification.
- Fingerprinting data.
- Comparing data digests.
- Generating identifiers or checksums.

### 3.1 MD5()

**Purpose:** Calculates an MD5 hash of a string.

**Syntax:**

```sql
MD5(str)
```

**Example:**

```sql
SELECT MD5('Hello MySQL');
```

**Output:**

| MD5('Hello MySQL') |
|---|
| A 32-character hexadecimal digest |

**Important points:**

- MD5 produces a 128-bit hash.
- Its hexadecimal representation contains 32 characters.
- MD5 is not considered secure against collision attacks.
- Do not use MD5 for password storage or security-sensitive authentication.

### 3.2 SHA1()

**Purpose:** Calculates a SHA-1 hash of a string.

**Syntax:**

```sql
SHA1(str)
```

**Example:**

```sql
SELECT SHA1('Hello MySQL');
```

**Output:**

| SHA1('Hello MySQL') |
|---|
| A 40-character hexadecimal digest |

**Important points:**

- SHA-1 produces a 160-bit hash.
- Its hexadecimal representation contains 40 characters.
- SHA-1 is no longer recommended for security-sensitive applications.

### 3.3 SHA2()

**Purpose:** Calculates a SHA-2 hash using a specified digest length.

**Syntax:**

```sql
SHA2(str, hash_length)
```

Supported hash lengths:

| hash_length | Algorithm | Digest size | Hexadecimal characters |
|---:|---|---:|---:|
| 224 | SHA-224 | 224 bits | 56 |
| 256 | SHA-256 | 256 bits | 64 |
| 384 | SHA-384 | 384 bits | 96 |
| 512 | SHA-512 | 512 bits | 128 |
| 0 | SHA-256 | 256 bits | 64 |

**Example:**

```sql
SELECT SHA2('Hello MySQL', 256);
```

**Output:**

| SHA2('Hello MySQL', 256) |
|---|
| A 64-character hexadecimal digest |

**Example using different hash lengths:**

```sql
SELECT
    SHA2('Hello MySQL', 224) AS sha224_hash,
    SHA2('Hello MySQL', 256) AS sha256_hash,
    SHA2('Hello MySQL', 384) AS sha384_hash,
    SHA2('Hello MySQL', 512) AS sha512_hash;
```

**Important points:**

- SHA-2 is a family of cryptographic hash algorithms.
- SHA-256 is widely used for integrity verification.
- SHA-512 produces a longer digest than SHA-256.
- Hashing does not provide encryption or decryption.
- SHA-2 is preferable to MD5 and SHA-1 for general cryptographic hashing, but password storage should use a dedicated password-hashing scheme.

### 3.4 MD5(), SHA1(), and SHA2() Difference

| Function | Algorithm | Digest size | Hexadecimal length |
|---|---|---:|---:|
| `MD5()` | MD5 | 128 bits | 32 |
| `SHA1()` | SHA-1 | 160 bits | 40 |
| `SHA2(str, 224)` | SHA-224 | 224 bits | 56 |
| `SHA2(str, 256)` | SHA-256 | 256 bits | 64 |
| `SHA2(str, 384)` | SHA-384 | 384 bits | 96 |
| `SHA2(str, 512)` | SHA-512 | 512 bits | 128 |

## 4. Random Data Generation

### 4.1 RANDOM_BYTES()

**Purpose:** Generates a string containing cryptographically secure random bytes.

**Syntax:**

```sql
RANDOM_BYTES(length)
```

**Example:**

```sql
SELECT HEX(RANDOM_BYTES(16));
```

**Explanation:**

- `16` requests 16 random bytes.
- `RANDOM_BYTES()` returns binary data.
- `HEX()` converts the binary result into hexadecimal text.

**Important points:**

- The length must be between 1 and 1024 bytes.
- The function returns a binary string.
- Each invocation can produce a different result.
- It is useful for generating random values such as cryptographic salts and tokens.
- Random values should still be used according to an appropriate security design.

## 5. Key Derivation Function

### 5.1 RANDOM_BYTES() for Salt Generation

A salt is a random value used with password hashing or key derivation to make identical passwords produce different derived results.

MySQL provides `RANDOM_BYTES()` to generate random bytes that can be used as salt material.

**Example:**

```sql
SELECT HEX(RANDOM_BYTES(16)) AS generated_salt;
```

The generated salt should be stored with the corresponding derived password data.

**Important:** A salt is not a password and does not replace a proper password-hashing algorithm.

MySQL's `AES_ENCRYPT()` and `AES_DECRYPT()` are encryption functions; they should not be treated as password-hashing functions.

## 6. Compression Functions

Compression reduces the size of data so that it can use less storage space.

Decompression restores the original data from its compressed representation.

### 6.1 COMPRESS()

**Purpose:** Compresses a string and returns the compressed binary result.

**Syntax:**

```sql
COMPRESS(string)
```

**Example:**

```sql
SELECT HEX(COMPRESS('Hello MySQL'));
```

**Explanation:**

- `COMPRESS()` compresses
