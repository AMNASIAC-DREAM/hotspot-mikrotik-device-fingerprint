# Halaman Login Hotspot MikroTik

Halaman login dan script pemasangan untuk klien. Servis panel voucher adalah berbayar.

## Paparan

### Halaman login pelanggan
<p>
<img src="screenshots/login.png" alt="Log masuk" width="180">
<img src="screenshots/pakej.png" alt="Pakej" width="180">
<img src="screenshots/ai.png" alt="Pembantu AI" width="180">
<img src="screenshots/info.png" alt="Info peranti" width="180">
<img src="screenshots/profil.png" alt="Profil" width="180">
</p>

### Panel klien
**Log masuk panel**

![Log masuk panel](screenshots/panel-login.png)

**Ringkasan**

![Ringkasan](screenshots/panel.png)

**Jana voucher**

![Jana voucher](screenshots/jana.png)

**Senarai voucher**

![Senarai voucher](screenshots/senarai.png)

---

## Pemasangan Pantas (1 Skrip Automatik)

> **Amaran Keselamatan:** Jangan sesekali memuat naik fail `pasang-klien.rsc` yang telah diisi kata laluan (VPN/API) ke repository GitHub **Public**. Jika ingin menyimpan skrip pemasangan anda sendiri di GitHub, gunakan butang **Use this template** dan pilih **Private** (jangan guna *Fork* biasa daripada repo *Public* kerana ia kekal terbuka kepada umum).

> **Peringatan Router:** Jalankan skrip ini pada router yang **belum** ada konfigurasi Hotspot. Pastikan port WiFi pelanggan (`ether3` secara lalai) bebas dan bukan ahli mana-mana `Bridge`. Sila buat *backup* router dahulu.

### Cara A: Terus di Router MikroTik (Tanpa Buat Repo GitHub Sendiri)
1. **Dapatkan Maklumat Akaun:** Hubungi admin untuk dapatkan akaun panel, `SITE_ID`, dan nilai pemasangan.
2. **Muat Turun Skrip ke MikroTik:** Buka **New Terminal** di WinBox dan jalankan:
   ```routeros
   /tool fetch url="https://githubusercontent.com" dst-path="pasang-klien.rsc"
   ```
3. **Isi Nilai Klien dalam Skrip:**
   Edit fail `pasang-klien.rsc` di MikroTik (guna perintah `/file edit pasang-klien.rsc contents` di Terminal atau muat turun ke PC) dan isikan 6 nilai daripada admin:
   ```routeros
   :global wpVps "ISI-IP-VPS"
   :global wpVpnUser "ISI"
   :global wpVpnPass "ISI"
   :global wpApiPass "ISI"
   :global wpSiteId "ISI"
   :global wpCronKey "ISI"
   ```
   *(Nota: Jika router mempunyai folder `flash` seperti MikroTik hEX, tukar `:global wpHtml "hotspot-starlink"` kepada `:global wpHtml "flash/hotspot-starlink"`).*
4. **Jalankan Pemasangan:**
   Taip perintah berikut di **New Terminal** untuk memuat turun folder `hotspot-starlink` secara automatik dan memasang semua konfigurasi (VPN, Hotspot, Walled Garden, API, Scheduler, & Anti-Share TTL):
   ```routeros
   /import pasang-klien.rsc
   ```

---

### Cara B: Guna Private Repository Sendiri (Untuk Ejen / Banyak Router)
1. Klik butang hijau **Use this template** di bahagian atas repository ini -> pilih **Create a new repository** -> setkan kepada **Private**.
2. Buka fail `pasang-klien.rsc` di dalam repo **Private** anda, isi maklumat VPN/API klien, dan simpan (*Commit*).
3. Jadikan **Personal Access Token (Classic)** di GitHub (*Settings -> Developer settings -> Personal access tokens*).
4. Di **New Terminal** MikroTik, jalankan 1 baris ini untuk menarik dan terus memasang skrip daripada repo *Private* anda:
   ```routeros
   /tool fetch url="https://githubusercontent.com" http-header-field="Authorization: token ghp_TOKEN_GITHUB_ANDA" dst-path="pasang-klien.rsc"; /import pasang-klien.rsc
   ```

---

### Langkah Akhir (Wajib)
* **Kemas Kini Maklumat Kiosk (`login.html`):** Selepas pemasangan selesai, buka fail `hotspot-starlink/login.html` dan tukar nilai `SITE_ID`, `ADMIN_WA`, dan `KIOSK_INFO` mengikut lokasi klien.

---

## Nota Tambahan
* **Anti-Tethering (TTL):** Skrip ini telah menyertakan sekatan perkongsian hotspot (`Mangle TTL=1` & `Filter TTL<63`). Jika tidak berkesan pada router tertentu, sila nyahaktifkan (*disable*) peraturan `fasttrack-connection` di **IP -> Firewall -> Filter**.
* **Walled Garden GitHub:** Telah disertakan dalam skrip untuk membenarkan kemas kini aplikasi `.apk` dimuat turun sebelum log masuk.
* **Versi lama (Cloudflare Worker):** https://github.com/AMNASIAC-DREAM/login-hotspot-TLS-fingerprint

Lesen: AGPL-3.0. Fail pihak ketiga kekal di bawah lesen asal. Tidak berkaitan dengan Starlink/SpaceX.
