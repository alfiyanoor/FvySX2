# FvySX2

FvySX2 adalah emulator PlayStation 2 untuk Android (arm64) dari **Fvy Story**.

FvySX2 dibangun dari [ARMSX2](https://github.com/ARMSX2/ARMSX2), yang berbasis [PCSX2](https://github.com/PCSX2/pcsx2). Semua kredit untuk inti emulator diberikan kepada tim ARMSX2 dan PCSX2.

## Cara kerja repo ini

Repo ini tidak menyimpan salinan penuh source ARMSX2. Setiap kali build berjalan, GitHub Actions:

1. mengambil source ARMSX2 dari commit yang dikunci di `.github/workflows/build-apk.yml` (`UPSTREAM_REF`),
2. menerapkan perubahan FvySX2 dari `scripts/apply-branding.sh`,
3. membuild APK dan mengunggahnya sebagai artifact.

## Download APK

Buka tab **Actions**, pilih build terbaru yang berhasil, lalu unduh **FvySX2-APK** di bagian **Artifacts**.

## Catatan

- BIOS PS2 tidak disertakan. Dump BIOS dari konsol PS2 milikmu sendiri.
- Game (ISO) tidak disertakan.

## Lisensi

GPL-3.0, sama seperti ARMSX2 dan PCSX2. Lihat [LICENSE](LICENSE).
