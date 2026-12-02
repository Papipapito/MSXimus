<p align="center"><img src="docs/logo/msximus.svg" alt="MSXimus" width="480"/></p>

<h1 align="center">MSXimus</h1>
<p align="center"><b>Un MSX2+ completo, en una Tang Console 60K — ahora con el VDP V9968</b></p>
<p align="center">
  <img alt="version" src="https://img.shields.io/badge/versi%C3%B3n-v3.8.9-blue">
  <img alt="fpga" src="https://img.shields.io/badge/FPGA-Gowin%20GW5AT--60-green">
  <img alt="licencia" src="https://img.shields.io/badge/licencia-GPLv3-orange">
</p>

<p align="center">🇬🇧 <a href="README.md">English version</a></p>

# Dos firmwares: V9968, o V9968 + geo3d (v3.8.9)

Desde la v3.8.9 la Console 60K tiene **dos firmwares que salen del mismo árbol de código**, con los mismos arreglos y el mismo número de versión que la Console 138K:

| Firmware | Qué lleva | Para |
|---|---|---|
| **V9968** | El V9968 de Takayuki Hara (HRA!) hasta la v0.99.14 (la VRAM de 4 MB en bancos de la v0.99.11 no cabe en la 60K) **y el OPL4 (MoonSound)** | Lo normal: las demos y el software del V9968, el catálogo MSX2+ y la música de MoonSound |
| **g3d** | El mismo V9968 más **geo3d**, el coprocesador 3D de Alex Moncks (9Dh/9Fh, con espejo en 8Dh/8Fh), **sin el OPL4** | Los juegos y demos de geo3d. En la 60K el geo3d solo cabe donde estaba el MoonSound |

Los dos llevan SCC, MSX-Audio, MSX-Music, Nextor 3 y el panel de F12. Se cambia de uno a otro cuando quieras con **`MXUPDATE /N`**: MXUPDATE 1.8 enseña los dos firmwares y propone el que tienes instalado. Las ondas del OPL4 se quedan en la flash, así que al volver de g3d a V9968 el MoonSound vuelve como estaba. La release de GitHub lleva los dos `.fs`.

