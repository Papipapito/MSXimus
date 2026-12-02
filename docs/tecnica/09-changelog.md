# 09. Changelog de la era v3

Versión a versión, qué cambió, qué dado se entregó y con qué hashes. Sale de los LEEME de cada entrega en `files/<fecha>/`, que quedan fuera de git, y de las notas de `mi_release/`. Las versiones publicadas en GitHub llevan tag; las intermedias son entregas internas probadas en placa.

Los hashes son md5, los ocho primeros dígitos salvo donde se indica. El "dado" es el número primo con que se sembró el place and route; el margen es el peor setup del informe de temporización.

**Estado de la línea (16/10/2026): cerrada en la v3.8.4.** La v3.8.4 está validada en placa (MoonBlaster Wave, MiG, Surrec y la parte 2 de «Dutch Moonsound Veterans HDD», los casos que habían enseñado los defectos de las 3.8.x) y es la última versión prevista del Console 60K; las 3.8.1 a 3.8.4 solo existen como actualización por red (`MXUPDATE /N`) y la release de GitHub se queda en la v3.8.0b4. Los motores (OPL4, OPLL, T80, V9968) siguen evolucionando en la línea MSXimus Z (Zynq), que es la referencia; cada arreglo que la Zynq valide se apuntará como candidato aquí, pero solo un fallo grave en placa reabriría la línea. El 138K sigue al día con el mismo código en su repositorio, sin build.

## v3.1 (26 de agosto de 2026, publicada, tag `v3.1.0`)

La versión que da nombre a la era: **el core reconstruido sin el SSRAM de la GW5AT-60B**, que Gowin retiró por un problema de silicio. Todas las memorias que vivían ahí pasaron a BSRAM o a registros, lo que obligó a rehacer por dentro el motor de ondas del OPL4, los registros del OPL3 y la caché PCM.

- Panel de estado en **F12** por el BL616 de la placa, con el MSX congelado debajo.
- Identificación como **turbo R**: registros del S1990 en E4-E7 y CHGCPU mueve el turbo. Sin R800.
- **Ratón MSX** desde un ratón USB con cable.
- Dos BIOS a elegir: la plana y la del navegador de la SD.
- El turbo pasa a **F11**.

| | |
|---|---|
| Core | `MSXimus_v3.1.fs` 2cbf1690, margen 0,607 ns. Respaldo 4655e7bf (0,473 ns), no publicado |
| Packs | bios-MSX 0d82f357, bios-Menu 28cb2a7b |
| BL616 | `bl616_v3.1.bin` af5a4f79 en 0x40000, con el de Sipeed 4dbe9bb1 en 0x0 |
| C6 | `firmware_esp32c6_unapi_merged.bin` 8acd1918, el mismo de la v2.1.2 |

## v3.2 (4 de septiembre de 2026, publicada, tag `v3.2`)

**El core no cambia**: es el mismo `.fs` de la v3.1. Cambia todo lo de encima.

- **Una sola BIOS**: el navegador es un ajuste, *Menú al arrancar*, guardado en la flash.
- **Descargas desde el menú**: tecla F, File-Hunter, ROMs y discos directos a la tarjeta.
- Logo MSX animado en la pantalla del C6.
- El firmware del C6 pasa a su propio repositorio, `ESP32-for-FPGA`, el mismo binario para el MSXimus y el MSXnano.

## v3.5a (5 de septiembre, interna)

Primera build del **plan 3.5**: la SD y los mappers.

- El controlador de la SD, arreglado de raíz: el token de estado de la escritura nunca se evaluaba y el host daba por escrito un sector que la tarjeta aún estaba programando. Ahora se lee el token y se espera el busy. Reloj de la tarjeta a 6,75 MHz (era 2,25). CRC16 de lectura comprobado, con reintento. CMD12 acotado.
- **Megaram de 4 MB** (era 2): el mapper de RAM se recorta a 2 MB y la megaram se queda con su hueco. ASCII16 recupera el bit 7 del registro; **NEO-8 y NEO-16** nuevos. Puerto 46h.
- Banco de 33.047 operaciones aleatorias contra la megaram de la v3.1 como oráculo.

Core: dado 3001, c3e350b0, margen 1,084 ns. Respaldo 3019. BSRAM al 118/118: desde aquí no queda ninguna.

## v3.5b (6 de septiembre, interna)

- **El menú pasa a ROM de 32 KB**: la segunda página va donde estaba el driver kanji, que desaparece del MSXimus. Ya no se descomprime en RAM.
- **SRAM de cartucho persistente** en la tarjeta: ficheros `.SRM` en `FHUNT`, guardado al siguiente arranque tras reset (bloque 5 del plan).

Core: dado 3041, 508f8330, margen 1,084 ns; respaldo 3083 (0,904 ns). Ocho dados en una noche para sacar dos buenos. Core y pack van en pareja: un core anterior con este pack no arranca el menú.

## v3.5c (6 de septiembre, interna)

- **La SD por puertos de E/S**: los registros del controlador en 47h-4Fh del dispositivo 48h, además de la ventana de memoria, que sigue igual. INIR en vez de LDIR.
- **Multibloque** CMD18 y CMD25 con un solo búfer: el core para el reloj de la tarjeta entre bloques.
- Driver de Nextor nuevo, común a 2.1.4 y 3, que sondea el core y usa lo que hay. Ninguna combinación de core y pack deja de arrancar desde aquí.

Core: dado 3169, eece0162, margen 0,481 ns; respaldo 3109 (0,419 ns). Velocidades en placa: 90, 104 y 112 KB/s por ventana, puertos y multibloque.

## v3.5d (6 y 7 de septiembre, interna)

- **Cronómetro de milisegundos** en el core, por el índice 25-27 de 4Eh: el menú medía la carga con el contador de la BIOS, que se para con las interrupciones inhibidas, y daba cifras imposibles.
- **Menú de pruebas** con la tecla T: velocidad de la SD por sus caminos, sonido, configuración.
- Todas las salidas del módulo de puertos de la SD pasan a registradas: la lógica combinacional colgada de IORQ_n y WR_n se llevó por delante tres campañas (0,171 ns, -1,55 ns, -0,791 ns).
- Una carrera metida al registrar la orden por ventana rompió la carga de ROMs en el dado 3257, que se retiró; el 3319 la lleva arreglada.

Core: dado 3319, de39e213, margen 1,309 ns, el mejor de la serie. Seis campañas y dieciocho dados en una noche: el mismo RTL dio desde 1,19 ns hasta -0,18 según el dado.

## v3.5e (8 de septiembre, pack de diagnóstico)

Solo el pack: la tecla T también desde el navegador, no solo en el logo. El core sigue el 3319.

## v3.5f (9 de septiembre, interna)

- **Game Master 2 emulado en el slot 1** (bloque 6): la ROM del cartucho y sus 8 KB de SRAM en la megaram, armado por el menú para los juegos Konami, guardado en `FHUNT\GM2.SRM` como la SRAM de cartucho. Ajustes: *Slot 1* con tres estados.
- Los packs del MSXimus pasan a **512 KB justos, sin la cola de configuración**: grabar un pack ya no pisa los ajustes.
- Se cierra la "pantalla negra" de Metal Gear 2: era la ROM [9692], cuyo arranque comprueba si hay MSX-DOS, no el core.

Core: dado 3461, e140f8da, margen 1,299 ns; respaldo 3457 (0,627 ns).

## v3.5g y v3.5h (9 de septiembre, packs)

- Corregido el "Enviando GET..." colgado de File-Hunter: una rutina de CRC había ido a parar a la página 1, que durante la sesión de red es la ROM del ESP (regresión de la 3.5b).
- **Tecla G** en la pantalla de lanzar: Game Master 2 On/Off por lanzamiento, para los juegos que usan el mapper Konami-SCC sin ser de Konami. Fuera la línea de velocidad de carga.

## v3.6 (9 de septiembre, interna)

- **DMA de lectura de la SD a la RAM**: el core vacía el búfer de sector sin pasar por el Z80, congelando la CPU con el bus en reposo y escribiendo por el camino del streamer de la flash. De 112 a **640 KB/s**. Guarda del refresco de la SDRAM: el refresco autónomo solo en las ventanas de espera de la tarjeta.
- El menú carga las ROMs por DMA, cluster a cluster.
- El puerto 2Fh dice 3.6.

Core: dado 3529, 29ffd767, margen 0,726 ns; respaldo 3527 (0,148 ns, solo respaldo). Commits ec9893d y bc0e3d0 en MSX_up_v3, e446e65 en la BIOS.

## v3.6b (9 de septiembre, pack)

El análisis del mapper de una ROM sin etiqueta pasa de leer sector a sector por la ventana a una DMA de 256 KB a la megaram y un escaneo con CPIR desde ahí: de siete segundos a dos. Commit 152693e en la BIOS.

## v3.6c (9 de septiembre, interna, validada en placa)

- **DMA en modo lógico**: el destino puede ser una dirección del Z80 que el core traduce con los registros del mapper, que para el Z80 son de solo escritura. Es lo que necesitaba el driver de Nextor.
- **Contadores de patrones de mapper** en la propia DMA: el análisis de una ROM sin etiqueta pasa a coste cero.
- **El driver de Nextor lee por DMA** cuando el búfer está en RAM del mapper: el arranque de DOS y la carga de programas se notan.
- Firma 'M' en el índice 31 de 4Eh.

Core: dado 3533, 1d3ab9ee, margen 0,913 ns; respaldo 3541 (0,039 ns, en el término del refresco, solo respaldo). Commits e5f1a54 en MSX_up_v3, 9aff42a en la BIOS. Validado en placa el 9 de septiembre: DMA a 640 KB/s, DOS arranca mucho más rápido, los discos cargan bien con Nextor 2.1.4 y con Nextor 3, Manbow 2 y Metal Gear 2 con Game Master 2 funcionan.

## v3.6d (9 de septiembre; retirada el 14)

`cpu_run`, el término de seis señales que gobierna el refresco de la SDRAM, pasó a registrado antes de entrar al controlador de memoria: era el peor camino de temporización en los tres dados de la v3.6c (commit 74f95de). **Retirada**: el primer dado que la llevó, el 3557, pasa el gate con 1,17 ns y se queda en negro al arrancar; el 3593, mismo RTL sin este registro, arranca. Un dado de cada, así que no es una prueba cerrada, pero el registro no tenía más función que ganar margen y el margen sin él (0,9 ns) ya cumple. El porqué queda abierto: sobre el papel el registro solo retrasa un ciclo de 54 MHz la puerta del refresco autónomo, y ninguno de los seis términos (reset, streamer de la flash, ESP, F12, DMA) explica que la SDRAM no arranque. Ya pasó algo parecido en la v3.5d al registrar la orden por ventana (dado 3257). Revertida en el commit de cierre de la v3.6e.

## v3.6e (14 de septiembre, interna)

Dos errores del core que salieron a la luz portándolo a la Zynq (`fpga/zynq/`, repo privado `MSXimus_zynq`), donde el buzón de depuración permite inyectar mandos y ratón y leer la telemetría sin hardware. Los dos están en `top.v` y afectan igual a la Console 60K; entran en la siguiente campaña.

