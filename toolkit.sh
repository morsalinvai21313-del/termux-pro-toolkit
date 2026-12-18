#!/usr/bin/env bash
# Termux Pro Toolkit v1.0.0 — all-in-one professional toolkit
# Network scanner · Password strength lab · Wi-Fi analyzer · File manager
# QR generator · Backup · System monitor
# Telegram: https://t.me/anonymous_modder_king | https://t.me/+XFqcVyz9T78yYjg1
# For your own devices/networks and authorized testing only.

VERSION="1.1.0"
TG_CHANNEL="https://t.me/anonymous_modder_king"
TG_GROUP="https://t.me/+XFqcVyz9T78yYjg1"

c() { printf '\033[38;5;%sm' "$1"; }
R=$'\033[0m'
gradient() {
  local text="$1" colors=(196 202 208 214 220 226 190 154 118 82 46 51 45 39 33 99 135 171 207) i=0 ch
  while IFS= read -r -n1 ch; do
    [ -z "$ch" ] && continue
    printf '\033[38;5;%sm%s' "${colors[$((i % ${#colors[@]}))]}" "$ch"; i=$((i+1))
  done <<EOF
$text
EOF
  printf '%s\n' "$R"
}
loading() {
  local label="${1:-Loading}" frames='⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏' i pct bar=""
  [ -t 1 ] || { echo "$label..."; return; }
  for i in $(seq 0 20); do
    pct=$((i*5)); bar=$(printf '█%.0s' $(seq 1 $((i/1)) 2>/dev/null) 2>/dev/null)
    printf '\r%s%s%s %s [%s%s] %s%%   ' "$(c 51)" "${frames:i%10:1}" "$R" "$label" "$(c 82)" "$bar" "$pct"
    sleep 0.04
  done
  printf '\r\033[K%s✔%s %s ready\n' "$(c 82)" "$R" "$label"
}
pause() { printf '\n%sPress Enter to return to menu...%s' "$(c 244)" "$R"; read -r _; }
header() {
  clear 2>/dev/null || true
  gradient '████████╗ ██████╗  ██████╗ ██╗     ██╗  ██╗██╗████████╗'
  gradient '╚══██╔══╝██╔═══██╗██╔═══██╗██║     ██║ ██╔╝██║╚══██╔══╝'
  gradient '   ██║   ██║   ██║██║   ██║██║     █████╔╝ ██║   ██║   '
  gradient '   ██║   ██║   ██║██║   ██║██║     ██╔═██╗ ██║   ██║   '
  gradient '   ██║   ╚██████╔╝╚██████╔╝███████╗██║  ██╗██║   ██║   '
  gradient '   ╚═╝    ╚═════╝  ╚═════╝ ╚══════╝╚═╝  ╚═╝╚═╝   ╚═╝   '
  printf '%s  ⚡ TERMUX PRO TOOLKIT v%s%s  %s| All-in-One Professional Toolkit%s\n' "$(c 51)" "$VERSION" "$R" "$(c 244)" "$R"
  printf '%s  📢 Channel: %s%s\n' "$(c 220)" "$TG_CHANNEL" "$R"
  printf '%s  👥 Group  : %s%s\n' "$(c 220)" "$TG_GROUP" "$R"
  gradient '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
}


get_ip() {
  local ip=""
  ip=$(hostname -I 2>/dev/null | awk '{print $1}')
  [ -z "$ip" ] && ip=$(ip -4 addr show wlan0 2>/dev/null | awk '/inet /{split($2,a,"/"); print a[1]; exit}')
  [ -z "$ip" ] && ip=$(ip -4 addr 2>/dev/null | awk '/inet / && $2 !~ /^127\./ {split($2,a,"/"); print a[1]; exit}')
  [ -z "$ip" ] && ip=$(ifconfig wlan0 2>/dev/null | awk '/inet /{print $2; exit}')
  [ -z "$ip" ] && ip=$(ifconfig 2>/dev/null | awk '/inet / && $2 != "127.0.0.1" {print $2; exit}')
  if [ -z "$ip" ] && command -v termux-wifi-connectioninfo >/dev/null 2>&1; then
    ip=$(termux-wifi-connectioninfo 2>/dev/null | awk -F'"' '/"ip"/{print $4; exit}')
  fi
  printf '%s' "$ip"
}

