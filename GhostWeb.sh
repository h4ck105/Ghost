#!/usr/bin/env bash

# Colors
WHITE='\033[1;37m'
RED='\033[1;31m'
BLOOD_RED='\033[38;5;88m'
GREEN='\033[1;32m'
CYAN='\033[1;36m'
YELLOW='\033[1;33m'

# Gradient shades for GHOST banner (light red -> deep blood red)
R1='\033[38;5;196m'
R2='\033[38;5;160m'
R3='\033[38;5;124m'
R4='\033[38;5;88m'
R5='\033[38;5;52m'

RESET='\033[0m'

LOG_DIR="${PREFIX:-$HOME}/.local/share/system_watcher"
LOG_FILE="$LOG_DIR/activity.log"
mkdir -p "$LOG_DIR"

show_banner() {
    clear
    printf "%b%s%b\n" "$R1" "▄████  ██░ ██  ▒█████    ██████ ▄▄▄█████▓" "$RESET"
    printf "%b%s%b\n" "$R1" " ██▒ ▀█▒▓██░ ██▒▒██▒  ██▒▒██    ▒ ▓  ██▒ ▓▒" "$RESET"
    printf "%b%s%b\n" "$R2" "▒██░▄▄▄░▒██▀▀██░▒██░  ██▒░ ▓██▄   ▒ ▓██░ ▒░" "$RESET"
    printf "%b%s%b\n" "$R2" "░▓█  ██▓░▓█ ░██ ▒██   ██░  ▒   ██▒░ ▓██▓ ░ " "$RESET"
    printf "%b%s%b\n" "$R3" "░▒▓███▀▒░▓█▒░██▓░ ████▓▒░▒██████▒▒  ▒██▒ ░ " "$RESET"
    printf "%b%s%b\n" "$R3" " ░▒   ▒  ▒ ░░▒░▒░ ▒░▒░▒░ ▒ ▒▓▒ ▒ ░  ▒ ░░   " "$RESET"
    printf "%b%s%b\n" "$R4" "  ░   ░  ▒ ░▒░ ░  ░ ▒ ▒░ ░ ░▒  ░ ░    ░    " "$RESET"
    printf "%b%s%b\n" "$R4" "░ ░   ░  ░  ░░ ░░ ░ ░ ▒  ░  ░  ░    ░      " "$RESET"
    printf "%b%s%b\n" "$R5" "      ░  ░  ░  ░    ░ ░        ░           " "$RESET"
    echo ""
}

show_exit_banner() {
    clear
    echo -e "${BLOOD_RED}"
    cat << "BYE_EOF"
█████▄ ██  ██ ██████   ▄█████ ██  ██ ▄█████ ██ ▄█▀ ██████ █████▄    
██▄▄██  ▀██▀  ██▄▄     ▀▀▀▄▄▄ ██  ██ ██     ████   ██▄▄   ██▄▄██▄   
██▄▄█▀   ██   ██▄▄▄▄   █████▀ ▀████▀ ▀█████ ██ ▀█▄ ██▄▄▄▄ ██   ██ ▄
BYE_EOF
    echo -e "${RESET}"
}

reset_screen() {
    echo ""
    echo -e "${CYAN}Resetting...${RESET}"
    sleep 1
}

require_cmd() {
    local cmd="$1"
    if ! command -v "$cmd" &>/dev/null; then
        echo -e "${RED}[!] '$cmd' is not installed.${RESET}"
        echo -e "${YELLOW}[*] Install with: pkg install $cmd  (or apt/pip/git as needed)${RESET}"
        read -rp "Press Enter to continue..."
        reset_screen
        return 1
    fi
    return 0
}

log_action() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

