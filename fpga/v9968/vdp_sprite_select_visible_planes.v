//
//	vdp_sprite_select_visible_planes.v
//	Select visible sprite planes for Timing Control Sprite
//
//	Copyright (C) 2025 Takayuki Hara
//
//	本ソフトウェアおよび本ソフトウェアに基づいて作成された派生物は、以下の条件を
//	満たす場合に限り、再頒布および使用が許可されます。
//
//	1.ソースコード形式で再頒布する場合、上記の著作権表示、本条件一覧、および下記
//	  免責条項をそのままの形で保持すること。
//	2.バイナリ形式で再頒布する場合、頒布物に付属のドキュメント等の資料に、上記の
//	  著作権表示、本条件一覧、および下記免責条項を含めること。
//	3.書面による事前の許可なしに、本ソフトウェアを販売、および商業的な製品や活動
//	  に使用しないこと。
//
//	本ソフトウェアは、著作権者によって「現状のまま」提供されています。著作権者は、
//	特定目的への適合性の保証、商品性の保証、またそれに限定されない、いかなる明示
//	的もしくは暗黙な保証責任も負いません。著作権者は、事由のいかんを問わず、損害
//	発生の原因いかんを問わず、かつ責任の根拠が契約であるか厳格責任であるか（過失
//	その他の）不法行為であるかを問わず、仮にそのような損害が発生する可能性を知ら
//	されていたとしても、本ソフトウェアの使用によって発生した（代替品または代用サ
//	ービスの調達、使用の喪失、データの喪失、利益の喪失、業務の中断も含め、またそ
//	れに限定されない）直接損害、間接損害、偶発的な損害、特別損害、懲罰的損害、ま
//	たは結果損害について、一切責任を負わないものとします。
//
//	Note that above Japanese version license is the formal document.
//	The following translation is only for reference.
//
//	Redistribution and use of this software or any derivative works,
//	are permitted provided that the following conditions are met:
//
//	1. Redistributions of source code must retain the above copyright
//	   notice, this list of conditions and the following disclaimer.
//	2. Redistributions in binary form must reproduce the above
//	   copyright notice, this list of conditions and the following
//	   disclaimer in the documentation and/or other materials
//	   provided with the distribution.
//	3. Redistributions may not be sold, nor may they be used in a
//	   commercial product or activity without specific prior written
//	   permission.
//
//	THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
//	"AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
//	LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
//	FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE
//	COPYRIGHT OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT,
//	INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING,
//	BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
//	LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
//	CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
//	LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN
//	ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
//	POSSIBILITY OF SUCH DAMAGE.
//
//-----------------------------------------------------------------------------