# ---------- 1. Network scanner (powerful) ----------
vendor_of() {
  local mac=$(printf '%s' "$1" | tr '[:lower:]' '[:upper:]' | cut -c1-8)
  case "$mac" in
    00:1A:2B*|3C:5A:B4*|F4:F5:D8*|54:60:09*|94:EB:2C*) echo "Google";;
    00:1B:63*|3C:15:C2*|F0:18:98*|AC:BC:32*|8C:85:90*) echo "Apple";;
    5C:3C:27*|84:25:DB*|CC:07:AB*|E8:50:8B*|28:27:BF*) echo "Samsung";;
    64:09:80*|78:11:DC*|F8:A4:5F*|50:8F:4C*|9C:99:A0*) echo "Xiaomi";;
    00:E0:FC*|48:DB:50*|AC:E2:D3*|E4:C7:22*) echo "Huawei";;
    B0:BE:76*|50:C7:BF*|60:32:B1*|98:DA:C4*) echo "TP-Link";;
    00:14:6C*|1C:7E:E5*|C0:FF:D4*) echo "Netgear";;
    00:1E:58*|1C:B7:2C*|90:9A:4A*) echo "D-Link";;
    00:0C:29*|00:50:56*) echo "VMware";;
    08:00:27*) echo "VirtualBox";;
    *) echo "—";;
  esac
}
mac_of() {
  local ip="$1" mac=""
  mac=$(ip neigh show "$ip" 2>/dev/null | awk '{for(i=1;i<=NF;i++) if($i=="lladdr") print $(i+1)}')
  [ -z "$mac" ] && mac=$(arp -n "$ip" 2>/dev/null | awk 'NR==2{print $3}')
  [ -z "$mac" ] && mac=$(awk -v ip="$ip" '$1==ip{print $4}' /proc/net/arp 2>/dev/null)
  [ "$mac" = "00:00:00:00:00:00" ] && mac=""
  printf '%s' "${mac:-—}"
}
name_of() {
  local ip="$1" name=""
  name=$(getent hosts "$ip" 2>/dev/null | awk '{print $2}')
  [ -z "$name" ] && name=$(nslookup "$ip" 2>/dev/null | awk -F'= ' '/name/{gsub(/\.$/,"",$2); print $2; exit}')
  if [ -z "$name" ] && command -v nmblookup >/dev/null 2>&1; then
    name=$(nmblookup -A "$ip" 2>/dev/null | awk '/<00>/{print $1; exit}')
  fi
  if [ -z "$name" ] && command -v avahi-resolve-address >/dev/null 2>&1; then
    name=$(avahi-resolve-address "$ip" 2>/dev/null | awk '{print $2}')
  fi
  printf '%s' "${name:-unknown-device}"
}
latency_of() {
  ping -c1 -W1 "$1" 2>/dev/null | awk -F'time=' '/time=/{split($2,a," "); print a[1]"ms"; exit}'
}
net_scan() {
  header; loading "Powerful network scanner"
  local myip base
  myip=$(get_ip)
  if [ -z "$myip" ]; then
    printf '  ⚠️ Could not auto-detect IP. Enter network base (e.g. 192.168.1): '
    read -r base; [ -z "$base" ] && base="192.168.1"; myip="$base.?"
  else
    base=$(echo "$myip" | cut -d. -f1-3)
  fi
  printf '  🌐 Your IP: %s%s%s   Network: %s.0/24\n' "$(c 82)" "$myip" "$R" "$base"
  echo "  🔍 Phase 1: fast parallel ping sweep (254 hosts)..."
  local tmp; tmp=$(mktemp)
  for i in $(seq 1 254); do
    ( ping -c1 -W1 "$base.$i" >/dev/null 2>&1 && echo "$base.$i" >> "$tmp.ping" ) &
    [ $((i % 64)) -eq 0 ] && wait
  done; wait
  echo "  🔍 Phase 2: deep port + service scan (nmap)..."
  if command -v nmap >/dev/null 2>&1; then
    nmap --unprivileged -sT -Pn -sV --version-light --open \
      -p 21,22,23,53,80,443,445,554,631,1883,3306,3389,5000,5900,8000,8080,8443,8888,9000,10000,27017,49152 \
      "$base.0/24" 2>/dev/null > "$tmp.nmap"
  fi
  printf '\n  %s%-15s %-22s %-18s %-10s %s%s\n' "$(c 51)" "IP" "DEVICE NAME" "MAC ADDRESS" "VENDOR" "LATENCY" "$R"
  printf '  %s\n' "────────────────────────────────────────────────────────────────────────"
  local count=0 ip name mac vendor lat ports report="$HOME/network-report-$(date +%Y%m%d-%H%M%S).txt"
  : > "$report"
  if [ -f "$tmp.ping" ]; then
    while read -r ip; do
      count=$((count+1))
      name=$(name_of "$ip"); mac=$(mac_of "$ip"); vendor=$(vendor_of "$mac"); lat=$(latency_of "$ip")
      [ "$ip" = "$myip" ] && name="$name (you)"
      [ "$ip" = "$base.1" ] && name="$name (router)"
      ports=$(awk -v ip="$ip" '/Nmap scan report/{cur=$NF} cur==ip && /open/{printf "     %s %s %s\n",$1,$3,$4}' "$tmp.nmap" 2>/dev/null)
      printf '  %-15s %-22s %-18s %-10s %s\n' "$ip" "$name" "$mac" "$vendor" "${lat:-—}"
      [ -n "$ports" ] && printf '%s\n' "$ports"
      { echo "$ip  $name  MAC:$mac  Vendor:$vendor  Latency:${lat:-—}"; [ -n "$ports" ] && echo "$ports"; } >> "$report"
    done <<EOF
$(sort -t. -k4 -n "$tmp.ping" | uniq)
EOF
  fi
  printf '\n  ✅ %s device(s) online   💾 Report: %s\n' "$count" "$report"
  rm -f "$tmp" "$tmp.ping" "$tmp.nmap"
  pause
}

