#!/usr/bin/env bash
# 加上這份 dotfiles 需要的 ufw 規則（需 sudo）。重複執行沒關係，已存在的規則 ufw 會跳過。
#
#   - nierbar 熱點（quickshell/.../nierbar/scripts/hotspot.sh）：DHCP、DNS、NAT
#   - Weylus（weylus/.local/bin/weylus-up）：iPad 連進來的 web 1701 與 websocket 9001
#
# 規則綁在 Wi-Fi 介面上，介面名稱每台電腦不同，所以自動偵測；也可以自己指定：
#   ./setup_ufw.sh [wifi-interface]
set -euo pipefail

command -v ufw >/dev/null || { echo "ufw 未安裝：sudo pacman -S ufw" >&2; exit 1; }

dev="${1:-$(nmcli -t -f DEVICE,TYPE device 2>/dev/null | awk -F: '$2=="wifi"{print $1; exit}')}"
[[ -n $dev ]] || { echo "找不到 Wi-Fi 介面，請指定：./setup_ufw.sh <interface>" >&2; exit 1; }
echo "Wi-Fi 介面：$dev"

sudo ufw allow in on "$dev" to any port 67 proto udp comment 'hotspot DHCP'
sudo ufw allow in on "$dev" to any port 53 comment 'hotspot DNS'
sudo ufw route allow in on "$dev" comment 'hotspot NAT'
sudo ufw allow in on "$dev" to any port 1701,9001 proto tcp comment 'weylus'

sudo ufw status | grep -q "^Status: active" || echo "注意：ufw 目前沒有啟用（sudo ufw enable）"