show_category_menu() {
    local c1_w=19
    local c2_w=18
    local c3_w=19

    _pad_line() {
        local raw="$1" styled="$2" width="$3"
        local plain pad
        plain=$(printf "%b" "$raw" | sed -E 's/\x1b\[[0-9;]*m//g')
        pad=$((width - ${#plain}))
        ((pad < 0)) && pad=0
        printf "%b%*s" "$styled" "$pad" ""
    }

    _top_box() {
        local title="$1" width="$2"
        local prefix="── ${title} "
        local rem=$((width - ${#prefix}))
        ((rem < 1)) && rem=1
        local dashes
        dashes=$(printf '─%.0s' $(seq 1 "$rem"))
        printf "%b┌%s%s┐%b" "$RED" "$prefix" "$dashes" "$RESET"
    }

    _bot_box() {
        local width="$1"
        local dashes
        dashes=$(printf '─%.0s' $(seq 1 "$width"))
        printf "%b└%s┘%b" "$RED" "$dashes" "$RESET"
    }

    _row_box() {
        local raw="$1" styled="$2" width="$3"
        printf "%b│%b " "$RED" "$RESET"
        _pad_line "$raw" "$styled" "$((width - 2))"
        printf " %b│%b" "$RED" "$RESET"
    }

    _top_box "SCANNING" "$c1_w";    printf " "
    _top_box "VULN & WEB" "$c2_w";  printf " "
    _top_box "OSINT & LAB" "$c3_w"; echo ""

    _row_box "1. Tor+IP"      "${BLOOD_RED}1.${RESET} ${WHITE}Tor+IP${RESET}"      "$c1_w"; printf " "
    _row_box "7. Nikto"       "${BLOOD_RED}7.${RESET} ${WHITE}Nikto${RESET}"       "$c2_w"; printf " "
    _row_box "13. Harvester"  "${BLOOD_RED}13.${RESET} ${WHITE}Harvester${RESET}"  "$c3_w"; echo ""

    _row_box "2. Nmap (30)"   "${BLOOD_RED}2.${RESET} ${WHITE}Nmap (30)${RESET}"   "$c1_w"; printf " "
    _row_box "8. Nuclei"      "${BLOOD_RED}8.${RESET} ${WHITE}Nuclei${RESET}"      "$c2_w"; printf " "
    _row_box "14. Sherlock"   "${BLOOD_RED}14.${RESET} ${WHITE}Sherlock${RESET}"   "$c3_w"; echo ""

    _row_box "3. Mass 1-65k"  "${BLOOD_RED}3.${RESET} ${WHITE}Mass 1-65k${RESET}"  "$c1_w"; printf " "
    _row_box "9. WPScan"      "${BLOOD_RED}9.${RESET} ${WHITE}WPScan${RESET}"      "$c2_w"; printf " "
    _row_box "15. Metasploit" "${BLOOD_RED}15.${RESET} ${WHITE}Metasploit${RESET}" "$c3_w"; echo ""

    _row_box "4. Subdomains"  "${BLOOD_RED}4.${RESET} ${WHITE}Subdomains${RESET}"  "$c1_w"; printf " "
    _row_box "10. SQLMap"     "${BLOOD_RED}10.${RESET} ${WHITE}SQLMap${RESET}"     "$c2_w"; printf " "
    _row_box "16. Session Log""${BLOOD_RED}16.${RESET} ${WHITE}Session Log${RESET}" "$c3_w"; echo ""

    _row_box "5. Dir Enum"    "${BLOOD_RED}5.${RESET} ${WHITE}Dir Enum${RESET}"    "$c1_w"; printf " "
    _row_box "11. Hydra"      "${BLOOD_RED}11.${RESET} ${WHITE}Hydra${RESET}"      "$c2_w"; printf " "
    _row_box "17. Net/Procs"  "${BLOOD_RED}17.${RESET} ${WHITE}Net/Procs${RESET}"  "$c3_w"; echo ""

    _row_box "6. Tech/HTTP"   "${BLOOD_RED}6.${RESET} ${WHITE}Tech/HTTP${RESET}"   "$c1_w"; printf " "
    _row_box "12. Web Vuln"   "${BLOOD_RED}12.${RESET} ${WHITE}Web Vuln${RESET}"   "$c2_w"; printf " "
    _row_box "18. hping3"     "${BLOOD_RED}18.${RESET} ${WHITE}hping3${RESET}"     "$c3_w"; echo ""

    _bot_box "$c1_w"; printf " "
    _bot_box "$c2_w"; printf " "
    _bot_box "$c3_w"; echo ""
    printf "%b[0] > Exit%b\n" "$RED" "$RESET"
}

tor_check_start() {
    require_cmd "tor" || return
    if pgrep -x "tor" >/dev/null 2>&1; then
        echo -e "${GREEN}[+] Tor is already running.${RESET}"
    else
        echo -e "${CYAN}[*] Starting Tor service...${RESET}"
        tor >/dev/null 2>&1 &
        sleep 2
        if pgrep -x "tor" >/dev/null 2>&1; then
            echo -e "${GREEN}[+] Tor started (SOCKS5 on 127.0.0.1:9050).${RESET}"
            log_action "Started Tor"
        else
            echo -e "${RED}[!] Failed to start Tor.${RESET}"
        fi
    fi

    if command -v curl &>/dev/null; then
        echo -e "${CYAN}[*] Checking Tor exit IP...${RESET}"
        curl -s --socks5-hostname 127.0.0.1:9050 https://check.torproject.org/api/ip || echo "Could not verify IP."
    fi

    read -rp "Press Enter to continue..."
    reset_screen
}

run_nmap_menu() {
    require_cmd "nmap" || return
    show_banner
    echo -e "${CYAN}=== Nmap Scan Presets (Authorized Lab Targets Only) ===${RESET}"
    echo " 1) Default Top 1000 Scan               16) Skip Ping Discovery (-Pn)"
    echo " 2) TCP Connect Scan (-sT)              17) TCP SYN Ping (-PS22,80,443)"
    echo " 3) Service Version Scan (-sV)          18) TCP ACK Ping (-PA80,443)"
    echo " 4) Fast Top 100 Ports (-F)             19) UDP Ping Discovery (-PU)"
    echo " 5) All 65,535 Ports (-p-)              20) ICMP Echo Ping (-PE)"
    echo " 6) Default NSE Scripts (-sC)          21) Safe NSE Scripts (--script safe)"
    echo " 7) Version + Default Scripts (-sCV)    22) Discovery NSE (--script discovery)"
    echo " 8) Vulnerability NSE (--script vuln)   23) Banner Grabbing (--script banner)"
    echo " 9) HTTP Title Scan (--script http-title) 24) HTTP Headers (--script http-headers)"
    echo "10) HTTP Methods (--script http-methods) 25) HTTP Robots (--script http-robots.txt)"
    echo "11) SSL/TLS Cert Info (--script ssl-cert) 26) DNS Info (--script dns-nsid)"
    echo "12) SMB OS Discovery (--script smb-os-discovery) 27) SMB Shares (--script smb-enum-shares)"
    echo "13) FTP Anonymous Check (--script ftp-anon) 28) SSH Hostkeys (--script ssh-hostkey)"
    echo "14) Timing Template T2 (-T2)           29) Timing Template T4 (-T4)"
    echo "15) Verbose Scan (-v -sV)              30) Custom Ports (-p 80,443,8080,8443 -sV)"
    echo " 0) Back to Main Menu"
    echo ""
    read -rp "Select Nmap scan type (1-30): " scan_choice

    [[ "$scan_choice" == "0" || -z "$scan_choice" ]] && { reset_screen; return; }
    read -rp "Enter AUTHORIZED target IP/Domain/CIDR: " target
    [[ -z "$target" ]] && { reset_screen; return; }

    log_action "Nmap preset #$scan_choice on $target"

    case "$scan_choice" in
        1)  nmap "$target" ;;
        2)  nmap -sT "$target" ;;
        3)  nmap -sV "$target" ;;
        4)  nmap -F "$target" ;;
        5)  nmap -p- -T4 "$target" ;;
        6)  nmap -sC "$target" ;;
        7)  nmap -sCV "$target" ;;
        8)  nmap --script vuln "$target" ;;
        9)  nmap -p 80,443 --script http-title "$target" ;;
        10) nmap -p 80,443 --script http-methods "$target" ;;
        11) nmap -p 443 --script ssl-cert "$target" ;;
        12) nmap -p 139,445 --script smb-os-discovery "$target" ;;
        13) nmap -p 21 --script ftp-anon "$target" ;;
        14) nmap -T2 -sV "$target" ;;
        15) nmap -v -sV "$target" ;;
        16) nmap -Pn "$target" ;;
        17) nmap -PS22,80,443 "$target" ;;
        18) nmap -PA80,443 "$target" ;;
        19) nmap -PU "$target" ;;
        20) nmap -PE "$target" ;;
        21) nmap --script safe "$target" ;;
        22) nmap --script discovery "$target" ;;
        23) nmap -sV --script banner "$target" ;;
        24) nmap -p 80,443 --script http-headers "$target" ;;
        25) nmap -p 80,443 --script http-robots.txt "$target" ;;
        26) nmap -p 53 --script dns-nsid "$target" ;;
        27) nmap -p 139,445 --script smb-enum-shares "$target" ;;
        28) nmap -p 22 --script ssh-hostkey "$target" ;;
        29) nmap -T4 -sV "$target" ;;
        30) nmap -p 80,443,8080,8443 -sV "$target" ;;
        *)  echo -e "${RED}Invalid scan choice.${RESET}" ;;
    esac

    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

