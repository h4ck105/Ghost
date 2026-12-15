### Save and Push `README.md` to `ghost`

```bash
cd ~/ghost 2>/dev/null || cd ~
cat << 'EOF' > README.md
# Ghost

Ghost (`GhostWeb.sh`) is a terminal-based Bash security and diagnostic menu toolkit for authorized lab testing, network reconnaissance, OSINT lookups, and local host inspection across Linux and Termux/proot environments.

## Menu Options (1–18 & 0)

- **1. Tor+IP:** Checks or starts the local Tor service (`127.0.0.1:9050`) and verifies the exit IP.
- **2. Nmap (30):** Opens an interactive menu of 30 Nmap scan presets for authorized targets.
- **3. Mass 1-65k:** Runs a full TCP port scan across ports `1` through `65535` on an authorized target.
- **4. Subdomains:** Enumerates subdomains for a target domain using `subfinder`, `assetfinder`, or `amass`.
- **5. Dir Enum:** Brute-forces directories and paths on a target URL using a wordlist with `gobuster` or `ffuf`.
- **6. Tech/HTTP:** Fingerprints web technologies and HTTP responses using `whatweb` or `httpx`.
- **7. Nikto:** Scans a target web server for common misconfigurations and issues using `nikto`.
- **8. Nuclei:** Runs template-based security scans against a target URL using `nuclei`.
- **9. WPScan:** Audits a target WordPress site using `wpscan`.
- **10. SQLMap:** Tests an authorized target URL for SQL injection using `sqlmap`.
- **11. Hydra:** Runs authorized credential/authentication testing against supported services with `hydra`.
- **12. Web Vuln:** Runs a quick web vulnerability check using `nikto` or `nuclei`.
- **13. Harvester:** Gathers public domain/OSINT data on an authorized target using `theHarvester`.
- **14. Sherlock:** Searches public platforms for a given username handle using `sherlock`.
- **15. Metasploit:** Launches `msfconsole` for authorized lab work.
- **16. Session Log:** Displays the local activity log saved by the toolkit.
- **17. Net/Procs:** Shows active local network sockets (`ss` / `netstat`) and running processes (`ps -ef`).
- **18. hping3:** Sends a bounded 3-packet TCP probe (`-c 3`) to a target IP/host and port using `hping3`.
- **0. Exit:** Displays the exit banner and quits the script.

## Installation

Clone the `ghost` repository and make `GhostWeb.sh` executable:

```bash
git clone https://github.com/h4ck105/Ghost.git
cd ghost
chmod +x GhostWeb.sh

```run
./Ghost.sh
