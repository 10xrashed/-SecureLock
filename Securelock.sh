#!/bin/bash

################################################################################
#                                                                              #
#  SecureLock : Military-Grade File Encryption Tool                            #
#                                                                              #
#  Created by: 10xrashed                                                       #
#  GitHub: https://github.com/10xrashed                                        #
#                                                                              #
#  Description: Advanced file encryption using AES-256-CBC, SHA-256,           #
#               and PBKDF2 with 100,000 iterations                             #
#                                                                              #
################################################################################

hasher(){
    local salt=$(echo -n "$1" | sha256sum | awk '{print $1}')
    echo "$salt"
}

banner(){
    echo
    echo "   _________                            .____                 __    "
    echo "  /   _____/ ____   ____  __ ___________|    |    ____   ____ |  | __"
    echo "  \_____  \_/ __ \_/ ___\|  |  \_  __ \    |   /  _ \_/ ___\|  |/ /"
    echo "  /        \  ___/\  \___|  |  /|  | \/    |__(  <_> )  \___|    < "
    echo " /_______  /\___  >\___  >____/ |__|  |_______ \____/ \___  >__|_ \\"
    echo "         \/     \/     \/                     \/           \/     \/"
    echo
    echo "              Military-Grade AES-256 File Encryption"
    echo
    echo "                      Made by 10xRashed"
    echo
}

encode(){
    local input="$1"
    local password="$2"
    local display_pass="$3"
    local output="${input}.locked"
    
    openssl enc -aes-256-cbc -salt -pbkdf2 -iter 100000 -in "$input" -out "$output" -k "$password" 2>/dev/null
    
    if [[ $? -eq 0 && -e "$output" ]]; then
        echo
        echo "[✓] Encryption successful!"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo "  Encrypted File: $output"
        echo "  Original File:  $input"
        echo "  Passphrase:     $display_pass"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo
        echo "[i] Keep your passphrase safe! You'll need it to decrypt."
        echo
    else
        echo
        echo "[x] Encryption failed! Please check your input file."
        echo
        exit 1
    fi
}

decode(){
    local input="$1"
    local password="$2"
    
    if [[ ! -d "decrypted" ]]; then
        mkdir -p decrypted
    fi
    
    local filename=$(basename "$input")
    local output="decrypted/${filename%.locked}"
    
    openssl enc -aes-256-cbc -d -pbkdf2 -iter 100000 -in "$input" -out "$output" -k "$password" 2>/dev/null
    
    if [[ $? -eq 0 && -e "$output" ]]; then
        echo
        echo "[✓] Decryption successful!"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo "  Decrypted File: $output"
        echo "  Original File:  $input"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo
    else
        echo
        echo "[x] Decryption failed! Wrong password or corrupted file."
        echo
        [[ -e "$output" ]] && rm -f "$output"
        exit 1
    fi
}

show_help(){
    echo "SecureLock - Advanced File Encryption Tool"
    echo
    echo "Usage:"
    echo "  $0 -e <file> -p <password>    Encrypt a file"
    echo "  $0 -d <file> -p <password>    Decrypt a file"
    echo "  $0 -p <password> -e <file>    Encrypt a file (alternate syntax)"
    echo "  $0 -p <password> -d <file>    Decrypt a file (alternate syntax)"
    echo "  $0 -l, --list                 List all encrypted files (.locked)"
    echo "  $0 -v, --version              Show version information"
    echo "  $0 -c, --clean                Remove all files in decrypted folder"
    echo "  $0 -h, --help, -help          Show this help message"
    echo
    echo "Examples:"
    echo "  $0 -e secret.txt -p MyP@ssw0rd"
    echo "  $0 -d secret.txt.locked -p MyP@ssw0rd"
    echo "  $0 -l"
    echo
    echo "Security Features:"
    echo "  • AES-256-CBC encryption (industry standard)"
    echo "  • PBKDF2 key derivation with 100,000 iterations"
    echo "  • SHA-256 password hashing"
    echo "  • Automatic salt generation"
    echo
    echo "Notes:"
    echo "  • Encrypted files get .locked extension"
    echo "  • Decrypted files are saved in ./decrypted/ folder"
    echo "  • Keep your password safe - it cannot be recovered!"
    echo
}

