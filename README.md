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

## Pemasangan
1. Hubungi admin untuk dapatkan akaun, `SITE_ID` dan nilai pemasangan.
2. Dalam `hotspot-starlink/login.html`, tukar `SITE_ID`, `ADMIN_WA` dan `KIOSK_INFO`.
3. Upload folder `hotspot-starlink` dan `pasang-klien.rsc` ke router (Files).
4. Isi nilai dalam script, kemudian taip `/import pasang-klien.rsc`.

Script belum diuji sepenuhnya. Buat backup router dahulu.
Versi lama (Cloudflare Worker): https://github.com/AMNASIAC-DREAM/login-hotspot-TLS-fingerprint

Lesen: AGPL-3.0. Fail pihak ketiga kekal di bawah lesen asal. Tidak berkaitan dengan Starlink/SpaceX.
