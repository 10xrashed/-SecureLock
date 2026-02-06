# 🛡️ SecureLock

**Military-Grade AES-256 File Encryption Utility**

SecureLock is a robust, lightweight, and highly secure shell-based encryption tool designed for Linux, Termux, and macOS. It leverages industry-standard cryptographic protocols to ensure your sensitive data remains inaccessible to unauthorized parties.

[![License: MIT](https://img.shields.io/badge/License-MIT-emerald.svg)](https://github.com/10xrashed/SecureLock/blob/main/LICENSE)
[![OpenSSL](https://img.shields.io/badge/Security-OpenSSL-blue.svg)](https://www.openssl.org/)
[![Bash](https://img.shields.io/badge/Language-Bash-white.svg)](https://www.gnu.org/software/bash/)

---

## 🚀 Key Features

- **Advanced Encryption**: Utilizes `AES-256-CBC` (Advanced Encryption Standard with Cipher Block Chaining)
- **Hardened Key Derivation**: Employs `PBKDF2` with **100,000 iterations** to effectively mitigate brute-force and dictionary attacks
- **Double-Layered Security**: Hashes user passphrases using `SHA-256` before passing them to the OpenSSL key derivation function
- **Automated Dependency Management**: Intelligent script that detects and installs OpenSSL on major package managers (apt, pkg, brew, yum, dnf)
- **File Management System**: List encrypted files, clean decrypted cache, and organize your secure workspace
- **Beautiful CLI Interface**: Clean, professional output with status indicators and progress feedback
- **No Trace**: 100% offline operation with zero telemetry or logging
- **Cross-Platform**: Works seamlessly on Linux, macOS, and Termux (Android)

---

## 🛠️ Security Specifications

| Layer | Technology | Description |
| :--- | :--- | :--- |
| **Algorithm** | AES-256-CBC | Industry-standard symmetric encryption with cipher block chaining |
| **Initial Hash** | SHA-256 | Passphrase pre-processing for uniform entropy distribution |
| **KDF** | PBKDF2 | Key stretching to prevent fast hardware cracking attempts |
| **Iterations** | 100,000 | High-compute cost barrier for attackers |
| **Salt** | Automatic | Randomly generated salt to prevent rainbow table attacks |
| **Mode** | CBC | Cipher Block Chaining ensures pattern concealment |

### Why These Choices?

**AES-256-CBC**: The gold standard in symmetric encryption, trusted by governments, financial institutions, and security agencies worldwide. The 256-bit key provides 2^256 possible combinations, making brute-force attacks computationally infeasible.

**PBKDF2 (100,000 iterations)**: Transforms weak passphrases into cryptographically strong keys through repeated hashing. Each iteration exponentially increases the computational cost for attackers while remaining fast enough for legitimate users.

**SHA-256**: A member of the SHA-2 family, providing collision-resistant hashing with no known practical attacks. Ensures uniform key distribution regardless of passphrase complexity.

---

## 📥 Installation

Clone the repository and prepare the script with a single command:

```bash
git clone https://github.com/10xrashed/SecureLock
cd SecureLock
chmod +x securelock.sh
```

### Prerequisites
- Bash 4.0 or higher
- OpenSSL 1.1.1 or higher (auto-installs if missing)

The script will automatically detect your system and install OpenSSL if needed.

---

## 📖 Usage Guide

SecureLock uses a straightforward flag-based interface with multiple command options.

### Basic Operations

#### 1. Encrypting a File
Lock a file with military-grade encryption:
```bash
./securelock.sh -e my_data.txt -p SuperSecretPassword123
./securelock.sh -p SuperSecretPassword123 -e my_data.txt  # Alternative syntax
```
**Outcome**: A new file `my_data.txt.locked` is created with AES-256-CBC encryption.

#### 2. Decrypting a File
Unlock an encrypted file (decrypted files are placed in `./decrypted/` folder):
```bash
./securelock.sh -d my_data.txt.locked -p SuperSecretPassword123
./securelock.sh -p SuperSecretPassword123 -d my_data.txt.locked  # Alternative syntax
```

### Management Commands

#### 3. Listing Encrypted Assets
View all `.locked` files with details:
```bash
./securelock.sh -l
./securelock.sh --list
```
**Output includes**:
- File names
- File sizes
- Last modified timestamps
- Total count of encrypted files

#### 4. Version Information
Display encryption specifications and version details:
```bash
./securelock.sh -v
./securelock.sh --version
```

#### 5. Cleaning the Decrypted Cache
Securely wipe all files from the `decrypted/` directory:
```bash
./securelock.sh -c
./securelock.sh --clean
```
*Includes confirmation prompt to prevent accidental deletion.*

#### 6. Help & Documentation
Access the built-in help system:
```bash
./securelock.sh -h
./securelock.sh --help
./securelock.sh -help
```

---

## 📋 Command Reference

| Command | Short Form | Long Form | Description |
|---------|-----------|-----------|-------------|
| **Encrypt** | `-e <file> -p <pass>` | | Encrypt a file with AES-256-CBC |
| **Decrypt** | `-d <file> -p <pass>` | | Decrypt a locked file |
| **List** | `-l` | `--list` | Show all encrypted files with metadata |
| **Version** | `-v` | `--version` | Display version and security specifications |
| **Clean** | `-c` | `--clean` | Remove all files from decrypted folder |
| **Help** | `-h`, `-help` | `--help` | Show comprehensive usage guide |

---

## 💡 Advanced Usage Examples

### Batch Encryption
Encrypt multiple files with the same passphrase:
```bash
for file in *.pdf; do
    ./securelock.sh -e "$file" -p "MyStrongPassword123!"
done
```

### Batch Decryption
Decrypt all locked files in a directory:
```bash
for file in *.locked; do
    ./securelock.sh -d "$file" -p "MyStrongPassword123!"
done
```

### Check Encrypted Inventory
List and review all encrypted assets:
```bash
./securelock.sh -l
```

**Example Output**:
```
Searching for encrypted files (.locked)...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  📁 document.pdf.locked
     Size: 2.4M | Modified: 2024-02-04 15:30:22

  📁 passwords.txt.locked
     Size: 4.0K | Modified: 2024-02-04 15:31:45

  📁 private_key.pem.locked
     Size: 1.7K | Modified: 2024-02-04 15:32:10

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Total: 3 encrypted file(s)
```

---

## ⚠️ Critical Security Warnings

### 1. **Passphrase Responsibility**
SecureLock uses mathematical encryption with **no backdoors or recovery mechanisms**. If you lose your passphrase, your data is **permanently and irreversibly encrypted**. There is no "forgot password" feature.

**Best Practices**:
- Use a password manager (Bitwarden, 1Password, KeePassXC)
- Minimum 12 characters with mixed case, numbers, and symbols
- Never reuse passwords across different files
- Consider using memorable passphrases (e.g., "correct-horse-battery-staple")

### 2. **Data Remanence**
The original unencrypted file remains after encryption. **Critical**: Use secure deletion tools after successful encryption:

```bash
# Secure deletion (Linux)
shred -vfz -n 10 original_file.txt

# Secure deletion (macOS)
rm -P original_file.txt

# Simple removal (less secure)
rm original_file.txt
```

### 3. **Environment Security**
- Run encryption in a **trusted terminal environment**
- Beware of **keyloggers** and screen recording software
- Use secure, private networks (avoid public WiFi for sensitive operations)
- Clear bash history after encryption: `history -c`

### 4. **File Verification**
Always verify decryption before deleting encrypted files:
```bash
# Decrypt
./securelock.sh -d file.locked -p password

# Verify decrypted file
diff original_file.txt decrypted/file.txt

# If identical, safe to delete encrypted version
```

---

## 📂 File Structure & Workflow

```
your-directory/
├── document.pdf              # Original file
├── document.pdf.locked       # Encrypted file (created after encryption)
├── photo.jpg
├── photo.jpg.locked
├── securelock.sh             # Main script
└── decrypted/                # Auto-created for decrypted outputs
    ├── document.pdf          # Decrypted files appear here
    └── photo.jpg
```

**Workflow**:
1. Encrypt: `./securelock.sh -e file.txt -p password`
2. Securely delete original: `shred -vfz file.txt`
3. Store `file.txt.locked` safely
4. When needed, decrypt: `./securelock.sh -d file.txt.locked -p password`
5. Access decrypted file in `./decrypted/`
6. Clean cache when done: `./securelock.sh -c`

---

## 🔧 Troubleshooting

### OpenSSL Not Found
The script auto-installs OpenSSL on supported systems. If auto-install fails:

```bash
# Ubuntu/Debian
sudo apt update && sudo apt install openssl -y

# CentOS/RHEL
sudo yum install openssl -y

# macOS
brew install openssl

# Termux (Android)
pkg install openssl-tool -y
```

### Decryption Failed
**Possible causes**:
- ✗ Incorrect password
- ✗ Corrupted encrypted file
- ✗ File was modified after encryption
- ✗ Different encryption parameters used

**Solutions**:
- Verify password carefully (case-sensitive)
- Check file integrity
- Ensure file extension is `.locked`

### Permission Denied
```bash
chmod +x securelock.sh
```

### Command Not Found
Ensure you're in the correct directory:
```bash
cd /path/to/SecureLock
./securelock.sh --help
```

---

## 🔐 Technical Deep Dive

### Encryption Process Flow
```
User Passphrase
      ↓
SHA-256 Hash (Pre-processing)
      ↓
PBKDF2 Key Derivation (100,000 iterations)
      ↓
256-bit AES Encryption Key
      ↓
Random Salt Generation
      ↓
AES-256-CBC Encryption
      ↓
Encrypted File (.locked)
```

### Decryption Process Flow
```
Encrypted File (.locked)
      ↓
Extract Embedded Salt
      ↓
User Passphrase → SHA-256 → PBKDF2
      ↓
256-bit Decryption Key
      ↓
AES-256-CBC Decryption
      ↓
Original File (→ decrypted/)
```

### Security Analysis

**Attack Resistance**:
- **Brute Force**: 2^256 possible keys (computationally infeasible)
- **Dictionary Attack**: PBKDF2 iterations make each attempt ~100ms (100k attempts = ~3 hours)
- **Rainbow Tables**: Automatic salting makes pre-computed tables useless
- **Pattern Analysis**: CBC mode prevents pattern recognition in ciphertext

**Compliance**:
- NIST Approved
- FIPS 140-2 Compliant (when using certified OpenSSL)
- OWASP Recommended
- PCI-DSS Compatible

---

## 🤝 Contributing

Contributions are welcome! Please follow these guidelines:

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/AmazingFeature`
3. Commit changes: `git commit -m 'Add AmazingFeature'`
4. Push to branch: `git push origin feature/AmazingFeature`
5. Open a Pull Request

**Areas for Contribution**:
- Additional cipher modes (GCM, CTR)
- GUI wrapper
- File compression before encryption
- Multi-file batch processing improvements
- Additional platform support

---

## 📜 License

Distributed under the **MIT License**. See [LICENSE](https://github.com/10xrashed/SecureLock/blob/main/LICENSE) for full legal text.

---

## 👤 Author

**10xRashed**

- GitHub: [@10xrashed](https://github.com/10xrashed)
- Project Repository: [SecureLock](https://github.com/10xrashed/SecureLock)

---

## 🌟 Show Your Support

Give a ⭐ if SecureLock helps protect your data!

---

<p align="center">
  <i>"Privacy is not a luxury, it's a fundamental right."</i>
</p>

<p align="center">
  <strong>Made with ❤️ by 10xRashed</strong>
</p>
