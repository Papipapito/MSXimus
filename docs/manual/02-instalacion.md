# 02. Instalación

Qué hay que grabar en la placa y con qué herramienta. Son **dos pasos obligatorios, en este orden**: **primero el firmware del BL616** (sección 2) y **después** el core y el pack en la flash de la propia placa por el USB-C (sección 1). Las ondas del OPL4 las baja el propio MSX con `MXUPDATE`. La única pieza opcional, el ESP32-C6, tiene su propio procedimiento.

## 0. De cero a funcionando, paso a paso

Para una Console 60K recién sacada de la caja, o para dejarla como nueva. Los pasos 1 y 2 se hacen con el PC, **una sola vez**; del 3 en adelante todo va desde el propio MSX.

**Qué necesitas.** La placa y un cable USB-C; un PC con Windows; una microSD de marca y Clase 10; y, para que el MSX baje cosas de internet, el módulo ESP32-C6 con su firmware (sección 3) y una red WiFi de 2,4 GHz. De la release de GitHub: `bl616_msximus_v3.8_60k.zip`, `MSXimus_v3.8.9_V9968.fs` (o `MSXimus_v3.8.9_g3d.fs` para geo3d), `pack_bios_msximus_nextor3.bin` y `MXUPDATE.COM`. **Las ondas del OPL4 (`yrw801.bin`) no hacen falta:** las baja `MXUPDATE`.