- **La cruceta de los mandos, mal cableada desde la v3.1**: `assign joystick0/1` tenía dos errores a la vez. El eje vertical estaba al revés de como lo consume `joy0_msx` (el byte que ve el PSG): ponía arriba en el bit 0 y abajo en el 1, y el consumidor lee arriba en el 3 y abajo en el 2. Y el eje horizontal se tomaba de los bits 10 y 11 de la palabra del BL616, que son los **hombros L y R**, no la cruceta: en el formato del firmware (`usb_gamepad.cpp:337` con `hidparser.cpp`: right/left/down/up en los bits 0-3 del byte HID, subidos a 7/6/5/4) izquierda y derecha son los bits **6 y 7**. En la Console 60K el resultado era: arriba daba derecha, abajo daba izquierda, izquierda y derecha no hacían nada y los hombros movían arriba y abajo. El primer error salió en la Zynq; el segundo, al revisar ese arreglo contra el firmware: el companion de la Zynq (`hid_pad.c`) había copiado del comentario de `top.v` la misma idea equivocada de que la cruceta iba en 10/11, así que allí el arreglo a medias parecía completo. Ahora `top.v` lee 4/5/6/7 y `hid_pad.c` emite ese mismo formato, con los hombros en 10/11. Los botones A/B y el autodisparo no cambian.
- **El ratón perdía el movimiento**: la relectura del registro 15 del PSG devolvía FFh (solo el 14 estaba implementado en la multiplexación de `cpu_din`; el `O_DA` del YM2149 sigue sin conectar). La interrupción de la BIOS lee, modifica y escribe ese registro dos veces por frame para los gatillos de `ON STRIG` (puerto 1 `AND AFh OR 03h`, puerto 2 `AND DFh OR 4Ch`): con FFh de partida escribía AFh y luego DFh, es decir, el pin 8 del puerto 2 subía y bajaba a 60 Hz, y cada pulso hacía que `msx_mouse` capturase y vaciase su acumulador en un ciclo fantasma que nadie leía. `PAD(17)`/`PAD(18)` devolvían 0 salvo con programas que leen cada frame (INDEV lo disimulaba). Ahora el registro 15 se relee (`psgPB`) y las escrituras quedan en CFh/8Fh, con el pin 8 quieto.
- `msx_mouse` gana dos salidas de diagnóstico (`dbg_cur_x`, `dbg_rel_x`) que en la 60K quedan sin conectar.

Commits 39289a2 y 816937c en MSX_up_v3 (rama V3.5). El ratón y la cruceta se validaron en la Zynq desde BASIC: `STICK(1)` 1/5/7/3 para arriba/abajo/izquierda/derecha, `STRIG(1)`/`STRIG(3)` con A/B, `PAD(17)` = 20 para un delta de 80 (sensibilidad ÷4). Queda confirmar el sentido del ratón (`NEGAR_DELTA`) con un programa real.

Core: **dado 3593**, b823b1d3, margen 1,129 ns; holds solo la DDR3 y el anillo del ventilador. Es el RTL de la v3.6c más los dos arreglos de arriba, **sin la v3.6d**. Es el primer core de la 60K con el que se puede probar un mando.

La noche de campañas que lo produjo, para que conste lo que cuesta un dado al 98 % de CLS: siete dados en tres campañas (v36e 3547/3557/3559, v36f 3571/3581, v36g 3583/3593). Cuatro no rutaron (PR0004, entre 84 y 425 redes), uno falló el gate (3571, -0,34 ns en el T80), y de los dos que pasaron, el 3557 (con la v3.6d) se queda en negro y el 3593 (sin ella) arranca. Sin respaldo.

Un apunte que sale de la misma revisión, sin arreglar: los registros 0 a 13 del PSG tampoco se releen (devuelven FFh; `O_DA` del YM2149 está sin conectar, aunque el modelo sí los sirve). Ningún juego probado lo ha echado en falta, pero un reproductor que haga `RDPSG 7` para tocar el mezclador se encontraría todo silenciado.