La edición V9958 que vivió un tiempo en [MSXimus_V9958](https://github.com/Papipapito/MSXimus_V9958) (archivado) ya no se publica: el V9968 hace todo lo que hace un V9958.

<p align="center"><img src="docs/img/v9968_devcon.jpg" alt="La demo DEVCON del V9968 corriendo en el MSXimus" width="820"/></p>
<p align="center"><i>La demo oficial del V9968 de HRA!, corriendo en el MSXimus.</i></p>

---

**MSXimus** es el hermano mayor del [**MSXnano**](https://github.com/Papipapito/MSXnano): el mismo linaje de core MSX2+ (goauld → MSXnano), portado y ampliado sobre la **Tang Console 60K**. *Nano* era el pequeño; *Maximus* es el grande.

No necesita un MSX. Es un MSX.

## Por qué v3.1 y no v2.2

Porque se movió el suelo.

En agosto de 2026 Gowin confirmó que el **SSRAM del GW5AT-60B está retirado a propósito**: hay un problema de silicio en investigación, y su recomendación es migrar a BSRAM o a registros todo lo que lo use.

La v2.1 tiraba mucho de ese recurso — solo los motores de audio se llevaban la mayor parte. Así que la v3 no es la v2.1 con cosas nuevas encima: es el mismo MSX **reconstruido para que no quede ni un bit sobre el recurso retirado**. Cada memoria que vivía ahí se mudó a BSRAM o a registros, y eso obligó a rehacer por dentro el motor wavetable del OPL4, los ficheros de registro del OPL3 y la caché del PCM.

Eso es un cambio en los cimientos, no en la superficie, y merecía número propio. Todo lo que ya conocías funciona exactamente igual; lo que ha cambiado es sobre qué se apoya.

## Qué lleva dentro

**Vídeo** · Salida HDMI 720p a pantalla completa · **V9968** · coprocesador 3D **geo3d** (firmware g3d) · bordes estilo CRT · scanlines conmutables desde el menú

**Audio** · PSG · doble SCC con estéreo · OPLL (MSX-Music) · **MSX-Audio Y8950** con FM y ADPCM-B · **MoonSound / OPL4** completo, FM (OPL3) y wavetable de 24 voces

**Almacenamiento** · Nextor sobre microSD · megaram con Konami4, Konami-SCC, ASCII8 y ASCII16

**Entrada** · Teclado USB directo sin hub, con F1–F10 físicas · gamepads USB mapeados a joystick MSX · ratón USB como ratón MSX

**En pantalla** · **Panel de estado en F12**, en color, pintado sobre el MSX por el BL616 que la placa ya lleva

**Actualizaciones** · Desde el propio MSX, sin PC: `MXUPDATE /N` baja la última versión de internet y la graba; también vale un fichero `.UPD` en la SD

**WiFi** · UNAPI mediante un **ESP32-C6** externo, con **pantalla opcional** para información adicional

**Extras** · Turbo Panasonic 5,37 MHz en **F11** · identificación de máquina estilo turboR · dos BIOS a elegir · logo de arranque · control de ventilador por temperatura · telemetría por puerto serie para diagnóstico

## Hardware necesario

| | Qué | Notas |
|---|---|---|
| **Obligatorio** | [Sipeed **Tang Console 60K**](https://wiki.sipeed.com/hardware/en/tang/tang-console/mega-console.html) | SOM Tang Mega 60K (Gowin GW5AT-60), HDMI, 2× USB-A, microSD, DDR3 |
| **Obligatorio** | Módulo de **SDRAM** de la Console | Es la RAM del MSX; sin él el core no arranca |
| Opcional | **Disipador de 20×20 mm** sobre el SOM | Recomendado: el core va bastante cargado. [Como estos](https://s.click.aliexpress.com/e/_c4WMlpD9) |
| Opcional | **Ventilador de 20×20 mm** de 5 V | Conector **JST de 1,25 mm, 2 pines** — [como este](https://s.click.aliexpress.com/e/_c328rXwB). Se gobierna solo por temperatura |
| Opcional | Teclado y gamepad **USB** | Directos a los USB-A de la placa, sin hub |
| Opcional | **Ratón USB**, con cable | Directo a la placa. ⚠️ Un receptor **inalámbrico** no vale: se presenta como dispositivo compuesto |
| Opcional | **ESP32-C6** (Waveshare C6-LCD-1.3) | Para el **WiFi**, con pantalla opcional de información |
| **Obligatorio** | *Nada que comprar* — el **BL616** de la propia placa | Hay que grabarle el firmware del MSXimus **antes que nada**: de fábrica lleva el de Sipeed y es lo que sale al encender. También da el panel de estado de F12 |

El ventilador no hace falta para funcionar. Si lo pones, el core lo controla solo: mide la temperatura del chip con un termómetro interno y solo sopla cuando toca.

## Instalación

### De cero a funcionando, paso a paso

Para una Console 60K recién sacada de la caja, o para dejarla como nueva. Los pasos **1 y 2 se hacen con el PC, una sola vez**; del 3 en adelante todo va desde el propio MSX, sin PC.

**Qué necesitas.** La placa y un cable USB-C; un PC con Windows; una microSD de marca y Clase 10; y, para que el MSX baje cosas de internet, el módulo ESP32-C6 con su firmware ([Conexión del ESP32-C6](#conexión-del-esp32-c6-wifi)) y una red WiFi de 2,4 GHz. De la release de GitHub: `bl616_msximus_v3.8_60k.zip`, `MSXimus_v3.8.9_V9968.fs` (o `MSXimus_v3.8.9_g3d.fs` para geo3d), `pack_bios_msximus_nextor3.bin` y `MXUPDATE.COM`. **Las ondas del OPL4 (`yrw801.bin`) no hacen falta:** las baja `MXUPDATE`.

1. **El firmware del BL616** (obligatorio, y el primero). Mantén pulsado **BOOT** mientras enchufas el USB, abre **BLDevCube**, carga el `flash_prog_cfg.ini` del ZIP y graba. Sin esto, al encender sale el firmware de fábrica de Sipeed, no el MSXimus. [Detalle](#grabar-el-bl616).
2. **El core y el pack en la flash SPI**, con el **Gowin Programmer**: el `.fs` en `0x000000` y `pack_bios_msximus_nextor3.bin` en `0x400000`, los dos a la flash SPI externa (operaciones *exFlash*). Después, **apaga y enciende** la placa: un reset no basta. Tiene que salir el MSXimus; si sale otra cosa, mira [Cómo grabarlo](#cómo-grabarlo). Con esto se acaba el PC.
3. **La tarjeta SD.** Prepárala con [MSX SD Maker](https://github.com/Papipapito/SD_Maker): la parte como Nextor, copia el sistema y deja `MXUPDATE.COM` en la carpeta `FPGA`, que está en el `PATH`. Ponla en la placa y enciende: la máquina arranca MSX-DOS (si sale el navegador de la tarjeta, **ESC**; [capítulo 06](docs/manual/06-msxdos-nextor.md)). Sin MSX SD Maker te vale cualquier SD FAT16 con Nextor (`NEXTOR.SYS` y `COMMAND2.COM` en la raíz) y el `MXUPDATE.COM` copiado.
4. **La WiFi.** En el navegador de la tarjeta, o durante el logo, pulsa **W**, entra en *Scan/Join Access Points*, elige tu red y escribe la contraseña. Queda guardada en el módulo: al encender se conecta sola ([capítulo 07](docs/manual/07-wifi-file-hunter.md)).
5. **`MXUPDATE /N`**, desde MSX-DOS. Primero se pone al día él mismo y se relanza. Después dice qué core tienes y cuál hay en msx.barcelona, y pide la imagen: el firmware **V9968** o el **g3d** (V9968 + geo3d, sin el OPL4), cada uno con Nextor 3 y el menú en castellano o en inglés; MXUPDATE 1.8 propone el que tienes instalado (Intro). Baja el fichero, lo comprueba y pregunta `Fichero correcto. Grabar en la flash? (S/N)`: **S**, y **no apagues** (unos 9 minutos). Como la placa recién grabada no tiene las ondas del OPL4, al acabar pregunta `Bajarlas e instalarlas ahora? (S/N)`: **S** (unos 5 minutos más). Cuando diga `Listo`, **apaga y enciende**. MXUPDATE reconoce la placa (60K o 138K) por el chip del core que hay grabado y deja el core, el pack y las ondas en las direcciones de cada una: aquí no se teclea ninguna dirección.
6. **Ya está.** Core y pack al día y el MoonSound con sus ondas. A partir de aquí, `MXUPDATE /N` cuando quieras ponerte al día y `MXUPDATE /O` si alguna vez hay que volver a poner las ondas (si ya tienes la última versión y solo te faltan ellas, basta `MXUPDATE /O`).

Si algo no sale como aquí, [Actualizar desde el MSX](#actualizar-desde-el-msx) y el [capítulo 11 del manual](docs/manual/11-actualizar.md) explican cada mensaje.

### Los ficheros de la flash, con detalle

> **Son dos pasos obligatorios, en este orden.** **Paso 1:** el firmware del BL616 ([Grabar el BL616](#grabar-el-bl616), con BLDevCube): de fábrica la Console lleva el firmware de Sipeed (de NES y otras cosas) y, si no se lo cambias, es lo que sale al encender, no el MSXimus. **Paso 2:** el core y el pack en la flash SPI, con el Gowin Programmer (lo que sigue).

**Paso 2 — la flash SPI.** Todo va a la **flash SPI** de la placa, en tres direcciones distintas:

| # | Fichero | Dirección | ¿Obligatorio? |
|---|---|---|---|
| 1 | `MSXimus_v3.8.9_V9968.fs` (o `_g3d.fs`) | **`0x000000`** | Sí — es el core |
| 2 | Pack de BIOS (`pack_bios_msximus*.bin`) | **`0x400000`** | Sí — sin él no arranca el MSX |
| 3 | `yrw801.bin` | **`0x500000`** | No, y **ya no va en la release**: con el core en marcha, `MXUPDATE /N` ofrece bajar las ondas del OPL4 de msx.barcelona y las graba (o `MXUPDATE /O` cuando quieras). Solo a mano si ya tienes tu `yrw801.bin` (como `.bin`: el Programmer de Gowin no acepta `.rom`) |

Hay dos piezas más que no van a esa flash: el firmware del **BL616** (el **paso 1**, obligatorio) y el del **ESP32-C6** (WiFi, opcional). Cada una tiene su sección más abajo.

**Esto solo hace falta una vez.** Desde la v3.8, las siguientes actualizaciones se hacen desde el propio MSX: ver [Actualizar desde el MSX](#actualizar-desde-el-msx).

**Las herramientas que necesitas**, todas gratuitas y todas oficiales:

| Para | Herramienta |
|---|---|
| Los tres ficheros de arriba | [**Gowin Programmer**](https://www.gowinsemi.com/en/support/download_eda/) (el que viene con el IDE 1.9.12 va bien) |
| ESP32-C6 (WiFi) | [**esptool-js**](https://espressif.github.io/esptool-js/) en el navegador — sin instalar nada — o `esptool` |
| BL616 (paso 1) | [**Bouffalo Lab Dev Cube**](https://github.com/bouffalolab/bouffalo_sdk) (BLDevCube) |

### Cómo grabarlo

1. Conecta la placa por el **USB-C** y abre el **Gowin Programmer** (va bien el de la versión 1.9.12).
2. Deja que detecte el dispositivo: debe salir el **GW5AT-60**.
3. Para **cada** uno de los tres ficheros, configura una operación de escritura en la **flash SPI externa** (las opciones que empiezan por *exFlash*, no las de SRAM), pon el fichero en *Programming File* y **la dirección de la tabla en el campo de dirección de inicio**.
4. Graba primero el `.fs` y luego los otros dos. El orden entre ellos da igual, pero **las direcciones no**: si el pack no cae exactamente en `0x400000`, el core arranca y se queda en negro.
5. **Apaga y enciende la placa.** Un reset **no** basta: la DDR3 necesita recalibrar desde frío y con un reset caliente puede quedarse colgada.

> Si al arrancar ves la pantalla azul y nada más, casi siempre es (a) el pack en la dirección equivocada, o (b) que no has hecho el ciclo de apagado.
>
> Si lo que sale no es el MSXimus sino el firmware de fábrica de la Console (el de Sipeed), falta el paso 1: el BL616.

### Sobre el pack de BIOS

La release trae **todo lo necesario para arrancar**: el core, el pack de BIOS y los firmwares. Las ondas del OPL4 no van en ella: las baja [MXUPDATE](#actualizar-desde-el-msx). Descargas, grabas y arranca.

Hay **cuatro versiones del mismo pack**: el menú en castellano o en inglés, y el kernel de disco que llevan dentro:

| Pack | Menú | Nextor |
|---|---|---|
| `pack_bios_msximus.bin` | castellano | **2.1.4** — en la [release v3.8.4](https://github.com/Papipapito/MSXimus/releases/tag/v3.8.4) |
| `pack_bios_msximus_en.bin` | inglés | **2.1.4** — en la [release v3.8.4](https://github.com/Papipapito/MSXimus/releases/tag/v3.8.4) |
| `pack_bios_msximus_nextor3.bin` | castellano | **3.0** — Nextor 3, el de la v3.8.9 |
| `pack_bios_msximus_en_nextor3.bin` | inglés | **3.0** — Nextor 3 |

Si prefieres montarte el pack con tus propias ROMs, está el [**MSXnano Pack Builder**](https://github.com/Papipapito/MSXnano), que arma el fichero con ellas, Nextor incluido.

Sin las ondas del OPL4 (`yrw801.bin`) el core funciona igual; simplemente no tendrás la tabla de ondas del MoonSound. Con el core en marcha, `MXUPDATE /N` ofrece bajarlas al acabar, y `MXUPDATE /O` lo hace cuando quieras.

### Una sola BIOS, y el menú es un ajuste

Hasta la v3.1 había **dos** packs y tenías que decidir cuál grabar. Ahora hay **uno**, y aquella elección es una casilla en Ajustes.

Al encender, la máquina **arranca el MSX directamente**. Si quieres el navegador de la SD: pulsa **S** al arrancar, marca **«Menu al arrancar»** y `Save & Restart`. Para volver a la salida directa, lo desmarcas. La elección se guarda en la flash de la placa, así que sobrevive al apagón.

Con el menú encendido tienes el navegador de la tarjeta, el lanzador de ROM y DSK y —si has puesto el WiFi— la tecla **F** para buscar y descargar ROMs y discos directamente a la microSD, sin PC.

> Montar un `.dsk` reescribe sectores de un fichero **que ya existe**: no crea entradas de directorio ni asigna clústeres.

Después, mete una microSD con tus ROMs y discos y listo. La mejor forma de prepararla es **[MSX SD Maker](https://github.com/Papipapito/SD_Maker)**, un programa para Windows y macOS que parte la tarjeta como lo hace Nextor, copia Nextor y una colección de programas (SofaRun, Multi Mente…) y escribe el `AUTOEXEC.BAT`. Para Nextor 3 la release trae además una imagen de tarjeta ya hecha, `MSXimus_SD_Nextor3-beta2_1800MB.zip` (1800 MB, cabe en cualquier tarjeta de 2 GB o mayor): se graba con balenaEtcher o Rufus.

> **Sobre las microSD:** usa una tarjeta **de marca y Clase 10** (Samsung, SanDisk, Kingston...), formateada en **FAT16**. Las tarjetas baratas sin marca leen bien pero rechazan o pierden escrituras en ráfagas sostenidas — lo medimos en placa: una sin marca fallaba escrituras incluso con pausas, y una Samsung EVO+ iba perfecta con el mismo código y la misma geometría. Si las descargas o los guardados fallan, sospecha de la tarjeta primero.

## Actualizar desde el MSX

Desde la v3.8 el MSXimus se actualiza **solo**: el core y el pack de BIOS se graban en la flash de la placa desde el MSX, sin PC y sin programador. La primera v3.8 hay que grabarla con el PC (es la que trae el *puente de la flash*, lo que deja al MSX escribir en ella); a partir de ahí vale cualquiera de estos tres caminos:

| Camino | Qué hace | Hace falta |
|---|---|---|
| `MXUPDATE /N` | Baja la última versión de [msx.barcelona](https://msx.barcelona) y la graba | MSX-DOS 2 o Nextor, y el ESP32-C6 (WiFi) |
| `MXUPDATE fichero.UPD` | Graba un fichero `.UPD` de la SD | MSX-DOS 2 o Nextor |
| Ajustes → **Instalar actualización** | Graba el `MSXIMUS.UPD` de la raíz de la SD | Nada más: sin DOS |

**Los arreglos llegan solo por aquí.** GitHub lleva las versiones grandes (3.8, 3.9...); los arreglos (3.8.1, 3.8.2...) se publican solo para `MXUPDATE /N`. Se graba una vez la release de GitHub y con `MXUPDATE /N` se llega a la última.

`MXUPDATE.COM` va en la release y, en una tarjeta hecha con [MSX SD Maker](https://github.com/Papipapito/SD_Maker), en la carpeta `FPGA` (en el `PATH`). Reconoce la placa sola, habla el idioma del menú y **se actualiza solo**: antes de buscar un core nuevo en internet mira si hay un MXUPDATE más nuevo; si lo hay, lo baja, lo comprueba, se sustituye y sigue con el nuevo.

```
MXUPDATE                  graba el fichero de esta placa del directorio actual (MSXIMUS.UPD en el
                          60K, MSX138K.UPD en el 138K, MSXNANO.UPD en el MSXnano); si no esta,
                          ofrece bajar la ultima version
MXUPDATE fichero.UPD      graba ese fichero
MXUPDATE /C fichero.UPD   solo lo comprueba (cabecera y CRC); no toca la flash
MXUPDATE /N               baja la ultima version y la graba
MXUPDATE /N /R            la completa (core, pack y ondas del OPL4) y ajustes de fabrica
MXUPDATE /O               solo las ondas del OPL4 (YRW801): las baja y las graba
MXUPDATE /H   /?          la ayuda: las ordenes, sin tocar nada
```

Con `/N` eliges la variante (Nextor 2.1.4 o 3, menú en castellano o en inglés), la baja a la SD, la comprueba, pregunta, la graba y relee la flash entera para comprobarla otra vez. Después: **apagar y encender**. La conexión es **TLS con el certificado validado**, con el firmware del C6 de la v3.8, que trae las autoridades de certificación; con uno anterior funciona igual, sin validar, y lo dice.

Todo se comprueba **antes de borrar nada** y la flash se relee al final. Si algo sale mal, el MSX sigue con el core de antes hasta que se apaga, así que basta con repetir; y por el USB-C, con el Gowin Programmer, la placa siempre se puede volver a grabar: así no se puede estropear. Los ajustes guardados se conservan (solo `/R` los borra, a propósito).

Tiempos, porque todo lo hace el Z80: solo el pack, 1,5 minutos; core y pack, 9 minutos; la completa, 15 minutos; más la descarga. Todo lo demás está en el manual: [`docs/manual/11-actualizar.md`](docs/manual/11-actualizar.md).

## El BL616 y el panel de estado — F12

La Console 60K lleva un segundo chip: un microcontrolador **BL616**, conectado a la FPGA de fábrica. **Hay que grabarle el firmware del MSXimus antes que nada**: de serie lleva el de Sipeed (de NES y otras cosas) y es lo que sale al encender, no el MSXimus. Con el del MSXimus, además, te pinta un panel de estado directamente sobre la imagen del MSX.

Pulsas **F12** y el MSX se congela y sale el panel, en color. Lo pulsas otra vez (o ESC) y la partida sigue exactamente donde estaba. Es de **solo lectura** — no hay menú, ni cursor, ni nada que romper. Enseña lo que el core dice de sí mismo, en el idioma del menú:

```
  MSXimus 60K                 V3.8.0
  MSX
    Z80     3,58 MHz   normal
    Vídeo   V9968 · HDMI 720p
  Tarjeta SD
    SDHC    lista
  Ajustes
    Scanlines      Estéreo
    Segundo SCC
  USB
    Puerto 1  teclado    Puerto 2  mando
  Sistema
    Ventilador        parado
    Bloq. mayúsculas  no
  Actualizar: MXUPDATE /N
  [F12] Volver al MSX
```

Y no te cuesta nada en hardware: **ni cables, ni soldar, ni módulo**. El enlace entre los dos chips (una línea serie a 2 Mbps) ya estaba rutado en la placa; simplemente no se usaba.

> Como el BL616 se queda la F12 para él, esa tecla no llega nunca al MSX. **El turbo está en F11.**

### Grabar el BL616

**Paso 1, antes que el core.** La release lo trae todo en un ZIP, **`bl616_msximus_v3.8_60k.zip`**: dos imágenes que **conviven** — la de fábrica de Sipeed se queda donde está — y el `.ini` que las graba:

| Fichero | Dirección |
|---|---|
| `bl616_fpga_partner_60kConsole.bin` (de Sipeed) | **`0x0`** |
| `bl616_v3.8.bin` | **`0x40000`** |

1. **Mantén pulsado el botón BOOT mientras enchufas el USB.** Eso mete el chip en modo ISP.
2. Aparece un **puerto COM nuevo** — ese es el BL616. (Listar los puertos antes y después de enchufar es la forma fácil de saber cuál.)
3. Descomprime el ZIP en una carpeta, abre **BLDevCube** y carga su **`flash_prog_cfg.ini`**: ya trae las dos imágenes con sus direcciones, así que no hay que teclearlas.
4. Sigue con el **paso 2**: el core, el pack y las ondas con el Gowin Programmer ([Instalación](#instalación)).

El modo ISP vive en la ROM del chip, no en su flash, así que funciona pase lo que pase con lo que hayas escrito. **Es la marcha atrás que nunca falla**: por aquí no puedes dejar la placa inservible.

No te lo saltes: sin este paso, al encender sale el firmware de fábrica de la Console (el de Sipeed) y no el MSXimus.

## Conexión del ESP32-C6 (WiFi)

Opcional — el core funciona igual sin él; simplemente no tendrás WiFi. Son tres o cuatro cables entre el conector **J10** de la placa y el módulo:

<p align="center"><img src="docs/img/esp32_c6_j10.svg" alt="Diagrama de conexión del ESP32-C6 al J10" width="820"/></p>

| Pin J10 | Señal | Bola FPGA | ESP32-C6 |
|---|---|---|---|
| **11** | +5 V (alimentación) | — | **5V** (tira derecha, el último) |
| **12** | GND | — | **GND** (tira derecha) |
| **14** | TX (FPGA → C6) | W21 | **IO17** (tira izquierda, el RX del C6) |
| **16** | RX (FPGA ← C6) | N17 | **IO16** (tira izquierda, el TX del C6) |
| **18** | TURBO (FPGA → C6) | N13 | **GPIO3** (tira derecha, el primero) — opcional, solo alimenta el indicador de turbo de la pantalla |

Y así queda del lado del módulo:

<p align="center"><img src="docs/img/esp32_c6_pinout.jpg" alt="Pines del ESP32-C6 usados por el MSXimus" width="820"/></p>

- **J10 es el conector 2×20 libre**, el que el esquemático de Sipeed llama *SDRAM1 CONN.* — **no** el que lleva el módulo de SDRAM que el core necesita.
- **Identificar los pines sin serigrafía**: con la placa apagada y el polímetro en continuidad, **el pin 12 es el único de todo el conector con paso a masa**. Su compañero de fila es el 11 (+5 V), y desde el 12, hacia el lado largo (el que deja 14 filas, no 5), van el 14, el 16 y el 18.
- **La alimentación sale del propio J10** (pin 11 → `5V` del módulo): el USB-C del C6 solo hace falta para grabarle el firmware.
- ⚠️ **Mejor no tener las dos alimentaciones a la vez**. El módulo lleva protección y aguanta, pero al grabar el firmware por USB-C lo recomendable es desconectar el cable de 5 V (o apagar la placa).
- TX y RX van **cruzados**, como siempre. La UART va a 859 372 baudios.
- ⚠️ Si algún día pinchas un segundo módulo de SDRAM en J10, hay que mudar el ESP a otro sitio.

### Grabar el C6

El firmware del módulo y su inventario técnico completo viven en su propio repositorio, [**ESP32-for-FPGA**](https://github.com/Papipapito/ESP32-for-FPGA) — el mismo binario sirve al MSXimus y al MSXnano, así que ya no se guarda una copia aquí. Coge el `firmware_esp32c6_v3.8_merged.bin` de la release y grábalo en el C6 por **su propio USB-C**. El de la v3.8 lleva las autoridades de certificación con las que `MXUPDATE /N` valida el certificado de msx.barcelona (duran hasta 2046: no hay que regrabarlo cuando la web renueva su certificado). **No** hace falta el IDE de Arduino, ni compilar nada: la release trae un único binario ya fusionado.

**Lo fácil — desde el navegador, sin instalar nada.** Abre [**esptool-js**](https://espressif.github.io/esptool-js/), el grabador web del propio Espressif, en Chrome o Edge. Conectas, eliges el fichero, pones la dirección `0x0` y le das a Program. Sin drivers, sin Python, sin IDE.

**Por línea de órdenes**, si ya lo tienes:

```
esptool --chip esp32c6 --port COMx write_flash 0x0 firmware_esp32c6_v3.8_merged.bin
```

> No hay una vía de arrastrar y soltar como el `.uf2` de la Raspberry Pi Pico: el ESP32 no lleva bootloader de almacenamiento masivo en ROM, así que copiar un fichero a una unidad no es posible en **ningún** ESP32. El grabador web de arriba es lo más cerca que se puede estar: una página, dos clics y nada instalado.

## La carcasa

Una carcasa para imprimir en 3D con la forma de un Spectravideo SVI-728, con la Console 60K dentro, una bahía con tapa para el ESP32-C6 y su pantalla, ventilador, y los conectores sacados atrás y al frontal. Deriva de la [SVI-728 Retropie case](https://www.thingiverse.com/thing:4066021) de Palver.

<p align="center"><img src="docs/img/carcasa/carcasa_teclado.jpg" alt="La carcasa impresa, con la tapa de la pantalla abierta" width="820"/></p>
<p align="center"><img src="docs/img/carcasa/carcasa_abierta_pantalla.jpg" alt="Por dentro: la Console 60K, el C6 en su bahía, el cableado" width="820"/></p>

El proyecto de Bambu Studio, los STL, los ajustes de impresión y las notas de montaje están en [`carcasa/`](carcasa/README.md).

## Estado

**v3.8.9 (02/12/2026): dos firmwares, V9968 y g3d (V9968 + geo3d, sin el OPL4).** Publicada en el canal estable de msx.barcelona (`MXUPDATE /N`) y como release de GitHub. El V9968 trae los arreglos de HRA! v0.99.2 a v0.99.14, los de Rescate Atlántida y North & South y los dos de los registros de comandos que pide la prueba `VDPREG.COM` de HRA! (0 fallos de 610 en simulación). **Los dos probados en placa el 02/12/2026.**

### v3.8.4

**La v3.8.4 (16/10/2026) cierra la línea Console 60K.** Es el core v3.8 con las cuatro actualizaciones por red 3.8.1 a 3.8.4 (el OPL4 como el chip real: relectura de registros, F8 y NEW2, margen del motor wave, fundidos, envolvente, pan, DAMP y pseudo-reverb, y el ruido de *Dutch Moonsound Veterans* resuelto), validada en placa el 16/10/2026 con las demos y discos de MoonSound que habían enseñado los defectos. Las 3.8.x se instalan con `MXUPDATE /N` desde msx.barcelona; desde el 10/11/2026 es también la release de GitHub (v3.8.4, con los packs de Nextor 3.0 final). No hay más versiones previstas del 60K: los motores siguen evolucionando en la línea MSXimus Z (Zynq) y solo un fallo grave reabriría esta. La v3.8.0b3 se validó en placa el 02/10/2026 (puente de la flash, `MXUPDATE /N` con el certificado validado, `/R`), la v3.7.6 el 30/09/2026 y la v3.7.5 antes que ella (imagen desde el primer encendido, el navegador de la SD ordenado, un mando USB genérico). La base de la v3.7 se validó con la batería de tests del V9968 de HRA!, las demos DEVCON, Metal Gear 2, Aleste 2 y el catálogo MSX2+ habitual. El V9968 está alineado con la **última revisión publicada** por HRA!; su procedencia y cada parche local están documentados en [`fpga/v9968/ORIGEN.txt`](fpga/v9968/ORIGEN.txt).

### Compilar cada firmware

`fpga/build.tcl` con el IDE de Gowin 1.9.12 (`gw_sh build.tcl` desde `fpga/`). Para el firmware **V9968**, descomenta `` `define ENABLE_V9968_VDP`` y `` `define ENABLE_VRAM_DDR3`` en `top.v` y pon `USE_V9968 1` y `USE_VRAM_DDR3 1` en `build.tcl`. Para **g3d**, además, descomenta `` `define ENABLE_GEO3D`` y `` `define GEO3D_CE``, comenta los cuatro defines del MoonSound (`ENABLE_OPL4FM`, `ENABLE_WAVE_DDR3`, `ENABLE_WAVE_LOADER`, `ENABLE_OPL4_WAVE`) y pon `USE_GEO3D 1` en `build.tcl` (necesita Python en el `PATH`). El V9968 llena el 98 % del chip y g3d el 93 %: el place and route hay que probarlo con varias semillas hasta que una cierre el timing. (Tal cual, el árbol sigue dando el antiguo firmware V9958, que ya no se publica.)

## Estructura del repositorio

```
carcasa/         La carcasa imprimible en 3D (3MF, STL, montaje)
docs/            Manual, referencia técnica, histórico, logo, fotos
fpga/            top.v, build.tcl
  v9968/         El VDP V9968 (+ ORIGEN.txt: procedencia y parches locales)
  video720/      Puente HDMI y escalador
  src/           RTL propio (shim de VRAM, backend DDR3, audio, USB, S1990…)
    iosys/       El enlace con el BL616 y el panel en pantalla
  constraints/   Pinout y constraints de la Console 60K
tools/           Testbenches y utilidades de validación
  mxupd.py       Hace los .UPD y el manifiesto de la actualización
```

## Lo nuevo de la v3.8.9 (02/12/2026)

- **Dos firmwares del mismo árbol**, V9968 y **g3d** (V9968 + geo3d, sin el OPL4), con el mismo número de versión que la 138K (puerto 29h = 9). El panel de F12 funciona en los dos.
- **geo3d en la 60K:** el coprocesador 3D de Alex Moncks, el mismo de la 138K y del MSXimus Z, en 9Dh/9Fh y con espejo en 8Dh/8Fh. Dibuja con el motor de comandos del V9968. Ocupa el sitio del MoonSound (20 bloques BSRAM frente a 15), así que el firmware g3d va sin OPL4; las ondas se quedan en la flash para cuando vuelvas al V9968.
- **V9968:** HRA! v0.99.2 a v0.99.14 (interrupciones de línea, registros de los comandos como en el V9958, sprites, scroll, SCREEN 8 con EPAL = 0, SCREEN 10-12...), la escritura tras poner una dirección de lectura va a A+1 (Rescate Atlántida) y los dos arreglos que pide `VDPREG.COM`: tras un LMCM el TR ya no se re-arma con el motor parado, y LFMC arranca con la cola de la CPU vacía (el CLR es el color de tinta).
- **Los dos:** la BIOS repetida en la página 0 de los subslots 0-1 a 0-3 (el cargador de cinta de North & South).
- **MXUPDATE 1.8:** ofrece los dos firmwares de la 60K y propone el instalado (el g3d se reconoce porque no tiene OPL4); hasta 8 imágenes por placa y nombres de fichero de hasta 31 caracteres.
- **Solo Nextor 3:** las imágenes de la 3.8.9 llevan Nextor 3.0 (menú en castellano o en inglés). Nextor 2.1.4 sigue en la release v3.8.4.
- **Se retira el firmware V9958.** Salió en la beta 3.8.9, pero en placa arrancaba en 4:3 y el Nextor se colgaba; el V9968 lo cubre.

## Lo nuevo de la v3.8.4 (release de GitHub desde el 10/11/2026)

- El motor wave del OPL4 implementa DAMP y la pseudo-reverb como el chip (los cortes de nota de MoonBlaster Wave callan en 11 ms y las colas de reverb caen a la tasa correcta), desaparece el ruido de 2,7 s al cargar canciones en la demo *Dutch Moonsound Veterans HDD* (una voz ociosa con TL=7Fh y trémolo envolvía a plena escala; afectaba a la 3.8.2 y la 3.8.3), las relecturas por `7Fh` ya no perturban a las otras voces, el reset del LFO actúa sobre su voz, DL va a 3 dB por paso, NEW2 se puede apagar, el modo de acceso a memoria calla como en el chip y la relectura del FM sigue al latch de dirección único. Se instala con `MXUPDATE /N`.

## Lo nuevo de la v3.8.3 (solo por la actualización)

- El motor wave del OPL4 como el chip: margen para las 24 voces (la música densa recortaba), los fundidos de volumen llegan a su destino sin zumbido, la envolvente y el ataque como el YMF278B (una nota grave a tasa baja ya no muere en milisegundos), pan en pasos de −3 dB y silencio por debajo de −60 dB. El wave queda 3 dB por canal más bajo que en la 3.8.2 (el nivel de openMSX); el canal 6 del mezclador de Ajustes lo sube si se prefiere. Se instala con `MXUPDATE /N`.

## Lo nuevo de la v3.8.2 (solo por la actualización)

- El OPL4 como el chip real: `F8h` arranca en 1Bh (FM a −9 dB), el vibrato y el trémolo del FM como el YMF262, la activación NEW2 también por el puerto `C5h` (los discos de música holandeses del MoonBlaster Wave BASIC driver callaban) y el arreglo del timer parado. Se instala con `MXUPDATE /N`.

## Lo nuevo de la v3.8.1 (solo por la actualización)

- Los registros de slot del wavetable del OPL4 se releen bien a la primera por el puerto 7Fh (antes, la primera lectura devolvía a menudo el registro leído justo antes). La música no cambia. Se instala con `MXUPDATE /N`.

## Lo nuevo de la v3.8

Versión nueva: cambian el core y el pack. **Graba los dos, una vez, con el PC**; después, las actualizaciones llegan desde el MSX.

- **Actualizar desde el MSX.** Un *puente de la flash* en el core (dispositivo de E/S conmutada 4Dh) deja al MSX leer, borrar y programar la flash de la placa. `MXUPDATE.COM` lo usa: un fichero `.UPD` de la SD, o directamente de internet con `/N` (msx.barcelona, TLS con el certificado validado). `/R` hace la actualización completa (core, pack y ondas del OPL4) y vuelve a los ajustes de fábrica. Y **Ajustes → Instalar actualización** graba el `MSXIMUS.UPD` de la SD sin DOS. Todo se comprueba antes de borrar nada y se relee después. Ver [Actualizar desde el MSX](#actualizar-desde-el-msx).
- **El panel F12 en color**, al estilo del de la MSXimus Z: Z80 y turbo, vídeo, tarjeta SD, los ajustes principales, qué hay en cada USB-A, ventilador, mayúsculas y la orden para actualizar, en el idioma del menú. ESC también lo cierra. (La memoria del panel pasa de 2048×8 a 2048×9 bits: la misma BSRAM, que tiraba un bit de cada nueve.)
- **El mapper por la firma de la propia ROM.** Muchas ROM nuevas llevan su mapper escrito dentro, justo después de la cabecera, según la [convención de MSXgl](https://aoineko.org/msxgl/index.php?title=ROM_type_signature) (`ROM_ASC8`, `ROM_AS16`, `ROM_KON4`, `ROM_KON5`, `ROM_NEO8`, `ROM_NE16`, `ASCII16X`). El menú la lee ahora, por encima de la etiqueta del nombre y del análisis: las ROM de geo3d y lo hecho con MSXgl se lanzan con su mapper, sin `[ASCII16]` en el nombre.
- **El firmware del ESP32-C6 lleva autoridades de certificación** (16 de Mozilla): la placa valida el certificado del servidor de actualizaciones.
- Ajustes y `MXUPDATE` enseñan la versión con tres dígitos: `3.8.0`.
- **Documentación**: dos capítulos nuevos, [`docs/manual/11-actualizar.md`](docs/manual/11-actualizar.md) (cómo actualizar) y [`docs/tecnica/11-actualizacion.md`](docs/tecnica/11-actualizacion.md) (el puente de la flash, el formato `.UPD`, el manifiesto).

## Lo nuevo de la v3.7.6

Tres arreglos del V9968 de HRA!, los mismos que lleva el MSXimus Z (Z1.2.1). Solo cambia el core: **el pack de la v3.7.5 sirve**.

- **Puerto 99h**: un par de bytes de registro a medias se cancela ahora con cualquier lectura del VDP (98h-9Bh) y con una escritura al 98h, como en un V9938/V9958 de verdad. Hasta ahora solo lo cancelaba leer el estado. *Fleet Commander II* escribe un número impar de bytes en el 99h y cuenta con ello; sin esto, todos los registros que escribía después caían en el sitio equivocado. El primer byte de la paleta comparte ese latch, como en openMSX.
- **LMMM, HMMM y YMMM con DIY** (copiando hacia arriba) acaban cuando el **origen** llega a la línea 0, no solo el destino.
- **El paso de píxel de los comandos** se toma al escribir R#46. Es la versión de HRA! de nuestro arreglo de SCREEN 2 de la v3.7.1, y cubre también FG4.
- Ajustes dice `3.7.6` (puerto 29h).
- **[MSX SD Maker](https://github.com/Papipapito/SD_Maker)**, un programa para Windows y macOS que prepara la tarjeta SD: particiones FAT16 de 2 o 4 GB como las hace el FDISK de Nextor, o una FAT32; Nextor 2.1.4, Nextor 3 o MSX-DOS; SofaRun, Multi Mente, utilidades y red; y el `AUTOEXEC.BAT` que monta las demás particiones.

## Lo nuevo de la v3.7.5

Todo lo que hay desde la v3.7 ha entrado como arreglos (de la 3.7.1 a la 3.7.5). Cambia el core y cambia el pack: **hay que grabar los dos**.

- **El navegador de la SD va ordenado**: primero las carpetas y después las ROM y los discos juntos, por orden alfabético sin distinguir mayúsculas. Los ficheros ocultos y de sistema no salen (la `System Volume Information` de Windows, las `.Trashes` y los `._nombre.rom` que deja un Mac). Caben 112 entradas por carpeta; si hay más, el contador lo avisa con un `+` (`112/112+`).
- **Mappers de la Zynq**: megaram de 8 MB con **ASCII16-X** (una ROM de más de 4 MB sin firma se detecta sola, así que la V9968 TECH DEMO 0.7.5 arranca tal cual) y **Plain 0000h**. Tras un reset, la ROM relanzada conserva su mapper.
- **V9968**, los arreglos de HRA!: los sprites ya no salen recortados en el borde izquierdo, el scroll horizontal (R#26/R#27) se toma línea a línea y la colisión de sprites salta una vez por línea. HMMM/HMMV/YMMM/HMMC en SCREEN 2 con CMD=1 copian byte a byte (se saltaban uno de cada dos). Se acabaron las rayas de algunos arranques (arreglos de la caché de la VRAM).
- **Mandos USB**: los mandos HID genéricos con Report ID (cruceta, sticks, 12 botones) funcionan en los USB-A, enumeran los mandos que contestan muy deprisa y se acabó la **IZQUIERDA fantasma**: un paquete USB vacío se leía como «eje X = 00», así que los juegos veían la izquierda pulsada y el navegador de la SD saltaba 18 entradas atrás.
- **Ajustes**: `#41` y `#42` confirman solo su propio ajuste (un `#42` suelto desde un programa borraba el otro y podía grabarlo en la flash). ESC sale de Ajustes sin guardar.
- **La versión lleva tercer dígito**: Ajustes dice `3.7.5` (puerto 29h).
- La cinta ya no se queda atascada en «Found:» después de una búsqueda (F) o de configurar la WiFi (W).
- **Packs en inglés** además de en castellano: cuatro packs, menú en inglés o en castellano, con Nextor 2.1.4 o 3.
- Timing: el mux de lectura de la CPU va en árbol (misma prioridad, demostrado con una comprobación formal) y las escrituras a los puertos de configuración y al mapper pasan por una etapa de registro. La síntesis cierra con margen muchas más veces.
- Los firmwares del BL616 y del ESP32-C6 no cambian desde la v3.7.

## Lo nuevo de la v3.7

Cambia el core y cambia el pack: **hay que grabar los dos** (el pack nuevo es obligatorio con este core).

- **Mezclador de audio por chip** en Ajustes: PSG, SCC, OPLL, MSX-Audio, OPL4 FM y OPL4 wave con su propio nivel (0-8), nota de prueba en cada chip y los niveles guardados en la flash. La ganancia maestra de siempre es la primera fila.
- **Tarjeta SD por DMA**: el core copia los sectores a la RAM sin pasar por el Z80 (~640 KB/s, contra ~110 de antes) en el menú, en el análisis de las ROMs y en Nextor.
- **Mandos HID por los dos USB-A** (puerto 1 del MSX). Solo mandos HID genéricos; los XInput (Xbox y compatibles) no.
- **V9968 generación C**: arregla el marcador de *Xevious Fardraut Saga*. El software de la generación B (DEVCON con 0x9F, V9968DM, TECH DEMO 0.7.0) necesita `OUT (9Ch),0` antes de tocar R#20/R#21.
- **El arranque espera a la DDR3 de la VRAM** (hasta 10 s) con reintentos escalonados de la calibración; mientras no ha calibrado, el LED de la SD (U12) parpadea solo. Los puertos 2Ah-2Ch lo cuentan desde BASIC: `PRINT INP(&H2C) AND 127, INP(&H2B)*10, INP(&H2A)/10`.
- Megaram de 4 MB con mappers NEO-8/16, Game Master 2 emulado en el slot 1 (tecla `G`), SRAM guardada en la tarjeta, Nextor 3 beta, ratón USB con cable.
- **Documentación completa** en [`docs/INDICE.md`](docs/INDICE.md): manual de usuario (10 capítulos) y referencia técnica (9).
- BL616: el firmware del panel F12 va con el **host USB apagado** (un cargador USB-C en el OTG no arrancaba la placa con la pila activa); los mandos van por los USB-A del core.

## Lo nuevo de la v3.2

El core **no cambia**: es el mismo `.fs` de la v3.1. Lo que cambia es lo que hay encima.

- **Una sola BIOS** — se acabó elegir pack. El navegador de la SD es ahora una casilla en Ajustes: `S` al arrancar, «Menu al arrancar», y ya. Se guarda en la flash.
- **Descargas desde el menú** — con WiFi, la tecla `F` busca y baja ROMs y discos a la microSD sin pasar por el PC.
- **Logo de arranque en la pantalla del C6** — el logotipo MSX armándose desde los dos lados, como en un MSX2 de verdad.
- **El firmware del C6 vive en su propio repositorio**, [ESP32-for-FPGA](https://github.com/Papipapito/ESP32-for-FPGA), y es el mismo binario para el MSXimus y el MSXnano.

## Lo nuevo de la v3.1

- **Reconstruido fuera del silicio retirado** — el core entero funciona ya sin el SSRAM del GW5AT-60B. Es el titular de la versión y la razón del número; el [por qué](#por-qué-v31-y-no-v22) está arriba del todo.
- **Panel de estado en F12** — el BL616 que la placa ya lleva pinta el estado real de la máquina sobre la imagen, con el MSX congelado debajo. Ni cables, ni módulo, ni hardware extra.
- **Se presenta como un turboR** — están los registros de identificación del S1990 (`E4h`–`E7h`), y `CHGCPU` mueve el turbo de verdad. Sin R800: el mismo Z80, diciendo la verdad sobre lo que es.
- **Ratón MSX con un ratón USB** — enchufa un ratón USB **con cable** a la placa y el software MSX ve un ratón MSX. (Un receptor inalámbrico no vale: se presenta como dispositivo compuesto.)
- **Dos BIOS a elegir** — un MSX a secas, o el mismo más navegador y lanzador de la SD. *(Unificadas en una sola en la v3.2.)*
- **El turbo, en F11** — la F12 es ahora del panel.

Todo lo de la v2.1 sigue aquí: el V9968 en la última revisión de HRA!, el audio remasterizado, el MSX-Audio de 256 KB, la imagen estilo CRT y las megaROMs ASCII16 de 2 MB completas.

## El V9968

El corazón del MSXimus es el **[V9968](https://github.com/hra1129/V9968_Cartridge) de Takayuki Hara (HRA!)**, un VDP imaginario que extiende el V9958 con lo que Yamaha nunca llegó a sacar:

- **Sprites multicolor**: 15 colores más transparencia **por sprite**, definidos píxel a píxel
- **16 sprites por línea** en vez de 8 — se acabó el parpadeo
- **Sprites escalables**, con magnificación libre, rotación y espejado
- **Paleta extendida**: 256 colores en 16 juegos de 16
- **256 KB de VRAM**, comandos extendidos (rotación LRMM, LFMM, LFMC) y modo de comandos rápido

<p align="center"><img src="docs/img/v9968_sprites.jpg" alt="Sprites multicolor del V9968" width="760"/></p>
<p align="center"><i>Sprites de 15 colores definidos píxel a píxel: imposible en un MSX2+ real.</i></p>

La VRAM del V9968 vive en la **DDR3** de la placa, lo que deja la SDRAM entera para la RAM del MSX y para lo que venga después.

Y sigue siendo un MSX2+ normal: el software de siempre funciona igual.

## Licencia

**GPLv3**, por derivación de [`Papipapito/MSXnano`](https://github.com/Papipapito/MSXnano). Ver [LICENSE](LICENSE) y [UPSTREAM.md](UPSTREAM.md) para la atribución completa y la IP de terceros.

El **V9968** es de Takayuki Hara y viene con su licencia propia, tipo BSD pero **no comercial**: se puede redistribuir conservando los avisos y publicar gratis, **pero no vender**. Esa condición se hereda, así que **este proyecto no se vende**.

El logo del MSXimus es del proyecto.

---

# Gracias

Esto no lo he hecho yo solo, ni de lejos. Todo lo que hay aquí se apoya en el trabajo de gente que publicó lo suyo para que otros pudiéramos seguir.

### El core y su linaje

- **[jabadiagm](https://github.com/jabadiagm)** — MSXgoauldSD, el Goa'uld, origen de todo este linaje (goauld → MSXnano → MSXimus), y MSX_LCD_tn20k.
- **Linaje OCM-PLD / ESE Artists' Factory** — Kunihiko Ohnaka, KdL y todos los que han mantenido vivo el MSX2+ en FPGA durante dos décadas. De ahí viene el VDP V9958.

### El V9968

- **[Takayuki Hara — HRA!](https://github.com/hra1129)** — autor del **V9968**, el VDP que hace especial a esta versión, y de la demo DEVCON y de toda la batería de tests con la que se ha validado. Gracias por publicarlo y por documentarlo tan bien.
- **[Albert Herranz — herraa1](https://github.com/herraa1)** — port de la demo a MSXgl (`ru66-v9968-demo`), el cartucho V9968 y el material de referencia que ha permitido depurar el core.
- **[Alex Moncks](https://github.com/alexmoncks)** — **geo3d**, el coprocesador de geometría 3D para MSX + V9968 del firmware g3d (MIT).

### Audio

- **[Jose Tejada — jotego](https://github.com/jotego)** — jt2413 (OPLL), jtopl2 (FM del Y8950) y jt10_adpcmb. GPLv3.
- **[Greg Taylor — gtaylormb](https://github.com/gtaylormb)** — opl3_fpga (LGPLv3), que incluye `afifo.v` de **Dan Gisselquist (ZipCPU)**.
- **Jokin Miragaia (antxiko)** — mangOPL4, los arreglos para Gowin y las lecciones de integración.
- **srg320** — YMF278B.sv, el motor PCM del OPL4, cedido con permiso expreso.
- **Equipo MAME** — R. Belmont, Olivier Galibert y hap (ymf278b.cpp), y **Aaron Giles** (ymfm).
- **Tatsuyuki Satoh** — el algoritmo ADPCM-B de referencia.

### La placa y la cadena de vídeo

- **[nand2mario](https://github.com/nand2mario)** — `ddr3_framebuffer_gowin` (la receta de la IP DDR3 que hace posible meter ahí la VRAM), `usb_hid_host`, la plantilla de vídeo 720p y, en general, por abrir camino en el ecosistema Tang.
- **hdl-util (Sameer Puri)** — el empaquetador HDMI (MIT).
- **[ducasp](https://github.com/ducasp)** — firmware y protocolo UNAPI del ESP.

### Validación y herramientas

- **Equipo de [openMSX](https://openmsx.org)** — la referencia contra la que se comprueba si algo está bien o mal.
- **Laurens Holst (grauw)** — VGMPlay MSX y la MSX Assembly Page.
- **aoineko (Guillaume Blanchard)** — MSXgl.
- **[Sipeed](https://sipeed.com)** y **Gowin** — la placa y el toolchain.
- **Yamaha** — por los chips originales (V9958, YM2149, YM2413, Y8950, YMF262, YMF278B) que esto emula con cariño.

### Y

- **Claude (Anthropic)** — **coautora del código**: RTL nuevo, el shim de VRAM sobre DDR3, las integraciones de audio, la suite de validación, y una cantidad indecente de horas de depuración a base de simulación, telemetría y equivocarse mucho antes de acertar.

---

<p align="center"><i>Para la comunidad MSX. Que dure otros cuarenta años.</i></p>
