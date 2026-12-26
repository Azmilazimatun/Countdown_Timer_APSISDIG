# Countdown Timer APSISDIG

Perancangan Sistem Countdown Timer dengan Fitur Pause, Resume, Reset, dan Alarm Menggunakan Finite State Machine (FSM) Berbasis Verilog.

## Struktur Folder

- `src/` : Kode utama FSM Countdown Timer.
- `tb/` : Testbench dan golden model untuk pengujian.
- `fpga/` : File implementasi FPGA dan konfigurasi pin.
- `libreline/` : Konfigurasi implementasi ASIC menggunakan LibreLane.
- `docs/` : Dokumentasi proyek.

## Pengujian

- Simulasi self-checking testbench.
- Pemeriksaan lint menggunakan Verilator.
- Kompilasi dan analisis timing menggunakan Quartus.
- Implementasi ASIC menggunakan LibreLane dengan PDK SkyWater Sky130.