| # | Qué | Con qué | Dónde se explica |
|---|---|---|---|
| 1 | **El firmware del BL616**: mantén **BOOT** pulsado al enchufar el USB, carga el `flash_prog_cfg.ini` del ZIP y graba. Obligatorio y el primero: sin él sale el firmware de fábrica de Sipeed | BLDevCube | sección 2 |
| 2 | **El core y el pack**: el `.fs` en `0x000000` y `pack_bios_msximus_nextor3.bin` en `0x400000`, a la flash SPI externa. Después, **apagar y encender** (un reset no basta). Tiene que salir el MSXimus | Gowin Programmer | sección 1 |
| 3 | **La tarjeta SD**, preparada con [MSX SD Maker](https://github.com/Papipapito/SD_Maker) (deja `MXUPDATE.COM` en `FPGA\`, en el `PATH`). Se pone en la placa y se enciende: arranca MSX-DOS (si sale el navegador, **ESC**) | MSX SD Maker | [capítulo 03](03-tarjeta-sd.md), [06](06-msxdos-nextor.md) |
| 4 | **La WiFi**: tecla **W**, *Scan/Join Access Points*, tu red y su contraseña. Se guarda en el módulo | el menú | [capítulo 07](07-wifi-file-hunter.md) |
| 5 | **`MXUPDATE /N`** desde MSX-DOS: se actualiza a sí mismo, baja la última versión (elige V9968 o g3d, con Nextor 3 y menú en castellano o inglés; propone el que tienes), la comprueba y la graba (**S**; unos 9 minutos, sin apagar). Al acabar pregunta `Bajarlas e instalarlas ahora?` por las ondas del OPL4 (**S**; unos 5 minutos más). Con `Listo`, **apagar y encender**. MXUPDATE reconoce la placa (60K o 138K) por el chip del core que hay grabado y deja el core, el pack y las ondas en las direcciones de cada una (y rechaza un `.UPD` de la otra): aquí no se teclea ninguna dirección. | `MXUPDATE.COM` | [capítulo 11](11-actualizar.md) |

Y ya está: core y pack al día y el MoonSound con sus ondas. A partir de aquí, `MXUPDATE /N` para ponerse al día y `MXUPDATE /O` si alguna vez hay que volver a poner las ondas; si la placa ya tiene la última versión y solo faltan las ondas, basta `MXUPDATE /O`.

Sin el módulo ESP32-C6 no hay internet: el core y el pack se graban igual desde un `.UPD` en la SD (`MXUPDATE fichero.UPD`) y las ondas, con tu propio `yrw801.bin` en 0x500000 desde el Gowin Programmer (sección 1).

## 1. Lo que va a la flash de la placa (paso 2)

Tres ficheros, cada uno a una dirección distinta de la misma flash:

| Fichero | Dirección | Obligatorio |
|---|---|---|
| El core: `MSXimus_v3.8.9_V9968.fs` (o `MSXimus_v3.8.9_g3d.fs`, V9968 + geo3d sin OPL4) en la release (en las entregas de `files/<fecha>/` se llama `msximus_v3.x_dadoNNNN.fs`) | **0x000000** | Sí |
| El pack de BIOS, `pack_bios_msximus*.bin` | **0x400000** | Sí, sin él la máquina no arranca |
| `yrw801.bin`, la ROM de ondas del MoonSound (va como `.bin` porque el Programmer de Gowin no coge `.rom`; si tienes un `yrw801.rom`, renómbralo) | **0x500000** | No, y **ya no va en la release**: con el core en marcha, `MXUPDATE /N` ofrece bajarla de msx.barcelona y grabarla (o `MXUPDATE /O` cuando quieras; [capítulo 11](11-actualizar.md)). A mano solo si ya tienes tu `yrw801.bin` |

La release trae el core y el pack, más los firmwares del C6 y del BL616. Las ondas del OPL4 (`yrw801.bin`) ya no van en ella: las baja `MXUPDATE` ([capítulo 11](11-actualizar.md)). Sin ellas todo funciona igual, salvo la tabla de ondas del MoonSound.

**Herramienta**: el [Gowin Programmer](https://www.gowinsemi.com/en/support/download_eda/), gratuito. El que viene con el IDE 1.9.12 va bien.

### Cómo grabar

1. Conecta la placa por USB-C y abre el Gowin Programmer.
2. Deja que detecte el dispositivo: debe decir **GW5AT-60**.
3. Para cada uno de los tres ficheros, configura una operación de escritura en la **flash SPI externa** (las opciones que empiezan por *exFlash*, no las de SRAM), elige el fichero como *Programming File* y escribe **la dirección de la tabla** en el campo de dirección de inicio.
4. Graba primero el core y luego los otros dos. El orden no importa; **las direcciones sí**: si el pack no cae exactamente en 0x400000, la máquina arranca a pantalla negra.
5. **Apaga y enciende la placa.** Un reset no basta: la DDR3 necesita calibrar en frío y puede quedarse colgada tras un reset en caliente.

Si al encender solo hay una pantalla azul, es casi siempre el pack en una dirección equivocada o que falta el apagado y encendido. Si lo que sale no es el MSXimus sino el firmware de fábrica de la Console (el de Sipeed), falta el paso 1: el BL616 (sección 2).

Cada entrega del core viene con dos ficheros del mismo bitstream: el `.fs` y un `_jtag.bin`. Para el Gowin Programmer vale el `.fs`. El `_jtag.bin` es el mismo contenido en el formato que usa el flasheador del BL616.

### El pack de BIOS

Hay cuatro packs iguales en todo salvo el idioma del menú y el kernel de disco que llevan dentro:

| Pack | Menú | Nextor |
|---|---|---|
| `pack_bios_msximus.bin` | castellano | **2.1.4** (en la release v3.8.4) |
| `pack_bios_msximus_en.bin` | inglés | **2.1.4** (en la release v3.8.4) |
| `pack_bios_msximus_nextor3.bin` | castellano | **3.0**, el de la v3.8.9 |
| `pack_bios_msximus_en_nextor3.bin` | inglés | **3.0** |

Y de cada uno, una variante internacional y una japonesa, que cambian la BIOS y la SubROM. Quien prefiera montar el pack con sus propias ROMs tiene el [Pack Builder del MSXnano](https://github.com/Papipapito/MSXnano), que las ensambla con Nextor incluido. El [capítulo 04 de la referencia técnica](../tecnica/04-pack-bios.md) describe qué lleva y en qué orden.

Un mismo pack sirve para cualquier core desde la versión 3.5c: el menú y el driver de disco sondean el core y usan lo que tenga.

### Después de grabar

En una placa recién grabada la máquina arranca en el navegador de la tarjeta. Quien prefiera que arranque directamente en el MSX, como un ordenador de siempre: **S** durante el logo, desmarcar **Menú al arrancar** y **Save & Restart**. Es un ajuste guardado en la flash, sobrevive a los apagados, y se vuelve a activar marcándolo. El [capítulo 04](04-menu.md) cuenta el menú entero.

Con eso, una microSD con ROMs y discos, y ya está. El [capítulo 03](03-tarjeta-sd.md) explica cómo prepararla; la forma más fácil es [MSX SD Maker](https://github.com/Papipapito/SD_Maker).

## 2. El BL616 (paso 1, obligatorio) y el panel F12

La Console 60K lleva un microcontrolador **BL616** cableado a la FPGA de fábrica. **Hay que grabarle el firmware del MSXimus antes que nada:** de serie lleva el de Sipeed (de NES y otras cosas) y, si no se lo cambias, es lo que sale al encender, no el MSXimus. Con el del MSXimus, además, dibuja un panel de estado en color sobre la imagen del MSX cuando se pulsa **F12**: versión del core, CPU y turbo, vídeo, tarjeta, los ajustes principales (scanlines, estéreo, segundo SCC), qué hay en cada USB-A, ventilador y bloqueo de mayúsculas, y la orden para actualizar (`MXUPDATE /N`). Con F12 otra vez (o ESC), el juego sigue donde estaba. Es de solo lectura: no hay menú ni cursor. Habla el idioma del menú.

No cuesta nada en hardware: la línea serie entre los dos chips ya está en la placa. Sin el firmware del MSXimus no hay MSXimus: al encender sale el de fábrica de la Console. Como el BL616 se queda la tecla F12, el turbo va en **F11**.

En la release va todo en un ZIP, `bl616_msximus_v3.8_60k.zip`: las dos imágenes, que conviven (la de Sipeed se queda donde está), y el `flash_prog_cfg.ini` que las graba:

| Fichero | Dirección |
|---|---|
| `bl616_fpga_partner_60kConsole.bin`, el de Sipeed | 0x0 |
| `bl616_v3.8.bin` | 0x40000 |

1. **Mantén pulsado el botón BOOT mientras conectas el USB.** Eso pone el chip en modo ISP.
2. Aparece un **puerto COM nuevo**: ese es el BL616. Listar los puertos antes y después de conectar es la forma fácil de saber cuál.
3. Descomprime el ZIP en una carpeta, abre **BLDevCube** (el [Bouffalo Lab Dev Cube](https://github.com/bouffalolab/bouffalo_sdk)) y carga su `flash_prog_cfg.ini`: ya lleva las dos imágenes con sus direcciones.
4. Sigue con el **paso 2** (sección 1): el core, el pack y las ondas con el Gowin Programmer.

El modo ISP vive en la ROM del chip, no en su flash, así que funciona escriba lo que se escriba: no se puede dejar la placa inservible por aquí.

Que sin este paso sale el firmware de fábrica de la Console está comprobado en una 60K y en una 138K.

## 3. La WiFi: el ESP32-C6 (opcional)

Sin él el core funciona igual; solo falta la red. El módulo es la Waveshare **ESP32-C6-LCD-1.3**, que además de la WiFi trae una pantalla de 240×240 donde se ve el estado.

### Cableado

Cuatro cables, o cinco con el indicador de turbo, entre el conector **J10** de la placa y el módulo:

| Pin J10 | Señal | Lado del C6 |
|---|---|---|
| **11** | +5 V | **5V**, tira derecha, el último |
| **12** | GND | **GND**, tira derecha |
| **14** | TX, FPGA → C6 | **IO17**, tira izquierda |
| **16** | RX, FPGA ← C6 | **IO16**, tira izquierda |
| **18** | Turbo, FPGA → C6 | **GPIO3**, tira derecha, el primero. Opcional: solo alimenta el indicador de la pantalla |

- **J10 es el conector 2×20 libre**, el que Sipeed llama *SDRAM1 CONN.* en el esquema. No es el que lleva el módulo SDRAM del core.
- **Sin serigrafía**: con la placa apagada y un polímetro en continuidad, **el pin 12 es el único de todo el conector con camino a masa**. Su compañero de fila es el 11, y desde el 12 hacia el lado largo del conector, el que deja catorce filas y no cinco, vienen el 14, el 16 y el 18. Un cable plano de una hilera en esa columna resuelve todo.
- La alimentación sale del propio J10. El USB-C del módulo solo hace falta para grabar su firmware.
- **Mejor no tener las dos alimentaciones a la vez.** El módulo tiene protección, pero al grabar por USB-C conviene soltar el cable de 5 V o apagar la placa.
- TX y RX van cruzados. La línea va a 859372 baudios.
- Si algún día se pincha un segundo módulo SDRAM en J10, el ESP tiene que mudarse.

### El firmware del C6

Vive en su propio repositorio, [ESP32-for-FPGA](https://github.com/Papipapito/ESP32-for-FPGA); el mismo binario sirve para el MSXimus y para el MSXnano. La release trae el binario fusionado, `firmware_esp32c6_v3.8_merged.bin`, que se graba por el **USB-C del módulo**, sin Arduino y sin compilar nada. El de la v3.8 lleva de serie las autoridades de certificación con las que `MXUPDATE /N` valida el certificado de msx.barcelona ([capítulo 11](11-actualizar.md)):

- **Desde el navegador**, sin instalar nada: [esptool-js](https://espressif.github.io/esptool-js/), el flasheador web de Espressif, en Chrome o Edge. Conectar, elegir el fichero, dirección 0x0, Program.
- **Por línea de órdenes**, si ya se tiene esptool:

```bash
esptool --chip esp32c6 --port COMx write_flash 0x0 firmware_esp32c6_v3.8_merged.bin
```

No hay ruta de arrastrar y soltar como en una Raspberry Pi Pico: el ESP32 no tiene cargador de almacenamiento masivo en ROM. El flasheador web es lo más parecido.

Con el módulo cableado y con firmware, la pantalla enseña el logo MSX al encender y luego el estado: red, turbo, reloj. La red se configura desde el MSX con la tecla **W** del menú ([capítulo 07](07-wifi-file-hunter.md)).

Así queda montado dentro de la carcasa impresa: el módulo en su bahía con el USB-C accesible, y los cables al J10 de la placa, fijados con silicona para que no se muevan:

<p align="center"><img src="../img/carcasa/c6_bahia_cableado.jpg" alt="El ESP32-C6 en su bahía, cableado al J10 de la Console 60K y fijado con silicona" width="820"/></p>

## 4. La carcasa (opcional)

Hay una carcasa para imprimir en 3D con la forma de un Spectravideo SVI-728: la placa atornillada al suelo, el ESP32-C6 con su pantalla en una bahía con tapa, el ventilador en la trasera, HDMI y USB sacados atrás y dos USB-A al frontal. El proyecto de Bambu Studio, los STL, los ajustes de impresión y las notas de montaje están en [`carcasa/`](../../carcasa/README.md).

<p align="center"><img src="../img/carcasa/carcasa_trasera.jpg" alt="La trasera de la carcasa: ventilador, HDMI y USB" width="820"/></p>

## 5. Actualizar

Desde la V3.8 lo normal es actualizar **desde el propio MSX**, sin PC: `MXUPDATE /N` lo baja de internet y lo graba, y Ajustes → *Instalar actualización* graba el `MSXIMUS.UPD` de la SD. Está todo en el [capítulo 11](11-actualizar.md). La primera V3.8 hay que grabarla con el PC, como se cuenta arriba: es la que trae el puente que deja al MSX escribir en la flash.

Con el PC, un core nuevo se graba igual que la primera vez, solo el `.fs` en 0x000000, y apagar y encender. Un pack nuevo, solo el pack en 0x400000. Los ajustes guardados se conservan: el pack mide 512 KB justos y los seis bytes de configuración que van detrás, en 0x480000, no los toca el programador. En una placa recién grabada esos bytes están vacíos y el core arranca con los valores de fábrica, con el menú al arrancar activado; el primer Save & Restart los escribe. El `yrw801.bin` no cambia entre versiones.