mass_port_scan() {
    require_cmd "nmap" || return
    read -rp "Enter AUTHORIZED target IP/Domain: " target
    [[ -z "$target" ]] && { reset_screen; return; }
    echo -e "${YELLOW}[*] Scanning all 65,535 ports...${RESET}"
    log_action "Mass port scan (1-65535) on $target"
    nmap -p 1-65535 -T4 --open "$target"
    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

subdomain_enum() {
    read -rp "Enter AUTHORIZED target domain (e.g. lab.local): " domain
    [[ -z "$domain" ]] && { reset_screen; return; }
    log_action "Subdomain enum on $domain"

    if command -v subfinder &>/dev/null; then
        subfinder -d "$domain" -silent
    elif command -v assetfinder &>/dev/null; then
        assetfinder --subs-only "$domain"
    elif command -v amass &>/dev/null; then
        amass enum -passive -d "$domain"
    else
        echo -e "${RED}[!] Install subfinder, assetfinder, or amass first.${RESET}"
    fi

    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

dir_bruteforce() {
    read -rp "Enter AUTHORIZED target URL (e.g. http://lab.local): " url
    [[ -z "$url" ]] && { reset_screen; return; }
    read -rp "Wordlist path: " wl
    if [[ -z "$wl" || ! -f "$wl" ]]; then
        echo -e "${RED}[!] Valid wordlist file path is required.${RESET}"
        read -rp "Press Enter to continue..."
        reset_screen
        return
    fi
    log_action "Directory enum on $url"

    if command -v gobuster &>/dev/null; then
        gobuster dir -u "$url" -w "$wl"
    elif command -v ffuf &>/dev/null; then
        ffuf -u "${url%/}/FUZZ" -w "$wl"
    else
        echo -e "${RED}[!] Install gobuster or ffuf first.${RESET}"
    fi

    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

run_web_tech() {
    read -rp "Enter AUTHORIZED target URL/Domain: " target
    if [[ -n "$target" ]]; then
        log_action "Web tech check on $target"
        if command -v whatweb &>/dev/null; then
            whatweb "$target"
        elif command -v httpx &>/dev/null; then
            echo "$target" | httpx -tech-detect -status-code
        else
            echo -e "${RED}[!] Install whatweb or httpx first.${RESET}"
        fi
    fi
    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

run_nikto_scan() {
    require_cmd "nikto" || return
    read -rp "Enter AUTHORIZED target URL/IP: " target
    [[ -n "$target" ]] && { log_action "Nikto scan on $target"; nikto -h "$target"; }
    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

run_nuclei_scan() {
    require_cmd "nuclei" || return
    read -rp "Enter AUTHORIZED target URL: " target
    [[ -n "$target" ]] && { log_action "Nuclei scan on $target"; nuclei -u "$target"; }
    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

run_wpscan() {
    require_cmd "wpscan" || return
    read -rp "Enter AUTHORIZED WordPress URL: " target
    [[ -n "$target" ]] && { log_action "WPScan on $target"; wpscan --url "$target"; }
    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

run_sqlmap() {
    require_cmd "sqlmap" || return
    read -rp "Enter AUTHORIZED target URL: " target
    [[ -n "$target" ]] && { log_action "SQLMap on $target"; sqlmap -u "$target" --batch; }
    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

run_hydra_audit() {
    require_cmd "hydra" || return
    read -rp "Enter AUTHORIZED target host/IP: " target
    read -rp "Service (ssh/ftp/http-post-form): " svc
    read -rp "Username: " user
    read -rp "Wordlist path: " wl
    if [[ -n "$target" && -n "$svc" && -n "$user" && -f "$wl" ]]; then
        log_action "Hydra $svc audit on $target"
        hydra -l "$user" -P "$wl" "$target" "$svc"
    else
        echo -e "${RED}[!] Missing inputs or invalid wordlist path.${RESET}"
    fi
    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

web_vuln_scanner() {
    read -rp "Enter AUTHORIZED target URL (e.g. http://target.local): " target
    [[ -z "$target" ]] && { reset_screen; return; }
    log_action "Web vuln scan on $target"

    if command -v nikto &>/dev/null; then
        nikto -h "$target"
    elif command -v nuclei &>/dev/null; then
        nuclei -u "$target"
    else
        echo -e "${RED}[!] Neither nikto nor nuclei is installed.${RESET}"
    fi

    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

run_harvester_scan() {
    require_cmd "theHarvester" || return
    read -rp "Enter AUTHORIZED target domain: " domain
    [[ -n "$domain" ]] && { log_action "theHarvester on $domain"; theHarvester -d "$domain" -b all; }
    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

run_sherlock_osint() {
    read -rp "Enter username to search (OSINT): " username
    if [[ -n "$username" ]]; then
        log_action "Sherlock OSINT search for $username"
        if command -v sherlock &>/dev/null; then
            sherlock "$username"
        elif [[ -f "$HOME/sherlock/sherlock_project/sherlock.py" ]]; then
            python3 "$HOME/sherlock/sherlock_project/sherlock.py" "$username"
        elif [[ -f "$HOME/sherlock/sherlock.py" ]]; then
            python3 "$HOME/sherlock/sherlock.py" "$username"
        else
            echo -e "${RED}[!] Sherlock is not installed.${RESET}"
            echo -e "${YELLOW}[*] Install via pip: pkg install python && pip install sherlock-project${RESET}"
        fi
    fi
    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

run_metasploit() {
    require_cmd "msfconsole" || return
    log_action "Launched msfconsole"
    msfconsole
    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

view_session_log() {
    cat "$LOG_FILE" 2>/dev/null || echo "No log entries yet."
    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

check_sockets_and_procs() {
    echo -e "${CYAN}=== Active Sockets ===${RESET}"
    if command -v ss &>/dev/null; then
        ss -tulnp
    elif command -v netstat &>/dev/null; then
        netstat -tuln
    else
        echo -e "${RED}[!] Install iproute2 (ss) or net-tools (netstat).${RESET}"
    fi
    echo ""
    echo -e "${CYAN}=== Running Processes ===${RESET}"
    ps -ef
    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

run_hping3_probe() {
    require_cmd "hping3" || return
    read -rp "Enter AUTHORIZED target IP/Host: " target
    read -rp "Enter target port (e.g. 80): " port
    if [[ -n "$target" && -n "$port" ]]; then
        log_action "hping3 3-packet SYN probe on $target:$port"
        hping3 -S -p "$port" -c 3 "$target"
    else
        echo -e "${RED}[!] Target and port are required.${RESET}"
    fi
    echo ""
    read -rp "Press Enter to continue..."
    reset_screen
}

while true; do
    show_banner
    show_category_menu
    echo ""
    printf "${RED}Choice >> ${RESET}"
    read -r choice

    case "$choice" in
        1)  tor_check_start ;;
        2)  run_nmap_menu ;;
        3)  mass_port_scan ;;
        4)  subdomain_enum ;;
        5)  dir_bruteforce ;;
        6)  run_web_tech ;;
        7)  run_nikto_scan ;;
        8)  run_nuclei_scan ;;
        9)  run_wpscan ;;
        10) run_sqlmap ;;
        11) run_hydra_audit ;;
        12) web_vuln_scanner ;;
        13) run_harvester_scan ;;
        14) run_sherlock_osint ;;
        15) run_metasploit ;;
        16) view_session_log ;;
        17) check_sockets_and_procs ;;
        18) run_hping3_probe ;;
        0)
            show_exit_banner
            sleep 1
            exit 0
            ;;
        *)
            echo -e "${RED}Invalid option.${RESET}"
            sleep 1
            ;;
    esac
done