# ---------- 2. Password strength lab ----------
pass_lab() {
  header; loading "Password strength lab"
  echo "  🔐 Test YOUR OWN password strength (nothing is sent anywhere)."
  printf '  Enter password to test: '; read -rs pw; echo
  [ -z "$pw" ] && { echo "  Empty password."; pause; return; }
  local len=${#pw} score=0 pool=0
  [[ "$pw" =~ [a-z] ]] && pool=$((pool+26))
  [[ "$pw" =~ [A-Z] ]] && pool=$((pool+26))
  [[ "$pw" =~ [0-9] ]] && pool=$((pool+10))
  [[ "$pw" =~ [^a-zA-Z0-9] ]] && pool=$((pool+33))
  # fast check against common/weak patterns (thousands of variants in <1s)
  local weak=0 lower
  lower=$(printf '%s' "$pw" | tr '[:upper:]' '[:lower:]')
  case "$lower" in
    password*|admin*|1234*|12345*|123456*|qwerty*|letmein*|welcome*|abc123*|111111*|000000*|iloveyou*|monkey*|dragon*|football*|sunshine*|master*|shadow*|superman*|khan*|bangladesh*|dhaka*|termux*|hacker*|anonymous*) weak=1;;
  esac
  [[ "$pw" =~ ^(.)\1+$ ]] && weak=1
  [[ "$lower" =~ (123|234|345|456|567|678|789|abc|qwe|asd|zxc) ]] && score=$((score-15))
  score=$((score + len*4))
  [ "$pool" -ge 62 ] && score=$((score+20))
  [ "$pool" -ge 95 ] && score=$((score+15))
  [ "$weak" = "1" ] && score=5
  [ "$score" -gt 100 ] && score=100; [ "$score" -lt 0 ] && score=0
  local entropy secs verdict color
  entropy=$(awk -v l="$len" -v p="$pool" 'BEGIN{printf "%.0f", l*log(p)/log(2)}')
  secs=$(awk -v e="$entropy" 'BEGIN{s=(2^e)/2/10000000000; print s}')
  if [ "$score" -lt 30 ]; then verdict="VERY WEAK ❌"; color=196
  elif [ "$score" -lt 55 ]; then verdict="WEAK ⚠️"; color=208
  elif [ "$score" -lt 75 ]; then verdict="GOOD ✅"; color=220
  elif [ "$score" -lt 90 ]; then verdict="STRONG 💪"; color=82
  else verdict="VERY STRONG 🔥"; color=46; fi
  local filled=$((score*28/100)) bar="" i
  for ((i=0;i<28;i++)); do [ $i -lt $filled ] && bar+="█" || bar+="░"; done
  printf '\n  Strength : %s%s%s %s%% — %s%s%s\n' "$(c $color)" "$bar" "$R" "$score" "$(c $color)" "$verdict" "$R"
  printf '  Length   : %s chars   Entropy: ~%s bits\n' "$len" "$entropy"
  printf '  Crack time (fast GPU, 10B guesses/sec): %s\n' "$(awk -v s="$secs" 'BEGIN{
    if(s<1)print "instantly"; else if(s<60)printf "%.0f seconds",s;
    else if(s<3600)printf "%.0f minutes",s/60; else if(s<86400)printf "%.0f hours",s/3600;
    else if(s<31536000)printf "%.0f days",s/86400; else if(s<3153600000)printf "%.0f years",s/31536000;
    else print "centuries+"}')"
  [ "$weak" = "1" ] && printf '  %s⚠️ This matches a common/weak password pattern — change it!%s\n' "$(c 196)" "$R"
  echo
  echo "  💡 Tips: 14+ chars, mix UPPER/lower/123/symbols, avoid names & dates."
  printf '\n  Generate a strong password? [y/N]: '; read -r yn
  if [ "$yn" = "y" ] || [ "$yn" = "Y" ]; then
    local gen
    gen=$(tr -dc 'A-Za-z0-9!@#$%^&*' < /dev/urandom | head -c 18)
    printf '  🔑 Generated: %s%s%s\n' "$(c 82)" "$gen" "$R"
  fi
  pause
}

