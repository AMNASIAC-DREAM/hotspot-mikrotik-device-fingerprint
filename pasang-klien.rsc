# PASANG KLIEN HOTSPOT (RouterOS v6 / v7)
# 1) Dapatkan nilai dari admin, isi di bawah
# 2) Upload fail ini ke Files, kemudian: /import pasang-klien.rsc
# Jalankan SEKALI pada router yang BELUM ada hotspot. Buat backup dahulu.

# ---- daripada admin ----
:global wpVps "ISI-IP-VPS"
:global wpVpnUser "ISI"
:global wpVpnPass "ISI"
:global wpApiPass "ISI"
:global wpSiteId "ISI"
:global wpCronKey "ISI"

# ---- ikut router klien ----
# Port/bridge untuk WiFi pelanggan (mesti bebas, bukan ahli bridge lain)
:global wpLan "ether3"
# Port internet
:global wpWan "ether1"
# hEX / peranti ada folder flash: "flash/hotspot-starlink"
:global wpHtml "hotspot-starlink"

:if ($wpVpnPass = "ISI" || $wpApiPass = "ISI") do={ :error "Isi nilai dalam script dahulu" }

# == MUAT TURUN SEMUA FAIL PORTAL DARI GITHUB ===
:put "Memuat turun fail portal login hotspot..."
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/README.txt")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/error.html")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/errors.txt")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/favicon.ico")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/jsencrypt.min.js")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/login.html")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/logout.html")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/md5.js")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/radvert.html")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/redirect.html")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/rlogin.html")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/status.html")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/style.css")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/css/style.css")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/img/password.svg")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/img/user.svg")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/xml/WISPAccessGatewayParam.xsd")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/xml/alogin.html")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/xml/error.html")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/xml/flogout.html")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/xml/login.html")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/xml/logout.html")
/tool fetch url="https://githubusercontent.com" dst-path=($wpHtml . "/xml/rlogin.html")

:delay 2s
:if ([:len [/file find where name=($wpHtml . "/login.html")]] = 0) do={ :error "Gagal muat turun login.html. Semak sambungan internet router." }

# 1. VPN L2TP
/interface l2tp-client add name=l2tp-vps connect-to=$wpVps user=$wpVpnUser password=$wpVpnPass profile=default-encryption add-default-route=no use-peer-dns=no disabled=no comment="wp"

# 2. Firewall: API hanya dari VPN
:global wpFirst [/ip firewall filter find where dynamic=no]
/ip firewall filter add chain=input action=accept protocol=tcp dst-port=8728 in-interface=l2tp-vps src-address=10.20.30.0/24 comment="wp-api"
:if ([:len $wpFirst] > 0) do={ /ip firewall filter move [find where comment="wp-api"] destination=[:pick $wpFirst 0] }
/ip firewall filter add chain=input action=drop protocol=udp dst-port=53 in-interface=$wpWan comment="wp-dns"
/ip firewall filter add chain=input action=drop protocol=tcp dst-port=53 in-interface=$wpWan comment="wp-dns"

# 3. Hotspot
/ip address add address=192.168.85.1/24 interface=$wpLan comment="wp"
/ip pool add name=wp-pool ranges=192.168.85.10-192.168.85.254
/ip dhcp-server add name=wp-dhcp interface=$wpLan address-pool=wp-pool disabled=no
/ip dhcp-server network add address=192.168.85.0/24 gateway=192.168.85.1 dns-server=192.168.85.1
/ip dns set servers=8.8.8.8,1.1.1.1 allow-remote-requests=yes
/ip dns static add name=wifi-desa.net address=192.168.85.1 comment="wp-portal"
/ip firewall nat add chain=srcnat src-address=192.168.85.0/24 out-interface=$wpWan action=masquerade comment="wp"
/ip hotspot profile add name=wp-prof hotspot-address=192.168.85.1 dns-name=wifi-desa.net html-directory=$wpHtml login-by=http-chap,http-pap,cookie
/ip hotspot add name=wp-hotspot interface=$wpLan profile=wp-prof address-pool=wp-pool disabled=no

# 4. Walled garden (domain tertentu sahaja)
/ip hotspot walled-garden add dst-host=pintasan.cu.ma action=allow comment="wp panel"
/ip hotspot walled-garden add dst-host=ai.pintasanmewah.workers.dev action=allow comment="wp ai"
/ip hotspot walled-garden ip add dst-address=69.164.250.130 action=accept comment="wp php"
/ip hotspot walled-garden add dst-host=github.com action=allow comment="github utama"
/ip hotspot walled-garden add dst-host=*.github.com action=allow comment="github subdomain"
/ip hotspot walled-garden add dst-host=*.githubusercontent.com action=allow comment="github download apk/raw"
/ip hotspot walled-garden ip add action=accept dst-host=cloud.pintasanmewah.workers.dev comment="muat turun APK"
/ip hotspot walled-garden add dst-host=cloud.pintasanmewah.workers.dev comment="muat turun APK"

# 5. API dengan user khas
/user group add name=wp-api policy=api,read,write,test
/user add name=apiweb group=wp-api password=$wpApiPass comment="wp"
/ip service set api disabled=no address=10.20.30.0/24

# 6. Scheduler sync
/system scheduler add name=panel-sync interval=10m start-time=startup policy=ftp,read,write,test on-event=("/tool fetch url=\"https://cu.ma" . $wpCronKey . "&site=" . $wpSiteId . "\" mode=https check-certificate=no keep-result=no")

# 7. Anti-Tethering / Anti-Share Hotspot (TTL = 1)
/ip firewall mangle add chain=postrouting out-interface=$wpLan action=change-ttl new-ttl=set:1 passthrough=yes comment="wp-anti-share"
/ip firewall filter add chain=forward src-address=192.168.85.0/24 ttl=less-than:63 action=drop comment="wp-anti-share-filter"

:set wpVpnPass
:set wpApiPass
:set wpCronKey
:put "Siap. Minta admin tekan Uji Router di panel."
