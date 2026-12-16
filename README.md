
# 🐧 penguintools

A lightweight Bash-based web directory enumeration tool designed for studying cybersecurity, web reconnaissance, and penetration testing fundamentals.

> **⚠️ Legal Disclaimer:** This tool is created strictly for educational purposes and authorized security testing. Only run `penguindirb.sh` against web applications and servers you own or have explicit written permission to test.

## 📂 Repository Contents
* **`penguindirb.sh`** — The main Bash script for discovering hidden web directories and files.
* **`penguin.txt`** — The default wordlist containing common directory and file paths used during scans.

## 📋 Prerequisites
Make sure you are running a Linux/Unix-based environment (such as Kali Linux, Ubuntu, or macOS) with standard command-line utilities installed:
* `bash`
* `curl` (or `gobuster` / `dirb`, depending on the backend utility your script uses)

## 🚀 Installation
1. Clone the repository:
   ```bash
   git clone https://github.com
   ```
2. Navigate into the project directory:
   ```bash
   cd penguintools
   ```
3. Make the script executable:
   ```bash
   chmod +x penguindirb.sh
   ```

## 💻 Usage
Run the script by passing your target URL (and wordlist, if required by your script arguments):

```bash
./penguindirb.sh http://example.com
```
*(Note: Update the command syntax above to match any specific flags your script uses, such as `-u` for URL or `-w` for `penguin.txt`.)*

### Example Output
```text
[+] Scanning target: http://example.com
[+] Wordlist: penguin.txt
----------------------------------------
[200] http://example.com
[301] http://example.com
[403] http://example.com
```

## 🤝 Contributing
Suggestions, wordlist additions, and bug fixes are welcome! Feel free to open an issue or submit a pull request.

## 📄 License
This project is open-source and available under the [MIT License](LICENSE).
