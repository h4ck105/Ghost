# Ghost

![Ghost](Screenshot_20261215_230444_Termux.png)

![Ghost](Screenshot_20261215_230454_Termux.png)

Ghost (`GhostWeb.sh`) is a terminal Bash menu toolkit for authorized lab testing, network diagnostics, OSINT checks, and local host inspection in Linux and Termux/proot environments.

## Tools & Menu Options (1–18 & 0)

- **1. Tor+IP:** Checks or starts Tor (`127.0.0.1:9050`) and prints the exit IP.
- **2. Nmap (30):** Opens 30 Nmap scan presets for authorized lab targets.
- **3. Mass 1-65k:** Scans TCP ports `1`–`65535` on a target and shows open ports.
- **4. Subdomains:** Finds subdomains using `subfinder`, `assetfinder`, or `amass`.
- **5. Dir Enum:** Brute-forces web paths with a wordlist using `gobuster` or `ffuf`.
- **6. Tech/HTTP:** Checks web technologies and status codes via `whatweb` or `httpx`.
- **7. Nikto:** Scans web servers for common misconfigurations using `nikto`.
- **8. Nuclei:** Runs template checks against a target URL using `nuclei`.
- **9. WPScan:** Audits WordPress targets using `wpscan`.
- **10. SQLMap:** Tests authorized URLs for SQL injection using `sqlmap`.
- **11. Hydra:** Runs authorized login/credential audits with `hydra`.
- **12. Web Vuln:** Runs a quick web vulnerability check with `nikto` or `nuclei`.
- **13. Harvester:** Gathers public domain and OSINT data via `theHarvester`.
- **14. Sherlock:** Searches public platforms for a username using `sherlock`.
- **15. Metasploit:** Launches `msfconsole` for authorized lab work.
- **16. Session Log:** Prints the local `activity.log` history.
- **17. Net/Procs:** Shows active sockets (`ss`/`netstat`) and processes (`ps -ef`).
- **18. hping3:** Sends a bounded 3-packet TCP probe (`-c 3`) to a target port.
- **0. Exit:** Shows the exit banner and exits the script.

## Installation

```bash
git clone https://github.com/h4ck105/ghost.git
cd ghost
chmod +x GhostWeb.sh

## Usage

```bash
./GhostWeb.sh