module vdp_sprite_select_visible_planes (
	input				reset_n,
	input				clk,					//	42.95454MHz

	input		[13:0]	screen_pos_x,
	input		[8:0]	screen_pos_y,
	input		[7:0]	pixel_pos_y,
	input				screen_v_active,
	input				screen_h_active,

	output		[17:0]	vram_address,
	output				vram_valid,
	input		[31:0]	vram_rdata,
	input				vram_interleave,

	output				selected_en,
	output		[5:0]	selected_plane_num,
	output		[31:0]	selected_attribute,

	output		[4:0]	selected_count,
	output		[8:0]	selected_pixel_pos_y,	//	MSXimus (HRA! c71bc9d): la Y latcheada de la linea
	output				start_info_collect,

	output				sprite_overmap,
	output		[4:0]	sprite_overmap_id,
	input				clear_sprite_collision,

	input				sprite_mode2,
	input				reg_display_on,
	input				reg_sprite_disable,
	input				reg_sprite_magify,
	input				reg_sprite_16x16,
	input		[17:7]	reg_sprite_attribute_table_base,
	input				reg_sprite_nonR23_mode,
	input				reg_sprite_mode3,
	input				reg_sprite16_mode,
	input				reg_sprite_priority_shuffle
);
	//	Phase
	wire		[9:0]	w_screen_pos_x;
	wire		[2:0]	w_phase;
	wire		[3:0]	w_sub_phase;
	wire		[8:0]	w_pixel_pos_y;
	wire				w_y_out_of_ring;
	wire		[9:0]	w_offset_y3;
	reg			[8:0]	ff_pixel_pos_y;
	reg			[5:0]	ff_plane_count;
	reg			[5:0]	ff_current_plane_num;		//	Plane#0...#63
	reg			[5:0]	ff_current_plane_num_start;	//	Plane#0...#63
	reg					ff_vram_valid;
	reg			[4:0]	ff_selected_count;			//	表示するスプライトのカウント 0～16
	reg					ff_select_finish;
	reg			[5:0]	ff_selected_plane_num1;		//	Plane#0...#63
	reg			[5:0]	ff_selected_plane_num2;		//	Plane#0...#63
	wire		[5:0]	w_selected_plane_num;
	reg					ff_selected_en1;
	reg					ff_selected_en2;
	reg			[31:0]	ff_attribute1;
	reg			[31:0]	ff_attribute2;
	wire		[31:0]	w_attribute;
	wire		[9:0]	w_y;
	wire		[7:0]	w_mgy;
	wire		[9:0]	w_offset_y;
	wire		[7:0]	w_attribute_y;
	wire		[7:3]	w_invisible12;
	wire				w_invisible3;
	wire				w_invisible;
	wire				w_selected_full;
	wire				w_count_full;				//	_187b: lleno REAL solo-por-cuenta
	wire				w_scan_exhaust;				//	_187b/c: no emitir mas fetches de plano
	wire				w_line_in_window;			//	_187c: linea DENTRO de la ventana de display
	reg					ff_att1_fresh;				//	_187b: attribute1 = fetch REAL de este plano
	reg					ff_att2_fresh;				//	_187b: attribute2 = fetch REAL de este plano
	wire		[9:0]	w_finish_line;
	wire		[17:0]	w_sprite_mode1_attribute;
	wire		[17:0]	w_sprite_mode2_attribute;
	wire		[17:0]	w_sprite_mode2_attribute_i;
	wire		[17:0]	w_sprite_mode3_attribute;
	reg					ff_sprite_overmap;
	reg			[4:0]	ff_sprite_overmap_id;

	// --------------------------------------------------------------------
	//	Phase
	// --------------------------------------------------------------------
	assign w_sprite_mode1_attribute		= { reg_sprite_attribute_table_base[17:7],        ff_current_plane_num[4:0], 2'd0 };
	assign w_sprite_mode2_attribute		= { reg_sprite_attribute_table_base[17:9], 2'b00, ff_current_plane_num[4:0], 2'd0 };
	assign w_sprite_mode2_attribute_i	= { reg_sprite_attribute_table_base[17:9], 2'b00, ff_current_plane_num[4:1], 1'b0, 2'd1 };
	assign w_sprite_mode3_attribute		= { reg_sprite_attribute_table_base[17:9], (reg_sprite_attribute_table_base[8:7] & ff_current_plane_num[5:4]), ff_current_plane_num[3:0], 3'd0 };

	assign w_screen_pos_x			= screen_pos_x[13:4];
	assign w_phase					= w_screen_pos_x[2:0];
	assign w_sub_phase				= screen_pos_x[3:0];
	assign vram_address				= ff_vram_valid ? 
										(reg_sprite_mode3               ? w_sprite_mode3_attribute  :
										(w_phase[2] && vram_interleave) ? w_sprite_mode2_attribute_i:
										(    sprite_mode2               ? w_sprite_mode2_attribute  : w_sprite_mode1_attribute)) :18'd0;
	assign w_selected_full			= ff_select_finish | (
										 reg_sprite_mode3                       ? ff_selected_count[4]:
										//	S16 in mode 1/2: the 33rd attribute read wraps to the first plane, so never select it.
										 reg_sprite16_mode                      ? (ff_selected_count[4] | ff_plane_count[5]):
										     sprite_mode2                       ? (ff_selected_count[4] | ff_selected_count[3] | ff_plane_count[5]): 
										                                          (ff_selected_count[4] | ff_selected_count[3] | ff_selected_count[2] | ff_plane_count[5]) );
	//	_187b: el "lleno" SOLO por cuenta de seleccionados (sin terminador y sin
	//	agotamiento del barrido) — es la unica condicion que en el chip real
	//	precede a un 5S/9S: 4/8 sprites YA elegidos en la linea.
	assign w_count_full				= (reg_sprite_mode3 || reg_sprite16_mode) ? ff_selected_count[4]:
										     sprite_mode2                       ? (ff_selected_count[4] | ff_selected_count[3]):
										                                          (ff_selected_count[4] | ff_selected_count[3] | ff_selected_count[2]);
	//	_187b/_187c: fin del barrido por agotamiento de planos (32 en modos
	//	1/2; los modos 3/16 agotan la linea entera por horario). _187c: se
	//	evalua en el INSTANTE DE EMISION con la cuenta pre-incremento — si el
	//	siguiente fetch seria el "plano 32", se bloquea YA. Antes el corte
	//	llegaba un slot tarde y ese slot 33 releia el plano 0 con la
	//	direccion dando la vuelta (fetch FRESCO y visible => fantasma con
	//	num=0: el S#0=c0 de las radiografias, sentenciado por el chivato de
	//	tb_spcold: plane=32, attr=el del plano 0). Con shuffle el numero
	//	salta +19/+37 y no sirve de indice: alli corta la cuenta de slots.
	assign w_scan_exhaust			= (reg_sprite_mode3 || reg_sprite16_mode) ? 1'b0 :
									  reg_sprite_priority_shuffle             ? ff_plane_count[5] :
									  ( ff_current_plane_num[5] | ( ff_current_plane_num[4:0] == 5'd31 ) | ff_plane_count[5] );
	//	_187c LA PUERTA GRANDE (sentenciada por el chivato: disparo en
	//	posy=220 con 30 sprites aparcados en Y=220 "visibles"): este escaner
	//	corre TAMBIEN en las lineas del borde (fuera de las 192/212 de
	//	display), donde los sprites APARCADOS fuera de pantalla (Y>=192 —
	//	LA convencion de toda la era TMS para ocultar sprites) dan offset 0-7
	//	y se vuelven "visibles" => cupo lleno + 5S/9S FANTASMA cada frame.
	//	En el chip real el escaneo solo existe en las lineas visibles. El
	//	evento 5S queda confinado a la ventana vertical real del display
	//	(192 en modo 1; 212 en modos 2/3), medida en coordenadas de PANTALLA
	//	(screen_pos_y, sin R#23: el borde es borde aunque el scroll gire la
	//	Y ajustada; en signed las lineas negativas quedan fuera solas por la
	//	comparacion sin signo). La SELECCION no se toca: en las lineas de
	//	borde no se renderiza nada y asi no hay riesgo de regresion.
	assign w_line_in_window			= ( screen_pos_y < ((reg_sprite_mode3 || sprite_mode2) ? 9'd212 : 9'd192) );
	assign w_finish_line			= (reg_sprite_mode3 || sprite_mode2) ? 10'd216: 10'd208;

	// --------------------------------------------------------------------
	//	Read VRAM request for sprite attribute table
	// --------------------------------------------------------------------
	always @( posedge clk ) begin
		if( !reset_n ) begin
			ff_current_plane_num_start <= 6'd0;
		end
		else if( !reg_sprite_priority_shuffle ) begin
			//	シャッフルしないモード
			ff_current_plane_num_start <= 6'd0;
		end
		else begin
			//	シャッフルするモード
			if( screen_pos_y == 9'h1FF ) begin
				if( screen_pos_x == 14'h3FFF ) begin
					if( vram_interleave ) begin
						ff_current_plane_num_start[5:1]	<= ff_current_plane_num_start[5:1] + 5'd9;
						ff_current_plane_num_start[0]	<= 1'b0;
					end
					else begin
						ff_current_plane_num_start <= ff_current_plane_num_start + 6'd17;
					end
				end
			end
		end
	end

	// --------------------------------------------------------------------
	//	VRAM Read Timing Generator
	// --------------------------------------------------------------------
	always @( posedge clk ) begin
		if( !reset_n ) begin
			ff_plane_count			<= 6'd0;
			ff_current_plane_num	<= 6'd0;
			ff_vram_valid			<= 1'b0;
		end
		else if( !screen_v_active || !screen_h_active || !reg_display_on || w_screen_pos_x[9]  ) begin
			ff_vram_valid			<= 1'b0;
		end
		else if( w_phase == 3'd2 && w_sub_phase == 4'd0 ) begin
			if( screen_pos_x[13:7] == 7'd0 ) begin
				ff_plane_count			<= 6'd0;
				ff_current_plane_num	<= reg_sprite_priority_shuffle ? ff_current_plane_num_start: 6'd0;
				ff_vram_valid			<= 1'b1;
			end
			else begin
				ff_plane_count			<= ff_plane_count + 6'd1;
				if( vram_interleave ) begin
					ff_current_plane_num	<= ff_current_plane_num + (reg_sprite_priority_shuffle ? 6'd37: 6'd1 );
				end
				else begin
					ff_current_plane_num	<= ff_current_plane_num + (reg_sprite_priority_shuffle ? 6'd19: 6'd1 );
				end
				//	_187b: el barrido de atributos SIGUE tras llenarse el cupo de
				//	seleccionados — como el silicio, que continua leyendo las Y
				//	para encontrar (o no) al 5º/9º REAL. Parar el fetch al llenar
				//	dejaba el atributo RANCIO del ultimo elegido y el 5S se
				//	decidia sobre el: 4 sprites visibles y NADA mas ya disparaba
				//	un 5S fantasma (el S#0=c4 de las radiografias de Fleet). El
				//	coste VRAM esta acotado: las lineas RALAS ya barren los 32
				//	planos siempre — este es el mismo peor caso.
				ff_vram_valid			<= ~( ff_select_finish | w_scan_exhaust );
			end
		end
		else if( w_phase == 3'd4 && w_sub_phase == 4'd0 ) begin
			ff_plane_count			<= ff_plane_count + 6'd1;
			if( vram_interleave ) begin
				ff_current_plane_num	<= ff_current_plane_num + 6'd1;
			end
			else begin
				ff_current_plane_num	<= ff_current_plane_num + (reg_sprite_priority_shuffle ? 6'd19: 6'd1 );
			end
			ff_vram_valid			<= ~( ff_select_finish | w_scan_exhaust );
		end
		else begin
			ff_vram_valid		<= 1'b0;
		end
	end

	assign vram_valid	= ff_vram_valid & ~reg_sprite_disable;

	// --------------------------------------------------------------------
	//	Receive value of attribute table
	// --------------------------------------------------------------------
	always @( posedge clk ) begin
		if( !reset_n ) begin
			ff_attribute1	<= 32'd0;
			ff_attribute2	<= 32'd0;
		end
		else if( !screen_v_active || !screen_h_active || !reg_display_on ) begin
			//	hold
		end
		else if( w_sub_phase == 4'd15 ) begin
			if( vram_interleave ) begin
				//	Sprite mode2 on Graphic6/7
				if( w_phase == 3'd2 ) begin
					//	vram_rdata = { Pattern1, Y1, Pattern0, Y0 };
					ff_attribute1		<= vram_rdata;
				end
				else if( w_phase == 3'd3 ) begin
					ff_attribute1[7:0]	<= w_attribute_y;
				end
				else if( w_phase == 3'd4 ) begin
					//	vram_rdata = { attribute+3 for plane 1, X1, attribute+3 for plane 0, X0 };
					ff_attribute1		<= { vram_rdata[15: 8], ff_attribute1[15: 8], vram_rdata[ 7: 0], ff_attribute1[ 7: 0] };
					ff_attribute2		<= { vram_rdata[31:24], ff_attribute1[31:24], vram_rdata[23:16], ff_attribute1[23:16] };
				end
				else if( w_phase == 3'd5 ) begin
					ff_attribute2[7:0]	<= w_attribute_y;
				end
			end
			else begin
				if( w_phase == 3'd2 ) begin
					ff_attribute1		<= vram_rdata;
				end
				else if( w_phase == 3'd3 ) begin
					ff_attribute1[7:0]	<= w_attribute_y;
				end
				else if( w_phase == 3'd4 ) begin
					ff_attribute2		<= vram_rdata;
				end
				else if( w_phase == 3'd5 ) begin
					ff_attribute2[7:0]	<= w_attribute_y;
				end
			end
		end
	end

	// --------------------------------------------------------------------
	//	Check visible plane ( phase #3, #5 )
	//		Phase#3 ( w_phase[1]): ff_attribute1
	//		Phase#5 (!w_phase[1]): ff_attribute2
	// --------------------------------------------------------------------
	assign w_attribute		= w_phase[1] ? ff_attribute1: ff_attribute2;
	assign w_y				= reg_sprite_mode3 ? w_attribute[9:0] : { 2'd0, w_attribute[7:0] };
	assign w_mgy			= w_attribute[23:16];

	//	MSXimus (HRA! c71bc9d, v0.98, 10/11/2026): R#23 se aplica al momento, asi que si la CPU lo reescribe a mitad del
	//	barrido de planos, unos planos se comparaban con una linea y otros con la siguiente (la portada de Dragon Quest II
	//	veia 10 planos: 9S falso). La Y de la linea se latchea al empezarla (screen_pos_x = 3FFF, cuando el SSG ya ha puesto
	//	la nueva) y la usan la seleccion, el 5S, la fila del patron y la Y de la colision (selected_pixel_pos_y).
	always @( posedge clk ) begin
		if( !reset_n ) begin
			ff_pixel_pos_y <= 9'd0;
		end
		else if( screen_pos_x == 14'h3FFF ) begin
			ff_pixel_pos_y <= reg_sprite_nonR23_mode ? screen_pos_y : { 1'b0, pixel_pos_y };
		end
	end

	assign w_pixel_pos_y			= ff_pixel_pos_y;
	assign selected_pixel_pos_y	= ff_pixel_pos_y;
	assign w_offset_y		= { w_pixel_pos_y[8], w_pixel_pos_y } - w_y;
	assign w_attribute_y	= reg_sprite_mode3 ? w_offset_y[7:0]: ( reg_sprite_magify ? { 3'd0, w_offset_y[4:1] }: { 3'd0, w_offset_y[3:0] } );

	assign w_invisible12	= (!reg_sprite_16x16 && !reg_sprite_magify) ?   w_offset_y[7:3]        : 
	                  		  (!reg_sprite_16x16 || !reg_sprite_magify) ? { w_offset_y[7:4], 1'd0 }: { w_offset_y[7:5], 2'd0 };
	//	SVNS=0: sprites follow the 256-line background ring, so the offset wraps at 256 like SP1/2.
	//	Only Y = -256...255 is on the ring; Y = 256...767 is never displayed.
	assign w_y_out_of_ring	= !reg_sprite_nonR23_mode && (w_y[9] != w_y[8]);
	assign w_offset_y3		= reg_sprite_nonR23_mode ? w_offset_y : { 2'd0, w_offset_y[7:0] };
	assign w_invisible3		= w_y_out_of_ring ||
							  ((w_mgy == 8'd0) ? (w_offset_y3[9:8] != 2'd0): ( { 2'd0, w_mgy } <= w_offset_y3 ));
	assign w_invisible		= reg_sprite_mode3 ? w_invisible3: (w_invisible12 != 5'd0);

	always @( posedge clk ) begin
		if( !reset_n ) begin
			ff_selected_count	<= 5'd0;
			ff_select_finish	<= 1'b0;
			ff_selected_en1		<= 1'b0;
			ff_selected_en2		<= 1'b0;
		end
		else if( screen_pos_x == 14'h3FFF || reg_sprite_disable ) begin
			ff_selected_count	<= 5'd0;
			ff_select_finish	<= 1'b0;
			ff_selected_en1		<= 1'b0;
			ff_selected_en2		<= 1'b0;
		end
		else if( !screen_v_active || !screen_h_active || !reg_display_on ) begin
			//	hold
		end
		else if( w_phase == 3'd3 ) begin
			if( w_sub_phase == 4'd7 ) begin
				if( w_y == w_finish_line && !reg_sprite_priority_shuffle ) begin
					ff_select_finish		<= 1'b1;
					ff_selected_en1			<= 1'b0;
				end
				else if( !w_invisible && !w_selected_full ) begin
					ff_selected_en1			<= 1'b1;
					ff_selected_plane_num1	<= ff_current_plane_num;
				end
			end
			else if( w_sub_phase == 4'd15 ) begin
				if( ff_selected_en1 ) begin
					ff_selected_count		<= ff_selected_count + 5'd1;
				end
			end
		end
		else if( w_phase == 3'd5 ) begin
			if( w_sub_phase == 4'd7 ) begin
				if( w_y == w_finish_line && !reg_sprite_priority_shuffle ) begin
					ff_select_finish		<= 1'b1;
					ff_selected_en2			<= 1'b0;
				end
				else if( !w_invisible && !w_selected_full ) begin
					ff_selected_en2			<= 1'b1;
					ff_selected_plane_num2	<= ff_current_plane_num;
				end
			end
			else if( w_sub_phase == 4'd15 ) begin
				if( ff_selected_en2 ) begin
					ff_selected_count	<= ff_selected_count + 5'd1;
				end
			end
		end
		else if( w_phase == 3'd7 ) begin
			if( w_sub_phase == 4'd15 ) begin
				ff_selected_en1		<= 1'b0;
				ff_selected_en2		<= 1'b0;
			end
		end
	end

	//	_187b: frescura de los atributos — captura si el fetch de ESTE plano se
	//	emitio de verdad (ff_vram_valid es un pulso en sub1 de las fases 2/4).
	//	Sin esto, el chequeo del 5S corria tambien sobre atributos RANCIOS
	//	(slots posteriores al agotamiento del barrido) y disparaba fantasmas
	//	con el numero dando la vuelta (el S#0=c0 de las radiografias de Fleet).
	always @( posedge clk ) begin
		if( !reset_n ) begin
			ff_att1_fresh	<= 1'b0;
			ff_att2_fresh	<= 1'b0;
		end
		else if( w_phase == 3'd2 && w_sub_phase == 4'd1 ) begin
			ff_att1_fresh	<= ff_vram_valid;
		end
		else if( w_phase == 3'd4 && w_sub_phase == 4'd1 ) begin
			ff_att2_fresh	<= ff_vram_valid;
		end
	end

	always @( posedge clk ) begin
		if( !reset_n ) begin
			ff_sprite_overmap		<= 1'b0;
			ff_sprite_overmap_id	<= 5'd0;
		end
		else if( ff_sprite_overmap ) begin
			if( clear_sprite_collision ) begin
				//	Clear overmap flag when Read S#0
				ff_sprite_overmap	<= 1'b0;
			end
			else begin
				//	hold
			end
		end
		else if( !screen_v_active || !screen_h_active || !reg_display_on ) begin
			//	hold
		end
		else if( w_phase == 3'd3 || w_phase == 3'd5 ) begin
			if( w_sub_phase == 4'd7 ) begin
				//	_187/_187b (la espinita de Fleet/DQ2, 05/08): el 5S/9S solo
				//	se arma cuando el 5º/9º sprite VISIBLE REAL aparece con el
				//	cupo de seleccionados YA lleno — exactamente como el
				//	silicio. Tres puertas de fantasmas cerradas:
				//	 (1) el "lleno" forzado por el TERMINADOR (Y=208/216): el
				//	     software de la era TMS guarda DATOS tras el terminador
				//	     y sus variables se leian como sprites (tb_spcol FASE A;
				//	     el "numero 9" de las radiografias) -> !ff_select_finish;
				//	 (2) el "lleno" por AGOTAMIENTO del barrido (32 planos) y
				//	     los slots posteriores con atributo RANCIO -> w_count_full
				//	     + frescura (el S#0=c0 en placa, numero dando la vuelta);
				//	 (3) el atributo RANCIO del ultimo elegido tras parar el
				//	     fetch al llenar el cupo: 4 sprites y NADA mas disparaba
				//	     fantasma (el S#0=c4 en placa) -> el barrido ahora SIGUE
				//	     (fetch real del candidato) y aqui se exige frescura.
				//	Y el numero se latchea SOLO en el evento (el primero del
				//	frame gana y aguanta hasta leer S#0) — antes se pisoteaba
				//	con cada plano escaneado.
				if( !w_invisible && !ff_select_finish && w_count_full
						&& w_line_in_window
						&& ( w_phase[1] ? ff_att1_fresh : ff_att2_fresh ) ) begin
					ff_sprite_overmap		<= 1'b1;
				end
				//	_187d (05/08, sintoma de placa: DQ2 ya no cuelga pero NO
				//	SALEN sus sprites de NPC): el numero VUELVE a seguir al
				//	ultimo plano procesado, como el upstream y como el
				//	silicio — con 5S=0, S#0[4:0] = numero del ULTIMO sprite
				//	examinado (documentado en TMS9918/V9938), y el software
				//	de la escuela TMS LO LEE para gestionar sus planos. El
				//	_187 lo metio DENTRO del if del evento y quedaba clavado
				//	a 0: DQ2 leia 0 siempre y su gestor de sprites se rompia.
				//	El congelado en el evento NO se pierde: lo da la rama
				//	`else if( ff_sprite_overmap )` de arriba, que se salta
				//	este bloque entero mientras el flag esta pendiente (el
				//	numero del 5o sprite aguanta hasta que se lee S#0).
				ff_sprite_overmap_id	<= ff_current_plane_num[4:0];
			end
		end
	end

	assign selected_en				= (w_phase == 3'd6 && w_sub_phase == 4'd15) ? ff_selected_en1: 
									  (w_phase == 3'd7 && w_sub_phase == 4'd15) ? ff_selected_en2: 1'b0;

	assign w_selected_plane_num		= (w_phase[0] == 1'b0) ? ff_selected_plane_num1: ff_selected_plane_num2;
	assign selected_plane_num		= reg_sprite_mode3 ? w_selected_plane_num : { 1'b0, w_selected_plane_num[4:0] };
	assign selected_attribute		= (w_phase[0] == 1'b0) ? ff_attribute1: ff_attribute2;
	assign selected_count			= ff_selected_count;

	assign start_info_collect		= (screen_v_active && screen_pos_x[13:4] == 10'd259 && w_sub_phase == 4'd14);

	assign sprite_overmap			= ff_sprite_overmap;
	assign sprite_overmap_id		= ff_sprite_overmap_id;
endmodule
