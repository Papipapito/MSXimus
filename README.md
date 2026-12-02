<p align="center"><img src="docs/logo/msximus.svg" alt="MSXimus" width="480"/></p>

<h1 align="center">MSXimus</h1>
<p align="center"><b>A complete MSX2+ on a Tang Console 60K — now with the V9968 VDP</b></p>
<p align="center">
  <img alt="version" src="https://img.shields.io/badge/version-v3.8.9-blue">
  <img alt="fpga" src="https://img.shields.io/badge/FPGA-Gowin%20GW5AT--60-green">
  <img alt="license" src="https://img.shields.io/badge/license-GPLv3-orange">
</p>

<p align="center">🇪🇸 <a href="README.es.md">Versión en castellano</a></p>

# Two firmwares: V9968, or V9968 + geo3d (v3.8.9)

From v3.8.9 the Console 60K has **two firmwares built from the same source tree**, with the same fixes and the same version number as the Console 138K:

| Firmware | What it has | For |
|---|---|---|
| **V9968** | Takayuki Hara's (HRA!) V9968 up to v0.99.14 (the 4 MB VRAM in banks of v0.99.11 does not fit in the 60K) **and the OPL4 (MoonSound)** | The usual choice: the V9968 demos and software, the MSX2+ catalogue and MoonSound music |
| **g3d** | The same V9968 plus **geo3d**, Alex Moncks' 3D coprocessor (9Dh/9Fh, mirrored at 8Dh/8Fh), **without the OPL4** | geo3d games and demos. The 60K only has room for geo3d where the MoonSound was |

Both carry SCC, MSX-Audio, MSX-Music, Nextor 3 and the F12 panel. You can switch between them at any time with **`MXUPDATE /N`**: MXUPDATE 1.8 lists both firmwares and proposes the one you have installed. The OPL4 waves stay in the flash, so going back from g3d to V9968 brings the MoonSound back as it was. The GitHub release carries both `.fs` files.