**Un error del V9968, encontrado la misma noche y sin arreglar: el marcador de Xevious Fardraut Saga sale en blanco.** El juego (Namco 1989, 256 KB, `[GoodMSX] [2489]`) arranca, y el logo, la intro, la demostración y las escenas se dibujan bien; pero en partida la banda del marcador, arriba, sale blanca con puntos de colores en vez del `TOP / HI SCORE / AREA / LEFT` que muestra openMSX. El campo de juego, los sprites y el scroll van bien. Pasa igual en la Console 60K y en la Zynq, luego es del VDP compartido y no de ninguno de los dos portes. En la Zynq se volcó la VRAM durante la partida: la línea 0 de la página 0 tiene gráficos reales, y la zona de las líneas 212 a 255 (`6A00h`-`7FFFh`, fuera de la ventana visible) está entera a `FFh`, que en SCREEN 5 es blanco. Es decir, el VDP está mostrando arriba una zona de VRAM que nadie ha escrito. El juego usa el truco clásico de mover el desplazamiento vertical (R#23) a media pantalla con la interrupción de línea (R#19) para que el marcador quede quieto mientras el campo hace scroll, y los dos registros existen en `vdp_cpu_interface.v`, así que es un detalle de comportamiento y no una función que falte. Quedan dos mecanismos por separar: o el marcador vive en otra zona y a media pantalla se aplica el desplazamiento equivocado, o el juego sí lo dibuja en las líneas 212-255 y el V9968 pierde las escrituras por encima de la línea 211. Lo primero que hay que hacer es mirar en openMSX dónde escribe el juego el marcador y qué valor toma R#23 al principio del cuadro. Herramientas de la Zynq para seguirlo: `tools/vram.tcl` vuelca la VRAM cruda desde la DDR y `tools/vramfill.tcl` la rellena. Sin probar en el MSXnano, que lleva el VDP clásico.

## v3.6f (16 de septiembre, interna)

**Mandos por los USB-A.** Hasta aquí los dos USB-A solo servían teclado y ratón ("gamepads USB-A = pieza futura", decía `top.v`) y el único camino para un mando era el host USB del BL616, que vive en el USB-C OTG y necesita un hub o adaptador OTG con alimentación en el puerto donde va el cargador. Se descubrió el 16 de septiembre con el panel de F12 diciendo `USB: nada` y el mando en un USB-A. `usb_hid_host` ya sacaba `game_snes`, y en el mismo formato SNES de doce bits que la palabra del BL616: se OR-ea con el mando 1 del MCU, gateado por "hay mando en ese puerto" y sincronizado a 54 MHz. Cualquier mando en un USB-A cae en el puerto 1 del MSX. Commit 9a80f4d.

Límite: el host del fabric es HID puro con el informe de los mandos genéricos (ejes a 00/7F/FF). Un mando XInput (Xbox y los receptores 2,4 GHz que se presentan como Xbox 360, como el del Lenovo C01) no se ve por USB-A; con el firmware del BL616 y un hub en el OTG sí se enumeraba, pero la lectura de interrupción fallaba (`XBOX client #0: submit failed`), y Albert decidió no seguir por ahí: el BL616 se queda sin mandos, con su firmware congelado en el commit 3e67939 (el del panel con las filas de diagnóstico), y los mandos del MSXimus son HID por USB-A.

Del firmware del BL616, ya que se tocó: el `bl616_v3.1.bin` publicado el 26 de agosto se compiló sin `usbh_initialize()`, la pila USB host, que se fue por delante al quitar los montajes de FatFs; ningún mando pudo funcionar nunca con esa release. Repuesta en 0219b25, y de paso la cruceta como hat switch y el recorte de ejes de más de 8 bits, portados de FPGA-Companion (7146b7c). Repositorio privado de respaldo `MSXimus-firmware-bl616`.

Core: dado 3623, 2667d28b, margen 0,756 ns (clk_86, dentro del shim del V9968); holds solo la DDR3. Campaña v36h, cuatro dados: 3613 y 3607 fuera de gate (-0,05 y -1,87 ns en el motor del OPL4), 3617 con una red sin rutar. Sin respaldo. En la semana, once dados para tres útiles: al 98 % de CLS la campaña de tres ya no basta, y la de cuatro tampoco sobra.

## v3.8.4 (15 de octubre, publicada en msx.barcelona; release de GitHub el 10 de noviembre, con los packs de Nextor 3.0 final): DAMP, pseudo-reverb y el ruido de «Dutch Moonsound Veterans»

Core: **dado 5471** (campaña `v384`: 5437 fuera por setup, −0,002 ns; 5443 sin rutar, 113 redes; 5441 y 5449 pasan el gate pero con +0,060 y +0,311 ns de peor setup), peor setup +0,823 ns, CLS 98 %, holds todos positivos (mínimo +0,047 ns). `files/20261015/MSXimus_v3.8.4.fs` (2a3ed287102a) y `_jtag.bin` (21b340d74e51); packs y ondas, los de la 3.8.0b4. Publicada el mismo día en msx.barcelona (`MXUPDATE /N`), sin release en GitHub; en la web quedan la 3.8.4 y la 3.8.3. Sin probar en placa: lo primero, «Dutch Moonsound Veterans HDD» parte 2 (ESPACIO en los créditos: el fundido sin ruido), MoonBlaster Wave con cortes de nota (DAMP) y Surrec (la cola de reverb de DANCE).

El motor wave de la Zynq Z1.2.8 y Z1.2.9 (validadas en placa el 15 de octubre: la Z1.2.9 con la demo que fallaba), traído por fichero: `YMF278B.sv` y `YMF278B_pkg.sv` son los de la rama `zynq` en `b7b2ccb`; `ymf278b_gowin.v` se regenera aquí con `convert.sh` y solo difiere del de la Zynq en la línea «fpga/build.tcl» de la cabecera; `opl4fm.v` lleva el mismo cambio del shadow. El detalle de cada medida, en el changelog de la Zynq (entradas Z1.2.8 y Z1.2.9).

- **DAMP y pseudo-reverb como el chip** (antes no existían: el bit 6 del 68h+slot ni se leía y `OP1_PREVERB` se capturaba sin uso). Canon openMSX `compute_decay_rate`: con DAMP la tasa de D1R/D2R/RR es 48 hasta −12 dB y 63 por debajo, ignorando RC y OCT (−12 / −48 / −96 dB a 5,8 / 8,0 / 10,9 ms del KEY OFF, lo que dice el manual); con PRVB (bit 3 del 38h+slot) la tasa interna pasa a 20 desde −18 dB. Nunca en el ataque; KON sobre RELEASE conserva AR. El bit DAMP llega a OP4 por un octavo paso del barrido de la BSRAM `rt_mem`, sin RAM nueva; el staging de ese paso se borra al confirmar para que un barrido incompleto (la CPU releyendo registros de slot) deje DAMP=0 y no el del vecino. Los cortes de nota de MoonBlaster Wave callan en 11 ms (antes a la tasa RR) y las colas de reverb de Surrec caen a su tasa (5 dB de más antes).
- **El ruido de 2,7 s al cargar canciones en «Dutch Moonsound Veterans HDD»** (parte 2, ESPACIO): la suma nivel + TL + trémolo de `LevelAddTLALFO` era de 11 bits y envolvía: un slot ocioso (3FFh) con TL=7Fh (3FFh desde la 3.8.2) y trémolo ≥ 2 daba ~0 dB y sonaba a plena escala con el último dato del latch de memoria. Lo dispara el fundido `_MBFADE` de MoonBlaster Wave (TL=FFh a los ociosos cada 83 ms) con un slot ocioso que conserva AM=1. Ahora la suma es de 12 bits y satura a silencio, como openMSX. Solo cambia el resultado con TL=7Fh y nivel + trémolo por encima del tope. **Afectaba a la 3.8.2 y la 3.8.3.**
- **Modo de acceso a memoria (02h bit 0)** como el manual del YMF278B («all the channels can not generate the sound in this mode»): mientras está a 1 la salida PCM vale 0 (dos muestras de retención al soltar), con envolventes y fases corriendo. Antes quedaba un continuo de ~1700 con chasquido al entrar y al salir.
- **Lecturas por 7Fh que robaban el puerto de las RAM de FNUM y LFO**: la dirección de lectura de REG_FNUM0/1 y REG_LFO era la de la CPU aunque el registro leído no fuese suyo, y el motor cargaba OCT/FNUM/PRVB/LFO de otro slot (la fase de la nota saltaba). MoonBlaster Wave relee 68h-7Fh sin parar mientras suena: cambiaba el 75 % de las muestras. Ahora cada RAM solo cede el puerto si el registro es suyo (`REG_RD & REG_*_SEL`).
- **El reset del LFO (68h+slot bit 5) caía en el slot k+6**: salía del PAN leído con la dirección de OP6. Ahora el octavo paso del barrido lo lee en su slot y el DAMP baja a OP4 por tres FF.
- **DL a 3 dB por paso**: DECAY1→DECAY2 comparaba `EVOL[9:6] == DL` (6 dB por paso, y un DL escrito por debajo del nivel actual no se cumplía nunca); ahora `EVOL[9:5] >= {&DL,DL}`, el `dl_tab` de openMSX/libvgm.
- **NEW2 se apaga** al escribir 105h con el bit 1 a 0 (antes solo lo borraba el reset).
- **Shadow de lectura del FM** (`fpga/src/opl4fm.v`): elegía el banco por el puerto de datos (C5h → banco 0, C7h → banco 1); ahora sigue al latch de dirección único (C4h/C6h), como el chip y como el `host_if` del core, que ya iba bien.
- **Bancos** (WSL, Icarus y Verilator), los de la Zynq en `tools/opl4wave_sim` y `tools/opl3_sim`: `run_damp.sh` (12 fases: −12/−48/−96 dB a 5,84/8,02/10,92 ms, PRVB a tasa 20, el ataque no lo ve), `run_amwrap.sh` (el ruido de la demo: slot ocioso con TL=7Fh y AM), `run_memmode.sh`, `run_rdnoise.sh` y `run_rdmux.sh` (relecturas por 7Fh), `run_lforst.sh` (reset del LFO en los 24 slots), `run_env.sh` con las fases 3-6 (DL), `run_sim.sh` con la sección 1b (NEW2 se apaga) y `run_shadow.sh` (el shadow del FM, 12 comprobaciones). Los quince bancos en verde con el motor nuevo; los que ganan fases fallan con el de la 3.8.3.

## v3.8.3 (14 de octubre, publicada en msx.barcelona): el motor wave del OPL4 como el chip

Core: **dado 5413** (campaña `v383`: 5407 y 5431 fuera por setup, −0,99 y −0,48 ns; 5417 y 5419 pasan el gate pero con +0,012 y +0,254 ns de peor setup), peor setup +0,544 ns (`clk_86`, la sc-cache del shim del V9968), CLS 98 %, holds todos positivos (mínimo +0,133 ns, en la DDR3). `files/20261014/MSXimus_v3.8.3.fs` (4553ffe472cd) y `_jtag.bin` (59f72cf0ecd8); packs y ondas, los de la 3.8.0b4. Publicada el mismo día en msx.barcelona (`MXUPDATE /N`), sin release en GitHub; en la web quedan la 3.8.3 y la 3.8.2. Sin probar en placa: lo primero, reset, MiG (música y fundido) y Surrec (DANCE); el wave suena 3 dB más bajo por canal que en la 3.8.2. El 138K lleva el mismo porte en su rama `V3.8` (`f95cbac`), sin síntesis.

Los cuatro arreglos del motor wave que la Zynq midió el 13 de octubre contra openMSX y publicó como su Z1.2.7 (`dcc99e3` (margen), `9bf3636` (TL), `7e5ad14` (envolvente), `3d9c583` (pan) y `8474a6d` (silencio) de la rama `zynq`, hoy en `f6ad042`; el detalle de cada medida, en su changelog), traídos a la V3.8 por fichero. `YMF278B.sv` y `YMF278B_pkg.sv` son los de la Zynq (el contenido, idéntico antes del cambio en los tres árboles; se comprobó con `diff` contra `dcc99e3^`); `ymf278b_gowin.v` se regenera aquí con `convert.sh` y solo difiere del de la Zynq en la línea «fpga/build.tcl» de la cabecera. **Falta la prueba en placa**. El wave suena **3 dB más bajo por canal** que en la 3.8.2.

- **El síntoma**: *Moonsound Music Collection 1* (MiG) sonaba distorsionada y con un zumbido agudo en los fundidos; *Musix Dizk 3* (Surrec) hacía un vaivén de volumen («se va lejos y vuelve más fuerte»). Cuatro defectos del motor `fpga/opl4wave/YMF278B.sv`, uno por commit en la Zynq para poder bisecar, y un quinto commit de revisión (el silencio).
- **Margen de 24 canales** (`dcc99e3`): el motor sumaba los 24 slots a plena escala de 16 bits en un acumulador de 18 y recortaba a 16. En MiG entera (77,7-176 s) salía recortado el 17-21 % de las muestras y 326 sumas desbordaban los 18 bits con cambio de signo (chasquidos); el top (>>1 y rodilla del limitador) no intervenía. Ahora cada slot baja 15 dB antes de acumular, como el chip real y libvgm (`Atten15`: `(muestra · 0x5A82) >> 17`), el acumulador es de 19 bits (24 · 5793 = 139 k no cabe en 18) y el recorte a 16 bits (`TrimWave19`) solo salta en el pico (el de toda la canción queda a −1 dBFS en la Zynq).
- **TL con LD=0** (`9bf3636`): el motor interpolaba el TL en sentido contrario, se iba al extremo y se quedaba oscilando 0 / −48 dB cada 3 muestras tras cada escritura (modulación en anillo a 14,7 kHz; MiG escribe el TL con LD=0 1611 veces, cientos por segundo en el fundido `_MBFADE`). La energía de 12-17 kHz del fundido era el 32,9 % (0,37 % en openMSX) y baja al 1,8 %. Con el sentido y las constantes de openMSX (un paso de TL cada 27 muestras al atenuar y cada 13,5 al subir). TL = 7Fh silencia del todo.
- **Envolvente** (`7e5ad14`): sin recorte de OCT+RC a [0,15], una octava negativa con tasa baja (D2R = 1, OCT = −4) daba tasa 63 y el pad grave moría en ~4 ms; cada paso de envolvente se aplicaba dos veces (`SCNT[18:1]`); el índice del incremento salía de bits fijos del contador (ráfagas de hasta 93 ms); y el ataque no llevaba el `>>4` del chip (era instantáneo). Es el vaivén de Surrec: en el tramo DANCE la desviación del nivel por 0,1 s frente a openMSX baja de 7,38 dB a 0,22 dB en el RTL de la Zynq.
- **Pan a −3 dB por paso** (`3d9c583`): la ley atenuaba 12 dB por paso (`WAVE >>> 2·PAN`: pan 3 → 1/64) y el chip baja 3 dB (`pan_left`/`pan_right` de openMSX: ×0,75 / 0,5 / 0,375 / 0,25 / 0,1875 / 0,125, y mudo en 7 y 8 por la izquierda y 8 y 9 por la derecha). Se reutiliza `MixCalc`.
- **Silencio de verdad** (`8474a6d`): `VolCalc` dejaba −1 en las muestras negativas con nivel ≥ 3C0h (desplazamiento aritmético): los 23 slots ociosos, un slot con TL = 7Fh y la cola de la release sumaban un continuo de hasta −23 LSB que, tras `Atten15` y el ×2 del top, sonaba 12 dB más alto que antes (la cola de un fundido se quedaba en −64 dBFS). Como libvgm, ahora devuelve 0 por debajo de −60 dB; y al llegar el TL interpolado a su destino la fracción se pone a 0 (quedaban hasta 0,75 pasos = 0,28 dB).
- **El top** (`fpga/top.v`): `o4gain` sube el wave ×2,0 (`e <<< 1`, en 19 bits) en lugar del `>>1`: cada slot queda a 0,354 de su escala (24 canales a −15 dB en el motor), el nivel de openMSX y los 23/64 de MoonTANG, **−3 dB por canal frente a la 3.8.2** (que lo dejaba a 0,5); con ×2,8125 se conservaba ese nivel por slot, pero MiG caía el 5-7 % de las muestras en la rodilla del limitador y con ×2,0 solo el 1-2 %. El ×2 va **después** del registro `mi_o4p*` (el camino 54 → 27 MHz va con 18,52 ns de presupuesto): el registro recibe el wave tal cual y `mx_o4p* = mixk(o4gain(mi_o4p*[15:0]), …)`, así que el desplazamiento no mete lógica antes del DSP de `mixk`; el mono es `(L+R)/2` y también pasa por `o4gain`. `opl4pcm_term*` desaparece; la rama sin `ENABLE_MIXER` usa `o4gain` directo; `o4mix_*` y `snd_o4_*` pasan de 17 a 19 bits (FM ±32767 + wave ×2 ±65536 = ±98303 cabe) y la suma con `gmul` lleva la extensión de signo de 4 bits (cabe en 23). El mezclador del #44 sigue actuando detrás.
- **Bancos** (WSL, Icarus), con el motor nuevo: `run_sim.sh` (las dos pasadas, C7h y C5h) paso 5 max = 5702 y min = −5703 (antes 32258 / −32281; 5702 = (32258 · 23170) >> 17) y paso 6 (tras KEY-OFF) max = 0 y min = −84 con límite 200 (antes −30; la release ya no va al doble de velocidad). `run_tl.sh`: fundido 0 → 24 en 14,76 ms sin ninguna subida intermedia (nivel final ×0,374), subida 24 → 0 en 7,49 ms hasta 1,000 del nivel de TL = 0, TL = 7Fh con 0 / 0. `run_env.sh`: `EffRateCalc` 8192 combinaciones y `EnvStep`/`EnvInc` 2.097.152 pares, 0 fallos; la nota OCT = −4 / RC = 0 / D2R = 1 sigue en 5703 a los 30 ms; el ataque con AR = 9 llega al nivel pleno a los 23,64 ms. `run_pan.sh`: pan 3 L/R = 0,3752 (0,0165 con el motor de antes), pan 13 R/L = 0,3752 y el canal sin atenuar igual que con pan 0. `tb_regrd.sv` 288 / 0 y `run_slotrd.sh` (tres semillas, 4.255 lecturas, 0 distintas, /WAIT 343 ns de mínimo y 370 de media). `run_pitch.sh` (A-E) contra los volcados que da el `ymf278b_gowin.v` de antes: mismo periodo (cruces idénticos), correlación 0,99999 con los de antes × 0,1768 y diferencia máxima del 1,03 % del pico, solo por la envolvente. Control negativo: `run_tl.sh`, `run_env.sh` y `run_pan.sh` fallan contra el motor de antes (7 errores, 1.051.956 y L/R = 0,0165). La cadena del top (`o4gain` + `mixk` + suma de 19 bits + `gmul` + `sat16k`, extraída de este `top.v`, en estéreo y en mono) da lo mismo que un modelo Python en 6.500 vectores con extremos (|`o4mix`| máximo 98.304, |`snd_g`| máximo 2.195.448).
- **Bancos nuevos** en `tools/opl4wave_sim`, los de la Zynq (documentados en `08-simulacion.md`): `run_tl.sh` (`tb_tl.v`), `run_env.sh` (`tb_envfn.v`, `tb_env.v`) y un `run_pan.sh` que ya no solo vuelca: comprueba la polaridad y la ley (`tb_yrw801.v` vuelca también el canal R con `+dumpr`).
- **Área** (`medir_area.ps1 -Nombre v383`, síntesis sola, 553 s; referencia, la síntesis del 13/10 `opl4canon_new`, sin el NEW2 por C5h de la 3.8.2 final): LUT 38.943 → 39.072 (+129), FF 35.551 → 35.554, ALU 5.595 → 5.617, BSRAM 105 sin cambio; `uopl4pcm` 4.623 → 4.682 LUT (+59) y ALU 396 → 411; el propio del top 3.642 → 3.688 LUT. Multiplicadores: `uopl4pcm` pasa de 1 MULTALU27X18 y 1 MULT12X12 a 2 MULTALU27X18 (el de `Atten15`, 16 × 17 bits); en el chip 18 → 19 MULTALU27X18 y 14 → 13 MULT12X12; los del top (`mixk`) no cambian. `Atten15(VolCalc(…))` encadena dos multiplicadores en la misma etapa del motor: si la campaña no cierra a 37,5 MHz, hay una variante equivalente (±24 LSB) con un solo multiplicador por canal a la salida (informe de la revisión de la Zynq).
- **Core v3.8.3** (`FPGA_PATCH = 3`: Ajustes y MXUPDATE dirán 3.8.3): dado 5413, arriba.
- Pendiente, igual que en la Zynq: el frenado del motor en los pasajes densos (con 22 ciclos de latencia de memoria baja a 42 kHz; hay que medir la latencia real), la interpolación entre muestras (la energía de 12-17 kHz es 0,62 % frente a 0,17 % en openMSX), DL a 6 dB por paso en vez de 3, los nibbles de 12 bits cruzados y PRVB y DAMP sin implementar.

## v3.8.2 (13 de octubre, publicada en msx.barcelona): el OPL4 en canon

Core: **dado 5393** (campaña `v382`: 5351 y 5387 fuera por setup, −2,2 y −0,12 ns; 5381 y 5399 sin rutar, 519 y 121 redes), peor setup +0,965 ns (`clk_86`, en el motor de comandos del V9968), CLS 98 %, holds solo en la DDR3. `files/20261013/MSXimus_v3.8.2.fs` (0da50d27957f) y `_jtag.bin` (32db162c8c9a); packs y ondas, los de la 3.8.0b4. Publicada el mismo día en msx.barcelona (`MXUPDATE /N`), sin release en GitHub; en la web quedan la 3.8.2 y la 3.8.1. Sin probar en placa. Los arreglos de nivel del motor wave que se están midiendo en la Zynq (margen de 24 canales, TL con LD=0, envolvente, pan) **no** van en esta: serán la 3.8.3.

Los cambios del OPL4 que la Zynq estrenó el 13 de octubre en su Z1.2.5 (commits `6bce008` y `6795e16` de su rama `zynq`) y en su Z1.2.6 (`0b35da6`), traídos a la V3.8 (primero por la rama `opl4-canon`, fusionada por fast-forward y borrada). **Falta la campaña de dados y la prueba en placa**: de momento solo hay simulación y síntesis sola.

- **F8 = 1Bh tras el reset** (`fpga/opl4wave/YMF278B.sv`; `ymf278b_gowin.v` regenerado con `convert.sh`, una línea; `fpga/src/opl4_pcm.v`). El YMF278B real y openMSX arrancan con el FM a -9 dB por lado (F8 = 1Bh) y aquí arrancaba en 00h: en el motor RST_N e IC_N van a la misma señal y la rama asíncrona ponía `MIXFM` a 0, así que el FM del software que nunca escribe F8 sonaba 8,5 dB más alto que en el chip. `opl4_pcm.v` arranca `mix_fm` en 1Bh con un `initial` (aquí no tenía ninguno).
- **Vibrato y trémolo del FM en canon** (`fpga/opl3/vibrato.sv`, `calc_phase_inc.sv`, `envelope_generator.sv`; canon Nuked-OPL3 / YMF262). Arregla los tres fallos que la entrada de MoonTANG de más abajo dejaba «pendiente de decisión»: el LFO avanza una vez por muestra (6,05 Hz y no 217,7), el desplazamiento lleva signo y se suma al fnum antes del bloque y del multiplicador, y el bit AM viaja por el pipeline con el resto de campos del operador. Misma latencia; `pre_mult` gana un bit.
- **Prueba 4 de `build_timer.sh`**, antes → después: vibrato ±0,63 c a 217,7 Hz con el tono medio en +1,31 c → ±12,22 c a 6,046 Hz y +0,15 c (canon ±12 c a 6,05 Hz); con DVB = 0, ±6,34 c (canon ±6); trémolo 0,02 dB → 4,91 dB a 3,73 Hz (canon 4,9 dB), y 1,14 dB con DAM = 0 (canon 1,1). Los 8,4 millones de comprobaciones contra el modelo de Nuked se hicieron en la Zynq.
- **Regresión** en este árbol: `build_timer.sh` entero, `run_timer_stop.sh` (9 de 9), `run_sim.sh`, `run_slotrd.sh` (tres semillas) y `tb_regrd.sv` en verde; con un banco de usar y tirar, F8 lee 00h antes y 1Bh después con RST_N e IC_N juntos. Los ficheros son los de la Zynq (`ymf278b_gowin.v` sin su cabecera BSD-3, que el `postproc.py` de aquí aún no añadía; ahora sí, más abajo).
- **Área** (`medir_area.ps1`, síntesis sola): LUT 38.934 → 38.943, FF 35.556 → 35.551, BSRAM 105 sin cambio; `uopl4fm` 4.394 → 4.378 LUT. El sumador nuevo de la etapa p0 de `calc_phase_inc.sv` no se ve en área; su timing solo lo dirá una campaña.
- **NEW2 también con el dato por C5h** (`fpga/opl4wave/YMF278B.sv`; `ymf278b_gowin.v` regenerado con `convert.sh`; el comentario del bloque «BUS MSX → MOTOR» de `fpga/src/opl4_pcm.v`). Es la Z1.2.6 de la Zynq (`0b35da6`). *El síntoma*: *Moonsound Music Collection 1* (MiG) y *Musix Dizk 3* (Surrec), dos discos holandeses de 1997-98, llegan al menú sin error y no suenan (en la Zynq y en MoonTANG; en openMSX sí; VGMPlay y MoonBlaster Wave 1.17 sí suenan). *La causa*: su *MoonBlaster for MoonSound Wave BASIC driver* de Moonsoft (`WAVEDRVR.BIN` v1.00 y v1.04) activa el OPL4 con `OUT C6h,05h` + `OUT C5h,03h`, como recomienda el documento técnico del OPL4 («0C7h is a mirror of the FM data register but use of 0C5h is preferred»: el chip tiene un solo latch de dirección FM), y el motor heredado de srg320 solo ponía NEW2 con el dato por C7h (`A = 3`) y borraba el latch con cualquier escritura. Con NEW2 a 0 ignora todo 7Eh/7Fh (registros, kit y notas) sin dar error; VGMPlay y MBWave escriben el dato por C7h, por eso suenan. *El arreglo*: `3'h0` borra el latch (dirección del banco 0), `3'h1, 3'h3` aceptan el dato (C5h o C7h) y las escrituras wave ya no lo borran. NEW2 solo se borra con el reset, así que si antes se ejecutó VGMPlay o MBWave el disco sí suena: hay que probar tras un reset.
- **Comprobación en placa** (pendiente), tras un reset y sin haber ejecutado antes nada de MoonSound, en BASIC: `OUT &HC6,5:OUT &HC5,3:OUT &H7E,2:PRINT HEX$(INP(&H7F))` da 0 con el motor de antes y 20 con el nuevo (y en un MoonSound real). Quedan dos matices menores sin tocar: NEW2 no se apaga al escribir 105h con el bit 1 a 0 (el chip sí), y el *shadow* de lectura de `opl4fm.v` guarda el dato de C5h en el banco 0.
- **Pruebas del NEW2** (WSL): `tb_opl4pcm.v` gana la variante `-DNEW2_POR_C5` y `run_sim.sh` pasa las dos (el dato por C7h y por C5h), «TODOS LOS TESTS PASAN» en las dos. Control negativo: la pasada C5h contra el `ymf278b_gowin.v` de antes lee ID 00h (`FAIL eg02 (device ID): leido 00, esperado 20`) y PCM 0, 6 errores. El `ymf278b_gowin.v` nuevo difiere del de antes solo en la cabecera y en las líneas del `case` de NEW2, y es byte a byte el de la Zynq salvo el «fpga/build.tcl» de la cabecera. `run_slotrd.sh` (tres semillas, 4.255 lecturas, 0 distintas), `run_timer_stop.sh` (9 de 9) y la prueba 4 de `build_timer.sh` (vibrato y trémolo «dentro del canon») siguen en verde.
- **Lo que estrena además este core**: los dos arreglos de MoonTANG del 05/10 (el timer del OPL3 parado en el ciclo crítico y el `done_d1` de `opl4_pcm.v`; hasta ahora solo estaban en las fuentes de la V3.8, y el core 3.8.1 es anterior) y la cabecera BSD-3 de srg320/MAME en el `ymf278b_gowin.v` generado (`postproc.py` la escribe en cada regeneración; `UPSTREAM.md` gana las filas del motor PCM, del core OPL3, de `afifo.v` y de mangOPL4).
- **Core v3.8.2** (`FPGA_PATCH = 2`: Ajustes y MXUPDATE dirán 3.8.2). Sin dado, sin `.fs` y sin publicar.

## OPL3 y OPL4: dos arreglos de MoonTANG (5 de octubre; en la rama `V3.8`, sin core nuevo)

Dos defectos del bloque OPL4 que MoonTANG comparte con el MSXimus, encontrados allí en simulación al revisar mangOPL4 (ninguno visto en placa) y traídos el mismo día a la Zynq, al 60K y al 138K. Los ficheros quedan iguales que en MoonTANG salvo las diferencias de siempre (en `opl4_pcm.v`, la fracción del CE, el divisor de la telemetría y el `RD_MIRROR` de MoonTANG).

- **El timer del OPL3 parado en el ciclo crítico** (`fpga/opl3/timer.sv`). Si el programa paraba un timer justo cuando su preescalador valía TICK-1, el contador se quedaba quieto en ese valor y `tick_pulse`, que no miraba `start_timer`, seguía a 1 en cada ciclo: el timer parado desbordaba sin parar y los flags y /INT volvían después de cada ack y de cada /RESET del MSX (ese contador no tiene reset). Ahora el tick exige el timer en marcha y el contador vuelve a 0 mientras está parado; los periodos no cambian. Banco nuevo `tools/opl3_sim/run_timer_stop.sh` (`tb_timer_stop.cpp`, el de MoonTANG): 9 de 9 con el arreglo; con `negativo`, el `timer.sv` de antes, fallan 5 de 9 (las paradas con 00h y 78h, el /RESET y la parada con el timer en FF).
- **El «hecho» de la memoria de ondas tras un reset** (`fpga/src/opl4_pcm.v`). En MoonTANG la cadena de memoria sobrevive al /RESET del MSX y su toggle de «hecho» puede valer 1 al soltar el reset; con `done_d1` reseteado a 0, el motor lo tomaba por una lectura acabada y metía en la caché, como dirección 0, la última palabra leída antes del reset. Aquí no llega a pasar: `wave_sdram` se resetea con `bus_reset_n`, igual que el motor, y el cargador de la YRW801 solo usa el lado del host. Se lleva igual para no divergir: `done_d1` sigue al toggle sin reset y un «hecho» solo cuenta con una operación en el puerto (`port_busy`), lo que además protege del «hecho» tardío tras el perro guardián de `mem_inflight`.
- **Regresión**, antes y después del cambio: `run_sim.sh`, `run_slotrd.sh` (tres semillas, 4.255 lecturas, /WAIT igual) y `tb_regrd.sv` en verde con los registros idénticos, y los ocho volcados de PCM de `run_pitch.sh` y `run_pan.sh` bit a bit iguales.
- **Los scripts de `opl3_sim`**: `build_sim.sh`, `build_timer.sh` y `run_vgm.sh` apuntaban a la carpeta `MSX_up`, que ya no existe, y su lista de ficheros no tenía `mem_simple_dual_port_bram.sv` (de la era v3): no compilaban. Ahora usan la carpeta del repositorio y la lista completa. Con ellos, `build_sim.sh` (el WAV), `build_timer.sh` (detección AdLib, timer canon de VGMPlay, T1 de MBWave, T2 y los volcados de vibrato y trémolo) y `run_vgm.sh` dan lo mismo, byte a byte, con el `timer.sv` de antes y con el nuevo. La prueba 4 de `build_timer.sh` (vibrato del FM) dice «fuera de canon» igual antes que después: mide 4,6 kHz en una nota de unos 440 Hz, lo que apunta a la medida por cruces por cero más que al vibrato; queda pendiente aparte.
- **La prueba 4 de `build_timer.sh` (vibrato y trémolo del FM), rehecha** (`tb_timer.cpp`). La medida estaba mal: se quedaba con los 16 bits bajos de una muestra de 24 (la onda salía plegada, de ahí los 4,6 kHz), analizaba el búfer después de rellenarlo con el trémolo, suponía 44.100 Hz (el core da 27 MHz/545 = 49.541 Hz) y la frecuencia ciclo a ciclo no ve un LFO cercano a f0/2. Ahora demodula en I/Q contra la misma nota sin VIB, saca la tasa del par de bandas laterales y antes se comprueba con una señal canon sintética (±12,1 c a 6,05 Hz; 4,9 dB a 3,68 Hz). Con la medida buena el core sigue fuera de canon, y esta vez es del core: el vibrato va a 217,7 Hz (36 × fs/8192: `vibrato.sv` avanza su contador en cada slot de operador y no una vez por muestra), sube el tono medio +1,31 c (la mitad negativa entra como 7 − delta, sin signo) y no escala con el bloque (`calc_phase_inc.sv` lo suma después del desplazamiento por bloque: a bloque 4 es 1/8 del canon); el trémolo no hace nada porque `envelope_generator.sv` aplica el bit AM del operador del slot siguiente (con AM en 21h y 24h, el canal 0 tiembla 4,9 dB a 3,72 Hz). Los tres fallos vienen tal cual del opl3_fpga de Greg Taylor. El RTL no se toca: pendiente de decisión. La prueba 3 (FM con el ISR) también recortaba a 16 bits; con la muestra buena da otra rugosidad, pero el mismo veredicto.
- **Sin core nuevo** ni síntesis: va en el próximo dado de la V3.8.

## v3.8.1 (5 de octubre, solo en msx.barcelona): la relectura de los registros de slot del OPL4

Arreglo de un defecto que se vio en simulación y nunca en placa, traído de la Zynq el mismo día. Al leer por 7Fh un registro de slot del wavetable, la primera lectura devolvía a menudo el valor del registro leído justo antes, también respetando /WAIT; leído dos veces seguidas, la segunda salía bien. El chip real devuelve lo escrito. Las escrituras, el estado, el identificador (02h) y el dato de memoria (06h) no estaban afectados: la música no cambia, solo le importa al software que relea registros de slot.

- **Causa**, en el motor (`fpga/opl4wave/YMF278B.sv`), desde que esos registros pasaron a BSRAM en la v3.1: `REG_Q` se cargaba dos CE después del flanco de RD, cuando `rt_cpu_q` aún guardaba la lectura anterior, y el remuestreo que debía corregirlo (`REG_RD_DELAY == 2'b10`) llegaba entre 3 y 10 CE después del flanco, con `opl4_pcm.v` capturando al sexto. Fallaban siempre las lecturas en que la CYCLE1 del motor caía al cuarto CE o más tarde sin un hueco de CE por medio: 5 de cada 8 fases en los grupos de la BSRAM (08h-1Fh, 50h-7Fh, 98h-F7h). En FNUM y LFO (20h-4Fh, 80h-97h), otra carrera más rara: un 1 % de las lecturas devolvía el dato de otro slot.
- **Arreglo**, solo en el motor y sin añadir latencia: `REG_Q` se carga en el mismo CE de siempre, pero con el dato de esa lectura (`rt_cpu_d`, y `fl_cpu_d` para FNUM/LFO: 9 registros nuevos). `opl4_pcm.v` no cambia y /WAIT dura lo mismo (343 ns de mínimo y 370 de media desde que el Z80 baja RD).
- **Banco nuevo** `tools/opl4wave_sim/tb_slotrd.v` (`run_slotrd.sh`): con el motor de antes, unas 1.200 de 4.200 lecturas únicas distintas de lo escrito por semilla; con el arreglo, 0 en las tres semillas. `run_sim.sh` y `tb_regrd.sv` siguen en verde y los volcados de PCM de `run_pitch.sh` y `run_pan.sh` salen bit a bit iguales (el motor, `opl4_pcm.v` y los bancos son los mismos ficheros que en la Zynq, donde se midió). De paso, `run_pan.sh` deja de apuntar a la carpeta `MSX_up`.
- **Área**: en síntesis sola (`medir_area.ps1`) la BSRAM no se mueve (105 antes y después) y el bloque `uopl4pcm` gana 27 LUT y 10 registros.
- **Core v3.8.1** (`FPGA_PATCH = 1`): campaña `v381`, dados 5303, 5309, 5323, 5333 y 5347. **Dado 5309**: gate bien, peor setup +1,386 ns (`cpu1/RD` → `dpram1`, clk_54m → clk_27m), CLS 29260/29952 (98 %), sin holds fuera de la DDR3. 5323 fuera (-0,135 ns en el `IStatus` del T80) y 5347 fuera (-1,4 ns en el shim del V9968); 5303 y 5333 se pararon rutando, ya no hacían falta. `files/20261005/MSXimus_v3.8.1.fs` (431cc7ecf6f0) y `_jtag.bin` (8dd8d67d4af2). Packs y ondas, los de la 3.8.0b4.
- **Publicada solo en msx.barcelona** (`MXUPDATE /N`, las cuatro variantes y sus completas), sin release en GitHub: desde el 5 de octubre GitHub lleva solo las versiones grandes y los arreglos (tercer dígito) llegan por la actualización desde el MSX. Sin probar en placa.

## MXUPDATE 1.5 (noviembre): User-Agent con la versión y la placa

- Todas las peticiones HTTP (manifiesto, `.UPD`, ondas del OPL4 y autoactualización) llevan `User-Agent: MXUPDATE/1.5 (console60k)` (`console138k`, `msxnano`; `mxupdate` al autoactualizarse). Sigue en HTTP/1.0 con `Connection: close`, así que el IONOS responde igual que antes (`Content-Length`, sin *chunked*) y los CRC no cambian.
- Es la 1.4 (las ondas del OPL4 / YRW801 por la red con `/O` y tras un `/N`) más ese cambio; sin cambios en la flash ni en el formato de los `.UPD`.
- Banco: los casos de siempre más la comprobación del User-Agent y de HTTP/1.0 en cada petición, la de la YRW801 y la de la autoactualización incluidas.

## MXUPDATE 1.2 (4 de octubre): la ayuda con /H y /?

- `MXUPDATE /H` o `/?`: las órdenes en 40 columnas, en el idioma del menú; no toca la flash ni necesita el puente. md5 `de975760`, publicada en msx.barcelona (las 1.1 se la bajan solas). Banco: 29 casos bien.

## MXUPDATE 1.1 (4 de octubre): el fichero de cada placa, ofrecer bajarlo y autoactualizarse

- Sin fichero, busca el de la placa (`MSXIMUS.UPD`, `MSX138K.UPD`, `MSXNANO.UPD`) o el `MSXIMUS.UPD` del menú si es de esa placa; si no hay, pregunta si bajar la última versión. Antes, siempre `MSXIMUS.UPD` (en el MSXnano, el del 60K daba «Este fichero es para otra placa»).
- Se actualiza solo: msx.barcelona/wp-content/ota/mxupdate/ (manifiesto + `MXUPDATE.COM`); lo baja, lo comprueba, se sustituye y se relanza.
- Los stubs UNAPI se enlazan los primeros y msx.barcelona va en RAM: el código ya puede pasar de 4000h.
- Banco: 27 casos bien (nombres por placa, la pregunta, los tres de la autoactualización). md5 `76b89636`.

## v3.8.0b4 publicada (3 de octubre, tag `v3.8.0b4`, pre-release): Nextor 3.0 beta 2

El core de la v3.8.0b3 (dado 5233) con los packs de Nextor 3 rehechos con la **beta 2 de Konamiman** (1 de octubre): `Nextor-3.0.0-beta2.MSXnano.ROM` (617c914304e5) es el mismo driver de la beta 1, byte a byte, sobre el kernel nuevo (almacenamiento persistente `_NEXTOR.PSF`, `CALL SETSCREEN`, `BUFINSERT`, arreglos de `partit`; COMMAND3.COM con `DIRB`, `YENSLASH` y `AUTOEXEC.BTM`). Packs `pack_bios_msximus_nextor3.bin` b2e678a72172 y `_en_nextor3` 352a92d912ad; los de Nextor 2.1.4 no cambian. En msx.barcelona como 3.8.0b4 (las cuatro variantes). Con la release va una **imagen de SD** con Nextor 3 beta 2 (1800 MB) y **MSX SD Maker 1.1** (opciones de Nextor 3: `YENSLASH ON`, que desde la beta 2 es una orden de COMMAND3.COM, `BUFINSERT`, `DIRK`, `AUTOEXEC.BTM`; una sola partición en las tarjetas de 2 GB). Sin probar en placa.

## v3.8.0b3 publicada (2 de octubre, tag `v3.8.0b3`, pre-release): actualizar desde el MSX y el OSD con color

Versión nueva, pedida por Albert el 1 de octubre. Core: dado **5233**, afefaf128da8 (`_jtag.bin` 99d2e5362994), +1,095 ns. FPGA_VERSION 38h, PATCH 0 (Ajustes y MXUPDATE dicen `3.8.0`). Validada en placa el 2 de octubre: el puente lee y graba la flash real, `MXUPDATE /N` baja e instala de msx.barcelona con el certificado validado (C6 de la v3.8), y `/R` deja los ajustes de fábrica. Falta probar en placa la fila *Instalar actualización* de Ajustes y la firma de tipo de ROM.

- **Actualizar desde el MSX**: el puente de la flash (`fpga/src/flash_bridge.v`, dispositivo de E/S conmutada 4Dh), `MXUPDATE.COM` (fichero `.UPD` de la SD o `/N` de internet, `/R` completa con las ondas y ajustes de fábrica, `/C` solo comprobar) y la fila **Instalar actualización** de Ajustes, que graba el `MSXIMUS.UPD` de la raíz de la SD sin DOS. Formato `.UPD`, manifiesto y web en el [capítulo 11](11-actualizacion.md).
- **El OSD del BL616 con color** (F12): la BSRAM del overlay pasa de 2048×8 a 2048×9 (la misma: el modo ×8 tiraba un bit de cada nueve); cada fila tiene cuatro combinaciones de fondo y tinta de una paleta de 16 y hay 32 glifos nuevos. Página nueva: versión, Z80 y turbo, vídeo, SD, ajustes, USB, ventilador, mayúsculas y `MXUPDATE /N`, en el idioma del menú (el menú se lo dice al core por el puerto 4Eh). ESC también lo cierra. Un firmware viejo del BL616 se sigue viendo como antes.
- **La versión con tres dígitos** en MXUPDATE (`3.8.0`) y la etiqueta del `.UPD` con la del pack (`3.8.0b3`).
- **El ESP32-C6 con autoridades de certificación de serie** (16 de Mozilla, entre ellas la Sectigo R46 de msx.barcelona, hasta 2046): `MXUPDATE /N` valida el certificado sin depender de lo que haya en la FFat del módulo.
- **El mapper por la firma de tipo de ROM de MSXgl** (pack 3.8.0b3): `ROM_ASC8`, `ROM_AS16`, `ROM_KON4`, `ROM_KON5`, `ROM_NEO8`, `ROM_NE16` y `ASCII16X` en el offset 10h o 4010h mandan sobre la etiqueta del nombre y el análisis. Las ROM de geo3d ya no necesitan `[ASCII16]`. Banco `bios-msxnano-msximus/tools/firma_tb`, 15/15.
- Bancos: `tools/flash_tb`, `tools/osd_tb`, `tools/mxupdate/banco` (18/18), `bios-msxnano-msximus/tools/actualizar_tb` (11/11) y `firma_tb` (15/15).
- La 3.8.0b2 (pack con *Instalar actualización*, sin la firma) se publicó en msx.barcelona el mismo día y queda en la web para volver atrás.

## v3.7.6 publicada (30 de septiembre, tag `v3.7.6`): tres arreglos del V9968 de HRA y MSX SD Maker

Validada en placa por Albert el 30 de septiembre. Core: dado **5197**, 0fb615fd (`_jtag.bin` 2deacdb3), peor setup 0,965 ns (clk_86, dentro del shim); campaña pf60l, uno de cinco: 5167 −1,9 ns en el T80, 5171 −2,2 ns en el ADPCM y el shim, 5179 y 5189 sin rutar. El pack no cambia: el de la 3.7.5. FPGA_PATCH = 6 (af89f71).

HRA subió el 29 de septiembre tres arreglos a su V9968 (`44e93ec` → `4410365`). Revisados contra este árbol y portados igual que en la Zynq, donde van en la Z1.2.1:

- **El latch del puerto 99h** (`05f9806`). Un par de bytes a medias se cancela con cualquier lectura del VDP (98h-9Bh) y con una escritura al 98h, como en el V9938/V9958 y en openMSX (`registerDataStored`). Aquí solo lo cancelaba la lectura del estado, el `_185` de agosto que salió de la caza de Fleet Commander y DQ2. *Fleet Commander II* escribe un número impar de bytes en el 99h y cuenta con que las escrituras al 98h del `CLRSPR` lo resincronicen. El primer byte de la paleta V9938 comparte el latch con los puertos 1 y 3.
- **DIY con el origen arriba** (`ef12ee3`). LMMM, HMMM y YMMM copiando hacia arriba acaban también cuando el origen llega a Y = 0; solo miraban el destino. Su demo `ds4.rom` se paraba.
- **El paso de píxel registrado** (`4410365`). Es el arreglo de HRA de nuestra issue #10 (HMMM en SCREEN 2 con CMD=1) y sustituye a nuestro `ff_byte_mode` de la 3.7.1: el mismo resultado, más FG4 tratado como SCREEN 5, y la decisión de modo fuera del camino `w_next` → `ff_xsel`.

Bancos: `run_port1_latch.sh` (el banco de HRA, 12 pruebas; con el RTL anterior falla la 2), `g2cmd_check.py` con 24 casos DIY y los 60 de SCREEN 5-8 idénticos al RTL anterior, `run_cpuif_dbl.sh` en cinco modos y `run_spcol_vl.sh` (Fleet y DQ2). Los ficheros son idénticos a los de la Zynq, donde además se probó en placa: una rutina en BASIC que deja un byte huérfano en el 99h da `0 0 169` con el core anterior y `167 168 169` con este.

**MSX SD Maker** (`MSXsdmaker/`, fuente en `bios-msxnano-msximus/tools/sdmaker`): programa para Windows que prepara la tarjeta. Particiones FAT16 de 2 o 4 GB con la disposición y la geometría del FDISK de Nextor (hasta ocho) o una FAT32; Nextor 2.1.4, Nextor 3 o MSX-DOS; SofaRun, Multi Mente y el resto del contenido de `packs/sd`; el `AUTOEXEC.BAT` con un `MAPDRV` por partición. Relee la tabla y cada fichero por CRC al acabar. Probado con imágenes (sfdisk, fsck.fat, mtools) y en la Zynq: Nextor arranca de una tarjeta suya, ejecuta el `AUTOEXEC` y monta C: y D: en las particiones 2 y 3. De paso: Nextor no monta FAT32 (lo descarta en `partit.mac`: sin entradas de raíz), así que el capítulo 03 del manual se corrige.

## v3.7.5 publicada (30 de septiembre, tag `v3.7.5`): dado 5099

Validada en placa por Albert el 30 de septiembre: imagen desde el primer encendido (la DDR3 calibra), el navegador ordenado y un mando USB genérico sin la izquierda fantasma. Release en GitHub con `MSXimus_v3.7.5.fs` (ad3fcf18, `_jtag.bin` bc025ebb; campaña pf60k, peor setup 0,955 ns en el clk_108m, holds a cero), los cuatro packs del 29 de septiembre (2.1.4 7e00b72b, inglés 4e96626a, Nextor 3 9e0f4f15, inglés con Nextor 3 c7269785), la `yrw801.bin` y los firmwares del C6 y del BL616 de la v3.7, que no cambian. La rama pública `V3.7` avanza a este commit. Respaldo sin probar: 5107 (5b0b9631, 0,985 ns) y 5101 (6bb6954c, 0,526 ns). La línea 138K lleva los mismos cambios en su rama, pero ninguna campaña ha dado margen (pf138g, h, i: el V9968 a 88,5 MHz y el cruce CPU → SDRAM, sus familias de siempre) y no se publica.

## v3.7.5 (29 de septiembre): la izquierda fantasma del mando y las escrituras de configuración

- **La izquierda fantasma** (f935536). Albert, con la 3.7.4 y un vídeo: en el navegador, al bajar a la última entrada visible, la lista volvía arriba en vez de hacer scroll. No era el scroll: con el mando conectado, `PRINT STICK(1)` daba 7 con el mando quieto. El menú autorrepetía esa izquierda cada dos cuadros, y la izquierda del navegador salta 18 entradas atrás solo con la selección en la 18 o más: toda selección a partir de la 18 volvía 18 atrás (18 → 0, 20 → 2). La causa, en `usb_hid_host`: el decodificador de los mandos SNES decidía el eje X con el byte 0 nada más llegar, y un paquete vacío (ZLP) por EP1 se estroba como un solo byte 00, el primero del CRC: «eje X = 00», izquierda. Con un mando con Report ID (0810) ningún informe la soltaba, porque nunca trae 7Fh en el byte 0; la 3.7.3 solo limpiaba al acabar la enumeración. Ahora el byte 0 se evalúa al llegar el segundo byte (un ZLP no pasa de ahí) y con Report ID se sueltan las cuatro direcciones de ese decodificador. `tb_usb_hid_host` con un caso ZLP: con el RTL anterior falla (palabra 040h), con el arreglo pasa; FPGA_PATCH = 5.
- **Menú** (bios 72a8b47): el joystick solo autorrepite arriba y abajo; izquierda y derecha cuentan una vez por pulsación. Con este pack el navegador ya iba bien sobre la 3.7.4. `tools/test_navegador/browse_test.py --joy-left` reproduce el vídeo con el menú anterior.
- **Timing: las escrituras de configuración registradas** (9ff2c3a). Tres campañas con el arreglo del mando (pf60h 4951-4973, pf60i 5003-5023, pf60j 5039-5081): quince dados, cuatro por el gate, uno con margen, el **5003** (feaf6968, 0,534 ns), entregado como 3.7.5 y **retirado**: pantalla negra con la máquina funcionando (F11 cambia el turbo), la DDR3 de la VRAM no calibra. Casi todos los rechazos caían en el mismo camino, `IORQ_n`/`WR_n` del T80 → `config*_ff` y `mapper_reg*` en 27 MHz (cruce de 9,26 ns). Las escrituras a 40h-43h, 45h, 46h y a FCh-FFh pasan ahora por una etapa de registro en 27 MHz, como el 44h desde la v3.7; `tools/cfgreg_sim` (20.000 OUT) da los mismos registros y los mismos pulsos de guardar y reiniciar (su número puede variar en uno, como ya pasaba). La campaña siguiente, pf60k (5087-5113), dio **tres de cinco con margen**: 5107 (0,985 ns), 5099 (0,955) y 5101 (0,526); 5087 −0,022 en otro camino, 5113 sin rutar.

## v3.7.4 (29 de septiembre): el mux de lectura en árbol y el navegador ordenado

Core: dado 4919, 6dae4491 (`_jtag.bin` 51d15fa7), 0,51 ns; campaña pf60g, uno de cinco (los rechazos, `IORQ_n`/`WR_n` → `config*` y `mapper_reg1`: el camino que arregló la 3.7.5). Probada por Albert: el menú, y ahí salió la izquierda fantasma.

- **`cpu_din` por grupos** (8e29cbc, idea de MSXHeroTN): la cadena de ~49 ternarios del mux de lectura de la CPU va en siete grupos contiguos de la lista original, cada uno con su acierto (el OR exacto de sus condiciones) y su valor, resueltos en paralelo y luego en orden; profundidad ~15. Misma prioridad, demostrado con `tools/cpudin_equiv/verify.py` (2d26ae8: yosys con miter y SAT con los `define` de la build, con `DISABLE_BOOT_MENU` y otras cinco combinaciones, y 200.000 vectores en Icarus). El bloque va al final del módulo: la cadena leía señales declaradas miles de líneas más abajo. FPGA_PATCH = 4.
- **Navegador** (bios ee18b2c): ordenado (carpetas primero, alfabético sin mayúsculas, por un índice de un byte por entrada en E600h), sin ficheros ocultos ni de sistema, 112 entradas por carpeta (antes 115) con un `+` en el contador si no caben. Probado en un Z80 de openMSX en las seis variantes de la BIOS.

## v3.7.3 (28 y 29 de septiembre): host USB robusto

Core: dado 4831, f03f2338 (`_jtag.bin` 34caf0d1), 0,87 ns; campaña pf60f, uno de cinco. Banco nuevo `tools/usb_sim/tb_usb_hid_host.sv` con un dispositivo low-speed modelado: el host de nand2mario no enumeraba dispositivos que contestan en 2,75 bits o menos (`start` llegaba tarde al SYNC y el `timing` se congelaba), y el ZLP de la enumeración dejaba la izquierda pegada. Arreglo en `usb_hid_host.v` (8cc6c32): alineación al fin del SYNC, `timing` resincronizado en cada `start`, y limpieza de las direcciones al acabar la enumeración. 22 casos (latencias de 16 a 52 ciclos, fases, ±1,5 % de bit, SNES y teclado). FPGA_PATCH = 3.

## v3.7.2 (28 de septiembre): mandos HID genéricos por los USB-A

Core: dado 4759, 7651149b (`_jtag.bin` 9cde1018), 1,11 ns; campañas pf60c (dos de cinco, sin margen) y pf60d (4759). Un mando genérico como el «USB Gamepad» 0810:0001 enumeraba y no se movía: `usb_hid_host` solo entiende los mandos «SNES USB». `usb_pad_rid.v` (a493cfd) va en paralelo y solo opina cuando el byte 0 del informe es 01h (Report ID): cruceta por el hat o el stick izquierdo con umbrales, botones 1-4 = A/B/X/Y, 5-6 = L/R, 9-10 = SELECT/START; `tb_usb_pad_rid.sv` con 29 informes medidos. Los puertos 20h-27h enseñan el último informe (f774209; build de diagnóstico 4793, da6e0843). Menú (bios 39e201d): ESC sale de Ajustes sin guardar. FPGA_PATCH = 2.

## v3.7.1 (27 y 28 de septiembre): solo arreglos, y el tercer dígito

Albert, el 27 de septiembre: el 60K y el 138K solo reciben arreglos, y cada lote sube el tercer dígito. Core: dado 4679, 3acd3068 (`_jtag.bin` a1ce9ada), 1,24 ns; campañas pf60a (uno de cinco, con 0,13 ns, y los peores caminos en lo tocado: el 29h añadía un escalón al mux de `cpu_din` y un OR de tres modos en el motor de comandos) y pf60b tras corregirlo sin cambiar la función (0d75e64).

- Tres arreglos del V9968 de HRA! y el de HMMM/HMMV/YMMM/HMMC en SCREEN 2 con CMD=1 (f8040e5), portados de la Zynq ([capítulo 05](05-v9968.md)).
- **Puerto 29h = FPGA_PATCH**: el menú imprime «3.7.1» en Ajustes.
- Menú (bios d8d64dd): la cinta ya no se atasca en «Found:» tras buscar con F o configurar la WiFi con W (el EXTBIO del ESP quedaba encadenado a sí mismo en el segundo pase del INIT), y una ROM de más de 4 MB sin firma se lanza como ASCII16-X. Packs del 28 de septiembre: 2.1.4 192eedcb, inglés dcac4bae, Nextor 3 5e76e705, inglés con Nextor 3 ff823b68.

## Porte de la Zynq (24 y 25 de septiembre, interna)

- **ASCII16-X y megaram de 8 MB, Plain 0000h, #46 y ajustes** (ad37e24): los ficheros de la megaram, la DMA y los puertos de la SD de la Zynq; los 4 MB altos van a las filas con el bit 11 del W9825 (`tools/sdr16_tb` T11); el reset conserva los bits 0-2 del 46h; cada escritura en 41h o 42h confirma solo su registro. Menú con los mappers nuevos y **packs en inglés** (bios 36ef763, 9641d1e). Campaña pz60a, cinco de cinco por el gate: 4423, 4421 y 4447 en `files/20260924/`; Albert arrancó el 4421 el 24 de septiembre.
- **Las rayas de arranque del V9968** (37cb6db), del shim de la VRAM, portado de la Zynq. Campaña pz60r: 4519 (0,92 ns) y 4547 en `files/20260925/`; Albert, con el 4519: «va perfecto, sin rayas».

## Pack v3.7c (21 de septiembre): nombres largos huérfanos

Solo el pack; el core no cambia. Albert: un fichero con nombre largo renombrado desde MSX-DOS a `GM2.ROM` seguía saliendo en el menú con el nombre largo viejo (no confundir con los nombres cortos automáticos, que se ven así siempre). Nextor no conoce las entradas LFN (atributo 0Fh): al renombrar o borrar solo toca el 8.3 y deja delante las entradas del nombre largo, y el menú las montaba sin mirar el byte 13 de cada una, que es el checksum del 8.3 al que pertenecen (Windows y Linux las descartan por eso). Ahora el grupo lo abre la entrada con el bit 40h, todas han de llevar el mismo checksum y ese checksum ha de cuadrar con el 8.3 de la entrada corta; si no, se muestra el nombre corto, como en el PC. Lo mismo en el precheck de descargas del File-Hunter: un fichero renombrado ya no cuenta como "ya existe".

Bios 99c8e54: `lfn_group_chk`, `lfn_cks_ok`, variable `LFN_CKS` (#C07C); `lfn_copy13` pasa a un bucle para hacer sitio (el banco #8000 del menú queda con 26 bytes libres, el #A000 con 20). Prueba de ejecución real en openMSX (`tools/test_lfn_openmsx.py`, C-BIOS sin ventana): 12 imágenes de directorio, 26 registros por las dos rutas, y 10 fallan con la lógica vieja. De paso, `build.sh` comprueba en el MSXnano que el blob comprimido no pise las tablas del FM-BIOS en #7051 (quedan 149 bytes; la rama del MSXimus ya lo hacía). Packs: 2.1.4 6bc053db, Nextor 3 b970f75b; los del MSXnano también cambian (38b51673 y 3b40bbe8), sin probar en el nano. Pendiente de placa el caso de Albert y de decidir si se reemplazan los packs de la release v3.7.

## v3.7 publicada (18 de septiembre, tag `v3.7`): dado 4211

Release en GitHub con el core del dado 4211 (`MSXimus_v3.7.fs`, f588b2ef; campaña v37e, 1,010 ns en el clk_86, holds solo la IP DDR3; RTL b5c15ee = v3.7b), los dos packs (Nextor 2.1.4 fb9b6c38 y Nextor 3 10321483), el firmware del C6 (`firmware_esp32c6_v3.7_merged.bin`) y el del BL616 con el host USB apagado (`bl616_v3.7.bin` = eb5d66f, con el partner de Sipeed y el `.ini` de BLDevCube). El 4211 arranca desde un cargador USB-C sin PC. La rama pública pasa a `V3.7` (rama por defecto). El mismo día, la línea 138K publica su v3.7 (dado 4391) en `Papipapito/MSXimus_138`.

## v3.7b (17 de septiembre, noche): la calibración de la DDR3 desde el cargador

En placa, con el 4139: el arranque desde el cargador falla 3 de 5 veces (negro más de 10 s y después el menú sin el logo); el 4153 de respaldo, negro siempre, también desde el PC. En los dos, el LED U12 parpadea solo y más rápido con F11: es el chivato de la v3.6g (cuenta con el reloj de bus), es decir, **la DDR3 de la VRAM no calibra y el MSX corre por debajo**. Igual que el 3557 y el 3623; el 3593 y el 4001 calibran siempre. No es el BL616 (mismo firmware en todos) ni la colocación de la IP (idéntica en nueve dados, buenos y malos, según los informes): es la probabilidad de éxito de cada intento de calibración, que depende del dado y de la alimentación, la "lotería del ojo" de la saga de julio. Un dado que la tenía en ~1/7 (la _128Z) calibraba en 2 s; el 4153 la tiene en ~0.

- **Motor de reintentos escalonado** (b5c15ee, `v9968_ddr3_backend`): 8 intentos de 335 ms como hasta ahora, 4 de 671 ms, 4 de 1,34 s y después de 2,68 s; a partir del 17º (~11 s fallando) el pulso de reset incluye el PLL de 297 MHz, que es lo que hace un apagado y encendido (el remedio de nand2mario para un fallo), y la IP no sale de reset hasta que el PLL reengancha. Nunca se toca nada *durante* un intento (lección de las _129). Un dado que calibra a la primera no nota nada.
- **La espera del arranque pasa de 5 a 10 s**: sin vídeo no hay nada que hacer antes, y así un dado lento calibra sin que el MSX haya arrancado a ciegas y perdido el logo.
- **Puertos 2Ah-2Ch**: intentos fallidos, duración del intento bueno y tiempo total, para que "falla 3 de 5" pase a ser un número por dado (y para saber si un intento normal tarda 30 ms o 300 ms).
- Banco de pruebas del backend con la IP fallando 18 intentos seguidos: ventanas, resets del PLL y contadores como se espera; la suite T1-T9 sigue en verde.
- Campañas de la noche (b5c15ee, cuatro de cinco dados, 23:02-01:31): v37e 4 de 5 pasan el gate (4159 0,081 ns, 4177 0,020, 4201 0,039, **4211 1,010**), v37f 1 de 5 (4231 0,068; 4229 con seis caminos de la propia IP DDR3 sin cerrar), v37g 1 de 5 (**4273 0,465**), v37h 2 de 5 (4289 0,328, **4297 1,616**). Veinte dados, nueve por el gate, tres con margen de entrega: 4297, 4211 y 4273, en `files/20260918/` con un LEEME de cómo medirlos desde el cargador. Los tres llevan el motor nuevo y los puertos; cuál calibra es la lotería del dado.

## v3.7 (17 de septiembre): mezclador de audio por fuente

Pedido de Albert la misma tarde en que la v3.6h arrancó desde el cargador ("ya que estamos"). Es el mezclador que la línea Zynq estrenó ese día (5d3b409), traído tal cual.

Core: dado 4139, 6175b7c5, margen **2,012 ns** (uadpcm, clk_54m), el mejor de la era v3; holds solo la IP DDR3 (0,040). RTL = 82b1b9c (el HEAD 4c163f7 solo añade una etapa de registro en la escritura del 44h, sin cambio funcional). Campaña v37c, cinco dados: 4129 sin rutar, 4133 −0,154 ns en el decodificador del 44h (por eso el registro del HEAD), **4139, 4153 (1,243 ns) y 4157 (1,130 ns) pasan el gate**: 3 de 5, contra el 1 de 5 habitual, por el cierre del cruce de `cpu_run` (abajo). Respaldo: 4153. Packs nuevos obligatorios para ver la página (bios 6db0cf8: 2.1.4 fb9b6c38, Nextor 3 10321483).

- **Puerto 44h extendido**: `{solo_sel, canal, nivel}`. Canal 0 = la ganancia maestra de siempre (compatible con `OUT 44h,0..7`), 1-6 = PSG, SCC, OPLL, MSX-Audio, OPL4 FM, OPL4 wave con nivel 0-8 = k/8 aplicado a cada fuente **antes** de la suma; el 7 (WaveGame) no existe en el Tang (lee Fh, la escritura se ignora, el menú esconde la fila porque el 2Fh es < A0h). Lectura `{0, canal, nivel}` y sonda `OUT 44h,F0h`. Los diez multiplicadores 19×4 caen en DSP (MULTALU27X18: 8 → 18 de 118): LUT +94, ALU −47, es decir, área neutra.
- **Persistencia en la cola del pack**: el bloque de configuración de la flash (0x480000) pasa de 6 a 11 bytes: los 6 de siempre, los 28 bits de niveles en little-endian y un byte de suma (xor ^ A5h). Un bloque viejo de 6 bytes (flash borrada detrás) siembra lo de siempre y deja el mezclador a 8/8; un bloque con la suma mal o un nivel > 8, igual. Testbench en Icarus de la captura y la siembra (cinco escenarios).
- **Error latente arreglado**: `config_init` era la ventana *entre* la captura del penúltimo byte y la del último, así que los consumidores a 27 MHz leían el último byte viejo. Con 6 bytes ese último era la ganancia maestra: probablemente nunca se sembró de la flash en el Tang (nadie lo notó porque el defecto x5 es el valor que se usa). Ahora es un pulso de 4 ciclos tras el último byte, con todo estable; el testbench reproduce el fallo con la ventana vieja.
- El menú (bios 5568de4 + d991daa): fila *Mezclador de audio* en Ajustes con la página de ocho filas, barra de octavos y nota de prueba por chip; en el Tang sin mezclador (3.6h) ofrece solo la ganancia maestra. Los packs nuevos llevan además el arreglo de los SSID en kana del setup WiFi (724ba64).
- Versión del core en el 2Fh: 37h.
- **El peor camino de todos los dados, cerrado** (82b1b9c): el término del refresco autónomo (`cpu_run` = reset & flash_idle & esp_boot_ok & ~iosys_frz & ~dma_rfsh_ok) entraba combinacional desde clk_54m al RESET de los contadores de refresco de la SDRAM en clk_108m, un cruce de 9,26 ns. Fue el peor camino del 4001 (0,771 ns), de los dos marginales de la v36q y tumbó tres de los cuatro dados rutados de la v37a (−1,1, −3,1, −1,2 ns). Vuelve el registro a 54 MHz de la v3.6d (retirada por un negro que resultó ser la DDR3) y `memory.v` lo resincroniza con dos FF a 108 MHz: el cruce es FF → FF sin lógica. El retraso de ~37 ns es inocuo (el T80 tarda ≥ 280 ns en su primer ciclo de bus; la DMA espera 40 ciclos antes de escribir); `tools/sdr16_tb` pasa entero (TZ: 0 refrescos autónomos con el Z80 vivo).
- Campaña v37a (4049-4079, RTL sin ese registro): 4 de 5 rutaron (el mezclador no estorba al rutado), 3 tumbados por ese camino y 4057 por −0,3 ns en `cpu1 → ff_sd_sector`. v37b abortada; v37c con el registro dio los tres dados de arriba.

## v3.6h (17 de septiembre): generación C del V9968 y espera a la DDR3

La última build de la era v3 por decisión de Albert: después de esta, solo errores graves.

Core: dado 4001, c70eae6d, margen 0,771 ns (clk_54m→clk_108m, `u_sddma` → `mem1/rfsh_gap`); holds solo la IP DDR3 (0,040). RTL = 679b8f0 (idéntico en síntesis al HEAD 17/09 con `DIETA_V36H` apagado). PnR 14 min. Campaña v36q, cinco dados: 3947 y 4003 sin rutar (166 y 188 redes), 3989 fuera de gate por -0,006 ns en `ff_flash_state`, 3967 gate OK pero 0,005 ns (respaldo solo para pruebas). Packs: los de la V3.6c sin cambios.

- **V9968 generación C** (679b8f0, traído de la Zynq): R#20 y R#21 se ignoran mientras el bit 7 del puerto #4 (9Ch, y su espejo 8Ch, que ahora se decodifican) esté a 1, que es el estado tras el reset; el puerto #4 devuelve ese bit. Y la máscara del A17 en las bases de tabla en modo V9958. Es lo que saca el marcador de Xevious Fardraut Saga: la BIOS escribe R#20..R#23 = 0 en cada init del VDP y en la generación B eso encendía el modo nativo sin que nadie lo pidiera. Consecuencia: el software de la generación B (DEVCON con 0x9F, V9968DM, la TECH DEMO 0.7.0) no ve el V9968 hasta que haga `OUT (9Ch),0` antes de tocar R#20/R#21.
- **El MSX espera a la DDR3** (856d9c6): el paso a `reset3_n` (streamer del pack y Z80) espera a `ready` del backend DDR3 de la VRAM, con tope de ~5 s para arrancar a ciegas si nunca calibra. Y **el LED de la SD (U12) parpadea solo** mientras la DDR3 no ha calibrado (42c7d1d): el único chivato sin PC. Motivo: los dados 3557 (v36e) y 3623 (v36h) se quedaban en negro desde el cargador y arrancaban desde el USB del PC, con el 3593 arrancando siempre; S1 no lo curaba, lo que apunta a la calibración de la DDR3 y no al core MSX (y exculpa, probablemente, a la v3.6d).
- **La dieta, probada y retirada** (7d0f761, retirada el 17/09): fuera de la build la telemetría serie, la tira WS2812, el ventilador por temperatura y el segundo PSG, y un solo decodificador de teclado; LUT 38.100 → 36.173 (-5,1 %). Con un 5 % menos de lógica el placer 1 rutó **peor**: 0 de 13 colocaciones distintas (v36l/m/n/p), contra 9 de 16 con el netlist completo en la semana anterior; la campaña de control sobre el netlist sin dieta (v36q) rutó 3 de 5 y dio el 4001 al primer intento. Es la lección del 08/08 otra vez: al 96-98 % de CLS manda la congestión local, no el área. La dieta queda como opción (`DIETA_V36H` en `top.v`, apagada) por si sirve en una caza; la producción lleva todo lo de la v3.6g.
- Campaña v36k: los cinco dados murieron en el SDC (una excepción sobre `psg2`, que la dieta había quitado; Gowin aborta ante un objeto inexistente). La línea vuelve con el PSG2; si se compila con `DIETA_V36H` hay que comentarla.
- Campañas v36l, v36m (con `maxfan 50`) y v36n: 0 de 15, todos sin rutar, y con un segundo problema encima de la dieta (3e87b28): el latido mínimo del `dbg_uart` comparaba con `==` y el placer daba la misma colocación para dados distintos (3761 y 3847 idénticos, 3797/3803/3877 idénticos): quince dados que eran unos ocho. Vuelve el `>=` de la telemetría completa. La v36p, ya con dados reales, confirmó el 0 de 5 de la dieta. La v36o (dieta con `place_option 2`) rutó 4 de 5 pero ninguno cerró setup (-0,12 a -0,72 ns): el placer 2 congestiona menos y coloca peor, como se midió el 08/08. `tools/encadenar_campanas.ps1` tira campañas una tras otra (variantes, árboles de control) hasta un gate OK.

## Pendiente

- ~~Xevious Fardraut Saga: el marcador en blanco~~: arreglado con la generación C del V9968 (v3.7); Albert confirma el 30 de septiembre, con la 3.7.6, que va perfecto. El guardado de Manbow 2 (flash AMD en el cartucho) se descarta. Y la fase 3 de la SD (reloj de la tarjeta a 13,5 MHz) también: solo aceleraría la DMA, de 640 a ~1.000 KB/s teóricos, y en el 60K sería una función nueva con campaña al 98 % de CLS. Si algún día hiciera falta velocidad, la palanca es el bus de 4 bits: DAT1-DAT3 están cableados a la FPGA y hoy van fijos a 1.
- ~~Validar un mando USB HID genérico en un USB-A~~: validado con la v3.7.5 el 30 de septiembre. El ratón sin INDEV quedó validado el 16 de septiembre con el 3593.
- La línea 138K: ninguna campaña desde la v3.7 da margen (el V9968 a 88,5 MHz y el cruce CPU → SDRAM); necesita trabajo de timing propio, no más dados, y no hay placa para probarla.
- Entender por qué el `cpu_run` registrado (v3.6d) deja la SDRAM sin arrancar, si es que es él: un segundo dado con y sin el registro lo cerraría.
- Publicar la v3.6: carpeta de release, notas y créditos.

## v3.8.9 beta (2 de diciembre de 2026): dos firmwares, V9958 y V9968, del mismo árbol

El número de la 138K (puerto 29h = 9) y los mismos arreglos. Publicada en el canal beta de msx.barcelona (MXUPDATE /B) y como pre-release de GitHub.

- **Dos firmwares del mismo código:**
  - **V9968**: HRA! v0.99.2 a v0.99.14 (sin la v0.99.11, los bancos de 4 MB, que no caben), la escritura tras poner una dirección de lectura va a A+1 (Rescate Atlántida) y los dos arreglos que pide VDPREG.COM de HRA!: el TR tras un LMCM, y LFMC arranca con la cola de la CPU vacía (el CLR es la tinta). Simulado con el script de VDPREG: 0 fallos de 610.
  - **V9958**: el VDP clásico de `tn_vdp_v3_v9958`, sin V9968 ni geo3d. La línea MSXimus_V9958 traída a este árbol: el /WAIT a 1, el arranque sin esperar a la DDR3 y el panel F12 de los dos firmwares en msx2hdmi.
- **Los dos:** la BIOS repetida en la página 0 de los subslots 0-1 a 0-3 (North & South).
- **MXUPDATE 1.8** propone el firmware instalado (el V9968 responde en su puerto #4, 9Ch; el V9958 no) y lee hasta 8 imágenes por placa y nombres de hasta 31 caracteres. `mxupd.py publicar --firmware v58=... --firmware v68=...` deja cuatro imágenes con Nextor 3, en castellano y en inglés.

| | |
|---|---|
| V9968 | dado 6599, +0,004 ns, CLS 98 %, md5 `05a3a4e2` (`.bin` `faca25c2`). El arreglo de VDPREG aprieta el motor de comandos al 98 %: de 13 dados solo cerró este |
| V9958 | dado 6217, CLS 88 %, md5 `40982e35` (`.bin` `394321d2`) |

**Sin probar en placa.**

## v3.8.9 (2 de diciembre de 2026, publicada, tag `v3.8.9`): V9968 y g3d; la V9958 se retira

La beta pasa a estable con **otros dos firmwares**: el V9968 de la beta y uno nuevo, **g3d**. La V9958 deja de ofrecerse.

- **V9958 retirada.** En placa, la V9958 arrancaba en 4:3 y el Nextor se colgaba tras «Searching: UNKOWN». El V9968 hace todo lo que hace un V9958, así que la 60K se queda con él. El RTL del V9958 sigue en el árbol, pero no se publica.
- **g3d = V9968 + geo3d, sin OPL4.** El coprocesador 3D de Alex Moncks (MIT, el de la 138K y del MSXimus Z) va en 9Dh/9Fh y en sus espejos 8Dh/8Fh. Su motor va a clk_86 con clock enable 1/2 y escribe LINE/LRMM en el motor de comandos del V9968 por `ext_cmd_*`.
  - Solo cabe en el sitio del MoonSound: el geo3d ocupa 20 BSRAM y unas 6.400 de lógica; el OPL4, 15 BSRAM y unas 10.100.
  - Se compila con `ENABLE_GEO3D`, `GEO3D_CE` y `USE_GEO3D 1`, y sin los cuatro defines del OPL4. Una guarda en `top.v` impide el geo3d junto a `ENABLE_OPL4FM`.
  - MXUPDATE 1.8 lo reconoce porque C4h lee FFh.
  - Las ondas siguen en la flash (0x500000), así que al volver al V9968 el MoonSound suena sin recargarlas.
- **Probado en placa (2/12):** el V9968 y el g3d (geo3d y 16:9 bien).

| | |
|---|---|
| V9968 | el mismo de la beta: dado 6599, `.bin` `faca25c2` |
| g3d | dados 6607, 6619 y 6637: los tres cierran el timing, CLS 92-93 %, BSRAM 112/118. Se publica el 6607 (md5 `7095e56c`, `.bin` `611fd4d4`) |
| Actualización | `MXUPDATE /N` (canal estable) y `/B`: `v68-` y `g3d-`, con Nextor 3 en castellano e inglés |
