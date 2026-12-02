`define ENABLE_V9958
`define ENABLE_BIOS
`define ENABLE_SOUND //v9958, bios required
`define ENABLE_MAPPER //bios required
`define ENABLE_SCAN_LINES
`define ENABLE_SDCARD
`define ENABLE_CONFIG
`define ENABLE_MIXER  //V3.7 (17/09/2026): mezclador por fuente (puerto #44 extendido) traido de la Zynq (5d3b409); niveles persistidos en la cola del pack (bytes 6..10)
`define ENABLE_WAIT //extra wait state for mreq+wr
//`define ENABLE_WAIT_ADAPTIVE //wait required
`define ENABLE_M1_WAIT //STANDALONE: 1 wait-state per M1 opcode fetch (the real-MSX brake). Comment out to disable.
//`define SWAP23
// ============ v3.0 BASE MINIMA (Fase 1-REDUX, 2026-07-09) ============
// Video 720p por puente BRAM (video720/msx2hdmi.sv) + subsistemas fuera.
// IMPORTANTE: VIDEO720 tambien esta `define'd en tn_vdp_v3_v9958/src/
// v9958_top.v (ficheros de compilacion distintos) — mantener SINCRONIZADOS.
`define VIDEO720
`define ENABLE_WIFI       // F1 (_73): WiFi UNAPI por el BL616 ONBOARD (UART en V14/U15, ver uwifi)
`define ENABLE_WIFI_ESP32 // _153: la UART del WiFi va al ESP32-C6 externo por el conector J10 (2x20 libre, fila PAR: 12=GND, 14=TX(W21), 16=RX(N17)) en vez del BL616 (sin antena/fw). Mismo wifi_lite, mismo baud 27M/31: el fw ducasp/ESP32-UNAPI a 859372 ya esta validado con este prescaler en el MSXnano.
//`define WIFI_PMOD_TEST  // (_77diag) UART del WiFi al PMOD1 — apagado
//`define WIFI_TAP_BL616TX  // _78diag (APAGADO en _111c: llevaba desde la _78 robandole E22 a todo; la telemetria _111 nunca salio por su culpa)
`define ENABLE_OPLL         // F3 (_38): OPLL de vuelta — 1a pieza re-añadida sobre la base validada
`define ENABLE_Y8950        // F2 (_79): MSX-Audio (Y8950) FM via jtopl2 (core ya vendido en fpga/jtopl/), puertos C0/C1. VALIDADO EN HW (juego OK)
`define ENABLE_Y8950_ADPCM  // F2 (_80): ADPCM-B del Y8950 — y8950_adpcm.v (glue openMSX-exacto) + decoder jt10_adpcmb + RAM samples 32KB BSRAM (NMS-1205 de serie). VALIDADO HW+VGMPlay
`define ENABLE_Y8950_IRQ    // F2 (_81): IRQ del Y8950 (timers+EOS+BUF ya enmascarados) al /INT del Z80 (wired-AND como el Music Module real). Arranca todo enmascarado = sin IRQ hasta que el software la pida
`define ENABLE_OPL4FM       // F2 (_82-_85): MoonSound FM (OPL3) en C4-C7 + stub wave 7E/7F. VALIDADO EN HW (reloj 96/98, limpio)
`define ENABLE_WAVE_DDR3    // F2 (_86): bring-up de la DDR3 del SOM para la memoria de ondas OPL4 (cliente independiente + puerto debug I/O 34-37h). Fase wavetable
`define ENABLE_WAVE_LOADER  // F2 (_87): carga de la YRW801 (2MB) de flash 0x500000 a DDR3 en BACKGROUND tras el boot (no bloquea el arranque). Status: bit2 de IN 36h = cargando
`define ENABLE_OPL4_WAVE    // F2 (_89): motor PCM 24 slots del OPL4 (YMF278B.sv de srg320 + permiso) en clk_x1 de la DDR3, CE fraccionario 44.1kHz con stall. REQUIERE ENABLE_WAVE_DDR3+LOADER. Con esto el MoonSound esta COMPLETO (FM+wavetable)
`define ENABLE_USB_KBD      // F3 (_39): teclado por USB-A DIRECTO al fabric (usb_hid_host, sin hub)
`define ENABLE_SCC          // F3 (_40): SCC de vuelta — scc_wave2v Verilog puro (el VHDL scc_wave_mul era BARRIDO por la sintesis GW5A)
`define ENABLE_TURBO       // P1: turbo WSX 5.37 de vuelta con la receta v1.9 (turbo_eff sin glitch + boot-turbo solo en frio)
// ¡OJO! ENABLE_V9968_VDP y ENABLE_VRAM_DDR3 se ven comentados AQUI y aun
// asi ESTAN ACTIVOS en las entregas: tools/lanzar_campana.ps1 los descomenta
// en el CLON antes de sintetizar (y aborta si no lo consigue). O sea que
// leer este fichero a secas te dice lo que NO lleva el bitstream. Para saber
// que hay de verdad en un .fs, mira el script de campana, no estas lineas.
//`define ENABLE_V9968_VDP   // F1 V9968: VDP de HRA! (fpga/v9968, tag+eco) + shim VRAM a SDRAM compartida (puerto wv2) + puente 800px (msx2hdmi_v9968). Sustituye v9958_top ENTERO. Activar en el build _117
//`define ENABLE_VRAM_DDR3   // _128X EXPERIMENTO: la VRAM del V9968 en la DDR3 del SOM (v9968_ddr3_backend; requiere ENABLE_V9968_VDP y USE_VRAM_DDR3=1 en build.tcl). ADVERTENCIA: DDR3 analogicamente marginal en esta placa (saga _94-_103)
//`define ENABLE_GEO3D       // 02/12/2026 (firmware g3d de la 60K, portado de la 138K): geo3d (Alex Moncks, MIT, fpga/geo3d/), el coprocesador 3D de la Zynq: cartucho virtual SIEMPRE presente en 9Dh/9Fh (y 8Dh/8Fh) que escribe LINE/LRMM en el motor de comandos del V9968. Requiere ENABLE_V9968_VDP, GEO3D_CE y USE_GEO3D=1 en build.tcl. En la 60K solo cabe SIN el OPL4: lanzar_campana.ps1 -Geo3d apaga los cuatro defines del MoonSound
//`define GEO3D_CE           // geo3d: el motor va a clk_86 con clock enable 1/2 (como en la 138K). build.tcl compila geo3d/geo3d_ce.v, que da el mismo define a los fuentes de Alex
//`define TURBO_SIN_GUARDA_SDRAM  // 🧪 EXPERIMENTO 26/08 — **PROBADO Y DESCARTADO**: sin la guarda el MSX SE CUELGA al poner el turbo (placa, 26/08). La guarda NO estaba obsoleta pese a que la VRAM se mudo a la DDR3: lo que la justifica no es la CONTENCION del VDP sino la LATENCIA de la SDRAM (y su refresco), que a 5,37 no cabe en un T-estado de 186 ns. Se deja el define por si algun dia se acelera el controlador. Coste medido de la guarda: 18% (4,41 de 5,37).
`define ENABLE_TURBOR_ID   // V3.1: S1990 del turboR (E4h-E7h) — la maquina se identifica como turboR y CHGCPU mueve el turbo. NO hay R800: ver fpga/src/msx_s1990.v
// ---- DIETA 16/09 (V3.6h): fuera de produccion la telemetria COM11, la tira
// WS2812, el ventilador por temperatura y el segundo PSG, y un solo
// decodificador de teclado. RETIRADA el 17/09: con un 5 % menos de logica el
// placer 1 rutaba PEOR (0 de 13 colocaciones distintas sin rutar, contra 9 de
// 16 con el netlist completo; el control v36q sin dieta dio 2 de 2 al primer
// intento, dado 4001 con 0,771 ns). Es la leccion del 08/08 otra vez: al 96-98 %
// de CLS manda la congestion local, no el area. Queda como opcion por si sirve
// en una caza: DIETA_V36H enciende el conjunto.
//`define DIETA_V36H
`ifndef DIETA_V36H
`define ENABLE_TELEMETRIA  // dbg_uart por E22/USB-C con los contadores del shim, DDR3, audio, fan
`define ENABLE_WS2812      // tira de 8 LEDs WS2812 en la carcasa
`define ENABLE_FAN_TEMP    // ventilador por temperatura (fan_ctrl + oscilador de anillo); sin el, fijo a ON
`define ENABLE_PSG2        // segundo PSG (OCM 2a gen) en 10h-12h con su filtro
`endif
`define ENABLE_IOSYS       // V3.1 PELDANO 1 (TangCore): iosys_bl616 + textdisp por la UART del BL616 (V14/U15) y overlay sobre el HDMI. Sin firmware en el MCU todavia: el overlay se enciende solo unos segundos al arrancar para demostrar la cadena y luego se aparta.
//`define DISABLE_BOOT_MENU  // _127D: arranque MSX DIRECTO (enmascara la firma AB del menu; tambien salta el init FM de esa pagina). Solo builds de prueba.

// _159: la RAM de muestras del ADPCM-B pasa de 32KB en BSRAM a los 256KB
// COMPLETOS del Y8950 servidos desde la SDRAM (adpcm_sdram.v -> puerto wv2,
// filas 5120+). Esto NO se decide a mano: se DERIVA, porque solo es legal
// cuando wv2 esta libre. Lo esta con el V9968 apagado y con el V9968 + VRAM
// en DDR3 (la linea principal _138); en la linea de respaldo _137 (VRAM del
// V9968 en la SDRAM) lo conduce el bridge del V9968 y el ADPCM cae solo a
// los 32KB de BSRAM de siempre (adpcm_sdram con FALLBACK_BSRAM=1). Derivarlo
// hace IMPOSIBLE por construccion la combinacion con dos drivers de wv2.
`ifdef ENABLE_Y8950_ADPCM
 `ifndef ENABLE_V9968_VDP
  `define ENABLE_ADPCM_SDRAM
 `else
  `ifdef ENABLE_VRAM_DDR3
   `define ENABLE_ADPCM_SDRAM
  `endif
 `endif
`endif

module top
#(
    parameter SD_SLOT = 3
)(
    input wire ex_clk_27m,  // Console 60K: 50 MHz (pin V22); el nombre se conserva del TN20K
    input wire s1,
    input wire s2,

    // --- STANDALONE MERGE: MSX bus ports removed; replaced by USB (BL616) + LED ---
    // The old external MSX bus signals (ex_bus_wait_n/int_n/reset_n/clk_3m6,
    // ex_bus_data, ex_msel, ex_bus_m1_n/rfsh_n/mreq_n/iorq_n/rd_n/wr_n,
    // ex_bus_data_reverse_n, ex_bus_mp) are now INTERNAL wires/tie-offs (see below).

    // SPI to on-board BL616 (FPGA Companion) - USB KEYBOARD and gamepads
    // (Console 60K: puertos m0s del dock M0S eliminados; companion BL616 onboard)
    input  wire spi_sclk,
    input  wire spi_csn,
    output wire spi_dir,
    input  wire spi_dat,
    output wire spi_irqn,
    // _153: WiFi por ESP32-C6 externo (Waveshare C6-LCD-1.3, fw ESP32-UNAPI-
    // Firmware rama msxnano, 859372 bps) en el CONECTOR J10 (el 2x20 libre,
    // "SDRAM1 CONN." del esquematico oficial 32001C; el modulo SDRAM del core
    // va en el otro). Peticion de Albert (v2, foto de la placa): los pines en
    // FILA UNICA para cable plano de una hilera -> COLUMNA PAR, pines 12-14-16
    // consecutivos: GND(12) TX(14=W21) RX(16=N17). El +5V (pin 11) queda en la
    // columna impar, asi que el C6 se alimenta por su USB-C.
    // esp_rx_i PULL_UP = idle UART correcto sin modulo pinchado.
    // ⚠ Si algun dia se pincha un 2o modulo SDRAM en J10, esto se muda.
    input  wire esp_rx_i,    // N17 = J10 pin 16 (SDRAM1_D10) <- IO16 (TX) del C6
    output wire esp_tx_o,    // W21 = J10 pin 14 (SDRAM1_D12) -> IO17 (RX) del C6
    // _156: indicador de TURBO en la pantalla del C6 (mismo esquema que el
    // nano: turbo_status pin 29 -> GPIO3, Display.ino TURBO_PIN con pulldown).
    // J10 pin 18 = el siguiente par del bloque => cable plano de 4 seguidos:
    // 12=GND 14=TX 16=RX 18=TURBO. Cablear al GPIO3 del C6. Peticion de Albert.
    output wire esp_turbo_o, // N13 = J10 pin 18 (SDRAM1_D8) -> GPIO3 del C6
    // Console 60K, mecánica JTAG→SPI (estilo C64Nano): jtagseln (NET_LOC
    // V_JTAGSELN) entrega los pines JTAG al fabric cuando vale 1; el BL616
    // reclama JTAG subiendo bl616_jtagsel (PULL_UP: sin firmware companion la
    // placa queda en modo JTAG = siempre reprogramable).
    input  wire bl616_jtagsel,
    output wire jtagseln,
    // V3.1 (TangCore): TX del enlace con el BL616. U15 = GPIO27 RX del MCU, y
    // quedo LIBRE cuando el companion SPI se mudo al J10 (spi_irqn -> AB22).
    // El RX no necesita pad nuevo: bl616_jtagsel YA ES el V14 = GPIO28 TX.
    output wire iosys_uart_tx,

    // discrete status LEDs (active low)
    output wire [5:0] led,
    output wire ws2812_led,   // external WS2812B status strip (case)

    // ---- DEBUG BRING-UP 60K: "electrocardiograma" por los dos PMODs ----
    //  (se retirará al terminar el bring-up; pines de C64Nano, LVCMOS33)
    //  PMOD1 io[0..5]=W19,W20,F19,F20,E22,D22 · PMOD0=V19,V18,G22,G21,E18
    output wire [4:0] dbg_pmod1,   // (D22/bit5 liberado para uart_pmod_rx)
    output wire [4:0] dbg_pmod0,
    input  wire uart_pmod_rx,      // PMOD1 D22: RX del WiFi en modo WIFI_PMOD_TEST (PC-de-ESP)

    //hdmi out
    output wire [2:0] data_p,
    output wire [2:0] data_n,
    output wire clk_p,
    output wire clk_n,

    // flash
    output wire mspi_cs,
    output wire mspi_sclk,
    inout wire mspi_miso,
    inout wire mspi_mosi,
    // Console 60K: la flash va cableada QSPI (W25Q64) — /WP y /HOLD deben ir a
    // nivel alto o la flash puede bloquearse/pausarse con los pines flotando.
    output wire mspi_wp,
    output wire mspi_hold,

    // MicroSD
    output wire sd_sclk,
    inout wire sd_cmd,      // MOSI
    inout  wire sd_dat0,     // MISO
    output wire sd_dat1,     // 1
    output wire sd_dat2,     // 1
    output wire sd_dat3,     // 1

    // F1 (_73): los puertos uart_tx/uart_rx del ESP-01S (nano) NO existen en el
    // 60K — la UART del WiFi va al BL616 ONBOARD por los pads ya constreñidos
    // bl616_jtagsel (V14 = GPIO28 TX del BL616) y spi_irqn (U15 = GPIO27 RX).

    //usb uart
    output wire usb_uart_tx,

`ifdef ENABLE_USB_KBD
    // F3 (_39): los 2 USB-A de la Console 60K van DIRECTOS al fabric
    // (H13/G13, M15/M16 — verificado en los .cst de TangCore; el esquematico
    // de Sipeed esta mal). Soft-host low-speed 1.5Mbps por puerto.
    inout wire usb1_dp,
    inout wire usb1_dn,
    inout wire usb2_dp,
    inout wire usb2_dn,
`endif

    // Magic ports for SDRAM to be inferred
    output wire O_sdram_clk,
    output wire O_sdram_cke,
    output wire O_sdram_cs_n, // chip select
    output wire O_sdram_cas_n, // columns address select
    output wire O_sdram_ras_n, // row address select
    output wire O_sdram_wen_n, // write enable
    inout wire [15:0] IO_sdram_dq, // 16 bit bidirectional data bus (Console 60K: SDR externa W9825G6KH)
    output wire [12:0] O_sdram_addr, // 13 bit multiplexed address bus
    output wire [1:0] O_sdram_ba, // two banks
    output wire [1:0] O_sdram_dqm, // 16/2

    // ---- _86: DDR3 del SOM (memoria de ondas OPL4; cliente independiente,
    //      la SDRAM/memory.v NO se toca). Pines del ddr3_framebuffer_gowin.
    output wire [14:0] ddr_addr,
    output wire [2:0]  ddr_bank,
    output wire        ddr_cs,
    output wire        ddr_ras,
    output wire        ddr_cas,
    output wire        ddr_we,
    output wire        ddr_ck,
    output wire        ddr_ck_n,
    output wire        ddr_cke,
    output wire        ddr_odt,
    output wire        ddr_reset_n,
    output wire [1:0]  ddr_dm,
    inout  wire [15:0] ddr_dq,
    inout  wire [1:0]  ddr_dqs,
    inout  wire [1:0]  ddr_dqs_n,

    // Ventilador de la Console 60K (FAN_EN, pin AB12 Bank9 1.5V): la placa
    // conmuta los 5V del conector SH1.0 con 1 = ON. Gobernado por fan_ctrl
    // (termometro de anillo de latches, ver fan_ctrl.v / ro_osc.v).
    output wire        fan_en_o

    //output wire SLTSL3

);

// ============================================================================
// GUARDAS de la matriz ENABLE_* (niquelado B, bug #22 del informe): las
// combinaciones rotas COMPILABAN con nets implicitas de 1 bit sin driver
// (el patron que ya mordio en la _40). Ahora fallan en sintesis instanciando
// un modulo inexistente cuyo NOMBRE es el mensaje de error. Coste cero en
// builds sanos.
`ifdef ENABLE_OPL4_WAVE
 `ifndef ENABLE_WAVE_DDR3
    ERROR_ENABLE_OPL4_WAVE_requiere_ENABLE_WAVE_DDR3 u_guarda_def1();
 `endif
 `ifndef ENABLE_WAVE_LOADER
    ERROR_ENABLE_OPL4_WAVE_requiere_ENABLE_WAVE_LOADER u_guarda_def2();
 `endif
 `ifndef ENABLE_OPL4FM
    ERROR_ENABLE_OPL4_WAVE_requiere_ENABLE_OPL4FM u_guarda_def3();
 `endif
`endif
`ifdef ENABLE_WAVE_LOADER
 `ifndef ENABLE_WAVE_DDR3
    ERROR_ENABLE_WAVE_LOADER_requiere_ENABLE_WAVE_DDR3 u_guarda_def4();
 `endif
`endif
`ifdef ENABLE_VRAM_DDR3
 `ifndef ENABLE_V9968_VDP
    ERROR_ENABLE_VRAM_DDR3_requiere_ENABLE_V9968_VDP u_guarda_def5();
 `endif
`endif
// geo3d: cuelga del glue y del motor de comandos del V9968, y solo existe la
// variante con clock enable (sin GEO3D_CE el puerto ce_eng quedaria al aire y
// el motor no avanzaria nunca, sin ningun error de sintesis). En la 60K, ademas,
// no cabe junto al OPL4: el firmware g3d va sin MoonSound.
`ifdef ENABLE_GEO3D
 `ifndef ENABLE_V9968_VDP
    ERROR_ENABLE_GEO3D_requiere_ENABLE_V9968_VDP u_guarda_def6();
 `endif
 `ifndef GEO3D_CE
    ERROR_ENABLE_GEO3D_requiere_GEO3D_CE u_guarda_def7();
 `endif
 `ifdef ENABLE_OPL4FM
    ERROR_ENABLE_GEO3D_no_cabe_con_ENABLE_OPL4FM_en_la_60K u_guarda_def9();
 `endif
`endif
`ifdef GEO3D_CE
 `ifndef ENABLE_GEO3D
    ERROR_GEO3D_CE_sin_ENABLE_GEO3D u_guarda_def8();
 `endif
`endif
// Stubs para builds SIN estos subsistemas (nets que el resto del top consume
// incondicionalmente — sin ellos, net implicita sin driver):
`ifndef ENABLE_CONFIG
    wire config_reset_req = 1'b0;   // warm-reset: sin bloque config no hay peticion
    wire pana41_wr        = 1'b0;   // turbo Panasonic: sin config no hay decode
`endif
`ifndef ENABLE_SDCARD
    wire sd_busy_w = 1'b0;
`endif

initial begin

end
    //`default_nettype none

    //assign SLTSL3 = bus_mreq_disable ^ bus_iorq_disable ^ xffh ^ xffl ^ mapper_read ^ exp_slotx_req_r ^ bios_req ^ subrom_req ^ vdp_csr_n;

    // ===== STANDALONE MERGE: internalized MSX bus signals =====
    // These used to be top-level ports driven/sensed by a real MSX board.
    // Now: data bus is internal, WAIT/INT tied inactive, RESET from button + PLL lock,
    // 3.58MHz CPU clock generated internally. (Ported verbatim from MSXnano/fpga/top.v.)
    wire [7:0] ex_bus_data;          // internal (no external bus); see assign below
    wire ex_bus_wait_n  = 1'b1;      // no external wait
    wire opl4pcm_wait_n;             // _89: /WAIT del motor PCM OPL4 (IN 7Fh)
    wire ex_bus_int_n   = 1'b1;      // INT comes from internal VDP only

    wire clock_locked;
    wire ex_bus_reset_n;
    // Console 60K: los botones S1/S2 son ACTIVOS A NIVEL BAJO (PULL_UP en el CST,
    // reposo=1, pulsado=0 — C64Nano los llama key_*_n). En el TN20K eran activos
    // a nivel ALTO: con el pull-up del 60K, el ~s1 original dejaba ex_bus_reset_n
    // =0 PERMANENTE = todo el core MSX en reset eterno (causa raiz del bring-up
    // muerto 2026-07-07/08). Normalizamos a "press" activo-alto:
    wire s1_press = ~s1;
    wire s2_press = ~s2;
    assign ex_bus_reset_n = ~s1_press && clock_locked;   // s1 pulsado = reset


    // 108 MHz / 30 = 3.6 MHz internal CPU clock (replaces ex_bus_clk_3m6 pin)
    wire ex_bus_clk_3m6;
    reg [4:0] div30_cnt;
    reg clk_3m6_internal;

    // dangling sinks for the (now internal) bus-control nets the old logic still drives
    wire [1:0] ex_msel;
    wire ex_bus_m1_n;
    wire ex_bus_rfsh_n;
    wire ex_bus_mreq_n;
    wire ex_bus_iorq_n;
    wire ex_bus_rd_n;
    wire ex_bus_wr_n;
    wire ex_bus_data_reverse_n;
    wire [7:0] ex_bus_mp;

    //clocks
    // Console 60K: un unico Gowin_PLL (PLLA GW5A) sustituye a las 3 IPs GW2A
    // (rPLL CLK_108P + CLKDIV /4 + CLKDIV /2). clk_108m_n (fase CLKOUTP del
    // rPLL viejo) no tenia consumidores y se ha eliminado.
    wire clk_108m;
    wire clk_135;               // TMDS x5 del HDMI (mismo VCO: 135 = 5 x 27 exacto)
    wire clk_wave375; // _104: 37.5 MHz del PLLA (motor OPL4) — declarado ANTES
                      // de su primer uso (leccion Gowin de los implicitos)
    Gowin_PLL pll_main (
        .clkin  (ex_clk_27m),   // ⚠ en la Console 60K este pin lleva 50 MHz (V22)
        .clkout0(clk_108m),     // 108.000000 MHz (fraccional, exacto)
        .clkout1(clk_54m),      //  54.000000 MHz
        .clkout2(clk_27m),      // v3.0: 27M del PLLA (fase CONOCIDA vs 54/108, como el
                                //  rPLL del TN20K). Ya NO alimenta ningun OSER10 (el
                                //  TMDS vive a 74.25/371.25 en pll_74) -> la restriccion
                                //  que motivo el CLKDIV desaparece con el video 720p.
        .clkout3(clk_135),      // 135.000000 MHz (TMDS; sustituye al CLK_135 del tn_vdp)
        .clkout4(clk_wave375),  // _104: 37.500 MHz (motor OPL4 wave; VCO/36, fase t=0)
        .lock   (clock_locked),
        .mdclk  (ex_clk_27m)    // reloj de init del PLLA (secuencia mDRP)
    );

    // clk_27m = CLKDIV ÷5 del 135 (patrón nestang/z8086/Gowin en GW5A): el par
    // PCLK(27)/FCLK(135) de los OSER10 del TMDS queda alineado POR CONSTRUCCIÓN.
    // Dos salidas independientes del PLLA NO garantizan la fase de arranque de
    // sus divisores → serialización TMDS muerta (bring-up 2026-07-07: z8086
    // funcionaba en la placa y nuestro _06 no; este era el delta restante).
    // v2.4: CLKDIV/5 RESTAURADO (el OSER10 lo exige; _28 lo demostro en placa).
    // Su fase vs 54M es arbitraria -> NADA con bus de CPU debe clockear a 27M:
    // el PSG se movio al dominio 54M (v2.4); el arbitro DH/DL queda como unico
    // frente de fase pendiente (F11) — plan B: cruce en el linebuffer.
    // ================================================================
    // v3.0 FASE 1-REDUX: cadena de video 720p CALCADA de monitorcore
    // (la plantilla oficial de nand2mario para esta placa, validada por
    // Albert 10/10 arranques compilada con NUESTRA toolchain). Cascada
    // 50(pad) -> pll_27 -> 27 -> pll_74 -> 74.25 (pixel) + 371.25 (x5
    // TMDS), PLLA crudas identicas a las suyas. El CLKDIV desaparece:
    // clk_27m del MSX sale ahora del PLLA principal (clkout2, arriba) y
    // el HDMI ya no comparte NADA con el arbol del MSX — el cruce es
    // solo el ring BRAM dual-clock + toggles 2FF de msx2hdmi.
    // ================================================================
    wire clk27_video;           // 27M intermedio de la cascada (SOLO alimenta pll_74)
    wire clk_hdmi;              // 74.25 MHz pixel 720p
    wire clk_hdmi5;             // 371.25 MHz TMDS x5
    wire pll27_lock;            // _87: gatea el reset del PLL DDR3 (calib estable)
    pll_27 pll27_video (
        .clkin  (ex_clk_27m),   // pad 50 MHz
        .clkout0(clk27_video),
        .lock_o (pll27_lock)
    );
    pll_74 pll74_video (
        .clkin  (clk27_video),
        .clkout0(clk_hdmi),
        .clkout1(clk_hdmi5)
    );

    // _84: el OPL3 corre en clk_27m (PLLA principal, HERMANO de clk_54m):
    // cruce host_if emparentado que el STA cronometra (la afifo llevaba
    // ASYNC_REG de Xilinx que Gowin ignora — con PLLs distintos el CDC iba
    // sin blindar: candidato a las escrituras poco fiables de la _82/_83).
    // Sin 3er PLL. El pkg compensa: CLK_DIV_COUNT=545 -> fs 49.541 kHz
    // (+0.05%). pll_3375.v queda en el arbol por si se quiere volver.

    // JTAG→SPI del companion (estilo C64Nano): los pines JTAG se entregan al
    // fabric (SPI del BL616) solo con el PLL en lock y sin petición de JTAG del
    // BL616 (bl616_jtagsel, PULL_UP). Sin término de botón: s2 es el reset MSX
    // y no debe flapear el modo JTAG.
`ifdef ENABLE_WIFI
    // F1 (_73): GPIO28 del BL616 pasa a ser su UART TX (idle ALTO + trafico) ->
    // la mecanica jtagsel/companion queda invalida (el companion-SPI se
    // sacrifica: el teclado sigue por el soft-host USB-A). JTAG fijo en modo
    // JTAG: el flasheo del FPGA via partner queda intacto y sin flapeos.
    assign jtagseln = 1'b0;
`else
`ifdef ENABLE_IOSYS
    // 🚨 CON EL FIRMWARE TANGCORE, V14 YA NO SIGNIFICA "reclamo el JTAG":
    // es el TX de la UART del MCU (GPIO28) a 2 Mbps. Mantener la mecanica
    // C64Nano aqui haria que el fabric arrebatase y soltase los pines JTAG
    // con CADA BIT que mande el MCU -- y son justo los pines por los que el
    // BL616 programa la FPGA.
    // Se le dejan al BL616 y punto. No cuesta nada: el companion SPI que
    // vivia en ellos se mudo al J10 hace tiempo, asi que hoy no hay ni una
    // senal del diseno en esos pads (verificado en el .cst).
    assign jtagseln = 1'b0;
`else
    assign jtagseln = clock_locked & ~bl616_jtagsel;
`endif
`endif

    // ================================================================
    //  VENTILADOR por temperatura, TOMA 2 (_122): en HW la toma 1 no
    //  disparo con el disipador caliente (umbral +30C demasiado alto o
    //  pendiente del anillo menor que la estimada). Albert pide disparo
    //  ~40C: umbral RELATIVO bajado a ~+7-10C sobre el arranque
    //  (K_ON=10/1024 ~1%, K_OFF=5/1024) — con el die tibio deberia
    //  arrancar solo. Fail-safe intacto (anillo muerto -> ON).
    //  TOMA 3 (_123): en HW _122 TAMPOCO disparo con el disipador bien
    //  caliente — la pendiente real del anillo es aun menor. Umbral a
    //  K_ON=5/1024 (~0.5%) y, sobre todo, dbg_cnt del termometro SALE
    //  por el COM11 (4a palabra de la telemetria) para calibrar de una
    //  vez con lecturas reales frio/caliente en vez de seguir adivinando.
    //  TOMA 4 (_124): CALIBRADO con la telemetria de HW _123 — pendiente
    //  real ~6x menor (frio 386400, caliente-que-Albert-quiere-fan
    //  ~385400, WIN 2^17). Umbrales ABSOLUTOS (inmunes al reflasheo en
    //  caliente que envenenaba la baseline relativa) con WIN doblada a
    //  2^18 (menos ruido; cuentas x2: frio ~772800, ON <771600,
    //  OFF >772300).
    // ================================================================
    wire        fan_ro_en, fan_ro_rst;
    wire [19:0] fan_ro_cnt;
    wire [19:0] fan_dbg_cnt;
    //  TOMA 5 (_125): los umbrales ABSOLUTOS de la toma 4 murieron al
    //  rebuild (el anillo de la _124 corria un 8% mas rapido que el de la
    //  _123: la frecuencia depende del placement). Modo RELATIVO con la K
    //  real medida (K_ON=2/1024 = -0.195%, el punto de Albert era -0.26%)
    //  + garantia por tiempo: fan FIJO a los 6 min si no ha disparado.
    // _152: ventilador ~5 grados MAS TARDE + EL DOBLE DE HISTERESIS.
    // Albert reporto DOS cosas: que arranca pronto y que "se enciende y apaga
    // bastante" (ciclado audible, visible en el COM11: la columna fan alterna
    // ON/of cada pocos segundos). Lo segundo es histeresis corta, no umbral.
    // Un paso de K vale 1/1024 = 0.0977% de la cuenta del anillo; con la
    // pendiente REAL medida en placa (~0.0167%/grado, ver cabecera de
    // fan_ctrl.v: 6x menor que la teorica de 0.1%/grado) eso son ~5.9 grados.
    // Subiendo SOLO K_ON se arreglan las dos a la vez: el arranque sube ~5.9
    // grados y la banda pasa de 1 a 2 unidades (~5.9 -> ~11.7 grados), asi que
    // una vez encendido sopla el doble antes de parar y cicla la mitad.
    //   K_ON  2->3 : arranca a ~17.5 grados sobre el frio (antes ~11.7)
    //   K_OFF 1    : para    a  ~5.9 grados sobre el frio (SIN CAMBIO)
    // _173 EXPERIMENTO (peticion de Albert, 03/08): VENTILADOR SIEMPRE ON.
    // Motivo doble: (1) en placa el ventilador NO gira NUNCA, ni siquiera
    // pasados los 360 s de la garantia FORCE_ON_SEC — o sea que o el control
    // no llega al pin o el camino fisico (conector/polaridad/fan) esta mal, y
    // clavar el pin a 1 separa las dos cosas; (2) hay sospecha de margen
    // TERMICO en el arranque (bucle de resets en SCREEN 1 con la placa
    // caliente): con el fan fijo la temperatura deja de ser variable.
    // El fan_ctrl se queda instanciado SOLO como termometro: fan_dbg_cnt
    // sigue saliendo por el COM11 (columna T), su decision se ignora.
    wire fan_en_ctrl;  // decision del control, hoy ignorada (telemetria)
`ifdef ENABLE_FAN_TEMP
    fan_ctrl #(.WIN_CYC(32'd262144), .K_ON(10'd3), .K_OFF(10'd1),
               .FORCE_ON_SEC(32'd360)) u_fanctrl (
        .clk        (clk_27m),
        .reset_n    (clock_locked),
        .ro_en      (fan_ro_en),
        .ro_cnt_rst (fan_ro_rst),
        .ro_cnt     (fan_ro_cnt),
        .fan_en     (fan_en_ctrl),
        .dbg_cnt    (fan_dbg_cnt)
    );
`else
    // DIETA 16/09: ventilador FIJO a ON (decision de Albert). Fuera el control
    // por temperatura y su oscilador de anillo (el que daba los holds del
    // gate). El termometro nunca estuvo calibrado.
    assign fan_en_ctrl = 1'b1;
    assign fan_dbg_cnt = 20'd0;
    assign fan_ro_en   = 1'b0;
    assign fan_ro_rst  = 1'b0;
`endif
    // _175: experimento _173 CERRADO — con el pin a 1 el ventilador giro
    // perfecto en placa (03/08): el camino fisico (AB12/conector/fan) esta
    // BIEN. El "no gira nunca" de las s006/s007 tiene explicacion mundana:
    // sesiones con power-cycle cada 100-200s (up_sec nunca llega a los 360
    // de FORCE_ON_SEC) + baseline envenenada por reflasheo en caliente
    // (leccion _124). Vuelta al control automatico como en la v2.0.
    assign fan_en_o = fan_en_ctrl;
`ifdef ENABLE_FAN_TEMP
    ro_osc u_roosc (
        .ro_en   (fan_ro_en),
        .cnt_rst (fan_ro_rst),
        .cnt_out (fan_ro_cnt)
    );
`else
    assign fan_ro_cnt = 20'd0;
`endif

    // ================================================================
    //  DEBUG BRING-UP 60K — latidos de reloj y estado vital por PMODs
    // ================================================================
    wire [5:0] dbg_video_w;   // sondas de video r2: {reset_w, video_reset, tick_pal, tick_ntsc, vdp_hdmi_reset, pal_mode}
`ifdef VIDEO720
    wire [5:0] dbg_bridge_w;  // v3.1: diagnostico del puente msx2hdmi (a PMOD0)
`endif
    reg [24:0] dbg_cnt50  = 0;  always @(posedge ex_clk_27m) dbg_cnt50  <= dbg_cnt50  + 1'b1;  // XO 50MHz REAL (independiente del PLL)
    reg [23:0] dbg_cnt27  = 0;  always @(posedge clk_27m)    dbg_cnt27  <= dbg_cnt27  + 1'b1;
    reg [24:0] dbg_cnt54  = 0;  always @(posedge clk_54m)    dbg_cnt54  <= dbg_cnt54  + 1'b1;
    reg [25:0] dbg_cnt108 = 0;  always @(posedge clk_108m)   dbg_cnt108 <= dbg_cnt108 + 1'b1;
    reg [26:0] dbg_cnt135 = 0;  always @(posedge clk_135)    dbg_cnt135 <= dbg_cnt135 + 1'b1;

    // PMOD1 = relojes: [0] lock fijo · [1] 50M · [2] 27M · [3] 54M · [4] 108M · [5] 135M(TMDS)
    // (los assigns de dbg_pmod1 viven en el bloque de debug del final del
    //  fichero, junto a los divisores de frame que los alimentan)

    wire clk_enable_27m;
    wire clk_enable_54m;
    reg [1:0] cnt_clk_enable_27m;
    always @ (posedge clk_108m) begin
        cnt_clk_enable_27m <= cnt_clk_enable_27m + 1;
    end
    assign clk_enable_27m = ( cnt_clk_enable_27m == 2'b00 ) ? 1: 0;
    assign clk_enable_54m = ( cnt_clk_enable_27m[0] == 1 ) ? 1: 0;


    wire bus_clk_3m6;
    PINFILTER dn1(
        .clk(clk_54m),
        .reset_n(1),
        .din(ex_bus_clk_3m6),
        .dout(bus_clk_3m6)
    );

    reg bus_clk_3m6_27;
    reg bus_clk_3m6_27_0;
    reg bus_clk_3m6_27_1;
    reg bus_clk_3m6_27_2;
    reg bus_clk_3m6_27_3;
    reg bus_clk_3m6_27_4;
    reg bus_clk_3m6_27_5;
    reg bus_clk_3m6_27_6;

    always @ (posedge clk_27m) begin
        bus_clk_3m6_27_6 <= bus_clk_3m6;
        bus_clk_3m6_27_5 <= bus_clk_3m6_27_6;
        bus_clk_3m6_27_4 <= bus_clk_3m6_27_5;
        bus_clk_3m6_27_3 <= bus_clk_3m6_27_4;
        bus_clk_3m6_27_2 <= bus_clk_3m6_27_3;
        bus_clk_3m6_27_1 <= bus_clk_3m6_27_2;
        bus_clk_3m6_27_0 <= bus_clk_3m6_27_1;
        bus_clk_3m6_27 <= bus_clk_3m6_27_0;
    end

    wire clk_enable_3m6_27;
    wire clk_falling_3m6_27;
    reg bus_clk_3m6_prev_27;
    always @ (posedge clk_27m) begin
        bus_clk_3m6_prev_27 <= bus_clk_3m6_27;
    end
    assign clk_enable_3m6_27 = (bus_clk_3m6_prev_27 == 0 && bus_clk_3m6_27 == 1);
    assign clk_falling_3m6_27 = (bus_clk_3m6_prev_27 == 1 && bus_clk_3m6_27 == 0);

    wire clk_54m;   // Console 60K: generado por pll_main (clkout1); antes Gowin_CLKDIV2 /2

    wire clk_enable_3m6_54;
    wire clk_falling_3m6_54;
    reg bus_clk_3m6_54;
    reg bus_clk_3m6_prev_54;
    always @ (posedge clk_54m) begin
        bus_clk_3m6_54 <= bus_clk_3m6;
        bus_clk_3m6_prev_54 <= bus_clk_3m6_54;
    end
    assign clk_enable_3m6_54 = (bus_clk_3m6_54 == 0 && bus_clk_3m6 == 1);
    assign clk_falling_3m6_54 = (bus_clk_3m6_54 == 1 && bus_clk_3m6 == 0);

    wire bus_wait_n;
    PINFILTER dn2(
        .clk(clk_54m),
        .reset_n(1),
        .din(ex_bus_wait_n),
        .dout(bus_wait_n)
    );

    wire bus_reset_n;
    // (Se probo meter aqui un warm-reset pedido por el lanzador y se REVIRTIO:
    // pulsar S1 -- que hace exactamente eso -- NO recuperaba la maquina, o sea
    // que el problema no era ese. Y tocar bus_reset_n es de las cosas mas caras
    // de equivocar: si el termino se queda pegado, la maquina no arranca nunca.)
    PINFILTER dn3(
        .clk(clk_54m),
        .reset_n(1),
        .din(ex_bus_reset_n & ~config_reset),
        .dout(bus_reset_n)
    );

    // STANDALONE: generate the 3.58MHz CPU bus clock internally (was ex_bus_clk_3m6 pin).
    // 108 MHz / 30 = 3.6 MHz. (Ported verbatim from MSXnano/fpga/top.v.)
    always @(posedge clk_108m or negedge bus_reset_n) begin
        if (~bus_reset_n) begin
            div30_cnt <= 0;
            clk_3m6_internal <= 0;
        end else begin
            if (div30_cnt == 5'd14) begin
                clk_3m6_internal <= ~clk_3m6_internal;
                div30_cnt <= 0;
            end else begin
                div30_cnt <= div30_cnt + 1;
            end
        end
    end
    assign ex_bus_clk_3m6 = clk_3m6_internal;

    wire bus_int_n;
//    PINFILTER dn4(
//        .clk(clk_108m),
//        .reset_n(1),
//        .din(ex_bus_int_n),
//        .dout(bus_int_n)
//    );
    denoise dn4 (
		.data_in (ex_bus_int_n),
		.clock(clk_54m),
		.data_out (bus_int_n)
    );

    reg [7:0] bus_data;
    genvar i;
    generate
        for (i = 0; i <= 7; i++)
        begin: bus_din
            PINFILTER dn(
                .clk(clk_54m),
                .reset_n(1),
                .din(ex_bus_data[i]),
                .dout(bus_data[i])
            );
//            denoise2 dn (
//                .data_in (ex_bus_data[i]),
//                .clock(clk_108m),
//                .data_out (bus_data[i])
//            );
        end
    endgenerate

//    always @ (posedge clk_108m) begin
//        bus_data <= ex_bus_data;
//    end

    // ========================================================================
    // 16/09 (V3.6g): EL MSX NO ARRANCA HASTA QUE LA DDR3 DE LA VRAM HA CALIBRADO
    // ------------------------------------------------------------------------
    // La VRAM del V9968 vive en la DDR3 del SOM y su calibracion es una loteria
    // con reintentos de 335 ms (v9968_ddr3_backend, _131). Hasta hoy NADIE
    // esperaba a `ready`: la secuencia reset1/2/3 soltaba el streamer del pack y
    // el Z80 a los ~120 ms, y si la calibracion iba por el 2o o 3er intento la
    // BIOS escribia la VRAM en el vacio (o el bridge se quedaba esperando un
    // done que no llega) = PANTALLA EN NEGRO SIN LOGO, y la maquina viva por
    // debajo. Como cada dado calibra distinto, unos arrancaban y otros no con el
    // MISMO RTL: el 3557 (v36e) y el 3623 (v36h) se quedaban en negro desde el
    // cargador y arrancaban desde el USB del PC (otra rampa, otro tiempo); el
    // 3593 arrancaba siempre. Puede que la V3.6d nunca tuviera la culpa.
    // Ahora el paso a reset3_n espera a `vddr_ready` (sincronizado a 27 MHz),
    // con un tope de ~5 s (127 pasos de rst_step de ~39 ms) para que una DDR3
    // que no calibre nunca deje arrancar a ciegas como hasta ahora, en vez de
    // dejar la placa muerta.
    // ========================================================================
    wire vddr_ready_por;                       // ready del backend DDR3 (1 sin DDR3)
    reg  [1:0] vddr_rdy_s = 2'b00;             // 2 FF a clk_27m (viene del dominio x1)
    always @(posedge clk_27m) vddr_rdy_s <= {vddr_rdy_s[0], vddr_ready_por};
    // V3.7b: tope de ~10 s (255 pasos de ~39 ms): el motor de reintentos de la
    // DDR3 ya escalona las ventanas y un dado lento (4139: >10 s) calibra sin
    // que el MSX haya arrancado a ciegas y perdido el logo. Sin video no hay
    // nada que hacer antes, asi que esperar no cuesta.
    reg  [7:0] vddr_wait_steps = 8'd0;         // pasos de rst_step esperando (255 = tope)
    // V3.7b: diagnostico del arranque de la DDR3 (puertos 2Ah-2Ch, ver ver_req_r)
    wire [6:0] vddr_att;                       // intentos de calibracion fallidos
    wire [7:0] vddr_calib10, vddr_boot100;     // duracion del intento bueno (10 ms) / arranque (100 ms)
`ifndef ENABLE_V9968_VDP
    // Firmware V9958: sin VRAM en la DDR3 no hay a quien esperar (en el build V9968 los conduce su bloque).
    assign vddr_ready_por = 1'b1;
    assign vddr_att = 7'd0; assign vddr_calib10 = 8'd0; assign vddr_boot100 = 8'd0;
`endif

    //startup logic
    reg reset1_n_ff;
    reg reset2_n_ff;
    reg reset3_n_ff;
    wire reset1_n;
    wire reset2_n;
    wire reset3_n;

    reg [20:0] counter_reset = 0;
    reg [1:0] rst_seq;
    reg rst_step;

    always @ (posedge clk_27m or negedge bus_reset_n) begin
        if (bus_reset_n == 0) begin
            rst_step <= 0;
            counter_reset <= 0;
        end
        else begin
            rst_step <= 0;
            if ( counter_reset <= 21'b100000000000000000000 ) 
                counter_reset <= counter_reset + 1;
            else begin
                rst_step <= 1;
                counter_reset <= 0;
            end
        end
    end

    always @ (posedge clk_27m or negedge bus_reset_n ) begin
        if (bus_reset_n == 0 ) begin
            rst_seq <= 2'b00;
            reset1_n_ff <= 0;
            reset2_n_ff <= 0;
            reset3_n_ff <= 0;
            vddr_wait_steps <= 8'd0;
        end
        else begin
            case ( rst_seq )
                2'b00:
                    if (rst_step == 1 ) begin
                        reset1_n_ff <= 1;
                        rst_seq <= 2'b01;
                    end
                2'b01:
                    if (rst_step == 1) begin
                        reset2_n_ff <= 1;
                        rst_seq <= 2'b10;
                    end
                2'b10:
                    // V3.6g: reset3_n (streamer del pack + Z80) solo cuando la
                    // DDR3 de la VRAM esta calibrada, o tras ~10 s a ciegas (V3.7b).
                    if (rst_step == 1) begin
                        if (vddr_rdy_s[1] || vddr_wait_steps == 8'd255) begin
                            reset3_n_ff <= 1;
                            rst_seq <= 2'b11;
                        end
                        else
                            vddr_wait_steps <= vddr_wait_steps + 8'd1;
                    end
            endcase
        end
    end
    assign reset1_n = reset1_n_ff;
    assign reset2_n = reset2_n_ff;
    assign reset3_n = reset3_n_ff;

    //bus demux
    reg [1:0] msel;
    reg [7:0] bus_mp;
    reg [4:0] mp_cnt;
    wire [15:0] bus_addr;
    assign ex_msel = msel;
    assign ex_bus_mp = bus_mp;

    localparam IDLE = 2'd0;
    localparam LATCH = 2'd1;
    localparam FINISH1 = 2'd3;
    localparam FINISH2 = 2'd2;
    localparam [3:0] TON = 4'd3;
    localparam [3:0] TP = 4'd1; //prefetch time
    reg [1:0] state_demux;
    reg [3:0] counter_demux;
    reg low_byte_demux;
    wire update_demux;
    assign bus_mp = ( low_byte_demux == 0 ) ? bus_addr[15:8] : bus_addr[7:0];
    always @ (posedge clk_108m) begin
        if (~bus_reset_n) begin
            state_demux <= LATCH;
            counter_demux <= 4'd0;
            low_byte_demux <= 0;
        end 
        else begin
            counter_demux = counter_demux + 4'd1;
            casex ({state_demux, counter_demux})
                {IDLE, 4'bxxxx}: begin
                    msel <= 2'b00;
                    counter_demux <= 4'd0;
                    low_byte_demux <= 0;
                    if (update_addr == 1 ) begin
                        state_demux <= LATCH;
                    end
                end
                {LATCH, 4'd1} : begin
                    msel[1] <= 1;
                end
                {LATCH, 4'd1 + TON} : begin
                    msel[1] <= 0;
                end
                {LATCH, 4'd1 + TON + TP} : begin
                    low_byte_demux <= 1;
                end
                {LATCH, 4'd1 + TON + TP + TP} : begin
                    msel[0] <= 1;
                end
                {LATCH, 4'd1 + TON + TP + TP + TON} : begin
                    msel[0] <= 0;
                    msel[1] <= 0;
                    state_demux <= FINISH1;
                end
                {FINISH1, 4'bxxxx}: begin
                    if (update_addr == 0 ) begin
                        state_demux <= IDLE;
                    end
                end
                {FINISH2, 4'bxxxx}: begin
                    if (update_addr == 0 ) begin
                        state_demux <= IDLE;
                    end
                end
            endcase
        end
    end




    //bus isolation
    wire bus_data_reverse;
    wire bus_m1_n;
    wire bus_mreq_n;
    wire bus_iorq_n;
    wire bus_rd_n;
    wire bus_wr_n;
    wire bus_rfsh_n;
    reg [7:0] cpu_din;
    wire [7:0] cpu_dout;
    wire bus_mreq_disable;
    wire bus_iorq_disable;
    wire bus_disable;
    assign ex_bus_m1_n = bus_m1_n;
    assign ex_bus_rfsh_n = bus_rfsh_n;
    assign ex_bus_data_reverse_n = ~ bus_data_reverse;
    //assign ex_bus_data_reverse = bus_data_reverse;
    //assign ex_bus_mreq_n = bus_mreq_n;
    //assign ex_bus_iorq_n = bus_iorq_n;
    //assign ex_bus_rd_n = bus_rd_n;
    //assign ex_bus_wr_n = bus_wr_n;

    assign bus_mreq_disable = 0;
    assign bus_iorq_disable = (
                                0
                        `ifdef ENABLE_V9958
                                || vdp_csr_n == 0 || vdp_csw_n == 0 
                        `endif 
                                ) ? 1 : 0;

    assign bus_disable = bus_mreq_disable | bus_iorq_disable;
//    assign ex_bus_data = ( bus_data_reverse == 1 && slot0_req_w == 0 ) ? cpu_dout : 
//                         ( slot0_req_w == 1 ) ? 8'hff :  8'hzz;
`ifndef SWAP23
    assign ex_bus_data =  ( bus_data_reverse == 1 ) ? cpu_dout : 8'hzz;
`else

    function [1:0] swap;
        input [1:0] entrada;
        begin
            case (entrada)
                2'b00: swap = 2'b00;
                2'b01: swap = 2'b01;
                2'b10: swap = 2'b11;
                2'b11: swap = 2'b10;
                default: swap = 2'b00; // Por seguridad
            endcase
        end
    endfunction

    wire [7:0] cpu_dout_swap;
    assign cpu_dout_swap = { swap(cpu_dout[7:6]), swap(cpu_dout[5:4]), swap(cpu_dout[3:2]), swap(cpu_dout[1:0]) };

    reg ppi_swap;
    always @ (posedge clk_27m) begin
        if (~bus_reset_n) begin
            ppi_swap <= 0;
        end
        else begin
            if (ppi_swap == 0) begin
                if (bus_data_reverse == 1  && ppi_req_w == 1) begin
                    ppi_swap <= 1;
                end
            end
            else begin
                if (bus_data_reverse == 0) begin
                    ppi_swap <= 0;
                end
            end
        end
    end

    assign ex_bus_data =  ( bus_data_reverse == 1  && ppi_swap == 0) ? cpu_dout :
                          ( bus_data_reverse == 1  && ppi_swap == 1) ? cpu_dout_swap : 8'hzz;
`endif

// ===== STANDALONE MERGE: USB joystick (PSG 0xA2/reg14) — ported from MSXnano/fpga/top.v =====
wire psg_req_r;
assign psg_req_r = (bus_addr[7:0] == 8'hA2 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_rd_n == 0) ? 1 : 0;

// Gamepads USB. Antes los servia el companion SPI (el ESP32-S3); desde el
// 25/08 los lee el BL616 y llegan por hid1/hid2 del iosys (comando 9).
wire [7:0] joystick0;
wire [7:0] joystick1;

// Track which PSG register was last latched via I/O A0h
reg [3:0] psg_addr_latch;
always @(posedge clk_54m or negedge bus_reset_n) begin
    if (!bus_reset_n)
        psg_addr_latch <= 4'd0;
    else if (bus_addr[7:0] == 8'hA0 && bus_iorq_n == 0 && bus_wr_n == 0 && bus_m1_n == 1)
        psg_addr_latch <= cpu_dout[3:0];
end

// Seleccion de puerto de joystick: registro 15 del PSG, BIT 6 Y SOLO EL BIT 6.
//   bit6 = 0 -> puerto 1     bit6 = 1 -> puerto 2
//
// ⚠️ CORREGIDO 18/08. Antes esto miraba los bits [7:6] y trataba el bit 7 como
// "seleccionar puerto 2" activo a nivel bajo. El bit 7 del registro 15 NO es
// un selector: es el LED DE KANA. Con el bit 7 en alto (que es lo normal, LED
// apagado) el puerto 2 devolvia 0xFF SIEMPRE, hiciera lo que hiciera el
// software. Por eso el raton no se detectaba, y por eso el joystick USB del
// puerto 2 tampoco podia funcionar.
//
// Verificado contra el One Chip MSX (esemsx3/src/sound/psg/psg.vhd:115-119),
// que lo dice con todas las letras:
//     -- psg register #15 bit6 - joystick select : 0=port-a, 1=port-b
// y en la misma fuente, los pines 8: stra <= regb(4), strb <= regb(5).
reg psg_reg15_port2;
always @(posedge clk_54m or negedge bus_reset_n) begin
    if (!bus_reset_n)
        psg_reg15_port2 <= 1'b0;
    else if (bus_addr[7:0] == 8'hA1 && bus_iorq_n == 0 && bus_wr_n == 0 && bus_m1_n == 1
             && psg_addr_latch == 4'd15)
        psg_reg15_port2 <= cpu_dout[6];
end

// ===== AUTOFIRE (turbo) on the otherwise-unused joystick buttons 3 & 4 =====
// The FPGA-Companion joy byte uses bits 0-5 (dirs + A + B); bits 6/7 carry the
// extra pad buttons 3/4 (unused by the MSX 2-button joystick). While button 3
// is held it pulses TrigA, button 4 pulses TrigB, at ~10 Hz (50 ms ON / 50 ms
// OFF). Each phase must outlast one MSX PSG scan (~1 frame @50/60 Hz) so every
// press AND release is sampled; 50 ms = 2.5-3 frames is safe even on PAL.
// Ported from the goauld+RP2040 fork (there it lived in firmware; here, no
// RP2040 -> it lives in the FPGA on the PSG joystick-injection path).
//   54 MHz * 0.050 s = 2,700,000 cycles per half period.
reg        af_phase = 1'b0;
reg [21:0] af_cnt   = 22'd0;
always @(posedge clk_54m) begin
    if (af_cnt >= 22'd2700000) begin
        af_cnt   <= 22'd0;
        af_phase <= ~af_phase;
    end else begin
        af_cnt   <= af_cnt + 22'd1;
    end
end
// fire = manual press OR (autofire button held AND square-wave high). If the pad
// has no button 3/4 (bits 6/7 stay 0) this reduces to the original behaviour.
wire af_fa0 = joystick0[4] | (joystick0[6] & af_phase);   // joy0 TrigA: manual + btn3 turbo
wire af_fb0 = joystick0[5] | (joystick0[7] & af_phase);   // joy0 TrigB: manual + btn4 turbo
wire af_fa1 = joystick1[4] | (joystick1[6] & af_phase);   // joy1 TrigA
wire af_fb1 = joystick1[5] | (joystick1[7] & af_phase);   // joy1 TrigB

// Companion joy byte (active-high): bit0=Right, bit1=Left, bit2=Down, bit3=Up, bit4=A, bit5=B
// MSX PSG Port A (active-low):      bit0=Up,    bit1=Down,  bit2=Left, bit3=Right, bit4=TrigA, bit5=TrigB
wire [7:0] joy0_msx = {2'b11, ~af_fb0, ~af_fa0, ~joystick0[0], ~joystick0[1], ~joystick0[2], ~joystick0[3]};
wire [7:0] joy1_msx = {2'b11, ~af_fb1, ~af_fa1, ~joystick1[0], ~joystick1[1], ~joystick1[2], ~joystick1[3]};
// ===== RATON MSX (era V3) =====
// Emulado sobre un raton USB de PC. Vive en el PUERTO 2, que es donde lo
// espera el software de MSX, y solo se hace cargo del puerto cuando hay un
// raton USB enchufado; si no lo hay, el puerto 2 sigue siendo joystick como
// siempre. El protocolo entero esta en fpga/src/msx_mouse.v (y su banco en
// tools/mouse_sim). Los drivers detectan el raton solos ejecutando el
// handshake, asi que no hay nada que configurar en el MSX.
wire [7:0] msx_mouse_data;      // lo que el raton presenta en el registro 14
wire       msx_mouse_present;   // hay un raton USB vivo

wire [7:0] psg_joy_data = (!psg_reg15_port2) ? joy0_msx
                                              : (msx_mouse_present ? msx_mouse_data
                                                                   : joy1_msx);

// ===== STANDALONE MERGE: USB keyboard (PPI port B 0xA9 read / port C 0xAA latch) =====
wire ppi_portb_req_r = (bus_addr[7:0] == 8'hA9 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_rd_n == 0) ? 1 : 0;
wire ppi_portc_req_w = (bus_addr[7:0] == 8'hAA && bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0);

// 🚨 PUERTO ABh — REGISTRO DE CONTROL DEL 8255. Faltaba, y por eso el LED de
// CAPS no funcionaba NUNCA (descubierto el 26/08 al no verse en el OSD).
//
// El MSX no enciende el CAPS escribiendo el puerto C entero por AAh: la rutina
// CHGCAP de la BIOS hace `OUT (0ABh),A` con el comando de BIT SET/RESET del
// 8255. Sin decodificar ABh esa escritura se perdia y ppi_port_c[6] se quedaba
// como estuviera. Como su unico consumidor era la tira WS2812 (que no siempre
// esta conectada), el fallo llevaba ahi sin que nadie lo viera.
//
// Formato del comando (bit 7 = 0 lo distingue del comando de MODO, que no nos
// afecta porque el modo del PPI del MSX es fijo):
//     bit 7   = 0   -> bit set/reset
//     bits 3:1      -> que bit del puerto C
//     bit 0         -> 1 = ponerlo, 0 = quitarlo
// Con esto funcionan de golpe los tres usos reales del MSX: LED de CAPS (bit 6),
// click de tecla (bit 7) y motor del casete (bit 4).
wire ppi_ctrl_req_w = (bus_addr[7:0] == 8'hAB && bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0);

// 🚨 LECTURA DEL PUERTO C (AAh) — FALTABA, Y ERA LA CAUSA DE RAIZ.
//
// El 8255 en modo 0 con el puerto C de salida deja RELEER el latch, y la BIOS
// del MSX cuenta con ello: para cambiar de fila de teclado hace
//     IN A,(0AAh) / AND 0F0h / OR fila / OUT (0AAh),A
// o sea LEE, conserva los bits altos (CAPS, click, motor) y devuelve el byte.
//
// Sin camino de lectura, ese IN devolvia FF del bus flotante -> la BIOS se
// quedaba con F0 -> y escribia F0|fila, BORRANDO los tres bits altos en CADA
// barrido del teclado (~60 veces por segundo).
//
// Medido en placa el 26/08 con la sonda del OSD: `ab6 225` (la BIOS SI escribia
// el bit del CAPS por ABh, 225 veces) y `PC FA` (= F0|fila 10) -- el valor
// exacto que predice esta explicacion.
//
// Esto es tambien la causa REAL del bug del motor de casete del MSXnano, que
// alli se parcheo con un registro aparte (`cas_motor_on`): no era solo que
// faltara decodificar ABh, es que ademas le borraban el bit.
wire ppi_portc_req_r = (bus_addr[7:0] == 8'hAA && bus_iorq_n == 0 && bus_m1_n == 1 && bus_rd_n == 0);

wire [3:0] keyboard_addr;
reg [7:0] keyboard_data;
wire [1:12] function_keys;

reg [7:0] ppi_port_c = 8'h00;   // R4: ppi_port_c did not exist in base — created here
always @(posedge clk_54m or negedge bus_reset_n) begin
    if (!bus_reset_n)
        ppi_port_c <= 8'h00;
    else if (ppi_portc_req_w)
        ppi_port_c <= cpu_dout;
    else if (ab_fin && ab_dat[7] == 1'b0)
        ppi_port_c[ab_dat[3:1]] <= ab_dat[0];
end

// 🚨 EL BIT SET/RESET SE APLICA UNA VEZ, AL TERMINAR LA ESCRITURA.
//
// La primera version lo hacia por NIVEL (`if (ppi_ctrl_req_w) ...`), igual que
// la escritura de AAh. Para AAh eso es inofensivo: escribe el byte ENTERO en
// cada flanco y gana el ultimo, que es el estable. Pero aqui el dato elige
// QUE BIT se toca, asi que un valor intermedio inestable escribe un bit AL AZAR
// -- incluyendo los bits 0..3, que son la SELECCION DE FILA DEL TECLADO.
//
// La pista estaba delante y la desprecie: la sonda del 26/08 veia pasar valores
// como 0xD0 y 0xF7, con el bit 7 a uno, o sea comandos de MODO del 8255 que
// ninguna BIOS manda a ese ritmo. Eran datos a medio formar. Con el uso normal
// no se notaba porque la BIOS reescribe constantemente; con INDEV.COM, que
// sondea el hardware a conciencia, la maquina se colgaba.
//
// Ahora se sigue el dato mientras dura la escritura y se aplica UNA sola vez,
// en el flanco de subida de la peticion, con el ultimo valor -- que es el que el
// Z80 mantiene hasta el final del ciclo.
reg       ab_req_d = 1'b0;
reg [7:0] ab_dat   = 8'd0;
wire      ab_fin   = ab_req_d & ~ppi_ctrl_req_w;
always @(posedge clk_54m or negedge bus_reset_n) begin
    if (!bus_reset_n) begin
        ab_req_d <= 1'b0; ab_dat <= 8'd0;
    end else begin
        ab_req_d <= ppi_ctrl_req_w;
        if (ppi_ctrl_req_w) ab_dat <= cpu_dout;
    end
end

// SONDA (26/08): ¿escribe la BIOS en ABh, y con que? Sin esto solo se puede
// adivinar. Se manda en el estado del OSD reaprovechando los dos bytes que
// eran del termometro (retirado por inutil).
assign keyboard_addr = ppi_port_c[3:0];

    // FPGA/bitstream version readable on I/O port 0x2F. The boot menu reads it and
    // warns if you flashed mismatched .fs/.bin (e.g. a v1.8 bitstream + a v1.7 BIOS pack).
    // Encoding 0xMN = version M.N. Bump FPGA_VERSION each release together with the pack.
    //
    // era V3 (18/08): 0x19 -> 0x30. La linea v3 es la version 3.0, la primera
    // sin SSRAM (problema de silicio del GW5AT-60B) y la que estrena el raton
    // MSX sobre raton USB.
    //
    // ⚠️ ESTO VA EMPAREJADO CON EL PACK. El menu de arranque compara este byte
    // con el que espera y AVISA si no cuadra. El fuente del menu NO esta en
    // este repo (docs/ROADMAP.md:39: "traerlo a la carpeta menu/ cuando toque
    // tocarlo"), asi que hasta que se regenere el pack con el menu esperando
    // 0x30, arrancar este bitstream con el pack_bios_v2.1b da un aviso de
    // version desemparejada. Es cosmetico -- el sistema arranca igual -- pero
    // hay que cerrarlo antes de publicar la 3.0.
    // V3.5 (06/09/2026): 0x30 -> 0x35. Ajustes lo muestra como "3.5".
    localparam [7:0] FPGA_VERSION = 8'h38;   // V3.8: OSD con color + actualizar el core desde el MSX (flash_bridge.v)
    // 27/09/2026 (regla de Albert): las lineas Tang solo reciben ARREGLOS y estos suben el tercer digito: 3.7.1, 3.7.2...
    // Puerto #29 (lectura) = FPGA_PATCH; el menu lo imprime tras "M.m" si vale 1..15 (un core sin el puerto devuelve FFh).
    // 3.7.1 = HRA x3 (sprites borde izq., R#26/27 por linea, colision 1/linea) + HMMM SCREEN 2 CMD=1 + menu EXTBIO/ASCII16-X.
    // 3.7.2 = + mandos HID genericos (Report ID, hat, sticks) por los USB-A (usb_pad_rid.v).
    // 3.7.3 = + host USB robusto ante mandos que responden rapido (alineacion al SYNC) y sin IZQUIERDA pegada tras enumerar.
    // 3.7.4 = + mux de lectura de la CPU (cpu_din) por grupos (timing) y navegador ordenado sin ocultos (menu).
    // 3.7.5 = + mando USB-A: un ZLP ya no deja IZQUIERDA clavada (el eje X del byte 0 se decide con el 2o byte; con
    //         Report ID el decodificador SNES suelta sus direcciones). En el menu devolvia 18 atras toda seleccion >= 18.
    //         Y (timing) las escrituras a los puertos de config #40-#46 y al mapper FC-FF con una etapa de registro,
    //         como el #44 de la V3.7: su cruce 54->27 era el peor camino de casi todos los dados rechazados.
    // 3.7.6 = + tres arreglos del upstream de HRA del 29/09 (V9968): el par del puerto 1 se cancela con cualquier lectura y
    // con una escritura al puerto 0 (Fleet Commander II), DIY con el origen arriba (ds4), paso de pixel registrado.
    // 3.8   = 01/10/2026: version NUEVA (Albert, 01/10: "ya sera una version nueva"): el OSD del BL616 con color
    //         (textdisp.v, BSRAM 2048x9 con tabla de atributos por fila) y el estado del core con version, ajustes,
    //         USB e idioma del menu; puente de la flash SPI para actualizar el core sin programador.
    // 3.8.1 = 05/10/2026: arreglo del OPL4: los registros de slot del wavetable se releen bien a la primera por 7Fh.
    // 3.8.2 = 13/10/2026: OPL4 en canon: F8 = 1Bh tras el reset (FM a -9 dB, como el chip), vibrato/tremolo del FM
    //         como el YMF262 y NEW2 tambien con el dato por C5h (los discos del MoonBlaster Wave BASIC driver
    //         callaban); estrena en core el timer parado y el done_d1 de MoonTANG (05/10/2026).
    // 3.8.3 = 14/10/2026: el motor wave del OPL4 como el chip: margen de 24 canales (-15 dB por canal y 19 bits; antes
    //         recortaba y envolvia), TL con LD=0 bien, envolvente (OCT+RC, pasos, ataque), pan a -3 dB/paso y silencio
    //         por debajo de -60 dB; el wave entra x2 (-3 dB por canal frente a la 3.8.2).
    // 3.8.9 = 01/12/2026: el numero de la 138K, con los mismos arreglos. Firmware V9968: HRA! v0.99.2-v0.99.14,
    //         Rescate Atlantida, espejo de la BIOS en la pagina 0 (North & South) y los dos arreglos de VDPREG de HRA!
    //         (TR tras LMCM y LFMC). La 3.8.5-3.8.8 no salieron en el 60K.
    localparam [7:0] FPGA_PATCH   = 8'd9;
    wire ver_req_r = (bus_iorq_n == 1'b0 && bus_m1_n == 1'b1 && bus_rd_n == 1'b0 && bus_addr[7:0] == 8'h2F);
    // 2Fh y 29h en UN solo termino del mux de cpu_din (un escalon mas en esa cadena costo -0,1 ns en el 60K): las dos
    // constantes se eligen por bus_addr[2] (2Fh = ...1111, 29h = ...1001) y la sintesis las pliega por bit.
    wire verpat_req_r = (bus_iorq_n == 1'b0 && bus_m1_n == 1'b1 && bus_rd_n == 1'b0 && bus_addr[7:3] == 5'b00101 && bus_addr[0] == 1'b1 && bus_addr[2] == bus_addr[1]);
    wire [7:0] verpat_data = bus_addr[2] ? FPGA_VERSION : FPGA_PATCH;   // 3.7.x

    // Puerto 0x2E — DIAGNOSTICO DEL RATON. Desde BASIC: PRINT HEX$(INP(&H2E))
    //   bit7 = hay raton USB detectado (typ==2 en alguno de los USB-A)
    //   bit6 = el MSX tiene seleccionado el PUERTO 2 (reg15 bit6)
    //   bit5 = nivel del pin 8 del puerto 2 (reg15 bit5) = el strobe
    //   bit4..2 = fase de la maquina del raton (0..7)
    //   bit1..0 = cuenta de informes USB recibidos (deberia cambiar al mover)
    // Lo que dice cada cosa si el raton no va:
    //   bit7=0            -> el USB no lo ha enumerado como raton
    //   bit7=1, bit6=0    -> el software esta sondeando el PUERTO 1, no el 2
    //   bit5 no cambia    -> el software no mueve el pin 8: no habla el protocolo
    //   bits1..0 quietos  -> el raton USB no envia informes
    wire mdbg_req_r = (bus_iorq_n == 1'b0 && bus_m1_n == 1'b1 && bus_rd_n == 1'b0 && bus_addr[7:0] == 8'h2E);
    wire [7:0] mouse_dbg = {msx_mouse_present, psg_reg15_port2, psgPB[5], msx_mouse_phase, mo_rep_cnt[1:0]};

    // Puerto 0x2D — DIAGNOSTICO DEL LADO USB. PRINT HEX$(INP(&H2D))
    //   bit7   = error de conexion en USB2
    //   bit6   = error de conexion en USB1
    //   bit5-4 = typ de USB2   (0 nada, 1 teclado, 2 RATON, 3 gamepad)
    //   bit3-2 = typ de USB1
    //   bit1-0 = cuenta de informes de CUALQUIER tipo (mueve el raton: si esto
    //            cambia, el USB habla; si no, no llega nada)
    // Este puerto existe porque el 0x2E solo dice "no hay raton" sin decir POR
    // QUE: con el typ a la vista se distingue "no enumerado" de "enumerado como
    // otra cosa" (que es lo que pasaba: los ratones sin subclass Boot se
    // clasificaban como gamepad).
    wire udbg_req_r = (bus_iorq_n == 1'b0 && bus_m1_n == 1'b1 && bus_rd_n == 1'b0 && bus_addr[7:0] == 8'h2D);
    // 28/09 (caza del mando HID 0810 en el 60K): puertos 20h-27h = los 8 bytes del ULTIMO informe del mando USB-A
    // (dbg_hid_report del usb_hid_host con typ 3; en BASIC: FOR I=0 TO 7:PRINT HEX$(INP(&H20+I));" ";:NEXT).
    // Quasi-estatico entre dominios (12 MHz -> 54): vale para mirar, no para jugar.
    wire hidrep_req_r = (bus_iorq_n == 1'b0 && bus_m1_n == 1'b1 && bus_rd_n == 1'b0 && bus_addr[7:3] == 5'b00100);
    wire [7:0] usb_dbg = {usb2_conerr, usb1_conerr, usb2_typ, usb1_typ, any_rep_cnt[1:0]};
    // V3.7b: puertos 2Ah-2Ch = DIAGNOSTICO DEL ARRANQUE DE LA DDR3 (la VRAM). Desde BASIC:
    //   ?INP(&H2C) AND 127  -> intentos de calibracion FALLIDOS (0 = a la primera)
    //   ?INP(&H2C) AND 128  -> 128 = la DDR3 esta calibrada
    //   ?INP(&H2B)*10       -> ms que tardo el intento que calibro (255 = 2,55 s o mas)
    //   ?INP(&H2A)/10       -> segundos del arranque a la calibracion (255 = 25 s o mas)
    // Es la respuesta al negro-desde-el-cargador de los dados 3557/3623/4139/4153.
    wire ddra_req_r = (bus_iorq_n == 1'b0 && bus_m1_n == 1'b1 && bus_rd_n == 1'b0 && bus_addr[7:0] == 8'h2A);
    wire ddrb_req_r = (bus_iorq_n == 1'b0 && bus_m1_n == 1'b1 && bus_rd_n == 1'b0 && bus_addr[7:0] == 8'h2B);
    wire ddrc_req_r = (bus_iorq_n == 1'b0 && bus_m1_n == 1'b1 && bus_rd_n == 1'b0 && bus_addr[7:0] == 8'h2C);
    reg [23:0] vddr_dbg_s1 = 24'd0, vddr_dbg_s2 = 24'd0;   // 2 FF desde el dominio g50 (cuasi-estaticos)
    always @ (posedge clk_54m) begin
        vddr_dbg_s1 <= {vddr_rdy_s[1], vddr_att, vddr_calib10, vddr_boot100};
        vddr_dbg_s2 <= vddr_dbg_s1;
    end
    // El mux de lectura de la CPU (cpu_din) esta al final del modulo, por grupos.


//    wire ex_bus_rd_n_test;
//    wire ex_bus_wr_n_test;
//    wire ex_bus_iorq_n_test;
//    wire ex_bus_mreq_n_test;
    reg ex_bus_rd_n_ff;
    reg ex_bus_wr_n_ff;
    reg ex_bus_iorq_n_ff;
    reg ex_bus_mreq_n_ff;
    localparam IDLE_ISO = 2'd0;
    localparam ACTIVE_ISO = 2'd1;
    localparam WAIT_ISO = 2'd2;
    reg [1:0] state_iso;
    reg [2:0] counter_iso;
    wire io_active;

    //assign ex_bus_rd_n = ( bus_rd_n | ex_bus_rd_n_ff | bus_disable);
    assign ex_bus_rd_n = bus_rd_n;
    //assign ex_bus_wr_n = ( bus_wr_n | ex_bus_wr_n_ff | bus_disable);
    assign ex_bus_wr_n = bus_wr_n;
    assign ex_bus_iorq_n = ( bus_iorq_n | bus_iorq_disable );
    assign ex_bus_mreq_n = ( bus_mreq_n | bus_mreq_disable );
    assign io_active = ( state_iso != IDLE_ISO ) ? 1 : 0;

    always @ ( posedge clk_108m ) begin
        if (~bus_reset_n) begin
            state_iso <= IDLE_ISO;
            ex_bus_rd_n_ff <= 1;
            ex_bus_wr_n_ff <= 1;
        end 
        else begin
            counter_iso = counter_iso + 3'd1;
            casex ({state_iso, counter_iso})
                {IDLE_ISO, 3'bxxx}: begin
                    ex_bus_rd_n_ff <= 1;
                    ex_bus_wr_n_ff <= 1;
                    counter_iso <= 3'd0;
                    if (bus_rd_n == 0 || bus_wr_n == 0 ) begin
                        state_iso <= ACTIVE_ISO;
                    end
                end
                {ACTIVE_ISO, 3'd2} : begin
                    ex_bus_rd_n_ff <= bus_rd_n;
                    ex_bus_wr_n_ff <= bus_wr_n;
                    state_iso <= WAIT_ISO;
                end
                {WAIT_ISO, 3'bxxx} : begin
                    if ( bus_rd_n == 1 && bus_wr_n == 1 ) begin
                        state_iso <= IDLE_ISO;
                    end
                end
            endcase
        end
    end

    // v2.1 60K: declarados AQUI (antes del FSM de waits) para poder alinear la
    // LIBERACION del wait al tren ACTIVO de la CPU en turbo. En el 60K el tren
    // 3m6 nace del dominio 27M (CLKDIV, fase arbitraria) y el 5m4 del 108M:
    // liberar con uno y consumir con el otro = carrera dependiente de fase
    // (en el TN20K ambos dominios salian ALINEADOS del mismo rPLL).
    reg  turbo = 1'b0;
    reg  turbo_eff = 1'b0;   // P1-iter.2: adelantado (el FSM de waits lo consume)
    wire clk_enable_cpu_54;
    wire clk_falling_cpu_54;

`ifdef ENABLE_WAIT
    wire wait_io;
    reg wait_io_ff = 1;

    reg [6:0] wait_cycles;
    reg [6:0] state_wait;
    localparam WAIT_IDLE = 7'd0;
    localparam WAIT_STATE1 = 7'd1;
    localparam WAIT_STATE2 = 7'd3;
    localparam WAIT_STATE3 = 7'd2;
    localparam WAIT_STATE4 = 7'd4;
    localparam WAIT_RELEASE = 7'd5;

    assign wait_io = wait_io_ff;

  `ifndef ENABLE_WAIT_ADAPTIVE
    always @ (posedge clk_54m) begin
        if (~bus_reset_n) begin
            state_wait <= WAIT_IDLE;
            wait_io_ff <= 1;
        end 
        else begin
            case (state_wait)
                WAIT_IDLE: begin
                    // P1-iter.2 (_64): handshake de LECTURA con la SDRAM, SOLO en
                    // turbo (turbo_eff) — a 5.37 los T-states (186ns) ya no tapan
                    // la latencia/contencion de la SDRAM externa (VDP+refresh) y
                    // la CPU leia basura ("se vuelve loco y se cuelga"; la nota
                    // iter.2 del port lo predijo). A 3.58 el termino es INERTE:
                    // camino validado byte-identico.
                    // P1-iter.2b (_66, DEFINITIVA): guard por NIVEL en TODA lectura
                    // SDRAM turbo, ciclos M1 incluidos. Post-mortem de las variantes:
                    //  - iter.2c (_67, flanco): bench 10-12 "MHz" de basura -> lecturas
                    //    corruptas. RETIRADA.
                    //  - iter.2d (_68, eximir M1): NI ARRANCA en turbo -> el T-state del
                    //    freno M1 NO cubre la latencia real de la SDRAM; los fetch salian
                    //    corruptos. RETIRADA.
                    // Moraleja: cuando ram_busy=1 los datos NO estan; no hay margen en el
                    // handshake. Ir mas alla de ~4.3 efectivos exige acelerar el propio
                    // controlador de memoria (P1c), no apostar en el guard.
`ifdef TURBO_SIN_GUARDA_SDRAM
                    // 🧪 sin el termino de ram_busy: queda EXACTAMENTE la
                    // condicion del MSXnano, que llega a 5,36 sin problemas.
                    if ( ram_write == 1 || (ex_bus_iorq_n == 0)&& (bus_rd_n == 0 || bus_wr_n == 0) ) begin
`else
                    if ( ram_write == 1 || (turbo_eff == 1 && bus_mreq_n == 0 && bus_rd_n == 0 && ram_busy == 1) || (ex_bus_iorq_n == 0)&& (bus_rd_n == 0 || bus_wr_n == 0) ) begin  // P2: sin Compatible Mode (= v1.9 nano)
`endif
                        wait_io_ff <= 0;
                        state_wait <= WAIT_STATE1;
                    end
                end
                // P1-iter.2b (_66): medir y liberar con el tren ACTIVO de la CPU
                // (la intencion declarada del v2.1). Con el release fijo a 3m6,
                // cada espera en turbo costaba hasta 280ns (cuantizacion del tren
                // lento) y z80bench leia 4.11 en vez de 5.37 (medido en HW). A
                // 3.58 (turbo_eff=0) las expresiones colapsan al 3m6 original:
                // camino validado byte-identico. OJO: pulsos SIN gatear (los
                // gateados estan parados por el propio wait -> deadlock).
                WAIT_STATE1: begin
                    if ( (turbo_eff ? clk_enable_5m4_54 : clk_enable_3m6_54) == 1 ) begin
                        state_wait <= WAIT_STATE2;
                    end
                end
                // P1-iter.2: en turbo, ademas, NO liberar con la SDRAM ocupada.
                WAIT_STATE2: begin
`ifdef TURBO_SIN_GUARDA_SDRAM
                    if ( (turbo_eff ? clk_falling_5m4_54 : clk_falling_3m6_54) == 1 ) begin
`else
                    if ( (turbo_eff ? clk_falling_5m4_54 : clk_falling_3m6_54) == 1 && (turbo_eff == 0 || ram_busy == 0) ) begin
`endif
                        wait_io_ff <= 1;
                        state_wait <= WAIT_STATE3;
                    end
                end
                WAIT_STATE3: begin
                    if ( bus_rd_n == 1 && bus_wr_n == 1) begin
                        state_wait <= WAIT_IDLE;
                    end
                end
            endcase
        end
    end
  `else
    always @ (posedge clk_54m) begin
        if (~bus_reset_n) begin
            state_wait <= WAIT_IDLE;
            wait_io_ff <= 1;
        end 
        else begin
            case (state_wait)
                WAIT_IDLE: begin
                    if ( (ex_bus_iorq_n == 0 || bus_mreq_n == 0 ) && (bus_rd_n == 0 || bus_wr_n == 0) ) begin
                        wait_io_ff <= 0;
                        wait_cycles <= 7'd6;
                        state_wait <= WAIT_STATE1;
                    end
                end
                WAIT_STATE1: begin
                    wait_cycles <= wait_cycles - 1;
                    if ( wait_cycles == 0 ) begin
                        state_wait <= WAIT_STATE2;
                    end
                end
                WAIT_STATE2: begin
                    if ( ram_busy == 0 && clk_enable_3m6_54 == 1 ) begin
                        state_wait <= WAIT_STATE3;
                    end
                end
                WAIT_STATE3: begin
                    // v2.2: semantica v1.9 restaurada — con la fase 27<->54
                    // alineada (clk27_align) la disciplina original es valida
                    if ( clk_falling_3m6_54 == 1 ) begin
                        wait_io_ff <= 1;
                        state_wait <= WAIT_STATE4;
                    end
                end
                WAIT_STATE4: begin
                    if ( bus_rd_n == 1 && bus_wr_n == 1) begin
                        state_wait <= WAIT_IDLE;
                    end
                end
            endcase
        end
    end
  `endif

`endif

    // v1.9: los wires de cadencia de CPU estan declarados ARRIBA (v2.1) junto
    // al FSM de waits; se asignan en el bloque de turbo de abajo.

`ifdef ENABLE_M1_WAIT
    // ===== STANDALONE M1 wait-state generator (frenado a ~100% MSX) =====
    // A real MSX inserts exactly 1 wait-state in every M1 (opcode-fetch) cycle.
    // The goauld got this from the MSX board via ex_bus_wait_n; standalone tied
    // ex_bus_wait_n=1 (top.v ~95), losing the brake -> CPU ran ~16% too fast.
    //
    // MECHANISM: GATE the CPU clock-enable, do NOT use WAIT_n.
    // The earlier WAIT_n version released the pulse at the T1->T2 boundary, so it
    // was already high when the core sampled WAIT_n inside T2 -> no wait inserted
    // (bench stayed at 116%). Instead we mirror the proven wait_io stall: mask
    // exactly one full CPU-clock period (one clk_enable_cpu_54 + one
    // clk_falling_cpu_54, i.e. the ACTIVE cadence) per M1 opcode fetch. Skipping one
    // removes exactly one T-state of progress = one wait-state, independent of
    // the core's internal T-state sampling. RFSH is T3/T4 with M1_n already high
    // (t80.vhd:1077), so refresh cycles are NOT slowed. clk_54m domain.
    reg  wait_m1 = 1'b1;            // active-high CPU clock-enable allow (0 = stall)
    reg  bus_m1_n_prev_54 = 1'b1;
    reg  m1_active = 1'b0;          // currently inserting the wait for this M1
    reg  m1_masked_en = 1'b0;       // masked one clk_enable pulse this wait
    reg  m1_masked_fall = 1'b0;     // masked one clk_falling pulse this wait

    always @ (posedge clk_54m) begin
        if (~bus_reset_n) begin
            wait_m1          <= 1'b1;
            bus_m1_n_prev_54 <= 1'b1;
            m1_active        <= 1'b0;
            m1_masked_en     <= 1'b0;
            m1_masked_fall   <= 1'b0;
        end else begin
            bus_m1_n_prev_54 <= bus_m1_n;
            if (!m1_active) begin
                // Falling edge of M1_n = new opcode fetch -> start one wait.
                if (bus_m1_n_prev_54 == 1'b1 && bus_m1_n == 1'b0) begin
                    m1_active      <= 1'b1;
                    wait_m1        <= 1'b0;   // stall CPU clock from next cycle
                    m1_masked_en   <= 1'b0;
                    m1_masked_fall <= 1'b0;
                end
            end else begin
                // While stalled (wait_m1==0) the coincident enable/falling pulses
                // are masked out of the CPU clock-enable. Track one of each, then
                // release -> exactly one CPU-clock period (one T-state) inserted.
                // v1.9: tracks the MUXED cadence so the wait is exactly 1 T-state
                // in both 3.6 (normal) and 5.37 (turbo) modes.
                if (clk_enable_cpu_54)  m1_masked_en   <= 1'b1;
                if (clk_falling_cpu_54) m1_masked_fall <= 1'b1;
                if ((m1_masked_en  || clk_enable_cpu_54) &&
                    (m1_masked_fall || clk_falling_cpu_54)) begin
                    wait_m1   <= 1'b1;   // release on next cycle
                    m1_active <= 1'b0;
                end
            end
        end
    end
`endif

    // ===== v1.9-fh: retraso de power-on para el ESP-01S (WiFi) =====
    // El INIT del driver ESP corre en el escaneo de slots ~1-2s tras dar
    // corriente, pero el ESP-01S tarda ~3-5s en arrancar: quedaba instalado
    // "sin ESP" (discovery UNAPI = 0 implementaciones) hasta re-init manual
    // via el setup W. Retener el Z80 en reset ~3s SOLO en el power-on da
    // tiempo al ESP y el INIT lo encuentra a la primera. El contador SATURA
    // y no se re-arma: los soft-reset siguen siendo instantaneos (regla de la
    // megaram) y el coste real es ~1.5-2s extra (el stream de flash ya tapa
    // parte). Sin ENABLE_WIFI no aplica.
    // El LANZADOR POR SPI DEL ESP32-S3 (destinos 2 y 3) se RETIRA el 25/08.
    // Nunca llego a leer la SD de forma fiable y el enlace SPI resulto
    // intermitente; su sustituto es el iosys_bl616 de TangCore por UART, que
    // ya pinta y detecta el core (core_id=77 validado en placa).
    // Con el se van launcher_svc, sdc_bridge, mcu_spi, hid y sysctrl:
    // ~3.325 LUT y ~4.749 registros, y -- lo que mas importa -- CINCO
    // multiplexores que vivian en el bus del V9968, en clk_86.

`ifdef ENABLE_WIFI
    reg [26:0] esp_boot_cnt = 0;
    reg        esp_boot_tmr = 0;
    always @(posedge clk_27m) begin
        if (!esp_boot_tmr) begin
            if (esp_boot_cnt == 27'd81000000)   // ~3.0s @ 27 MHz
                esp_boot_tmr <= 1;
            else
                esp_boot_cnt <= esp_boot_cnt + 1'b1;
        end
    end
    // Sin lanzador, el temporizador vuelve a ser lo que era: dar tiempo al ESP
    // antes de soltar al Z80.
    wire esp_boot_ok = esp_boot_tmr;
`else
    wire esp_boot_ok = 1'b1;
`endif

    // ===== S1990 del turboR (puertos E4h-E7h) =====
    // Se declara aqui porque el mux de lectura de E/S vive mas arriba en el
    // fichero; la instancia va abajo, junto al resto de dispositivos.
    wire [7:0] s1990_dout;
    wire       s1990_req;
    wire       s1990_turbo_set, s1990_turbo_val;

    // ===== Turbo mode toggle (F11) =====
    // Default turbo=0 -> M1 wait active -> ~100% real-MSX speed (3.58MHz behaviour).
    // Press F11 (USB HID usage 0x44 = keyboard[68]) to toggle. v1.9: turbo=1 switches
    // the CPU cadence to 5.37 MHz (WSX-style) while the per-M1 wait STAYS active, like
    // the real T9769 does at 5.37 MHz -> benchmarks report ~5.37 (150%). (The v1.8
    // "bypass M1 wait" turbo stacked on the 5.4 clock read as ~6.2 MHz on HW.)
    // Toggle survives MSX soft-reset; powers on in real-MSX mode. LED5 shows the state.
    // NOTE: F12 is captured by the BL616 FPGA-Companion firmware (its OSD) and never
    // reaches the FPGA, so F11 (which does reach it, verified on HW) is used instead.
    // (reg turbo declarado arriba, v2.1)
    // P1 (receta MSXnano v1.9 ce46ef9): los eventos escriben `turbo` DIRECTO y el
    // conmutado seguro lo hace turbo_eff (mas abajo): limite de T-estado limpio
    // (fix de cadencia del nano, validado en su HW) COMBINADO con el guard de
    // bus/memoria en reposo propio del 60K (SDRAM externa: no conmutar con un
    // acceso en vuelo). El esquema turbo_req anterior queda sustituido.
`ifdef ENABLE_TURBOR_ID
    // clk_27m -> clk_54m. El pulso se convierte en un TOGGLE que sobrevive al
    // cruce; el valor viaja al lado y se muestrea cuando el toggle cambia (para
    // entonces lleva ciclos estable).
    reg s1990_tg = 1'b0, s1990_val_h = 1'b0;
    always @(posedge clk_27m) if (s1990_turbo_set) begin
        s1990_tg    <= ~s1990_tg;
        s1990_val_h <= s1990_turbo_val;
    end
    reg s1990_tg_s1 = 1'b0, s1990_tg_s2 = 1'b0, s1990_tg_s3 = 1'b0;
    reg s1990_val_s1 = 1'b0, s1990_val_s2 = 1'b0;
    always @(posedge clk_54m) begin
        s1990_tg_s1 <= s1990_tg;   s1990_tg_s2 <= s1990_tg_s1;  s1990_tg_s3 <= s1990_tg_s2;
        s1990_val_s1 <= s1990_val_h; s1990_val_s2 <= s1990_val_s1;
    end
`endif

    reg boot_done = 1'b0;   // 1 tras la PRIMERA (fria) salida de reset; sobrevive warm resets
    reg f11_s0  = 1'b0;
    reg f11_s1  = 1'b0;
    reg f11_prev= 1'b0;
    always @ (posedge clk_54m) begin
        f11_s0   <= keyboard[68];   // sync HID F11 state into clk_54m domain
        f11_s1   <= f11_s0;
        f11_prev <= f11_s1;
`ifdef ENABLE_TURBO
        if (f11_s1 & ~f11_prev)     // rising edge = F11 pressed
            turbo <= ~turbo;        // toggle real-MSX <-> turbo
`endif
`ifdef ENABLE_TURBOR_ID
        // Tercera fuente: CHGCPU por el S1990. El software pide "R800" y aqui
        // eso significa turbo. Llega de clk_27m, asi que se cruza por TOGGLE
        // (un pulso de un ciclo de 27 MHz podria no verse desde 54, o verse dos
        // veces). FIJA el valor, no conmuta: el software dice cual quiere.
        if (s1990_tg_s2 != s1990_tg_s3)
            turbo <= s1990_val_s2;
`endif
        // v1.9: control software Panasonic — OUT &H41,n con el dispositivo 8
        // seleccionado (decode pana41_wr junto al bloque config). bit0 activo-bajo:
        // 0 = turbo 5.37 MHz, 1 = 3.58. Puesto tras el F11: si coinciden en el
        // mismo ciclo gana el software (en el T9769 real el puerto es el unico control).
`ifdef ENABLE_TURBO
        if (pana41_wr)
            turbo <= ~cpu_dout[0];
`endif
        // v1.9: "Boot Turbo" persistido (ajuste del menu, puerto #45). Siembra el
        // turbo durante la ventana config_init del stream de flash. Va el ULTIMO
        // del bloque de eventos: domina sobre F11/puerto durante el boot.
        // v1.9b FIX pantalla-negra Save&Reset-con-turbo: el boot-turbo (5.37) SOLO
        // se aplica en arranque en FRIO (boot_done=0). En warm reset -> 3.58 (= un
        // Save&Reset normal); el boot-turbo entra al PROXIMO encendido.
`ifdef ENABLE_TURBO
        if (config_init)
            turbo <= (~boot_done && !s2_press && config_sig[4] == 8'h54) ? 1'b1 : 1'b0;
        // estado conocido de `turbo` en cualquier reset (mirror del cold boot). Ultimo = prioridad.
        if (~bus_reset_n)
            turbo <= 1'b0;
`endif
    end
    // boot_done: se pone a 1 la primera vez que el CPU sale de reset (arranque en
    // frio) y NO se borra nunca (sin clausula de reset -> sobrevive warm resets;
    // GSR lo inicia a 0 al encender). Discriminador frio/warm del boot-turbo.
    always @ (posedge clk_54m)
        if (bus_reset_n & reset3_n & flash_idle & esp_boot_ok & ~config_init)
            boot_done <= 1'b1;   // ~config_init: no marcar boot_done durante la siembra

    // ===== v1.9 Panasonic-WSX turbo: 5.37 MHz CPU cadence =====
    // /20 divider on 108 MHz -> 5.40 MHz base cadence + "period swallow" trim ->
    // EXACT WSX 5.369318 MHz (see below). The sound chips keep the /30
    // clk_enable_3m6_27 (untouched). At turbo=0 the CPU uses the ORIGINAL
    // clk_enable_3m6_54 verbatim (3.58 behaviour byte-identical). NOTE: NO
    // ram_busy handshake yet, so if HW shows corruption during active display,
    // add the handshake (dormant ENABLE_WAIT_ADAPTIVE, top.v ~707) in iter.2.
    //
    // Divisor /20 PURO (mitades de 10 ciclos, pares: fase constante vs clk_54m).
    // NOTA: durante el desarrollo se probo un divisor fraccionario (17x10+1x11,
    // 5.37 directo reformando el reloj) y se descarto; los "cuelgues" que se le
    // atribuyeron resultaron ser un falso contacto del teclado, pero el esquema
    // /20 puro + trago (abajo) es mas simple, conserva las fases 108->54
    // validadas y da el 5.37 EXACTO. Validado en HW (juegos/DOS en turbo).
    reg [4:0] div20_cnt;
    reg       clk_5m4_internal;
    always @(posedge clk_108m or negedge bus_reset_n) begin
        if (~bus_reset_n) begin div20_cnt <= 0; clk_5m4_internal <= 0; end
        else if (div20_cnt >= 5'd9) begin clk_5m4_internal <= ~clk_5m4_internal; div20_cnt <= 0; end
        else div20_cnt <= div20_cnt + 1;
    end
    wire clk_enable_5m4_raw, clk_falling_5m4_raw;
    reg  s5m4_a, s5m4_b;
    always @(posedge clk_54m) begin s5m4_a <= clk_5m4_internal; s5m4_b <= s5m4_a; end
    assign clk_enable_5m4_raw  = (s5m4_b == 0 && s5m4_a == 1);
    assign clk_falling_5m4_raw = (s5m4_b == 1 && s5m4_a == 0);

    // Ajuste EXACTO a 5.37: "trago" de periodo. De cada 176 periodos de 5.4 MHz
    // se enmascara 1 completo (su enable Y su falling, en pareja) ->
    // 5.4 MHz * 175/176 = 5 369 318 Hz = el turbo WSX exacto (315/88 * 1.5 MHz).
    // Mismo mecanismo probado que los waits M1/IO (saltar pulsos de enable en el
    // dominio 54), SIN tocar la forma del reloj 5m4 ni sus fases 108->54. El CPU
    // solo percibe una pausa de 1 T-state cada ~33 us; la alternancia
    // enable/falling se conserva (se traga la pareja completa).
    reg [7:0] pana_per_cnt   = 0;
    reg       pana_skip_pend = 0;   // enmascarando el falling del periodo tragado
    wire      pana_skip_now  = (pana_per_cnt == 8'd175) && clk_enable_5m4_raw;
    always @(posedge clk_54m) begin
        if (~bus_reset_n) begin
            pana_per_cnt   <= 0;
            pana_skip_pend <= 0;
        end else begin
            if (clk_enable_5m4_raw) begin
                if (pana_per_cnt == 8'd175) begin
                    pana_per_cnt   <= 0;
                    pana_skip_pend <= 1;    // el falling de ESTE periodo tambien se traga
                end else
                    pana_per_cnt <= pana_per_cnt + 1'b1;
            end
            if (pana_skip_pend && clk_falling_5m4_raw)
                pana_skip_pend <= 0;
        end
    end
    wire clk_enable_5m4_54  = clk_enable_5m4_raw  & ~pana_skip_now;
    wire clk_falling_5m4_54 = clk_falling_5m4_raw & ~pana_skip_pend;
    // ===== v1.9: conmutado de cadencia SIN glitch =====
    // El mux elige entre dos cadencias de FASE INDEPENDIENTE (3.6 del /30, 5.37
    // del /20). Conmutar sobre `turbo` crudo a mitad de T-estado puede entregar
    // al Z80 dos ENABLE (o dos FALLING) seguidos sin pareja -> opcode mal
    // latcheado -> cuelgue (el F11 en el menu del nano). turbo_eff (el select
    // REAL) solo adopta `turbo` cuando AMBAS cadencias estan bajas Y el CPU no
    // esta en ningun wait (receta v1.9, validada en el TN20K) Y ADEMAS el bus
    // Z80 y la SDRAM estan en reposo (guard 60K: memoria externa, no conmutar
    // con un acceso en vuelo). En reset adopta directo (semilla del boot-turbo).
    wire cadence_safe = (bus_clk_3m6 == 1'b0 && bus_clk_3m6_54 == 1'b0) &&
                        (s5m4_a == 1'b0 && s5m4_b == 1'b0);
    // v1.9b: un warm reset EN CURSO debe CRUZAR la entrada del reset a 3.58
    // (la grabacion en flash tarda decenas de ms con bus_reset_n aun alto).
    wire warm_reset_pending = flash_write_busy | config_reset_req;
    // _177: /WAIT del puerto CPU del V9968 (glue en clk_86) re-sincronizado
    // al dominio del T80 con 2FF. Latencia de asercion total ~60-70ns desde
    // la caida de IORQ — dentro de la ventana de muestreo de WAIT del Z80
    // incluso en turbo (T=186ns). Seguro por diseno: el glue lo gatea al
    // ciclo I/O del VDP y lleva timeout fail-open (~12us); el stall ya no
    // puede matar de hambre al refresco de la SDRAM (autonomo desde _175).
`ifdef ENABLE_V9968_VDP
    wire v68_wait86_n;
    reg [1:0] v68_wait_s = 2'b11;
    always @(posedge clk_54m) v68_wait_s <= {v68_wait_s[0], v68_wait86_n};
    wire vdp_wait54_n = v68_wait_s[1];
`else
    wire vdp_wait54_n = 1'b1;    // el V9958 clasico no mete WAIT al Z80
`endif
    // V3.6: DMA de la SD (sd_dma.sv). frz = CPU congelada con el bus en reposo:
    // el puerto de RAM de la CPU pasa a la DMA por el camino del streamer de la
    // flash (stream_*, mas abajo). Se declaran aqui porque el T80 y el mux de
    // ram_addr los usan antes de la instancia (Gowin crea implicitos de 1 bit).
    wire        dma_frz;
    wire        dma_active;
    wire        dma_rfsh_ok;
    wire        dma_ram_req;
    wire [23:0] dma_ram_addr;       // 24/09/2026: 24 bits (bit 23 = fila 11 de la SDRAM, megaram de 8 MB)
    wire [7:0]  dma_ram_din;
    // (reg turbo_eff adelantado junto al FSM de waits, P1-iter.2)
    always @ (posedge clk_54m) begin
        if (!(bus_reset_n & reset3_n & flash_idle & esp_boot_ok))
            turbo_eff <= turbo;                                 // en reset: sigue a turbo (semilla / 0)
        else if (cadence_safe & wait_io & wait_m1
                 & bus_rd_n & bus_wr_n & bus_mreq_n & ex_bus_iorq_n & (ram_busy == 0))
            turbo_eff <= warm_reset_pending ? 1'b0 : turbo;     // corriendo: 3.58 si hay warm-reset pendiente
    end
    // CPU cadence mux: turbo_eff (conmutado sin glitch) elige 5.37; si no, la 3.6 intacta.
    assign clk_enable_cpu_54  = turbo_eff ? clk_enable_5m4_54  : clk_enable_3m6_54;
    assign clk_falling_cpu_54 = turbo_eff ? clk_falling_5m4_54 : clk_falling_3m6_54;

    // ----- M1-wait fallback (divisor) -----
    // If on real HW the benchmark still does not land near 100% with the WAIT_n
    // brake above, comment out `define ENABLE_M1_WAIT and instead SLOW the CPU
    // clock by changing the 108MHz divider at top.v ~223 from /30 (3.6MHz) to
    // /35 (~3.09MHz): replace `if (div30_cnt == 5'd14)` with a half-period of
    // ~17.5 -> alternate 17/18, e.g.:
    //     reg div_tgl;  // toggles every edge to alternate 17/18
    //     if (div30_cnt == (div_tgl ? 5'd17 : 5'd16)) begin
    //         clk_3m6_internal <= ~clk_3m6_internal; div30_cnt <= 0; div_tgl <= ~div_tgl;
    //     end else div30_cnt <= div30_cnt + 1;
    // This lowers the clock instead of inserting a wait (less authentic, but a
    // guaranteed % knob). Do NOT enable both at once.

    wire update_addr;
    G80a  #(
        .Mode    (0),     // 0 => Z80, 1 => Fast Z80, 2 => 8080, 3 => GB
        //.T2Write (0),     //0 => WR_n active in T3, /=0 => WR_n active in T2
        .IOWait   (1)      // 0 => Single I/O cycle, 1 => Std I/O cycle
    ) cpu1 (
        .RESET_n   (bus_reset_n & reset3_n & flash_idle & esp_boot_ok),
        .CLK_n     (clk_54m),
    `ifdef ENABLE_WAIT
      `ifdef ENABLE_M1_WAIT
        // v1.9: M1 wait is NOT bypassed in turbo (real WSX keeps it at 5.37 MHz);
        // the speed change comes only from the 3.6/5.37 cadence mux.
        .clk_enable (clk_enable_cpu_54 & wait_io & wait_m1 & ~dma_frz),
        .clk_falling (clk_falling_cpu_54 & wait_io & wait_m1 & ~dma_frz),
      `else
        .clk_enable (clk_enable_3m6_54 & wait_io & ~dma_frz),
        .clk_falling (clk_falling_3m6_54 & wait_io & ~dma_frz),
      `endif
    `else
      `ifdef ENABLE_M1_WAIT
        // (inactive branch) v1.9 semantics: cadence mux + M1 wait always on
        .clk_enable (clk_enable_cpu_54 & wait_m1 & ~dma_frz),
        .clk_falling (clk_falling_cpu_54 & wait_m1 & ~dma_frz),
      `else
        .clk_enable (clk_enable_3m6_54 & ~dma_frz),
        .clk_falling (clk_falling_3m6_54 & ~dma_frz),
      `endif
    `endif
    `ifdef ENABLE_WIFI
      `ifndef ENABLE_WAIT_ADAPTIVE
        .WAIT_n    (bus_wait_n & wait_uart & opl4pcm_wait_n & vdp_wait54_n),
      `else
        .WAIT_n    (wait_uart & opl4pcm_wait_n & vdp_wait54_n),
      `endif
    `else
      `ifndef ENABLE_WAIT_ADAPTIVE
        .WAIT_n    (bus_wait_n & opl4pcm_wait_n & vdp_wait54_n),
      `else
        .WAIT_n    (opl4pcm_wait_n & vdp_wait54_n),
      `endif
    `endif
    `ifdef ENABLE_V9958
        .INT_n     (bus_int_n & vdp_int & y8950_int_n & opl4_int_n),  // _81 Y8950 + _108 OPL4
    `else
        .INT_n     (bus_int_n & y8950_int_n & opl4_int_n),
    `endif
        .NMI_n     (1),
        .BUSRQ_n   (1),
        .M1_n      (bus_m1_n),
        .MREQ_n    (bus_mreq_n),
        .IORQ_n    (bus_iorq_n),
        .RD_n      (bus_rd_n),
        .WR_n      (bus_wr_n),
        .RFSH_n    (bus_rfsh_n),
        .HALT_n    ( ),
        .BUSAK_n   ( ),
        .A         (bus_addr),
        .update_addr(update_addr),
        .DI         (cpu_din),
        .DO         (cpu_dout),
        .Data_Reverse (bus_data_reverse)
    );

    //slots decoding
    reg [7:0] ppi_port_a = 8'h00;
    wire ppi_req_r;
    wire ppi_req_w;
    wire [1:0] pri_slot;
    wire [3:0] pri_slot_num;
    wire [3:0] page_num;

    //----------------------------------------------------------------
    //-- PPI(8255) / primary-slot
    //----------------------------------------------------------------
    assign ppi_req_r = (bus_addr[7:0] == 8'ha8 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_rd_n == 0)? 1:0;
    assign ppi_req_w = (bus_addr[7:0] == 8'ha8 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0)? 1:0;

    always @ (posedge clk_27m or negedge bus_reset_n) begin
        if ( bus_reset_n == 0)
            ppi_port_a <= 8'h00;
        else begin
            if (ppi_req_w == 1 ) begin
                ppi_port_a <= cpu_dout;
            end
        end
    end

    //expanded slots 0 & 3
    reg [7:0] exp_slot0;
    wire [1:0] exp_slot0_page;
    wire [3:0] exp_slot0_num;
    reg exp_slot0_req_r;
    reg exp_slot0_req_w;
    reg [7:0] exp_slotx;
    wire [1:0] exp_slotx_page;
    wire [3:0] exp_slotx_num;
    reg exp_slotx_req_r;
    reg exp_slotx_req_w;
    wire xffff;
    reg xffh;
    reg xffl;
    always @ (posedge clk_54m) begin
        xffh <= bus_addr[15:8] == 8'hff;
        xffl <= bus_addr[7:0] == 8'hff;
        exp_slot0_req_w <= ( bus_mreq_n == 0 && bus_wr_n == 0 && xffh == 1 && xffl == 1 && pri_slot_num[0] == 1 ) ? 1: 0;
        exp_slot0_req_r <= ( bus_mreq_n == 0 && bus_rd_n == 0 && xffh == 1 && xffl == 1 && pri_slot_num[0] == 1 ) ? 1: 0;
        exp_slotx_req_w <= ( bus_mreq_n == 0 && bus_wr_n == 0 && xffh == 1 && xffl == 1 && pri_slot_num[SD_SLOT] == 1 ) ? 1: 0;
        exp_slotx_req_r <= ( bus_mreq_n == 0 && bus_rd_n == 0 && xffh == 1 && xffl == 1 && pri_slot_num[SD_SLOT] == 1 ) ? 1: 0;
    end
    //assign xffff = ( bus_addr == 16'hffff ) ? 1 : 0;
    assign xffff = xffh & xffl;

//    assign exp_slotx_req_w = ( bus_mreq_n == 0 && bus_wr_n == 0 && xffff == 1 && pri_slot_num[0] == 1 ) ? 1: 0;
//    assign exp_slotx_req_r = ( bus_mreq_n == 0 && bus_rd_n == 0 && xffff == 1 && pri_slot_num[0] == 1 ) ? 1: 0;

    // slot #0
    always @ (posedge clk_27m or negedge bus_reset_n) begin
        if ( bus_reset_n == 0 )
            exp_slot0 <= 8'h00;
        else begin
            if (exp_slot0_req_w == 1 ) begin
                exp_slot0 <= cpu_dout;
            end
        end
    end

    // slot #3
    always @ (posedge clk_27m or negedge bus_reset_n) begin
        if ( bus_reset_n == 0 )
            exp_slotx <= 8'h00;
        else begin
            if (exp_slotx_req_w == 1 ) begin
                exp_slotx <= cpu_dout;
            end
        end
    end

    // slots decoding
    assign pri_slot = ( bus_addr[15:14] == 2'b00) ? ppi_port_a[1:0] :
                      ( bus_addr[15:14] == 2'b01) ? ppi_port_a[3:2] :
                      ( bus_addr[15:14] == 2'b10) ? ppi_port_a[5:4] :
                                             ppi_port_a[7:6];

    assign pri_slot_num = ( pri_slot == 2'b00 ) ? 4'b0001 :
                          ( pri_slot == 2'b01 ) ? 4'b0010 :
                          ( pri_slot == 2'b10 ) ? 4'b0100 :
                                                  4'b1000;

    assign page_num = ( bus_addr[15:14] == 2'b00) ? 4'b0001 :
                      ( bus_addr[15:14] == 2'b01) ? 4'b0010 :
                      ( bus_addr[15:14] == 2'b10) ? 4'b0100 :
                                                    4'b1000;
    assign exp_slot0_page = ( bus_addr[15:14] == 2'b00) ? exp_slot0[1:0] :
                            ( bus_addr[15:14] == 2'b01) ? exp_slot0[3:2] :
                            ( bus_addr[15:14] == 2'b10) ? exp_slot0[5:4] :
                                                          exp_slot0[7:6];

    assign exp_slot0_num = ( exp_slot0_page == 2'b00 ) ? 4'b0001 :
                           ( exp_slot0_page == 2'b01 ) ? 4'b0010 :
                           ( exp_slot0_page == 2'b10 ) ? 4'b0100 :
                                                         4'b1000;

    assign exp_slotx_page = ( bus_addr[15:14] == 2'b00) ? exp_slotx[1:0] :
                            ( bus_addr[15:14] == 2'b01) ? exp_slotx[3:2] :
                            ( bus_addr[15:14] == 2'b10) ? exp_slotx[5:4] :
                                                          exp_slotx[7:6];

    assign exp_slotx_num = ( exp_slotx_page == 2'b00 ) ? 4'b0001 :
                           ( exp_slotx_page == 2'b01 ) ? 4'b0010 :
                           ( exp_slotx_page == 2'b10 ) ? 4'b0100 :
                                                         4'b1000;

    reg slot0_req_r;
    reg slotx_req_r;
    always @ (posedge clk_54m) begin
        slot0_req_r <= ( bus_mreq_n == 0 && bus_rd_n == 0 && pri_slot_num[0] == 1 ) ? 1 : 0;
        slotx_req_r <= ( ( config_enable_mapper3 == 1 || config_enable_megaram3 == 1 || config_enable_sdcard == 1 ) && bus_mreq_n == 0 && bus_rd_n == 0 && pri_slot_num[SD_SLOT] == 1 ) ? 1 : 0;
    end

`ifdef ENABLE_BIOS
    //bios
    reg bios_req;
    wire [7:0] bios_dout;
    always @ (posedge clk_54m) begin
        // 23/11/2026 (North & South; como la Zynq Z1.4.26): la pagina 0 de los subslots 0-1, 0-2 y 0-3 (vacia, leia FFh) es un espejo de la BIOS.
        // Su cargador de cinta prueba los subslots con ENASLT, deja la pagina 0 del slot 0 en 0-3, restaura solo el A8h y hace EI: con FFh en 0038h, bucle de RST 38h.
        bios_req <= ( bus_mreq_n == 0 && bus_rd_n == 0 && pri_slot_num[0] == 1 && (exp_slot0_num[0] == 1 || page_num[0] == 1)) ? 1 : 0;
    end

    //subrom
    reg subrom_req;
    wire [7:0] subrom_dout;
    always @ (posedge clk_54m) begin
        subrom_req <= ( bus_mreq_n == 0 && bus_rd_n == 0 && pri_slot_num[SD_SLOT] == 1 && page_num[0] == 1 && exp_slotx_num[1] == 1 ) ? 1 : 0;
    end

    //msx logo
    reg msx_logo_req;
    wire [7:0] msx_logo_dout;
    always @ (posedge clk_54m) begin
        msx_logo_req <= ( bus_mreq_n == 0 && bus_rd_n == 0 && page_num[1] == 1 && pri_slot_num[SD_SLOT] == 1 && exp_slotx_num[1] == 1 ) ? 1 : 0;
    end

    //subrom + logo
    reg subrom_logo_req;
    always @ (posedge clk_54m) begin
        subrom_logo_req <= ( bus_mreq_n == 0 && bus_rd_n == 0 && (page_num[0] == 1 || page_num[1] == 1) && pri_slot_num[SD_SLOT] == 1 && exp_slotx_num[1] == 1 ) ? 1 : 0;
    end

    // V3.5: SEGUNDA PAGINA DEL MENU. El menu deja de desempaquetarse en RAM y
    // corre desde ROM como cartucho de 32 KB: pagina 1 (4000-7FFF) = la ROM de
    // siempre del pack (0x6C000, con la FM-BIOS), pagina 2 (8000-BFFF) = una
    // ventana NUEVA de 16 KB en la posicion que ocupaba la primera mitad del
    // driver KANJI (pack 0x70000). El driver KANJI (CALL KANJI de BASIC, slot
    // 0-1) desaparece del MSXimus; la FUENTE kanji (256 KB por puertos) sigue.
    // Misma expresion que subrom_logo_req (slot 3-1) pero solo pagina 2.
    reg menu2_req;
    always @ (posedge clk_54m) begin
        menu2_req <= ( bus_mreq_n == 0 && bus_rd_n == 0 && page_num[2] == 1 && pri_slot_num[SD_SLOT] == 1 && exp_slotx_num[1] == 1 ) ? 1 : 0;
    end


`else

    wire bios_req;
    wire [7:0] bios_dout;
    wire subrom_req;
    wire [7:0] subrom_dout;
    wire msx_logo_req;
    wire [7:0] msx_logo_dout;
    wire menu2_req;
    wire subrom_logo_req;

`endif

    //logo ROM: SIEMPRE (v3.0 — estaba atrapado en ENABLE_WIFI; es del menu, no del WiFi)
`ifdef ENABLE_WIFI

    //wifi driver
    reg wifi_req;
    always @ (posedge clk_54m) begin
        wifi_req <= ( bus_mreq_n == 0 && bus_rd_n == 0 && page_num[1] == 1 && pri_slot_num[0] == 1 && exp_slot0_num[2] == 1 ) ? 1 : 0;
    end
`endif

    //logo ROM (FREE16KB del pack @0x7C000) en slot 0-3 pagina 1: pantalla de
    //marca del menu (rutina+imagen autocontenidas; el menu la llama con CALLF)
    reg logo_req;
    always @ (posedge clk_54m) begin
        logo_req <= ( bus_mreq_n == 0 && bus_rd_n == 0 && page_num[1] == 1 && pri_slot_num[0] == 1 && exp_slot0_num[3] == 1 ) ? 1 : 0;
    end

`ifdef ENABLE_WIFI
    //uart
    wire uart_req;
    wire wait_uart;
    wire [7:0] uart_dout;

    assign uart_req = (bus_addr[7:1] == 7'b0000011 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_rd_n == 0)? 1 : 0; // ESP ports 06-07h

    // F1 (_73): la UART va al BL616 ONBOARD (firmware UNAPI propio, repo
    // BL616-UNAPI-Firmware). RX = pad bl616_jtagsel (V14 <- GPIO28 TX del
    // BL616, PULL_UP = idle UART correcto). TX = pad spi_irqn (U15 -> GPIO27
    // RX del BL616), robado al companion (sacrificado en F1). Baud del core:
    // 27M/31 = 870968; el firmware BL616 va a 869565 (-0.16%).
    wire bl616_uart_tx_w;
    // _95: BUS REGISTRADO (patron _91) — uwifi vive en clk_27m y decodificaba
    // el bus del T80 (lanzado en bajada de 54M) directo: camino de medio
    // ciclo que perdio la loteria de placement en la _95 (p1r1: -0.905 en
    // cpu1/RD->my_rx_state). Flop directo en 27M = cono trivial; el modulo
    // ve el bus 1 ciclo de 27M tarde (37ns, nada frente a los ~560ns del
    // ciclo I/O en turbo). wait_o llega <100ns tras IORQ: el T80 muestrea
    // /WAIT a >=186ns — margen sobrado. Sin tocar wifi_lite.vhd.
    reg        w27_iorq_n, w27_wr_n, w27_rd_n;
    reg [15:0] w27_addr;
    reg [7:0]  w27_din;
    always @(posedge clk_27m) begin
        w27_iorq_n <= bus_iorq_n;
        w27_wr_n   <= bus_wr_n;
        w27_rd_n   <= bus_rd_n;
        w27_addr   <= bus_addr;
        w27_din    <= cpu_dout;
    end
    wifi uwifi (
        .clk_i      (clk_27m),
        .wait_o     (wait_uart),
        .reset_i    (bus_reset_n),
        .iorq_i     (w27_iorq_n),
        .wrt_i      (w27_wr_n),
        .rd_i       (w27_rd_n),
`ifdef WIFI_PMOD_TEST
        .rx_i       (uart_pmod_rx),          // TEST: RX por PMOD1 D22 (CH340 TX / PC-de-ESP)
`elsif ENABLE_WIFI_ESP32
        .rx_i       (esp_rx_i),              // _153c: J10 pin 16 (N17) <- ESP32-C6 IO16
`else
        .rx_i       (bl616_jtagsel),         // onboard: V14 <- BL616 IO28 TX
`endif
        .tx_o       (bl616_uart_tx_w),
        .adr_i      (w27_addr),
        .db_i       (w27_din),
        .db_o       (uart_dout),
        .dbg_overflow_o (wifi_ovf_p),
        .dbg_underrun_o (wifi_unr_p)
    );

    // ===== V3.1: CAZA DE LAS DESCARGAS CORRUPTAS =====
    // Los DOS unicos mecanismos de perdida, contados por separado porque cada
    // uno apunta a un culpable distinto:
    //   OVERFLOW = el ESP escribio con la FIFO llena -> byte TIRADO. Hasta
    //              ahora esto era INVISIBLE (fifo.vhd tiraba el byte sin
    //              dejar rastro). Si sube: falta control de flujo en el
    //              enlace, y migrar al S3 SE LO LLEVA PUESTO.
    //   UNDERRUN = el Z80 leyo y no habia datos. Si sube y el fichero sale
    //              con bloques a CERO pero alineado -- que es la firma
    //              observada (Fleet cada 25 sectores, Aleste cada 49) --
    //              entonces el driver UNAPI esta entregando ceros sin avisar,
    //              y el bug es del lado MSX.
    // Si NO sube ninguno, los dos mecanismos quedan descartados de golpe.
    wire wifi_ovf_p, wifi_unr_p;
    reg [15:0] wifi_ovf_cnt = 16'd0;
    reg [15:0] wifi_unr_cnt = 16'd0;
    reg        wifi_ovf_d = 1'b0, wifi_unr_d = 1'b0;
    always @(posedge clk_27m) begin
        wifi_ovf_d <= wifi_ovf_p;
        wifi_unr_d <= wifi_unr_p;
        if (wifi_ovf_p && !wifi_ovf_d) wifi_ovf_cnt <= wifi_ovf_cnt + 16'd1;
        if (wifi_unr_p && !wifi_unr_d) wifi_unr_cnt <= wifi_unr_cnt + 16'd1;
    end

`endif 

    //rtc
    wire rtc_req_r;
    wire rtc_req_w;
    wire [7:0] rtc_dout;
    assign rtc_req_w = (bus_addr[7:1] == 7'b1011010 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0)? 1 : 0; // I/O:B4-B5h   / RTC
    assign rtc_req_r = (bus_addr[7:1] == 7'b1011010 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_rd_n == 0)? 1 : 0; // I/O:B4-B5h   / RTC

    rtc rtc1(
        .clk21m(clk_27m),
        .reset(0),
        .clkena(clk_enable_3m6_27),
        .req(rtc_req_w | rtc_req_r),
        .ack(),
        .wrt(rtc_req_w),
        .adr(bus_addr),
        .dbi(rtc_dout),
        .dbo(cpu_dout)
    );

    //vdp
	wire vdp_csw_n; //VDP write request
	wire vdp_csr_n; //VDP read request	
    wire [7:0] vdp_dout;
    wire vdp_int;
    wire WeVdp_n;
    wire [16:0] VdpAdr;
    wire [15:0] VrmDbi;
    wire [7:0] VrmDbo;
    wire VideoDHClk;
    wire VideoDLClk;
    //decode del VDP: 98-9Bh
    wire vdp_io_hit;
`ifdef ENABLE_V9968_VDP
    // _140 ESPEJO 88-8Bh: la demo ru66-v9968-demo y el software de cartucho
    // V9968 EXTERNO hablan SOLO por 88-8Bh (nunca 98-9B). En HW real son dos
    // chips (V9968 externo en 88-8B + VDP interno en 98-9B, "switch to the
    // V9968 display"); en el MSXimus el V9968 YA ES el VDP interno, asi que
    // aliasamos AMBOS rangos al mismo chip. Se ignora bus_addr[4]: 98-9B
    // (bit4=1) y 88-8B (bit4=0) son las UNICAS combinaciones con [7:5]=100 y
    // [3:2]=10 (0x88-8B libre en el MSXimus; vecinos PSG A0-A2/PPI A8-AA/
    // Y8950 C0-C1). mode = bus_addr[1:0] es identico en ambos rangos, asi
    // que el glue recibe el mismo puerto; BIOS/DOS siguen en 98-9B intactos.
    // 15/09 (gen C de HRA, ceeecd7): + puerto #4 = 9Ch (y su espejo 8Ch): flags de
    // interrupcion y el bit 7 que desbloquea R#20/R#21. 9Dh-9Fh/8Dh-8Fh siguen fuera.
`ifdef ENABLE_GEO3D
    // geo3d (como la Zynq y la 138K): + 9Dh (indice/estado) y 9Fh (datos) del
    // coprocesador 3D = mode 5 y 7 del glue; geo3d_bus se los queda (hit) y al VDP
    // no le llega el valid de esos. 9Eh/8Eh siguen fuera; 8Dh/8Fh, espejos del
    // geo3d como en la Zynq (las demos de renatus lo buscan junto al V9968 de 88h).
    // La lectura vuelve por el mismo vdp_csr_n -> vdp_dout.
    assign vdp_io_hit = ( bus_addr[7:5] == 3'b100 && (bus_addr[3:2] == 2'b10 || bus_addr[3:0] == 4'b1100) )
                     || ( bus_addr[7:5] == 3'b100 && bus_addr[3:2] == 2'b11 && bus_addr[0] );
`else
    assign vdp_io_hit = ( bus_addr[7:5] == 3'b100 && (bus_addr[3:2] == 2'b10 || bus_addr[3:0] == 4'b1100) );
`endif
`else
    assign vdp_io_hit = ( bus_addr[7:2] == 6'b100110 );
`endif
    assign vdp_csw_n = (vdp_io_hit == 1 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0)? 0:1; // VDP write
    assign vdp_csr_n = (vdp_io_hit == 1 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_rd_n == 0)? 0:1; // VDP read

`ifdef ENABLE_V9968_VDP  // ==================== ENABLE_V9968_VDP ====================
    // F1 V9968: el VDP de HRA! (fpga/v9968, parche tag+eco) sustituye al
    // v9958_top ENTERO. VRAM en la SDRAM compartida via shim (contrato 8
    // ciclos) + bridge CDC al puerto wv2 de memory.v. Video: puente 800px
    // msx2hdmi_v9968 (ring BRAM, back-end TMDS intacto). v1: NTSC (la
    // geometria 50Hz del V9968 esta sin medir; pal_mode=0).

    // ---- reloj maestro 85.909 MHz (27 x 35/11, 0 ppm vs 24x colorburst) ----
    wire clk_86, pll86_lock;
    pll_86 pll86_vdp ( .clkout0(clk_86), .lock(pll86_lock), .clkin(clk27_video) );

    // _125b: syn_maxfan — rst86_n abanica a TODO el dominio clk_86 (shim +
    // core V9968) y su ultima etapa aparecio como migaja de -0.063 en el
    // roll P235 (rst86_sync[3] -> CEs de pfq). La replica de la herramienta
    // (identica por construccion) acorta las redes del arbol de reset.
    (* syn_maxfan = 16 *) reg [3:0] rst86_sync = 4'd0;
    always @(posedge clk_86) rst86_sync <= {rst86_sync[2:0], bus_reset_n & pll86_lock};
    wire rst86_n = rst86_sync[3];

    // ---- glue bus T80 -> valid/ready (una transaccion por ciclo I/O) ----
    wire [2:0] v68_bus_address;
    wire       v68_ioreq, v68_write, v68_valid, v68_ready;
    wire [7:0] v68_wdata, v68_rdata;
    wire       v68_rdata_en;
    v9968_cpu_glue u_v68glue (
        .clk_86(clk_86), .rst_n(rst86_n),
        .csw_n(vdp_csw_n), .csr_n(vdp_csr_n),
        .mode(bus_addr[2:0]), .cdo(cpu_dout), .cdi_r(vdp_dout),   // [2] = puerto #4 (9Ch)
        .wait_n(v68_wait86_n),   // _177: /WAIT del puerto CPU del V9968
        .bus_address(v68_bus_address), .bus_ioreq(v68_ioreq),
        .bus_write(v68_write), .bus_valid(v68_valid), .bus_ready(v68_ready),
        .bus_wdata(v68_wdata), .bus_rdata(v68_rdata), .bus_rdata_en(v68_rdata_en)
    );

    // ---- el V9968 ----
    wire [17:2] v68_vram_address;
    wire        v68_vram_write, v68_vram_valid, v68_vram_refresh;
    wire [31:0] v68_vram_wdata, v68_vram_rdata;
    wire [3:0]  v68_vram_mask;
    wire [4:0]  v68_vram_tag, v68_vram_rtag;
    wire        v68_vram_rdata_en;
    wire        v68_vram_stall;
    wire        v68_hs, v68_vs, v68_de;
    wire [7:0]  v68_r8, v68_g8, v68_b8;
    // 🏆 AQUI VIVIAN CINCO MULTIPLEXORES, y estaban EN clk_86 -- el reloj por
    // el que llevamos toda la sesion peleando picosegundos. Los ponia el
    // lanzador del S3 para robarle el bus del VDP al Z80. Retirado el lanzador,
    // el camino queda directo: los alias los pliega la sintesis y el
    // instanciado de abajo no se toca.
    wire [2:0] v68_addr_mx  = v68_bus_address;
    wire       v68_ioreq_mx = v68_ioreq;
    wire       v68_write_mx = v68_write;
    wire       v68_valid_mx = v68_valid;
    wire [7:0] v68_wdata_mx = v68_wdata;

`ifdef ENABLE_GEO3D
    // ---- geo3d (Alex Moncks, MIT; fpga/geo3d/): coprocesador 3D en 9Dh/9Fh ----
    // El mismo enganche que la 138K (y la Zynq): cuelga del bus valid/ready del
    // glue, geo3d_bus se queda los accesos con mode 5/7 (hit) y el VDP no ve su
    // valid; en las lecturas responde el que emite rdata_en (son exclusivos). Sus
    // LINE/LRMM entran en vdp_command por ext_cmd_* solo con CE = 0. Sin accesos a
    // 9Dh/9Fh el V9968 es el de siempre bit a bit.
    // El motor va a clk_86 con un clock enable 1/2 (GEO3D_CE), sin cruce de reloj;
    // entre registros con CE el SDC da 2 ciclos de setup y 1 de hold
    // (constraints/msx_geo3d.sdc).
    wire       v68_valid_vdp, v68_ready_vdp, v68_rdata_en_vdp;
    wire [7:0] v68_rdata_vdp;
    wire       geo_cmd_wr, geo_cmd_ce, geo_cmd_fill_span;
    wire [5:0] geo_cmd_num;
    wire [7:0] geo_cmd_data;
    wire       geo_hit, geo_ready, geo_rdata_en, geo_busy;
    wire [7:0] geo_rdata;

    // reset local: una etapa propia detras de rst86_n; el lado motor lo vuelve a
    // registrar con CE dentro de geo3d_bus (rst_e).
    reg        geo_rst_n = 1'b0;
    always @(posedge clk_86) geo_rst_n <= rst86_n;
 `ifdef GEO3D_CE
    // CE del motor: cinco replicas, una por grupo de registros (ver geo3d_bus.v).
    // syn_preserve: son equivalentes y la sintesis las fundiria. Todas cargan
    // ~geo_ce_m, asi que van en fase por construccion. Fuera de u_geo3d a
    // proposito: los patrones del SDC (u_geo3d/...) no las cogen como origen de
    // multiciclo (cambian cada ciclo).
    reg        geo_ce_m /* synthesis syn_preserve = 1 */ = 1'b0;
    reg  [4:0] geo_ce   /* synthesis syn_preserve = 1 */ = 5'd0;
    always @(posedge clk_86) begin
        geo_ce_m <= ~geo_ce_m;
        geo_ce   <= {5{~geo_ce_m}};
    end
 `endif

    geo3d_bus u_geo3d (
        .clk(clk_86), .clk_eng(clk_86),   // GEO3D_CE: el motor tambien a clk_86, avanza con ce_eng
 `ifdef GEO3D_CE
        .ce_eng(geo_ce),
 `endif
        .reset_n(geo_rst_n),
        .bus_address(v68_addr_mx), .bus_ioreq(v68_ioreq_mx), .bus_write(v68_write_mx),
        .bus_valid(v68_valid_mx), .bus_wdata(v68_wdata_mx),
        .hit(geo_hit), .bus_ready(geo_ready), .bus_rdata(geo_rdata), .bus_rdata_en(geo_rdata_en),
        .cmd_wr(geo_cmd_wr), .cmd_num(geo_cmd_num), .cmd_data(geo_cmd_data), .cmd_fill_span(geo_cmd_fill_span),
        .cmd_ce(geo_cmd_ce),
        .run_busy(geo_busy)
    );
    assign v68_valid_vdp = v68_valid_mx & ~geo_hit;
    assign v68_ready     = geo_hit ? geo_ready : v68_ready_vdp;
    assign v68_rdata     = geo_rdata_en ? geo_rdata : v68_rdata_vdp;
    assign v68_rdata_en  = geo_rdata_en | v68_rdata_en_vdp;
`endif

    vdp u_v9968 (
        .reset_n(rst86_n), .clk(clk_86), .initial_busy(1'b0),
        .bus_address(v68_addr_mx), .bus_ioreq(v68_ioreq_mx), .bus_write(v68_write_mx),
`ifdef ENABLE_GEO3D
        .bus_valid(v68_valid_vdp), .bus_ready(v68_ready_vdp),
        .bus_wdata(v68_wdata_mx), .bus_rdata(v68_rdata_vdp), .bus_rdata_en(v68_rdata_en_vdp),
`else
        .bus_valid(v68_valid_mx), .bus_ready(v68_ready),
        .bus_wdata(v68_wdata_mx), .bus_rdata(v68_rdata), .bus_rdata_en(v68_rdata_en),
`endif
        .int_n(vdp_int),
        .vram_address(v68_vram_address), .vram_write(v68_vram_write),
        .vram_valid(v68_vram_valid), .vram_wdata(v68_vram_wdata),
        .vram_wdata_mask(v68_vram_mask),
        .vram_rdata(v68_vram_rdata), .vram_rdata_en(v68_vram_rdata_en),
        .vram_tag(v68_vram_tag), .vram_rtag(v68_vram_rtag),
        .vram_stall(v68_vram_stall),
        .vram_refresh(v68_vram_refresh),
        .display_hs(v68_hs), .display_vs(v68_vs), .display_en(v68_de),
        .display_r(v68_r8), .display_g(v68_g8), .display_b(v68_b8),
        .force_highspeed(1'b0), .button(2'b00),
`ifdef ENABLE_GEO3D
        .ext_cmd_wr(geo_cmd_wr), .ext_cmd_num(geo_cmd_num), .ext_cmd_data(geo_cmd_data), .ext_cmd_fill_span(geo_cmd_fill_span), .ext_cmd_ce(geo_cmd_ce),   // geo3d
`else
        .ext_cmd_wr(1'b0), .ext_cmd_num(6'd0), .ext_cmd_data(8'd0), .ext_cmd_fill_span(1'b0), .ext_cmd_ce(),   // sin geo3d: el VDP de siempre
`endif
        .pulse0(), .pulse1(), .pulse2(), .pulse3(),
        .pulse4(), .pulse5(), .pulse6(), .pulse7()
    );

    // ---- shim VRAM (contrato 8 ciclos) + bridges CDC 85.9<->108 ----
    // _120: DOS canales — las lecturas de palabra piden las dos mitades en
    // paralelo (bk por wv2, bk2 por wv3): los modos de 256B/linea (SC7/8/12)
    // consumen 1 palabra/730ns y un canal solo daba ~800ns.
    wire [31:0] v68dbg_miss, v68dbg_bka, v68dbg_bkb;   // _121diag → COM11
    wire [31:0] v68dbg_park;                           // _124: park del shim
    wire [31:0] v68dbg_drops;                          // _154: {s1_pfq, wq_full} — drops reales
    wire        v68bk_req, v68bk_we, v68bk_done_t;
    wire [21:0] v68bk_addr;
    // _148 FIX B: el shim escribe PALABRAS de 32b con mascara de bytes (1 op de
    // backend por palabra en vez de hasta 4). Ver v9968_vram_shim.v.
    wire [31:0] v68bk_wdata;
    wire [3:0]  v68bk_wmask;
    wire [15:0] v68bk_rword;
    wire        v68bk2_req, v68bk2_done_t;
    wire [21:0] v68bk2_addr;
    wire [15:0] v68bk2_rword;
    v9968_vram_shim #(.VRAM_BASE(22'h280000), .SPC(1)) u_v68shim (     // SPC = 1: cache de sprites (Space Manbow). Cabe desde que el ring de msx2hdmi_v9968 va en tres trozos (36 -> 22 BSRAM, 11/11/2026)
        .clk_vdp(clk_86), .rst_n(rst86_n),
        .vram_address(v68_vram_address), .vram_write(v68_vram_write),
        .vram_valid(v68_vram_valid), .vram_wdata(v68_vram_wdata),
        .vram_wdata_mask(v68_vram_mask), .vram_tag(v68_vram_tag),
        .vram_rdata(v68_vram_rdata), .vram_rdata_en(v68_vram_rdata_en),
        .vram_rtag(v68_vram_rtag),
        .bk_req(v68bk_req), .bk_we(v68bk_we), .bk_addr(v68bk_addr),
        .bk_wdata(v68bk_wdata), .bk_wmask(v68bk_wmask),
        .bk_rword(v68bk_rword), .bk_done_t(v68bk_done_t),
        .bk2_req(v68bk2_req), .bk2_addr(v68bk2_addr),
        .bk2_rword(v68bk2_rword), .bk2_done_t(v68bk2_done_t),
        .vram_stall(v68_vram_stall),
        .diag(),
        .dbg_miss(v68dbg_miss), .dbg_bka(v68dbg_bka), .dbg_bkb(v68dbg_bkb),
        .dbg_park(v68dbg_park),
        .dbg_drops(v68dbg_drops)
    );
`ifdef ENABLE_VRAM_DDR3
    // ==== EXPERIMENTO _128X: la VRAM del V9968 vive en la DDR3 del SOM ====
    // Los MISMOS bridges CDC, con el lado far a clk_x1 (74.25, lo genera la
    // IP DDR3) y hablando con v9968_ddr3_backend en vez de memory.v. Los
    // puertos wv2/wv3 de memory.v quedan inertes (reqs a 0, abajo). El shim
    // NO se toca. ADVERTENCIA saga _94-_103: la DDR3 de esta placa es
    // analogicamente marginal (loteria de calibracion) — telemetria
    // vddr_diag en cnt_c[23:16] del COM11.
    wire        vddr_clk_x1;
    wire        vddr_a_req, vddr_a_we, vddr_b_req;
    wire [21:0] vddr_a_addr, vddr_b_addr;
    wire [31:0] vddr_a_wdata;      // _148 FIX B: palabra de 32b + mascara
    wire [3:0]  vddr_a_wmask;
    wire [15:0] vddr_a_dout, vddr_b_dout;
    wire        vddr_a_done, vddr_b_done;
    wire        vddr_ready;
    wire [7:0]  vddr_diag;
    assign vddr_ready_por = vddr_ready;    // V3.6g: la secuencia de arranque espera a esto
    wire [31:0] vddr_ops;      // _129b: {lecturas[31:16], escrituras[15:0]}

    v9968_sdram_bridge u_v68bridge (
        .clk_vdp(clk_86), .rst_n(rst86_n),
        .bk_req(v68bk_req), .bk_we(v68bk_we), .bk_addr(v68bk_addr),
        .bk_wdata(v68bk_wdata), .bk_wmask(v68bk_wmask),
        .bk_rword(v68bk_rword), .bk_done_t(v68bk_done_t),
        .clk_108m(vddr_clk_x1),
        .wv2_req(vddr_a_req), .wv2_we(vddr_a_we), .wv2_addr(vddr_a_addr),
        .wv2_wdata(vddr_a_wdata), .wv2_wmask(vddr_a_wmask),
        .wv2_dout(vddr_a_dout), .wv2_done(vddr_a_done)
    );
    v9968_sdram_bridge u_v68bridge2 (
        .clk_vdp(clk_86), .rst_n(rst86_n),
        .bk_req(v68bk2_req), .bk_we(1'b0), .bk_addr(v68bk2_addr),
        .bk_wdata(32'd0), .bk_wmask(4'd0),
        .bk_rword(v68bk2_rword), .bk_done_t(v68bk2_done_t),
        .clk_108m(vddr_clk_x1),
        .wv2_req(vddr_b_req), .wv2_we(), .wv2_addr(vddr_b_addr),
        .wv2_wdata(), .wv2_wmask(), .wv2_dout(vddr_b_dout), .wv2_done(vddr_b_done)
    );

    v9968_ddr3_backend u_vddr3 (
        .a_req(vddr_a_req), .a_we(vddr_a_we), .a_addr(vddr_a_addr),
        .a_wdata(vddr_a_wdata), .a_wmask(vddr_a_wmask),
        .a_dout(vddr_a_dout), .a_done(vddr_a_done),
        .b_req(vddr_b_req), .b_addr(vddr_b_addr),
        .b_dout(vddr_b_dout), .b_done(vddr_b_done),
        .clk_x1_out(vddr_clk_x1), .ready(vddr_ready), .diag(vddr_diag),
        .dbg_ops(vddr_ops),        // _129b: {lecturas, escrituras} servidas
        .dbg_att(vddr_att), .dbg_calib_10ms(vddr_calib10), .dbg_boot_100ms(vddr_boot100),   // V3.7b
        .recal_req(1'b0),
        .clk_27(clk27_video),      // misma topologia que wave_ddr3/_86
        // _130 FIDELIDAD nand2mario: clk/mdclk del controlador desde el PAD
        // de 50MHz, EXACTAMENTE como su ddr3_framebuffer (probado con imagen
        // en esta placa). (La _128Z probo clk_54m del PLL — tambien calibro;
        // la teoria pad-vs-PLL de alanswx no era LA variable: lo decisivo
        // era darle TIEMPO a la calibracion. Fidelidad total = pad.)
        .clk_g50(ex_clk_27m),
        .pll27_lock(pll27_lock),
        .ddr_addr(ddr_addr), .ddr_bank(ddr_bank), .ddr_cs(ddr_cs),
        .ddr_ras(ddr_ras), .ddr_cas(ddr_cas), .ddr_we(ddr_we),
        .ddr_ck(ddr_ck), .ddr_ck_n(ddr_ck_n), .ddr_cke(ddr_cke),
        .ddr_odt(ddr_odt), .ddr_reset_n(ddr_reset_n), .ddr_dm(ddr_dm),
        .ddr_dq(ddr_dq), .ddr_dqs(ddr_dqs), .ddr_dqs_n(ddr_dqs_n)
    );
`else
    assign vddr_ready_por = 1'b1;          // V3.6g: sin DDR3 no hay que esperar a nadie
    assign vddr_att = 7'd0; assign vddr_calib10 = 8'd0; assign vddr_boot100 = 8'd0;
    // _148 FIX B — CAMINO LEGACY (VRAM en la SDRAM compartida, respaldo _137).
    // memory.v solo sabe escribir 1 BYTE por operacion en wv2/wv3 (SdrDat =
    // {wdata,wdata} con la DQM sacada de addr[0]) y NO se toca. El bridge se
    // instancia con NARROW_BYTE=1: acepta la palabra de 32b del shim y la
    // SERIALIZA en hasta 4 round-trips hacia memory.v, devolviendo bk_done_t
    // solo al terminar la palabra entera. Coste identico al esquema byte-a-byte
    // que este camino ya tenia; el shim ve una escritura atomica.
    // FAR_DW=8 mantiene el bus de datos far del ancho de memory.v (sin
    // conexiones de anchura desigual, que Gowin resuelve mal).
    v9968_sdram_bridge #(.NARROW_BYTE(1), .FAR_DW(8)) u_v68bridge (
        .clk_vdp(clk_86), .rst_n(rst86_n),
        .bk_req(v68bk_req), .bk_we(v68bk_we), .bk_addr(v68bk_addr),
        .bk_wdata(v68bk_wdata), .bk_wmask(v68bk_wmask),
        .bk_rword(v68bk_rword), .bk_done_t(v68bk_done_t),
        .clk_108m(clk_108m),
        .wv2_req(wv2_req), .wv2_we(wv2_we), .wv2_addr(wv2_addr),
        .wv2_wdata(wv2_wdata), .wv2_wmask(),
        .wv2_dout(wv2_dout), .wv2_done(wv2_done)
    );
    v9968_sdram_bridge #(.NARROW_BYTE(1), .FAR_DW(8)) u_v68bridge2 (
        .clk_vdp(clk_86), .rst_n(rst86_n),
        .bk_req(v68bk2_req), .bk_we(1'b0), .bk_addr(v68bk2_addr),
        .bk_wdata(32'd0), .bk_wmask(4'd0),
        .bk_rword(v68bk2_rword), .bk_done_t(v68bk2_done_t),
        .clk_108m(clk_108m),
        .wv2_req(wv3_req), .wv2_we(wv3_we), .wv2_addr(wv3_addr),
        .wv2_wdata(wv3_wdata), .wv2_wmask(),
        .wv2_dout(wv3_dout), .wv2_done(wv3_done)
    );
`endif

    // ---- puente de video 800px -> HDMI 720p (back-end TMDS intacto) ----
    // _127H: telemetria del audio — eventos de reset del HDMI y toggles del
    // lock del puente (pulsos estirados ~30ms; 2FF + flanco a clk_54m). El
    // lock togglea a ~30Hz en regimen: su TASA en el lector delata perdidas.
    // Si los cortes de ~3s del audio coinciden con saltos de rst_cnt, el
    // culpable es el re-arranque del stream HDMI (el receptor silencia).
    wire v68_dbg_lock, v68_dbg_rst;
    wire [31:0] v68_dbg_apkt;        // _127I: contadores del packet_picker
    wire [5:0]  v68_dbg_defer;       // _134: yanks del reset diferidos
    wire [4:0]  v68_dbg_tear;        // _134: assert en silicio (esperado 0)
    reg [2:0]  aud_rst_sy = 3'd0, aud_lock_sy = 3'd0;
    reg [15:0] aud_rst_cnt = 16'd0, aud_lock_cnt = 16'd0;
    always @(posedge clk_54m) begin
        aud_rst_sy  <= {aud_rst_sy[1:0],  v68_dbg_rst};
        aud_lock_sy <= {aud_lock_sy[1:0], v68_dbg_lock};
        if (aud_rst_sy[1]  & ~aud_rst_sy[2])  aud_rst_cnt  <= aud_rst_cnt  + 16'd1;
        if (aud_lock_sy[1] & ~aud_lock_sy[2]) aud_lock_cnt <= aud_lock_cnt + 16'd1;
    end
    // ce de pixel: el V9968 emite 1 pixel cada 2 ciclos de 85.9; un toggle
    // libre muestrea cada pixel exactamente una vez (la fase da igual: el
    // dato es estable 2 ciclos y la captura se auto-alinea con HS).
    reg ce86 = 1'b0;
    always @(posedge clk_86) ce86 <= ~ce86;

    wire [15:0] amp_hdmi;   // _133: vumetro del lado HDMI (ver dbg_uart)
`endif // ENABLE_V9968_VDP (VDP y VRAM)

    // El iosys (panel F12 del BL616) es de los DOS firmwares: el V9968 y el V9958 pintan su overlay en el puente
    // de video y el MSX se congela con iosys_frz. Antes solo existia en el build V9968.

    // ========================================================================
    // V3.1 PELDANO 1 -- iosys de TangCore (nand2mario), enlace UART con el BL616
    // ------------------------------------------------------------------------
    // Que se esta probando aqui, y por que asi:
    //
    //  * EL ENLACE NO NECESITA CABLE. bl616_jtagsel es el pad V14, que top.v ya
    //    documenta como "GPIO28 TX del BL616": exactamente el UART_RXD de la
    //    console.cst de nestang. Y U15 (GPIO27 RX del MCU) quedo libre al mudar
    //    el companion SPI al J10. Son los DOS MISMOS pines que usa TangCore.
    //
    //  * TODAVIA NO HAY FIRMWARE EN EL BL616, asi que nadie va a hablar por esa
    //    UART. Para que el bitstream diga ALGO, la BSRAM del overlay se genera
    //    con texto ya escrito en el buffer de caracteres (tools/gen_iosys_bram.py):
    //    al encender, textdisp lo pinta sin que intervenga nadie.
    //
    //  * Y COMO overlay_reg NACE A 1 en iosys_bl616, sin MCU que lo apague el
    //    overlay taparia la pantalla PARA SIEMPRE. De ahi el temporizador: unos
    //    segundos de overlay y se aparta. Asi un solo .fs contesta dos preguntas
    //    -- si la cadena BSRAM->textdisp->mux->HDMI pinta, y si el MSX sigue
    //    arrancando igual con el iosys dentro. El temporizador se va el dia que
    //    el MCU mande el comando 8.
    // ========================================================================
    wire        iosys_overlay;
    wire [7:0]  iosys_ovl_x, iosys_ovl_y;
    wire [14:0] iosys_ovl_color;

// 16/09: MANDOS HID POR LOS USB-A DEL FABRIC. usb_hid_host saca `game_snes` en
// el MISMO formato SNES de 12 bits que la palabra del BL616 (bit 4 arriba, 5
// abajo, 6 izquierda, 7 derecha, 8 A, 0 B, 9 X, 1 Y, 10/11 hombros), asi que se
// OR-ea con el mando 1 del MCU: cualquier mando en un USB-A cae en el puerto 1
// del MSX. Hasta hoy los USB-A solo servian teclado y raton ("gamepads USB-A =
// pieza futura") y el unico camino para un mando era el USB-C del BL616 con un
// hub con alimentacion; Albert lo descubrio el 16/09 con el panel de F12
// diciendo "USB: nada" y el mando enchufado en el USB-A. Limite: usb_hid_host
// es HID puro y solo entiende el informe de los mandos "SNES USB" (ejes
// 00/7F/FF en los bytes 3-4, botones en 5-6); un mando XInput (Xbox y los
// dongles que lo imitan, como el del Lenovo C01) sigue necesitando el BL616.
// Se asigna en el bloque ENABLE_USB_KBD, ya sincronizado a clk_54m.
wire [11:0] usb_joy_snes;

`ifdef ENABLE_IOSYS

    // ~6 s a 27 MHz. Cuenta solo mientras el PLL esta enganchado.
    reg [27:0] iosys_demo_cnt = 28'd0;
    always @(posedge clk_27m) begin
        if (!clock_locked)                 iosys_demo_cnt <= 28'd0;
        else if (iosys_demo_cnt != 28'd162_000_000)
                                           iosys_demo_cnt <= iosys_demo_cnt + 28'd1;
    end
    wire iosys_demo_win = (iosys_demo_cnt != 28'd162_000_000);

    // ¿Ha hablado alguien por la UART? En reposo la linea esta ALTA; un bit de
    // arranque a 2 Mbps dura 500 ns = ~13 ciclos de 27 MHz. Con 6 ciclos bajos
    // seguidos basta para distinguirlo de un glitch, y sobra margen.
    //
    // PARA QUE: sin MCU, el temporizador aparta el overlay a los 6 s y la
    // maquina queda usable (lo de siempre). En cuanto el MCU dice algo, el
    // mando es SUYO -- enciende y apaga el overlay con el comando 8 -- y el
    // temporizador deja de existir. Sin esto, el MCU pintaria su menu y a los
    // 6 s se lo tragaria nuestro contador.
    reg  [1:0] v14_sync = 2'b11;
    reg  [2:0] v14_bajo = 3'd0;
    reg        mcu_visto = 1'b0;
    always @(posedge clk_27m) begin
        v14_sync <= {v14_sync[0], bl616_jtagsel};
        if (v14_sync[1]) v14_bajo <= 3'd0;
        else if (v14_bajo != 3'd6) v14_bajo <= v14_bajo + 3'd1;
        if (v14_bajo == 3'd6) mcu_visto <= 1'b1;
    end

    wire iosys_ovl_on = iosys_overlay & (mcu_visto | iosys_demo_win);

    // ========================================================================
    // TECLADO USB -> MENU DEL MCU
    // ------------------------------------------------------------------------
    // Los USB-A de la Console 60K van al FABRIC (ENABLE_USB_KBD, usb_hid_host
    // directo), mientras que el host USB del BL616 esta en el USB-C. Son puertos
    // distintos y no hay forma de que el MCU vea nuestro teclado... ni falta.
    //
    // iosys_bl616 tiene entradas joy1/joy2 que TRANSMITE AL MCU CADA 20 ms
    // (SEND_JOYPAD). O sea que el camino FPGA -> MCU para los mandos ya existe:
    // basta con presentarle el teclado como si fuera un pad. Cero cableado.
    //
    // Bits, sacados de joy_choice() del firmware -- no del comentario del
    // modulo, que enumera los botones pero no dice las mascaras:
    //   0x10 arriba · 0x20 abajo · 0x40/0x80 pagina · 0x100 A · 0x1 B
    //   0x84 = combinacion del OSD (enciende y apaga el overlay)
    //
    // `keyboard` esta indexado por USB HID usage, NO por celda de la matriz MSX
    // (por eso keyboard[68] es F11 mas arriba). Flechas = 79..82, Enter = 40,
    // Esc = 41, F12 = 69.
    //
    // F12 monta 0x84 ENTERO porque joy_choice compara por IGUALDAD EXACTA
    // (joy1 == overlay_key_code), no por mascara: con un solo bit no entraria
    // nunca. Y 0x84 es el valor POR DEFECTO del firmware
    // (OPTION_OSD_KEY_SELECT_RIGHT), asi que funciona sin tocar opciones.
    // ⇒ F12 es la salida de emergencia: aparta el overlay y deja ver el MSX.
    // ========================================================================
    wire k_up  = keyboard[82], k_dn = keyboard[81];
    wire k_lf  = keyboard[80], k_rt = keyboard[79];
    wire k_ent = keyboard[40], k_esc = keyboard[41];
    wire k_f12 = keyboard[69];

    wire [11:0] joy_raw = (k_ent ? 12'h100 : 12'd0) |   // A     = Enter
                          (k_esc ? 12'h001 : 12'd0) |   // B     = Esc
                          (k_up  ? 12'h010 : 12'd0) |   // arriba
                          (k_dn  ? 12'h020 : 12'd0) |   // abajo
                          (k_lf  ? 12'h040 : 12'd0) |   // pagina anterior
                          (k_rt  ? 12'h080 : 12'd0) |   // pagina siguiente
                          (k_f12 ? 12'h084 : 12'd0);    // OSD (exacto)

    // `keyboard` nace en el dominio del host USB. Son pulsaciones humanas que el
    // MCU muestrea cada 20 ms, pero el cruce se sincroniza igual: un bit
    // metaestable aqui sale gratis de evitar.
    reg [11:0] joy_s0 = 12'd0, joy_s1 = 12'd0;
    always @(posedge clk_27m) begin
        joy_s0 <= joy_raw;
        joy_s1 <= joy_s0;
    end
    wire [11:0] iosys_joy = joy_s1;

    // Estado del core hacia el OSD y congelacion del MSX. Se DECLARAN aqui y se
    // arman al final del modulo: caps_on, kana_on y fan_dbg_cnt nacen mucho mas
    // abajo en el fichero.
    wire [63:0] iosys_status;
    reg         iosys_frz = 1'b0;

    // ---- gamepads USB del BL616 -> puertos de joystick del MSX -------------
    // El MCU manda el estado de los mandos con el comando 9. El formato lo dice
    // usb_gamepad.cpp: "SNES: R L X A RT LT DN UP ST SE Y B", o sea bit 11 -> 0:
    //     bit 4 arriba · 5 abajo · 6 izquierda · 7 derecha   (la CRUCETA)
    //     bit 8 A · 9 X · 0 B · 1 Y · 2 Select · 3 Start
    //     bit 10 L · 11 R                                    (los HOMBROS)
    // Comprobado en el firmware, no en el comentario: hidparser.cpp mete
    // right/left/down/up en los bits 0..3 del byte joy y usb_gamepad.cpp:337
    // los sube a 7/6/5/4; los botones 5 y 6 (hombros) van a 10/11. Y es el
    // MISMO mapa que usa joy_choice para el menu del MCU (izquierda/derecha =
    // pagina anterior/siguiente = bits 6/7; kbd_to_joy pone ahi las flechas).
    //
    // Nuestro joystick0/1: [3]=arriba [2]=abajo [1]=izq [0]=der (asi lo consume
    //                      joy0_msx: PSG bit0=arriba=~joystick0[3] ... bit3=der=~joystick0[0])
    //                      [4]=disparo A [5]=disparo B [6]/[7]=autofire
    // 🚨 Historia: desde la v3.1 (25/08) esto estaba escrito como [0]=arriba
    // y con la cruceta en los bits 10/11: en la Console 60K arriba/abajo daban
    // derecha/izquierda, izquierda/derecha no hacian NADA y los hombros movian
    // arriba/abajo. El 14/09 se giro arriba/abajo (cazado en la Zynq) pero se
    // dejo la cruceta en 10/11, que en el BL616 son los hombros; corregido el
    // mismo dia leyendo el firmware. El companion de la Zynq (hid_pad.c) sigue
    // este mismo formato.
    wire [15:0] mcu_hid1, mcu_hid2;
    // 16/09: el mando 1 es el del BL616 O el de cualquier USB-A (mismo formato).
    wire [11:0] hid1_all = mcu_hid1[11:0] | usb_joy_snes;
    assign joystick0 = { hid1_all[9],  hid1_all[1],    // autofire  <- X, Y
                         hid1_all[0],  hid1_all[8],    // TrigB/A   <- B, A
                         hid1_all[4],  hid1_all[5],    // [3] arriba / [2] abajo
                         hid1_all[6],  hid1_all[7] };  // [1] izq    / [0] der
    assign joystick1 = { mcu_hid2[9],  mcu_hid2[1],
                         mcu_hid2[0],  mcu_hid2[8],
                         mcu_hid2[4],  mcu_hid2[5],
                         mcu_hid2[6],  mcu_hid2[7] };

    iosys_bl616 #(
        .FREQ      (27_000_000),      // dominio de clk_27m; el baud (2 Mbps) lo
                                      // saca BaudTickGen con acumulador fraccionario
        .CORE_ID   (16'd77),          // 'M'. nestang=1, snestang=2.
        .COLOR_LOGO(15'b00000_10101_00000)
    ) u_iosys (
        .clk            (clk_27m),
        .hclk           (clk_hdmi),
        .resetn         (clock_locked),

        .overlay        (iosys_overlay),
        .overlay_x      (iosys_ovl_x),
        .overlay_y      (iosys_ovl_y),
        .overlay_color  (iosys_ovl_color),

        .joy1           (iosys_joy),       // el teclado USB que YA lee la FPGA
        .joy2           (12'd0),
        .hid1           (mcu_hid1),
        .hid2           (mcu_hid2),

        // Peldano 1: la carga de ROM NO se conecta todavia. El sumidero natural
        // ya existe (rom_addr/rom_dout/rom_write con flash_idle, ~linea 2270),
        // pero eso es el peldano siguiente y aqui solo se quiere el coste.
        .rom_loading    (),
        .rom_do         (),
        .rom_do_valid   (),

        // Interfaz de disco del core PCXT: sin usar (nuestra SD sigue siendo de
        // Nextor, que es justo lo que evita el traspaso de mando).
        .mgmt_address   (),
        .mgmt_read      (),
        .mgmt_readdata  (16'd0),
        .mgmt_write     (),
        .mgmt_writedata (),
        .fdd_request    (2'd0),

        .kbd_data       (),
        .kbd_data_valid (),
        .core_config    (),
        .status_in      (iosys_status),   // MSXimus: comando 14

        .uart_rx        (bl616_jtagsel),   // V14 <- TX del BL616
        .uart_tx        (iosys_uart_tx)    // U15 -> RX del BL616
    );
`else
    // Sin iosys: el overlay se apaga y el pad de TX queda en reposo (la UART
    // en reposo es NIVEL ALTO; dejarlo a 0 seria un BREAK permanente para el
    // MCU). Este par de builds A/B es lo que da el coste real en CLS.
    assign iosys_overlay   = 1'b0;
    assign iosys_ovl_color = 15'd0;
    assign iosys_uart_tx   = 1'b1;
`endif
`ifndef ENABLE_V9968_VDP
    // Firmware V9958 (01/12/2026, de la linea MSXimus_60k_V9958): el VDP clasico de tn_vdp, con el overlay del
    // panel F12 en su puente msx2hdmi.
    v9958_top vdp4 (
        .clk (clk_27m),
        .clk_135 (clk_135),           // legado (sin uso con VIDEO720)
        .clk_135_lock (clock_locked), // mismo PLL -> mismo lock (antes: lock del CLK_135 propio)
`ifdef VIDEO720
        .clk_hdmi  (clk_hdmi),        // v3.0: pixel 720p 74.25 (pll_74, cascada monitorcore)
        .clk_hdmi5 (clk_hdmi5),       // v3.0: TMDS x5 371.25
        .dbg_bridge(dbg_bridge_w),    // v3.1: diagnostico del puente -> PMOD0
        .ovl_x     (iosys_ovl_x),     // panel F12 (iosys_bl616), todo en clk_hdmi
        .ovl_y     (iosys_ovl_y),
        .ovl_color (iosys_ovl_color),
        .ovl_on    (iosys_ovl_on),
`endif
        .dbg_video (dbg_video_w),     // sondas de video del bring-up
        .s1 (0),
        .clk_50 (0),
        .clk_125 (0),

    `ifdef ENABLE_V9958
        .reset_n (bus_reset_n ),
    `else
        .reset_n (0),
    `endif
        .mode    (bus_addr[1:0]),
        .csw_n   (vdp_csw_n),
        .csr_n   (vdp_csr_n),

        .int_n   (vdp_int),
        .gromclk (),
        .cpuclk  (),
        .cdi     (vdp_dout),
        .cdo     (cpu_dout),

        .audio_sample   (audio_sample),
        .audio_sample_r (audio_sample_r),
        .aspect_16_9    (config_enable_16_9),

        .adc_clk  (),
        .adc_cs   (),
        .adc_mosi (),
        .adc_miso (0),

    `ifdef ENABLE_CONFIG
        .maxspr_n    (~config_enable_8sprites),  // Sprite Limit 8/linea (menu, config2[6]); 1 = limite clasico 4
    `else
        .maxspr_n    (1),
    `endif
    `ifdef ENABLE_SCAN_LINES
        .scanlin_n   (~config_enable_scanlines),
    `else
        .scanlin_n   (1),
    `endif
        .gromclk_ena_n (1),
        .cpuclk_ena_n  (1),

        .WeVdp_n(WeVdp_n),
        .VdpAdr(VdpAdr),
        .VrmDbi(VrmDbi2),
        .VrmDbo(VrmDbo),

        .VideoDHClk(VideoDHClk),
        .VideoDLClk(VideoDLClk),

        .tmds_clk_p    (clk_p),
        .tmds_clk_n    (clk_n),
        .tmds_data_p   (data_p),
        .tmds_data_n   (data_n)
    );
`else  // ==================== ENABLE_V9968_VDP (puente de video) ====================

    msx2hdmi_v9968 u_msx2hdmi68 (
        .clk          (clk_86),
        .resetn       (rst86_n),
        .ce           (ce86),
        .r            (v68_r8[7:2]),
        .g            (v68_g8[7:2]),
        .b            (v68_b8[7:2]),
        .hs_n         (v68_hs),          // ACTIVO ALTO (convencion V9968)
        .vs_n         (v68_vs),
        .blank        (~v68_de),
        .pal_mode     (1'b0),            // v1: solo back-end NTSC (720p60)
`ifdef ENABLE_CONFIG
        .aspect_wide  (config_enable_16_9),
        .scanlines    (config_enable_scanlines),
`else
        .aspect_wide  (1'b0),
        .scanlines    (1'b0),
`endif
        .audio_l      (audio_sample),
        .audio_r      (audio_sample_r),
        .dbg_amp      (amp_hdmi),
        .clk_pixel    (clk_hdmi),
        .clk_5x_pixel (clk_hdmi5),
        .tmds_clk_n   (clk_n),
        .tmds_clk_p   (clk_p),
        .tmds_d_n     (data_n),
        .tmds_d_p     (data_p),
        .dbg_vs_tick  (),
        .dbg_wr_act   (),
        .dbg_nonblack (),
        .dbg_lock_tgl (v68_dbg_lock),    // _127H: telemetria audio
        .dbg_hdmi_rst (v68_dbg_rst),
        .dbg_rd_act   (),
        .dbg_apkt     (v68_dbg_apkt),    // _127I: {ovr, 0, paquetes_audio}
        .dbg_defer    (v68_dbg_defer),   // _134: yanks diferidos (~60/s sano)
        .dbg_tear     (v68_dbg_tear),    // _134: resets en zona de peligro (0 sano)
        .ovl_x        (iosys_ovl_x),
        .ovl_y        (iosys_ovl_y),
        .ovl_color    (iosys_ovl_color),
        .ovl_on       (iosys_ovl_on)
    );

    // ---- dh/dl: divisor LIBRE clk_108m ÷8/÷16 — el patron EXACTO con el
    // que sdr16_tb valida memory_ctrl (T1-T10, W1-W4). Slots CPU a 6.75MHz:
    // mas huecos vacios para wave+wv2 que con el VDP viejo.
    reg [3:0] v68_phc = 4'd0;
    always @(posedge clk_108m) v68_phc <= v68_phc + 1'b1;
    assign VideoDHClk = ~v68_phc[2];
    assign VideoDLClk = ~v68_phc[3];

    // VRAM del VDP viejo: inactiva (el slot VDP de la SDRAM queda vacio)
    assign WeVdp_n = 1'b1;
    assign VdpAdr  = 17'd0;
    assign VrmDbo  = 8'd0;

    // sondas de video del bring-up: pll86_lock + contador de frames (vs)
    reg [2:0] v68_frm = 3'd0;
    reg       v68_vs_d = 1'b0;
    always @(posedge clk_86) begin
        v68_vs_d <= v68_vs;
        if (v68_vs & ~v68_vs_d) v68_frm <= v68_frm + 1'b1;
    end
    assign dbg_video_w = {1'b0, 1'b0, 1'b0, v68_frm[2], pll86_lock, 1'b0};
`ifdef VIDEO720
    assign dbg_bridge_w = 6'd0;
`endif
`endif // ENABLE_V9968_VDP

`ifdef ENABLE_MAPPER
    //mapper
    wire mapper_read;
    wire mapper_write;
    wire mapper_req;
    reg mapper_req3;
    reg mapper_req12;
    reg [7:0] mapper_dout;
    wire [21:0] mapper_addr;
    reg [7:0] mapper_reg0;
    reg [7:0] mapper_reg1;
    reg [7:0] mapper_reg2;
    reg [7:0] mapper_reg3;
    wire mapper_reg_write;

    assign mapper_addr = (bus_addr [15:14] == 2'b00 ) ? { mapper_reg0, bus_addr[13:0] } :
                         (bus_addr [15:14] == 2'b01 ) ? { mapper_reg1, bus_addr[13:0] } :
                         (bus_addr [15:14] == 2'b10 ) ? { mapper_reg2, bus_addr[13:0] } :
                                                        { mapper_reg3, bus_addr[13:0] };

    always @ (posedge clk_54m) begin
        mapper_req3 <= ( bus_rfsh_n == 1 && config_enable_mapper3 == 1 && bus_mreq_n == 0 && (bus_rd_n == 0 || bus_wr_n == 0 ) && pri_slot_num[SD_SLOT] == 1 && exp_slotx_num[0] == 1 && xffff == 0) ? 1 : 0;
        mapper_req12 <= ( config_enable_mapper12 == 1 && bus_mreq_n == 0 && (bus_rd_n == 0 || bus_wr_n == 0 ) && pri_slot == config_mapper_slot ) ? 1 : 0;
    end
    assign mapper_req = mapper_req3 | mapper_req12;
    assign mapper_read = mapper_req & ~bus_rd_n;
    assign mapper_write = mapper_req & ~bus_wr_n;
    assign mapper_reg_write = ( (bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0) && (bus_addr [7:2] == 6'b111111) )?1:0;

    // V3.7.5 (29/09): el OUT a FC-FF pasa por UNA etapa de registro (peticion, direccion y dato capturados juntos),
    // como el #44 de la V3.7: WR_n del T80 -> mapper_reg_write -> CE de mapper_reg* es un cruce 54 -> 27 de 9,26 ns y
    // salio a -0,611 ns en el dado 4889. El OUT dura ~20 ciclos de 27 MHz y la siguiente busqueda de la CPU llega
    // cientos de ns despues: un ciclo de 37 ns de retraso no cambia nada.
    reg       mreg_wr_r = 1'b0;
    reg [1:0] mreg_a_r  = 2'd0;
    reg [7:0] mreg_d_r  = 8'd0;
    always @(posedge clk_27m) begin
        mreg_wr_r <= mapper_reg_write;
        mreg_a_r  <= bus_addr[1:0];
        mreg_d_r  <= cpu_dout[7:0];
    end
    always @(posedge clk_27m or negedge bus_reset_n) begin
        if (bus_reset_n == 0) begin
            mapper_reg0	<= 8'b00000011;
            mapper_reg1	<= 8'b00000010;
            mapper_reg2	<= 8'b00000001;
            mapper_reg3	<= 8'b00000000;
        end
        else if (mreg_wr_r == 1) begin
            case (mreg_a_r)
                2'b00: mapper_reg0 <= mreg_d_r;
                2'b01: mapper_reg1 <= mreg_d_r;
                2'b10: mapper_reg2 <= mreg_d_r;
                2'b11: mapper_reg3 <= mreg_d_r;
            endcase
        end
    end
`else
    wire mapper_read;
    wire mapper_write;
    wire mapper_req;
    reg [7:0] mapper_dout;
    wire [21:0] mapper_addr;
    assign mapper_read = 0;
    assign mapper_write = 0;
    assign mapper_addr = 22'd0;
`endif

    reg [15:0] VrmDbi2;
    reg [7:0] megaram_dout;
    wire [23:0] ram_addr;           // 24/09/2026: 24 bits; bit 23 = fila 11 de la SDRAM (memory.v)
    wire ram_read;
    wire ram_write;
    wire ram_req;
    wire [7:0] ram_din;
    reg [7:0] ram_dout;
    reg ram_busy;

    //rom map, 512 KB, [18:0]
    //876 54321098 76543210
    //111 11xxxxxx xxxxxxxx free, 16 KB, 0x7c000 - 0x7ffff
    //111 10xxxxxx xxxxxxxx esp8266, 16 KB, 0x78000 - 0x7bfff
    //111 0xxxxxxx xxxxxxxx kanji, 32 KB, 0x70000 - 0x77fff
    //110 11xxxxxx xxxxxxxx fm + logo + boot menu, 16 KB, 0x6c000 - 0x6ffff
    //110 10xxxxxx xxxxxxxx msx2+ subrom, 16 KB, 0x68000 - 0x6bfff
    //110 0xxxxxxx xxxxxxxx msx2+ bios, 32 KB, 0x60000 - 0x67fff
    //10x xxxxxxxx xxxxxxxx wondertang disk, 128 KB, 0x40000 - 0x5ffff
    //01x xxxxxxxx xxxxxxxx jis2, 128 KB, 0x20000 - 0x3ffff
    //00x xxxxxxxx xxxxxxxx jis1, 128 KB, 0x00000 - 0x1ffff

    //sdram map, 8 MB, [22:0]
    //2109876 54321098 76543210
    //11111xx xxxxxxxx xxxxxxxx vram, 256 KB, bank D
    //1110111 10xxxxxx xxxxxxxx esp8266, 16 KB, 0x778000 - 0x77bfff
    //1110111 00xxxxxx xxxxxxxx 2a pagina del menu (slot 3-1 pag.2), 16 KB, 0x770000 - 0x773fff (V3.5; era la 1a mitad del driver kanji)
    //1110111 01xxxxxx xxxxxxxx reserva, 16 KB, 0x774000 - 0x777fff (era la 2a mitad del driver kanji; el pack la deja a FF)
    //1110110 11xxxxxx xxxxxxxx fm + logo + boot menu, 16 KB, 0x76c000 - 0x76ffff
    //1110110 10xxxxxx xxxxxxxx msx2+ subrom, 16 KB, 0x768000 - 0x76bfff
    //1110110 0xxxxxxx xxxxxxxx msx2+ bios, 32 KB, 0x760000 - 0x767fff
    //111010x xxxxxxxx xxxxxxxx wondertang disk, 128 KB, bank D, 0x740000 - 0x75ffff
    //11100xx xxxxxxxx xxxxxxxx kanji data jis1 + jis2, 256 KB, 0x700000 - 0x73ffff
    //10xxxxx xxxxxxxx xxxxxxxx megaram, mitad BAJA (A21=0), 2 MB, bank C   (V3.5)
    //01xxxxx xxxxxxxx xxxxxxxx megaram, mitad ALTA (A21=1), 2 MB, bank B   (V3.5)
    //00xxxxx xxxxxxxx xxxxxxxx mapper, 2 MB, bank A                        (V3.5: era 4 MB en A+B)
    //
    // V3.5: el mapper se recorta a 2 MB (bit 7 del registro ignorado: los
    // segmentos 128-255 aliasan sobre 0-127, que es como se comporta un mapper
    // real de 8 bits) y ese hueco se lo lleva la megaram, que pasa a 4 MB. La
    // mitad baja sigue en el banco C: todo lo de <=2 MB cae en las mismas
    // direcciones fisicas que antes. Sin sumador: A21 elige {~A21, A21}.

    // 24/09/2026 (ASCII16-X, porte de la Zynq): ram_addr de 24 bits. Todo lo de abajo lleva el bit 23 a 0
    // (los 8 MB de siempre). La megaram crece a 8 MB y sus 4 MB ALTOS (megaram_addr[22] = 1) van a
    // {1, 0, A21, A20-A0}: bancos A y B con el bit 23 = fila 11 de la SDRAM (filas 2048-4095, libres).
    // Sin sumador: {A22, ~A22 & ~A21, A21} reproduce el {~A21, A21} de siempre cuando A22 = 0.

    reg cpu_run_r = 1'b0;   // V3.7: ver .cpu_run() de mem1
    always @(posedge clk_54m)
        cpu_run_r <= bus_reset_n & reset3_n & flash_idle & esp_boot_ok & ~iosys_frz & ~dma_rfsh_ok;

    // V3.6: el camino "stream" (CPU parada) lo comparten el streamer de la flash
    // del arranque y la DMA de la SD. El mux de arriba sigue siendo de dos ramas:
    // la eleccion flash/DMA va por debajo, sobre registros, fuera del cono de la CPU.
    wire        stream_active = ~flash_idle | dma_frz;
    wire [23:0] stream_addr   = (~flash_idle) ? { 1'b0, rom_addr[22:0] } : dma_ram_addr;
    wire [7:0]  stream_dout   = (~flash_idle) ? rom_dout : dma_ram_din;
    wire        stream_write  = (~flash_idle) ? rom_write : dma_ram_req;
    assign ram_addr = (stream_active) ? stream_addr :
                `ifdef ENABLE_MAPPER
                        (mapper_req == 1) ? { 3'b000, mapper_addr[20:0] } :  //bank A (2 MB)
                `endif
                        (bios_req == 1 ) ? { 9'b011101100, bus_addr[14:0] } : //bank D
                        (subrom_logo_req == 1 ) ? { 9'b011101101, bus_addr[14:0] } : //bank D
                `ifdef ENABLE_SDCARD
                        (megarom_req == 1 ) ? { 7'b0111010, megarom_addr[16:0] } : //bank D
                `endif
                        (megaram_req == 1 ) ? { megaram_addr[22], ~megaram_addr[22] & ~megaram_addr[21], megaram_addr[21], megaram_addr[20:0] } :  //bank C (A21=0) / bank B (A21=1) / 24/09: A22=1 -> fila 11
                        (gm2_mem_req == 1 ) ? { 3'b001, gm2_addr[20:0] } :  //bank B: V3.5f Game Master 2 (segs 480-496 de la megaram, A21=1)
                        (menu2_req == 1 ) ? { 9'b011101110, 1'b0, bus_addr[13:0] } : //bank D: 2a pagina del menu (pack 0x70000, V3.5)
                        (kanji_data_ram_req == 1 ) ? { 6'b011100, kanji_data_ram_addr[17:0] } : //bank D
                `ifdef ENABLE_WIFI
                        (wifi_req == 1 ) ? { 10'b0111011110, bus_addr[13:0] } : //bank D
                `endif
                        // logo SIEMPRE (v3.0): estaba atrapado en ENABLE_WIFI y sin WiFi
                        // se perdia la pantalla de marca del menu
                        (logo_req == 1 ) ? { 10'b0111011111, bus_addr[13:0] } : //bank D (pack 0x7C000)
                        24'h7fffff; 
    
    // P1-fix (_64): muxes de habilitacion APLANADOS. Las cascadas ternarias
    // (~10 niveles) devolvian LO MISMO en todas las ramas -> OR plano
    // booleanamente identico (y los reqs son mutuamente exclusivos por decode).
    // Era el grueso del cono strobe->CE (7 niveles de LUT + 1.9ns de net) que
    // la loteria de placement no siempre absorbia; el OR de 2 niveles lo mata
    // de raiz sin pins INS_LOC (leccion del ESC de la _62: los samplers no se
    // mueven).
    wire any_ram_rd_req =
                `ifdef ENABLE_MAPPER
                      mapper_read |
                `endif
                      bios_req | subrom_logo_req |
                `ifdef ENABLE_SDCARD
                      megarom_req |
                `endif
                      megaram_req | gm2_mem_req | menu2_req | kanji_data_ram_req |
                `ifdef ENABLE_WIFI
                      wifi_req |
                `endif
                      logo_req;
    wire any_ram_req =
                      mapper_req | bios_req | subrom_logo_req |
                `ifdef ENABLE_SDCARD
                      megarom_req |
                `endif
                      megaram_req | gm2_mem_req | menu2_req | kanji_data_ram_req |
                `ifdef ENABLE_WIFI
                      wifi_req |
                `endif
                      logo_req;
    wire any_ram_wr =
                `ifdef ENABLE_MAPPER
                      mapper_write |
                `endif
                      megaram_wrt | gm2_mem_wrt;

    assign ram_read  = (stream_active) ? 1'b0      : (any_ram_rd_req & ~bus_rd_n);

    assign ram_write = (stream_active) ? stream_write : (any_ram_wr & ~bus_wr_n);

    // _125c: se EVALUO registrar any_ram_req (el cono T80 ISet/IStatus ->
    // mux A -> mapper -> aceptacion, ~13 niveles, familia final de timing de
    // la campana _125) y el A/B de la W-suite lo RECHAZO: la correccion pasa
    // (W1-W5 OK) pero T10 sostenido cae a la MITAD (296ns vs 148 — el drop
    // retrasado del req hace perder una ventana entre lecturas back-to-back)
    // y T9b pierde 13% de lecturas en 1T @5.369. El turbo manda: la familia
    // se contiene con syn_maxfan (ISet/IStatus en t80.vhd) + sembrado.
    assign ram_req   = (stream_active) ? stream_write : any_ram_req;

    assign ram_din = (stream_active) ? { stream_dout, stream_dout }  : { cpu_dout, cpu_dout };

// SDCLK_INVERT=1 CONFIRMADO EN HW (2026-07-08): con fase normal el auto-test
// da ROJO (errores CPU) y con 180 grados VERDE; el core arranca (serial _18inv).
// _104: puerto WAVE de la SDRAM (declarado ANTES de su primer uso — Gowin
// declara implicitos de 1 bit si no; leccion _95 de los weng_*)
wire        wv_req, wv_we, wv_done;
wire [21:0] wv_addr;
wire [7:0]  wv_wdata;
wire [15:0] wv_dout;
// V9968: puerto wv2 (VRAM del V9968 via bridge CDC); atado a 0 sin el define
wire        wv2_req, wv2_we, wv2_done;
wire [21:0] wv2_addr;
wire [7:0]  wv2_wdata;
wire [15:0] wv2_dout;
// V9968 _120: puerto wv3 (canal B del shim, solo lecturas — mitad alta)
wire        wv3_req, wv3_we, wv3_done;
wire [21:0] wv3_addr;
wire [7:0]  wv3_wdata;
wire [15:0] wv3_dout;
// _159: wv2 lo conduce el shim del ADPCM-B cuando ENABLE_ADPCM_SDRAM esta
// derivado (ver la cabecera); los tie-offs de wv2 solo sobreviven si no.
`ifndef ENABLE_V9968_VDP
`ifndef ENABLE_ADPCM_SDRAM
assign wv2_req   = 1'b0;
assign wv2_we    = 1'b0;
assign wv2_addr  = 22'd0;
assign wv2_wdata = 8'd0;
`endif
assign wv3_req   = 1'b0;
assign wv3_we    = 1'b0;
assign wv3_addr  = 22'd0;
assign wv3_wdata = 8'd0;
`else
`ifdef ENABLE_VRAM_DDR3
// _128X: la VRAM vive en la DDR3 — los puertos wv2/wv3 de memory.v inertes
`ifndef ENABLE_ADPCM_SDRAM
assign wv2_req   = 1'b0;
assign wv2_we    = 1'b0;
assign wv2_addr  = 22'd0;
assign wv2_wdata = 8'd0;
`endif
assign wv3_req   = 1'b0;
assign wv3_we    = 1'b0;
assign wv3_addr  = 22'd0;
assign wv3_wdata = 8'd0;
`endif
`endif

memory_ctrl #(.SDCLK_INVERT(1'b1)) mem1 (
    .clk_27m(clk_54m),
    .clk_108m(clk_108m),
    .bus_reset_n(bus_reset_n ),
    .video_dhclk(VideoDHClk),
    .video_dlclk(VideoDLClk),

    .ram_din(ram_din),
    .ram_req(ram_req),
    .ram_write(ram_write),
    .ram_addr(ram_addr),
    .vram_din(VrmDbo),
    .vram_write(~WeVdp_n),
    .vram_addr(VdpAdr),
    .bus_rfsh_n(bus_rfsh_n),
    // _181: mismo termino que el RESET_n del T80 — el refresco autonomo solo
    // puede disparar cuando el Z80 esta provadamente parado (ver memory.v)
    // V3.6: con la DMA, el refresco autonomo SOLO en sus ventanas de espera (dma_rfsh_ok),
    // nunca durante la rafaga de escrituras (memory.v _175/_181: pisaria una aceptacion)
    // V3.7 (vuelve la V3.6d, 74f95de): el termino va REGISTRADO a clk_54m. Juntaba seis
    // senales de clk_54m y entraba combinacional al RESET de rfsh_gap/rfsh_auto (clk_108m):
    // un cruce 54 -> 108 con 9,26 ns que ha sido EL peor camino de casi todos los dados
    // (0,913 y 0,039 en v36c; 0,771 en el 4001; 0,005 y -0,006 en v36q; -1,1/-3,1/-1,2 en
    // tres de los cuatro dados rutados de v37a). La V3.6d se retiro por el 3557 negro desde
    // el cargador, que resulto ser la calibracion de la DDR3 (3623 sin ella tambien negro;
    // con la espera de la 3.6g el 4001 arranca). memory.v lo resincroniza ademas a 108 MHz:
    // el cruce queda FF -> FF sin logica. El retraso (~37 ns) es inocuo en los dos sentidos
    // (el T80 tarda >= 280 ns en su primer ciclo de bus; sd_dma espera 40 ciclos en S_GUARD).
    .cpu_run(cpu_run_r),

    .ram_dout(ram_dout),
    .vram_dout(VrmDbi2),
    .ram_busy(ram_busy),

    // _104: puerto wave (roba turnos de CPU vacios; filas 4096+)
    .wv_req(wv_req),
    .wv_we(wv_we),
    .wv_addr(wv_addr),
    .wv_wdata(wv_wdata),
    .wv_dout(wv_dout),
    .wv_done(wv_done),

    // V9968: puerto wv2 (mismos turnos vacios, prioridad wave>wv2)
    .wv2_req(wv2_req),
    .wv2_we(wv2_we),
    .wv2_addr(wv2_addr),
    .wv2_wdata(wv2_wdata),
    .wv2_dout(wv2_dout),
    .wv2_done(wv2_done),

    // V9968 _120: puerto wv3 (canal B, prioridad wave>wv2>wv3)
    .wv3_req(wv3_req),
    .wv3_we(wv3_we),
    .wv3_addr(wv3_addr),
    .wv3_wdata(wv3_wdata),
    .wv3_dout(wv3_dout),
    .wv3_done(wv3_done),

    .O_sdram_clk(O_sdram_clk),
    .O_sdram_cke(O_sdram_cke),
    .O_sdram_cs_n(O_sdram_cs_n),
    .O_sdram_cas_n(O_sdram_cas_n),
    .O_sdram_ras_n(O_sdram_ras_n),
    .O_sdram_wen_n(O_sdram_wen_n),
    .IO_sdram_dq(IO_sdram_dq),
    .O_sdram_addr(O_sdram_addr),
    .O_sdram_ba(O_sdram_ba),
    .O_sdram_dqm(O_sdram_dqm)
);

    // ===== _161 ESTRUCTURA DE GANANCIA: registro de ganancia maestra =====
    // 0:x1  1:x1,5  2:x2  3:x3  4:x4  5:x5  6:x6  7:x8   (defecto x5 = +14,0 dB)
    // x5 = el valor que Albert ajusto a oido en placa (28/07): deja el conjunto
    // a la altura del OPL4/MoonSound sin tocar el balance entre chips.
    // Se escribe por el puerto #44 del bloque config y se persiste en el
    // byte[5] del bloque de config de la flash (hoy sin usar, se escribe 0xFF).
    reg [2:0] snd_gain_ff = 3'd5;

`ifdef ENABLE_MIXER
    // ===== V3.7 MEZCLADOR POR FUENTE (17/09/2026; Albert: "un settings de volumenes de psg, scc, wave,
    // opll, opl3 y opl4 wave"). Atenuador k/8 por fuente (k = 0..8: 8 = x1 = defecto, 0 = mudo) ANTES de
    // la suma; la ganancia maestra (canal 0) y el limitador no cambian. Puerto #44 extendido:
    //   OUT #44, {solo_sel[7], canal[6:4], nivel[3:0]}
    //     canal 0 = ganancia maestra (nivel[2:0] = la tabla x1..x8 de siempre: el OUT #44,0..7 legado
    //               sigue significando lo mismo)
    //     1 = PSG, 2 = SCC, 3 = OPLL (FM-PAC), 4 = MSX-AUDIO (Y8950 + ADPCM), 5 = OPL4 FM (OPL3),
    //     6 = OPL4 wave (PCM del MoonSound), 7 = WaveGame (solo ZYNQ: aqui se lee #F = "no existe"
    //         y la escritura se ignora; el menu esconde la fila)
    //     bit 7 = 1: no escribe nada, solo deja el canal seleccionado para la lectura
    //   IN #44 -> {0, canal_sel[6:4], nivel[3:0]}; canal 0 -> {0, 000, 0, ganancia[2:0]} = la lectura
    //   legada. SONDA del menu: OUT #44,#F0 + IN #44 = #7n con mezclador; un core sin el devuelve #0g.
    //   Los niveles no se resetean (como snd_gain_ff): se siembran del bloque de config de la flash
    //   (bytes 6..9 LE + 10 = xor ^ #A5, ver flash_write_din) y los guarda el Save & Restart del menu.
    reg  [27:0] mix_lvl = 28'h8888888;   // canales 1..7, 4 bits cada uno en [(canal-1)*4 +: 4]
    reg  [2:0]  mix_sel = 3'd0;          // canal seleccionado para la lectura
    wire [3:0]  mix_rd  = (mix_sel == 3'd0) ? {1'b0, snd_gain_ff} :
                          (mix_sel == 3'd7) ? 4'hF :              // Tang: sin WaveGame
                          mix_lvl[{mix_sel - 3'd1, 2'b00} +: 4];
    // La lectura va REGISTRADA a 27 MHz: la hoja 27->54 hacia cpu_din sigue siendo un FF
    // (como snd_gain_ff antes) y el mux 8:1 de mix_sel no entra en la cadena de cpu_din
    // (18,52 ns, la familia io40->cpu_din que ya dio -0,119 ns en un dado). El IN llega
    // >= 1 us despues del OUT: 37 ns de retardo no se ven.
    reg  [3:0]  mix_rd_r = 4'd0;
    always @(posedge clk_27m) mix_rd_r <= mix_rd;
`endif

`ifdef ENABLE_SOUND

    //YM219 PSG
    wire psgBdir;
    wire psgBc1;
    wire iorq_wr_n;
    wire iorq_rd_n;
    wire [7:0] psg_dout;
    wire [7:0] psgSound1;
    wire [7:0] psgPA;
    wire [7:0] psgPB;
    reg clk_1m8;
    assign iorq_wr_n = bus_iorq_n | bus_wr_n;
    assign iorq_rd_n = bus_iorq_n | bus_rd_n;
    assign psgBdir = ( bus_addr[7:3]== 5'b10100 && iorq_wr_n == 0 && bus_addr[1]== 0 ) ?  1 : 0; // I/O:A0-A2h / PSG(AY-3-8910) bdir = 1 when writing to &HA0-&Ha1
    assign psgBc1 = ( bus_addr[7:3]== 5'b10100 && ((iorq_rd_n==0 && bus_addr[1]== 1) || (bus_addr[1]==0 && iorq_wr_n==0 && bus_addr[0]==0))) ? 1 : 0; // I/O:A0-A2h / PSG(AY-3-8910) bc1 = 1 when writing A0 or reading A2
    assign psgPA =8'h00;
    // niquelado B: aqui habia un `reg psgPB = 8'hff;` DUPLICANDO el wire [7:0]
    // psgPB de arriba (identificador doble, ancho 1 vs 8 — mina de sintesis).
    // El wire con el loopback O_IOB->I_IOB es la conexion correcta del puerto B.

    // v2.4: el PSG vive ENTERO en 54M (su bus BDIR/BC1/I_DA es del dominio 54M;
    // clockearlo a 27M con la fase arbitraria del CLKDIV lo dejaba MUDO). La
    // cadencia 1.79M se regenera con los pulsos 3m6 del dominio 54.
    wire clk_enable_1m8;
    reg clk_1m8_prev;
    always @ (posedge clk_54m) begin
        if (clk_enable_3m6_54) begin
            clk_1m8 <= ~clk_1m8;
        end
    end
    assign clk_enable_1m8 = (clk_enable_3m6_54 == 1 && clk_1m8 == 1);

    // ===== r10 (_30dbg): AUTO-TEST del PSG (beeper sin CPU) =====
    // De t=1s a t=3s tras el reset, un FSM escribe directamente los registros
    // del psg1 (R7=tono A, R0/R1=periodo ~262Hz, R8=vol 15) y al salir lo
    // silencia. Si SUENA el pitido: chip+mezcla OK -> el corte esta en el
    // camino CPU->PSG. Si NO suena: chip/sintesis.
    reg [27:0] psgtest_cnt = 28'd0;
    always @(posedge clk_54m) begin
        if (~bus_reset_n) psgtest_cnt <= 28'd0;
        else if (psgtest_cnt != 28'hFFFFFFF) psgtest_cnt <= psgtest_cnt + 28'd1;
    end
    wire psgtest_win = (psgtest_cnt > 28'd54000000) && (psgtest_cnt < 28'd162000000);
    // secuencia: 5 escrituras (una cada 64 ciclos: fase addr 24c / data 24c / nop)
    reg [2:0]  ptst_idx = 3'd0;
    reg [5:0]  ptst_ph  = 6'd0;
    reg        ptst_done = 1'b0;
    reg [7:0]  ptst_da   = 8'd0;
    reg        ptst_bdir = 1'b0;
    reg        ptst_bc1  = 1'b0;
    wire [7:0] ptst_reg = (ptst_idx==3'd0) ? 8'd7 :
                          (ptst_idx==3'd1) ? 8'd0 :
                          (ptst_idx==3'd2) ? 8'd1 :
                          (ptst_idx==3'd3) ? 8'd8 : 8'd8;
    wire [7:0] ptst_val = (ptst_idx==3'd0) ? 8'hBE :
                          (ptst_idx==3'd1) ? 8'hAC :
                          (ptst_idx==3'd2) ? 8'h01 :
                          (ptst_idx==3'd3) ? 8'h0F : 8'h00;  // idx4 = silencio final
    reg psgtest_win_d = 1'b0;
    always @(posedge clk_54m) begin
        psgtest_win_d <= psgtest_win;
        if (~bus_reset_n) begin
            ptst_idx <= 3'd0; ptst_ph <= 6'd0; ptst_done <= 1'b0;
            ptst_bdir <= 1'b0; ptst_bc1 <= 1'b0; ptst_da <= 8'd0;
        end
        else if (psgtest_win && !ptst_done) begin
            ptst_ph <= ptst_ph + 6'd1;
            if      (ptst_ph < 6'd24) begin ptst_da <= ptst_reg; ptst_bdir <= 1'b1; ptst_bc1 <= 1'b1; end
            else if (ptst_ph < 6'd48) begin ptst_da <= ptst_val; ptst_bdir <= 1'b1; ptst_bc1 <= 1'b0; end
            else begin
                ptst_bdir <= 1'b0; ptst_bc1 <= 1'b0;
                if (ptst_ph == 6'd63) begin
                    if (ptst_idx == 3'd3) ptst_done <= 1'b1;  // beep armado; queda sonando
                    else ptst_idx <= ptst_idx + 3'd1;
                end
            end
        end
        else if (!psgtest_win && psgtest_win_d && ptst_done) begin
            // fin de ventana: re-armar para la escritura de silencio (idx 4)
            ptst_idx <= 3'd4; ptst_ph <= 6'd0; ptst_done <= 1'b0;
        end
        else if (!psgtest_win && !ptst_done && ptst_idx == 3'd4) begin
            ptst_ph <= ptst_ph + 6'd1;
            if      (ptst_ph < 6'd24) begin ptst_da <= ptst_reg; ptst_bdir <= 1'b1; ptst_bc1 <= 1'b1; end
            else if (ptst_ph < 6'd48) begin ptst_da <= ptst_val; ptst_bdir <= 1'b1; ptst_bc1 <= 1'b0; end
            else begin
                ptst_bdir <= 1'b0; ptst_bc1 <= 1'b0;
                if (ptst_ph == 6'd63) ptst_done <= 1'b1;
            end
        end
    end
    // v3.0 BASE MINIMA: beeper de diagnostico DESARMADO (el PSG quedo absuelto
    // en la ronda 9; el FSM queda arriba por si hiciera falta re-armarlo).
    wire ptst_active = 1'b0;
    // wire ptst_active = (psgtest_win && !ptst_done) || (!psgtest_win && !ptst_done && ptst_idx == 3'd4);

    YM2149 psg1 (
        .I_DA(ptst_active ? ptst_da : cpu_dout),
        .O_DA(),
        .O_DA_OE_L(),
        .I_A9_L(0),
        .I_A8(1),
        .I_BDIR(ptst_active ? ptst_bdir : psgBdir),
        .I_BC2(1),
        .I_BC1(ptst_active ? ptst_bc1 : psgBc1),
        .I_SEL_L(1),
        .O_AUDIO(psgSound1),
        .I_IOA(psgPA),
        .O_IOA(),
        .O_IOA_OE_L(),
        .I_IOB(psgPB),
        .O_IOB(psgPB),
        .O_IOB_OE_L(),
        
        .ENA(clk_enable_1m8), // clock enable for higher speed operation
        .RESET_L(bus_reset_n),
        .CLK(clk_54m),        // v2.4: PSG en 54M (bus mismo dominio)
        .clkHigh(clk_54m),
        .debug ()
    );

    wire [7:0] psgSound3;
    psg_filter filter1 (
        .clk_27m (clk_27m),
        .reset (~bus_reset_n),
        .data_in (psgSound1),
        .data_out (psgSound3)
    );

    // ===== Second PSG (OCM 2nd-gen standard): I/O 10h=latch, 11h=write, 12h=read =====
    wire psg2Bdir;
    wire psg2Bc1;
    assign psg2Bdir = ( bus_addr[7:2] == 6'b000100 && iorq_wr_n == 0 && bus_addr[1] == 0 ) ? 1 : 0;
    assign psg2Bc1  = ( bus_addr[7:2] == 6'b000100 && ((iorq_rd_n == 0 && bus_addr[1] == 1) || (bus_addr[1] == 0 && iorq_wr_n == 0 && bus_addr[0] == 0)) ) ? 1 : 0;

    wire [7:0] psg2Sound1;
    wire [7:0] psg2_dout;
    wire [7:0] psg2Sound3;
    wire psg2_req_r;
`ifdef ENABLE_PSG2
    YM2149 psg2 (
        .I_DA(cpu_dout),
        .O_DA(psg2_dout),
        .O_DA_OE_L(),
        .I_A9_L(0),
        .I_A8(1),
        .I_BDIR(psg2Bdir),
        .I_BC2(1),
        .I_BC1(psg2Bc1),
        .I_SEL_L(1),
        .O_AUDIO(psg2Sound1),
        .I_IOA(8'hff),
        .O_IOA(),
        .O_IOA_OE_L(),
        .I_IOB(8'hff),
        .O_IOB(),
        .O_IOB_OE_L(),

        .ENA(clk_enable_1m8),
        .RESET_L(bus_reset_n),
        .CLK(clk_54m),        // v2.4: PSG en 54M
        .clkHigh(clk_54m),
        .debug ()
    );

    psg_filter filter2 (
        .clk_27m (clk_27m),
        .reset (~bus_reset_n),
        .data_in (psg2Sound1),
        .data_out (psg2Sound3)
    );

    // PSG2 register read-back at port 12h (detection by players/trackers)
    assign psg2_req_r = ( bus_addr[7:0] == 8'h12 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_rd_n == 0 ) ? 1 : 0;
`else
    // DIETA 16/09: sin segundo PSG. 10h/11h se ignoran, 12h no se decodifica
    // (lee FFh como cualquier puerto vacio) y el mezclador recibe silencio.
    assign psg2Sound1 = 8'd0;
    assign psg2_dout  = 8'hFF;
    assign psg2Sound3 = 8'd0;
    assign psg2_req_r = 1'b0;
`endif

    //opll
    wire opll_req_n; 
    wire [9:0] opll_mo;
    wire [9:0] opll_ro;
    reg [11:0] opll_mix;
    wire [15:0] jt2413_wav;

    // _108: BUS REGISTRADO (medicina _95, patron y54_*): el jt2413 decodificaba
    // el bus CRUDO del T80 (flanco de bajada) y rotaba como perdedor de la
    // loteria de placement (p0r0: -0.269 en cpu1/WR_n -> opll/u_mmr). Flop del
    // bus = cono trivial; el strobe de escritura del Z80 dura cientos de ns.
    reg        o54_iorq_n, o54_wr_n;
    reg        o54_a0;
    reg [6:0]  o54_adr71;
    reg [7:0]  o54_din;
    always @(posedge clk_54m) begin
        o54_iorq_n <= bus_iorq_n;
        o54_wr_n   <= bus_wr_n;
        o54_a0     <= bus_addr[0];
        o54_adr71  <= bus_addr[7:1];
        o54_din    <= cpu_dout;
    end
    assign opll_req_n = ( o54_iorq_n == 1'b0 && o54_adr71 == 7'b0111110  &&  o54_wr_n == 1'b0 )  ? 1'b0 : 1'b1;    // I/O:7C-7Dh   / OPLL (YM2413)

`ifdef ENABLE_OPLL
    jt2413 opll(
        .rst (~bus_reset_n),        // rst should be at least 6 clk&cen cycles long
        .clk (clk_54m),        // F3/_38: OPLL a 54M+cen (patron smstang con el MISMO chip:
        .cen (clk_enable_3m6_54),   //  bus mismo-dominio y fuera del arbol 27M — su carga
                                    //  re-sorteaba el hold de la paleta del VDP)
        .din (o54_din),
        .addr (o54_a0),
        .cs_n (opll_req_n),
        .wr_n (1'b0),
        // combined output
        .snd (jt2413_wav),
        .sample   ( )
    );
`else
    assign jt2413_wav = 16'd0;      // BASE MINIMA v3.0: OPLL fuera
`endif

    // ===== Y8950 (MSX-Audio) — FM primero via jtopl2 (F2/_79) =====
    // Puertos I/O C0h/C1h (unidad primaria): C0=registro/status, C1=dato.
    // Mismo patron de escritura que el OPLL (write = !cs_n && !wr_n, con wr_n=0
    // y cs_n = strobe de escritura). dout de jtopl es COMBINACIONAL (byte de
    // status: IRQ/timer1/timer2) — se rutea al bus en lecturas de C0/C1, que es
    // lo que la deteccion y los replayers de MSX-Audio necesitan. ADPCM-B en un
    // build posterior (jt10_adpcmb + RAM de samples).
    wire        y8950_req_n;
    wire        y8950_rd_r;
    wire [7:0]  y8950_dout;
    wire [15:0] y8950_wav;
    wire        y8950_int_n;   // _81: hacia el /INT del Z80 (wired-AND)
    wire        opl4_int_n;    // _108: timer OPL4 -> /INT (VGMPlay/MBWave)
    // _95: BUS REGISTRADO (patron _91) para el jtopl2 — el T80 lanza en el
    // flanco de BAJADA de clk_54m y el decode al de subida deja 9.26ns menos
    // el cono: este camino (IORQ->u_mmr/value_*) rotaba como perdedor de la
    // loteria de placement (p0r1: -0.384). Flop directo del bus = cono
    // trivial que SI cierra; el decode pasa a tener ciclo completo. El
    // strobe de escritura del Z80 dura cientos de ns: +18.5ns es nada.
    // (Las strobes del glue ADPCM de abajo ya iban doble-registradas.)
    reg        y54_iorq_n, y54_wr_n;
    reg [1:0]  y54_addr;               // A[1:0] basta: decode C0-C1 + addr[0]
    reg        y54_adr_c0c1;           // A[7:1]==1100000 registrado
    reg [7:0]  y54_din;
    always @(posedge clk_54m) begin
        y54_iorq_n  <= bus_iorq_n;
        y54_wr_n    <= bus_wr_n;
        y54_addr    <= bus_addr[1:0];
        y54_adr_c0c1<= (bus_addr[7:1] == 7'b1100000);
        y54_din     <= cpu_dout;
    end
    assign y8950_req_n = ( y54_iorq_n == 1'b0 && y54_adr_c0c1 && y54_wr_n == 1'b0 ) ? 1'b0 : 1'b1;   // I/O:C0-C1h escritura
    assign y8950_rd_r  = ( bus_iorq_n == 1'b0 && bus_addr[7:1] == 7'b1100000 && bus_rd_n == 1'b0 ) ? 1'b1 : 1'b0;   // I/O:C0-C1h lectura (status/dato)

`ifdef ENABLE_Y8950
    wire [7:0] jtopl2_dout;          // status del jtopl: {~irq_n, ft1, ft2, 5'd6}
    jtopl2 y8950(
        .rst  (~bus_reset_n),        // rst >= 6 ciclos clk&cen
        .clk  (clk_54m),             // mismo dominio que el OPLL
        .cen  (clk_enable_3m6_54),   // FM 3.58 MHz (identico al OPLL)
        .din  (y54_din),             // _95: bus registrado (coherente con cs_n)
        .addr (y54_addr[0]),         // 0=registro (C0), 1=dato (C1)
        .cs_n (y8950_req_n),         // strobe de escritura (patron OPLL)
        .wr_n (1'b0),
        .dout (jtopl2_dout),
        .irq_n( ),
        // combined output
        .snd  (y8950_wav),
        .sample ( )
    );

`ifdef ENABLE_Y8950_ADPCM
    // ===== ADPCM-B (_80): glue openMSX-exacto + decoder jt10 + 32KB BSRAM =====
    // Strobes de 1 ciclo (54M) con doble registro: el dato del Z80 lleva ya
    // decenas de ns estable cuando dispara el flanco detectado en d1&~d2.
    reg  y8950_wr_d1, y8950_wr_d2, y8950_rdc1_d1, y8950_rdc1_d2;
    wire y8950_wr_any = (bus_iorq_n == 1'b0 && bus_addr[7:1] == 7'b1100000 && bus_wr_n == 1'b0);
    wire y8950_rdc1_any = (bus_iorq_n == 1'b0 && bus_addr[7:0] == 8'hC1 && bus_rd_n == 1'b0 && bus_m1_n == 1'b1);
    always @(posedge clk_54m) begin
        y8950_wr_d1   <= y8950_wr_any;   y8950_wr_d2   <= y8950_wr_d1;
        y8950_rdc1_d1 <= y8950_rdc1_any; y8950_rdc1_d2 <= y8950_rdc1_d1;
    end
    wire y8950_wrc0_stb = y8950_wr_d1 & ~y8950_wr_d2 & ~bus_addr[0];
    wire y8950_wrc1_stb = y8950_wr_d1 & ~y8950_wr_d2 &  bus_addr[0];
    wire y8950_rdc1_stb = y8950_rdc1_d1 & ~y8950_rdc1_d2;

    wire [7:0] y8950_status_c0;
    wire [7:0] y8950_data_c1;
    wire signed [15:0] y8950_adpcm_wav;
    wire y8950_irq_w;

    // _159: puerto de la RAM de muestras (256KB fuera del chip)
    wire        adpcm_mem_req_t, adpcm_mem_we, adpcm_mem_done_t;
    wire [17:0] adpcm_mem_addr;
    wire [7:0]  adpcm_mem_wdata;
    wire [15:0] adpcm_mem_rword;
    wire [7:0]  adpcm_mem_diag;      // {wq_lost, wd_hits} — salud del camino

    y8950_adpcm uadpcm(
        .clk       (clk_54m),
        .cen3m6    (clk_enable_3m6_54),
        .rst_n     (bus_reset_n),
        .wr_c0     (y8950_wrc0_stb),
        .wr_c1     (y8950_wrc1_stb),
        .rd_c1     (y8950_rdc1_stb),
        .din       (cpu_dout),
        .ft1       (jtopl2_dout[6]),
        .ft2       (jtopl2_dout[5]),
        .status    (y8950_status_c0),
        .data_dout (y8950_data_c1),
        .irq       (y8950_irq_w),        // flags visibles (ya enmascarados)
        .pcm_out   (y8950_adpcm_wav),
        .mem_req_t (adpcm_mem_req_t),
        .mem_we    (adpcm_mem_we),
        .mem_addr  (adpcm_mem_addr),
        .mem_wdata (adpcm_mem_wdata),
        .mem_rword (adpcm_mem_rword),
        .mem_done_t(adpcm_mem_done_t),
        .mem_diag  (adpcm_mem_diag)
    );

    // _159: las muestras viven en la SDRAM (puerto wv2, filas 5120+). Con el
    // wv2 ocupado (linea de respaldo _137) el shim cae a los 32KB de BSRAM
    // de siempre — misma interfaz, cero cambios en el modulo de arriba.
`ifdef ENABLE_ADPCM_SDRAM
    adpcm_sdram #(.FALLBACK_BSRAM(0)) uadpcmmem (
        .clk_host   (clk_54m),
        .rst_n      (bus_reset_n),
        .req_toggle (adpcm_mem_req_t),
        .we         (adpcm_mem_we),
        .addr       (adpcm_mem_addr),
        .wdata      (adpcm_mem_wdata),
        .rword      (adpcm_mem_rword),
        .done_toggle(adpcm_mem_done_t),
        .clk_108m   (clk_108m),
        .wv_req     (wv2_req),
        .wv_we      (wv2_we),
        .wv_addr    (wv2_addr),
        .wv_wdata   (wv2_wdata),
        .wv_dout    (wv2_dout),
        .wv_done    (wv2_done)
    );
`else
    adpcm_sdram #(.FALLBACK_BSRAM(1)) uadpcmmem (
        .clk_host   (clk_54m),
        .rst_n      (bus_reset_n),
        .req_toggle (adpcm_mem_req_t),
        .we         (adpcm_mem_we),
        .addr       (adpcm_mem_addr),
        .wdata      (adpcm_mem_wdata),
        .rword      (adpcm_mem_rword),
        .done_toggle(adpcm_mem_done_t),
        .clk_108m   (clk_108m),
        .wv_req     ( ),
        .wv_we      ( ),
        .wv_addr    ( ),
        .wv_wdata   ( ),
        .wv_dout    (16'd0),
        .wv_done    (1'b0)
    );
`endif
    // C0 = status compuesto (timers+EOS+BUF_RDY+PCM_BSY); C1 = puerto de datos
    assign y8950_dout = bus_addr[0] ? y8950_data_c1 : y8950_status_c0;
    // _81: al /INT del Z80 como en el Music Module real (activo-bajo). La
    // mascara del reg 4 arranca toda tapada -> ni una IRQ hasta que el
    // software la pida explicitamente.
  `ifdef ENABLE_Y8950_IRQ
    assign y8950_int_n = ~y8950_irq_w;
  `else
    assign y8950_int_n = 1'b1;
  `endif
`else
    wire signed [15:0] y8950_adpcm_wav = 16'sd0;
    assign y8950_dout = jtopl2_dout;     // _79: status del jtopl en C0/C1
    assign y8950_int_n = 1'b1;
`endif

`else
    assign y8950_wav  = 16'd0;
    assign y8950_dout = 8'hFF;
    wire signed [15:0] y8950_adpcm_wav = 16'sd0;
    assign y8950_int_n = 1'b1;
`endif

    // ===== DDR3 wave memory (_86): bring-up + puerto debug 34h-37h =====
    // 34h=addr[7:0] 35h=addr[15:8] 36h=addr[21:16] (write dispara prefetch)
    // 37h: OUT=escribir byte (autoinc al completar) / IN=byte prefetchado
    //      (y dispara prefetch de addr+1 — patron readData del ADPCM)
    // IN 36h = status {6'b0, busy, ready}
    wire        wdbg_rd34_w;             // _95: IN 34h = diag DDR3
    wire        wdbg_rd35_w;             // _95: IN 35h = diag motor
    wire        wdbg_rd36_w;
    wire        wdbg_rd37_w;
    wire [7:0]  wdbg_status;
    wire [7:0]  wdbg_rdata;
    wire [7:0]  wdbg_diag_ddr3;          // {calib_drop, wd_fires[2:0], wd_ops[3:0]}
    wire [7:0]  wdbg_diag_eng;           // {ifw_hits[3:0], alive[3:0]}
    // _95: los weng_* van declarados AQUI, ANTES de la instancia que los usa
    // (Gowin declara implicitos de 1 bit si no — leccion EX3638).
    wire        weng_req, weng_we, weng_done;
    wire [21:0] weng_addr;
    wire [7:0]  weng_wdata, weng_rdata;
    wire [15:0] weng_rword;              // _104: palabra (cache de palabra)
    // _104: reloj del motor = clk_wave375 (37.5MHz, CLKOUT4 del PLLA — misma
    // familia/VCO que 54/108: paths sincronos cronometrados, cero CDC).
    // Margen del CE: 37.5/33.8688 = 10.7% (a 36MHz el credito crecia sin
    // freno en la sim de 7 slots: los stalls superaban el 6.3% de margen).
`ifdef ENABLE_WAVE_DDR3
    // _103: BUS REGISTRADO (regla de oro _91) — este decoder era de la _86,
    // ANTERIOR a la regla, y decodificaba el bus CRUDO del T80 (flanco de
    // bajada): la cadena de prefetch del IN 37h podia ver stbs DOBLES en
    // flancos sucios -> DESLIZAMIENTO de direccion -> el INTEG jamas paso
    // en HW (F2DF estable con TODO lo demas leyendo perfecto) y las sumas
    // 065B/01B9/D187/... eran en parte ESTE artefacto, no (solo) la DDR3.
    reg        wdbgb_iorq_n, wdbgb_rd_n, wdbgb_wr_n, wdbgb_m1_n;
    reg [7:0]  wdbgb_addr, wdbgb_din;
    always @(posedge clk_54m) begin
        wdbgb_iorq_n <= bus_iorq_n;
        wdbgb_rd_n   <= bus_rd_n;
        wdbgb_wr_n   <= bus_wr_n;
        wdbgb_m1_n   <= bus_m1_n;
        wdbgb_addr   <= bus_addr[7:0];
        wdbgb_din    <= cpu_dout;
    end
    wire wdbg_sel    = (wdbgb_iorq_n == 1'b0) && (wdbgb_m1_n == 1'b1) && (wdbgb_addr[7:2] == 6'b001101);
    wire wdbg_wr_any = wdbg_sel && (wdbgb_wr_n == 1'b0);
    wire wdbg_rd_any = wdbg_sel && (wdbgb_rd_n == 1'b0);
    assign wdbg_rd34_w = wdbg_rd_any && (wdbgb_addr[1:0] == 2'b00);
    assign wdbg_rd35_w = wdbg_rd_any && (wdbgb_addr[1:0] == 2'b01);
    assign wdbg_rd36_w = wdbg_rd_any && (wdbgb_addr[1:0] == 2'b10);
    assign wdbg_rd37_w = wdbg_rd_any && (wdbgb_addr[1:0] == 2'b11);

    reg wdbg_wr_d1, wdbg_wr_d2, wdbg_rd37_d1, wdbg_rd37_d2;
    always @(posedge clk_54m) begin
        wdbg_wr_d1   <= wdbg_wr_any;   wdbg_wr_d2   <= wdbg_wr_d1;
        wdbg_rd37_d1 <= wdbg_rd37_w;   wdbg_rd37_d2 <= wdbg_rd37_d1;
    end
    wire wdbg_wr_stb   = wdbg_wr_d1 & ~wdbg_wr_d2;
    // _88: prefetch encadenado en el flanco de BAJADA del IN (RD ya liberado,
    // Z80 ya latcheo). Con el flanco de subida la DDR3 actualizaba rdata ANTES
    // de que el Z80 latchease -> leia siempre 1 byte por delante (DIAG A/B del
    // HW: read(i)=write(i+1)). Las escrituras no tienen esta carrera.
    wire wdbg_rd37_stb = ~wdbg_rd37_d1 & wdbg_rd37_d2;

    reg  [21:0] wdbg_addr;
    reg         wdbg_req, wdbg_we, wdbg_inc_pend, wdbg_busy_d;
    reg  [7:0]  wdbg_wdata;
    wire        wdbg_done, wdbg_ready;
    wire        wdbg_busy = (wdbg_req != wdbg_done);

    // ---- _87: loader YRW801 flash(0x500000, 2MB) -> DDR3 en background ----
    reg         wl_active, wl_done, wl_primed;
    reg  [3:0]  wl_state;      // _100: 4 bits (estados de verificacion)
    reg  [23:0] wl_flash_addr;
    reg  [21:0] wl_count;
    reg         wl_flash_rd, wl_flash_term;
    reg  [21:0] wl_tcnt;       // _90: timeout del cierre; _95: 22 bits — el
                               // bit6 sigue siendo el timeout corto (64c) y
                               // el bit21 es el duro (~39ms) de los estados
    reg  [2:0]  wl_retries;    // _95/_100: intentos copia+verify
    reg         wl_err;        // _95: pegajoso — reintentos agotados
    // _100: VERIFICACION flash-vs-DDR3 — el MAL-FIJO por arranque (sumas
    // 065B/01B9/D187 estables dentro del boot, distintas entre boots) es el
    // OJO de la calibracion DDR3: cada calibracion aterriza distinto y a
    // veces corrompe fijo. Tras copiar, se re-streamea la flash (verdad
    // absoluta) comparando byte a byte contra la DDR3; si hay errores ->
    // recalibracion FORZADA + recopia (hasta 3 intentos). Resultados en la
    // PROPIA DDR3 @0x3FFFF8 (el ROM los imprime): V,intento,verr16,addr24,A5
    reg         wl_verify;     // 0=copiando, 1=verificando
    reg  [15:0] wl_verr;       // errores del verify (saturante)
    reg  [21:0] wl_vfirst;     // direccion del PRIMER error (sentinel=3FFFFF)
    reg  [2:0]  wl_vres_i;     // indice de escritura del bloque de resultados
    reg  [7:0]  wl_fb;         // byte de flash en comparacion
    reg         wl_recal_tgl;  // toggle -> wave_ddr3.recal_req
    // _101: SONDEO RAPIDO — la loteria del ojo dio ~1 bueno de 10 en HW;
    // verificar 2MB por billete (~5s) era demasiado caro. Ahora cada billete
    // se sondea con 64KB (copia+verify ~0.3s) y SOLO con sondeo limpio se
    // hace la copia+verificacion completa. Hasta 24 billetes; recal profunda
    // (PLL incluido) + retardo LFSR entre billetes para decorrelar.
    reg         wl_probe;      // 1=pasada de sondeo (64KB), 0=pasada completa
    reg  [4:0]  wl_att;        // billetes gastados (el acta lo publica)
    // _103: RECAL EN CALIENTE — la calibracion ocurre en t=0, el momento MAS
    // frio que existira jamas; el die sube 20-30C en los primeros 30-60s y
    // el ojo calibrado-en-frio queda desfasado (evidencia HW: fallo identico
    // desde la 1a vuelta y estable tras calentar = ojo rancio estable, no
    // deriva continua). A los 60s de terminar la carga, UNA recalibracion
    // completa con el die ya a temperatura de regimen + recopia + verify.
    reg  [31:0] wl_warm_cnt;
    reg         wl_warm_done;
    reg  [7:0]  wl_lfsr;       // retardo pseudoaleatorio entre billetes
    // _102: LECTURAS FRIAS — la evidencia HW de la _101 (VERIF LIMPIO try=0
    // + INTEG MAL-FIJO en el MISMO arranque, dos veces) demostro que el ojo
    // malo solo corrompe lecturas tras un HUECO de inactividad: el verify
    // leia a ritmo constante (~2us) y aprobaba ojos que el Z80 (pausas) y
    // el motor (rafagas) sufren. Ahora 1 de cada 8 lecturas del verify
    // espera 0-19us antes de disparar: solo aprueban ojos que aguantan
    // lecturas frias — los de los arranques que SONABAN bien.
    reg  [9:0]  wl_gap;        // hueco frio pendiente (ciclos)
    localparam  WL_FLASH_BASE = 24'h500000;
    localparam  WL_LEN        = 22'h200000;   // 2MB
    localparam  WL_PROBE_LEN  = 22'h010000;   // 64KB de sondeo
    localparam  WL_MAX_ATT    = 5'd24;
    localparam  WL_RES_ADDR   = 22'h3FFFF8;   // bloque de resultados en RAM
    // _95: status ampliado — el ROM lo imprime tal cual en el test 3
    assign wdbg_status = {wl_err, wl_retries, wl_done, wl_active, wdbg_busy, wdbg_ready};

    always @(posedge clk_54m or negedge bus_reset_n) begin
        if (!bus_reset_n) begin
            wdbg_addr <= 22'd0; wdbg_req <= 1'b0; wdbg_we <= 1'b0;
            wdbg_wdata <= 8'd0; wdbg_inc_pend <= 1'b0; wdbg_busy_d <= 1'b0;
            wl_active <= 1'b0; wl_done <= 1'b0; wl_primed <= 1'b0;
            wl_state <= 4'd0; wl_flash_addr <= 24'd0; wl_count <= 22'd0;
            wl_flash_rd <= 1'b0; wl_flash_term <= 1'b0; wl_tcnt <= 22'd0;
            wl_retries <= 3'd0; wl_err <= 1'b0;
            wl_verify <= 1'b0; wl_verr <= 16'd0; wl_vfirst <= 22'h3FFFFF;
            wl_vres_i <= 3'd0; wl_fb <= 8'd0; wl_recal_tgl <= 1'b0;
            wl_probe <= 1'b1; wl_att <= 5'd0; wl_lfsr <= 8'hC3;   // _108: semilla nueva = re-tirada de la loteria de placement
            wl_gap <= 10'd0; wl_warm_cnt <= 32'd0;
            wl_warm_done <= 1'b1;   // _104: SDRAM sin calibracion — recal caliente OFF
        end
        else begin
            wdbg_busy_d <= wdbg_busy;
            // autoinc diferido de las ESCRITURAS: al completar el handshake
            // (la direccion debe quedarse quieta mientras la op esta en vuelo)
            if (wdbg_busy_d && !wdbg_busy && wdbg_inc_pend) begin
                wdbg_addr <= wdbg_addr + 22'd1;
                wdbg_inc_pend <= 1'b0;
            end

`ifdef ENABLE_WAVE_LOADER
            // ---- loader en background: protocolo byte a byte del flash
            //      (calcado del stream del pack) + puerto wave reutilizado ----
            // _101: LFSR libre — fase impredecible al muestrearlo en el
            // retardo entre billetes (x^8+x^6+x^5+x^4, maximal)
            wl_lfsr <= {wl_lfsr[6:0], wl_lfsr[7]^wl_lfsr[5]^wl_lfsr[4]^wl_lfsr[3]};
            case (wl_state)
            4'd0:   // esperar: pack streameado + DDR3 calibrada
                if (flash_idle && wdbg_ready && !wl_done) begin
                    wl_active <= 1'b1;
                    wl_flash_addr <= WL_FLASH_BASE;
                    wl_probe <= 1'b1;                  // _101: sondeo primero
                    wl_count <= WL_PROBE_LEN;
                    wl_primed <= 1'b0;
                    wl_tcnt <= 22'd0;
                    wdbg_addr <= 22'd0;
                    wl_state <= 4'd4;
                end
            3'd4: begin // _90: CERRAR el stream rancio del pack ANTES de leer.
                // El FSM del pack pone su terminate en el MISMO ciclo en que
                // wl_active le roba el mux: el terminate se perdia, el stream
                // del pack quedaba ABIERTO y nuestras lecturas continuaban en
                // 0x480006 (zona borrada = FF) en vez de abrir en 0x500000.
                // La YRW801 acababa copiada desplazada +0x7FFFA. Bug desde la
                // _87, enmascarado porque la zona siempre habia estado vacia.
                //
                // _95: cierre INCONDICIONAL — term alto 256 ciclos seguidos
                // (mas que cualquier byte SPI en vuelo, ~35c) y SIN interpretar
                // busy. La version _90-_94 tomaba "busy=1" como "se esta
                // cerrando", pero busy tambien es 1 en mitad de un byte: en
                // esa carrera soltaba el term, el stream quedaba ABIERTO y la
                // copia salia de la direccion equivocada (= FF si era la cola
                // del pack). El flash atiende terminate solo en WAIT_NEXT
                // (entre bytes) y lo ignora cerrado: sujetarlo 256c cubre
                // abierto-parado, en-mitad-de-byte y ya-cerrado por igual.
                wl_flash_term <= 1'b1;
                wl_tcnt <= wl_tcnt + 22'd1;
                if (wl_tcnt[8]) begin
                    wl_flash_term <= 1'b0;
                    wl_tcnt <= 22'd0;
                    wl_state <= 4'd5;
                end
            end
            4'd5: begin // esperar el reposo del flash (LOAD_CMD: busy=0, CS alto)
                wl_tcnt <= wl_tcnt + 22'd1;
                if (!flash_busy) begin
                    wl_tcnt <= 22'd0;
                    wl_state <= wl_verify ? 4'd9 : 4'd1;  // _100: 2a pasada = verify
                end
                else if (wl_tcnt[21]) begin    // _95: cierre que no acaba (~39ms)
                    wl_tcnt <= 22'd0;
                    wl_state <= 4'd6;
                end
            end
            4'd1: begin // bucle: capturar byte y escribirlo en DDR3
                wl_tcnt <= wl_tcnt + 22'd1;
                if (wl_tcnt[21]) begin         // _95: ~39ms sin aceptar un byte
                    wl_tcnt <= 22'd0;          // — sea lo que sea, reintentar
                    wl_state <= 4'd6;          // la copia entera desde cero
                end
                else if (flash_busy == 1'b0) begin
                    if (~wl_flash_rd) begin
                        if (!flash_write_busy && !wdbg_busy) begin
                            if (wl_primed) begin
                                wdbg_wdata <= flash_dout;   // byte de la lectura previa
                                wdbg_we <= 1'b1;
                                wdbg_req <= ~wdbg_req;
                                wdbg_inc_pend <= 1'b1;      // autoinc al completar
                            end
                            if (wl_count == 22'd0) begin
                                wl_tcnt <= 22'd0;
                                wl_state <= 4'd2;
                            end
                            else begin
                                // _90: NO incrementar antes de la 1a lectura — la
                                // flash latchea addr con el PRIMER rd (off-by-one:
                                // el stream abria en BASE+1)
                                if (wl_primed) wl_flash_addr <= wl_flash_addr + 24'd1;
                                wl_count <= wl_count - 22'd1;
                                wl_flash_rd <= 1'b1;
                                wl_primed <= 1'b1;
                                wl_tcnt <= 22'd0;           // _95: hay progreso
                            end
                        end
                    end
                end
                else wl_flash_rd <= 1'b0;
            end
            4'd2: begin // cerrar el stream del flash
                wl_flash_term <= 1'b1;
                wl_tcnt <= wl_tcnt + 22'd1;
                // _95: el timeout garantiza avanzar SIEMPRE — el reset del
                // motor (opl4pcm_rst_n) depende de wl_done
                if (!wdbg_busy || wl_tcnt[21]) begin
                    wl_flash_term <= 1'b0;
                    wl_tcnt <= 22'd0;
                    if (!wl_verify) begin
                        // _100: copia hecha -> pasada de VERIFICACION
                        wl_verify <= 1'b1;
                        wl_flash_addr <= WL_FLASH_BASE;
                        wl_count <= wl_probe ? WL_PROBE_LEN : WL_LEN;
                        wl_primed <= 1'b0;
                        wdbg_addr <= 22'd0;
                        wl_verr <= 16'd0;
                        wl_vfirst <= 22'h3FFFFF;
                        wl_state <= 4'd4;      // cerrar + reabrir en BASE
                    end
                    else wl_state <= 4'd12;    // verify cerrado -> decidir
                end
            end
            // ---- _100: VERIFY — flash (verdad) vs DDR3 (copia), byte a byte
            4'd9: begin // pedir el siguiente byte de flash (o terminar)
                wl_tcnt <= wl_tcnt + 22'd1;
                if (wl_tcnt[21]) begin wl_tcnt <= 22'd0; wl_state <= 4'd6; end
                else if (!flash_busy && !wl_flash_rd && !flash_write_busy) begin
                    if (wl_count == 22'd0) begin
                        wdbg_addr <= WL_RES_ADDR;   // resultados a la RAM alta
                        wl_vres_i <= 3'd0;
                        wl_tcnt <= 22'd0;
                        wl_state <= 4'd11;
                    end
                    else begin
                        if (wl_primed) wl_flash_addr <= wl_flash_addr + 24'd1;
                        wl_count <= wl_count - 22'd1;
                        wl_flash_rd <= 1'b1;
                        wl_primed <= 1'b1;
                        wl_tcnt <= 22'd0;
                        wl_state <= 4'd13;
                    end
                end
            end
            4'd13: begin // esperar el byte de flash -> lanzar lectura DDR3
                wl_tcnt <= wl_tcnt + 22'd1;
                if (wl_tcnt[21]) begin wl_tcnt <= 22'd0; wl_state <= 4'd6; end
                else if (flash_busy) wl_flash_rd <= 1'b0;
                else if (!wl_flash_rd) begin
                    wl_fb <= flash_dout;
                    if (wl_lfsr[2:0] == 3'b000) begin
                        // _102: lectura FRIA — hueco 0-19us antes de leer
                        wl_gap <= {wl_lfsr[7:2], 4'd0};
                        wl_tcnt <= 22'd0;
                        wl_state <= 4'd8;
                    end
                    else begin
                        wdbg_we <= 1'b0;
                        wdbg_req <= ~wdbg_req;  // lectura DDR3 en wdbg_addr
                        wl_tcnt <= 22'd0;
                        wl_state <= 4'd10;
                    end
                end
            end
            4'd8: begin // _102: hueco frio y despues la lectura
                if (wl_gap == 10'd0) begin
                    wdbg_we <= 1'b0;
                    wdbg_req <= ~wdbg_req;
                    wl_tcnt <= 22'd0;
                    wl_state <= 4'd10;
                end
                else wl_gap <= wl_gap - 10'd1;
            end
            4'd10: begin // esperar DDR3 y comparar
                wl_tcnt <= wl_tcnt + 22'd1;
                if (wl_tcnt[21]) begin wl_tcnt <= 22'd0; wl_state <= 4'd6; end
                else if (!wdbg_busy) begin
                    if (wdbg_rdata != wl_fb) begin
                        if (wl_verr != 16'hFFFF) wl_verr <= wl_verr + 16'd1;
                        if (wl_vfirst == 22'h3FFFFF) wl_vfirst <= wdbg_addr;
                    end
                    wdbg_addr <= wdbg_addr + 22'd1;
                    wl_tcnt <= 22'd0;
                    wl_state <= 4'd9;
                end
            end
            4'd11: begin // volcar el bloque de resultados a DDR3 @3FFFF8
                wl_tcnt <= wl_tcnt + 22'd1;
                if (wl_tcnt[21]) begin wl_tcnt <= 22'd0; wl_state <= 4'd12; end
                else if (!wdbg_busy) begin
                    wdbg_we <= 1'b1;
                    wdbg_wdata <= (wl_vres_i == 3'd0) ? 8'h56 :             // 'V'
                                  (wl_vres_i == 3'd1) ? {3'd0, wl_att} :    // billetes
                                  (wl_vres_i == 3'd2) ? wl_verr[7:0] :
                                  (wl_vres_i == 3'd3) ? wl_verr[15:8] :
                                  (wl_vres_i == 3'd4) ? wl_vfirst[7:0] :
                                  (wl_vres_i == 3'd5) ? wl_vfirst[15:8] :
                                  (wl_vres_i == 3'd6) ? {2'd0, wl_vfirst[21:16]} :
                                                        8'hA5;              // fin
                    wdbg_req <= ~wdbg_req;
                    wdbg_inc_pend <= 1'b1;
                    wl_tcnt <= 22'd0;
                    if (wl_vres_i == 3'd7) wl_state <= 4'd2;  // cerrar stream
                    else wl_vres_i <= wl_vres_i + 3'd1;
                end
            end
            4'd12: begin // decidir: limpio, mas billetes, o rendirse
                if (wl_verr == 16'd0) begin
                    if (wl_probe) begin
                        // _101: sondeo limpio -> ahora la copia COMPLETA
                        wl_probe <= 1'b0;
                        wl_verify <= 1'b0;
                        wl_flash_addr <= WL_FLASH_BASE;
                        wl_count <= WL_LEN;
                        wl_primed <= 1'b0;
                        wdbg_addr <= 22'd0;
                        wl_tcnt <= 22'd0;
                        wl_state <= 4'd4;
                    end
                    else begin                 // completa verificada: LIMPIO
                        wl_done   <= 1'b1;
                        wl_active <= 1'b0;
                        wl_state  <= 4'd3;
                    end
                end
                else if (wl_att >= WL_MAX_ATT) begin
                    wl_err    <= 1'b1;         // billetes agotados: sonara
                    wl_done   <= 1'b1;         // como pueda, y el acta lo dice
                    wl_active <= 1'b0;
                    wl_state  <= 4'd3;
                end
                else begin
                    // _100/_101: ojo malo — recal PROFUNDA y otro billete
                    wl_recal_tgl <= ~wl_recal_tgl;
                    wl_att <= wl_att + 5'd1;
                    if (wl_retries != 3'd7) wl_retries <= wl_retries + 3'd1;
                    wl_verify <= 1'b0;
                    wl_probe <= 1'b1;          // el fallo full tambien resondea
                    wl_tcnt <= 22'd0;
                    wl_state <= 4'd14;
                end
            end
            4'd14: begin // esperar a que la calibracion CAIGA (PLL+IP en reset)
                wl_tcnt <= wl_tcnt + 22'd1;
                if (!wdbg_ready) begin wl_tcnt <= 22'd0; wl_state <= 4'd15; end
                else if (wl_tcnt[21]) begin    // el pulso no llego: reintenta
                    wl_tcnt <= 22'd0; wl_state <= 4'd15;
                end
            end
            4'd15:  // esperar la calibracion NUEVA (el watchdog insiste solo)
                if (wdbg_ready) begin
                    wl_tcnt <= 22'd0;
                    wl_state <= 4'd7;          // _101: retardo decorrelador
                end
            4'd7: begin // _101: retardo LFSR (0.3-4.8ms) antes del sondeo
                wl_tcnt <= wl_tcnt + 22'd1;
                if (wl_tcnt[21:14] >= wl_lfsr) begin
                    wl_flash_addr <= WL_FLASH_BASE;
                    wl_count <= WL_PROBE_LEN;
                    wl_primed <= 1'b0;
                    wdbg_addr <= 22'd0;
                    wl_tcnt <= 22'd0;
                    wl_state <= 4'd4;
                end
            end
            4'd3:   // aparcado — _103: timer de RECAL EN CALIENTE (una vez)
                if (!wl_warm_done) begin
                    wl_warm_cnt <= wl_warm_cnt + 32'd1;
                    if (wl_warm_cnt == 32'd3239760000) begin   // 60s a 54MHz
                        wl_warm_done <= 1'b1;
                        wl_recal_tgl <= ~wl_recal_tgl;
                        wl_err    <= 1'b0;
                        wl_done   <= 1'b0;   // motor mudo durante el redo
                        wl_active <= 1'b1;
                        wl_probe  <= 1'b1;
                        wl_verify <= 1'b0;
                        wl_tcnt   <= 22'd0;
                        wl_state  <= 4'd14;
                    end
                end
            4'd6: begin // _95: REINTENTO — cerrar todo y copiar de cero
                wl_flash_term <= 1'b0;
                wl_flash_rd   <= 1'b0;
                wl_verify     <= 1'b0;         // _100: si venia del verify
                if (!wdbg_busy) begin          // (acotado: el watchdog de op
                    wdbg_inc_pend <= 1'b0;     //  de wave_ddr3 lo garantiza)
                    if (wl_retries == 3'd7) begin
                        wl_err    <= 1'b1;     // agotado: rendirse PERO soltar
                        wl_done   <= 1'b1;     // el motor igualmente
                        wl_active <= 1'b0;
                        wl_state  <= 4'd3;
                    end
                    else begin
                        wl_retries <= wl_retries + 3'd1;
                        wl_flash_addr <= WL_FLASH_BASE;
                        wl_count   <= wl_probe ? WL_PROBE_LEN : WL_LEN;
                        wl_primed  <= 1'b0;
                        wdbg_addr  <= 22'd0;
                        wl_tcnt    <= 22'd0;
                        wl_state   <= 4'd4;
                    end
                end
            end
            default: ;
            endcase
`endif

            if (wdbg_wr_stb && !wl_active) begin
                case (wdbgb_addr[1:0])               // _103: bus registrado
                2'b00: wdbg_addr[7:0]   <= wdbgb_din;
                2'b01: wdbg_addr[15:8]  <= wdbgb_din;
                2'b10: begin
                    wdbg_addr[21:16] <= wdbgb_din[5:0];
`ifdef ENABLE_WAVE_LOADER
                    // _103: OUT 36h con bit7 = RECALIBRAR EN CALIENTE a
                    // demanda (recal profunda + recopia + verify; el motor
                    // queda mudo durante el redo). Para el experimento del
                    // ojo-frio-vs-caliente sin esperar el timer.
                    if (wdbgb_din[7] && wl_done) begin
                        wl_recal_tgl <= ~wl_recal_tgl;
                        wl_err    <= 1'b0;
                        wl_done   <= 1'b0;
                        wl_active <= 1'b1;
                        wl_probe  <= 1'b1;
                        wl_verify <= 1'b0;
                        wl_tcnt   <= 22'd0;
                        wl_state  <= 4'd14;
                    end
`endif
                    if (!wdbg_busy) begin            // prefetch de la nueva dir
                        wdbg_we <= 1'b0;
                        wdbg_req <= ~wdbg_req;
                    end
                end
                2'b11: if (!wdbg_busy) begin         // escribir byte
                    wdbg_we <= 1'b1;
                    wdbg_wdata <= wdbgb_din;
                    wdbg_req <= ~wdbg_req;
                    wdbg_inc_pend <= 1'b1;
                end
                endcase
            end
            else if (wdbg_rd37_stb && !wdbg_busy && !wl_active) begin
                // devolvio el byte prefetchado: encadenar prefetch de addr+1
                wdbg_addr <= wdbg_addr + 22'd1;
                wdbg_we <= 1'b0;
                wdbg_req <= ~wdbg_req;
            end
        end
    end

    // _104: la wave vive en la SDRAM del dock (la DDR3 del SOM resulto
    // analogicamente marginal en esta placa — saga _94-_103). El shim
    // conserva la interfaz del wave_ddr3: el loader wl, el verify y el
    // puerto debug 34-37h funcionan SIN CAMBIOS.
    wave_sdram uwsdram (
        .clk_host   (clk_54m),
        .rst_n      (bus_reset_n),
        .req_toggle (wdbg_req),
        .we         (wdbg_we),
        .addr       (wdbg_addr),
        .wdata      (wdbg_wdata),
        .rdata      (wdbg_rdata),
        .done_toggle(wdbg_done),
        .ready      (wdbg_ready),
        .clk_eng    (clk_wave375),
        .eng_req    (weng_req),
        .eng_we     (weng_we),
        .eng_addr   (weng_addr),
        .eng_wdata  (weng_wdata),
        .eng_rdata  (weng_rdata),
        .eng_rword  (weng_rword),
        .eng_done_t (weng_done),
        .diag       (wdbg_diag_ddr3),
        .clk_108m   (clk_108m),
        .wv_req     (wv_req),
        .wv_we      (wv_we),
        .wv_addr    (wv_addr),
        .wv_wdata   (wv_wdata),
        .wv_dout    (wv_dout),
        .wv_done    (wv_done)
    );

`ifndef ENABLE_VRAM_DDR3
    // pines DDR3 del SOM en reposo seguro (la IP y su PLL fuera del build;
    // con _128X los conduce u_vddr3 — la VRAM del V9968 vive alli)
    assign ddr_addr = 15'd0;  assign ddr_bank = 3'd0;
    assign ddr_cs = 1'b1;     assign ddr_ras = 1'b1;
    assign ddr_cas = 1'b1;    assign ddr_we = 1'b1;
    assign ddr_ck = 1'b0;     assign ddr_ck_n = 1'b1;
    assign ddr_cke = 1'b0;    assign ddr_odt = 1'b0;
    assign ddr_reset_n = 1'b0; assign ddr_dm = 2'b11;
    assign ddr_dq = 16'hzzzz; assign ddr_dqs = 2'bzz; assign ddr_dqs_n = 2'bzz;
`endif
`else
    assign wdbg_rd34_w = 1'b0;
    assign wdbg_rd35_w = 1'b0;
    assign wdbg_rd36_w = 1'b0;
    assign wdbg_rd37_w = 1'b0;
    assign wdbg_status = 8'hFF;
    assign wdbg_rdata  = 8'hFF;
    assign wdbg_diag_ddr3 = 8'hFF;
`ifndef ENABLE_VRAM_DDR3
    // DDR3 en reposo seguro (con _128X los pines los conduce u_vddr3)
    assign ddr_addr = 15'd0;  assign ddr_bank = 3'd0;
    assign ddr_cs = 1'b1;     assign ddr_ras = 1'b1;
    assign ddr_cas = 1'b1;    assign ddr_we = 1'b1;
    assign ddr_ck = 1'b0;     assign ddr_ck_n = 1'b1;
    assign ddr_cke = 1'b0;    assign ddr_odt = 1'b0;
    assign ddr_reset_n = 1'b0; assign ddr_dm = 2'b11;
    assign ddr_dq = 16'hzzzz; assign ddr_dqs = 2'bzz; assign ddr_dqs_n = 2'bzz;
`endif
`endif

    // ===== MoonSound FM (_82): OPL3 en C4-C7 + stub wave 7E/7F =====
    wire        opl4fm_rd_w;
    wire        opl4wave_rd_w;
    wire [7:0]  opl4fm_dout;
    wire [7:0]  opl4wave_dout;
    wire signed [15:0] opl4fm_wav;
`ifdef ENABLE_OPL4FM
    opl4fm uopl4fm (
        .rst_n     (bus_reset_n),
        .clk_host  (clk_54m),
        .clk_opl3  (clk_27m),      // _84: reloj hermano (ver nota arriba)
        .iorq_n    (bus_iorq_n),
        .rd_n      (bus_rd_n),
        .wr_n      (bus_wr_n),
        .m1_n      (bus_m1_n),
        .addr      (bus_addr[7:0]),
        .din       (cpu_dout),
        .wave_status (opl4wave_status),  // _89: {LD,BUSY} del motor en C4/C6
        .fm_rd     (opl4fm_rd_w),
        .wave_rd   (opl4wave_rd_w),
        .dout      (opl4fm_dout),
        .wave_dout (opl4wave_dout),
        .pcm_out   (opl4fm_wav),
        .int_n     (opl4_int_n)
    );
`else
    assign opl4fm_rd_w   = 1'b0;
    assign opl4wave_rd_w = 1'b0;
    assign opl4_int_n    = 1'b1;   // _108: sin OPL4, sin IRQ
    assign opl4fm_dout   = 8'hFF;
    assign opl4wave_dout = 8'hFF;
    assign opl4fm_wav    = 16'sd0;
`endif

    // ===== MoonSound WAVE (_89): motor PCM 24 slots (srg320) en clk_x1 =====
    // El motor vive en el dominio clk_x1 de la propia DDR3 (74.25MHz) con CE
    // fraccionario 33.8688MHz medio -> 44.1kHz exactos; el fetch de onda va
    // directo al puerto eng_* de wave_ddr3 SIN CDC. Arranca en reset hasta
    // que la DDR3 calibra Y el loader ha copiado la YRW801.
    wire        opl4pcm_rd_w;
    wire [7:0]  opl4pcm_dout;
    wire [1:0]  opl4wave_status;
    wire signed [15:0] opl4pcm_l, opl4pcm_r;
    wire [5:0]  opl4_mixfm;    // _110: reg F8 del motor (via opl4_pcm)
    wire        opl4_dbg_tx;   // _111: telemetria UART (E22)
    // (_104: los weng_* estan declarados arriba, junto al bloque wdbg;
    //  el reloj del motor es clk_wave375 = CLKOUT4 del PLLA)
`ifdef ENABLE_OPL4_WAVE
    wire opl4pcm_rst_n = bus_reset_n & wdbg_ready & wl_done;

    opl4_pcm uopl4pcm (
        .rst_n       (bus_reset_n),
        .clk_host    (clk_54m),
        .iorq_n      (bus_iorq_n),
        .rd_n        (bus_rd_n),
        .wr_n        (bus_wr_n),
        .m1_n        (bus_m1_n),
        .addr        (bus_addr[7:0]),
        .din         (cpu_dout),
        .wave_rd     (opl4pcm_rd_w),
        .wave_dout   (opl4pcm_dout),
        .wave_wait_n (opl4pcm_wait_n),
        .wave_status (opl4wave_status),
        .mix_fm      (opl4_mixfm),
        .dbg_tx      (opl4_dbg_tx),
        .pcm_l       (opl4pcm_l),
        .pcm_r       (opl4pcm_r),
        .clk_eng     (clk_wave375),   // _104: 37.5MHz del PLLA (CLKOUT4)
        .eng_rst_n   (opl4pcm_rst_n),
        .mem_req     (weng_req),
        .mem_we      (weng_we),
        .mem_addr    (weng_addr),
        .mem_wdata   (weng_wdata),
        .mem_rdata   (weng_rdata),
        .mem_rword   (weng_rword),    // _104: palabra (cache de palabra)
        .mem_done_t  (weng_done),
        .diag        (wdbg_diag_eng),
        // _114diag: estado del video a la telemetria (COM11). {pll27_lock,
        // frame_cnt[2:0]} del modo activo; opl4_pcm lo cruza a clk_eng.
        .vid_diag    ({pll27_lock, dbg_video_w[0] ? dbg_fdiv_pal[2:0]
                                                  : dbg_fdiv_ntsc[2:0]})
    );
`else
    assign opl4pcm_rd_w   = 1'b0;
    assign opl4pcm_dout   = 8'hFF;
    assign opl4pcm_wait_n = 1'b1;
    assign opl4wave_status = 2'b00;
    assign opl4pcm_l = 16'sd0;
    assign opl4_mixfm = 6'd0;   // _110: sin motor, FM a 0dB
    assign opl4_dbg_tx = 1'b1;  // _111: sin motor, linea en reposo
    assign opl4pcm_r = 16'sd0;
    assign weng_req = 1'b0;  assign weng_we = 1'b0;
    assign weng_addr = 22'd0; assign weng_wdata = 8'd0;
    assign wdbg_diag_eng = 8'hFF;
`endif

    //scc & ghost scc
    wire [14:0] scc_wav;
    wire [7:0] scc_dout;
    wire scc_req;
    wire scc_req3_r;
    wire scc_wrt;
    wire x98h;
    wire xb8h;
    wire scc_rd_r;

    // SCC-I mode signals (from megaram1, declared here as they gate the sound window)
    wire scc_mode_plus;     // BFFE bit5: 1 = SCC+ layout active
    wire sccplus_win_en;    // SCC+ window enabled (mode bit5 + bank3 bit7)

    // Glue de ventana/banco/strobes EXTRAIDO VERBATIM a src/scc_glue.v (fix
    // SCC): mismo fichero compartido con tools/scc_tb, semantica identica al
    // bloque inline v2.6 que habia aqui (solo los terminos de config/slot
    // pasan como entradas). Siempre instanciado, como antes (con ENABLE_SCC
    // off el chip queda fuera pero la ventana sigue respondiendo FF).
    // v3.2 FIX REGRESION _40: los gates se DECLARAN aqui (antes del uso) y se
    // ASIGNAN tras el bloque de config (linea ~2420), donde todas sus señales
    // ya estan declaradas. En la _40 las expresiones iban directamente en los
    // puertos ANTES de las declaraciones y Gowin creaba config_megaram_slot
    // IMPLICITO DE 1 BIT (el real es [1:0]) -> comparacion de slot TRUNCADA ->
    // el SCC respondia en slots equivocados (distorsion al bootear la BIOS,
    // lecturas de CPU secuestradas) y callaba en el suyo (mudo). EX3638 en el
    // log fue el delator; solo es benigno con señales de 1 bit.
    wire scc_gate_bank2_wr3;
    wire scc_gate_bank2_wr12;
    wire scc_gate_req3;
    wire scc_gate_req12;
    wire scc_snd_dis_w;
    wire dbg_scc_enable_w;   // panel _42dbg (declarado ANTES del uso — leccion EX3638)
    wire scc_dbg_vol_nz, scc_dbg_sel_nz, scc_dbg_freq_nz;   // _46dbg (idem)
    wire scc_dbg_ptr_lsb, scc_dbg_scan_lsb, scc_dbg_mix_nz;  // _51dbg (idem)
    wire scc_dbg_wavlatch, scc_dbg_capnz, scc_dbg_wave_nz;   // _52/_53dbg (idem)
    wire scc_dbg_mix5_nz;                                    // _54dbg (idem)
    scc_glue sccglue1 (
        .clk (clk_54m),             // v2.6: glue SCC a 54M (bus mismo dominio)
        .reset_n (bus_reset_n),
        .bus_addr (bus_addr),
        .cpu_dout (cpu_dout),
        .bus_mreq_n (bus_mreq_n),
        .bus_wr_n (bus_wr_n),
        .bus_rd_n (bus_rd_n),
        .gate_bank2_wr3 (scc_gate_bank2_wr3),
        .gate_bank2_wr12 (scc_gate_bank2_wr12),
        .gate_req3 (scc_gate_req3),
        .gate_req12 (scc_gate_req12),
        .scc_mode_plus (scc_mode_plus),
        .sccplus_win_en (sccplus_win_en),
        .scc_sound_disable (scc_snd_dis_w),
        .scc_req (scc_req),
        .scc_wrt (scc_wrt),
        .scc_req3_r (scc_req3_r),
        .scc_rd_r (scc_rd_r),
        .x98h (x98h),
        .xb8h (xb8h),
        .dbg_scc_enable (dbg_scc_enable_w)
    );

`ifdef ENABLE_SCC
    // v3.3 (_43): VUELTA al chip VHDL probado del TN20K con el multiplicador
    // inline (fix del sweep DENTRO de scc_wave2.vhd). El scc_wave2v traducido
    // pasaba la sim pero NO sintetiza sonido en placa (panel _42dbg: LED4
    // apagado = chip sin oscilar, clase sim!=sintesis); queda como referencia
    // y para el TB.
    // (beeper de diagnostico _45-_54 ELIMINADO en la _55 final — historia en git;
    //  fue la herramienta que, con el panel de LEDs, acorralo el bug del silicio)
    scc_wave2 SccCh (
        .clk21m (clk_27m),          // v3.4 (_44): config EXACTA del TN20K (27M+cen27),
        .reset (~bus_reset_n),      //  segura desde v3.0 (27 EN FASE con 54, ya sin CLKDIV
        .clkena (clk_enable_3m6_27),// _50dbg: cen ORIGINAL con el PINFILTER ya sin z (fix de raiz)
        .req ( scc_req),
        .ack (),
        .wrt (scc_wrt),
        .adr (bus_addr[7:0]),
        .dbi (scc_dout),
        .dbo (cpu_dout),
        .wave (scc_wav),
        .sccplus (scc_mode_plus),
        .dbg_vol_nz (scc_dbg_vol_nz),
        .dbg_sel_nz (scc_dbg_sel_nz),
        .dbg_freq_nz (scc_dbg_freq_nz),
        .dbg_ptr_lsb (scc_dbg_ptr_lsb),
        .dbg_scan_lsb (scc_dbg_scan_lsb),
        .dbg_mix_nz (scc_dbg_mix_nz),
        .dbg_wavlatch (scc_dbg_wavlatch),
        .dbg_capnz (scc_dbg_capnz),
        .dbg_wave_nz (scc_dbg_wave_nz),
        .dbg_mix5_nz (scc_dbg_mix5_nz)
    );
`else
    assign scc_wav  = 15'd0;        // BASE MINIMA v3.0: SCC fuera (aparcado)
    assign scc_dout = 8'hFF;
`endif

    reg scc2_req3;
    reg scc2_req12;
    wire scc2_req;
    wire scc2_req_r;
    wire scc2_wrt;
    wire [7:0] scc2_dout;
    wire [14:0] scc2_wav;
    wire megaram_req;
    wire megaram_wrt;
    wire [22:0] megaram_addr;   // V3.5: 4 MB; 24/09/2026: 8 MB (ASCII16-X)
    wire megaram_enabled;

    always @ (posedge clk_54m) begin
        // NOTE: config1_ff[2] ("ghost SCC", vestigial in standalone) is repurposed below
        // as the SECOND SCC+ enable; it no longer gates the megaram banking path.
        scc2_req3 <= ( config_enable_megaram3 == 1 && bus_mreq_n == 0 && (bus_rd_n == 0 || bus_wr_n == 0 ) && pri_slot == config_megaram_slot && exp_slotx_num[3] == 1  && xffff == 0) ? 1 : 0;
        scc2_req12 <= ( config_enable_megaram12 == 1 && bus_mreq_n == 0 && (bus_rd_n == 0 || bus_wr_n == 0 ) && pri_slot == config_megaram_slot ) ? 1 : 0;
        //scc2_req <= ( bus_mreq_n == 0 && (bus_rd_n == 0 || bus_wr_n == 0 ) && pri_slot_num[2] == 1 ) ? 1 : 0;
    end
    assign scc2_req = scc2_req3 | scc2_req12;
    assign scc2_req_r = ( scc2_req == 1 && bus_rd_n == 0 ) ? 1 : 0;
    assign scc2_wrt = ( scc2_req == 1 && bus_wr_n == 0 ) ? 1 : 0;

    wire [1:0] map_sel;
    wire map_linear;
    wire scc_sound_disable;
    assign map_sel = Slot2Mode;
    assign map_linear = iSlt2_linear;

    megaram_scc megaram1 (
        .clk_27m (clk_54m),
        .bus_reset_n (bus_reset_n),
        .bus_addr (bus_addr),
        .cpu_dout (cpu_dout),
        .bus_rd_n (bus_rd_n),
        .bus_wr_n (bus_wr_n),
        .scc_req (scc2_req),
        .scc_wrt (scc2_wrt),
        .map_sel (map_sel),
        .map_linear (map_linear),
        .sram_cfg (config3_ff),
        .map_ext (config6_ff),          // V3.5: puerto #46 (NEO / mitad alta)

        .megaram_req (megaram_req),
        .megaram_wrt (megaram_wrt),
        .megaram_addr (megaram_addr),
        .scc_sound_disable (scc_sound_disable),
        .scc_mode_plus (scc_mode_plus),
        .sccplus_win_en (sccplus_win_en)
    );


    // ===== Second SCC+ ("sound-only SCC-I cartridge" in the other free slot) =====
    // Enabled by config1_ff[2] (former "ghost SCC" bit, repurposed; menu toggle).
    // Lives in slot 1 if the megaram is in slot 2 and vice versa, so trackers that
    // drive two SCC carts in two slots find both. Own bank2/bank3/mode regs (SCC-I),
    // wave-RAM read-back included; no memory behind it (reads elsewhere return FF).
    wire [1:0] scc2x_slot;
    assign scc2x_slot = ( config_megaram_slot == 2'b01 ) ? 2'b10 : 2'b01;

    reg [7:0] scc2x_bank2;
    reg [7:0] scc2x_bank3;
    reg [7:0] scc2x_modeb;
    wire scc2x_slot_hit;
    // V3.5f: si el Game Master 2 esta armado, el slot 1 es suyo (Ajustes lo hace
    // excluyente con el 2o SCC; esto es el cinturon por si el menu no lo hiciera)
    assign scc2x_slot_hit = ( config_enable_ghost_scc == 1 && pri_slot == scc2x_slot && config6_ff[6] == 0 ) ? 1 : 0;

    // ===== V3.5f: Konami GAME MASTER 2 emulado en el slot 1 (bloque 6) =====
    // Memoria en la mitad alta de la megaram (segs 480-495 ROM, 496 SRAM): el
    // menu la carga con el cargador del bloque 5 y luego arma el bit6 de #46.
    // gm2_req se registra como scc2_req: el decode que cuelga del bus del Z80
    // NO puede ir combinacional a 98% de CLS (leccion de la v3.5d).
    reg gm2_req;
    always @ (posedge clk_54m) begin
        gm2_req <= ( config6_ff[6] == 1 && bus_mreq_n == 0 && (bus_rd_n == 0 || bus_wr_n == 0) && pri_slot == 2'b01 ) ? 1 : 0;
    end
    wire gm2_mem_req;
    wire gm2_mem_wrt;
    wire [21:0] gm2_addr;
    gm2_slot1 gm2_1 (
        .clk (clk_54m),
        .reset_n (bus_reset_n),
        .bus_addr (bus_addr),
        .cpu_dout (cpu_dout),
        .bus_rd_n (bus_rd_n),
        .bus_wr_n (bus_wr_n),
        .gm2_req (gm2_req),
        .gm2_mem_req (gm2_mem_req),
        .gm2_mem_wrt (gm2_mem_wrt),
        .gm2_addr (gm2_addr)
    );

    always @ (posedge clk_54m or negedge bus_reset_n) begin   // v2.6: glue SCC a 54M (bus mismo dominio)
        if (bus_reset_n == 0) begin
            scc2x_bank2 <= 8'h00;
            scc2x_bank3 <= 8'h00;
            scc2x_modeb <= 8'h00;
        end
        else if ( scc2x_slot_hit == 1 && bus_mreq_n == 0 && bus_wr_n == 0 ) begin
            if ( bus_addr[15:11] == 5'b10010 )
                scc2x_bank2 <= cpu_dout;                                    // 9000-97FF
            if ( bus_addr[15:11] == 5'b10110 && scc2x_modeb[4] == 0 )
                scc2x_bank3 <= cpu_dout;                                    // B000-B7FF
            if ( bus_addr[15:11] == 5'b10111 && bus_addr[10:1] == 10'b1111111111 )
                scc2x_modeb <= cpu_dout;                                    // BFFE-BFFF
        end
    end

    wire scc2x_win;
    assign scc2x_win = ( scc2x_modeb[5] == 0 ) ? ( (scc2x_bank2 == 8'h3f ? 1'b1 : 1'b0) & x98h )
                                               : ( scc2x_bank3[7] & xb8h & ~scc2x_modeb[4] );

    reg scc2x_req;
    always @ (posedge clk_54m) begin   // v2.6: glue SCC a 54M (bus mismo dominio)
        scc2x_req <= ( scc2x_slot_hit == 1 && scc2x_win == 1 && bus_mreq_n == 0 && (bus_wr_n == 0 || bus_rd_n == 0) ) ? 1 : 0;
    end
    wire scc2x_wrt;
    wire scc2x_rd_r;
    assign scc2x_wrt = ( scc2x_req == 1 && bus_wr_n == 0 ) ? 1 : 0;
    assign scc2x_rd_r = ( scc2x_req == 1 && bus_rd_n == 0 ) ? 1 : 0;

    wire [7:0] scc2x_dout;
    wire [14:0] scc2x_wav;

    // v4.2 (_57): SEGUNDO SCC RESTAURADO (F3.5 de las prioridades del usuario)
    // — se retiro en la _52 para limpiar el tablero durante la caza del bug;
    // vuelve con el chip CURADO (mismo scc_wave2 via GHDL con los fixes _52+
    // _54). Es el SCC-I "ghost": se habilita con config1_ff[2] (SWIO) y vive
    // en el slot OPUESTO a la megaram. En estereo suena por la DERECHA
    // (mixer: L=PSG1+SCC1+OPLL / R=PSG2+SCC2+OPLL). Test: SCCTEST2.ROM.
`ifdef ENABLE_SCC
    scc_wave2 SccCh2 (
        .clk21m (clk_27m),
        .reset (~bus_reset_n),
        .clkena (clk_enable_3m6_27),
        .req ( scc2x_req),
        .ack (),
        .wrt (scc2x_wrt),
        .adr (bus_addr[7:0]),
        .dbi (scc2x_dout),
        .dbo (cpu_dout),
        .wave (scc2x_wav),
        .sccplus (scc2x_modeb[5]),
        .dbg_vol_nz (),
        .dbg_sel_nz (),
        .dbg_freq_nz (),
        .dbg_ptr_lsb (),
        .dbg_scan_lsb (),
        .dbg_mix_nz (),
        .dbg_wavlatch (),
        .dbg_capnz (),
        .dbg_wave_nz (),
        .dbg_mix5_nz ()
    );
`else
    assign scc2x_wav  = 15'd0;
    assign scc2x_dout = 8'hFF;
`endif

    //mixer (L = PSG1+SCC1+OPLL+Y8950, R = PSG2+SCC2+OPLL+Y8950; mono = everything on both sides)
    // Y8950 (MSX-Audio FM) se suma en ambos canales igual que el OPLL (mono).
	reg [15:0] audio_sample;
	reg [15:0] audio_sample_r;

    // ===== _161 BUG #10 (INFORME_NIQUELADO): los PSG entraban SIN SIGNO =====
    // {1'b0, psgSound3, 6'b0} es 0..+16320: un PEDESTAL DE CONTINUA que se comia
    // la mitad del recorrido positivo del sat16 (y en mono, con los DOS PSG, se
    // lo comia entero) => el mezclador recortaba SOLO el semiciclo positivo.
    // Bloqueador de continua de 1 polo por PSG: dc = acc>>>16; ac = x-dc; acc+=ac
    // A 3,579545 MHz con N=16 la esquina cae en 8,7 Hz (tau 18 ms): es el
    // condensador de acoplo que el hardware real tiene y nosotros no teniamos.
    // Aritmetica CERRADA (leccion _85/_115): $signed explicito y extension de
    // signo escrita a mano; ningun literal sin signo en el camino.
    reg  signed [31:0] psg1_dcacc = 32'sd0;
    reg  signed [31:0] psg2_dcacc = 32'sd0;
    wire signed [16:0] psg1_x  = $signed({2'b00, psgSound3,  6'b000000});   // 0..16320
    wire signed [16:0] psg2_x  = $signed({2'b00, psg2Sound3, 6'b000000});
    wire signed [16:0] psg1_dc = psg1_dcacc[31:16];
    wire signed [16:0] psg2_dc = psg2_dcacc[31:16];
    wire signed [16:0] psg1_ac = psg1_x - psg1_dc;                          // +-16320
    wire signed [16:0] psg2_ac = psg2_x - psg2_dc;
    always @(posedge clk_27m) begin
        if (~bus_reset_n) begin
            psg1_dcacc <= 32'sd0;
            psg2_dcacc <= 32'sd0;
        end
        else if (clk_enable_3m6_27) begin
            psg1_dcacc <= psg1_dcacc + {{15{psg1_ac[16]}}, psg1_ac};
            psg2_dcacc <= psg2_dcacc + {{15{psg2_ac[16]}}, psg2_ac};
        end
    end

    wire [15:0] scc_term;
    assign scc_term = (map_sel == 2'b10) ? { scc_wav, 1'b0 } : 16'd0;  // SCC solo en modo SCC (no Konami4/ASCII)


    // ADPCM-B del Y8950 (_80) y MoonSound FM (_82): mono en ambos canales
    // como el FM del Y8950.
    // _159b: BALANCE CANONICO. El ADPCM-B tiene que picar como UNA portadora
    // FM del propio Y8950. Aritmetica cerrada, cadena por cadena:
    //   MSXimus: decoder +-32767 -> volumen FF (pcm*255>>8) = +-32639
    //            con >>>1 al mixer = +-16320, contra los +-4095 de una
    //            portadora del jtopl_acc (INW=13)  =>  3,99x  =  +12,0 dB
    //   openMSX: pd.out +-32767 -> out*volume>>12 = +-2040, contra el
    //            dB2LinTab maximo de 2048 (getAmplificationFactorImpl=1/2048)
    //            =>  1,00x
    // El divisor canonico es >>>3: 32639/8 = 4080 frente a 4095 = 0,99x.
    // Escrito como CONCATENACION con extension de signo EXPLICITA, no como
    // >>>: la leccion _85/_115 (un literal unsigned envenena la signedness de
    // la expresion y el >>> degenera en shift logico) ya costo una build.
    // Si en placa suena demasiado apagado, el intermedio honesto es >>>2
    // ({{2{...[15]}}, ...[15:2]}, -6 dB): quita el 75% del exceso y deja el
    // ADPCM a 2x la portadora.
    wire [15:0] y8950_adpcm_term = {{3{y8950_adpcm_wav[15]}}, y8950_adpcm_wav[15:3]};
    // _83: OPL3 ya sale a nivel nativo (como jt2413_wav) — sin >>1
    // _110: atenuacion del reg F8 (MixCalc del motor: >>> 2*codigo). Hasta
    // ahora F8 se ignoraba y el FM entraba siempre a 0dB aunque el software
    // pidiera bajarlo (MBWave/VGMPlay balancean FM vs wave con F8/F9).
    // _114 canon: pasos de -3dB = {1,0.75,0.5,0.375,...,MUTE} (openMSX). El
    // atajo ">>>{code,1'b0}" (-12dB/paso) convertia el reset canon del F8
    // (3/3 = -8.5dB) en /64: el FM quedaba INAUDIBLE con software que nunca
    // escribe F8 (VGMPlay reproduciendo VGMs YMF262/OPL3 puros).
    // _115: ¡LECCION _85 OTRA VEZ! El 16'd0 UNSIGNED del ternario de la _114
    // envenenaba la signedness de la expresion entera -> el >>> degeneraba en
    // shift LOGICO -> negativos rectificados a positivos enormes = el
    // "horrible distorsionado" de los VGM OPL3 (F8=3 => shift 1 roto; juegos
    // con F8=0 => shift 0 inocuo, por eso sonaban bien). Probado en iverilog:
    // -1000 -> +32268 (bug) vs -500 (fix). El shift vive ahora en un wire
    // SIGNED propio (aritmetica autodeterminada); el ternario solo muxea bits.
    wire signed [15:0] o4fm_s    = $signed(opl4fm_wav);
    wire signed [15:0] o4fm_base = opl4_mixfm[0] ? (o4fm_s >>> 1) + (o4fm_s >>> 2)
                                                 : o4fm_s;
    wire signed [15:0] o4fm_att  = o4fm_base >>> opl4_mixfm[2:1];
    wire [15:0] opl4fm_term      = (opl4_mixfm[2:0] == 3'd7) ? 16'd0 : o4fm_att;

    // _161 BALANCE: openMSX pone la portadora del OPLL en 3915 LSB y la del
    // Y8950 en 5249 (medido) => el OPLL vale 0,746 de una portadora de
    // MSX-Audio. En el MSXimus las dos valen 4095 (mismo jtopl_acc, INW=13):
    // el OPLL entraba +2,6 dB de mas. x3/4 = -2,5 dB.
    wire signed [15:0] opll_s    = $signed(jt2413_wav);
    wire        [15:0] opll_term = (opll_s >>> 1) + (opll_s >>> 2);

    // _89: PCM del MoonSound (motor YMF278B). Mono = (L+R)/2 con extension de
    // signo EXPLICITA (leccion _85: las concatenaciones son unsigned); en
    // estereo, L y R nativos a cada canal.
    // 14/10/2026 (3.8.3) MARGEN del OPL4 wave: el motor ya entrega la suma de los 24 slots con -15 dB por slot (como el
    // chip real: x0,1768 antes de acumular, en 19 bits) y recortada a 16 bits (DAC), sin envolver. Antes cada slot
    // entraba a plena escala en 18 bits y, con >>1 aqui, la musica densa (MiG) recortaba el 17-21 % de las muestras
    // dentro del motor. Aqui el wave sube x2,0 (e <<< 1, en 19 bits): cada slot queda a 0,354 de su escala, el nivel
    // de openMSX (y los 23/64 de MoonTANG); -3 dB por canal frente a la 3.8.2 (que lo dejaba a 0,5). El mezclador del
    // #44 sigue actuando detras. |x| <= 32768 -> |y| <= 65536. El x2 va DESPUES del registro mi_* (el camino 54->27
    // va con 18,52 ns de presupuesto): es solo un desplazamiento, sin logica nueva antes del DSP de mixk.
    function signed [18:0] o4gain(input signed [15:0] x);
        reg signed [18:0] e;
        begin
            e = {{3{x[15]}}, x};                                   // extension de signo explicita (leccion _85)
            o4gain = e <<< 1;                                      // x2,0
        end
    endfunction
    wire signed [16:0] opl4pcm_sum = {opl4pcm_l[15], opl4pcm_l} + {opl4pcm_r[15], opl4pcm_r};
    wire signed [15:0] opl4pcm_mid = opl4pcm_sum[16:1];                      // (L+R)/2

    // _110: MIXER CON SATURACION. La suma iba en 16 bits "sin saturacion"
    // (comentario historico): con VGMPlay/MBWave (20+ slots wave + FM a la
    // vez) el pico desborda y HACE WRAP al signo contrario = zumbido aspero
    // que en notas sostenidas se percibe como "vibracion" + "saturacion de
    // volumen" + "sonido sucio" (sintomas del usuario en la _109). Suma en
    // 19 bits (9 terminos de 16) y clamp simetrico a 16.
    // _161 GANANCIA MAESTRA: sin multiplicador, sumas de desplazamientos. La
    // entrada son los 19 bits de la suma (+-262143); x8 => cabe en 23 con signo.
    function signed [22:0] gmul(input signed [18:0] v);
        reg signed [22:0] x;
        begin
            x = {{4{v[18]}}, v};                   // extension de signo explicita
            case (snd_gain_ff)
                3'd0: gmul = x;                     // x1     0,0 dB
                3'd1: gmul = x + (x >>> 1);         // x1,5  +3,5 dB
                3'd2: gmul = x <<< 1;               // x2    +6,0 dB
                3'd3: gmul = (x <<< 1) + x;         // x3    +9,5 dB
                3'd4: gmul = x <<< 2;               // x4   +12,0 dB
                3'd5: gmul = (x <<< 2) + x;         // x5   +14,0 dB  <- defecto
                3'd6: gmul = (x <<< 2) + (x <<< 1); // x6   +15,6 dB
                3'd7: gmul = x <<< 3;               // x8   +18,1 dB
            endcase
        end
    endfunction

    // _161 LIMITADOR de rodilla suave: unidad por debajo de 0,75 de fondo de
    // escala y pendiente 1/2 por encima (compresion 2:1 del 25% superior), en
    // vez del recorte duro de antes. Simetrico.
    localparam signed [22:0] SND_KNEE = 23'sd24576;
    function [15:0] sat16k(input signed [22:0] v);
        reg               neg;
        reg signed [22:0] a, y;
        begin
            neg = v[22];
            a   = neg ? -v : v;
            y   = (a <= SND_KNEE) ? a : (SND_KNEE + ((a - SND_KNEE) >>> 1));
            if (y > 23'sd32767) y = 23'sd32767;
            sat16k = neg ? (~y[15:0] + 16'd1) : y[15:0];
        end
    endfunction
    // _180 (regresion de la rc7 cazada por Albert, 04/08: "la tabla de ondas
    // suena como con el volumen subido y distorsiona"; la v2.0 pre-_161 suena
    // limpia): la ganancia maestra _161d (x5, +14dB) multiplicaba TAMBIEN al
    // OPL4 — cuando su proposito declarado era subir los chips flojos "a la
    // altura del OPL4/MoonSound". El OPL4 ya estaba en su sitio: x5 lo metia
    // de lleno en la rodilla del limitador (knee 0,75 FS + techo) = mas
    // volumen y distorsion sostenida. FIX: el grupo CLASICO (PSG/SCC/OPLL/
    // Y8950/ADPCM) pasa por gmul; el OPL4 (FM + wave) entra x1 DESPUES de la
    // ganancia. El mando del puerto #44 vuelve a significar lo que Albert
    // ajusto a oido: el volumen de los clasicos RESPECTO al MoonSound.
    // V3.7 MEZCLADOR: cada fuente entra por su atenuador k/8 (mix_lvl, puerto #44 canales 1..6).
    // mixk: v * k / 8 con k = 0..8 (8 = v intacto). Producto en 24 bits con signo (leccion _85/_115: nada
    // de operandos unsigned en la expresion) y p[21:3] = p >>> 3 (|p| <= 2^21). Exacto en Icarus (Zynq).
    function signed [18:0] mixk(input signed [18:0] v, input [3:0] k);
        reg signed [23:0] p;
        begin
            p    = v * $signed({1'b0, k});
            mixk = p[21:3];
        end
    endfunction
`ifdef ENABLE_MIXER
    // Las diez entradas del atenuador se REGISTRAN a clk_27m (libres, sin CE) antes del
    // multiplicador: las fuentes viven en clk_54m y el camino 54->27 hasta snd_mix_* se tasa
    // a 18,52 ns; con el DSP y las sumas dentro no cabria. Asi las fuentes llegan a un FF como
    // antes (misma clase de camino que la suma vieja, menos logica) y el DSP + las sumas son
    // 27->27 (37 ns). Un ciclo de 27 MHz de retardo para las diez a la vez: inaudible.
    reg signed [18:0] mi_psg1 = 19'sd0, mi_psg2 = 19'sd0, mi_scc = 19'sd0, mi_scc2x = 19'sd0, mi_opll = 19'sd0,
                      mi_y8950 = 19'sd0, mi_o4fm = 19'sd0, mi_o4pl = 19'sd0, mi_o4pr = 19'sd0, mi_o4pm = 19'sd0;
    always @(posedge clk_27m) begin
        mi_psg1  <= {{2{psg1_ac[16]}}, psg1_ac};
        mi_psg2  <= {{2{psg2_ac[16]}}, psg2_ac};
        mi_scc   <= {{3{scc_term[15]}}, scc_term};
        mi_scc2x <= {{3{scc2x_wav[14]}}, scc2x_wav, 1'b0};
        mi_opll  <= {{3{opll_term[15]}}, opll_term};
        mi_y8950 <= {{3{y8950_wav[15]}}, y8950_wav} + {{3{y8950_adpcm_term[15]}}, y8950_adpcm_term};
        mi_o4fm  <= {{3{opl4fm_term[15]}}, opl4fm_term};
        mi_o4pl  <= {{3{opl4pcm_l[15]}}, opl4pcm_l};       // 14/10/2026: sin ganancia; el x2 (o4gain) va tras el registro
        mi_o4pr  <= {{3{opl4pcm_r[15]}}, opl4pcm_r};
        mi_o4pm  <= {{3{opl4pcm_mid[15]}}, opl4pcm_mid};
    end
    wire signed [18:0] mx_psg1  = mixk(mi_psg1,  mix_lvl[3:0]);    // 1 PSG
    wire signed [18:0] mx_psg2  = mixk(mi_psg2,  mix_lvl[3:0]);
    wire signed [18:0] mx_scc   = mixk(mi_scc,   mix_lvl[7:4]);    // 2 SCC
    wire signed [18:0] mx_scc2x = mixk(mi_scc2x, mix_lvl[7:4]);
    wire signed [18:0] mx_opll  = mixk(mi_opll,  mix_lvl[11:8]);   // 3 OPLL
    wire signed [18:0] mx_y8950 = mixk(mi_y8950, mix_lvl[15:12]);  // 4 MSX-AUDIO (Y8950 + ADPCM)
    wire signed [18:0] mx_o4fm  = mixk(mi_o4fm,  mix_lvl[19:16]);  // 5 OPL4 FM
    wire signed [18:0] mx_o4pl  = mixk(o4gain(mi_o4pl[15:0]), mix_lvl[23:20]);  // 6 OPL4 wave (x2 tras el registro)
    wire signed [18:0] mx_o4pr  = mixk(o4gain(mi_o4pr[15:0]), mix_lvl[23:20]);
    wire signed [18:0] mx_o4pm  = mixk(o4gain(mi_o4pm[15:0]), mix_lvl[23:20]);
`else
    wire signed [18:0] mx_psg1  = {{2{psg1_ac[16]}}, psg1_ac};
    wire signed [18:0] mx_psg2  = {{2{psg2_ac[16]}}, psg2_ac};
    wire signed [18:0] mx_scc   = {{3{scc_term[15]}}, scc_term};
    wire signed [18:0] mx_scc2x = {{3{scc2x_wav[14]}}, scc2x_wav, 1'b0};
    wire signed [18:0] mx_opll  = {{3{opll_term[15]}}, opll_term};
    wire signed [18:0] mx_y8950 = {{3{y8950_wav[15]}}, y8950_wav} + {{3{y8950_adpcm_term[15]}}, y8950_adpcm_term};
    wire signed [18:0] mx_o4fm  = {{3{opl4fm_term[15]}}, opl4fm_term};
    wire signed [18:0] mx_o4pl  = o4gain(opl4pcm_l);
    wire signed [18:0] mx_o4pr  = o4gain(opl4pcm_r);
    wire signed [18:0] mx_o4pm  = o4gain(opl4pcm_mid);
`endif
    wire signed [18:0] mixL_st  = mx_psg1 + mx_scc + mx_opll + mx_y8950;
    wire signed [18:0] mixR_st  = mx_psg2 + mx_scc2x + mx_opll + mx_y8950;
    wire signed [18:0] mix_mono = mx_psg1 + mx_psg2 + mx_scc + mx_scc2x + mx_opll + mx_y8950;
    // _180: suma propia del OPL4 (FM + wave), fuera de la ganancia maestra (|fm| < 2^15, |pcm| <= 2^16 con el x2 de
    // o4gain: 98303 < 2^17; 19 bits de margen)
    wire signed [18:0] o4mix_l    = mx_o4fm + mx_o4pl;   // 14/10/2026: 19 bits (antes 17: el PCM ya no es >>1)
    wire signed [18:0] o4mix_r    = mx_o4fm + mx_o4pr;
    wire signed [18:0] o4mix_mono = mx_o4fm + mx_o4pm;
    // _127H: TONO DE TEST del bug #14 (440Hz cuadrada -12dB directa al puente,
    // puenteando el mezclador). DESARMADO en release (niquelado B, bug #4 del
    // informe): iba colgado del toggle "Sprite Limit" del menu (config2[3]) y
    // cualquier usuario lo pisaba — y persistia en flash. Para reactivarlo en
    // una build de diagnostico: `define DEBUG_TONE_440 (el discriminador
    // sigue siendo valido: tono limpio con musica cortada -> mezclador;
    // tono cortado tambien -> HDMI/receptor).
`ifdef DEBUG_TONE_440
    reg [14:0] tone_cnt = 15'd0;
    reg        tone_sq  = 1'b0;
    always @ (posedge clk_27m) begin
        if (tone_cnt == 15'd30681) begin      // 27e6/(2*440) - 1
            tone_cnt <= 15'd0;
            tone_sq  <= ~tone_sq;
        end else
            tone_cnt <= tone_cnt + 15'd1;
    end
    wire [15:0] tone_smp = tone_sq ? 16'd4096 : 16'hF000;   // +-4096 (-12dB)
`endif

    // _161b SEGMENTACION (el gate de la _161 dio 30 violaciones de setup, todas
    // en el camino uopl4fm/pcm_out -> audio_sample: el cono mezclador + ganancia
    // + valor absoluto + rodilla + saturacion no cabia en un ciclo de clk_27m).
    // Se parte en dos etapas, la variante que el propio INFORME_GANANCIA_AUDIO
    // dejaba preparada: etapa 1 = seleccion + ganancia (registrada), etapa 2 =
    // limitador. clk_enable_3m6_27 solo se activa 1 de cada ~7,5 ciclos de 27M,
    // asi que la muestra sigue lista MUCHO antes del siguiente pulso: el retardo
    // extra (37 ns) es inaudible y no cambia ni un bit del resultado.
    // _161e TRES etapas (la de dos seguia siendo MARGINAL: la _161b paso con
    // setup 0 pero la _161c, que solo anade telemetria, volvio a violar por
    // -1,66 ns en uopl4fm/pcm_out -> snd_g_r: el cono "arbol sumador de 9
    // terminos de 19 bits + ganancia de 23" gana o pierde segun la tirada de
    // placement = loteria). Ahora: (A) SUMA registrada, (B) ganancia, (C)
    // limitador. B y C corren libres a 27 MHz; como clk_enable_3m6_27 solo
    // pulsa 1 de cada ~7,5 ciclos, la muestra esta lista muchisimo antes del
    // siguiente pulso y el resultado no cambia ni un bit.
    reg signed [18:0] snd_mix_l, snd_mix_r;          // (A) suma (grupo clasico)
    reg signed [18:0] snd_o4_l,  snd_o4_r;           // (A) suma OPL4 (_180: x1; 14/10/2026: 19 bits)
    reg signed [22:0] snd_g_l,  snd_g_r;             // (B) con ganancia
    always @ (posedge clk_27m) begin
        if (clk_enable_3m6_27 == 1 ) begin
`ifdef DEBUG_TONE_440
            if (config_enable_8sprites == 1) begin
                snd_mix_l <= {{3{tone_smp[15]}}, tone_smp};
                snd_mix_r <= {{3{tone_smp[15]}}, tone_smp};
                snd_o4_l  <= 19'sd0;
                snd_o4_r  <= 19'sd0;
            end
            else
`endif
            if (config_enable_stereo == 1) begin
                snd_mix_l <= mixL_st;
                snd_mix_r <= mixR_st;
                snd_o4_l  <= o4mix_l;
                snd_o4_r  <= o4mix_r;
            end
            else begin
                snd_mix_l <= mix_mono;
                snd_mix_r <= mix_mono;
                snd_o4_l  <= o4mix_mono;
                snd_o4_r  <= o4mix_mono;
            end
        end
    end

    always @ (posedge clk_27m) begin
        // _180: gmul solo al grupo clasico; el OPL4 entra x1 (sin tocar).
        // Rango: gmul max +-2097144 + OPL4 +-98303 (FM +-32767 + wave x2 +-65536; 19 bits) < 2^22: cabe en 23 bits.
        snd_g_l <= gmul(snd_mix_l) + {{4{snd_o4_l[18]}}, snd_o4_l};
        snd_g_r <= gmul(snd_mix_r) + {{4{snd_o4_r[18]}}, snd_o4_r};
    end

    always @ (posedge clk_27m) begin
        audio_sample   <= sat16k(snd_g_l);
        audio_sample_r <= sat16k(snd_g_r);
    end

`else

    wire scc2_req;
    wire [14:0] scc2_wav;
    wire megaram_req;
    wire [22:0] megaram_addr;   // V3.5: 4 MB; 24/09/2026: 8 MB (ASCII16-X)
    wire megaram_enabled;
    wire [15:0] audio_sample;
    wire [15:0] audio_sample_r;
    wire megaram_wrt;
    wire y8950_int_n = 1'b1;   // _81: sin sonido no hay Y8950
    wire opl4_int_n  = 1'b1;   // niquelado B (bug #21): sin sonido no hay OPL4 —
                               // faltaba y quedaba una net implicita SIN DRIVER
                               // colgada del INT_n del Z80 (leccion EX3638)
    assign opl4pcm_wait_n = 1'b1;  // _89: sin sonido no hay motor PCM

`endif

    //kanji data
    // Strobes REGISTRADOS a clk_27m: el decode combinacional desde IORQ formaba la
    // ruta critica (IORQ -> decode kanji -> mux ram_addr) a 54MHz. El ciclo I/O del
    // Z80 dura decenas de ciclos, asi que 1 ciclo extra de latencia es inocuo.
    reg kanji_data_req_r;
    reg kanji_data_req_w;
    wire kanji_data_ram_req;
    reg [7:0] kanji_data_dout;
    wire [17:0] kanji_data_ram_addr;
    always @ (posedge clk_27m) begin
        kanji_data_req_w <= (bus_addr[7:2] == 6'b110110 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0)? 1 : 0; // I/O:D8-DBh / Kanji-data
        kanji_data_req_r <= (bus_addr[7:2] == 6'b110110 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_rd_n == 0)? 1 : 0; // I/O:D8-DBh / Kanji-data
    end

    kanji kanji1(
        .clk21m(clk_27m),
        .reset(0),
        .req(kanji_data_req_w | kanji_data_req_r),
        .wrt(kanji_data_req_w),
        .adr(bus_addr),
        .dbo(cpu_dout),
        .ramreq(kanji_data_ram_req),
        .ramadr(kanji_data_ram_addr)
    );

`ifdef ENABLE_WIFI
    //f2 port
    wire f2_req_r;
    wire f2_req_w;
    reg [7:0] f2_port;

    assign f2_req_r = (bus_addr[7:0] == 8'hf2 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_rd_n == 0)? 1:0;
    assign f2_req_w = (bus_addr[7:0] == 8'hf2 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0)? 1:0;

    always @ (posedge clk_27m or negedge bus_reset_n) begin
        if ( bus_reset_n == 0)
            f2_port <= 8'h00;
        else begin
            if (f2_req_w == 1 ) begin
                f2_port <= cpu_dout;
            end
        end
    end
`endif

    localparam CONFIG1_DEFAULT = 8'hf3;  // bit3=0 -> Scanlines OFF by default (was 0xfb)
    localparam CONFIG2_DEFAULT = 8'h0f;  // V3.5: bit3 = "Menu al arrancar" (el menu lo guarda en flash): ON por defecto
                                         // en una flash virgen o tras el rescate S2. (Antes bit3 era "Compatible Mode"; el RTL ya no lo mira.)

`ifdef ENABLE_CONFIG
    //config
    reg [7:0] config0_ff = 8'h00;
    reg [7:0] config1_ff = CONFIG1_DEFAULT;
    reg [7:0] config1_temp_ff;
    reg [7:0] config2_ff = CONFIG2_DEFAULT;
    reg [7:0] config2_temp_ff;
    reg [1:0] config_mapper_slot_ff = 2'b11;
    reg [1:0] config_megaram_slot_ff = 2'b11;
    reg [1:0] config_sdcard_slot_ff = 2'b11;
    reg config_enable_mapper3;
    reg config_enable_mapper12;
    wire config_enable_megaram;
    wire config_enable_megaram3;
    wire config_enable_megaram12;
    wire config_enable_ghost_scc;
    reg config_enable_sdcard;
    wire config_enable_8sprites;
    wire config_enable_stereo;
    wire config_enable_16_9;
    reg config_reset_ff;
    reg config_flash_write_ff;
    // 23/09/2026 (informe de la Zynq, PLAN F.10): un config_update POR REGISTRO. Antes habia uno solo y
    // cualquier OUT al #41 o al #42 confirmaba LOS DOS temporales; como los temporales arrancan a 0 y ni
    // config_init (flash) ni el D4/0Fh (ocm_update) los tocan, un #42 suelto dejaba config1 = 0 (megaram
    // fuera al momento, mapper fuera en el siguiente reset y, con el bit 6, grabado en la flash) y un #41
    // suelto, config2 = 0. El menu (#41 y luego #42) queda igual.
    reg config1_update;
    reg config2_update;
    wire config_enable_scanlines;
    wire [1:0] config_mapper_slot;
    wire [1:0] config_megaram_slot;
    wire [1:0] config_sdcard_slot;
    wire [1:0] config_keyboard;
    wire config0_req;
    wire config1_req;
    wire config2_req;
    wire config3_req;
    wire config4_req;   // _161: puerto #44 = ganancia maestra de audio
    reg [7:0] config3_ff = 0;       // puerto #43: sram_cfg de la megaram (volatil)
    wire config6_req;               // V3.5: puerto #46 = extension de mapper de la megaram
    reg [7:0] config6_ff = 0;       //   bit0 = NEO (ASCII8->NEO-8, ASCII16->NEO-16),
                                    //   bit4 = mitad alta de los 4 MB para el cargador.
                                    //   Volatil como #43: lo escribe el menu al lanzar y
                                    //   SOBREVIVE al reset del MSX (no hay clausula de reset).
    wire config5_req;
    reg config_turbo_boot_ff = 0;   // puerto #45 bit0: arrancar en turbo (PERSISTIDO en
                                    // flash byte[4] del bloque config: 'T'=0x54 -> on;
                                    // 0x00/0xFF legados -> off)
    wire config_reset_req;
    wire config_reset;
    wire config_ok;
    wire [7:0] config_dout;
    wire config_req;

    // V3.7.5 (29/09): etapa de registro de las ESCRITURAS a los puertos de config (#40-#43, #45, #46), la misma que
    // el #44 lleva desde la V3.7 (cfg4_req_r/cfg4_dout_r): IORQ_n/WR_n del T80 -> configN_req -> CE de los config*_ff
    // es un cruce 54 -> 27 de 9,26 ns y fue el peor camino de casi todos los dados rechazados de pf60g/h/i/j
    // (-0,02..-1,7 ns). El OUT dura ~20 ciclos de 27 MHz y el par (peticion, dato) se captura junto y coherente en
    // cada ciclo: llegar un ciclo tarde no cambia nada.
    reg       cfg0_req_r = 1'b0, cfg1_req_r = 1'b0, cfg2_req_r = 1'b0, cfg3_req_r = 1'b0;
    reg       cfg5_req_r = 1'b0, cfg6_req_r = 1'b0;
    reg [7:0] cfg_dout_r = 8'd0;
    always @ (posedge clk_27m) begin
        cfg0_req_r <= config0_req;
        cfg1_req_r <= config1_req;
        cfg2_req_r <= config2_req;
        cfg3_req_r <= config3_req;
        cfg5_req_r <= config5_req;
        cfg6_req_r <= config6_req;
        cfg_dout_r <= cpu_dout;
    end

    always @ (posedge clk_27m) begin
        config_reset_ff <= 0;
        config_flash_write_ff <= 0;
        config1_update <= 0;
        config2_update <= 0;
        if (bus_reset_n == 0) begin
            config6_ff <= config6_ff & 8'h07;   // V3.5f: #46 es VOLATIL (NEO, mitad alta, GM2 armado):
                                        // 24/09/2026 (de la Zynq): salvo los bits 0-2 (NEO / Plain 0000h /
                                        // ASCII16-X): tras un reset la BIOS relanza la ROM cargada y sin
                                        // ellos iba con el mapper basico (kokoro.rom acababa en el BASIC).
                                        // Se borran el GM2 (bit6) y los cuartos del cargador (bits 4-5).
        end                             // a cero en cada reset, o el escaneo de slots de la
        if (clk_enable_3m6_27 == 1 ) begin  // BIOS se toparia con el "AB" del GM2 en el slot 1
            if (cfg0_req_r == 1 ) begin
                config0_ff <= ~cfg_dout_r;
            end

            if (cfg1_req_r == 1 ) begin
                config1_update <= 1;
                config1_temp_ff <= cfg_dout_r;
            end
            if (cfg3_req_r == 1 ) begin
                config3_ff <= cfg_dout_r;
            end
            if (cfg6_req_r == 1 ) begin
                config6_ff <= cfg_dout_r;
            end
            if (cfg2_req_r == 1 ) begin
                config2_update <= 1;
                config2_temp_ff <= cfg_dout_r[5:0];
                if ( cfg_dout_r[6] == 1) begin
                    config_flash_write_ff <= 1;
                end
                if ( cfg_dout_r[7] == 1) begin
                    config_reset_ff <= 1;
                end
            end
        end
    end

    reg [2:0] ocm_slot2_prev; //bit2 = linear ,bits 1,0 = mode
    reg ocm_update;
    always @ (posedge clk_27m) begin
        ocm_update <= 0;
        if ( { iSlt2_linear, Slot2Mode } != ocm_slot2_prev ) begin
            ocm_update <= 1;
        end
    end

    reg config_init_delay = 0;
`ifdef ENABLE_MIXER
    reg       cfg4_req_r  = 1'b0;   // V3.7: etapa de registro del OUT #44 (ver abajo)
    reg [7:0] cfg4_dout_r = 8'd0;
    always @ (posedge clk_27m) begin
        cfg4_req_r  <= config4_req;
        cfg4_dout_r <= cpu_dout;
    end
`endif
    always @ (posedge clk_27m) begin
        config_init_delay <= config_init;
        if (config_init == 1 ) begin
            if (s2_press) begin
                config1_ff <= CONFIG1_DEFAULT;
                config2_ff <= CONFIG2_DEFAULT;
                config_turbo_boot_ff <= 0;      // rescate S2: boot turbo off
                snd_gain_ff <= 3'd5;            // rescate S2: ganancia por defecto x5
`ifdef ENABLE_MIXER
                mix_lvl <= 28'h8888888;         // rescate S2: mezclador a 8/8 (como la ganancia)
`endif
            end
            else begin
                config1_ff <= config_sig[2];
                config2_ff <= config_sig[3];
                config_turbo_boot_ff <= (config_sig[4] == 8'h54) ? 1'b1 : 1'b0;
                // byte[5] de la flash: 0xC0..0xC7 = ganancia valida; 0xFF/0x00
                // (bloques legados) => defecto x3. Mismo patron que 'T'=0x54.
                snd_gain_ff <= (config_sig[5][7:3] == 5'b11000) ? config_sig[5][2:0] : 3'd5;
`ifdef ENABLE_MIXER
                // V3.7: bytes 6..9 = niveles LE, 10 = xor ^ A5. Un bloque de 6 bytes
                // (flash borrada detras: FF FF FF FF FF -> xor = A5 != FF) o uno con un
                // nivel > 8 va a los defectos 8/8.
                mix_lvl <= cfg_mix_ok ? cfg_mix_lvl : 28'h8888888;
`endif
            end
        end
        // escritura del puerto #45 (menu): mismo bloque que la carga init para un
        // unico driver; config5_req dura todo el ciclo OUT (re-latch inocuo) y no
        // puede coincidir con config_init (el CPU arranca tras el stream de flash)
        if (cfg5_req_r == 1 ) begin              // V3.7.5: con la etapa de registro (ver cfg0_req_r)
            config_turbo_boot_ff <= cfg_dout_r[0];
        end
`ifdef ENABLE_MIXER
        // V3.7: la escritura del #44 va con UNA ETAPA de registro (cfg4_req_r/cfg4_dout_r,
        // capturados juntos): el decodificador del OUT (WR_n del T80 -> config4_req ->
        // canal -> CE de 28 FF de mix_lvl) salio a -0,154 ns en el 4133 (cruce 54 -> 27 de
        // 9,26 ns). El OUT dura ~20 ciclos de 27 MHz y el par (req, dato) se relatchea
        // coherente cada ciclo, asi que llegar un ciclo tarde no cambia nada.
        if (cfg4_req_r == 1 ) begin
            mix_sel <= cfg4_dout_r[6:4];        // {solo_sel, canal, nivel} (ver mix_lvl)
            if (!cfg4_dout_r[7]) begin
                if (cfg4_dout_r[6:4] == 3'd0) snd_gain_ff <= cfg4_dout_r[2:0];
                else if (cfg4_dout_r[6:4] != 3'd7)   // 7 = WaveGame: no existe en el Tang
                    mix_lvl[{cfg4_dout_r[6:4] - 3'd1, 2'b00} +: 4] <= (cfg4_dout_r[3:0] > 4'd8) ? 4'd8 : cfg4_dout_r[3:0];
            end
        end
`else
        if (config4_req == 1 ) begin
            snd_gain_ff <= cpu_dout[2:0];       // _161: ganancia de audio 0..7
        end
`endif
        if (config1_update == 1) config1_ff <= config1_temp_ff;     // cada puerto confirma SOLO el suyo
        if (config2_update == 1) config2_ff <= config2_temp_ff;
        if (ocm_update == 1) begin
            config1_ff[7:6] <= 2'b10;
            config1_ff[1] <= 1;
            ocm_slot2_prev <= { iSlt2_linear, Slot2Mode };
        end
    end

    monostable mono (
        .pulse_in(config_reset_ff),
        .clock(clk_27m),
        .pulse_out(config_reset_req)
    );
    assign config_reset = (config_reset_req == 1 && flash_write_busy == 0) ? 1 : 0;

    assign config_ok = (config0_ff == 8'hb7) ? 1 : 0;
    assign config0_req = (bus_addr[7:0] == 8'h40 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0)? 1:0;
    assign config1_req = (config_ok == 1 && bus_addr[7:0] == 8'h41 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0)? 1:0;
    assign config2_req = (config_ok == 1 && bus_addr[7:0] == 8'h42 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0)? 1:0;
    assign config3_req = (config_ok == 1 && bus_addr[7:0] == 8'h43 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0)? 1:0;
    assign config4_req = (config_ok == 1 && bus_addr[7:0] == 8'h44 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0)? 1:0;
    assign config5_req = (config_ok == 1 && bus_addr[7:0] == 8'h45 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0)? 1:0;
    assign config6_req = (config_ok == 1 && bus_addr[7:0] == 8'h46 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0)? 1:0;
    assign config_enable_scanlines = config1_ff[3];
    //assign config_keyboard = config2_ff[4:3];
    assign config_enable_stereo = config2_ff[5];
    assign config_enable_16_9 = config2_ff[4];
    // Sprite Limit 8/linea (SPMAXSPR del VDP; fix parpadeo screen 2). En el
    // protocolo de #42 SOLO se almacenan los bits [5:0] (bit6=orden de guardar
    // en flash, bit7=orden de reset) -> el bit de config va en el [3], LIBRE
    // desde la P2 (era el Compatible Mode). En el MSXnano este toggle vive en
    // el bit4 (alli el 16:9 no existe); en MSXimus el bit4 SIGUE siendo 16:9.
    assign config_enable_8sprites = config2_ff[3];
    // ===== v1.9 Panasonic switched-I/O device 8 (T9769 turbo, estilo WSX) =====
    // Protocolo (ref. openMSX MSXMatsushita.cc): OUT &H40,8 selecciona el dispositivo;
    // leer $40 devuelve ~8 = 247 (deteccion). $41 write: SOLO bit0, activo-bajo
    // (0 = 5.37 MHz, 1 = 3.58; OUT &H41,154 enciende porque 154 es par). $41 read:
    // bit0 = estado turbo (0=on), bit2 = 0 (turbo disponible), bit7 = 1 (sin
    // firmware switch), resto 1 -> 0xFA turbo / 0xFB normal.
    // config0_ff guarda ~ID, asi que "dispositivo 8 seleccionado" == 0xF7 y el
    // readback de $40 ES config0_ff = 247. Convive con el config goauld (ID 0x48
    // -> config_ok, excluyentes) y con el fallback swio_dout del rango $40-$4F.
    // La escritura del turbo se latchea en el bloque F11 (clk_54m, un solo driver).
    wire pana_sel  = (config0_ff == 8'hf7) ? 1 : 0;
    wire pana41_wr = (pana_sel == 1 && bus_addr[7:0] == 8'h41 &&
                      bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0) ? 1 : 0;
    wire [7:0] pana_dout = ( bus_addr[3:0] == 4'h0 ) ? config0_ff :
                           ( bus_addr[3:0] == 4'h1 ) ? ( turbo ? 8'hfa : 8'hfb ) : 8'hff;

    assign config_req = (bus_addr[7:4] == 4'h4 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_rd_n == 0)? 1:0;
    assign config_dout = ( bus_addr[3:0] == 4'h0 ) ? config0_ff :
                         ( bus_addr[3:0] == 4'h1 ) ? config1_ff :
                         ( bus_addr[3:0] == 4'h2 ) ? config2_ff :
                         ( bus_addr[3:0] == 4'h3 ) ? config3_ff :
`ifdef ENABLE_MIXER
                         ( bus_addr[3:0] == 4'h4 ) ? {1'b0, mix_sel, mix_rd_r} : // V3.7: canal seleccionado + su nivel
`else
                         ( bus_addr[3:0] == 4'h4 ) ? {5'b0, snd_gain_ff} :
`endif
                         ( bus_addr[3:0] == 4'h5 ) ? {7'b0, config_turbo_boot_ff} :
                         ( bus_addr[3:0] == 4'h6 ) ? { 1'b1, config6_ff[6:0] } :   // V3.5f: bit7 = 1 -> "este core trae el Game Master 2" (el menu lo sondea)
                `ifdef ENABLE_SDCARD
                         ( bus_addr[3:0] >= 4'h7 ) ? sdio_dout :     // V3.5c: #47-#4F = SD por puertos
                `endif
                         8'hff;


    always @ (posedge clk_54m) begin
        if (bus_reset_n == 0 || config_init_delay == 1 ) begin
            config_mapper_slot_ff <= config1_ff[5:4];
            config_enable_mapper3 <= (config1_ff[0] == 1 && config1_ff[5:4] == 2'b11);
            config_enable_mapper12 <= (config1_ff[0] == 1 && config1_ff[5:4] != 2'b11);
            //config_megaram_slot_ff <= config1_ff[7:6];
            config_enable_sdcard <= config2_ff[0];
            config_sdcard_slot_ff <= config2_ff[2:1];
        end
    end
    assign config_mapper_slot = config_mapper_slot_ff;
    assign config_megaram_slot = config1_ff[7:6];;
    assign config_sdcard_slot = config_sdcard_slot_ff;
    assign config_enable_megaram = config1_ff[1];
    assign config_enable_megaram3 = (config1_ff[1] == 1 && config1_ff[7:6] == 2'b11);
    assign config_enable_megaram12 = (config1_ff[1] == 1 && config1_ff[7:6] != 2'b11 );
    assign config_enable_ghost_scc = config1_ff[2];

`else

    wire config_enable_mapper3;
    wire config_enable_mapper12;
    wire config_enable_megaram;
    wire config_enable_megaram3;
    wire config_enable_megaram12;
    wire config_enable_ghost_scc;
    wire config_enable_sdcard;
    wire config_enable_scanlines;
    wire [1:0] config_mapper_slot;
    wire [1:0] config_megaram_slot;
    wire [1:0] config_sdcard_slot;
    wire config_reset;
    assign config_enable_mapper3 = 1;
    assign config_enable_mapper12 = 0;
    assign config_enable_megaram = 1;
    assign config_enable_megaram3 = 1;
    assign config_enable_megaram12 = 0;
    assign config_enable_ghost_scc = 0;
    assign config_enable_sdcard = 0;
    assign config_enable_scanlines = 1;
    assign config_mapper_slot = 2'b11;
    assign config_megaram_slot = 2'b11;
    assign config_sdcard_slot= 2'b11;
    assign config_reset = 0;
    wire config_enable_stereo;
    wire config_enable_8sprites;
    assign config_enable_stereo = 0;
    assign config_enable_8sprites = 0;
    wire config_enable_16_9;
    assign config_enable_16_9 = 0;

`endif

    // v3.2 FIX REGRESION _40: gates del scc_glue calculados AQUI, con todas
    // sus señales ya declaradas (config_megaram_slot es [1:0] — ver el
    // comentario en la instancia sccglue1). Expresiones VERBATIM del glue
    // inline v2.6.
    assign scc_gate_bank2_wr3  = ( pri_slot_num[SD_SLOT] == 1 && exp_slotx_num[3] == 1 );
    assign scc_gate_bank2_wr12 = ( config_enable_megaram12 == 1 && pri_slot == config_megaram_slot );
    assign scc_gate_req3       = ( config_enable_megaram3 == 1 && pri_slot == config_megaram_slot && exp_slotx_num[3] == 1 );
    assign scc_gate_req12      = ( config_enable_megaram12 == 1 && pri_slot == config_megaram_slot );
    assign scc_snd_dis_w       = scc_sound_disable;

    /// FLASH ROM LOADER - BIOS
    // ------------------------------------------------------------------
    //  LAYOUT DE FLASH DE LA CONSOLE 60K (W25Q64, 8 MB, compartida BL616):
    //    0x000000 - 0x3FFFFF  bitstream GW5AT-60 (.bin = ~2.26 MB; margen a 4 MB)
    //    0x400000 - 0x47FFFF  pack BIOS (512 KB)          <- antes 0x200000 (TN20K)
    //    0x480000 - 0x48000A  config (11 bytes, cola del pack) <- antes 0x280000
    //                         'A','B', config1, config2, 'T'/00, C0|ganancia,
    //                         V3.7: niveles del mezclador LE (4 bytes), xor ^ A5
    //    0x48000B - 0x7FFFFF  libre (~3.5 MB: futuro SRM/ROMs)
    //  El bitstream del GW5AT-60 PISA el 0x200000 del TN20K (aviso del audit
    //  §5.B confirmado). El pack se flashea ahora en 0x400000.
    // ------------------------------------------------------------------
    localparam FLASH_START_ADDRESS = 24'h400000;
    localparam FLASH_CONFIG_ADDRESS = 24'h480000;   // = FLASH_START + 512KB
    localparam RAM_START_ADDRESS = 23'h6fffff;
    localparam CONFIG_BYTES    = 11;           // V3.7: 6 de siempre + 4 niveles + xor
    localparam GOAULD_ROM_SIZE = 512*1024 + CONFIG_BYTES; //512KB + signature (AB) + config
    reg ff_rom_wr = 0;
    reg [24:0] ff_rom_addr;
    
    wire rom_write;
    wire [7:0] rom_dout;
    wire [24:0] rom_addr;
    assign rom_write = flash_busy;
    assign rom_dout = ff_rom_dout;
    assign rom_addr = ff_rom_addr;
    
    reg [31:0] ff_flash_counter;

//flash
    reg [23:0] ff_flash_addr = 24'd0;
    reg ff_flash_rd = 0;
    reg ff_flash_terminate = 0;
    reg [7:0] ff_rom_dout;
    reg flash_wait_n;
    wire[7:0] flash_dout;
    wire flash_data_ready;
    wire flash_busy;
    wire [7:0] flash_write_din;
    wire flash_write_busy;
    wire [7:0] flash_write_counter;
    wire flash_write_terminate;
    assign flash_write_din = (flash_write_counter == 8'd00) ? 8'h41 :
                             (flash_write_counter == 8'd01) ? 8'h42 :
                        `ifdef ENABLE_CONFIG
                             (flash_write_counter == 8'd02) ? config1_ff :
                             (flash_write_counter == 8'd03) ? config2_ff :
                             (flash_write_counter == 8'd04) ? (config_turbo_boot_ff ? 8'h54 : 8'h00) :
                             (flash_write_counter == 8'd05) ? {5'b11000, snd_gain_ff} :
                        `ifdef ENABLE_MIXER
                             // V3.7: niveles 1..7 (28 bits LE) + xor ^ A5 como suma
                             (flash_write_counter == 8'd06) ? mix_lvl[7:0] :
                             (flash_write_counter == 8'd07) ? mix_lvl[15:8] :
                             (flash_write_counter == 8'd08) ? mix_lvl[23:16] :
                             (flash_write_counter == 8'd09) ? {4'b0, mix_lvl[27:24]} :
                             (flash_write_counter == 8'd10) ? (mix_lvl[7:0] ^ mix_lvl[15:8] ^ mix_lvl[23:16] ^ {4'b0, mix_lvl[27:24]} ^ 8'hA5) :
                        `endif
                             8'hff;
                        `else
                             (flash_write_counter == 8'd02) ? CONFIG1_DEFAULT :
                             (flash_write_counter == 8'd03) ? CONFIG2_DEFAULT : 8'hff;
                        `endif
    // flash_rw evalua terminate DESPUES de incrementar: manda CONFIG_BYTES+1 bytes, el
    // ultimo el FF del defecto (= flash borrada, inocuo). Con 6 bytes ya mandaba 7. El
    // lector solo captura CONFIG_BYTES. Y el guardado BORRA el sector de 4 KB entero
    // (0x480000-0x480FFF): lo "libre" de verdad empieza en 0x481000.
    assign flash_write_terminate = (flash_write_counter == CONFIG_BYTES) ? 1 : 0;

    // V3.8: puente de la flash para el MSX (flash_bridge.v). Toma el puerto de escritura del modulo cuando tiene una
    // orden y el de lectura mientras lee; los ajustes y los cargadores (pack, ondas) siguen como siempre.
    wire        fbr_wr_start, fbr_wr_sel, fbr_noerase, fbr_wdata_ok, fbr_wterm;
    wire [23:0] fbr_addr;
    wire [7:0]  fbr_wdata, fbr_dout;
    wire        fbr_rd_sel, fbr_rd, fbr_term;
    wire [1:0]  fbr_info;
    wire        fbr_info_ok;
    wire        flash_cmd_idle;

    flash # (
        .STARTUP_WAIT(1)
    )
    flash1
    (
        .clk(clk_54m),
        .reset_n(bus_reset_n),
        .SCLK(mspi_sclk),
        .CS(mspi_cs),
        .MISO(mspi_miso),
        .MOSI(mspi_mosi),
`ifdef ENABLE_WAVE_LOADER
        // _87: el loader YRW801 toma el puerto de LECTURA cuando el pack ya
        // esta streameado (flash_idle) — el FSM del pack queda parado en
        // STATE_IDLE y el mux le devuelve el control al terminar
        .addr(fbr_rd_sel ? fbr_addr : wl_active ? wl_flash_addr : ff_flash_addr),
        .rd(fbr_rd_sel ? fbr_rd : wl_active ? wl_flash_rd : ff_flash_rd),
        .terminate(fbr_rd_sel ? fbr_term : wl_active ? wl_flash_term : ff_flash_terminate),
`else
        .addr(fbr_rd_sel ? fbr_addr : ff_flash_addr),
        .rd(fbr_rd_sel ? fbr_rd : ff_flash_rd),
        .terminate(fbr_rd_sel ? fbr_term : ff_flash_terminate),
`endif
        .dout(flash_dout),
        .data_ready(flash_data_ready),
        .busy(flash_busy),
        .write_enable(config_flash_write_ff | fbr_wr_start),
        .write_din(fbr_wr_sel ? fbr_wdata : flash_write_din),
        .write_busy(flash_write_busy),
        .write_counter(flash_write_counter),
        .write_terminate(fbr_wr_sel ? fbr_wterm : flash_write_terminate),
        .write_addr(fbr_wr_sel ? fbr_addr : FLASH_CONFIG_ADDRESS),   // 60K: 0x480000 (antes 0x280000 en TN20K)
        .write_noerase(fbr_wr_sel & fbr_noerase),
        .write_din_ok(~fbr_wr_sel | fbr_wdata_ok),
        .idle(flash_cmd_idle)
    );

    // /WP y /HOLD de la flash QSPI del 60K: desactivados (alto) permanentemente
    assign mspi_wp   = 1'b1;
    assign mspi_hold = 1'b1;

    reg [7:0] ff_flash_state = 8'd0;
    
    localparam STATE_RESET          = 8'd0;
    localparam STATE_READ_START     = 8'd1;
    localparam STATE_READ_LOOP      = 8'd2;
    localparam STATE_IDLE           = 8'd3;
    localparam STATE_INIT1          = 8'd4;
    localparam STATE_INIT2          = 8'd5;
    localparam STATE_INIT3          = 8'd6;
    localparam STATE_INIT4          = 8'd7;
    reg [31:0] nose = 0;
    wire flash_idle;
    assign flash_idle = (ff_flash_state == STATE_IDLE ) ? 1'b1 : 1'b0;

    // V3.8: el puente (dispositivo de E/S conmutada 4Dh en #40; ver la cabecera de flash_bridge.v)
`ifdef ENABLE_CONFIG
    wire fbr_sel = (config0_ff == 8'hB2);
`else
    wire fbr_sel = 1'b0;
`endif
`ifdef ENABLE_WAVE_LOADER
    wire fbr_libre = flash_idle & ~wl_active;
`else
    wire fbr_libre = flash_idle;
`endif
    flash_bridge u_fbr (
        .clk(clk_54m), .reset_n(bus_reset_n),
        .sel(fbr_sel), .bus_port(bus_addr[3:0]),
        .wr_req(bus_addr[7:4] == 4'h4 && bus_iorq_n == 1'b0 && bus_m1_n == 1'b1 && bus_wr_n == 1'b0),
        .rd_req(bus_addr[7:4] == 4'h4 && bus_iorq_n == 1'b0 && bus_m1_n == 1'b1 && bus_rd_n == 1'b0),
        .bus_din(cpu_dout), .dout(fbr_dout),
        .info(fbr_info), .info_ok(fbr_info_ok),
        .libre(fbr_libre),
        .f_wr_start(fbr_wr_start), .f_wr_sel(fbr_wr_sel), .f_noerase(fbr_noerase), .f_addr(fbr_addr),
        .f_wdata(fbr_wdata), .f_wdata_ok(fbr_wdata_ok), .f_wterm(fbr_wterm),
        .f_write_busy(flash_write_busy), .f_write_counter(flash_write_counter),
        .f_rd_sel(fbr_rd_sel), .f_rd(fbr_rd), .f_term(fbr_term),
        .f_rdata(flash_dout), .f_data_ready(flash_data_ready), .f_idle(flash_cmd_idle)
    );
    
    always @(posedge clk_54m, negedge reset3_n) begin
    if (reset3_n == 0) begin
        ff_flash_state = STATE_RESET;
        ff_flash_rd <= 0;
        ff_rom_wr <= 0;
        nose <= 0;
    end else
        case (ff_flash_state)
    
            STATE_RESET: begin   // reset
                ff_flash_state <= STATE_READ_START;
                ff_flash_rd <= 0;
                ff_rom_wr <= 0;
                ff_flash_terminate <= 0;
            end
    
            STATE_INIT1: begin  // start read
                if (flash_busy == 0) begin
                    ff_flash_addr <= 24'h000000;
                    ff_flash_rd <= 1;
                    ff_flash_state = STATE_INIT2;
                end
            end
    
            STATE_INIT2: begin  // start read
                if (flash_busy == 1) begin
                    ff_flash_rd <= 0;
                    ff_flash_state = STATE_INIT3;
                end
            end
            
            STATE_INIT3: begin  // start read
                if (flash_busy == 0) begin
                    nose <= 0;
                    ff_flash_terminate <= 1;
                    ff_flash_state = STATE_INIT4;
                end
            end
    
            STATE_INIT4: begin  // start read
                nose <= nose + 1;
                if (nose > 10) begin
                    ff_flash_terminate <= 0;
                    ff_flash_state = STATE_READ_START;
                end
            end
    
            STATE_READ_START: begin  // start read
                if (flash_busy == 0) begin
                    ff_flash_addr <= FLASH_START_ADDRESS;
                    ff_rom_addr <= RAM_START_ADDRESS;
                    ff_flash_rd <= 1;
                    ff_flash_state = STATE_READ_LOOP;
                    ff_flash_counter <= GOAULD_ROM_SIZE;
                end
            end
    
            STATE_READ_LOOP: begin  // loop read
                if (flash_busy == 0) begin
    
                    if (ff_flash_counter > 0) begin
                        
                        if (~ff_flash_rd) begin
    
                            ff_flash_addr <= ff_flash_addr + 1;
                            ff_flash_counter <= ff_flash_counter - 1;
                            ff_flash_rd <= 1;
    
                            ff_rom_wr <= 1;
                            ff_rom_addr <= ff_rom_addr + 1;
                            ff_rom_dout <= flash_dout; 
    
                        end
                    end else begin    
                        ff_rom_wr <= 0;
                        ff_flash_rd <= 0;
                        ff_flash_state <= STATE_IDLE;
                    end
                end else begin
                    ff_rom_wr <= 0;
                    ff_flash_rd <= 0;
                end
            end
    
            STATE_IDLE: begin  // idle
                ff_flash_terminate <= 1;
            end
    
        endcase
    end

    // configuration + signature (la cola del pack: CONFIG_BYTES bytes tras los 512 KB)
    reg [7:0] config_sig [0:CONFIG_BYTES-1];
    reg [3:0] last_bytes_cnt;
    reg [3:0] cfg_init_sr = 4'd0;
    wire new_byte;
    wire config_init;
    assign new_byte = (~ff_flash_rd && flash_busy == 0);
    // V3.7: config_init es un PULSO de 4 ciclos (2 de clk_27m) que arranca en el
    // ciclo siguiente a la captura del ULTIMO byte, con todo config_sig ya
    // estable. Antes era "last_bytes_cnt == 1", que es la ventana ENTRE la
    // captura del penultimo byte y la del ultimo: los consumidores (27 MHz)
    // leian el ultimo byte (la ganancia, byte 5) todavia viejo. Con 6 bytes
    // solo se perdia la ganancia; con los niveles del mezclador detras no vale.
    assign config_init = (config_sig[0] == 8'h41 && config_sig[1] == 8'h42 && cfg_init_sr[0]) ? 1 : 0;
`ifdef ENABLE_MIXER
    wire [27:0] cfg_mix_lvl = {config_sig[9][3:0], config_sig[8], config_sig[7], config_sig[6]};
    wire        cfg_mix_ok  = ((config_sig[6] ^ config_sig[7] ^ config_sig[8] ^ config_sig[9] ^ 8'hA5) == config_sig[10])
                              && (config_sig[9][7:4] == 4'd0)
                              && (cfg_mix_lvl[3:0] <= 4'd8) && (cfg_mix_lvl[7:4] <= 4'd8) && (cfg_mix_lvl[11:8] <= 4'd8)
                              && (cfg_mix_lvl[15:12] <= 4'd8) && (cfg_mix_lvl[19:16] <= 4'd8) && (cfg_mix_lvl[23:20] <= 4'd8)
                              && (cfg_mix_lvl[27:24] <= 4'd8);
`endif

    integer cfg_i;
    always @(posedge clk_54m or negedge reset3_n) begin
        if (!reset3_n) begin
            last_bytes_cnt <= 4'd0;
            cfg_init_sr    <= 4'd0;
            for (cfg_i = 0; cfg_i < CONFIG_BYTES; cfg_i = cfg_i + 1)
                config_sig[cfg_i] <= 8'd0;
        end else begin
            cfg_init_sr <= {1'b0, cfg_init_sr[3:1]};
            if (ff_flash_counter == CONFIG_BYTES)
                last_bytes_cnt <= CONFIG_BYTES;
            if (new_byte && last_bytes_cnt != 4'd0) begin
                config_sig[CONFIG_BYTES - last_bytes_cnt] <= flash_dout;
                if (last_bytes_cnt == 4'd1)
                    cfg_init_sr <= 4'b1111;
                last_bytes_cnt <= last_bytes_cnt - 4'd1;
            end
        end
    end


// ---------------------------------------------------------------------------
// V3.1 — DESCARGAS CORRUPTAS: la tarjeta RECHAZA bloques y nadie se entera.
//
// Medido el 21/08 comparando 4 descargas del File-Hunter contra el CRC32 que
// ahora da la API: el stream llega INTACTO (ni un byte perdido, cero
// desplazamiento en todo el fichero), pero ~1 sector de cada 1120 se queda con
// el contenido ANTIGUO de la tarjeta (FF, E5, o restos de otro fichero). O
// sea: esa escritura no llego al medio, y el menu la dio por buena.
//
// LA CADENA: sd_reader captura el token de respuesta del bloque
// (sd_reader.sv:495 — 010 = aceptado) y levanta crc_error; la FSM termina
// NORMALMENTE (WTAIL->WBUSY->WDONE), busy baja, top.v lo expone en
// SDC_STATUS bit0... y el menu, que en sd_wait_idle hace "and #80", solo mira
// el bit de busy y tira crc_error a la basura. Sin reintento y sin rastro.
//
// El fuente del menu del MSXimus NO esta en este repo, asi que el reintento se
// hace AQUI: si la tarjeta rechaza el bloque no se limpia wstart, la FSM de
// comandos vuelve a IDLING, lo ve alto y repite el CMD24 con el mismo sector y
// el mismo dpram (escribir solo LEE el buffer, no lo destruye). Invisible para
// el menu y vale para las dos maquinas.
// ---------------------------------------------------------------------------

reg [15:0] sd_wr_cnt   = 16'd0;   // escrituras terminadas (TESTIGO DE VIDA)
reg [15:0] sd_wcrc_cnt = 16'd0;   // ...de ellas, RECHAZADAS por la tarjeta

// ---------------------------------------------------------------------------
// V3.1b — TRAZA DE LBA, una linea por escritura.
//
// Los bytes de un sector corrupto (F1 Spirit, sectores 29-30) resultaron ser
// una imagen SCREEN 5 — patron de 128 bytes por linea, nibbles empaquetados —
// que YA estaba en la tarjeta antes de formatearla en rapido. O sea que ese
// sector NUNCA SE ESCRIBIO: no es buffer pisado ni parser, es la escritura que
// no llego a ese LBA.
//
// Con el sistema de ficheros INTACTO (chkdsk limpio en tarjeta virgen), sin
// desplazamiento en el fichero, todas las escrituras completandose y ninguna
// rechazada, lo unico que queda es que algunas vayan a un LBA equivocado. Eso
// deduciendolo no sale: hay que VER la lista de LBA en orden.
//
// A ~53 escrituras/s y 66 bytes por linea son ~3,5 KB/s contra los 11,5 KB/s
// de 115200 baud: cabe con holgura triple.
// ---------------------------------------------------------------------------
reg [31:0] sd_wr_lba     = 32'd0;   // LBA de la ultima escritura terminada
reg        sd_wr_zero    = 1'b0;    // su carga era 512 bytes a CERO
reg        sd_wr_rej     = 1'b0;    // la tarjeta la rechazo (token != 010)
reg        sd_wr_tog     = 1'b0;    // cruce a clk_54m (dominio del dbg_uart)
reg [1:0]  sd_wr_seq     = 2'd0;    // rueda con cada escritura: una linea
                                    // repetida es un LATIDO, no una escritura

`ifdef ENABLE_SDCARD

    
   
    //megarom
    reg megarom_req;
    wire [16:0] megarom_addr;
    reg [2:0] megarom_page_ff;
    reg megarom_page_req;
    wire [2:0] megarom_page;

    always @ (posedge clk_54m) begin
        megarom_req <=     ( config_enable_sdcard == 1 && bus_mreq_n == 0 && bus_rfsh_n == 1 && bus_rd_n == 0 && pri_slot_num[SD_SLOT] == 1 && exp_slotx_num[2] == 1 && (page_num[1] == 1 || page_num[2] == 1) ) ? 1 : 0;
        megarom_page_req <= ( bus_mreq_n == 0 && bus_rfsh_n == 1 && bus_wr_n == 0 && pri_slot_num[SD_SLOT] == 1 && exp_slotx_num[2] == 1 && bus_addr == 16'h6000 ) ? 1 : 0;
    end
    assign megarom_page = megarom_page_ff;
    assign megarom_addr = { megarom_page, bus_addr[13:0] };

    always @(posedge clk_27m or negedge bus_reset_n) begin
        if (bus_reset_n == 0) begin
           megarom_page_ff <= 3'b0;
        end 
        else begin
            if (bus_clk_3m6_27 == 1) begin
                if (megarom_page_req == 1) begin
                    megarom_page_ff <= cpu_dout[2:0]; // select page
                end
            end
        end
    end




    /*
    reg [7:0] ff_flash_state = 8'd0;

    localparam STATE_RESET          = 8'd0;
    localparam STATE_READ_START     = 8'd1;
    localparam STATE_READ_WAIT      = 8'd2;
    localparam STATE_READ_LOOP      = 8'd3;
    localparam STATE_IDLE           = 8'd4;

    always @(posedge clk_54m, negedge bus_reset_n) begin
    if (bus_reset_n == 0) begin
        ff_flash_state = STATE_RESET;
        ff_flash_rd <= 0;
        flash_wait_n <= 1;
    end else
        case (ff_flash_state)
            STATE_RESET: begin   // reset
                ff_flash_state <= STATE_READ_START;
                ff_flash_rd <= 0;
                ff_flash_terminate <= 1;
            end
            STATE_READ_START: begin  // start read
                if (flash_busy == 0) begin
                    ff_flash_addr <= 24'h100000;
                    ff_flash_state = STATE_READ_WAIT;
                end
            end
            STATE_READ_WAIT: begin  // start read
                if (megarom_req == 1) begin
                    flash_wait_n <= 0;
                    ff_flash_addr <= megarom_addr ;
                    ff_flash_rd <= 1;
                    ff_flash_terminate <= 0;
                    ff_flash_state = STATE_READ_LOOP;
                end
            end
            STATE_READ_LOOP: begin  // loop read
                if (flash_busy == 0 && ff_flash_rd <= 0) begin
                    ff_rom_dout <= flash_dout; 
                    ff_flash_state <= STATE_IDLE;
                end
                else begin
                    ff_flash_rd <= 0;
                end
            end
            STATE_IDLE: begin  // idle
                flash_wait_n <= 1;
                ff_flash_terminate <= 1;
                if (megarom_req == 0) begin
                    ff_flash_state <= STATE_READ_START;
                end
            end
        endcase
    end*/


    //sd card
    localparam int SDC_SDATA		=  16'h7C00;		 	// rw: 7C00h-7Dff - sector transfer area
    localparam int SDC_ENABLE  	    =  16'h7E00;		    // wo: 1: enable SDC register, 0: disable
    localparam int SDC_CMD			=  SDC_ENABLE+1; 		// wo: cmd to SDC fpga: 1=sd read, 2=sd write
    localparam int SDC_STATUS		=  SDC_CMD+1;	 		// ro: SDC status bits
    localparam int SDC_SADDR		=  SDC_STATUS+1;	 	// wo: 4 bytes: sector addr for read/write
    localparam int SDC_C_SIZE  	    =  SDC_SADDR+4;			// ro: 3 bytes: device size blocks
    localparam int SDC_C_SIZE_MULT	=  SDC_C_SIZE+3;		// ro: 3 bits size multiplier
    localparam int SDC_RD_BL_LEN	=  SDC_C_SIZE_MULT+1;	// ro: 4 bits block length
    localparam int SDC_CTYPE		=  SDC_RD_BL_LEN+1;		// ro: SDC Card type: 0=unknown, 1=SDv1, 2=SDv2, 3=SDHCv2 
    localparam int SDC_MID		    =  SDC_CTYPE+1;		    // ro: manufacture ID: 8 bits unsigned
    localparam int SDC_OID		    =  SDC_MID+1;		    // ro: oem id: 2 character
    localparam int SDC_PNM		    =  SDC_OID+2;		    // ro: product name: 5 character
    localparam int SDC_PSN		    =  SDC_PNM+5;		    // ro: serial number: 32 bits unsigned
    localparam int SCC_ENABLE       =  16'h7E80;            // wo: enable disable SCC+
    localparam int SDC_END          =  16'h7EFF; 
    
    wire [8:0] sram_addr_w;
    reg ff_sram_we = 0;
    reg [7:0] ff_sram_cdin;
    reg [7:0] ff_sram_cdout;
    //
    reg ff_sd_en = 0;
    reg sram_cs_w;
    wire sram_busreq_w;
    wire [7:0] sram_cd_w;
    
    wire [3:0] sd_card_stat_w;
    wire [1:0] sd_card_type_w;
    reg ff_sd_rstart;
    reg ff_sd_init;
    reg [31:0] ff_sd_sector;
    wire sd_busy_w;
    wire sd_done_w;
    wire sd_outen_w;
    wire [8:0] sd_outaddr_w;
    wire [7:0] sd_outbyte_w;
    reg ff_sd_wstart;
    wire [7:0] sd_inbyte_w;
    
    wire [21:0] sd_c_size_w;
    wire [2:0] sd_c_size_mult_w;
    wire [3:0] sd_read_bl_len_w;
    
    wire [7:0] sd_mid_w;
    wire [15:0] sd_oid_w;
    wire [39:0] sd_pnm_w;
    wire [31:0] sd_psn_w;
    wire sd_crc_error_w;
    wire sd_rcrc_error_w;   // V3.5: CRC16 de lectura mal (bit2 de SDC_STATUS)
    wire sd_timeout_error_w;
    // ---- V3.5c: SD por PUERTOS DE E/S (#47-#4F del dispositivo goauld #48) + multibloque ----
    // La ventana de memoria sigue igual. Ver sdc_ioport.sv para el mapa de puertos.
    wire       sd_blk_rdy_w;
    wire       sdio_cmd_wr;
    wire [7:0] sdio_cmd_val;
    wire [3:0] sdio_saddr_wr;
    wire [7:0] sdio_saddr_val;
    wire       sdio_data_sel;
    wire       sdio_data_wr;
    wire [7:0] sdio_data_val;
    wire [8:0] sdio_ptr;
    wire       sdio_ack;
    wire [7:0] sdio_count;
    wire [5:0] sdio_idx;          // V3.6c: 6 bits
    wire [23:0] sdio_dma_addr;    // V3.6: destino de la DMA (OUT #4F,80h + 3 bytes); 24/09/2026: 81h = bit 23
    wire        sdio_dma_log;     // V3.6c: modo logico (bit7 del byte alto)
    wire [15:0] dma_cnt_scc, dma_cnt_kon, dma_cnt_a8, dma_cnt_a16;   // V3.6c: patrones de mapper
    wire        dma_buf_rd, dma_ack;
    wire [8:0]  dma_buf_addr;
    wire [7:0]  dma_blocks;
    // V3.5d: la seleccion del dispositivo va REGISTRADA. Combinacional colgaba
    // MAS CARGA del IORQ_n del Z80, que es de donde salen los peores caminos del
    // chip desde siempre (los CE de config2/config6/snd_gain, clk_54m->clk_27m):
    // el dado 3187 se fue a -1,55 ns con ellos. Registrarlo no cambia nada
    // funcional -- un ciclo de clk_27m contra un ciclo de E/S de ~30.
    reg        sdio_sel = 1'b0;
    always @(posedge clk_27m) begin
        sdio_sel <= (config_enable_sdcard == 1) && (config_ok == 1) && (bus_iorq_n == 0) && (bus_m1_n == 1) && (bus_addr[7:4] == 4'h4);
    end
    reg        sd_win_cmd_wr  = 1'b0;      // orden dada por la ventana de memoria (-> count = 1)
    reg  [7:0] sd_win_cmd_val = 8'd0;      // ... y su dato, capturado en el mismo flanco
    sdc_ioport u_sdio (
        .clk(clk_27m),
        .rstn(bus_reset_n),
        .sel(sdio_sel),
        .addr(bus_addr[3:0]),
        .rd_n(bus_rd_n),
        .wr_n(bus_wr_n),
        .din(cpu_dout),
        .force1(sd_win_cmd_wr),
        .cmd_wr(sdio_cmd_wr),
        .cmd_val(sdio_cmd_val),
        .saddr_wr(sdio_saddr_wr),
        .saddr_val(sdio_saddr_val),
        .data_sel(sdio_data_sel),
        .data_wr(sdio_data_wr),
        .data_val(sdio_data_val),
        .ptr(sdio_ptr),
        .buf_ack(sdio_ack),
        .count(sdio_count),
        .info_idx(sdio_idx),
        .dma_addr(sdio_dma_addr),
        .dma_log(sdio_dma_log)
    );
    // estado por puerto: bit7 busy · bit4 bloque listo/bufer libre (multibloque) ·
    // bit3 SIEMPRE 1 (sonda: un core sin puertos devuelve FFh en #47, con los bits 6:5 a 1)
    wire [7:0] sd_io_status = { sd_busy_w | sd_wr_hold | sd_wr_fail, 2'b00, sd_blk_rdy_w, 1'b1, sd_rcrc_error_w, sd_timeout_error_w, sd_crc_error_w };
    // Byte de informacion #4E. Mismo mapa que la ventana (offset desde
    // SDC_ENABLE), pero SOLO lo que alguien lee de verdad por aqui: el CID/CSD
    // completo (MID/OID/PNM/PSN, indices 13-24) lo saca el driver de Nextor por
    // la VENTANA, y replicarlo aqui eran 12 entradas mas de un mux de 8 bits en
    // un chip que ya va al 98% de CLS y con las campanas fallando de rutado.
    wire [7:0] sd_info_dout = (sdio_idx == 5'd2)  ? sd_io_status :
                              (sdio_idx == 5'd7)  ? sd_c_size_w[7:0] :
                              (sdio_idx == 5'd8)  ? sd_c_size_w[15:8] :
                              (sdio_idx == 5'd9)  ? { 2'b0, sd_c_size_w[21:16] } :
                              (sdio_idx == 5'd10) ? { 5'b0, sd_c_size_mult_w } :
                              (sdio_idx == 5'd11) ? { 4'b0, sd_read_bl_len_w } :
                              (sdio_idx == 5'd12) ? { 6'b0, sd_card_type_w } :
                              // V3.5d: cronometro de ms (foto congelada al pedir el 25)
                              (sdio_idx == 5'd25) ? ms_snap[7:0] :
                              (sdio_idx == 5'd26) ? ms_snap[15:8] :
                              (sdio_idx == 5'd27) ? ms_snap[23:16] :
                              (sdio_idx == 5'd28) ? 8'h54 :          // firma 'T' = hay cronometro
                              (sdio_idx == 6'd29) ? 8'h44 :          // V3.6: firma 'D' = hay DMA de lectura
                              (sdio_idx == 6'd31) ? 8'h4D :          // V3.6c: firma 'M' = modo logico + contadores
                              (sdio_idx == 6'd32) ? dma_cnt_scc[7:0] :
                              (sdio_idx == 6'd33) ? dma_cnt_scc[15:8] :
                              (sdio_idx == 6'd34) ? dma_cnt_kon[7:0] :
                              (sdio_idx == 6'd35) ? dma_cnt_kon[15:8] :
                              (sdio_idx == 6'd36) ? dma_cnt_a8[7:0] :
                              (sdio_idx == 6'd37) ? dma_cnt_a8[15:8] :
                              (sdio_idx == 6'd38) ? dma_cnt_a16[7:0] :
                              (sdio_idx == 6'd39) ? dma_cnt_a16[15:8] : 8'hFF;
    // ---- V3.5d: CRONOMETRO LIBRE DE MILISEGUNDOS ----------------------------
    // POR QUE: el menu media la carga con el JIFFY de la BIOS (#FC9E), que solo
    // avanza con las interrupciones ACTIVAS; la carga corre con DI, asi que el
    // reloj se congelaba y salian cifras imposibles (2730 KB/s en placa el
    // 06/09, 16 veces el techo fisico del Z80). Este contador va con clk_27m y
    // no depende de nada del MSX.
    //
    // Se lee por el puerto de informacion que ya existe (#4E, sin decode nuevo):
    //   OUT #4E,25  -> CONGELA los 24 bits (lectura atomica) y devuelve el byte 0
    //   OUT #4E,26 / 27 -> bytes 1 y 2 de ESA MISMA foto
    //   OUT #4E,28  -> firma 'T' (0x54): un core sin cronometro devuelve FF
    reg [14:0] ms_div = 15'd0;
    reg [23:0] ms_cnt = 24'd0;
    reg [23:0] ms_snap = 24'd0;
    // La foto se congela mirando el indice YA REGISTRADO (sdio_idx), no el bus:
    // asi el disparo es puramente sincrono en clk_27m y no cuelga un camino del
    // IORQ_n del Z80, que es justo lo que se llevo por delante el margen del
    // dado 3191 por el lado del bufer.
    reg [4:0] ms_idx_d = 5'd0;
    always @(posedge clk_27m or negedge bus_reset_n) begin
        if (~bus_reset_n) begin
            ms_div   <= 15'd0;
            ms_cnt   <= 24'd0;
            ms_snap  <= 24'd0;
            ms_idx_d <= 5'd0;
        end else begin
            if (ms_div == 15'd26999) begin
                ms_div <= 15'd0;
                ms_cnt <= ms_cnt + 24'd1;
            end else
                ms_div <= ms_div + 15'd1;
            ms_idx_d <= sdio_idx;
            if (sdio_idx == 5'd25 && ms_idx_d != 5'd25) ms_snap <= ms_cnt;
        end
    end

    // Lo que devuelven las lecturas de #47-#4F (config_dout las toma de aqui).
    // El TAMANO de la tarjeta se lee por #4E con los indices 7-9, asi que las
    // copias que habia en #49-#4B sobraban: tres entradas menos de un mux de 8
    // bits, que en este chip (97-98% de CLS y campanas cayendose de rutado) es
    // justo lo que conviene no gastar.
    wire [7:0] sdio_dout = (bus_addr[3:0] == 4'h7) ? sd_io_status :
                           (bus_addr[3:0] == 4'h8) ? { 6'b0, sd_card_type_w } :
                           (bus_addr[3:0] == 4'hD) ? sdio_count :
                           (bus_addr[3:0] == 4'hE) ? sd_info_dout :
                           (bus_addr[3:0] == 4'hF) ? sdio_ptr[7:0] : 8'hFF;
    // un CMD17/CMD24 dado por la ventana o el puerto se reintenta solo (3 veces) si la
    // tarjeta lo rechaza; en multibloque NO: el driver retoma desde el bloque que fallo
    wire       sd_single = (sdio_count <= 8'd1);
    //reg ff_scc_enable;
    //wire scc_enable_w;
    //assign scc_enable_w = ff_scc_enable;
    always @ (posedge clk_27m) begin
        sram_cs_w <= config_enable_sdcard == 1 && bus_reset_n && ff_sd_en && bus_iorq_n == 1 && bus_m1_n == 1 && bus_mreq_n == 0 && pri_slot_num[SD_SLOT] == 1 && exp_slotx_num[2] == 1 && ( bus_addr >= SDC_SDATA && bus_addr < SDC_ENABLE) ? 1 : 0;
    end
    assign sram_busreq_w = (sram_cs_w && ~bus_rd_n) || (sdio_data_sel && ~bus_rd_n);   // V3.5c: IN #4C lee el bufer
    
    dpram#(
        .widthad_a(9),
        .width_a(8)
    ) dpram1 (
        .clock_a(clk_27m),
        // V3.5c: el puerto #4C accede al mismo bufer con el puntero de sdc_ioport
        // (estable durante todo el ciclo IN/OUT; se repite la escritura del mismo
        // byte en la misma direccion mientras dura el OUT, que es inocuo)
        .wren_a((bus_clk_3m6_27 && sram_cs_w && ~bus_wr_n) || sdio_data_wr),
        .rden_a((bus_clk_3m6_27 && sram_cs_w && ~bus_rd_n) || (sdio_data_sel && ~bus_rd_n)),
        .address_a(sdio_data_sel ? sdio_ptr : bus_addr[8:0]),
        .data_a(sdio_data_wr ? sdio_data_val : cpu_dout),   // V3.5d: dato capturado en el modulo
        .q_a(sram_cd_w),
    
        .clock_b(clk_27m),
        .wren_b(ff_sd_rstart && sd_outen_w),
        // V3.6: la DMA lee el bufer por ESTE puerto (el de la tarjeta, ocioso en
        // RHOLD/IDLING): el mux del puerto A, que es el del camino critico de la
        // v3.5c (cpu1/IORQ_n -> dpram1 ADA), no se toca. Solo mientras dma_buf_rd.
        .rden_b((ff_sd_wstart && sd_outen_w) || dma_buf_rd),
        .address_b(dma_buf_rd ? dma_buf_addr : sd_outaddr_w),
        .data_b(sd_outbyte_w),
        .q_b(sd_inbyte_w)
    );
    
    // V3.5: sdclk a 6,75 MHz (periodo 4 de clk_27m; era 2,25 MHz con CLK_DIV=2).
    // La rafaga de 512 B pasa de 1,7 ms a 0,6 ms. Seguro porque el muestreo de
    // CMD/DAT0 ya no depende del divisor (sd_reader.sv, sddat0_s / sdcmdin_s).
    // Si una placa diera guerra: FAST_DIV 1 = 4,5 MHz, 4 = lo de siempre.
    localparam [15:0] SD_FAST_DIV = 16'd0;
    sd_reader #(
        .CLK_DIV(3'd2),
        .FAST_DIV(SD_FAST_DIV),
        .SIMULATE(0)
    ) sd1 (
        // 🚨 EL LECTOR VUELVE A VIRGEN AL SOLTAR EL MANDO. sd_reader solo
        // atiende `init` estando en STANDBY (sd_reader.sv:258). Si el puente
        // arranca la tarjeta, el lector pasa a IDLING y la peticion de
        // inicializacion que hace NEXTOR al arrancar el MSX SE IGNORA EN
        // SILENCIO: Nextor se queda esperando algo que ya no va a pasar, y el
        // MSX no arranca. Medido: con v31h (sin encender la tarjeta) el MSX
        // arranca tras soltar; con v31i (encendiendola) no. Devolverlo a
        // STANDBY deja la tarjeta como Nextor espera encontrarla.
        .rstn(bus_reset_n),
        .clk(clk_27m),
        .sdclk(sd_sclk),
        .sdcmd(sd_cmd),
        .sddat0(sd_dat0),                  
        .card_stat(sd_card_stat_w),        // show the sdcard initialize status
        .card_type(sd_card_type_w),        // 0=UNKNOWN    , 1=SDv1    , 2=SDv2  , 3=SDHCv2
        // La SD vuelve a ser EXCLUSIVAMENTE de Nextor: se acabo el traspaso de
        // mando que nos costo dos noches.
        .rstart(ff_sd_rstart),
        .rsector(ff_sd_sector),
        .rbusy(sd_busy_w),
        .rdone(sd_done_w),
        .outen(sd_outen_w),                // when outen=1, a byte of sector content is read out from outbyte
        .outaddr(sd_outaddr_w),            // outaddr from 0 to 511, because the sector size is 512
        .outbyte(sd_outbyte_w),            // a byte of sector content
        .wstart(ff_sd_wstart), 
        .inbyte(sd_inbyte_w),
        .c_size(sd_c_size_w),
        .c_size_mult(sd_c_size_mult_w),
        .read_bl_len(sd_read_bl_len_w),
        .mid(sd_mid_w),
        .oid(sd_oid_w),
        .pnm(sd_pnm_w),
        .psn(sd_psn_w),
        .crc_error(sd_crc_error_w),
        .rcrc_error(sd_rcrc_error_w),
        .timeout_error(sd_timeout_error_w),
        .init(ff_sd_init),
        // V3.5c: multibloque (CMD18/CMD25) gobernado desde los puertos de E/S
        .rcount(sdio_count),
        .buf_ack(sdio_ack | dma_ack),      // V3.6: la DMA tambien vacia el bufer
        .blk_rdy(sd_blk_rdy_w)
    );

    // ---- V3.6: DMA de LECTURA SD -> RAM (sd_dma.sv) ----------------------------
    // Orden: OUT #4F,80h + 3 bytes de destino fisico (bajo, medio, alto), OUT #4D,n
    // y OUT #47,05h (leer + DMA). La CPU se congela con el bus en reposo, el core
    // copia cada bloque del bufer a la RAM (~150 us por bloque) y da el buf_ack;
    // al acabar la orden (busy=0) suelta la CPU, que sigue en la instruccion
    // siguiente al OUT. Errores como siempre: bits 1-2 del estado.
    sd_dma u_sddma (
        .clk(clk_54m),
        .rstn(bus_reset_n),
        .start(sdio_cmd_wr && sdio_cmd_val[2] && sdio_cmd_val[0]),
        .dest(sdio_dma_addr),
        .logical(sdio_dma_log),
        .mreg0(mapper_reg0),
        .mreg1(mapper_reg1),
        .mreg2(mapper_reg2),
        .mreg3(mapper_reg3),
        .cnt_en(sdio_cmd_val[3]),
        .cnt_rst(sdio_cmd_val[4]),
        .bus_idle(wait_io & wait_m1 & bus_rd_n & bus_wr_n & bus_mreq_n & ex_bus_iorq_n & (ram_busy == 0)),
        .blk_rdy(sd_blk_rdy_w),
        .rbusy(sd_busy_w),
        .sd_err(sd_rcrc_error_w | sd_timeout_error_w),
        .buf_q(sd_inbyte_w),
        .ram_busy(ram_busy),
        .active(dma_active),
        .frz(dma_frz),
        .buf_addr(dma_buf_addr),
        .buf_rd(dma_buf_rd),
        .ack(dma_ack),
        .ram_req(dma_ram_req),
        .ram_addr(dma_ram_addr),
        .ram_din(dma_ram_din),
        .blocks(dma_blocks),
        .rfsh_ok(dma_rfsh_ok),
        .cnt_scc(dma_cnt_scc),
        .cnt_kon(dma_cnt_kon),
        .cnt_a8(dma_cnt_a8),
        .cnt_a16(dma_cnt_a16)
    );
    
    assign sd_dat1 = 1;
    assign sd_dat2 = 1;
    assign sd_dat3 = 1; // Must set sddat1~3 to 1 to avoid SD card from entering SPI mode
    
    
    always @(posedge clk_27m or negedge bus_reset_n) begin
        if (~bus_reset_n) begin
            ff_sd_en <= 0;
        end else begin
            if (config_enable_sdcard == 1 && pri_slot_num[SD_SLOT] == 1 && exp_slotx_num[2] == 1 && bus_addr == SDC_ENABLE && ~bus_wr_n && bus_iorq_n && bus_m1_n) 
                ff_sd_en <= cpu_dout[0];
        end
    end
    
    reg sd_cs_w;
    always @ (posedge clk_27m) begin
        sd_cs_w <= config_enable_sdcard == 1 && bus_reset_n && ff_sd_en && bus_iorq_n && bus_m1_n && bus_mreq_n == 0 && pri_slot_num[SD_SLOT] == 1 && exp_slotx_num[2] == 1 && (bus_addr >= SDC_ENABLE && bus_addr <= SDC_END) ? 1 : 0;
    end
    // V3.5c/d: orden dada por la VENTANA. Registrada, por lo mismo que todo lo
    // del modulo de puertos: sin registrar, este termino colgaba del WR_n del
    // Z80 y llegaba al CE de sd_wr_fail (-0,791 ns en el dado 3209).
    always @(posedge clk_27m or negedge bus_reset_n) begin
        if (~bus_reset_n) begin
            sd_win_cmd_wr  <= 1'b0;
            sd_win_cmd_val <= 8'd0;
        end else begin
            sd_win_cmd_wr  <= sd_cs_w && ~bus_wr_n && (bus_addr == SDC_CMD);
            if (sd_cs_w && ~bus_wr_n && (bus_addr == SDC_CMD)) sd_win_cmd_val <= cpu_dout;
        end
    end
    wire sd_busreq_w;
    assign sd_busreq_w = sd_cs_w && ~bus_rd_n;
    reg [7:0] ff_sd_cd;
    wire [7:0] sd_cd_w;
    assign sd_cd_w = ff_sd_cd;
    
    // acumulador del OR de la carga: si al terminar sigue a 0, iban 512 ceros
    reg sd_wr_nz = 1'b0;
    always @(posedge clk_27m) begin
        if (ff_sd_wstart) sd_wr_nz <= sd_wr_nz | (|sd_inbyte_w);
        if (sd_wr_done_edge) begin
            sd_wr_lba  <= ff_sd_sector;
            sd_wr_zero <= ~(sd_wr_nz | (|sd_inbyte_w));
            sd_wr_rej  <= sd_crc_error_w;
            sd_wr_nz   <= 1'b0;
            sd_wr_tog  <= ~sd_wr_tog;      // un cambio de nivel = una linea
            sd_wr_seq  <= sd_wr_seq + 2'd1;  // distingue escritura de LATIDO
        end
    end

    reg       sd_done_d  = 1'b0;
    reg       sd_tmo_d   = 1'b0;
    reg [1:0] sd_wretry  = 2'd0;
    reg [1:0] sd_rretry  = 2'd0;
    reg       sd_wr_hold = 1'b0;
    reg       sd_wr_fail = 1'b0;

    // V3.5: TODO por FLANCO. rdone es un nivel (y durante un CMD12 de
    // cancelacion se queda alto CIENTOS de ciclos), y timeout_error es sticky
    // hasta el siguiente comando. Con el borrado por nivel, una orden que el
    // Z80 escribiera en esa ventana se perdia SIN error: busy nunca subia y el
    // menu daba por buena una lectura que no habia ocurrido (la "carrera del
    // strobe" cazada el 01/09; el menu la tapa con sd_cmd_go, aqui se cierra en
    // el RTL para que Nextor tampoco la sufra).
    wire sd_done_edge    = sd_done_w && !sd_done_d;
    wire sd_tmo_edge     = sd_timeout_error_w && !sd_tmo_d;
    wire sd_wr_done_edge = sd_done_edge && ff_sd_wstart;
    wire sd_rd_done_edge = sd_done_edge && ff_sd_rstart && !ff_sd_wstart;
    wire sd_wr_rechazado = sd_wr_done_edge && sd_crc_error_w && !sd_timeout_error_w && sd_single;   // V3.5c: solo monobloque
    wire sd_wr_again     = sd_wr_rechazado && (sd_wretry != 2'd3);
    wire sd_wr_giveup    = sd_wr_rechazado && (sd_wretry == 2'd3);
    // V3.5: lectura con CRC16 mal -> repetir el CMD17 (hasta 3 veces), igual que
    // el token de escritura. Si aun asi falla, la lectura TERMINA (no se deja
    // busy pegado: el dato puede ser malo, y bit2 de SDC_STATUS lo dice) para
    // que un driver que no mira bit2 se comporte exactamente como hasta hoy.
    wire sd_rd_rechazado = sd_rd_done_edge && sd_rcrc_error_w && !sd_timeout_error_w && sd_single;   // V3.5c: solo monobloque
    wire sd_rd_again     = sd_rd_rechazado && (sd_rretry != 2'd3);
    wire sd_again        = sd_wr_again | sd_rd_again;

    always @(posedge clk_27m or negedge bus_reset_n) begin
        if (~bus_reset_n) begin
            ff_sd_rstart <= '0;
            ff_sd_wstart <= '0;
            sd_done_d  <= 1'b0;
            sd_tmo_d   <= 1'b0;
            sd_wretry  <= 2'd0;
            sd_rretry  <= 2'd0;
            sd_wr_hold <= 1'b0;
            sd_wr_fail <= 1'b0;
            ff_sd_init <= '0;
        end else begin
            sd_done_d <= sd_done_w;
            sd_tmo_d  <= sd_timeout_error_w;

            // Contadores y reintento SOLO en el flanco de subida de done: rdone
            // es un nivel (vale mientras sdcmd_stat==WRITING2 && WDONE) y por
            // nivel se contaria varias veces la misma escritura.
            if (sd_wr_done_edge) begin
                sd_wr_cnt <= sd_wr_cnt + 16'd1;
                if (sd_crc_error_w) sd_wcrc_cnt <= sd_wcrc_cnt + 16'd1;
                sd_wretry <= sd_wr_again ? (sd_wretry + 2'd1) : 2'd0;
            end
            if (sd_rd_done_edge) begin
                sd_rretry <= sd_rd_again ? (sd_rretry + 2'd1) : 2'd0;
            end

            // Tapa el hueco de busy: entre WDONE y el CMD24 del reintento la
            // FSM pasa por IDLING, y el Z80 sondea SDC_STATUS cada ~12 us. Sin
            // esto podria colarse justo ahi, darlo por escrito y empezar a
            // meter el siguiente sector en el dpram que el reintento esta
            // leyendo. (V3.5: tambien para el reintento de lectura.)
            if (sd_again)         sd_wr_hold <= 1'b1;
            else if (sd_busy_w)   sd_wr_hold <= 1'b0;

            // Reintentos agotados: dejar busy ALTO hasta el siguiente SDC_CMD.
            // Asi el sd_wait_idle del menu agota su backstop (~2-3 s), pone
            // SD_STATUS=3 y la descarga aborta CON ERROR VISIBLE, en vez de
            // seguir y dejar el fichero corrupto en silencio.
            if (sd_wr_giveup) sd_wr_fail <= 1'b1;
            else if (sd_win_cmd_wr || sdio_cmd_wr) sd_wr_fail <= 1'b0;

            // V3.5c: la misma orden y el mismo LBA, por los puertos #47-#4B.
            // V3.5d: el dato viene YA CAPTURADO del modulo (sdio_*_val): aqui no
            // se vuelve a mirar el bus, que es lo que colgaba los caminos malos.
            if (sdio_cmd_wr) begin
                ff_sd_rstart <= ff_sd_rstart | sdio_cmd_val[0];
                ff_sd_wstart <= ff_sd_wstart | sdio_cmd_val[1];
                ff_sd_init   <= ff_sd_init   | sdio_cmd_val[7];
            end
            if (sdio_saddr_wr[0]) ff_sd_sector[ 7: 0] <= sdio_saddr_val;
            if (sdio_saddr_wr[1]) ff_sd_sector[15: 8] <= sdio_saddr_val;
            if (sdio_saddr_wr[2]) ff_sd_sector[23:16] <= sdio_saddr_val;
            if (sdio_saddr_wr[3]) ff_sd_sector[31:24] <= sdio_saddr_val;

            // Los strobes se sueltan en el FLANCO de done o de timeout, nunca
            // por nivel. Un reintento (sd_again) los conserva para que IDLING
            // reemita el mismo comando con el mismo sector.
            if ((sd_done_edge || sd_tmo_edge) && !sd_again) begin
                ff_sd_rstart <= '0;
                ff_sd_wstart <= '0;
            end

            // V3.5d (07/09, doble check): la orden por la VENTANA va por el MISMO
            // strobe registrado que pone count=1 en el modulo (force1), y con su
            // dato capturado en el mismo flanco. POR QUE: al registrar
            // sd_win_cmd_wr, rstart (que se ponia aqui abajo, en el case, desde
            // el bus) iba UN CICLO POR DELANTE de count, y sd_reader elige
            // CMD17/CMD18 en el mismo flanco en que ve rstart: tras un cluster
            // por puertos (count=64) la lectura de la FAT por ventana habria
            // salido como CMD18 sin CMD12 -- la tarjeta se queda en rafaga y
            // todo lo siguiente lee basura. Con el 3169 (force1 combinacional)
            // no pasaba; con el 3257 si. Por eso el 3257 no se entrega.
            if (sd_win_cmd_wr) begin
                ff_sd_rstart <= ff_sd_rstart | sd_win_cmd_val[0];
                ff_sd_wstart <= ff_sd_wstart | sd_win_cmd_val[1];
                ff_sd_init   <= ff_sd_init   | sd_win_cmd_val[7];
            end

            if (sd_cs_w) begin
                if (~bus_wr_n) begin
                    case(bus_addr) 
                        SDC_CMD: begin
                            // V3.5d: ver sd_win_cmd_wr, justo arriba
                        end
                        SDC_SADDR+0:    ff_sd_sector[ 7: 0] <= cpu_dout;
                        SDC_SADDR+1:    ff_sd_sector[15: 8] <= cpu_dout;
                        SDC_SADDR+2:    ff_sd_sector[23:16] <= cpu_dout;
                        SDC_SADDR+3:    ff_sd_sector[31:24] <= cpu_dout;
                    endcase
                end else
                if (~bus_rd_n) begin
                    case(bus_addr) 
                        SDC_ENABLE:     ff_sd_cd <= { 7'b0, ff_sd_en };
                        // bit7 busy · bit2 CRC de LECTURA mal (V3.5) · bit1 timeout · bit0 token de escritura rechazado
                        // (V3.5c: bit4 = bloque listo / bufer libre del multibloque; bit3 queda a 0 en la ventana)
                        SDC_STATUS:     ff_sd_cd <= { sd_busy_w | sd_wr_hold | sd_wr_fail, 2'b0, sd_blk_rdy_w, 1'b0, sd_rcrc_error_w, sd_timeout_error_w, sd_crc_error_w };
                        SDC_C_SIZE+0:   ff_sd_cd <= sd_c_size_w[7:0];
                        SDC_C_SIZE+1:   ff_sd_cd <= sd_c_size_w[15:8];
                        SDC_C_SIZE+2:   ff_sd_cd <= { 2'b0, sd_c_size_w[21:16] };
                        SDC_C_SIZE_MULT:ff_sd_cd <= { 5'b0, sd_c_size_mult_w };
                        SDC_RD_BL_LEN:  ff_sd_cd <= { 4'b0, sd_read_bl_len_w };
                        SDC_CTYPE:      ff_sd_cd <= { 6'b0, sd_card_type_w };
                        SDC_MID:        ff_sd_cd <= sd_mid_w;
                        SDC_OID+0:      ff_sd_cd <= sd_oid_w[7:0];
                        SDC_OID+1:      ff_sd_cd <= sd_oid_w[15:8];
                        SDC_PNM+0:      ff_sd_cd <= sd_pnm_w[7:0];
                        SDC_PNM+1:      ff_sd_cd <= sd_pnm_w[15:8];
                        SDC_PNM+2:      ff_sd_cd <= sd_pnm_w[23:16];
                        SDC_PNM+3:      ff_sd_cd <= sd_pnm_w[31:24];
                        SDC_PNM+4:      ff_sd_cd <= sd_pnm_w[39:32];
                        SDC_PSN+0:      ff_sd_cd <= sd_psn_w[7:0];
                        SDC_PSN+1:      ff_sd_cd <= sd_psn_w[15:8];
                        SDC_PSN+2:      ff_sd_cd <= sd_psn_w[23:16];
                        SDC_PSN+3:      ff_sd_cd <= sd_psn_w[31:24];
                        default:        ff_sd_cd <= '1;
                    endcase
                end
            end
        end
    end

`else

    wire sd_busreq_w;
    wire sram_busreq_w;
    wire sdio_data_sel = 1'b0;      // V3.5c: sin SD no hay puertos
    wire megarom_req;
    wire megarom_page_req;
    wire sram_cs_w;
    wire sd_cs_w;

`endif

    // Switched I/O ports
    reg [1:0] Slot2Mode;
    wire [7:0] io42_id212;
    wire iSlt2_linear;
    wire swio_req;
    wire swio_req_r;
    wire swio_req_w;
    wire [7:0] swio_dout;
    assign swio_req_r = (config_enable_megaram == 1 && bus_addr[7:4] == 4'b0100 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_rd_n == 0)? 1:0;
    assign swio_req_w = (config_enable_megaram == 1 && bus_addr[7:4] == 4'b0100 && bus_iorq_n == 0 && bus_m1_n == 1 && bus_wr_n == 0)? 1:0;
    assign swio_req = swio_req_r | swio_req_w;

    switched_io_ports ocm_ports (
            .clk21m        (clk_27m),
            .reset         (~bus_reset_n) ,
            .power_on_reset(1),
            .req           (swio_req   ),
            .ack           (           ),
            .wrt           (~bus_wr_n ),
            .adr           (bus_addr   ),
            .dbi           (swio_dout     ),
            .dbo           (cpu_dout      ),
            .io42_id212    (io42_id212    ),
            .iSlt2_linear  (iSlt2_linear  )
        );

    // virtual DIP-SW assignment (2/2)
    always @ ( posedge clk_27m )  begin
        Slot2Mode[1]    <=  io42_id212[4];
        Slot2Mode[0]    <=  io42_id212[5];
    end

    wire send;
    monostable mono2 (
        .pulse_in(s2_press),
        .clock(clk_27m),
        .pulse_out(send)
    );

//    msx2p_debug debug1 (
//        .clk_27m(clk_27m),
//        .clk (clk_27m),
//        .reset_n ( bus_reset_n ),
//        .clk_enable (clk_enable_3m6_27),
//        .bus_addr(bus_addr),
//        .bus_data(cpu_din),
//        .bus_iorq_n(bus_iorq_n),
//        .bus_mreq_n(bus_mreq_n),
//        .bus_wr_n(bus_wr_n),
//        .send(send),
//        .uart_tx(usb_uart_tx),
//        .boot_ok( )
//    );

    // timing_debug debug1 removed for production: it registered high-fanout bus
    // strobes + a UART, costing area/routing at 91% CLS for a dev-only feature.
    // Re-add temporarily if bus timing needs probing over the USB-C UART.
`ifdef ENABLE_V9968_VDP
    // _121diag: telemetria del shim V9968 (ASCII 115200): "D <miss>
    // <complA> <complB>" cada 200ms. Sale por E22 (dbg_pmod1[4], donde
    // vive el CH340 de COM11) — ver el mux junto a los assigns de PMOD.
    // _133 VUMETRO (bug #14): pico de |audio_sample| EN LA FUENTE (el
    // registro del mezclador, dominio clk_27m) por ventana de ~0.31s
    // (2^23 ciclos) con retencion. Junto con amp_hdmi (pico de lo que
    // consume el HDMI, desde msx2hdmi_v9968) discrimina durante un corte
    // audible: ambos picos altos = receptor; fuente alta y hdmi bajo =
    // CDC congelado; ambos bajos = el mezclador se calla de verdad.
    wire usb_uart_tx_int;
`ifdef ENABLE_TELEMETRIA
    reg  [15:0] amp_src_acc = 16'd0, amp_src = 16'd0;
    reg  [22:0] amp_src_win = 23'd0;
    wire [15:0] asrc_abs = audio_sample[15] ? (~audio_sample + 16'd1)
                                            : audio_sample;
    always @(posedge clk_27m) begin
        amp_src_win <= amp_src_win + 23'd1;
        if (amp_src_win == 23'd0) begin
            amp_src     <= amp_src_acc;
            amp_src_acc <= 16'd0;
        end
        else if (asrc_abs > amp_src_acc) amp_src_acc <= asrc_abs;
    end

    // el pulso nace en clk_27m y el dbg_uart vive en clk_54m: 2FF y flanco
    reg [2:0] sd_wr_tog_s = 3'b000;
    always @(posedge clk_54m) sd_wr_tog_s <= {sd_wr_tog_s[1:0], sd_wr_tog};
    wire sd_wr_trig = sd_wr_tog_s[2] ^ sd_wr_tog_s[1];

    dbg_uart #(.CLK_HZ(53_996_000)) u_dbguart (
        .trig(1'b0),        // vuelta al modo PERIODICO: para el bring-up del
                            // SPI interesa una lectura continua, no una linea
                            // por evento de escritura a la SD (que ya no hay)
        .clk(clk_54m), .rst_n(bus_reset_n),
        // _148 FIX C: {miss de SPRITE[15:0], miss de FONDO[15:0]} — antes la
        // palabra entera era el miss de fondo. Los sprites tenian CERO
        // visibilidad en placa (el thrash del DEVCON paso desapercibido).
        // Lectura en dbg_audio_reader.py: spmiss = w0 >> 16, bgmiss = w0 & 0xFFFF.
        .cnt_a(v68dbg_miss),
        .cnt_b({aud_rst_cnt, aud_lock_cnt}),      // _127H: {resets HDMI, toggles lock}
`ifdef ENABLE_VRAM_DDR3
        // _128X: los 8 bits libres [23:16] llevan el diag de la DDR3
        // ({calib_drop, wd_fires[2:0], wd_ops[3:0]}); sano = 00
        .cnt_c({v68_dbg_apkt[31:24], vddr_diag, v68_dbg_apkt[15:0]}),
`else
        .cnt_c(v68_dbg_apkt),                     // _127I: {ovr, 0, paquetes_audio}
`endif
        // _134: los 11 bits libres llevan {tear[4:0], defer[5:0]} del yank
        .cnt_d({fan_en_o, v68_dbg_tear, v68_dbg_defer, fan_dbg_cnt}),
`ifdef ENABLE_VRAM_DDR3
        .cnt_e(vddr_ops),                         // _129b: ops DDR3 servidas
`else
        .cnt_e({amp_src, amp_hdmi}),              // _133: vumetro {fuente, hdmi}
`endif
        // _154: 6a palabra = drops del shim ({s1_pfq[15:0], wq_full[15:0]}).
        // SANO = 00000000. Cualquier valor distinto en placa = escrituras o
        // prefetches PERDIDOS de verdad — el sismografo del frente Aleste.
        // _161c: los 8 bits ALTOS (hoy siempre 0, el shim solo usa 16+16 en la
        // mitad baja... ojo: usa los 32) NO caben; el diagnostico del ADPCM va
        // en cnt_g, palabra NUEVA (7a) — ver abajo.
        .cnt_f(v68dbg_drops),
        // _161c CAZA DE LOS CRUJIDOS DE LA VOZ: salud del camino de samples
        // del MSX-Audio, que desde la _160 vive en la SDRAM. Nibble alto =
        // wq_lost (bytes de la subida PERDIDOS: el "imposible"), nibble bajo =
        // wd_hits (disparos del watchdog del handshake = lectura que no llego
        // a tiempo). SANO = 00. Si al cantar la voz esto sube, el crujido es
        // del camino de memoria; si se queda en 00, el camino esta impoluto y
        // el culpable es el remuestreador (alias 49,7k->44,1k).
        // CAZA DEL RATON (18/08): los 24 bits que aqui estaban a cero llevan
        // ahora el estado completo del raton USB. El ADPCM conserva su byte.
        //   [31:30] typ de USB2   [29:28] typ de USB1  (0 nada,1 tecl,2 raton,3 gpad)
        //   [27] conerr USB2      [26] conerr USB1
        //   [25] raton visto (pegajoso)   [24] el MSX sondea el puerto 2
        //   [23:21] fase de la maquina    [20] pin 8 del puerto 2
        //   [19:12] informes de RATON     [11:8] informes de cualquier tipo
        //   [7:0]  diag del ADPCM (lo de siempre)
        // Lectura: tools/dbg_mouse_reader.py
        // V3.1: el raton esta APARCADO, asi que esta palabra pasa a la caza
        // de las descargas corruptas, que es lo que bloquea de verdad.
        //   [31:16] ESCRITURAS de sector terminadas  <- TESTIGO DE VIDA
        //   [15:0]  ...de ellas, RECHAZADAS por la tarjeta (token != 010)
        // El testigo es lo que faltaba en la ronda anterior: con los contadores
        // del WiFi no se distinguia "cero fallos" de "no estoy midiendo". Aqui
        // el de arriba TIENE que subir ~1 por sector durante la descarga.
        // Lectura: dbg_wifi_reader.py
        // V3.1b: una linea POR ESCRITURA con el LBA de destino.
        //   [29] la tarjeta la rechazo   [28] la carga eran 512 ceros
        //   [27:0] LBA (28 bits = hasta 128 GB)
        // Lectura: tools/dbg_lba_reader.py
        // V3.1f: la traza de LBA ya no sirve (la BIOS V3.1 no descarga nada),
        // asi que esta palabra pasa al bring-up del enlace con el S3:
        //   [31:16] bytes HID recibidos del S3   <- TESTIGO DE VIDA
        //   [15:0]  cambios del vector de teclado
        // Lectura: tools/dbg_spi_reader.py
        .cnt_g(32'd0),                  // (eran los testigos del SPI del S3)
        .tx(usb_uart_tx_int)
    );
`else
    // DIETA 16/09: SIN telemetria en produccion (decision de Albert). Queda el
    // dbg_uart en modo MINIMO: un latido en E22/USB-C con el periodo del dado
    // (PERIOD_MS, el que siembra el placement de cada campana: ese tiene que
    // seguir en el netlist) y NADA de contadores: la sintesis poda todo lo que
    // solo alimentaba a la telemetria (vumetro, misses del shim, ops DDR3...).
    // Para una caza: descomentar ENABLE_TELEMETRIA y vuelve todo.
    dbg_uart #(.CLK_HZ(53_996_000), .MINIMO(1)) u_dbguart (
        .trig(1'b0), .clk(clk_54m), .rst_n(bus_reset_n),
        .cnt_a(32'd0), .cnt_b(32'd0), .cnt_c(32'd0), .cnt_d(32'd0),
        .cnt_e(32'd0), .cnt_f(32'd0), .cnt_g(32'd0),
        .tx(usb_uart_tx_int)
    );
`endif
    assign usb_uart_tx = usb_uart_tx_int;   // (por si el USB-C tambien escucha)
`else
    assign usb_uart_tx = 1'b1;      // UART idle
`endif

    // ===== STANDALONE MERGE: discrete status LEDs (active low) — from MSXnano =====
    // LED[5] TURBO: solid = turbo ON (~4.13MHz); blink (~1.8Hz) = real-MSX speed (also "alive"). LED[4] SD busy;
    // LED[3] joy0 fire B; LED[2] joy0 fire A; LED[1] joy0 any dir; LED[0] joy1 any input
    // _71: LED de TURBO en los LEDs VISIBLES del 60K. En esta placa solo
    // led[0] (G11) y led[1] (U12) tienen pin fisico; el indicador de turbo
    // del nano vivia en led[5] = aqui sin pin (nunca visible). Codificacion
    // AGNOSTICA a la polaridad (no confirmada en el 60K): parpadeo RAPIDO
    // ~6.8Hz = turbo ON, LENTO ~1.7Hz = velocidad real MSX (y "estoy vivo").
    // led[1] = actividad SD (transitoria: legible con cualquier polaridad).
    reg [20:0] led_cnt;
    always @(posedge clk_54m or negedge bus_reset_n) begin
        if (!bus_reset_n) led_cnt <= 0;
        else if (clk_enable_3m6_54) led_cnt <= led_cnt + 1'b1;
    end

    // _115: LEDs restaurados (el estado del video vive PERMANENTE en la
    // telemetria UART: byte15 nibble alto = {pll27_lock, frame_cnt[2:0]},
    // lector tools/dbg_video_reader.py — diagnostico de HDMI sin cables).
    assign led[0] = turbo ? led_cnt[18] : led_cnt[20];  // VISIBLE (G11): rapido=turbo, lento=normal
    // V3.6g: el LED de la SD hace ademas de chivato de la DDR3 de la VRAM: mientras
    // la calibracion NO ha terminado parpadea solo (~3 Hz); calibrada, vuelve a ser
    // la actividad de la SD. Un dado que arranca en negro con este LED parpadeando
    // = la DDR3 no calibra en esa placa/alimentacion (no es el core MSX).
    assign led[1] = vddr_rdy_s[1] ? ~sd_busy_w : led_cnt[19];   // VISIBLE (U12); [19] a 3,58 MHz = ~3,4 Hz
    assign led[5] = turbo ? 1'b0 : led_cnt[20];         // sin pin en el 60K (semantica nano conservada)
    assign led[4] = ~sd_busy_w;
    assign led[3] = ~joystick0[5];
    assign led[2] = ~joystick0[4];

    // ---- DEBUG BRING-UP 60K, PMOD0 = vitales + sondas de VIDEO ----
    //  [0] fuera de reset · [1] pack cargado · [2] Z80 ejecutando (M1)
    //  [3] FRAME HDMI corriendo (~1Hz) · [4] hdmi_reset pulsando (stretcher)
    wire dbg_m1_led, dbg_vrst_led;
    led_stretch #(.HOLD(1350000)) dbg_st_m1 (
        .clk(clk_27m), .rst_n(bus_reset_n), .trig(~bus_m1_n), .active(dbg_m1_led));
    // ---- SONDAS DE VIDEO r2 (SOLO lo necesario encendido; resto APAGADO) ----
    //  PMOD0: [0]=vdp_hdmi_reset pulsando (stretch) · [1]=video_reset pulsando
    //         (stretch) · [2]=reset_w nivel · [3]=OFF · [4]=OFF
    //  PMOD1: [0]=pal_mode nivel · [1]=frame NTSC ~1Hz · [2]=frame PAL ~1Hz ·
    //         [3..5]=OFF
    wire dbg_vdprst_led, dbg_vidrst_led;
    led_stretch #(.HOLD(1350000)) dbg_st_vdprst (
        .clk(clk_27m), .rst_n(bus_reset_n), .trig(dbg_video_w[1]), .active(dbg_vdprst_led));
    led_stretch #(.HOLD(1350000)) dbg_st_vidrst (
        .clk(clk_27m), .rst_n(bus_reset_n), .trig(dbg_video_w[4]), .active(dbg_vidrst_led));
    reg [5:0] dbg_fdiv_ntsc = 0, dbg_fdiv_pal = 0;
    reg dbg_ftn_d = 0, dbg_ftp_d = 0;
    always @(posedge clk_27m) begin
        dbg_ftn_d <= dbg_video_w[2];
        if (dbg_video_w[2] && !dbg_ftn_d) dbg_fdiv_ntsc <= dbg_fdiv_ntsc + 1'b1;
        dbg_ftp_d <= dbg_video_w[3];
        if (dbg_video_w[3] && !dbg_ftp_d) dbg_fdiv_pal <= dbg_fdiv_pal + 1'b1;
    end
    // ⚠ Modulos PMOD-LED ACTIVOS A NIVEL BAJO (LED ON = pin 0): niveles invertidos
    //   para que "encendido" = "activo"; sobrantes a 1 (= apagados).
    //  r3: vitales del lado MSX (el video ya esta demostrado: señal + frames)
    wire dbg_rambusy_led;
    led_stretch #(.HOLD(1350000)) dbg_st_ram (
        .clk(clk_27m), .rst_n(bus_reset_n), .trig(ram_busy), .active(dbg_rambusy_led));
    // r4: ¿estan vivos los relojes INTERNOS que gobiernan memoria y bus?
    //  - VideoDHClk (strobe del VDP): sin el, mem1 NUNCA acepta peticiones
    //  - clk_enable_3m6_54 (enable del bus 3.58M): sin el, el Z80 no avanza
    reg dbg_dh_d = 0;  reg [22:0] dbg_dh_cnt = 0;
    always @(posedge clk_108m) begin
        dbg_dh_d <= VideoDHClk;
        if (VideoDHClk && !dbg_dh_d) dbg_dh_cnt <= dbg_dh_cnt + 1'b1;
    end
    reg [20:0] dbg_en36_cnt = 0;
    always @(posedge clk_54m) begin
        if (clk_enable_3m6_54) dbg_en36_cnt <= dbg_en36_cnt + 1'b1;
    end
    // r5: ¿bucle de soft-reset o recarga colgada? ¿el menu llega a dibujar?
    wire dbg_vdpwr_led, dbg_cfgrst_led;
    led_stretch #(.HOLD(1350000)) dbg_st_vdpwr (
        .clk(clk_27m), .rst_n(1'b1), .trig(~vdp_csw_n), .active(dbg_vdpwr_led));
    led_stretch #(.HOLD(2000000)) dbg_st_cfgrst (    // ~74ms (max del contador de 21b)
        .clk(clk_27m), .rst_n(1'b1), .trig(config_reset), .active(dbg_cfgrst_led));
    // r7 (_23dbg): FORENSE DE CUELGUES (SCREEN 3 / F11) — clasifica el cuelgue:
    //  wait clavado + ram_busy fijo = arbitro de memoria; INT muerto con CPU
    //  viva = interrupcion del VDP; todo vivo pero sin M1 = CPU en HALT.
    wire dbg_m1act_led;
    // sondas en el dominio de 54M: no cargar el arbol de 27M (hold de paleta)
    led_stretch #(.HOLD(2000000)) dbg_st_m1act (
        .clk(clk_54m), .rst_n(1'b1), .trig(~bus_m1_n), .active(dbg_m1act_led));
    reg [6:0] dbg_intdiv = 0;   // 7b: parpadeo ~0.5Hz (y nudge de placement)
    reg dbg_int_d = 0;
    always @(posedge clk_54m) begin
        dbg_int_d <= bus_int_n;
        if (!bus_int_n && dbg_int_d) dbg_intdiv <= dbg_intdiv + 1'b1;  // flanco INT
    end
`ifdef VIDEO720
    // POLITICA DE LEDs (v3.9, peticion del usuario): TODO apagado por defecto;
    // solo se enciende lo que el diagnostico ACTIVO necesita, y solo en UN
    // modulo (PMOD1). El panel de video del PMOD0 cumplio su mision (_37) y
    // queda APAGADO (activo-bajo: 1 = LED off). Para reactivarlo, restaurar
    // los assigns de dbg_bridge_w de la historia git (commit 1f36a67).
    assign dbg_pmod0[0] = 1'b1;
    assign dbg_pmod0[1] = 1'b1;
    assign dbg_pmod0[2] = 1'b1;
    assign dbg_pmod0[3] = 1'b1;
    assign dbg_pmod0[4] = 1'b1;
`else
    assign dbg_pmod0[0] = wait_io;            // LED ON = CPU RETENIDA EN WAIT (clavado=malo)
    assign dbg_pmod0[1] = ~ram_busy;          // LED ON = ram_busy activo (fijo=arbitro atascado)
    assign dbg_pmod0[2] = dbg_intdiv[6];      // PARPADEO ~0.5Hz = interrupciones VDP vivas
    assign dbg_pmod0[3] = ~dbg_m1act_led;     // LED ON = CPU ejecutando (M1); OFF = congelada
    assign dbg_pmod0[4] = bus_int_n;          // LED ON = LINEA INT ASERTADA (fijo=TORMENTA de int)
`endif

    // r10 (_30dbg): CADENA DEL PSG en PMOD1
    wire dbg_psgwr_led, dbg_psgout_led;
    led_stretch #(.HOLD(2000000)) dbg_st_psgwr (
        .clk(clk_54m), .rst_n(1'b1), .trig(psgBdir), .active(dbg_psgwr_led));
    led_stretch #(.HOLD(2000000)) dbg_st_psgout (
        .clk(clk_54m), .rst_n(1'b1), .trig(|psgSound1), .active(dbg_psgout_led));
    // ===== v4.0 (_55 FINAL): POLITICA DE LEDs — TODO APAGADO =====
    // El panel de diagnostico del SCC (_42.._54) cumplio su mision: el bug del
    // silicio quedo identificado y arreglado (ver scc_wave2 v_54). Paneles
    // anteriores (video _37, PSG r10, SCC _42-54, USB _39) disponibles en git.
    assign dbg_pmod1[0] = 1'b1;
    assign dbg_pmod1[1] = 1'b1;
    assign dbg_pmod1[2] = 1'b1;
    assign dbg_pmod1[3] = 1'b1;
`ifdef WIFI_TAP_BL616TX
    assign dbg_pmod1[4] = bl616_jtagsel;     // E22 = ESPEJO del TX del BL616 (V14) para pinchar con el CH340
`else
    // _111b: la telemetria GANA el pin E22. (La rama ENABLE_WIFI que sacaba
    // aqui el espejo de la UART del WiFi era un resto de diagnostico _77 y
    // le robaba el pin a la telemetria: el lector no veia NADA.)
`ifdef ENABLE_V9968_VDP
    // _121diag: E22 (el CH340 de COM11) pasa a llevar la telemetria del
    // SHIM (dbg_uart ASCII 115200) — la del motor wave (_111) cede el pin
    // en las builds V9968 de diagnostico; usb_uart_tx no llega al PC.
    // DECISION 26/08 (v3.1, Albert): este pin se QUEDA encendido en la release.
    // No es un resto de diagnostico olvidado: el README lo anuncia como
    // caracteristica ("telemetria por puerto serie para diagnostico") y es el
    // unico canal para diagnosticar la placa de alguien a distancia. Sale por
    // E22 y TAMBIEN por la UART del USB-C (usb_uart_tx, mas abajo).
    // Todo lo demas de los dos PMOD esta apagado (a 1: activo-bajo).
    // Candidato a caer en la V4, que se recompila igualmente: cuesta el modulo
    // dbg_uart mas los acumuladores del vumetro, y el CLS va al 76%.
    assign dbg_pmod1[4] = usb_uart_tx_int;
`else
    assign dbg_pmod1[4] = opl4_dbg_tx;   // _111: telemetria del motor wave
`endif
`endif
    // dbg_pmod1[5]/D22 eliminado: pasa a uart_pmod_rx (input) para el modo PMOD test

    // ===== External WS2812B status strip (8 LEDs, e.g. CJMCU-2812-8) on the case =====
    // One data pin (ws2812_led) drives the whole chain; colours from internal state.
    wire caps_on  = ~ppi_port_c[6];                       // MSX CAPS LED (PPI port C bit6, active-low)
    wire kana_on  = keyboard[106];                        // CODE/KANA key held (Left Alt)
    wire joy_on   = (|joystick0[5:0]) | (|joystick1[5:0]);
    wire kbd_raw  = |keyboard;                            // any key held
`ifdef ENABLE_WIFI
`ifdef ENABLE_WIFI_ESP32
    wire wifi_raw = ~bl616_uart_tx_w | ~esp_rx_i;         // WiFi UART active (idle = high; _153: enlace ESP32-C6)
`else
    wire wifi_raw = ~bl616_uart_tx_w | ~bl616_jtagsel;    // WiFi UART active (idle = high; F1: enlace BL616)
`endif
`else
    wire wifi_raw = 1'b0;                                 // BASE MINIMA: WiFi fuera
`endif

    wire disk_act, wifi_act, kbd_act;
    led_stretch #(.HOLD(1350000)) st_disk (.clk(clk_27m), .rst_n(bus_reset_n), .trig(sd_busy_w), .active(disk_act)); // ~50ms
    led_stretch #(.HOLD( 540000)) st_wifi (.clk(clk_27m), .rst_n(bus_reset_n), .trig(wifi_raw),  .active(wifi_act)); // ~20ms
    led_stretch #(.HOLD(1350000)) st_kbd  (.clk(clk_27m), .rst_n(bus_reset_n), .trig(kbd_raw),   .active(kbd_act));  // ~50ms

    // 8 colours in GRB (dim). LED0 = first in the chain (DIN side).
    wire [23:0] ws_c0 = 24'h180000;                          // 0 POWER  : solid green
    wire [23:0] ws_c1 = caps_on  ? 24'h180018 : 24'h000000;  // 1 CAPS   : cyan
    wire [23:0] ws_c2 = kana_on  ? 24'h002020 : 24'h000000;  // 2 KANA   : magenta
    wire [23:0] ws_c3 = disk_act ? 24'h102800 : 24'h000000;  // 3 DISK   : amber
    wire [23:0] ws_c4 = turbo    ? 24'h003000 : 24'h040000;  // 4 CPU    : turbo=red / normal=dim green
    wire [23:0] ws_c5 = wifi_act ? 24'h000030 : 24'h000000;  // 5 WiFi   : blue
    wire [23:0] ws_c6 = joy_on   ? 24'h202000 : 24'h000000;  // 6 JOY    : yellow
    wire [23:0] ws_c7 = kbd_act  ? 24'h181818 : 24'h000000;  // 7 KBD    : white flash

`ifdef ENABLE_WS2812
    ws2812 #(.NUM_LEDS(8), .CLK_FRE(27)) ws_strip (
        .clk   (clk_27m),
        .rst_n (bus_reset_n),
        .rgb   ({ws_c0, ws_c1, ws_c2, ws_c3, ws_c4, ws_c5, ws_c6, ws_c7}),
        .dout  (ws2812_led)
    );
`else
    // DIETA 16/09: sin tira (decision de Albert; nadie la monta). El pin en reposo.
    assign ws2812_led = 1'b0;
`endif

    // ===== STANDALONE MERGE: USB host (BL616 FPGA Companion) — from MSXnano =====
    wire [127:0] keyboard;
`ifdef ENABLE_USB_KBD
    // F3 (_39): teclado por USB-A directo (usb_hid_host de nand2mario, la
    // version 2025 de snestang/tangcore con retry). Un host por puerto A;
    // el bitmap resultante se OR-ea con el del companion BL616 (que sigue
    // funcionando por su USB-C+hub): las dos fuentes conviven, como en
    // gbatang. Solo teclado en esta pieza; gamepads USB-A = pieza futura.
    wire        clk_usb12;
    wire        pll12_lock;
    pll_12 pll12_usb (
        .clkin  (ex_clk_27m),       // pad 50 MHz
        .clkout0(clk_usb12),        // 12.000 MHz (VCO 900, generada para GW5AT-60)
        .lock   (pll12_lock)
    );
    wire [1:0] usb1_typ, usb2_typ;
    wire [63:0] usb1_rep, usb2_rep;           // 28/09: ultimo informe HID de cada host (depuracion, puertos 20h-27h)
    wire [63:0] usb_pad_rep = (usb2_typ == 2'd3) ? usb2_rep : usb1_rep;
    wire       usb1_report, usb2_report;
    wire       usb1_conerr, usb2_conerr;
    // era V3: raton MSX sobre raton USB de PC (ver fpga/src/msx_mouse.v)
    wire [2:0] msx_mouse_phase;
    wire [7:0] usb1_mbtn, usb2_mbtn;
    wire signed [7:0] usb1_mdx, usb2_mdx, usb1_mdy, usb2_mdy;
    wire [7:0] usb1_mods, usb1_k1, usb1_k2, usb1_k3, usb1_k4;
    wire [7:0] usb2_mods, usb2_k1, usb2_k2, usb2_k3, usb2_k4;
    wire [11:0] usb1_game, usb2_game;       // game_snes de cada host (clk_usb12)
    usb_hid_host usb_host1 (
        .usbclk (clk_usb12), .usbrst_n (pll12_lock),
        .usb_dm (usb1_dn), .usb_dp (usb1_dp),
        .typ (usb1_typ), .report (usb1_report), .conerr (usb1_conerr),
        .key_modifiers (usb1_mods),
        .key1 (usb1_k1), .key2 (usb1_k2), .key3 (usb1_k3), .key4 (usb1_k4),
        .mouse_btn (usb1_mbtn), .mouse_dx (usb1_mdx), .mouse_dy (usb1_mdy),
        .game_snes (usb1_game), .game_l (), .game_r (), .game_u (), .game_d (),
        .game_a (), .game_b (), .game_x (), .game_y (), .game_sel (), .game_sta (),
        .game_lb (), .game_rb (),
        .dbg_hid_report (usb1_rep)
    );
    usb_hid_host usb_host2 (
        .usbclk (clk_usb12), .usbrst_n (pll12_lock),
        .usb_dm (usb2_dn), .usb_dp (usb2_dp),
        .typ (usb2_typ), .report (usb2_report), .conerr (usb2_conerr),
        .key_modifiers (usb2_mods),
        .key1 (usb2_k1), .key2 (usb2_k2), .key3 (usb2_k3), .key4 (usb2_k4),
        .mouse_btn (usb2_mbtn), .mouse_dx (usb2_mdx), .mouse_dy (usb2_mdy),
        .game_snes (usb2_game), .game_l (), .game_r (), .game_u (), .game_d (),
        .game_a (), .game_b (), .game_x (), .game_y (), .game_sel (), .game_sta (),
        .game_lb (), .game_rb (),
        .dbg_hid_report (usb2_rep)
    );

    // 16/09: mandos HID por USB-A -> puerto 1 del MSX. Solo cuenta el host que
    // tiene un mando (typ 3): al desenchufarlo typ vuelve a 0 y la palabra cae
    // a cero aunque game_* se quedara con la ultima pulsacion. Dos FF en
    // clk_54m para el cruce desde clk_usb12 (senal humana, cuasi-estatica).
    wire [11:0] usb_game_raw = ((usb1_typ == 2'd3) ? usb1_game : 12'd0) |
                               ((usb2_typ == 2'd3) ? usb2_game : 12'd0);
    reg  [11:0] usb_game_s0 = 12'd0, usb_game_s1 = 12'd0;
    always @(posedge clk_54m) begin
        usb_game_s0 <= usb_game_raw;
        usb_game_s1 <= usb_game_s0;
    end
    assign usb_joy_snes = usb_game_s1;

    // =======================================================================
    //  RATON MSX sobre raton USB — cruce de dominios e instancia
    //
    //  usb_hid_host entrega mouse_dx/dy en el dominio de 12 MHz y los BORRA
    //  justo despues del pulso `report`, asi que no se pueden muestrear desde
    //  54 MHz: para cuando el pulso cruzase el sincronizador ya valdrian cero.
    //  Se capturan en su propio dominio a un registro cuasi-estatico (estable
    //  hasta el siguiente informe, milisegundos despues) y se avisa con un
    //  toggle, que es el patron que ya usa el resto del proyecto para esto.
    // =======================================================================
    wire usb1_mouse_rep = usb1_report && (usb1_typ == 2'd2);
    wire usb2_mouse_rep = usb2_report && (usb2_typ == 2'd2);

    reg signed [7:0] mo_dx_q = 8'sd0, mo_dy_q = 8'sd0;
    reg        [7:0] mo_btn_q = 8'd0;
    reg              mo_tog = 1'b0;
    reg              mo_seen = 1'b0;

    always @(posedge clk_usb12) begin
        if (!pll12_lock) begin
            mo_tog <= 1'b0;
            mo_seen <= 1'b0;
        end
        else if (usb1_mouse_rep || usb2_mouse_rep) begin
            mo_dx_q  <= usb1_mouse_rep ? usb1_mdx  : usb2_mdx;
            mo_dy_q  <= usb1_mouse_rep ? usb1_mdy  : usb2_mdy;
            mo_btn_q <= usb1_mouse_rep ? usb1_mbtn : usb2_mbtn;
            mo_tog   <= ~mo_tog;
            mo_seen  <= 1'b1;      // una vez visto, el puerto 2 es del raton
        end
    end

    // 2FF al dominio de 54 MHz + deteccion de cambio
    reg [2:0] mo_tog_s = 3'b000;
    reg       mo_seen_s0 = 1'b0, mo_seen_s1 = 1'b0;
    always @(posedge clk_54m) begin
        mo_tog_s   <= {mo_tog_s[1:0], mo_tog};
        mo_seen_s0 <= mo_seen;
        mo_seen_s1 <= mo_seen_s0;
    end
    wire mo_rep_54 = mo_tog_s[2] ^ mo_tog_s[1];

    assign msx_mouse_present = mo_seen_s1;

    // Sensibilidad: el delta se divide por 2^MOUSE_SENS. Un raton USB moderno
    // tiene MUCHO mas DPI que uno de MSX, asi que sin dividir el puntero se va
    // volando. 2 (=/4) es el punto de partida; el resto de la division NO se
    // pierde (se guarda en el acumulador), asi que los movimientos lentos
    // siguen moviendo el puntero. ⚠️ Es el numero que habra que ajustar en
    // placa a ojo.
    localparam [2:0] MOUSE_SENS = 3'd2;

    msx_mouse u_msx_mouse (
        .clk       (clk_54m),
        .rst_n     (bus_reset_n),
        .rep_pulse (mo_rep_54),
        .dx        (mo_dx_q),
        .dy        (mo_dy_q),
        .btn       ({mo_btn_q[1], mo_btn_q[0]}),   // {derecho, izquierdo}
        .sens      (MOUSE_SENS),
        .strobe    (psgPB[5]),                     // pin 8 del PUERTO 2
        .data      (msx_mouse_data),
        .dbg_phase (msx_mouse_phase)
    );

    // Cuenta de informes del raton USB, para saber si el USB va o no va.
    reg [7:0] mo_rep_cnt = 8'd0;
    always @(posedge clk_54m) if (mo_rep_54) mo_rep_cnt <= mo_rep_cnt + 8'd1;

    // Y una cuenta de informes de CUALQUIER tipo (sin filtrar por typ): separa
    // "el USB no habla" de "el USB habla pero lo hemos clasificado mal".
    reg       any_tog = 1'b0;
    always @(posedge clk_usb12)
        if (usb1_report || usb2_report) any_tog <= ~any_tog;
    reg [2:0] any_tog_s = 3'b000;
    always @(posedge clk_54m) any_tog_s <= {any_tog_s[1:0], any_tog};
    reg [7:0] any_rep_cnt = 8'd0;
    always @(posedge clk_54m)
        if (any_tog_s[2] ^ any_tog_s[1]) any_rep_cnt <= any_rep_cnt + 8'd1;

`ifdef DIETA_V36H
    // DIETA 16/09: UN solo decodificador de teclado para los dos USB-A (antes
    // habia dos identicos, 430 LUT cada uno, y sus mapas se OR-eaban). Los dos
    // hosts viven en clk_usb12, asi que el mux es del mismo dominio: manda el
    // USB-A 1 si tiene teclado; si no, el 2. Dos teclados a la vez ya no suman
    // (nadie los tiene).
    wire        kb_from2 = (usb1_typ != 2'd1) && (usb2_typ == 2'd1);
    wire [1:0]  kb_typ   = kb_from2 ? usb2_typ    : usb1_typ;
    wire        kb_rep   = kb_from2 ? usb2_report : usb1_report;
    wire [7:0]  kb_mods  = kb_from2 ? usb2_mods   : usb1_mods;
    wire [7:0]  kb_k1    = kb_from2 ? usb2_k1     : usb1_k1;
    wire [7:0]  kb_k2    = kb_from2 ? usb2_k2     : usb1_k2;
    wire [7:0]  kb_k3    = kb_from2 ? usb2_k3     : usb1_k3;
    wire [7:0]  kb_k4    = kb_from2 ? usb2_k4     : usb1_k4;
    wire [127:0] kbd_usb1;
    wire [127:0] kbd_usb2 = 128'd0;
    usb_kbd_decode dec_usb1 (
        .clk12 (clk_usb12), .rst_n (pll12_lock),
        .typ (kb_typ), .report (kb_rep), .mods (kb_mods),
        .k1 (kb_k1), .k2 (kb_k2), .k3 (kb_k3), .k4 (kb_k4),
        .bitmap (kbd_usb1)
    );
`else
    // Un decodificador por USB-A y sus mapas OR-eados (lo de siempre, v3.6g).
    wire [127:0] kbd_usb1, kbd_usb2;
    usb_kbd_decode dec_usb1 (
        .clk12 (clk_usb12), .rst_n (pll12_lock),
        .typ (usb1_typ), .report (usb1_report), .mods (usb1_mods),
        .k1 (usb1_k1), .k2 (usb1_k2), .k3 (usb1_k3), .k4 (usb1_k4),
        .bitmap (kbd_usb1)
    );
    usb_kbd_decode dec_usb2 (
        .clk12 (clk_usb12), .rst_n (pll12_lock),
        .typ (usb2_typ), .report (usb2_report), .mods (usb2_mods),
        .k1 (usb2_k1), .k2 (usb2_k2), .k3 (usb2_k3), .k4 (usb2_k4),
        .bitmap (kbd_usb2)
    );
`endif
    // cruce 12M -> 27M: bits cuasi-estaticos (pulsaciones de ms), 2FF por bit
    reg [127:0] kbd_usb_s1 = 128'd0, kbd_usb_s2 = 128'd0;
    always @(posedge clk_27m) begin
        kbd_usb_s1 <= kbd_usb1 | kbd_usb2;
        kbd_usb_s2 <= kbd_usb_s1;
    end
    assign keyboard = kbd_usb_s2;
`else
    // Sin el companion no queda otra fuente: el teclado del MSX se apaga.
    assign keyboard = 128'd0;
    assign usb_joy_snes = 12'd0;    // sin host en el fabric no hay mando por USB-A
    wire [63:0] usb_pad_rep = 64'd0;
`endif
    // F1 (_73): el pad U15 (spi_irqn) se entrega a la UART del BL616 cuando el
    // WiFi onboard esta activo; el companion (ya sin SPI: jtagseln=0) pierde su
    // IRQ — teclado por soft-host USB-A, joysticks USB del companion inertes.
`ifdef ENABLE_WIFI
    assign spi_irqn = bl616_uart_tx_w;
`else
    assign spi_irqn = 1'b1;          // sin companion: en reposo (activo bajo)
`endif
    // _153: el TX del wifi_lite tambien sale por el PMOD0 hacia el ESP32-C6.
    // Se emite SIEMPRE (broadcast inofensivo); sin ENABLE_WIFI queda en idle.
`ifdef ENABLE_WIFI
    assign esp_tx_o = bl616_uart_tx_w;
`else
    assign esp_tx_o = 1'b1;               // idle UART
`endif
    // _156: estado de turbo hacia el C6 (turbo_eff = el que consume el FSM de
    // waits; cuasi-estatico, sin CDC que valga la pena)
`ifdef ENABLE_TURBO
    assign esp_turbo_o = turbo_eff;
`else
    assign esp_turbo_o = 1'b0;
`endif
    // ---- alias para el lanzador -----------------------------------------
    // El bus del VDP, el lector de SD y el teclado USB viven cada uno bajo su
    // `ifdef; el companion NO. Sin estos alias, apagar cualquiera de los tres
    // dejaria puertos colgando (que en Verilog es una x silenciosa, no un
    // error de compilacion).
    // ========================================================================
    // fpga_companion RETIRADO (25/08)
    // ------------------------------------------------------------------------
    // Aqui vivia el companion SPI del ESP32-S3: mcu_spi + hid + sysctrl +
    // launcher_svc + sdc_bridge. 3.325 LUT y 4.749 registros, de los cuales
    // 4.255 eran el buffer de sector del sdc_bridge -- 512 bytes que la
    // sintesis puso en BIESTABLES en vez de en BSRAM.
    //
    // Lo sustituye el iosys_bl616 de TangCore por UART (413 LUT, 191 registros
    // y 1 BSRAM), que ya pinta el menu del MCU en la tele y detecta el core.
    //
    // El TECLADO no se pierde: los USB-A van directos al fabric
    // (ENABLE_USB_KBD / usb_hid_host) y `keyboard` pasa a ser solo kbd_usb_s2.
    // Los JOYSTICKS si colgaban del `hid`, y por eso se reenganchan abajo a
    // hid1/hid2 del iosys: ahora los gamepads USB los lee el BL616.
    // ========================================================================

    // ========================================================================
    // ESTADO DEL CORE HACIA EL OSD (comando 14) + CONGELACION DEL MSX
    // ------------------------------------------------------------------------
    // POR QUE EXISTE: el MCU ESCRIBE core_config pero hasta ahora no podia LEER
    // nada del core. Sin camino de vuelta el OSD tendria que SUPONER el estado, y
    // en cuanto algo cambiase por otro sitio -- F11, el puerto $41 del MSX, la
    // pantalla de Ajustes de la BIOS -- la pantalla estaria mintiendo.
    //
    //   byte 0  {3'b0, kana, caps, ventilador, hay_SD, turbo}
    //   byte 1  {2'b0, tipo_SD[1:0], estado_SD[3:0]}
    //   V3.8 (el OSD nuevo solo ensena datos para el usuario; fuera el termometro sin calibrar y los contadores
    //   de depuracion del WiFi):
    //   byte 2  FPGA_VERSION (38h)          byte 3  FPGA_PATCH
    //   byte 4  {tipo_USB2[1:0], tipo_USB1[1:0], 1'b0, segundo_SCC, estereo, scanlines}
    //           (tipo: 0 nada, 1 teclado, 2 raton, 3 mando; los USB-A del fabric)
    //   byte 5  {5'b0, el_menu_lo_ha_dicho, Nextor_3, menu_en_ingles}  (OUT #4E del puente de la flash)
    //   byte 6-7  0
    // ========================================================================
    wire sd_hay = (sd_card_stat_w != 4'd0);
    // los tipos USB nacen en clk_usb12 y la info del menu en clk_54m: al dominio del iosys (clk_27m) con registros
    reg [3:0] st_usb_a = 4'd0, st_usb_b = 4'd0;
    reg [7:0] st_b4 = 8'd0, st_b5 = 8'd0;
    always @(posedge clk_27m) begin
        st_usb_a <= {usb2_typ, usb1_typ};
        st_usb_b <= st_usb_a;
        st_b4 <= {st_usb_b, 1'b0, config_enable_ghost_scc, config_enable_stereo, config_enable_scanlines};
        st_b5 <= {5'b0, fbr_info_ok, fbr_info};
    end
    assign iosys_status = {
        {3'b000, kana_on, caps_on, fan_en_ctrl, sd_hay, turbo_eff},
        {2'b00, sd_card_type_w, sd_card_stat_w},
        FPGA_VERSION, FPGA_PATCH,
        st_b4, st_b5,
        16'h0000
    };

    // El MCU enciende y apaga el overlay con el comando 8 (F12 desde el teclado),
    // asi que la congelacion se cuelga del MISMO hilo: no hace falta protocolo
    // nuevo. Sincronizado porque `overlay` nace en clk_27m y cpu_run se consume
    // en otro dominio; un glitch aqui partiria un ciclo del Z80 por la mitad.
    //
    // PARAR cpu_run (no resetear) es lo que hacia el lanzador viejo, y ESA parte
    // si quedo validada en placa: la maquina se paraba y volvia. El refresco de
    // la SDRAM no sufre -- es autonomo justo cuando el Z80 no emite RFSH.
    reg iosys_frz_0 = 1'b0;
    always @(posedge clk_54m) begin
        iosys_frz_0 <= iosys_ovl_on;
        iosys_frz   <= iosys_frz_0;
    end

`ifdef ENABLE_TURBOR_ID
    // ---- S1990: que la maquina se identifique como turboR -------------------
    // Solo los registros y el temporizador; no hay R800. El bit de modo de CPU
    // va atado al turbo en los dos sentidos (ver la cabecera del modulo).
    reg turbo_eff_27 = 1'b0, turbo_eff_27a = 1'b0;
    always @(posedge clk_27m) begin
        turbo_eff_27a <= turbo_eff;      // cuasi-estatico: 2FF basta
        turbo_eff_27  <= turbo_eff_27a;
    end

    msx_s1990 #(.CLK_HZ(27_000_000)) u_s1990 (
        .clk(clk_27m), .reset_n(bus_reset_n),
        .iorq_n(bus_iorq_n), .rd_n(bus_rd_n), .wr_n(bus_wr_n), .m1_n(bus_m1_n),
        .addr(bus_addr[7:0]), .din(cpu_dout),
        .dout(s1990_dout), .req(s1990_req),
        .pause_sw(1'b0),                 // la Console no tiene boton PAUSE
        .rom_mode(),
        .turbo_on(turbo_eff_27),
        .turbo_set(s1990_turbo_set), .turbo_val(s1990_turbo_val)
    );
`else
    assign s1990_dout = 8'hFF;
    assign s1990_req  = 1'b0;
    assign s1990_turbo_set = 1'b0;
    assign s1990_turbo_val = 1'b0;
`endif

    usb_keyboard_msx usb_keyboard_msx
    (
        .CLK (clk_27m),
        .RESET (~bus_reset_n),

        .keyboard (keyboard),
        .A (keyboard_addr),
        .DO (keyboard_data),
        .FN (function_keys)
    );

    // ---- cpu_din: el mux de lectura de la CPU, POR GRUPOS (V3.7.4, 29/09/2026) ----
    // Era una sola cadena de ~48 ternarios (un mux en serie por fuente) y cpu_din
    // es el final de caminos de clk_54m. Ahora las fuentes van en 7 grupos que se
    // resuelven EN PARALELO (cada uno con su acierto y su valor) y luego los
    // grupos entre si, en orden: profundidad = grupo mas largo + numero de grupos
    // (~15) en vez del total.
    // La PRIORIDAD es exactamente la de antes: cada grupo es un tramo seguido de
    // la lista original, en su orden, y dentro se conserva el orden, asi que gana
    // la primera condicion cierta, como antes. No se supone que las decodificaciones
    // sean excluyentes. Solo se juntan condiciones VECINAS que dan el mismo valor y
    // se quitan las dos ultimas (slot0/slotx), que daban 8'hFF = el defecto.
    // Demostrado equivalente a la cadena vieja con yosys (miter + SAT) con los
    // `define de esta build y con DISABLE_BOOT_MENU. Esta al final del modulo para
    // que todo lo que lee este declarado antes (la cadena vieja leia senales
    // declaradas miles de lineas mas abajo).
    // Idea de MSXHeroTN (terracide303, commit e48a96f).
    // diagnostico: version/parche, raton, USB, informe del mando y DDR3
    wire g1_hit = (verpat_req_r == 1) | (mdbg_req_r == 1) | (udbg_req_r == 1) | (hidrep_req_r == 1)
                | (ddrc_req_r == 1) | (ddrb_req_r == 1) | (ddra_req_r == 1);
    wire [7:0] g1_val =
                ( verpat_req_r == 1 ) ? verpat_data :
                ( mdbg_req_r == 1 ) ? mouse_dbg :
                ( udbg_req_r == 1 ) ? usb_dbg :
                ( hidrep_req_r == 1 ) ? usb_pad_rep[{bus_addr[2:0], 3'b000} +: 8] :
                ( ddrc_req_r == 1 ) ? vddr_dbg_s2[23:16] :
                ( ddrb_req_r == 1 ) ? vddr_dbg_s2[15:8] :
                ( ddra_req_r == 1 ) ? vddr_dbg_s2[7:0] :
                8'hFF;
    // PSG (el reg. 15 SE RELEE: ver psgPB), PSG2, PPI B y VDP
    wire g2_hit = (psg_req_r == 1)
                `ifdef ENABLE_SOUND
                | (psg2_req_r == 1)
                `endif
                | (ppi_portb_req_r == 1)
                `ifdef ENABLE_V9958
                | (vdp_csr_n == 0)
                `endif
                ;
    wire [7:0] g2_val =
                // 14/09: el reg. 15 TIENE que releerse (psgPB = lo ultimo escrito); con FFh la
                // interrupcion de la BIOS conmutaba el pin 8 del puerto 2 cada frame (raton MSX).
                ( psg_req_r == 1 ) ? ((psg_addr_latch == 4'd14) ? psg_joy_data :
                                      (psg_addr_latch == 4'd15) ? psgPB : 8'hFF) :
                `ifdef ENABLE_SOUND
                ( psg2_req_r == 1 ) ? psg2_dout :
                `endif
                ( ppi_portb_req_r == 1 ) ? keyboard_data :
                `ifdef ENABLE_V9958
                ( vdp_csr_n == 0 ) ? vdp_dout :
                `endif
                8'hFF;
    // memoria: mapper, registros de slot expandido y BIOS/sub-ROM
    wire g3_hit = 1'b0
                `ifdef ENABLE_MAPPER
                | (mapper_read == 1)
                `endif
                `ifdef ENABLE_BIOS
                | (exp_slot0_req_r == 1) | (exp_slotx_req_r == 1) | (bios_req == 1) | (subrom_logo_req == 1)
                `endif
                ;
    wire [7:0] g3_val =
                `ifdef ENABLE_MAPPER
                ( mapper_read == 1 ) ? ram_dout :
                `endif
                `ifdef ENABLE_BIOS
                ( exp_slot0_req_r == 1 ) ? ~exp_slot0 :
                ( exp_slotx_req_r == 1 ) ? ~exp_slotx :
                ( bios_req == 1 ) ? ram_dout :
`ifdef DISABLE_BOOT_MENU
                // _127D: SIN MENU — se enmascara la firma "AB" del menu (slot expandido,
                // bytes 0x4000/0x4001): el slot-scan de la BIOS no ve cartucho y el MSX
                // arranca DIRECTO. Build de prueba, no de uso diario.
                ( subrom_logo_req == 1 ) ? ((bus_addr[14:1] == 14'h2000) ? 8'h00 : ram_dout) :
`else
                ( subrom_logo_req == 1 ) ? ram_dout :
`endif
                `endif
                8'hFF;
    // SD, SRAM, megaROM/megaRAM, Game Master 2 y SCC
    wire g4_hit = 1'b0
                `ifdef ENABLE_SDCARD
                | (sd_busreq_w == 1) | (sram_busreq_w == 1) | (megarom_req == 1)
                `endif
                `ifdef ENABLE_SOUND
                | (megaram_req == 1) | (gm2_mem_req == 1) | (scc_rd_r == 1) | (scc2x_rd_r == 1)
                `endif
                ;
    wire [7:0] g4_val =
                `ifdef ENABLE_SDCARD
                ( sd_busreq_w == 1 ) ? sd_cd_w :
                ( sram_busreq_w == 1 ) ? sram_cd_w :
                ( megarom_req == 1 ) ? ram_dout :
                `endif
                `ifdef ENABLE_SOUND
                ( megaram_req == 1 || gm2_mem_req == 1 ) ? ram_dout :   // V3.5f: GM2 en el slot 1
                ( scc_rd_r == 1 ) ? scc_dout :
                ( scc2x_rd_r == 1 ) ? scc2x_dout :
                `endif
                8'hFF;
    // chips de sonido con lectura: Y8950, OPL4 (FM y PCM/stub) y diagnostico de la DDR3 de ondas
    wire g5_hit = 1'b0
                `ifdef ENABLE_SOUND
                `ifdef ENABLE_Y8950
                | (y8950_rd_r == 1)
                `endif
                `ifdef ENABLE_OPL4FM
                | (opl4fm_rd_w == 1)
                `ifdef ENABLE_OPL4_WAVE
                | (opl4pcm_rd_w == 1)
                `else
                | (opl4wave_rd_w == 1)
                `endif
                `endif
                `ifdef ENABLE_WAVE_DDR3
                | (wdbg_rd34_w == 1) | (wdbg_rd35_w == 1) | (wdbg_rd36_w == 1) | (wdbg_rd37_w == 1)
                `endif
                `endif
                ;
    wire [7:0] g5_val =
                `ifdef ENABLE_SOUND
                `ifdef ENABLE_Y8950
                ( y8950_rd_r == 1 ) ? y8950_dout :       // C0/C1: status (IRQ/timer) del MSX-Audio
                `endif
                `ifdef ENABLE_OPL4FM
                ( opl4fm_rd_w == 1 ) ? opl4fm_dout :     // C4-C7: status/shadow del OPL3
                `ifdef ENABLE_OPL4_WAVE
                ( opl4pcm_rd_w == 1 ) ? opl4pcm_dout :   // 7E/7F: motor PCM real (_89)
                `else
                ( opl4wave_rd_w == 1 ) ? opl4wave_dout : // 7F: stub wave (device ID)
                `endif
                `endif
                `ifdef ENABLE_WAVE_DDR3
                ( wdbg_rd34_w == 1 ) ? wdbg_diag_ddr3 :  // 34h: diag DDR3 (_95)
                ( wdbg_rd35_w == 1 ) ? wdbg_diag_eng :   // 35h: diag motor (_95)
                ( wdbg_rd36_w == 1 ) ? wdbg_status :     // 36h: {err,ret,done,act,busy,rdy}
                ( wdbg_rd37_w == 1 ) ? wdbg_rdata :      // 37h: byte DDR3 prefetchado
                `endif
                `endif
                8'hFF;
    // configuracion (Panasonic, config, switched I/O), 2a mitad del menu y kanji
    wire g6_hit = 1'b0
                `ifdef ENABLE_CONFIG
                | (config_req == 1 && pana_sel == 1) | (config_req == 1 && config_ok == 1)
                | (config_req == 1 && config_ok == 0)
                `endif
                | (menu2_req == 1) | (kanji_data_req_r == 1);
    wire [7:0] g6_val =
                `ifdef ENABLE_CONFIG
                ( config_req == 1 && pana_sel == 1 ) ? pana_dout :
                ( config_req == 1 && config_ok == 1 ) ? config_dout :
                ( config_req == 1 && fbr_sel == 1 ) ? fbr_dout :     // V3.8: puente de la flash (ID 4Dh)
                ( config_req == 1 && config_ok == 0 ) ? swio_dout :
                `endif
                ( menu2_req == 1 || kanji_data_req_r == 1 ) ? ram_dout :
                8'hFF;
    // WiFi (ROM UNAPI, F2, UART), logo, S1990, RTC y PPI C/A
    wire g7_hit = 1'b0
                `ifdef ENABLE_WIFI
                | (wifi_req == 1) | (f2_req_r == 1) | (uart_req == 1)
                `endif
                | (logo_req == 1)
                `ifdef ENABLE_TURBOR_ID
                | (s1990_req == 1)
                `endif
                | (rtc_req_r == 1) | (ppi_portc_req_r == 1) | (ppi_req_r == 1);
    wire [7:0] g7_val =
                `ifdef ENABLE_WIFI
                ( wifi_req == 1 ) ? ram_dout :
                ( f2_req_r == 1 ) ? f2_port :
                ( uart_req == 1 ) ? uart_dout :
                `endif
                ( logo_req == 1 ) ? ram_dout :
                `ifdef ENABLE_TURBOR_ID
                ( s1990_req == 1 ) ? s1990_dout :        // E4h-E7h: S1990 del turboR
                `endif
                ( rtc_req_r == 1 ) ? rtc_dout :
                ( ppi_portc_req_r == 1 ) ? ppi_port_c :  // AAh: releer el latch del puerto C
                ( ppi_req_r == 1 ) ? ppi_port_a :
                8'hFF;
    always @ (posedge clk_54m) begin
        cpu_din <= g1_hit ? g1_val :
                   g2_hit ? g2_val :
                   g3_hit ? g3_val :
                   g4_hit ? g4_val :
                   g5_hit ? g5_val :
                   g6_hit ? g6_val :
                   g7_hit ? g7_val :
                   8'hFF;   // STANDALONE: was bus_data (external MSX board). No bus -> FF.
    end

endmodule