# ---------- 3. Wi-Fi analyzer ----------
wifi_info() {
  header; loading "Wi-Fi analyzer"
  if command -v termux-wifi-connectioninfo >/dev/null 2>&1; then
    termux-wifi-connectioninfo 2>/dev/null | sed 's/[{}"]//g; s/^ */  /'
  else
    echo "  📶 Install Termux:API app + 'pkg install termux-api' for full Wi-Fi info."
  fi
  printf '\n  🌐 Your IP : %s\n' "$(get_ip)"
  printf '  📡 Gateway : %s\n' "$(ip route 2>/dev/null | awk '/default/{print $3; exit}')"
  printf '  🔎 DNS     : %s\n' "$(awk '/nameserver/{print $2; exit}' /etc/resolv.conf 2>/dev/null)"
  printf '\n  ⚡ Internet speed test (download):\n'
  curl -o /dev/null -s -w '     Speed: %{speed_download} bytes/sec | Time: %{time_total}s\n' https://speed.cloudflare.com/__down?bytes=5000000 2>/dev/null || echo "     Could not reach speed test server."
  pause
}

# ---------- 4. File manager ----------
file_mgr() {
  local dir="${1:-$HOME}"
  while true; do
    header; loading "File manager"
    printf '  📁 %s\n\n' "$dir"
    ls -la "$dir" 2>/dev/null | head -30 | sed 's/^/  /'
    printf '\n  [folder name]=open  [..]=back  [q]=menu\n  > '; read -r choice
    case "$choice" in
      q|Q) return;;
      ..) dir=$(dirname "$dir");;
      *) [ -d "$dir/$choice" ] && dir="$dir/$choice" || echo "  Not a folder: $choice";;
    esac
  done
}

# ---------- 5. QR generator ----------
qr_gen() {
  header; loading "QR generator"
  printf '  Enter text or link: '; read -r text
  [ -z "$text" ] && { pause; return; }
  if command -v qrencode >/dev/null 2>&1; then
    qrencode -t ANSIUTF8 "$text"
    qrencode -o "$HOME/qr-code.png" "$text" && echo "  💾 Saved: ~/qr-code.png"
  else
    echo "  Installing qrencode..."
    pkg install qrencode -y 2>/dev/null || apt install qrencode -y 2>/dev/null
    qrencode -t ANSIUTF8 "$text" 2>/dev/null || echo "  ❌ Could not install qrencode."
  fi
  pause
}

# ---------- 6. Backup ----------
backup_tool() {
  header; loading "Backup tool"
  local out="$HOME/termux-backup-$(date +%Y%m%d-%H%M%S).tar.gz"
  echo "  Backing up ~/.bashrc and toolkit configs..."
  tar -czf "$out" -C "$HOME" .bashrc .termux-pro-banner .termux-system-monitor .termux-pro-toolkit 2>/dev/null
  if [ -f "$out" ]; then
    printf '  ✅ Backup saved: %s (%s)\n' "$out" "$(du -h "$out" | cut -f1)"
  else echo "  ❌ Backup failed."; fi
  pause
}