The V9958 edition that lived for a while in [MSXimus_V9958](https://github.com/Papipapito/MSXimus_V9958) (archived) is no longer published: the V9968 does everything a V9958 does.

<p align="center"><img src="docs/img/v9968_devcon.jpg" alt="The V9968 DEVCON demo running on the MSXimus" width="820"/></p>
<p align="center"><i>HRA!'s official V9968 demo, running on the MSXimus.</i></p>

---

**MSXimus** is the big brother of the [**MSXnano**](https://github.com/Papipapito/MSXnano): the same MSX2+ core lineage (goauld → MSXnano), ported to and expanded on the **Tang Console 60K**. *Nano* was the small one; *Maximus* is the big one.

It doesn't need an MSX. It **is** an MSX.

## Why v3.1 and not v2.2

Because the ground moved.

In August 2026 Gowin confirmed that the **SSRAM of the GW5AT-60B is withdrawn on purpose**: there is a silicon problem under investigation, and their recommendation is to migrate anything that uses it to BSRAM or to registers.

Version 2.1 leaned on that resource heavily — the audio engines alone accounted for most of it. So v3 is not v2.1 with more features stacked on top: it is the same MSX **rebuilt so that not one bit lives on the withdrawn resource**. Every memory that was there moved to BSRAM or to registers, and that meant reworking the OPL4 wavetable engine, the OPL3 register files and the PCM cache from the inside out.

That is a change at the foundation rather than on the surface, and it earned its own number. Everything you already knew works exactly the same; what changed is what it is standing on.

## What's inside

**Video** · Full-screen 720p HDMI output · **V9968** · **geo3d** 3D coprocessor (g3d firmware) · CRT-style borders · scanlines toggle, right from the menu

**Audio** · PSG · dual SCC with stereo · OPLL (MSX-Music) · **MSX-Audio Y8950** with FM and ADPCM-B · full **MoonSound / OPL4**: FM (OPL3) plus 24-voice wavetable

**Storage** · Nextor over microSD · megaram with Konami4, Konami-SCC, ASCII8 and ASCII16 mappers

**Input** · USB keyboard straight into the board (no hub needed), with physical F1–F10 · USB gamepads mapped to MSX joysticks · USB mouse as an MSX mouse

**On screen** · **Status panel on F12**, in colour, painted over the MSX by the BL616 the board already carries

**Updates** · From the MSX itself, no PC: `MXUPDATE /N` downloads the latest version from the internet and flashes it; an `.UPD` file on the SD works too

**WiFi** · UNAPI through an external **ESP32-C6**, with an **optional display** for extra information

**Extras** · 5.37 MHz Panasonic-style turbo on **F11** · turboR-style machine identification · your choice of two BIOSes · boot logo · temperature-driven fan control · serial-port telemetry for diagnostics

## Required hardware

| | What | Notes |
|---|---|---|
| **Required** | [Sipeed **Tang Console 60K**](https://wiki.sipeed.com/hardware/en/tang/tang-console/mega-console.html) | Tang Mega 60K SOM (Gowin GW5AT-60), HDMI, 2× USB-A, microSD, DDR3 |
| **Required** | The Console's **SDRAM** module | It is the MSX's RAM; the core won't boot without it |
| Optional | **20×20 mm heatsink** on the SOM | Recommended: the core keeps the chip busy. [Like these](https://s.click.aliexpress.com/e/_c4WMlpD9) |
| Optional | **20×20 mm 5 V fan** | **1.25 mm JST connector, 2-pin** — [like this one](https://s.click.aliexpress.com/e/_c328rXwB). Fully temperature-controlled by the core |
| Optional | **USB** keyboard and gamepad | Straight into the board's USB-A ports, no hub |
| Optional | **USB mouse**, wired | Straight into the board. ⚠️ A **wireless** receiver will not work: it presents itself as a composite device |
| Optional | **ESP32-C6** (Waveshare C6-LCD-1.3) | For **WiFi**, with an optional info display |
| **Required** | *Nothing to buy* — the board's own **BL616** | Its MSXimus firmware has to be flashed **first**: from the factory it carries Sipeed's own, and that is what you get at power-on. It also gives the F12 status panel |

The fan is not needed for operation. If you fit one, the core drives it by itself: it measures the die temperature with an internal thermometer and only spins it when needed.

## Installation

### From zero to running, step by step

For a Console 60K fresh out of the box, or to bring one back to a clean state. Steps **1 and 2 are done with the PC, once**; from step 3 on everything is done from the MSX itself, no PC.

**What you need.** The board and a USB-C cable; a Windows PC; a good-brand Class 10 microSD; and, for the MSX to download things from the internet, the ESP32-C6 module with its firmware ([Wiring the ESP32-C6](#wiring-the-esp32-c6-wifi)) and a 2.4 GHz WiFi network. From the GitHub release: `bl616_msximus_v3.8_60k.zip`, `MSXimus_v3.8.9_V9968.fs` (or `MSXimus_v3.8.9_g3d.fs` for geo3d), `pack_bios_msximus_nextor3.bin` and `MXUPDATE.COM`. **You do not need the OPL4 waves (`yrw801.bin`):** `MXUPDATE` downloads them.

1. **The BL616 firmware** (mandatory, and first). Hold **BOOT** while plugging in the USB, open **BLDevCube**, load the ZIP's `flash_prog_cfg.ini` and flash. Without it, power-on gives Sipeed's factory firmware, not the MSXimus. [Details](#flashing-the-bl616).
2. **The core and the pack into the SPI flash**, with the **Gowin Programmer**: the `.fs` at `0x000000` and `pack_bios_msximus_nextor3.bin` at `0x400000`, both to the external SPI flash (*exFlash* operations). Then **power-cycle** the board: a reset is not enough. The MSXimus should come up; if something else does, see [How to flash](#how-to-flash). That ends the PC part.
3. **The SD card.** Prepare it with [MSX SD Maker](https://github.com/Papipapito/SD_Maker): it partitions it the way Nextor does, copies the system and puts `MXUPDATE.COM` in the `FPGA` folder, which is on the `PATH`. Put it in the board and power on: the machine boots MSX-DOS (if the card browser shows up, press **ESC**; [chapter 06](docs/manual/06-msxdos-nextor.md)). Without MSX SD Maker, any FAT16 SD with Nextor (`NEXTOR.SYS` and `COMMAND2.COM` in the root) and `MXUPDATE.COM` copied over will do.
4. **WiFi.** In the card browser, or during the logo, press **W**, go to *Scan/Join Access Points*, pick your network and type the password. It is stored in the module: it connects by itself at power-on ([chapter 07](docs/manual/07-wifi-file-hunter.md)).
5. **`MXUPDATE /N`**, from MSX-DOS. It first updates itself and relaunches. Then it says which core you have and which one is on msx.barcelona, and asks for the image: the **V9968** or **g3d** firmware (V9968 + geo3d, without the OPL4), each with Nextor 3 and the menu in Spanish or English; MXUPDATE 1.8 proposes the one you have installed (Enter). It downloads the file, checks it and asks `Fichero correcto. Grabar en la flash? (S/N)` (file OK, flash it?): **S**, and **do not power off** (about 9 minutes). Because a freshly flashed board has no OPL4 waves, when done it asks `Bajarlas e instalarlas ahora? (S/N)` (download and install them now?): **S** (about 5 more minutes). When it says `Listo`, **power-cycle**. MXUPDATE recognises the board (60K or 138K) from the core chip that is flashed and puts the core, the pack and the waves at each board's own addresses: no address is typed here.
6. **That's it.** Core and pack up to date, and the MoonSound with its waves. From here on, `MXUPDATE /N` whenever you want to catch up, and `MXUPDATE /O` if you ever need the waves again (if you already have the latest version and only the waves are missing, `MXUPDATE /O` alone is enough).

If something doesn't go as described, [Updating from the MSX](#updating-from-the-msx) and [manual chapter 11](docs/manual/11-actualizar.md) explain every message.

### The flash files, in detail

> **Two mandatory steps, in this order.** **Step 1:** the BL616 firmware ([Flashing the BL616](#flashing-the-bl616), with BLDevCube): from the factory the Console carries Sipeed's own firmware (NES and other things) and, unless you replace it, that is what you get at power-on — not the MSXimus. **Step 2:** the core and the pack into the SPI flash, with the Gowin Programmer (what follows).

**Step 2 — the SPI flash.** Everything goes into the board's **SPI flash**, at three different addresses:

| # | File | Address | Required? |
|---|---|---|---|
| 1 | `MSXimus_v3.8.9_V9968.fs` (or `_g3d.fs`) | **`0x000000`** | Yes — this is the core |
| 2 | BIOS pack (`pack_bios_msximus*.bin`) | **`0x400000`** | Yes — the MSX won't boot without it |
| 3 | `yrw801.bin` | **`0x500000`** | No, and it is **no longer in the release**: once the core runs, `MXUPDATE /N` offers to download the OPL4 waves from msx.barcelona and flashes them (or `MXUPDATE /O` any time). By hand only if you already have your own `yrw801.bin` (as `.bin`: Gowin's Programmer does not accept `.rom`) |

Two more pieces do not live in that flash: the **BL616** firmware (**step 1**, mandatory) and the **ESP32-C6** firmware (WiFi, optional). Each has its own section below.

**This is only needed once.** From v3.8 on, the next updates are done from the MSX itself: see [Updating from the MSX](#updating-from-the-msx).

**The tools you need**, all free and all official:

| For | Tool |
|---|---|
| The three files above | [**Gowin Programmer**](https://www.gowinsemi.com/en/support/download_eda/) (the one bundled with the 1.9.12 IDE works fine) |
| ESP32-C6 (WiFi) | [**esptool-js**](https://espressif.github.io/esptool-js/) in the browser — nothing to install — or `esptool` |
| BL616 (step 1) | [**Bouffalo Lab Dev Cube**](https://github.com/bouffalolab/bouffalo_sdk) (BLDevCube) |

### How to flash

1. Connect the board over **USB-C** and open the **Gowin Programmer** (the 1.9.12 one works fine).
2. Let it detect the device: it should report a **GW5AT-60**.
3. For **each** of the three files, configure a write operation to the **external SPI flash** (the options starting with *exFlash*, not the SRAM ones), select the file as *Programming File*, and put **the address from the table into the start-address field**.
4. Flash the `.fs` first, then the other two. Their order doesn't matter — **the addresses do**: if the pack doesn't land exactly at `0x400000`, the core boots to a black screen.
5. **Power-cycle the board.** A reset is **not** enough: the DDR3 needs a cold recalibration and may hang after a warm reset.

> If you power up and only get a blue screen, it's almost always (a) the pack at the wrong address, or (b) a missing power-cycle.
>
> If what comes up is not the MSXimus but the Console's factory firmware (Sipeed's), step 1 is missing: the BL616.

### About the BIOS pack

The release ships **everything you need to boot**: the core, the BIOS pack and the firmwares. The OPL4's waves are not in it: [MXUPDATE](#updating-from-the-msx) downloads them. Download, flash, and it boots.

There are **four builds of the same pack**: the menu in Spanish or in English, and the disk kernel inside:

| Pack | Menu | Nextor |
|---|---|---|
| `pack_bios_msximus.bin` | Spanish | **2.1.4** — in the [v3.8.4 release](https://github.com/Papipapito/MSXimus/releases/tag/v3.8.4) |
| `pack_bios_msximus_en.bin` | English | **2.1.4** — in the [v3.8.4 release](https://github.com/Papipapito/MSXimus/releases/tag/v3.8.4) |
| `pack_bios_msximus_nextor3.bin` | Spanish | **3.0** — Nextor 3, the one of v3.8.9 |
| `pack_bios_msximus_en_nextor3.bin` | English | **3.0** — Nextor 3 |

If you would rather build the pack from your own ROMs, there's the [**MSXnano Pack Builder**](https://github.com/Papipapito/MSXnano), which assembles the file from them, Nextor included.

Without the OPL4 waves (`yrw801.bin`) the core works just the same; you simply won't have MoonSound's wavetable. Once the core runs, `MXUPDATE /N` offers to download them when it finishes, and `MXUPDATE /O` does it any time.

### One BIOS, and the menu is a setting

Up to v3.1 there were **two** packs and you had to decide which to flash. There is now **one**, and that choice is a tick box in Settings.

On power-up the machine **boots straight into the MSX**. If you want the SD browser: press **S** at boot, tick **"Menu al arrancar"**, then `Save & Restart`. Untick it and you are back to booting straight in. The choice is stored in the board's flash, so it survives a power cycle.

With the menu on you get the card browser, the ROM and DSK launcher and — if you fitted the WiFi — key **F** to search and download ROMs and disk images straight to the microSD, with no PC involved.

> Mounting a `.dsk` rewrites sectors of a file that **already exists**: it never creates directory entries or allocates clusters.

After that, insert a microSD with your ROMs and disk images and you're done. The best way to prepare it is **[MSX SD Maker](https://github.com/Papipapito/SD_Maker)**, a Windows and macOS program that partitions the card the way Nextor does, installs Nextor and a set of programs (SofaRun, Multi Mente…) and writes the `AUTOEXEC.BAT`. For Nextor 3 the release also has a ready-made card image, `MSXimus_SD_Nextor3-beta2_1800MB.zip` (1800 MB, fits any 2 GB card or larger): write it with balenaEtcher or Rufus.

> **About microSD cards:** use a **name-brand, Class 10** card (Samsung, SanDisk, Kingston...), formatted **FAT16**. Cheap no-name cards read fine but reject or lose sector writes under sustained bursts — we measured it on the bench: a no-name card kept failing writes even when paced, while a Samsung EVO+ was flawless with the exact same code and geometry. If downloads or saves act up, suspect the card first.

## Updating from the MSX

From v3.8 the MSXimus updates **itself**: the core and the BIOS pack are written to the board's flash from the MSX, with no PC and no programmer. The first v3.8 has to be flashed from the PC (it carries the *flash bridge* that lets the MSX write to that flash); after that, any of these three ways will do:

| Way | What it does | Needs |
|---|---|---|
| `MXUPDATE /N` | Downloads the latest version from [msx.barcelona](https://msx.barcelona) and flashes it | MSX-DOS 2 or Nextor, and the ESP32-C6 (WiFi) |
| `MXUPDATE file.UPD` | Flashes an `.UPD` file from the SD card | MSX-DOS 2 or Nextor |
| Settings → **Install update** | Flashes the `MSXIMUS.UPD` in the root of the SD card | Nothing else: no DOS needed |

**Fixes only come this way.** GitHub carries the big versions (3.8, 3.9...); the fixes (3.8.1, 3.8.2...) are published only for `MXUPDATE /N`. Install the GitHub release once and `MXUPDATE /N` takes you to the latest.

`MXUPDATE.COM` is in the release and, on a card made with [MSX SD Maker](https://github.com/Papipapito/SD_Maker), in the `FPGA` folder (on the `PATH`). It recognises the board by itself, speaks the menu's language and **updates itself**: before looking for a new core on the internet it checks whether there is a newer MXUPDATE; if there is, it downloads it, checks it, replaces itself and carries on with the new one.

```
MXUPDATE                  flashes this board's file from the current directory (MSXIMUS.UPD on the
                          60K, MSX138K.UPD on the 138K, MSXNANO.UPD on the MSXnano); if it is not
                          there, it offers to download the latest version
MXUPDATE file.UPD         flashes that file
MXUPDATE /C file.UPD      only checks it (header and CRCs); the flash is not touched
MXUPDATE /N               downloads the latest version and flashes it
MXUPDATE /N /R            the full one (core, pack and the OPL4 waves) and back to factory settings
MXUPDATE /O               only the OPL4 waves (YRW801): downloads and flashes them
MXUPDATE /H   /?          help: the commands, without touching anything
```

With `/N` you pick the variant (Nextor 2.1.4 or 3, menu in Spanish or English), it downloads it to the SD card, checks it, asks, writes it and reads the whole flash back to check it again. Then: **switch off and on**. The connection is **TLS with the certificate validated** — with the v3.8 C6 firmware, which carries the certificate authorities; with an older one it still works, unvalidated, and says so.

Every file is checked **before anything is erased**, and the flash is read back afterwards. If something goes wrong, the MSX keeps running the previous core until it is switched off, so you can simply try again — and over the USB-C, with the Gowin Programmer, the board can always be reflashed: it cannot be bricked this way. The saved settings are kept (only `/R` erases them, on purpose).

Times, since the Z80 does all the work: pack only, 1.5 minutes; core and pack, 9 minutes; full, 15 minutes — plus the download. Everything else is in the manual: [`docs/manual/11-actualizar.md`](docs/manual/11-actualizar.md) (Spanish).

## The BL616 and the status panel — F12

The Console 60K carries a second chip: a **BL616** microcontroller, wired to the FPGA from the factory. **It has to be given the MSXimus firmware before anything else**: out of the box it runs Sipeed's own (NES and other things), and that is what shows up at power-on, not the MSXimus. With the MSXimus one it also paints a status panel straight over the MSX picture.

Press **F12** and the MSX freezes and the panel comes up, in colour. Press it again (or ESC) and the game carries on exactly where it was. It is **read-only** — there is no menu, no cursor, nothing to break. It reports what the core says about itself, in the menu's language:

```
  MSXimus 60K                 V3.8.0
  MSX
    Z80     3.58 MHz   normal
    Video   V9968 · HDMI 720p
  SD card
    SDHC    ready
  Settings
    Scanlines      Stereo
    Second SCC
  USB
    Port 1  keyboard    Port 2  gamepad
  System
    Fan             stopped
    Caps lock       no
  Update: MXUPDATE /N
  [F12] Back to the MSX
```

This costs you nothing in hardware: **no wires, no soldering, no module**. The link between the two chips (a 2 Mbps serial line) was already routed on the board; it was just never used.

> Because the BL616 takes F12 for itself, that key never reaches the MSX. The **turbo toggle is F11**.

### Flashing the BL616

**Step 1, before the core.** The release ships it all in one ZIP, **`bl616_msximus_v3.8_60k.zip`**: two images that **coexist** — the Sipeed factory one stays where it is — and the `.ini` that writes them:

| File | Address |
|---|---|
| `bl616_fpga_partner_60kConsole.bin` (Sipeed's) | **`0x0`** |
| `bl616_v3.8.bin` | **`0x40000`** |

1. **Hold the BOOT button down while you plug in the USB.** That puts the chip in ISP mode.
2. A **new COM port** appears — that one is the BL616. (Listing the ports before and after plugging it in is the easy way to tell which.)
3. Unzip it into a folder, open **BLDevCube** and load its **`flash_prog_cfg.ini`**: it already carries both images with their addresses, so there is nothing to type.
4. Carry on with **step 2**: the core, the pack and the waves with the Gowin Programmer ([Installation](#installation)).

ISP mode lives in the chip's ROM, not in its flash, so it works no matter what you have written. **It is the reverse gear that never fails** — you cannot brick the board this way.

Don't skip it: without this step the board powers up with the Console's factory firmware (Sipeed's) and not the MSXimus.

## Wiring the ESP32-C6 (WiFi)

Optional — the core works fine without it; you simply won't have WiFi. Three or four wires between the board's **J10** header and the module:

<p align="center"><img src="docs/img/esp32_c6_j10.svg" alt="ESP32-C6 to J10 wiring diagram" width="820"/></p>

| J10 pin | Signal | FPGA ball | ESP32-C6 |
|---|---|---|---|
| **11** | +5 V (power) | — | **5V** (right strip, last one) |
| **12** | GND | — | **GND** (right strip) |
| **14** | TX (FPGA → C6) | W21 | **IO17** (left strip, the C6's RX) |
| **16** | RX (FPGA ← C6) | N17 | **IO16** (left strip, the C6's TX) |
| **18** | TURBO (FPGA → C6) | N13 | **GPIO3** (right strip, first one) — optional, only feeds the display's turbo indicator |

And this is the module side:

<p align="center"><img src="docs/img/esp32_c6_pinout.jpg" alt="ESP32-C6 pins used by the MSXimus" width="820"/></p>

- **J10 is the free 2×20 header**, labelled *SDRAM1 CONN.* in Sipeed's schematic — **not** the one holding the SDRAM module the core needs.
- **Identifying the pins without silkscreen**: with the board powered off and a multimeter in continuity mode, **pin 12 is the only pin on the whole header with a path to ground**. Its row partner is pin 11 (+5 V), and from pin 12 towards the long side (the one leaving 14 rows, not 5) come 14, 16 and 18.
- **Power comes from J10 itself** (pin 11 → the module's `5V`): the C6's USB-C is only needed to flash its firmware.
- ⚠️ **Better not to have both power sources connected at once.** The module has protection and copes fine, but when flashing over USB-C it's advisable to unplug the 5 V wire (or power the board down).
- TX and RX are **crossed**, as usual. The UART runs at 859 372 baud.
- ⚠️ If a second SDRAM module is ever fitted on J10, the ESP has to move elsewhere.

### Flashing the C6

The module's firmware and its full technical inventory live in their own repository, [**ESP32-for-FPGA**](https://github.com/Papipapito/ESP32-for-FPGA) — the same binary serves the MSXimus and the MSXnano, so no copy is kept here any more. Take `firmware_esp32c6_v3.8_merged.bin` from the release and write it to the C6 through **its own USB-C**. The v3.8 build carries the certificate authorities that `MXUPDATE /N` uses to validate msx.barcelona's certificate (they last until 2046: no need to reflash it when the site renews its certificate). You do **not** need the Arduino IDE, and you do not need to compile anything — the release ships a single merged binary.

**The easy way — from the browser, nothing installed.** Open [**esptool-js**](https://espressif.github.io/esptool-js/), Espressif's own web flasher, in Chrome or Edge. Connect, pick the file, set the offset to `0x0`, and click Program. No drivers, no Python, no IDE.

**The command-line way**, if you already have it:

```
esptool --chip esp32c6 --port COMx write_flash 0x0 firmware_esp32c6_v3.8_merged.bin
```

> There is no drag-and-drop route like the Raspberry Pi Pico's `.uf2`: the ESP32 has no mass-storage bootloader in ROM, so a file you copy onto a drive is not an option on any ESP32. The web flasher above is as close as it gets — one page, two clicks, nothing to install.

## The case

A 3D-printable case in the shape of a Spectravideo SVI-728, with the Console 60K inside, a bay with a lid for the ESP32-C6 and its display, a fan, and the connectors brought out to the back and the front. It derives from Palver's [SVI-728 Retropie case](https://www.thingiverse.com/thing:4066021).

<p align="center"><img src="docs/img/carcasa/carcasa_teclado.jpg" alt="The printed case, display lid open" width="820"/></p>
<p align="center"><img src="docs/img/carcasa/carcasa_abierta_pantalla.jpg" alt="Inside: the Console 60K, the C6 in its bay, the wiring" width="820"/></p>

The Bambu Studio project, the STLs, the print settings and the assembly notes are in [`carcasa/`](carcasa/README.md).

## Status

**v3.8.9 (02/12/2026): two firmwares, V9968 and g3d (V9968 + geo3d, without the OPL4).** Published on the stable channel of msx.barcelona (`MXUPDATE /N`) and as the GitHub release. The V9968 brings HRA!'s v0.99.2 to v0.99.14 fixes, the Rescate Atlántida and North & South fixes and the two command-register fixes asked for by HRA!'s `VDPREG.COM` test (0 failures of 610 in simulation). **Both tested on hardware on 02/12/2026.**

### v3.8.4

**v3.8.4 (16/10/2026) closes the Console 60K line.** It is the v3.8 core with the four network updates 3.8.1 to 3.8.4 (the OPL4 as the real chip: register read-back, F8 and NEW2, the wave engine's headroom, fades, envelope, panning, DAMP and pseudo-reverb, and the noise fix of *Dutch Moonsound Veterans*), validated on hardware on 16/10/2026 with the MoonSound demos and disks that had shown the defects. The 3.8.x updates are installed with `MXUPDATE /N` from msx.barcelona; since 10/11/2026 it is also the GitHub release (v3.8.4, with the Nextor 3.0 final packs). No further 60K versions are planned: the engines keep evolving in the MSXimus Z (Zynq) line, and only a serious bug would reopen this one. v3.8.0b3 was validated on hardware on 02/10/2026 (flash bridge, `MXUPDATE /N` with the certificate validated, `/R`), v3.7.6 on 30/09/2026 and v3.7.5 before it (picture from the first power-up, the sorted SD browser, a generic USB gamepad). The v3.7 base was validated with HRA!'s V9968 test suite, the DEVCON demos, Metal Gear 2, Aleste 2 and the usual MSX2+ catalogue. The V9968 tracks HRA!'s **latest published revision**; its provenance and every local patch are documented in [`fpga/v9968/ORIGEN.txt`](fpga/v9968/ORIGEN.txt).

### Building each firmware

`fpga/build.tcl` with the Gowin IDE 1.9.12 (`gw_sh build.tcl` from `fpga/`). For the **V9968** firmware, uncomment `` `define ENABLE_V9968_VDP`` and `` `define ENABLE_VRAM_DDR3`` in `top.v` and set `USE_V9968 1` and `USE_VRAM_DDR3 1` in `build.tcl`. For **g3d**, on top of that, uncomment `` `define ENABLE_GEO3D`` and `` `define GEO3D_CE``, comment out the four MoonSound defines (`ENABLE_OPL4FM`, `ENABLE_WAVE_DDR3`, `ENABLE_WAVE_LOADER`, `ENABLE_OPL4_WAVE`) and set `USE_GEO3D 1` in `build.tcl` (it needs Python in the `PATH`). The V9968 fills 98 % of the chip and g3d 93 %: place and route has to be tried with several seeds until one meets timing. (Built as it is, the tree still gives the old V9958 firmware, which is no longer published.)

## Repository layout

```
carcasa/         The 3D-printable case (3MF, STLs, assembly)
docs/            Manual, technical reference, history, logo, photos
fpga/            top.v, build.tcl
  v9968/         The V9968 VDP (+ ORIGEN.txt: provenance and local patches)
  video720/      HDMI bridge and scaler
  src/           Own RTL (VRAM shim, DDR3 backend, audio, USB, S1990…)
    iosys/       The BL616 link and the on-screen panel
  constraints/   Console 60K pinout and constraints
tools/           Testbenches and validation utilities
  mxupd.py       Builds the .UPD files and the update manifest
```

## What's new in v3.8.9 (02/12/2026)

- **Two firmwares from the same tree**, V9968 and **g3d** (V9968 + geo3d, without the OPL4), with the same version number as the 138K (port 29h = 9). The F12 panel works in both.
- **geo3d on the 60K:** Alex Moncks' 3D coprocessor, the same as on the 138K and the MSXimus Z, at 9Dh/9Fh and mirrored at 8Dh/8Fh. It draws through the V9968 command engine. It takes the MoonSound's room (20 BSRAM blocks against 15), so the g3d firmware has no OPL4; the waves stay in the flash for when you go back to V9968.
- **V9968:** HRA!'s v0.99.2 to v0.99.14 (line interrupts, command registers left as on the V9958, sprites, scroll, SCREEN 8 with EPAL = 0, SCREEN 10-12...), the write after a read-address setup goes to A+1 (Rescate Atlántida), and the two fixes asked for by `VDPREG.COM`: after LMCM, TR is no longer re-armed with the engine idle, and LFMC starts with an empty CPU queue (CLR is the ink colour).
- **Both:** the BIOS mirrored in page 0 of subslots 0-1 to 0-3 (North & South's tape loader).
- **MXUPDATE 1.8:** offers the two 60K firmwares and proposes the installed one (g3d is recognised because it has no OPL4); up to 8 images per board and file names of up to 31 characters.
- **Nextor 3 only:** the 3.8.9 images carry Nextor 3.0 (Spanish or English menu). Nextor 2.1.4 stays in the v3.8.4 release.
- **The V9958 firmware is withdrawn.** It was offered in the 3.8.9 beta, but on hardware it started in 4:3 and Nextor hung; the V9968 covers it.

## What's new in v3.8.4 (GitHub release since 10/11/2026)

- The OPL4 wave engine implements DAMP and pseudo-reverb like the chip (note cuts in MoonBlaster Wave stop in 11 ms, reverb tails decay at the right rate), the 2.7 s burst of noise when loading songs in the *Dutch Moonsound Veterans HDD* demo is gone (an idle voice with TL=7Fh and tremolo wrapped to full scale; it affected 3.8.2 and 3.8.3), register reads through `7Fh` no longer disturb the other voices, the LFO reset acts on its own voice, DL steps are 3 dB, NEW2 can be switched off, the memory access mode is silent as on the chip and the FM read-back follows the single address latch. Installed with `MXUPDATE /N`.

## What's new in v3.8.3 (network update only)

- The OPL4 wave engine behaves like the chip: headroom for the 24 voices (dense music used to clip), volume fades reach their target without buzzing, envelope rates and attack as on the YMF278B (a low note at a slow rate no longer dies within milliseconds), panning in −3 dB steps and silence below −60 dB. Wave sits 3 dB per channel lower than in 3.8.2 (openMSX's level); channel 6 of the Settings mixer raises it if you prefer. Installed with `MXUPDATE /N`.

## What's new in v3.8.2 (network update only)

- The OPL4 as the real chip: `F8h` starts at 1Bh (FM at −9 dB), the FM vibrato and tremolo follow the YMF262, the NEW2 enable is also accepted through port `C5h` (the Dutch MoonBlaster Wave BASIC-driver music disks were silent), the stopped-timer fix. Install it with `MXUPDATE /N`.

## What's new in v3.8.1 (network update only)

- The OPL4 wavetable slot registers read back right the first time through port 7Fh (before, the first read often returned the register read just before it). Music does not change. Install it with `MXUPDATE /N`.

## What's new in v3.8

A new version: the core changes and so does the pack. **Flash both, once, from the PC** — after that, updates come from the MSX.

- **Updating from the MSX.** A *flash bridge* in the core (switched-I/O device 4Dh) lets the MSX read, erase and program the board's flash. `MXUPDATE.COM` uses it: an `.UPD` file from the SD card, or straight from the internet with `/N` (msx.barcelona, TLS with the certificate validated). `/R` does a full update (core, pack and OPL4 waves) and goes back to factory settings. And **Settings → Install update** flashes the `MSXIMUS.UPD` on the SD card with no DOS at all. Everything is checked before anything is erased, and read back afterwards. See [Updating from the MSX](#updating-from-the-msx).
- **The F12 panel in colour**, in the style of the MSXimus Z: Z80 and turbo, video, SD card, the main settings, what is on each USB-A port, fan, caps lock and the update command, in the menu's language. ESC closes it too. (The overlay memory goes from 2048×8 to 2048×9 bits: the same block RAM, which was throwing one bit in nine away.)
- **The mapper from the ROM's own signature.** Many new ROMs carry their mapper written inside, right after the header, following [MSXgl's convention](https://aoineko.org/msxgl/index.php?title=ROM_type_signature) (`ROM_ASC8`, `ROM_AS16`, `ROM_KON4`, `ROM_KON5`, `ROM_NEO8`, `ROM_NE16`, `ASCII16X`). The menu now reads it, ahead of the filename tag and the content scan: geo3d's ROMs and anything made with MSXgl launch with the right mapper, no `[ASCII16]` in the name needed.
- **The ESP32-C6 firmware carries certificate authorities** (16 of Mozilla's), so the board validates the update server's certificate.
- Settings and `MXUPDATE` show the version with three digits: `3.8.0`.
- **Documentation**: two new chapters, [`docs/manual/11-actualizar.md`](docs/manual/11-actualizar.md) (how to update) and [`docs/tecnica/11-actualizacion.md`](docs/tecnica/11-actualizacion.md) (the flash bridge, the `.UPD` format, the manifest), in Spanish.

## What's new in v3.7.6

Three fixes from HRA!'s V9968, the same ones as in the MSXimus Z (Z1.2.1). Only the core changes: **the v3.7.5 pack stays**.

- **Port 99h**: a half-written register pair is now cancelled by any VDP read (98h-9Bh) and by a write to 98h, as on a real V9938/V9958. Until now only reading the status cancelled it. *Fleet Commander II* writes an odd number of bytes to 99h and relies on this; without it, every register it wrote afterwards landed in the wrong place. The first palette byte shares that latch too, as in openMSX.
- **LMMM, HMMM and YMMM with DIY** (copying upwards) stop when the **source** reaches line 0, not only the destination.
- **The command pixel step** is taken when R#46 is written. It is HRA!'s version of our SCREEN 2 fix from v3.7.1, and it also covers FG4.
- Settings shows `3.7.6` (port 29h).
- **[MSX SD Maker](https://github.com/Papipapito/SD_Maker)**, a Windows and macOS program that prepares the SD card: 2 or 4 GB FAT16 partitions laid out as Nextor's FDISK does, or one FAT32; Nextor 2.1.4, Nextor 3 or MSX-DOS; SofaRun, Multi Mente, utilities and networking; and the `AUTOEXEC.BAT` that mounts the other partitions.

## What's new in v3.7.5

Everything since v3.7 came in as fixes (3.7.1 to 3.7.5). The core changes and so does the pack: **flash both**.

- **The SD browser is sorted**: folders first, then ROMs and disks together, alphabetical and case-insensitive. Hidden and system files stay out of the list (Windows' `System Volume Information`, the `.Trashes` and `._name.rom` a Mac leaves behind). A folder holds up to 112 entries; if there are more, the counter says so with a `+` (`112/112+`).
- **Mappers from the Zynq**: an 8 MB megaram with **ASCII16-X** (a ROM over 4 MB with no signature is detected on its own, so the V9968 TECH DEMO 0.7.5 launches as is) and **Plain 0000h**. After a reset, the relaunched ROM keeps its mapper.
- **V9968**, HRA!'s fixes: sprites are no longer clipped at the left border, the horizontal scroll (R#26/R#27) is taken line by line, and sprite collision fires once per line. HMMM/HMMV/YMMM/HMMC in SCREEN 2 with CMD=1 now copy byte by byte (they skipped every other byte). The stripes some boots showed are gone (VRAM cache fixes).
- **USB gamepads**: generic HID pads with a Report ID (hat, sticks, 12 buttons) now work on the USB-A ports, pads that answer very fast enumerate, and the **phantom LEFT** is gone: an empty USB packet was read as "X axis = 00", so games saw left held and the SD browser jumped 18 entries back.
- **Settings**: `#41` and `#42` each confirm only their own setting (a lone `#42` from software used to wipe the other one, and could write it to flash). ESC leaves Settings without saving.
- **The version has a third digit**: Settings shows `3.7.5` (port 29h).
- The cassette no longer gets stuck on "Found:" after a search (F) or the WiFi setup (W).
- **Packs in English** as well as Spanish: four packs, English or Spanish menu, with Nextor 2.1.4 or 3.
- Timing: the CPU read mux is now a tree (same priority, proven with a formal check) and the writes to the config ports and the mapper go through a register stage. The build now closes with margin far more often.
- The BL616 and ESP32-C6 firmwares do not change from v3.7.

## What's new in v3.7

The core changes, and so does the pack: **flash both** (the new pack is required with this core).

- **Per-chip audio mixer** in Settings: PSG, SCC, OPLL, MSX-Audio, OPL4 FM and OPL4 wave each get their own level (0-8), with a test note per chip; levels are stored in flash. The master gain is the first row.
- **SD card by DMA**: the core copies sectors into RAM without the Z80 in the way (~640 KB/s, up from ~110) in the menu, the ROM analysis and Nextor.
- **HID gamepads on both USB-A ports** (MSX joystick port 1). Generic HID pads only; XInput (Xbox and compatibles) is not supported.
- **V9968 generation C**: fixes the *Xevious Fardraut Saga* score. Generation-B software (DEVCON with 0x9F, V9968DM, TECH DEMO 0.7.0) needs `OUT (9Ch),0` before touching R#20/R#21.
- **Boot waits for the VRAM's DDR3** (up to 10 s) with escalating calibration retries; while it has not calibrated, the SD LED (U12) blinks on its own. Ports 2Ah-2Ch report it from BASIC: `PRINT INP(&H2C) AND 127, INP(&H2B)*10, INP(&H2A)/10`.
- 4 MB megaram with NEO-8/16 mappers, Konami Game Master 2 emulated in slot 1 (key `G`), SRAM saved to the card, Nextor 3 beta, wired USB mouse.
- **Full documentation** in [`docs/INDICE.md`](docs/INDICE.md): a 10-chapter user manual and a 9-chapter technical reference (Spanish).
- BL616: the F12-panel firmware ships with its **USB host off** (a USB-C charger on the OTG port would not boot the board with the host stack active); gamepads go through the core's USB-A ports.

## What's new in v3.2

The core **does not change**: it is the same `.fs` as v3.1. What changes is everything above it.

- **One BIOS** — no more picking a pack. The SD browser is now a tick box in Settings: `S` at boot, "Menu al arrancar", done. Stored in flash.
- **Downloads from the menu** — with WiFi, key `F` searches and pulls ROMs and disk images straight to the microSD, no PC.
- **Boot logo on the C6 screen** — the MSX logo assembling from both sides, like a real MSX2.
- **The C6 firmware lives in its own repository**, [ESP32-for-FPGA](https://github.com/Papipapito/ESP32-for-FPGA), and it is the same binary for the MSXimus and the MSXnano.

## What's new in v3.1

- **Rebuilt off the withdrawn silicon** — the whole core now runs without the GW5AT-60B's SSRAM. This is the headline of the version and the reason for the number; the [why](#why-v31-and-not-v22) is at the top.
- **A status panel on F12** — the BL616 already on the board paints the machine's real state over the picture, with the MSX frozen underneath. No wires, no module, no extra hardware.
- **It introduces itself as a turboR** — the S1990 identification registers are in (`E4h`–`E7h`), and `CHGCPU` really does move the turbo. No R800: same Z80, telling the truth about what it is.
- **MSX mouse from a USB mouse** — plug a **wired** USB mouse into the board and MSX software sees an MSX mouse. (A wireless receiver will not do: it presents itself as a composite device.)
- **Two BIOSes to choose from** — a plain MSX, or the same plus an SD browser and launcher. *(Merged into one in v3.2.)*
- **Turbo on F11** — F12 now belongs to the panel.

Everything from v2.1 is still here: the V9968 at HRA!'s latest revision, the remastered audio, the 256 KB MSX-Audio, the CRT-style picture and the full 2 MB ASCII16 megaROMs.

## The V9968

The heart of the MSXimus is **Takayuki Hara's (HRA!) [V9968](https://github.com/hra1129/V9968_Cartridge)**, an imaginary VDP that extends the V9958 with everything Yamaha never got to ship:

- **Multicolor sprites**: 15 colors plus transparency **per sprite**, defined pixel by pixel
- **16 sprites per line** instead of 8 — flicker is over
- **Scalable sprites**, with free magnification, rotation and mirroring
- **Extended palette**: 256 colors in 16 sets of 16
- **256 KB of VRAM**, extended commands (LRMM rotation, LFMM, LFMC) and a fast command mode

<p align="center"><img src="docs/img/v9968_sprites.jpg" alt="V9968 multicolor sprites" width="760"/></p>
<p align="center"><i>15-color sprites defined pixel by pixel: impossible on a real MSX2+.</i></p>

The V9968's VRAM lives in the board's **DDR3**, leaving the whole SDRAM to the MSX's RAM and to whatever comes next.

And it's still a regular MSX2+: your usual software runs just the same.

## License

**GPLv3**, derived from [`Papipapito/MSXnano`](https://github.com/Papipapito/MSXnano). See [LICENSE](LICENSE) and [UPSTREAM.md](UPSTREAM.md) for full attribution and third-party IP.

The **V9968** belongs to Takayuki Hara and comes under his own BSD-like but **non-commercial** license: it may be redistributed with its notices intact and published for free, **but not sold**. That condition is inherited, so **this project is not for sale**.

The MSXimus logo belongs to the project.

---

# Thanks

I didn't build this alone — not even close. Everything here stands on the work of people who published theirs so others could keep going.

### The core and its lineage

- **[jabadiagm](https://github.com/jabadiagm)** — MSXgoauldSD, the Goa'uld, origin of this whole lineage (goauld → MSXnano → MSXimus), and MSX_LCD_tn20k.
- **OCM-PLD / ESE Artists' Factory lineage** — Kunihiko Ohnaka, KdL and everyone who has kept the FPGA MSX2+ alive for two decades. The V9958 VDP comes from there.

### The V9968

- **[Takayuki Hara — HRA!](https://github.com/hra1129)** — author of the **V9968**, the VDP that makes this version special, of the DEVCON demo and of the whole test suite it was validated against. Thank you for publishing and documenting it so well.
- **[Albert Herranz — herraa1](https://github.com/herraa1)** — the MSXgl demo port (`ru66-v9968-demo`), the V9968 cartridge and the reference material that made debugging the core possible.
- **[Alex Moncks](https://github.com/alexmoncks)** — **geo3d**, the 3D geometry coprocessor for MSX + V9968 of the g3d firmware (MIT).

### Audio

- **[Jose Tejada — jotego](https://github.com/jotego)** — jt2413 (OPLL), jtopl2 (Y8950 FM) and jt10_adpcmb. GPLv3.
- **[Greg Taylor — gtaylormb](https://github.com/gtaylormb)** — opl3_fpga (LGPLv3), which includes `afifo.v` by **Dan Gisselquist (ZipCPU)**.
- **Jokin Miragaia (antxiko)** — mangOPL4, the Gowin fixes and the integration lessons.
- **srg320** — YMF278B.sv, the OPL4's PCM engine, contributed with express permission.
- **MAME team** — R. Belmont, Olivier Galibert and hap (ymf278b.cpp), and **Aaron Giles** (ymfm).
- **Tatsuyuki Satoh** — the reference ADPCM-B algorithm.

### The board and the video chain

- **[nand2mario](https://github.com/nand2mario)** — `ddr3_framebuffer_gowin` (the DDR3 IP recipe that makes VRAM-in-DDR3 possible), `usb_hid_host`, the 720p video template and, in general, for clearing the path in the Tang ecosystem.
- **hdl-util (Sameer Puri)** — the HDMI packer (MIT).
- **[ducasp](https://github.com/ducasp)** — the ESP UNAPI firmware and protocol.

### Validation and tools

- **The [openMSX](https://openmsx.org) team** — the reference against which right and wrong get decided.
- **Laurens Holst (grauw)** — VGMPlay MSX and the MSX Assembly Page.
- **aoineko (Guillaume Blanchard)** — MSXgl.
- **[Sipeed](https://sipeed.com)** and **Gowin** — the board and the toolchain.
- **Yamaha** — for the original chips (V9958, YM2149, YM2413, Y8950, YMF262, YMF278B) that this project emulates with love.

### And

- **Claude (Anthropic)** — **code co-author**: new RTL, the VRAM-over-DDR3 shim, the audio integrations, the validation suite, and an indecent number of debugging hours built on simulation, telemetry, and being wrong many times before being right.

---

<p align="center"><i>For the MSX community. May it last another forty years.</i></p>
