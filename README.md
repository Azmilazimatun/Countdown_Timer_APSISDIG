# Countdown Timer APSISDIG

Perancangan Sistem Countdown Timer dengan Fitur Pause, Resume, Reset, dan Alarm Menggunakan Finite State Machine (FSM) Berbasis Verilog.

Repository ini memiliki dua versi pengembangan:

## 1. Countdown Timer 10 Seconds
Folder: `versions/10_seconds/`

Versi countdown dengan nilai awal 10 detik. Berisi source code, testbench, golden model, konfigurasi LibreLane, serta source top-level FPGA.

## 2. Countdown Timer 60 Seconds
Folder: `versions/60_seconds/`

Versi countdown dengan nilai awal 60 detik. Berisi source code, testbench, golden model, konfigurasi FPGA dan LibreLane, serta hasil simulasi dan pengujian.

Versi ini juga dikembangkan menggunakan LibreLane dengan PDK SkyWater Sky130 untuk implementasi ASIC dan layout KLayout.

## Implementasi dan Pengujian
- Simulasi self-checking testbench.
- Lint menggunakan Verilator.
- Kompilasi FPGA menggunakan Quartus.
- Implementasi ASIC menggunakan LibreLane.
- Layout menggunakan KLayout.
- Verifikasi DRC dan LVS.