show_version(){
    echo
    echo "SecureLock v1.0.0"
    echo "Military-Grade File Encryption Tool"
    echo
    echo "Created by: 10xrashed"
    echo "GitHub: https://github.com/10xrashed"
    echo
    echo "Encryption: AES-256-CBC"
    echo "Hash: SHA-256"
    echo "KDF: PBKDF2 (100,000 iterations)"
    echo
    echo "OpenSSL Version:"
    openssl version
    echo
}

list_encrypted(){
    echo
    echo "Searching for encrypted files (.locked)..."
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    
    local count=0
    while IFS= read -r -d '' file; do
        local size=$(du -h "$file" | cut -f1)
        local date=$(stat -c %y "$file" 2>/dev/null || stat -f "%Sm" "$file" 2>/dev/null)
        echo "   $(basename "$file")"
        echo "     Size: $size | Modified: ${date:0:19}"
        echo
        ((count++))
    done < <(find . -maxdepth 3 -name "*.locked" -type f -print0 2>/dev/null)
    
    if [[ $count -eq 0 ]]; then
        echo "  No encrypted files found."
        echo
    else
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo "  Total: $count encrypted file(s)"
        echo
    fi
}

clean_decrypted(){
    if [[ -d "decrypted" ]]; then
        local count=$(find decrypted -type f | wc -l)
        if [[ $count -gt 0 ]]; then
            echo
            echo "Found $count file(s) in decrypted folder."
            read -p "Delete all? (y/N): " confirm
            if [[ $confirm == "y" || $confirm == "Y" ]]; then
                rm -rf decrypted/*
                echo
                echo "[✓] Decrypted folder cleaned!"
                echo
            else
                echo
                echo "[i] Cancelled."
                echo
            fi
        else
            echo
            echo "[i] Decrypted folder is already empty."
            echo
        fi
    else
        echo
        echo "[i] Decrypted folder does not exist."
        echo
    fi
}

# Check if OpenSSL is installed
if [[ ! $(command -v openssl) ]]; then
    echo
    echo "[i] OpenSSL not found. Installing..."
    echo
    
    if [[ $(command -v pkg) ]]; then
        pkg install openssl-tool -y
    elif [[ $(command -v apt) ]]; then
        sudo apt install openssl -y
    elif [[ $(command -v apt-get) ]]; then
        sudo apt-get install openssl -y
    elif [[ $(command -v yum) ]]; then
        sudo yum install openssl -y
    elif [[ $(command -v dnf) ]]; then
        sudo dnf install openssl -y
    elif [[ $(command -v brew) ]]; then
        brew install openssl
    else
        echo
        echo "[x] Unable to install OpenSSL automatically."
        echo "[i] Please install OpenSSL manually for your system."
        echo
        exit 1
    fi
    
    clear
fi

# Display banner
banner

# Parse command line arguments
if [[ $1 == '-e' && $3 == '-p' && -e "$2" && -n "$4" ]]; then
    pass=$(hasher "$4")
    encode "$2" "$pass" "$4"
    
elif [[ $1 == '-d' && $3 == '-p' && -e "$2" && -n "$4" ]]; then
    pass=$(hasher "$4")
    decode "$2" "$pass"
    
elif [[ $1 == '-p' && $3 == '-e' && -n "$2" && -e "$4" ]]; then
    pass=$(hasher "$2")
    encode "$4" "$pass" "$2"
    
elif [[ $1 == '-p' && $3 == '-d' && -n "$2" && -e "$4" ]]; then
    pass=$(hasher "$2")
    decode "$4" "$pass"

elif [[ $1 == '-v' || $1 == '--version' ]]; then
    show_version

elif [[ $1 == '-l' || $1 == '--list' ]]; then
    list_encrypted

elif [[ $1 == '-c' || $1 == '--clean' ]]; then
    clean_decrypted
    
elif [[ $1 == '-h' || $1 == '--help' || $1 == '-help' || -z "$1" ]]; then
    show_help
    
else
    echo "[x] Invalid arguments!"
    echo
    echo "Type: $0 --help for usage information"
    echo
    exit 1
fi
