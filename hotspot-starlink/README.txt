PANDUAN PEMASANGAN - HOTSPOT STARLINK (DNA PROTECTED)
=====================================================
1. Di Winbox > Files, SANDARKAN folder lama dahulu (contoh: tukar nama "mia" kepada "mia-lama").
2. Seret folder "hotspot-starlink" ke Files (atau flash/hotspot-starlink).
3. IP > Hotspot > Server Profiles > buka profil aktif > HTML Directory = "hotspot-starlink".
4. Tab Login: kekalkan HTTP CHAP dan Trial seperti sebelum ini.
5. Apply > OK.

YANG PERLU DIEDIT DALAM login.html
- WORKER_URL (cari "KONFIGURASI") dan action borang profileForm: sekarang https://wifi.cctv2desa.workers.dev (contoh).
  Tukar kedua-duanya kepada worker sebenar anda.
- ADMIN_WA: tukar 60XXXXXXXXXX kepada nombor WhatsApp admin.

PERKARA PENTING
- Walled Garden MikroTik mesti membenarkan domain worker anda.
- Skrip DNA/TLS/Trial/Profile disalin sama seperti templat lama (hash DNA tidak berubah).
- Satu-satunya perubahan skrip: kunci peribadi RSA tidak lagi dipaparkan (kunci awam sahaja).
- Fail xml/, radvert, redirect, rlogin disalin dari templat lama.