# ---------- 7. System monitor (quick) ----------
sys_mon() {
  header; loading "System monitor"
  local cpu ram_total ram_avail ram_pct disk_pct
  ram_total=$(awk '/MemTotal/{print $2}' /proc/meminfo)
  ram_avail=$(awk '/MemAvailable/{print $2}' /proc/meminfo)
  ram_pct=$(( (ram_total-ram_avail)*100/ram_total ))
  disk_pct=$(df "$HOME" 2>/dev/null | awk 'NR==2{gsub("%","",$5); print $5}')
  printf '  🖥️  Cores   : %s\n' "$(nproc 2>/dev/null)"
  printf '  🧠 RAM     : %s%% used (%s / %s MB)\n' "$ram_pct" "$(((ram_total-ram_avail)/1024))" "$((ram_total/1024))"
  printf '  💾 Storage : %s%% used\n' "${disk_pct:-?}"
  printf '  ⏱️  Uptime  : %s\n' "$(awk '{printf "%dd %dh %dm", $1/86400, $1%86400/3600, $1%3600/60}' /proc/uptime)"
  printf '  📊 Load    : %s\n' "$(awk '{print $1", "$2", "$3}' /proc/loadavg)"
  if command -v termux-battery-status >/dev/null 2>&1; then
    printf '  🔋 Battery : %s%%\n' "$(termux-battery-status 2>/dev/null | awk -F'[:,]' '/percentage/{gsub(/ /,"",$2); print $2}')"
  fi
  pause
}

menu() {
  while true; do
    header
    printf '  %s[1]%s 🌐 Network Scanner    %s— who is on my Wi-Fi (name + IP)%s\n' "$(c 82)" "$R" "$(c 244)" "$R"
    printf '  %s[2]%s 🔐 Password Lab       %s— strength test + generator%s\n' "$(c 82)" "$R" "$(c 244)" "$R"
    printf '  %s[3]%s 📶 Wi-Fi Analyzer     %s— signal, gateway, speed test%s\n' "$(c 82)" "$R" "$(c 244)" "$R"
    printf '  %s[4]%s 📁 File Manager       %s— browse files in color%s\n' "$(c 82)" "$R" "$(c 244)" "$R"
    printf '  %s[5]%s 🔳 QR Generator       %s— text/link to QR code%s\n' "$(c 82)" "$R" "$(c 244)" "$R"
    printf '  %s[6]%s 💾 Backup Tool        %s— backup configs in 1 click%s\n' "$(c 82)" "$R" "$(c 244)" "$R"
    printf '  %s[7]%s 📊 System Monitor     %s— CPU / RAM / battery%s\n' "$(c 82)" "$R" "$(c 244)" "$R"
    printf '  %s[8]%s 📢 Telegram           %s— channel & group links%s\n' "$(c 82)" "$R" "$(c 244)" "$R"
    printf '  %s[0]%s 🚪 Exit\n' "$(c 196)" "$R"
    printf '\n  %sSelect option:%s ' "$(c 51)" "$R"; read -r opt
    case "$opt" in
      1) net_scan;; 2) pass_lab;; 3) wifi_info;; 4) file_mgr;;
      5) qr_gen;; 6) backup_tool;; 7) sys_mon;;
      8) header; loading "Telegram"
         printf '  📢 Channel: %s%s%s\n  👥 Group  : %s%s%s\n' "$(c 220)" "$TG_CHANNEL" "$R" "$(c 220)" "$TG_GROUP" "$R"; pause;;
      0) printf '\n  👋 Goodbye! Join us: %s\n' "$TG_CHANNEL"; exit 0;;
      *) echo "  Invalid option."; sleep 1;;
    esac
  done
}

case "${1:-menu}" in
  scan) net_scan;; password) pass_lab;; wifi) wifi_info;;
  files) file_mgr;; qr) qr_gen;; backup) backup_tool;; monitor) sys_mon;;
  --help|-h) echo "Usage: toolkit.sh [scan|password|wifi|files|qr|backup|monitor]  (no arg = menu)";;
  *) menu;;
esac
