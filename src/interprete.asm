; ==========================================================================
; LA DIOSA DE COZUMEL - MSX (Dinamic) - el interprete DAAD, igual en las dos partes
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
lbfadh:	equ 0x0bfad

; ======================================================================
; CODIGO 0xb000..0xb003  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL INTERPRETE DAAD =====
; No sabe nada de Cozumel: es el mismo, byte a byte, en las dos partes. Lee la base de datos que hay en 0x0100 (src/aventura_a.asm y aventura_b.asm) y
; los dibujos, cuya cabecera esta en 0xAFEF. IX apunta siempre a las marcas (0xD09B): (ix+n) es la marca n, y por debajo de cero van sus variables.
; Es para la version 2 de DAAD: el turno, la descripcion y las cuentas atras no estan aqui, sino en el proceso 0 de cada base de datos.
; ----------------------------------------------------------------------
empieza:
	jp arranque		;b000

; ----------------------------------------------------------------------
; DATOS cuanto_ocupa: 0x209B: lo que mide el interprete hasta 0xD09B
;   0xb003..0xb005  (2 bytes)
DATA_cuanto_ocupa:
	defw 0209bh	; b003

; ======================================================================
; CODIGO 0xb005..0xb006  (1 bytes)
; ======================================================================


rutina_externa:		; La orden EXTERN llama aqui; en este juego es un ret
	ret			;b005

; ----------------------------------------------------------------------
; DATOS sin_uso: Dos ceros
;   0xb006..0xb008  (2 bytes)
DATA_sin_uso:
	defb 000h,000h	; b006

; ----------------------------------------------------------------------
; DATOS ranuras_guardadas: Las ranuras con la BIOS y con toda la RAM. Las pone
;   guarda_ranuras (0xD09C)
;   0xb008..0xb00a  (2 bytes)
DATA_ranuras_guardadas:
	defb 0f0h,0ffh	; b008

; ======================================================================
; CODIGO 0xb00a..0xb00b  (1 bytes)
; ======================================================================


rutina_de_sonido:		; La orden SFX llama aqui; en este juego es otro ret
	ret			;b00a

; ----------------------------------------------------------------------
; DATOS sin_uso_3: Dos ceros
;   0xb00b..0xb00d  (2 bytes)
DATA_sin_uso_3:
	defb 000h,000h	; b00b

; ----------------------------------------------------------------------
; DATOS colores_basic: El borde y la tinta con que se deja el BASIC
;   0xb00d..0xb00f  (2 bytes)
DATA_colores_basic:
	defb 001h,00fh	; b00d

; ======================================================================
; CODIGO 0xb00f..0xb08f  (128 bytes)
; ======================================================================


error_d:		; El error D del juego: quita lo que haya en la pila, apunta donde ha sido y se vuelve. Sale como "Game Error" y un numero
	set 0,(ix-001h)		;b00f   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	pop hl			;b013
	dec hl			;b014
	dec hl			;b015
	dec hl			;b016
	dec hl			;b017   ; donde empiezan los datos de la partida
	ld (0cfdah),hl		;b018   ; guarda donde estaba el error
	ld a,d			;b01b
sale_con_error:
	ld (0cf9dh),a		;b01c   ; con que error
	ld ix,0d09bh		;b01f   ; donde empiezan los datos de la partida
	res 6,(ix-001h)		;b023   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ld a,(0cfa1h)		;b027   ; con que error
	or a			;b02a
	jr nz,sale_con_error_1		;b02b
	ld a,008h		;b02d   ; a la ventana 8
	call pon_ventana		;b02f   ; la ventana A
	call borra_la_ventana		;b032   ; borra la ventana entera
sale_con_error_1:
	call di_el_error		;b035   ; escribe "BREAK", "I/O Error" o "Game Error"
	call suelta_la_palabra		;b038   ; suelta lo que quede por escribir
	call lee_tecla		;b03b   ; espera una tecla
otra_partida:		; Vuelve al principio
	res 2,(ix-001h)		;b03e   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	call olvida_la_palabra		;b042   ; vacia la palabra pendiente
	ld hl,0cf04h		;b045   ; la linea que escribe el jugador
	ld (hl),00dh		;b048   ; la linea, vacia
	ld (0cf7dh),hl		;b04a   ; guarda donde esta el cursor en la linea
	ld (ix-007h),078h		;b04d   ; 120 letras por linea
	ld hl,(0cfa0h)		;b051   ; a donde volver si hay un error; 0, al principio
	ld a,h			;b054
	or a			;b055   ; 0: no hay a donde volver, a empezar
	jp z,al_principio		;b056
	jp (hl)			;b059
di_el_error:		; Escribe "BREAK", "I/O Error" o "Game Error"
	call salto_de_linea		;b05a   ; escribe un salto de linea
	ld a,(0cf9dh)		;b05d   ; el error
	ld hl,0b0a0h		;b060
	bit 0,(ix-001h)		;b063   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr nz,di_el_error_1		;b067
	ld hl,0b08fh		;b069
	cp 065h		;b06c   ; 101: se corto la cinta
	jr z,di_el_error_2		;b06e
	ld hl,0b095h		;b070
	cp 066h		;b073   ; 102: la cinta va mal
	jr z,di_el_error_2		;b075
	ld hl,0b099h		;b077
di_el_error_1:
	ld e,a			;b07a
	push de			;b07b
	call escribe_texto		;b07c   ; el texto de HL
	pop de			;b07f
	call escribe_byte		;b080   ; el numero E
	bit 0,(ix-001h)		;b083   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	res 0,(ix-001h)		;b087   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ret			;b08b
di_el_error_2:
	jp escribe_texto		;b08c   ; el texto de HL

; ----------------------------------------------------------------------
; DATOS textos_de_error: "BREAK", "I/O Error " y "Game Error ", con los bits
;   al reves
;   0xb08f..0xb0ac  (29 bytes)
DATA_textos_de_error:
	defb 0bdh,0adh,0bah,0beh,0b4h,0f5h	; b08f
	defb 0b6h,0d0h,0b0h,0dfh,0bah	; b095
	defb 08dh,08dh,090h,08dh,0dfh,0f5h,0b8h	; b09a
	defb 09eh,092h,09ah,0dfh,0bah,08dh,08dh,090h,08dh,0dfh,0f5h	; b0a1  ...........

; ======================================================================
; CODIGO 0xb0ac..0xb775  (1737 bytes)
; ======================================================================


al_principio:		; Pantalla, ventanas y marcas, como al arrancar
	ld sp,(0cf9eh)		;b0ac   ; la pila al arrancar
	call con_la_bios		;b0b0   ; la pila del principio
	ld a,002h		;b0b3   ; 2: seria para SCREEN 2, pero la llamada no esta
	nop			;b0b5   ; tres nop: aqui habia una llamada
	nop			;b0b6
	nop			;b0b7
	ld a,(0b00dh)		;b0b8   ; el fondo y la tinta
	ld (0f3ebh),a		;b0bb   ; los tres colores: borde, fondo y tinta
	ld (0f3eah),a		;b0be
	ld a,(0b00eh)		;b0c1   ; la tinta
	ld (0f3e9h),a		;b0c4
	call 00062h		;b0c7   ; BIOS CHGCLR - Changes the screen colors | CHGCLR
	xor a			;b0ca
	nop			;b0cb   ; y otros tres
	nop			;b0cc
	nop			;b0cd
	call con_toda_la_ram		;b0ce   ; pone toda la RAM
	ld de,0cfefh		;b0d1
	ld a,008h		;b0d4
al_principio_1:
	ld hl,0cfdfh		;b0d6   ; las fichas de las ventanas
	ld bc,00010h		;b0d9   ; las nueve primeras ventanas, como la novena
	ldir		;b0dc   ; copia 16 bytes
	dec a			;b0de
	jr nz,al_principio_1		;b0df
	ld (0d081h),a		;b0e1   ; guarda la ventana puesta
	ld de,0d082h		;b0e4   ; la ficha de la ventana puesta
	ld hl,0cfdfh		;b0e7   ; las fichas de las ventanas
	ld bc,00010h		;b0ea
	ldir		;b0ed   ; copia 16 bytes
	ld a,(0d086h)		;b0ef   ; los colores de la ventana
	ld e,a			;b0f2
	ld d,000h		;b0f3
	ld (0cf85h),de		;b0f5   ; guarda el color y su mascara
marcas_a_cero:
	ld hl,0d09bh		;b0f9   ; las marcas
	push hl			;b0fc
	pop ix		;b0fd   ; IX, a las marcas para todo el juego
	xor a			;b0ff
	ld b,a			;b100
marcas_a_cero_1:
	ld (hl),a			;b101   ; 256 marcas a cero
	inc hl			;b102
	djnz marcas_a_cero_1		;b103
	set 7,(ix+01dh)		;b105   ; la marca 29: hay dibujos
	nop			;b109   ; y otros tres nop
	nop			;b10a
	nop			;b10b
	call proceso_0		;b10c   ; el proceso 0 hace todo lo demas
	jp nz,otra_partida		;b10f   ; otra vez
	call con_la_bios		;b112   ; pone la BIOS
	rst 0			;b115   ; un reset: END con un "no", o EXIT 0
proceso_0:		; Ejecuta el proceso 0 desde el principio
	ld (0cfd6h),sp		;b116   ; la pila: EXIT, RESTART y END vuelven a ella de golpe
vuelve_a_empezar:
	xor a			;b11a
	ld (0cfd9h),a		;b11b   ; cual
	call sitio_del_proceso		;b11e   ; donde empieza
	xor a			;b121
	push af			;b122   ; un cero en la pila: aqui se acaba
	ld (0cfdch),a		;b123   ; sin DOALL
	ld (0cfd8h),a		;b126   ; el primero
fila_siguiente:		; La fila siguiente del proceso: verbo, nombre y donde estan sus ordenes
	xor a			;b129
	cp (hl)			;b12a   ; un cero: se acabo el proceso
	jr nz,mira_verbo		;b12b
se_acaba_el_proceso:		; Vuelve al que lo llamo, o a DOALL
	pop de			;b12d   ; el proceso que llamo
	ld a,d			;b12e
	or a			;b12f
	jr z,fin_de_procesos		;b130   ; cero: no lo llamo nadie
	pop hl			;b132   ; la fila y la orden donde estaba
	pop bc			;b133
	jp doall_siguiente		;b134   ; el objeto siguiente de los que hay en ese sitio
fin_de_procesos:
	ld hl,0cfd8h		;b137   ; cuantos procesos hay abiertos
	cp (hl)			;b13a
	ret z			;b13b
	ld a,e			;b13c
	ld (0cfd9h),a		;b13d   ; guarda el proceso de ahora
	dec (hl)			;b140   ; uno menos abierto
	pop bc			;b141
	pop hl			;b142   ; y a la fila siguiente
	jr orden_siguiente		;b143   ; ejecuta la orden de
mira_verbo:
	ld a,(hl)			;b145   ; el verbo de la fila
	inc hl			;b146
	cp 0ffh		;b147   ; 255: vale cualquiera
	jr z,mira_verbo_1		;b149   ; cualquiera
	cp (ix+021h)		;b14b   ; la marca 33: el verbo
	jr nz,mira_nombre_1		;b14e   ; es el que se ha escrito?
mira_verbo_1:
	ld a,(hl)			;b150   ; el nombre
	cp 0ffh		;b151   ; cualquiera
	jr z,fila_que_si		;b153
mira_nombre:
	cp (ix+022h)		;b155   ; es el que se ha escrito?
	jr z,fila_que_si		;b158
mira_nombre_1:
	inc hl			;b15a   ; los tres bytes que quedan
fila_que_no_es:
	inc hl			;b15b
	inc hl			;b15c   ; los tres bytes que quedan
	jp fila_siguiente		;b15d   ; la fila siguiente del proceso
fila_que_si:
	inc hl			;b160
	ld c,(hl)			;b161   ; donde estan sus ordenes
	inc hl			;b162
	ld b,(hl)			;b163   ; BC, sus ordenes
	inc hl			;b164
orden_siguiente:		; Ejecuta la orden de (BC): busca su rutina en la tabla 0xB775
	ld a,(bc)			;b165
	cp 0ffh		;b166   ; 255: se acabaron las ordenes
	jr z,fila_siguiente		;b168
	ld (0d096h),a		;b16a   ; la orden, con su bit 7
	push hl			;b16d   ; donde va la fila
	ld d,000h		;b16e
	sla a		;b170   ; quita el bit 7 y multiplica por dos
	ld e,a			;b172
	inc bc			;b173
	ld a,(bc)			;b174   ; el parametro
	ld hl,0b775h		;b175
	add hl,de			;b178
	ld e,(hl)			;b179
	inc hl			;b17a   ; la rutina
	ld d,(hl)			;b17b
	push de			;b17c   ; y se mete en la pila para saltar con el ret
	ld d,000h		;b17d
	ld e,a			;b17f
	bit 7,(ix-005h)		;b180   ; lleva el bit 7? el parametro es una marca
	jr z,orden_siguiente_1		;b184   ; la marca que dice el parametro
	ld hl,0d09bh		;b186   ; la marca que dice el parametro
	add hl,de			;b189
	ld a,(hl)			;b18a
	ld e,a			;b18b
orden_siguiente_1:
	ld hl,0d19bh		;b18c   ; donde esta el objeto A
	add hl,de			;b18f
	push hl			;b190
	ld hl,0d09bh		;b191   ; y la marca A
	add hl,de			;b194
	pop de			;b195
	ret			;b196   ; salta a la rutina

; ----------------------------------------------------------------------
; ===== LAS ORDENES =====
; A, el primer parametro (ya leido de la marca si la orden lleva el bit 7); HL, la marca A; DE, donde esta el objeto A. Las que preguntan siguen
; en 0xB1FE si es que si y en 0xB1AA si es que no; las que hacen algo acaban en 0xB431, o en 0xB432 si no llevan parametro.
; ----------------------------------------------------------------------
o_at:		; Cierta si se esta en la localidad A
	cp (ix+026h)		;b197   ; salta a la rutina
	jr z,cierta_salta_uno		;b19a
	jr condicion_falsa		;b19c   ; no se cumple
o_notat:		; Cierta si no
	cp (ix+026h)		;b19e   ; la 38: la localidad
	jr nz,cierta_salta_uno		;b1a1
	jr condicion_falsa		;b1a3   ; no se cumple
o_atgt:		; Cierta si la localidad es mayor
	cp (ix+026h)		;b1a5   ; la 38: la localidad
	jr c,cierta_salta_uno		;b1a8
condicion_falsa:		; No se cumple: a la fila siguiente
	pop hl			;b1aa
	jp fila_siguiente		;b1ab   ; la fila siguiente del proceso
o_atlt:		; Cierta si es menor
	cp (ix+026h)		;b1ae   ; la 38: la localidad
	jr c,condicion_falsa		;b1b1
	jr z,condicion_falsa		;b1b3
	jr cierta_salta_uno		;b1b5
o_present:		; Cierta si el objeto esta aqui o encima
	ld a,(de)			;b1b7   ; donde esta
	cp (ix+026h)		;b1b8   ; la 38: la localidad
	jr z,cierta_salta_uno		;b1bb
	cp 0fdh		;b1bd   ; encima o puesto
	jr nc,cierta_salta_uno		;b1bf   ; encima o puesto
	jr condicion_falsa		;b1c1
o_absent:		; Cierta si no
	ld a,(de)			;b1c3   ; donde esta
	cp (ix+026h)		;b1c4   ; la 38: la localidad
	jr z,condicion_falsa		;b1c7
	cp 0fdh		;b1c9   ; encima o puesto
	jr nc,condicion_falsa		;b1cb   ; encima o puesto
	jr cierta_salta_uno		;b1cd
o_worn:		; Cierta si va puesto
	ld a,(de)			;b1cf
	cp 0fdh		;b1d0
	jr z,cierta_salta_uno		;b1d2
	jr condicion_falsa		;b1d4
o_notworn:		; Cierta si no
	ld a,(de)			;b1d6
	cp 0fdh		;b1d7
	jr nz,cierta_salta_uno		;b1d9
	jr condicion_falsa		;b1db
o_carried:		; Cierta si se lleva encima
	ld a,(de)			;b1dd
	cp 0feh		;b1de   ; 254: encima
	jr nz,condicion_falsa		;b1e0
	jr cierta_salta_uno		;b1e2
o_notcarr:		; Cierta si no
	ld a,(de)			;b1e4
	cp 0feh		;b1e5   ; 254: encima
	jr z,condicion_falsa		;b1e7
	jr cierta_salta_uno		;b1e9
o_chance:		; Cierta A veces de cada cien
	call al_azar		;b1eb   ; menor que el numero al azar?
	cp h			;b1ee
	jr nc,cierta_salta_uno		;b1ef   ; no ha tocado
	jr condicion_falsa		;b1f1
o_zero:		; Cierta si la marca vale 0
	ld a,(hl)			;b1f3
	or a			;b1f4
	jr nz,condicion_falsa		;b1f5
	jr cierta_salta_uno		;b1f7
o_notzero:		; Cierta si no
	ld a,(hl)			;b1f9
	or a			;b1fa
	jr z,condicion_falsa		;b1fb
cierta_salta_uno:
	inc bc			;b1fd
condicion_cierta:		; Se cumple: la orden siguiente
	pop hl			;b1fe
	jp orden_siguiente		;b1ff   ; ejecuta la orden de
o_eq:		; Cierta si la marca vale eso
	inc bc			;b202
	ld a,(bc)			;b203
o_eq_1:
	cp (hl)			;b204
	jr nz,condicion_falsa		;b205
	jr cierta_salta_uno		;b207
o_same:		; Cierta si las dos marcas son iguales
	call segunda_marca		;b209   ; la marca del segundo parametro
	jr o_eq_1		;b20c
o_noteq:		; Cierta si no lo vale
	inc bc			;b20e
	ld a,(bc)			;b20f
o_noteq_1:
	cp (hl)			;b210
	jr z,condicion_falsa		;b211   ; no se cumple
	jr cierta_salta_uno		;b213
o_notsame:		; Cierta si son distintas
	call segunda_marca		;b215   ; la marca del segundo parametro
	jr o_noteq_1		;b218
o_smaller:		; Cierta si la primera marca es menor que la segunda
	call segunda_marca		;b21a   ; la marca del segundo parametro
	jr o_gt_1		;b21d
o_gt:		; Cierta si vale mas
	inc bc			;b21f
	ld a,(bc)			;b220
o_gt_1:
	cp (hl)			;b221   ; menor que la marca?
	jr c,cierta_salta_uno		;b222
	jr condicion_falsa		;b224   ; no se cumple
o_bigger:		; Cierta si la primera marca es mayor que la segunda
	call segunda_marca		;b226   ; la marca del segundo parametro
	jr o_lt_1		;b229
o_lt:		; Cierta si vale menos
	inc bc			;b22b
	ld a,(bc)			;b22c
o_lt_1:
	cp (hl)			;b22d   ; cuanto vale
	jp c,condicion_falsa		;b22e   ; si es mayor, no
	jp z,condicion_falsa		;b231   ; y si es igual, tampoco
	jp cierta_salta_uno		;b234
o_adject1:
	cp (ix+023h)		;b237   ; la 35: su adjetivo
o_adject1_1:
	jr z,cierta_salta_uno		;b23a
	jp condicion_falsa		;b23c   ; no se cumple
o_adverb:
	cp (ix+024h)		;b23f   ; la 36: el adverbio
	jr o_adject1_1		;b242
o_prep:
	cp (ix+02bh)		;b244   ; la 43: la preposicion
	jr o_adject1_1		;b247
o_noun2:
	cp (ix+02ch)		;b249   ; la 44: el segundo nombre
	jr o_adject1_1		;b24c
o_adject2:
	cp (ix+02dh)		;b24e   ; la 45: su adjetivo
	jr o_adject1_1		;b251
o_quit:		; Pregunta si se quiere dejar
	ld l,00ch		;b253   ; la pregunta
	push bc			;b255
	call edita_linea		;b256   ; lo escrito
	pop bc			;b259
	ld a,(hl)			;b25a   ; la primera letra
	ld l,01eh		;b25b   ; la "S" de si
	call sitio_del_sistema		;b25d   ; la primera letra
	cpl			;b260
	cp (hl)			;b261
	jp nz,condicion_falsa		;b262   ; no es la "S"
	jp orden_hecha_0		;b265   ; sin el
o_end:		; Se acaba: otra partida, o al BASIC
	ld l,00dh		;b268   ; "vas a jugar otra vez?"
	call edita_linea		;b26a   ; pide una linea al jugador, con el mensaje L
	ld a,(hl)			;b26d
	ld l,01fh		;b26e   ; la "N"
	call sitio_del_sistema		;b270   ; el mensaje del sistema L
	cpl			;b273
	sub (hl)			;b274   ; es la "N"?
	jr z,o_exit		;b275   ; si: se sale
	xor a			;b277
	ld (0d0c1h),a		;b278   ; a la localidad 0
o_restart:		; Vuelve al principio del proceso 0
	ld sp,(0cfd6h)		;b27b   ; la pila, de golpe
	jp vuelve_a_empezar		;b27f
o_exit:		; Sale del proceso 0: con cero se apaga el juego, y con otra cosa empieza otra partida
	ld sp,(0cfd6h)		;b282   ; la pila del proceso
	or a			;b286   ; cero, o no
	ret			;b287
dice_y_acaba:		; El mensaje del sistema L, y se acaba
	res 2,(ix-001h)		;b288   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
dice_y_acaba_1:
	call mensaje_del_sistema		;b28c   ; el mensaje del sistema L
o_done:		; Acaba el proceso
	pop hl			;b28f
	set 4,(ix-001h)		;b290   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp se_acaba_el_proceso		;b294   ; vuelve al que lo llamo, o a DOALL
o_ok:		; "Vale", y acaba
	ld l,00fh		;b297
	jr dice_y_acaba_1		;b299
o_anykey:		; Llama a lo que ha dejado en 0xF975 el ultimo fichero de la cinta: "pulsa una tecla" y borra la ventana
	push bc			;b29b
	call 0f975h		;b29c   ; BIOS VOICAQ - Voice A queue of instruction PLAY. (PSG) | el parche: 0xC83B en la primera parte, 0xC38B en la segunda
	pop bc			;b29f
	jp orden_hecha_0		;b2a0   ; sin el
o_cls:		; Borra la ventana
	push bc			;b2a3
	call limpia_ventana		;b2a4   ; borra la ventana y lleva el cursor arriba
	pop bc			;b2a7
	jp orden_hecha_0		;b2a8   ; sin el
o_dropall:		; Deja todo
	ld (ix+001h),000h		;b2ab   ; cuantos objetos se llevan
	ld hl,0d19bh		;b2af   ; donde esta cada objeto
o_dropall_1:
	ld a,(hl)			;b2b2
	cp 0ffh		;b2b3   ; 255: no hay mas objetos
	jp z,orden_hecha_0		;b2b5
	cp 0fdh		;b2b8   ; puesto o encima
	jr c,o_dropall_2		;b2ba   ; puesto o encima
	ld a,(0d0c1h)		;b2bc   ; aqui
	ld (hl),a			;b2bf
o_dropall_2:
	inc hl			;b2c0   ; el siguiente
	jr o_dropall_1		;b2c1
o_autog:		; Coge lo que nombra la orden
	push bc			;b2c3   ; el siguiente
	ld a,(0d0c1h)		;b2c4   ; la localidad
	ld bc,0fefdh		;b2c7   ; primero aqui, luego encima y luego puesto
	call busca_en_dos_sitios_2		;b2ca
	pop bc			;b2cd
	ld l,01ah		;b2ce   ; "No esta a tu alcance"
	jp z,no_lo_tienes		;b2d0   ; "no hay de eso"
	dec bc			;b2d3
o_get:		; Coge el objeto A
	call este_es_el_objeto		;b2d4   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b2d7
	ld l,019h		;b2d8   ; "Ya tienes"
	cp 0fdh		;b2da   ; ya lo tienes
	jr nc,dice_y_sigue_2		;b2dc
	inc l			;b2de
	cp (ix+026h)		;b2df   ; ya no esta aqui
	jr nz,no_lo_tienes_2		;b2e2
mira_lo_que_pesa:		; Mira si se puede con el
	ld a,(0d0ceh)		;b2e4   ; lo que pesa
	call peso_de_objeto		;b2e7   ; con lo que lleve dentro
	call peso_que_llevas		;b2ea   ; y lo que ya se lleva
	ld l,02bh		;b2ed   ; "pesa demasiado"
	add a,h			;b2ef   ; no puedes con tanto peso
	jr c,no_lo_tienes_2		;b2f0   ; mas de 255
	ld hl,0d0cfh		;b2f2   ; ya pesa mas de 255
	cp (hl)			;b2f5
	jr z,coge_si_cabe		;b2f6   ; mira si cabe
	ld l,02bh		;b2f8
	jr nc,no_lo_tienes_2		;b2fa   ; pasa de lo que se aguanta
coge_si_cabe:		; Mira si cabe
	ld l,024h		;b2fc   ; "Coges"
	ld h,01bh		;b2fe   ; y "Imposible llevar mas trastos"
coge_si_cabe_1:
	push hl			;b300
	ld a,(0d09ch)		;b301   ; cuantos llevas
	ld hl,0d0c0h		;b304   ; cuantos objetos caben
	cp (hl)			;b307   ; ya no te caben mas
	jr nc,dice_y_sigue_1		;b308
	ex de,hl			;b30a
	ld (hl),0feh		;b30b   ; encima
	inc (ix+001h)		;b30d   ; uno mas
	pop hl			;b310
dice_y_sigue:		; Dice el mensaje L y sigue
	call mensaje_del_sistema		;b311   ; "has cogido"
	jp orden_hecha		;b314   ; con un parametro
dice_y_sigue_1:
	pop hl			;b317
	ld l,h			;b318
	ld a,(0cfdch)		;b319   ; hay un DOALL en marcha?
	or a			;b31c
	jp z,dice_y_acaba		;b31d   ; no: no hay que pararlo
	ld a,(00103h)		;b320   ; hace que el DOALL acabe
	ld (0cfdch),a		;b323   ; el tope, y no hay mas
dice_y_sigue_2:
	jp dice_y_acaba		;b326   ; el mensaje del sistema L, y se acaba
o_autod:		; Deja lo que nombra la orden
	call busca_lo_que_llevas		;b329   ; busca el objeto entre lo que llevas
	jr z,no_lo_tienes		;b32c
	dec bc			;b32e
o_drop:		; Deja el objeto A
	call este_es_el_objeto		;b32f   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b332
	cp 0fdh		;b333   ; puesto?
	ld l,018h		;b335   ; "No puedes. Llevas"
	jr z,dice_y_sigue_2		;b337
	ld l,031h		;b339   ; "No tienes"
	cp (ix+026h)		;b33b   ; esta en el suelo?
	jr z,dice_y_sigue_2		;b33e
	ld l,01ch		;b340   ; "si no lo tienes"
	cp 0feh		;b342
	jr nz,dice_y_sigue_2		;b344   ; no lo tienes
	ld a,(0d0c1h)		;b346   ; aqui se queda
	ld (de),a			;b349
	dec (ix+001h)		;b34a   ; uno menos
	ld l,027h		;b34d   ; "Dejas"
	jr dice_y_sigue		;b34f
o_autor:		; Se quita lo que nombra la orden
	push bc			;b351
	ld a,0fdh		;b352
	ld b,0feh		;b354
	call busca_en_dos_sitios_1		;b356
	pop bc			;b359
	dec bc			;b35a
	jr nz,o_remove_1		;b35b
	ld l,017h		;b35d   ; "No lo llevas puesto"
no_lo_tienes:
	jr c,no_lo_tienes_2		;b35f
no_lo_tienes_1:
	ld l,008h		;b361
no_lo_tienes_2:
	jp dice_y_acaba		;b363   ; el mensaje del sistema L, y se acaba
o_remove:		; Se quita el objeto A
	call este_es_el_objeto		;b366   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
o_remove_1:
	ld a,(de)			;b369
	ld l,032h		;b36a   ; "no lo llevas"
	cp 0feh		;b36c
	jr z,no_lo_tienes_2		;b36e
	cp (ix+026h)		;b370   ; la 38: la localidad
	jr z,no_lo_tienes_2		;b373
	ld l,017h		;b375   ; "No lo llevas puesto"
	cp 0fdh		;b377
	jr nz,no_lo_tienes_2		;b379
	call se_puede_poner		;b37b   ; C, el objeto se puede poner
	inc l			;b37e   ; "No puedes quitarte"
	jr nc,no_lo_tienes_2		;b37f   ; se puede quitar?
	ld l,026h		;b381   ; "Te quitas"
	ld h,02ah		;b383   ; "te has puesto"
	jp coge_si_cabe_1		;b385   ; y si no caben, "tienes las manos llenas"
o_autow:		; Se pone lo que nombra la orden
	push bc			;b388
	ld b,0fdh		;b389   ; puesto?
	call busca_en_dos_sitios		;b38b   ; busca el objeto que nombra la orden, por orden de sitios
	pop bc			;b38e
	ld l,01ch		;b38f   ; "si no lo tienes"
	jr z,no_lo_tienes		;b391   ; "no lo tienes"
	dec bc			;b393
o_wear:		; Se pone el objeto A
	call este_es_el_objeto		;b394   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b397
	ld l,031h		;b398   ; "No tienes"
	cp (ix+026h)		;b39a   ; la 38: la localidad
	jr z,no_lo_tienes_2		;b39d
	ld l,01dh		;b39f   ; "Ya llevas" puesto
	cp 0fdh		;b3a1
	jr z,no_lo_tienes_2		;b3a3
	dec l			;b3a5   ; "si no lo tienes"
	jr c,no_lo_tienes_2		;b3a6
	call se_puede_poner		;b3a8   ; se puede poner?
	jr nc,no_lo_tienes_2		;b3ab
	ex de,hl			;b3ad   ; se puede quitar?
	ld (hl),0fdh		;b3ae   ; puesto
	dec (ix+001h)		;b3b0   ; cuantos objetos se llevan
	ld l,025h		;b3b3   ; "Te pones"
	jp dice_y_sigue		;b3b5   ; dice el mensaje L y sigue
o_pause:		; Espera A interrupciones, o una tecla
	ld e,a			;b3b8   ; "te has quitado"
	ld d,000h		;b3b9
	push bc			;b3bb   ; guarda por donde va
	call espera_DE		;b3bc   ; DE interrupciones, o una tecla
	pop bc			;b3bf
	jr orden_hecha		;b3c0   ; con un parametro
o_goto:		; Va a la localidad A
	ld (0d0c1h),a		;b3c2   ; guarda la localidad
	jr orden_hecha		;b3c5   ; con un parametro
o_desc:		; Escribe el texto de la localidad A
	ld de,(0010eh)		;b3c7   ; las localidades
	ld hl,00104h		;b3cb   ; cuantas hay
	jr o_sysmess_1		;b3ce
o_message:		; El mensaje A, con un salto detras
	set 6,(ix-001h)		;b3d0   ; con un salto detras
o_mes:		; El mensaje A
	ld de,(00110h)		;b3d4   ; los mensajes
	ld hl,00105h		;b3d8   ; cuantos mensajes hay
	jr o_sysmess_1		;b3db
o_sysmess:		; El mensaje del sistema A
	ld de,(00112h)		;b3dd   ; los mensajes del sistema
	ld hl,00106h		;b3e1   ; cuantos mensajes del sistema hay
o_sysmess_1:
	cp (hl)			;b3e4   ; no hay tantos
	jr nc,escribe_el_texto_n_1		;b3e5
	ex de,hl			;b3e7
escribe_el_texto_n:		; Escribe el texto A de la tabla HL
	ld d,000h		;b3e8
	ld e,a			;b3ea   ; dos bytes por texto
	add hl,de			;b3eb
	add hl,de			;b3ec
	ld e,(hl)			;b3ed
	inc hl			;b3ee
	ld d,(hl)			;b3ef
	ex de,hl			;b3f0
	call escribe_texto		;b3f1   ; escribe
	jr orden_hecha		;b3f4   ; con un parametro
escribe_el_texto_n_1:
	ld d,007h		;b3f6
	jp error_d		;b3f8   ; el error D del juego
o_destroy:		; El objeto, a ninguna parte
	call este_es_el_objeto		;b3fb   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ex de,hl			;b3fe
	ld a,(hl)			;b3ff
	cp 0feh		;b400
	ld (hl),0fch		;b402   ; 252: en ninguna parte
o_destroy_1:
	jr nz,orden_hecha		;b404   ; con un parametro
	dec (ix+001h)		;b406   ; cuantos objetos se llevan
	jr orden_hecha		;b409   ; con un parametro
o_create:		; El objeto, aqui
	call este_es_el_objeto		;b40b   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b40e
	cp 0feh		;b40f
	ld a,(0d0c1h)		;b411   ; aqui
	ld (de),a			;b414
	jr o_destroy_1		;b415
o_swap:		; Cambia de sitio dos objetos
	inc bc			;b417   ; el segundo
	ld a,(bc)			;b418
	call este_es_el_objeto		;b419   ; su sitio
	ld l,a			;b41c
	ld h,000h		;b41d
	ld a,(de)			;b41f   ; su sitio
	push de			;b420
	ld de,0d19bh		;b421   ; donde esta cada objeto
	add hl,de			;b424
	ld d,(hl)			;b425
	ld (hl),a			;b426   ; el del primero
	pop hl			;b427
	ld (hl),d			;b428
	jr orden_hecha		;b429   ; cambia uno por otro
o_set:		; La marca, a 255
	ld (hl),0ffh		;b42b
	jr orden_hecha		;b42d   ; con un parametro
o_clear:		; La marca, a 0
	ld (hl),000h		;b42f
orden_hecha:		; Con un parametro: lo salta
	inc bc			;b431
orden_hecha_0:		; Sin el
	pop hl			;b432
	set 4,(ix-001h)		;b433   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp orden_siguiente		;b437   ; ejecuta la orden de
o_plus:		; Suma a la marca
	inc bc			;b43a
	ld d,a			;b43b
	ld a,(bc)			;b43c
o_plus_1:
	add a,(hl)			;b43d
	jr nc,marca_nueva		;b43e   ; pone E en la marca A
	ld a,0ffh		;b440   ; el tope es 255
	jr marca_nueva		;b442   ; pone E en la marca A
o_minus:		; Resta de la marca
	inc bc			;b444
	ld a,(bc)			;b445
o_minus_1:
	ld d,a			;b446
	ld a,(hl)			;b447
	sub d			;b448
	jr nc,o_minus_2		;b449   ; y el suelo, cero
	xor a			;b44b
o_minus_2:
	ld (hl),a			;b44c
	jr orden_hecha		;b44d
o_copybf:		; Una marca en otra, al reves que COPYFF
	inc bc			;b44f
	push af			;b450   ; guarda la primera
	ld a,(bc)			;b451
	push hl			;b452
	ld e,a			;b453
	ld d,000h		;b454
	ld hl,0d09bh		;b456   ; las marcas
	add hl,de			;b459
	ld e,(hl)			;b45a   ; lo que vale la segunda
	pop hl			;b45b
	pop af			;b45c
	jr marca_nueva_1		;b45d   ; y se guarda en la primera
o_let:		; Pone la marca
	inc bc			;b45f
	ld d,a			;b460
	ld a,(bc)			;b461
marca_nueva:		; Pone E en la marca A; si es la 38, mira que la localidad exista
	ld e,a			;b462
	ld a,d			;b463
marca_nueva_1:
	cp 026h		;b464   ; la marca 38 es la localidad
	jr nz,marca_nueva_2		;b466
	ld a,(00104h)		;b468   ; cuantas localidades hay
	cp e			;b46b
	ld d,001h		;b46c
	jp c,error_d		;b46e   ; no existe
	jp z,error_d		;b471
marca_nueva_2:
	ld (hl),e			;b474
	jr orden_hecha		;b475
o_newline:		; Un salto de linea
	call salto_de_linea		;b477   ; escribe un salto de linea
	jr orden_hecha_0		;b47a
o_dprint:		; El numero de dos bytes que hay en las marcas A y A+1
	ld e,(hl)			;b47c   ; la baja y la alta
	inc hl			;b47d
	ld d,(hl)			;b47e
	call escribe_numero		;b47f   ; el numero DE
	jr orden_hecha		;b482
o_print:		; El numero de la marca A
	ld e,(hl)			;b484
	call escribe_byte		;b485   ; el numero E
	jr orden_hecha		;b488
o_isat:		; Cierta si el objeto esta en ese sitio
	inc bc			;b48a
	ex de,hl			;b48b
	ld a,(bc)			;b48c
	call o_255_es_aqui		;b48d   ; un 255 quiere decir la localidad donde se esta
	cp (hl)			;b490
	jp nz,condicion_falsa		;b491
	jp cierta_salta_uno		;b494
o_isnotat:		; Cierta si no
	inc bc			;b497
	ex de,hl			;b498
	ld a,(bc)			;b499
	call o_255_es_aqui		;b49a   ; un 255 quiere decir la localidad donde se esta
	cp (hl)			;b49d
	jp nz,cierta_salta_uno		;b49e
	jp condicion_falsa		;b4a1   ; no se cumple
o_place:		; Lleva el objeto A al sitio del segundo parametro
	call este_es_el_objeto		;b4a4   ; el objeto
	inc bc			;b4a7
	ex de,hl			;b4a8
	ld a,(bc)			;b4a9
	call o_255_es_aqui		;b4aa   ; un 255 quiere decir la localidad donde se esta
	push af			;b4ad
	ld a,(hl)			;b4ae
	jr o_copyoo_3		;b4af
o_puto:
	call o_255_es_aqui		;b4b1   ; un 255 quiere decir la localidad donde se esta
	push af			;b4b4
	ld a,(0d0ceh)		;b4b5   ; el ultimo nombrado
	jr o_copyoo_2		;b4b8
o_copyfo:		; Un objeto, a donde diga una marca
	ld a,(hl)			;b4ba
	cp 0ffh		;b4bb
	jr nz,o_copyoo_1		;b4bd
	ld d,002h		;b4bf
	jp error_d		;b4c1   ; el error D del juego
o_copyoo:		; Un objeto, a donde este otro
	ld a,(de)			;b4c4   ; el sitio del primero
o_copyoo_1:
	push af			;b4c5
	inc bc			;b4c6   ; el segundo
	ld a,(bc)			;b4c7
	call este_es_el_objeto		;b4c8   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
o_copyoo_2:
	call donde_esta		;b4cb   ; donde esta el objeto A
o_copyoo_3:
	cp 0feh		;b4ce   ; se llevaba?
	jr nz,o_copyoo_4		;b4d0   ; se llevaba?
	dec (ix+001h)		;b4d2   ; uno menos
o_copyoo_4:
	pop af			;b4d5   ; uno menos
	cp 0feh		;b4d6   ; 252 a 255: los que se llevan encima
	jr nz,o_copyoo_5		;b4d8
	inc (ix+001h)		;b4da   ; uno mas
o_copyoo_5:
	ld (hl),a			;b4dd
	jp orden_hecha		;b4de   ; con un parametro
o_copyff:		; Una marca, en otra
	ex de,hl			;b4e1
o_copyof:		; Donde esta el objeto, a una marca
	call segunda_marca_1		;b4e2
	jp marca_nueva		;b4e5   ; pone E en la marca A
segunda_marca:		; La marca del segundo parametro
	ex de,hl			;b4e8
segunda_marca_1:
	inc bc			;b4e9
	ld a,(bc)			;b4ea   ; el segundo parametro
	push bc			;b4eb
	ld c,a			;b4ec
	ld b,000h		;b4ed
	ld hl,0d09bh		;b4ef   ; las marcas
	add hl,bc			;b4f2
	ld a,(de)			;b4f3   ; donde esta el primero
	ld e,a			;b4f4   ; donde esta el primero
	ld d,c			;b4f5
	pop bc			;b4f6
	ret			;b4f7
o_add:		; Suma una marca a otra
	call segunda_marca		;b4f8   ; la marca del segundo parametro
	jp o_plus_1		;b4fb
o_sub:		; Resta una marca de otra
	call segunda_marca		;b4fe   ; la marca del segundo parametro
	jp o_minus_1		;b501
o_listobj:		; Lista lo que hay aqui
	ld d,(ix+026h)		;b504   ; la 38: la localidad
	set 1,(ix-001h)		;b507   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	call lista_objetos		;b50b   ; "Aqui hay
	jp orden_hecha_0		;b50e   ; sin el
o_parse:		; Con 0 pide una orden al jugador; con otra cosa, lee lo que se le ha dicho a otro personaje
	push bc			;b511
	or a			;b512   ; 0: la del jugador
	jr nz,o_parse_1		;b513
	call lee_orden		;b515   ; pide una orden
	jr o_parse_2		;b518
o_parse_1:
	call lee_entre_comillas		;b51a   ; lo que va entre comillas
o_parse_2:
	pop bc			;b51d
	jp c,cierta_salta_uno		;b51e   ; no se entiende: se sigue con la orden siguiente
	set 4,(ix-001h)		;b521   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp condicion_falsa		;b525   ; no se cumple
o_listat:		; Lista lo que hay en el sitio A
	call o_255_es_aqui		;b528   ; un 255 quiere decir la localidad donde se esta
	ld d,a			;b52b
	res 1,(ix-001h)		;b52c   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	call lista_objetos		;b530   ; "Aqui hay
	jp orden_hecha		;b533   ; con un parametro
o_process:		; Ejecuta el proceso A y vuelve
	inc bc			;b536
	ld hl,00107h		;b537   ; cuantos procesos hay
	cp (hl)			;b53a
	jr nc,o_process_1		;b53b   ; no hay tantos
	or a			;b53d   ; el proceso 0 no se puede llamar
	jr z,o_process_1		;b53e
	call sitio_del_proceso		;b540   ; donde empieza
	push af			;b543   ; cual
	ld a,(0cfd8h)		;b544   ; cuantos procesos hay abiertos
	inc a			;b547   ; uno mas abierto
	ld (0cfd8h),a		;b548   ; guarda cuantos procesos hay abiertos
	cp 00ah		;b54b   ; diez procesos, uno dentro de otro, como mucho
	jp z,error_3		;b54d
	pop af			;b550
	push bc			;b551   ; por donde iba, y el proceso de antes
	ld de,(0cfd9h)		;b552   ; el proceso de ahora
	ld d,000h		;b556
	push de			;b558
	ld (0cfd9h),a		;b559   ; el de ahora
	res 4,(ix-001h)		;b55c   ; todavia no se ha hecho nada
	jp fila_siguiente		;b560   ; la fila siguiente del proceso
o_process_1:
	ld d,006h		;b563   ; error 6: no existe
	jp error_d		;b565   ; el error D del juego
error_3:
	pop af			;b568
	ld d,003h		;b569   ; error 3: demasiados
	jp error_d		;b56b   ; el error D del juego
o_redo:		; El mismo proceso, desde el principio
	pop hl			;b56e
	ld a,(0cfd9h)		;b56f   ; el de ahora
	call sitio_del_proceso		;b572   ; donde empieza el proceso A
	jp fila_siguiente		;b575   ; la fila siguiente del proceso
o_time:
	ld (0d0cbh),a		;b578   ; guarda el tiempo para escribir
	inc bc			;b57b
	ld a,(bc)			;b57c
	ld e,a			;b57d
	ld d,0f8h		;b57e
	jr junta_bits		;b580
o_prompt:		; El mensaje que pide la orden
	ld (0d0c5h),a		;b582   ; guarda que mensaje pide la orden
	jp orden_hecha		;b585   ; con un parametro
o_graphic:		; Que se hace con los dibujos
	rlca			;b588
	rlca			;b589
	ld e,a			;b58a
	inc bc			;b58b
	ld a,(bc)			;b58c
	or e			;b58d
	rlca			;b58e
	rlca			;b58f
	rlca			;b590
	and 078h		;b591
	ld e,a			;b593
	ld a,(0d0b8h)		;b594   ; bits 3 a 6 de la marca 29
	and 087h		;b597
	or e			;b599
	ld (0d0b8h),a		;b59a   ; guarda la marca 29, los dibujos
	jp orden_hecha		;b59d   ; con un parametro
o_ability:
	ld (0d0c0h),a		;b5a0   ; guarda cuantos objetos caben
	inc bc			;b5a3
	ld a,(bc)			;b5a4
	ld (0d0cfh),a		;b5a5   ; guarda la fuerza
	jp orden_hecha		;b5a8   ; con un parametro
o_input:
	ld (0d0c4h),a		;b5ab   ; guarda la ventana donde se escribe
	inc bc			;b5ae
	ld a,(bc)			;b5af
	rlca			;b5b0
	rlca			;b5b1
	rlca			;b5b2
	ld e,a			;b5b3
	ld d,0c7h		;b5b4
junta_bits:
	ld a,(0d0cch)		;b5b6   ; como se cuenta el tiempo
	xor e			;b5b9
	and d			;b5ba
	xor e			;b5bb
	ld (0d0cch),a		;b5bc   ; guarda como se cuenta el tiempo
	jp orden_hecha		;b5bf   ; con un parametro
o_newtext:		; Olvida lo que quede de la frase
	res 2,(ix-001h)		;b5c2   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp orden_hecha_0		;b5c6   ; sin el
o_doall:		; Repite la orden con cada objeto de un sitio
	call o_255_es_aqui		;b5c9   ; un 255 quiere decir la localidad donde se esta
	ld (0d0cdh),a		;b5cc   ; guarda el sitio del DOALL
	ld a,(0cfdch)		;b5cf   ; el objeto de DOALL; 0, no hay
	or a			;b5d2   ; un DOALL dentro de otro: error
	ld d,004h		;b5d3
	jp nz,error_d		;b5d5
	pop hl			;b5d8
	res 4,(ix-001h)		;b5d9   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
doall_siguiente:		; El objeto siguiente de los que hay en ese sitio
	push bc			;b5dd
	push hl			;b5de
	ld de,0ff00h		;b5df   ; 255 y 0: la senial de DOALL
	push de			;b5e2
	push hl			;b5e3
	push bc			;b5e4
	ld a,(0cfdch)		;b5e5   ; el objeto de DOALL; 0, no hay
	ld e,a			;b5e8   ; el objeto
doall_siguiente_1:
	ld a,(0d0cdh)		;b5e9   ; el sitio
	call busca_nombre		;b5ec   ; el objeto siguiente que se llame asi
	jr nc,doall_siguiente_4		;b5ef   ; no quedan mas
	ld (0d0bdh),a		;b5f1   ; guarda el primer nombre
	cp (ix+02ch)		;b5f4   ; menos el que se haya exceptuado
	inc hl			;b5f7
	ld a,(hl)			;b5f8   ; su adjetivo
	ld (0d0beh),a		;b5f9   ; para el que venga despues
	jr nz,doall_siguiente_3		;b5fc
	ld a,(0d0c8h)		;b5fe   ; su adjetivo
	cp 0ffh		;b601
	jr z,doall_siguiente_2		;b603
	cp (hl)			;b605
	jr nz,doall_siguiente_3		;b606
doall_siguiente_2:
	pop hl			;b608
	jr doall_siguiente_1		;b609
doall_siguiente_3:
	ld a,e			;b60b
	ld (0cfdch),a		;b60c   ; guarda el objeto de DOALL; 0, no hay
	dec a			;b60f
	call este_es_el_objeto		;b610   ; el objeto, como si se hubiera nombrado
	pop de			;b613
	pop bc			;b614
	jp orden_hecha		;b615   ; con un parametro
doall_siguiente_4:
	xor a			;b618
	ld (0cfdch),a		;b619   ; ya no hay DOALL
	pop bc			;b61c
	pop hl			;b61d
	pop hl			;b61e
	pop hl			;b61f
	pop hl			;b620
	jp se_acaba_el_proceso		;b621   ; vuelve al que lo llamo, o a DOALL
o_weigh:		; El peso del objeto A, en otra marca
	push af			;b624   ; el objeto
	call segunda_marca_1		;b625
	pop af			;b628
	push hl			;b629
	call peso_de_objeto		;b62a   ; lo que pesa el objeto L, con lo que lleve dentro
	ld a,h			;b62d
	pop hl			;b62e
	jp marca_nueva		;b62f   ; pone E en la marca A
o_weight:
	ld d,a			;b632
	call peso_que_llevas		;b633   ; en H, lo que pesan los objetos que llevas y los puestos
	jp marca_nueva		;b636   ; pone E en la marca A
o_random:		; Un numero al azar en la marca A
	push hl			;b639
	call al_azar		;b63a   ; un numero de 1 a 100 en H
	ld d,a			;b63d
	ld a,h			;b63e
	pop hl			;b63f
	jp marca_nueva		;b640   ; pone E en la marca A
o_autop:		; Mete en A lo que nombra la orden
	ld (0cfa2h),a		;b643   ; donde
	call busca_lo_que_llevas		;b646   ; busca el objeto entre lo que llevas
	jp z,no_lo_tienes		;b649
	jr o_putin_1		;b64c   ; a meterlo
o_putin:		; Mete el objeto A en otro
	call este_es_el_objeto		;b64e   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	inc bc			;b651   ; donde
	ld a,(bc)			;b652
	ld (0cfa2h),a		;b653   ; guarda donde se mete o de donde se saca
o_putin_1:
	ld a,(de)			;b656
	cp 0fdh		;b657   ; puesto?
	ld l,018h		;b659
	jp z,dice_y_acaba		;b65b
	ld l,031h		;b65e
	cp (ix+026h)		;b660   ; esta aqui?
	jp z,dice_y_acaba		;b663
	cp 0feh		;b666   ; se lleva encima?
	ld l,01ch		;b668
	jp nz,dice_y_acaba		;b66a   ; se lleva encima?
	ld a,(0cfa2h)		;b66d   ; donde se mete
	ld (de),a			;b670
	dec (ix+001h)		;b671   ; uno menos
	ld l,02ch		;b674   ; "en"
	call dice_el_sitio		;b676   ; escribe el mensaje L y el nombre del objeto A
	jp dice_y_sigue		;b679   ; dice el mensaje L y sigue
o_autot:		; Saca de A lo que nombra la orden
	ld (0cfa2h),a		;b67c   ; de donde
	push bc			;b67f
	ld bc,0fefdh		;b680
	call busca_en_dos_sitios_2		;b683
	jr nz,o_autot_1		;b686
	ld a,(0d0c1h)		;b688   ; aqui
	ld b,a			;b68b   ; aqui
	call busca_en_dos_sitios_1		;b68c
o_autot_1:
	pop bc			;b68f
	jr nz,o_autot_2		;b690
	ld a,(0cfa2h)		;b692   ; de donde
	jr c,o_takeout_3		;b695
	jp no_lo_tienes_1		;b697
o_autot_2:
	ld a,(0cfa2h)		;b69a   ; de donde
	jr o_takeout_1		;b69d
o_takeout:		; Saca el objeto A de otro
	call este_es_el_objeto		;b69f   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	inc bc			;b6a2
	ld a,(bc)			;b6a3   ; de donde
o_takeout_1:
	ld h,a			;b6a4
	ld a,(de)			;b6a5
	ld l,019h		;b6a6
	cp 0fdh		;b6a8
	jp nc,dice_y_acaba		;b6aa
	cp h			;b6ad   ; esta dentro?
	jr nz,o_takeout_2		;b6ae
	ld a,h			;b6b0   ; esta dentro?
	push de			;b6b1
	call donde_esta		;b6b2   ; donde esta ese
	pop de			;b6b5
	cp 0fdh		;b6b6   ; donde esta ese
	jp nc,coge_si_cabe		;b6b8
	jp mira_lo_que_pesa		;b6bb   ; mira si se puede con el
o_takeout_2:
	ld l,02dh		;b6be
	cp (ix+026h)		;b6c0   ; la 38: la localidad
	ld a,h			;b6c3
	jr z,o_takeout_4		;b6c4   ; "en" o "de"
o_takeout_3:
	ld l,034h		;b6c6
o_takeout_4:
	call dice_el_sitio		;b6c8   ; escribe el mensaje L y el nombre del objeto A
	jp dice_y_acaba		;b6cb   ; el mensaje del sistema L, y se acaba
dice_el_sitio:		; Escribe el mensaje L y el nombre del objeto A
	push af			;b6ce
	call mensaje_del_sistema		;b6cf   ; el mensaje del sistema L
	pop af			;b6d2
	set 4,(ix-003h)		;b6d3   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	set 5,(ix-003h)		;b6d7   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	call nombre_del_objeto		;b6db   ; escribe el nombre del objeto A cambiando "un" por "el"
	ld l,033h		;b6de
	ret			;b6e0
o_whato:		; Busca el objeto que nombra la orden
	push bc			;b6e1
	ld b,0fdh		;b6e2
	call busca_en_dos_sitios		;b6e4   ; busca el objeto que nombra la orden, por orden de sitios
o_whato_1:
	pop bc			;b6e7
	jp orden_hecha_0		;b6e8   ; sin el
o_reset:		; Los objetos, a su sitio
	push bc			;b6eb
	ld hl,(00118h)		;b6ec   ; donde empieza cada uno
coloca_objetos:		; Cada objeto, donde dice la base de datos
	ld de,0d19bh		;b6ef   ; donde esta cada objeto
coloca_objetos_1:
	ld a,(hl)			;b6f2
	ldi		;b6f3
	cp 0feh		;b6f5   ; 254: encima
	jr c,coloca_objetos_1		;b6f7   ; 255: se acabo la lista
	jr nz,o_whato_1		;b6f9
	inc (ix+001h)		;b6fb   ; uno mas
	jr coloca_objetos_1		;b6fe
o_notdone:		; Acaba el proceso, como si no se hubiera hecho nada
	res 4,(ix-001h)		;b700   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	pop hl			;b704
	jp se_acaba_el_proceso		;b705   ; vuelve al que lo llamo, o a DOALL
o_move:		; Lleva la marca A por la conexion del verbo
	push bc			;b708
	ld a,(hl)			;b709
	push hl			;b70a
	ld hl,00104h		;b70b   ; cuantas localidades hay
	cp (hl)			;b70e
	call c,busca_conexion		;b70f   ; C, la hay
	pop hl			;b712
	pop bc			;b713
	jp nc,condicion_falsa		;b714
	ld (hl),a			;b717
	jp orden_hecha		;b718   ; con un parametro
o_isdone:		; Cierta si el ultimo proceso ha hecho algo
	bit 4,(ix-001h)		;b71b   ; el bit 4 del estado: se ha hecho algo
	jp nz,condicion_cierta		;b71f
	jp condicion_falsa		;b722   ; no se cumple
o_isndone:		; Cierta si no ha hecho nada
	bit 4,(ix-001h)		;b725   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp nz,condicion_falsa		;b729
	jp condicion_cierta		;b72c   ; se cumple
o_skip:		; Salta A filas; de 128 en adelante, hacia atras
	ld h,000h		;b72f
	ld l,a			;b731   ; cuantas filas, con su signo
	sla l		;b732   ; cuatro bytes por fila
	jr nc,o_skip_1		;b734
	dec h			;b736   ; hacia atras
o_skip_1:
	add hl,hl			;b737
	pop de			;b738   ; la fila siguiente
	add hl,de			;b739   ; mas lo que se salta
	jp fila_siguiente		;b73a   ; la fila siguiente del proceso
o_synonym:		; Cambia el verbo y el nombre de la orden
	cp 0ffh		;b73d   ; 255: se queda el que hay
	jr z,o_synonym_1		;b73f
	ld (0d0bch),a		;b741   ; el verbo
o_synonym_1:
	inc bc			;b744   ; el nombre
	ld a,(bc)			;b745
	cp 0ffh		;b746
	jr z,o_synonym_2		;b748
	ld (0d0bdh),a		;b74a   ; y lo cambia
o_synonym_2:
	jp orden_hecha		;b74d   ; con un parametro
o_setco:		; El objeto A, como si se hubiera nombrado
	call este_es_el_objeto		;b750   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	jp orden_hecha		;b753   ; con un parametro
o_space:		; Un espacio
	ld a,020h		;b756
	call escribe_letra		;b758   ; la letra A
	jp orden_hecha_0		;b75b   ; sin el
o_hasat:		; Cierta si esta puesto el bit A de las marcas 59 hacia abajo
	call mira_bit		;b75e   ; mira el bit
	jp nz,cierta_salta_uno		;b761
	jp condicion_falsa		;b764   ; no se cumple
o_hasnat:		; Cierta si no lo esta
	call mira_bit		;b767   ; mira el bit
	jp nz,condicion_falsa		;b76a
	jp cierta_salta_uno		;b76d
o_no_existe:		; Las ordenes 101, 120, 122 y 124: error 5
	ld d,005h		;b770
	jp error_d		;b772   ; el error D del juego

; ----------------------------------------------------------------------
; DATOS tabla_de_ordenes: Las 128 rutinas, por su numero
;   0xb775..0xb875  (256 bytes)
DATA_tabla_de_ordenes:
	defw 0b197h,0b19eh,0b1a5h,0b1aeh,0b1b7h,0b1c3h,0b1cfh,0b1d6h	; b775
	defw 0b1ddh,0b1e4h,0b1ebh,0b1f3h,0b1f9h,0b202h,0b21fh,0b22bh	; b785
	defw 0b237h,0b23fh,0bf0bh,0b3c7h,0b253h,0b268h,0b28fh,0b297h	; b795
	defw 0b29bh,0bf94h,0bfb5h,0b47ch,0be33h,0b2a3h,0b2abh,0b2c3h	; b7a5
	defw 0b329h,0b388h,0b351h,0b3b8h,0b73dh,0b3c2h,0b3d0h,0b366h	; b7b5
	defw 0b2d4h,0b32fh,0b394h,0b3fbh,0b40bh,0b417h,0b4a4h,0b42bh	; b7c5
	defw 0b42fh,0b43ah,0b444h,0b45fh,0b477h,0b484h,0b3ddh,0b48ah	; b7d5
	defw 0b750h,0b756h,0b75eh,0b767h,0b504h,0bf03h,0bf5ah,0bf6ah	; b7e5
	defw 0bf14h,0bf17h,0bf1eh,0bf38h,0b244h,0b249h,0b24eh,0b4f8h	; b7f5
	defw 0b4feh,0b511h,0b528h,0b536h,0b209h,0b3d4h,0beb4h,0b20eh	; b805
	defw 0b215h,0be0fh,0becch,0b578h,0be1eh,0b5c9h,0b582h,0b588h	; b815
	defw 0b497h,0b624h,0b64eh,0b69fh,0b5c2h,0b5a0h,0b632h,0b639h	; b825
	defw 0b5abh,0be59h,0be6dh,0be91h,0b6e1h,0b770h,0b4b1h,0b700h	; b835
	defw 0b643h,0b67ch,0b708h,0bee8h,0b56eh,0bebch,0b282h,0bf40h	; b845
	defw 0b226h,0b21ah,0b71bh,0b725h,0b72fh,0b27bh,0be84h,0b4e2h	; b855
	defw 0b770h,0b4c4h,0b770h,0b4bah,0b770h,0b4e1h,0b44fh,0b6ebh	; b865

; ======================================================================
; CODIGO 0xb875..0xbdcc  (1367 bytes)
; ======================================================================


mira_bit:		; Mira el bit A: los tres de abajo dicen cual, y los demas en que marca, contando hacia atras desde la 59
	ld h,a			;b875
	rrca			;b876
	rrca			;b877
	rrca			;b878
	and 01fh		;b879
	ld l,a			;b87b
	ld a,03bh		;b87c   ; 59
	sub l			;b87e
	ld (0b88fh),a		;b87f   ; la marca, dentro de la instruccion de 0xB88D
	ld a,h			;b882
	rlca			;b883
	rlca			;b884
	rlca			;b885
	and 038h		;b886   ; y el bit
	or 046h		;b888   ; 0x46: bit n,(ix+d)
	ld (0b890h),a		;b88a   ; tambien dentro
	defb 0ddh,0cbh,000h,000h	;rlc (ix+000h) & ld b,(ix+000h)		;b88d   ; bit n,(ix+d), con los dos bytes que se acaban de poner
	ret			;b891

; ----------------------------------------------------------------------
; ===== OBJETOS =====
; ----------------------------------------------------------------------
peso_que_llevas:		; En H, lo que pesan los objetos que llevas y los puestos
	xor a			;b892
	push hl			;b893
	push de			;b894
	push bc			;b895
	ld bc,(00102h)		;b896   ; la palabra vacia
	ld c,a			;b89a
	ld de,0d19bh		;b89b   ; donde esta cada objeto
peso_que_llevas_1:
	push af			;b89e
	ld a,(de)			;b89f
	cp 0fdh		;b8a0   ; encima o puesto
	ld l,c			;b8a2
	ld h,000h		;b8a3
	call nc,peso_de_objeto_1		;b8a5   ; con lo que tenga dentro
	pop af			;b8a8
	add a,h			;b8a9
	jr nc,peso_que_llevas_2		;b8aa
	ld a,0ffh		;b8ac
	jr peso_que_llevas_3		;b8ae   ; el siguiente
peso_que_llevas_2:
	inc c			;b8b0
	inc de			;b8b1   ; el siguiente
	djnz peso_que_llevas_1		;b8b2
peso_que_llevas_3:
	pop bc			;b8b4
	pop de			;b8b5
	pop hl			;b8b6
	ret			;b8b7
peso_de_objeto:		; Lo que pesa el objeto L, con lo que lleve dentro
	ld l,a			;b8b8   ; el objeto
peso_de_objeto_1:
	ex de,hl			;b8b9
	xor a			;b8ba
	ld d,a			;b8bb
	ld (0cfa4h),a		;b8bc   ; cuantos van, uno dentro de otro
	call pesa_con_lo_de_dentro		;b8bf
	ex de,hl			;b8c2
	ld a,l			;b8c3
	ret			;b8c4
pesa_con_lo_de_dentro:
	push hl			;b8c5
	push de			;b8c6
	push bc			;b8c7
	call ficha_del_peso		;b8c8   ; el peso y las clases del objeto E
	and 07fh		;b8cb   ; seis bits
	add a,0c0h		;b8cd
	res 6,a		;b8cf
	res 7,a		;b8d1
	jr nc,pesa_con_lo_de_dentro_4		;b8d3
	and 03fh		;b8d5
	jr z,pesa_con_lo_de_dentro_3		;b8d7   ; pesa cero, y no cuenta lo de dentro
	ld c,a			;b8d9   ; lo que pesa
	ld a,(0cfa4h)		;b8da   ; uno mas adentro
	inc a			;b8dd
	ld (0cfa4h),a		;b8de   ; guarda cuantos objetos van, uno dentro de otro
	cp 00ah		;b8e1   ; diez como mucho
	jr z,pesa_con_lo_de_dentro_2		;b8e3
	ld a,c			;b8e5   ; su peso
	ld bc,(00102h)		;b8e6   ; B, cuantos objetos hay
	ld c,e			;b8ea
	ld e,000h		;b8eb
	ld d,a			;b8ed
	ld hl,0d19bh		;b8ee   ; donde esta cada objeto
pesa_con_lo_de_dentro_1:
	ld a,(hl)			;b8f1   ; donde esta cada uno
	cp c			;b8f2   ; lo que hay dentro
	call z,pesa_con_lo_de_dentro		;b8f3
	inc hl			;b8f6
	inc e			;b8f7
	djnz pesa_con_lo_de_dentro_1		;b8f8
pesa_con_lo_de_dentro_2:
	ld hl,0cfa4h		;b8fa   ; uno menos
	dec (hl)			;b8fd
	ld a,d			;b8fe
pesa_con_lo_de_dentro_3:
	scf			;b8ff
pesa_con_lo_de_dentro_4:
	pop bc			;b900
	pop de			;b901
	pop hl			;b902
	push af			;b903
	add a,d			;b904   ; con el tope en 255
	ld d,a			;b905
	jr nc,pesa_con_lo_de_dentro_5		;b906
	ld d,0ffh		;b908
pesa_con_lo_de_dentro_5:
	pop af			;b90a
	ret			;b90b
o_255_es_aqui:		; Un 255 quiere decir la localidad donde se esta
	cp 0ffh		;b90c
	ret nz			;b90e
	ld a,(0d0c1h)		;b90f   ; la localidad
	ret			;b912
se_puede_poner:		; C, el objeto se puede poner
	push de			;b913
	ld e,(ix+033h)		;b914   ; la 51: el ultimo objeto
	call ficha_del_peso		;b917   ; el peso y las clases del objeto E
	pop de			;b91a
	ld l,028h		;b91b
	rlca			;b91d
	ret			;b91e
ficha_del_peso:		; El peso y las clases del objeto E
	ld d,000h		;b91f
	ld hl,(0011ch)		;b921   ; el peso de cada objeto
	add hl,de			;b924
	ld a,(hl)			;b925
	ret			;b926
donde_esta:		; Donde esta el objeto A
	ld e,a			;b927
	ld d,000h		;b928
donde_esta_1:
	ld hl,0d19bh		;b92a   ; donde esta cada objeto
	add hl,de			;b92d
	ld a,(hl)			;b92e
	ret			;b92f
busca_lo_que_llevas:		; Busca el objeto entre lo que llevas; Z, no
	push bc			;b930
	ld b,0fdh		;b931
	call busca_en_dos_sitios		;b933   ; busca el objeto que nombra la orden, por orden de sitios
	pop bc			;b936
	ld l,01ch		;b937
	ret			;b939
busca_en_dos_sitios:		; Busca el objeto que nombra la orden, por orden de sitios
	ld a,0feh		;b93a
busca_en_dos_sitios_1:
	ld c,(ix+026h)		;b93c   ; la 38: la localidad
busca_en_dos_sitios_2:
	ld (0d0ceh),a		;b93f   ; guarda el ultimo objeto
	ld a,(0d0bdh)		;b942   ; el primer nombre
	inc a			;b945
	scf			;b946
	jr z,busca_en_dos_sitios_3		;b947   ; 255: no se ha nombrado ninguno
	push bc			;b949
	ld b,(ix+033h)		;b94a   ; la 51: el ultimo objeto
	call busca_en_un_sitio		;b94d   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_4		;b950
	pop bc			;b952
	call busca_en_un_sitio		;b953   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_5		;b956
	ld b,c			;b958
	call busca_en_un_sitio		;b959   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_5		;b95c
	ld b,0ffh		;b95e
	call busca_en_un_sitio		;b960   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_6		;b963   ; en ningun sitio
busca_en_dos_sitios_3:
	ld a,0ffh		;b965   ; en ningun sitio
	jr este_es_el_objeto		;b967   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
busca_en_dos_sitios_4:
	pop bc			;b969   ; esta
busca_en_dos_sitios_5:
	or a			;b96a
busca_en_dos_sitios_6:
	dec hl			;b96b
	ex de,hl			;b96c   ; esta
	dec hl			;b96d
	ld a,l			;b96e
	jr este_es_el_objeto		;b96f   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
busca_en_un_sitio:		; Busca el objeto en el sitio B; C, esta
	ld e,000h		;b971
busca_en_un_sitio_1:
	call busca_nombre_1		;b973
	ret nc			;b976
	call mismo_adjetivo		;b977   ; mira que el adjetivo coincida
	pop hl			;b97a
	jr nz,busca_en_un_sitio_1		;b97b
	scf			;b97d
	ret			;b97e
mismo_adjetivo:		; Mira que el adjetivo coincida; Z, si
	cp (ix+022h)		;b97f   ; la 34: el primer nombre
	ret nz			;b982
	ld a,(0d0beh)		;b983   ; su adjetivo
	cp 0ffh		;b986
	ret z			;b988
	inc hl			;b989
	cp (hl)			;b98a
	ret			;b98b
este_es_el_objeto:		; Apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	push af			;b98c
	push hl			;b98d
	push de			;b98e
	ld hl,00000h		;b98f
	ld (0d0d1h),hl		;b992   ; guarda donde esta el objeto
	ld (0d0d3h),hl		;b995   ; guarda si guarda cosas y si se puede poner
	ld (0d0d5h),hl		;b998   ; todo a cero, y las dos ultimas tambien
	ld e,a			;b99b
	ld (0d0ceh),a		;b99c   ; guarda el ultimo objeto
	cp 0ffh		;b99f
	jr z,este_es_el_objeto_1		;b9a1
	ld hl,00103h		;b9a3   ; cuantos objetos hay
	cp (hl)			;b9a6   ; no hay tantos: error
	jr nc,este_es_el_objeto_2		;b9a7
	call ficha_del_peso		;b9a9   ; el peso y las clases del objeto E
	rla			;b9ac   ; el bit 7: se puede poner
	rr (ix+039h)		;b9ad   ; la 57: 128, se puede poner
	rla			;b9b1   ; el 6: guarda cosas
	rr (ix+038h)		;b9b2   ; la 56: 128, guarda cosas
	call donde_esta_1		;b9b6
	ld (0d0d1h),a		;b9b9   ; guarda donde esta el objeto
	ex de,hl			;b9bc
	call peso_de_objeto_1		;b9bd
	ld (ix+037h),h		;b9c0   ; la 55: lo que pesa
	ld h,000h		;b9c3   ; el numero del objeto
	ex de,hl			;b9c5
	ld hl,(0011eh)		;b9c6   ; las clases de cada objeto: solo las hay en la version 2
	add hl,de			;b9c9   ; dos bytes por objeto
	add hl,de			;b9ca
	ld a,(hl)			;b9cb
	ld (0d0d6h),a		;b9cc   ; la marca 59
	inc hl			;b9cf
	ld a,(hl)			;b9d0
	ld (0d0d5h),a		;b9d1   ; y la 58
este_es_el_objeto_1:
	pop de			;b9d4
	pop hl			;b9d5
	pop af			;b9d6
	ret			;b9d7
este_es_el_objeto_2:
	pop de			;b9d8
	pop hl			;b9d9
	pop af			;b9da
	pop af			;b9db
	ld d,000h		;b9dc
	jp error_d		;b9de   ; el error D del juego
busca_nombre:		; El objeto siguiente que se llame asi; C, lo hay
	ld b,a			;b9e1
busca_nombre_1:
	ld hl,0d19bh		;b9e2   ; donde esta cada objeto
	ld d,000h		;b9e5
	add hl,de			;b9e7
busca_nombre_2:
	ld a,(00103h)		;b9e8   ; cuantos objetos hay
	cp e			;b9eb
	ret z			;b9ec
	ld a,b			;b9ed
	inc de			;b9ee
	cp 0ffh		;b9ef
	jr z,busca_nombre_3		;b9f1
	cp (hl)			;b9f3
busca_nombre_3:
	inc hl			;b9f4
	jr nz,busca_nombre_2		;b9f5
	ex (sp),hl			;b9f7
	push hl			;b9f8
	push de			;b9f9
	dec e			;b9fa
	ld hl,(0011ah)		;b9fb   ; el nombre de cada objeto
	add hl,de			;b9fe
	add hl,de			;b9ff
	ld a,(hl)			;ba00
	cp 0ffh		;ba01
	pop de			;ba03
	ret c			;ba04   ; sin adjetivo, vale
	pop hl			;ba05
	ex (sp),hl			;ba06
	jr busca_nombre_2		;ba07
lista_objetos:		; "Aqui hay...", con comas y una "y" al final
	push bc			;ba09
	ld bc,00000h		;ba0a
	push bc			;ba0d
	res 7,(ix+035h)		;ba0e   ; la 53: como se listan los objetos
	res 4,(ix-003h)		;ba12   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	set 5,(ix-003h)		;ba16   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
lista_objetos_1:
	ld hl,0d19bh		;ba1a   ; donde esta cada objeto
	add hl,bc			;ba1d   ; donde esta el objeto C
	ld a,(hl)			;ba1e
	cp 0ffh		;ba1f   ; se acabaron
	jr z,uno_de_la_lista_3		;ba21
	cp d			;ba23   ; es del sitio que se lista?
	jr nz,lista_objetos_4		;ba24
	ld h,c			;ba26
	ld l,000h		;ba27
	ex (sp),hl			;ba29
	push hl			;ba2a
	pop af			;ba2b
	bit 7,(ix+035h)		;ba2c   ; el primero?
	jr nz,lista_objetos_3		;ba30
	set 7,(ix+035h)		;ba32   ; la 53: como se listan los objetos
	bit 1,(ix-001h)		;ba36   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr z,lista_objetos_2		;ba3a   ; "aqui hay", si toca
	ld l,001h		;ba3c
	call mensaje_del_sistema		;ba3e   ; el mensaje del sistema L
	bit 6,(ix+035h)		;ba41   ; la 53: como se listan los objetos
	call z,salto_de_linea		;ba45   ; en columna o seguidos
lista_objetos_2:
	ex (sp),hl			;ba48
	ld l,001h		;ba49
	ex (sp),hl			;ba4b
	jr lista_objetos_4		;ba4c
lista_objetos_3:
	call uno_de_la_lista		;ba4e   ; un objeto de la lista, con su coma si toca
lista_objetos_4:
	inc bc			;ba51
	jr lista_objetos_1		;ba52
uno_de_la_lista:		; Un objeto de la lista, con su coma si toca
	bit 6,(ix+035h)		;ba54   ; la 53: como se listan los objetos
	jr nz,uno_de_la_lista_1		;ba58
	ld l,a			;ba5a
	call sitio_del_objeto_1		;ba5b
	jp con_salto_detras		;ba5e
uno_de_la_lista_1:
	jr c,uno_de_la_lista_2		;ba61
	push af			;ba63
	ld l,02eh		;ba64   ; la coma
	call mensaje_del_sistema		;ba66   ; el mensaje del sistema L
	pop af			;ba69
uno_de_la_lista_2:
	jp nombre_del_objeto		;ba6a   ; escribe el nombre del objeto A cambiando "un" por "el"
uno_de_la_lista_3:
	pop af			;ba6d
	pop bc			;ba6e
	bit 7,(ix+035h)		;ba6f   ; la 53: como se listan los objetos
	jr z,fin_de_la_lista_1		;ba73
	bit 6,(ix+035h)		;ba75   ; la 53: como se listan los objetos
	jr z,uno_de_la_lista		;ba79
	jr c,uno_de_la_lista_4		;ba7b
	push af			;ba7d
	ld l,02fh		;ba7e   ; la "y"
	call mensaje_del_sistema		;ba80   ; el mensaje del sistema L
	pop af			;ba83
	scf			;ba84
uno_de_la_lista_4:
	call uno_de_la_lista		;ba85   ; un objeto de la lista, con su coma si toca
fin_de_la_lista:		; El punto final
	ld l,030h		;ba88   ; y el punto
	jp mensaje_del_sistema		;ba8a   ; "nada"
fin_de_la_lista_1:
	bit 1,(ix-001h)		;ba8d   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ret nz			;ba91
	ld l,035h		;ba92
	jp mensaje_del_sistema		;ba94   ; el mensaje del sistema L
busca_conexion:		; C, la hay: en A, a donde lleva
	ld hl,(00114h)		;ba97   ; las conexiones
	ld c,a			;ba9a   ; dos bytes por localidad
	ld b,000h		;ba9b
	add hl,bc			;ba9d   ; dos bytes por localidad
	add hl,bc			;ba9e
	ld e,(hl)			;ba9f
	inc hl			;baa0
	ld d,(hl)			;baa1
	ex de,hl			;baa2
busca_conexion_1:
	ld a,(hl)			;baa3
	cp 0ffh		;baa4   ; 255: no hay mas
	ret z			;baa6
	cp (ix+021h)		;baa7   ; es la palabra?
	inc hl			;baaa   ; la palabra siguiente
	ld a,(hl)			;baab
	scf			;baac
	ret z			;baad
	inc hl			;baae
	jr busca_conexion_1		;baaf

; ----------------------------------------------------------------------
; ===== LEER LO QUE ESCRIBE EL JUGADOR =====
; ----------------------------------------------------------------------
lee_entre_comillas:		; PARSE: lo que se le dice a alguien
	ld hl,(0cfd4h)		;bab1   ; donde empieza lo que va entre comillas
	ld a,l			;bab4
	or h			;bab5
	jr z,palabra_a_palabra_2		;bab6   ; no hay comillas
	ld d,001h		;bab8
	xor a			;baba
	jr marcas_de_la_frase		;babb   ; pone a 255 las marcas de la frase
lee_orden:		; Saca de la frase el verbo, los nombres, los adjetivos y lo demas
	bit 2,(ix-001h)		;babd   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr z,lee_orden_1		;bac1
	ld hl,(0cfd2h)		;bac3   ; por donde va la frase
	ld a,(hl)			;bac6
	cp 00dh		;bac7
lee_orden_1:
	push af			;bac9
	scf			;baca   ; y pide otra linea
	call z,pide_linea		;bacb   ; y pide otra linea
	jr nc,marcas_de_la_frase_2		;bace
	ld (0cfd2h),hl		;bad0   ; guarda por donde va la frase
	pop af			;bad3
	ld de,00000h		;bad4
	ld (0cfd4h),de		;bad7   ; guarda donde empieza lo que va entre comillas
marcas_de_la_frase:		; Pone a 255 las marcas de la frase
	ld (ix-002h),d		;badb   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	ld de,0ffffh		;bade
	ld a,e			;bae1
	jr nz,marcas_de_la_frase_1		;bae2
	ld (0d0bch),a		;bae4   ; guarda el verbo
	ld (0d0bfh),a		;bae7   ; guarda el adverbio
marcas_de_la_frase_1:
	ld (0d0bdh),de		;baea   ; el nombre y su adjetivo
	ld (0d0c6h),de		;baee   ; el segundo y el suyo
	ld (0d0c8h),a		;baf2   ; guarda su adjetivo
	jr palabra_a_palabra_1		;baf5
marcas_de_la_frase_2:
	pop af			;baf7
	set 7,(ix+031h)		;baf8   ; se ha acabado el tiempo: el bit 7 de la 49
	jr palabra_a_palabra_2		;bafc
palabra_a_palabra:
	inc hl			;bafe
palabra_a_palabra_1:
	call salta_espacios		;baff   ; salta los espacios
	cp 022h		;bb02   ; una comilla: lo que sigue es para otro
	jr z,palabra_a_palabra_2		;bb04
	call es_letra_1		;bb06
	jr c,palabra_a_palabra_4		;bb09
	cp 00dh		;bb0b   ; el final de la linea
	jr nz,palabra_a_palabra		;bb0d
	bit 2,(ix-001h)		;bb0f   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr z,palabra_a_palabra_2		;bb13
	res 2,(ix-001h)		;bb15   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr lee_orden		;bb19
palabra_a_palabra_2:
	res 2,(ix-001h)		;bb1b   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	scf			;bb1f
	ret			;bb20
palabra_a_palabra_3:
	pop hl			;bb21
palabra_a_palabra_4:
	call busca_palabra		;bb22   ; las cinco primeras letras, en el vocabulario
	or a			;bb25
	jp nz,clase_de_palabra		;bb26
palabra_a_palabra_5:
	call es_letra		;bb29   ; C, es una letra
	jr c,palabra_a_palabra_4		;bb2c
	cp 022h		;bb2e
	jr nz,fin_de_frase		;bb30
	bit 0,(ix-002h)		;bb32   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,fin_de_frase		;bb36
	ld de,(0cfd4h)		;bb38   ; lo que va entre comillas
	ld a,d			;bb3c
	or e			;bb3d
	jr nz,palabra_a_palabra_2		;bb3e
	inc hl			;bb40
	ld (0cfd4h),hl		;bb41   ; guarda donde empieza lo que va entre comillas
palabra_a_palabra_6:
	ld a,(hl)			;bb44
	cp 00dh		;bb45
	jr z,palabra_a_palabra_2		;bb47
	inc hl			;bb49
	cp 022h		;bb4a   ; la segunda comilla
	jr nz,palabra_a_palabra_6		;bb4c
	call salta_espacios		;bb4e   ; salta los espacios
	jr palabra_a_palabra_5		;bb51
fin_de_frase:
	set 2,(ix-001h)		;bb53   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	bit 0,(ix-002h)		;bb57   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,fin_de_frase_1		;bb5b
	ld (0cfd2h),hl		;bb5d   ; guarda por donde va la frase
	jr fin_de_frase_2		;bb60
fin_de_frase_1:
	ld (0cfd4h),hl		;bb62   ; guarda donde empieza lo que va entre comillas
fin_de_frase_2:
	ld a,(hl)			;bb65
	cp 00dh		;bb66
	jr nz,fin_de_frase_3		;bb68   ; no hay mas ordenes
	res 2,(ix-001h)		;bb6a   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
fin_de_frase_3:
	bit 1,(ix-002h)		;bb6e   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,guarda_el_pronombre		;bb72
	ld a,(0d0bdh)		;bb74   ; el primer nombre
	cp 0ffh		;bb77
	jr z,palabra_a_palabra_2		;bb79
	cp 028h		;bb7b   ; de la 20 en adelante no valen como verbo
	ret nc			;bb7d
	ld (0d0bch),a		;bb7e   ; guarda el verbo
	or a			;bb81
	ret			;bb82
guarda_el_pronombre:
	bit 5,(ix-002h)		;bb83   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,guarda_el_pronombre_1		;bb87
	ld a,0ffh		;bb89
	ld (0d0bfh),a		;bb8b   ; guarda el adverbio
guarda_el_pronombre_1:
	ld de,(0d0c7h)		;bb8e   ; el segundo nombre
	call guarda_el_pronombre_2		;bb92
	ld de,(0d0bdh)		;bb95   ; el del segundo nombre
guarda_el_pronombre_2:
	ld a,e			;bb99
	cp 0ffh		;bb9a
	jr z,guarda_el_pronombre_3		;bb9c
	cp 032h		;bb9e   ; los nombres de menos de 50 no cuentan para el pronombre
	jr c,guarda_el_pronombre_3		;bba0
	ld (0d0c9h),de		;bba2   ; el pronombre sera este
guarda_el_pronombre_3:
	xor a			;bba6
	ret			;bba7
clase_de_palabra:		; Que hacer segun sea verbo, adverbio, nombre...
	ld e,a			;bba8
	ld a,(bc)			;bba9
	cp 005h		;bbaa   ; 5: conjuncion, se acaba la frase
	jr z,fin_de_frase		;bbac
	or a			;bbae
	jr nz,es_adverbio		;bbaf
	bit 1,(ix-002h)		;bbb1   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jp nz,palabra_a_palabra_4		;bbb5
	ld (ix+021h),e		;bbb8   ; la marca 33: el verbo
	set 1,(ix-002h)		;bbbb   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
acaba_en_lo:		; Los verbos que acaban en LO, LA, LOS o LAS llevan dentro el nombre de antes
	push hl			;bbbf
	ld hl,(0cfddh)		;bbc0   ; donde acaba la palabra
	dec hl			;bbc3
	ld a,(hl)			;bbc4
	cp 053h		;bbc5   ; la "s" del plural
	jr nz,acaba_en_lo_1		;bbc7
	dec hl			;bbc9
	ld a,(hl)			;bbca
acaba_en_lo_1:
	cp 041h		;bbcb   ; "a" u "o"
	jr z,acaba_en_lo_2		;bbcd
	cp 04fh		;bbcf
	jr nz,acaba_en_lo_3		;bbd1
acaba_en_lo_2:
	dec hl			;bbd3
	ld a,(hl)			;bbd4
	cp 04ch		;bbd5   ; y una "l" delante
	ld a,006h		;bbd7   ; y se lee otra vez, como nombre
acaba_en_lo_3:
	pop hl			;bbd9
	jr z,es_nombre		;bbda
	jp palabra_a_palabra_4		;bbdc
es_adverbio:
	cp 001h		;bbdf
	jr nz,es_preposicion		;bbe1
	bit 5,(ix-002h)		;bbe3   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jp nz,palabra_a_palabra_4		;bbe7
	ld (ix+024h),e		;bbea   ; la 36: el adverbio
	set 5,(ix-002h)		;bbed   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jp palabra_a_palabra_4		;bbf1
es_preposicion:
	cp 004h		;bbf4
	jr nz,es_nombre		;bbf6
	ld a,(0d0c6h)		;bbf8   ; solo cuenta la primera
	cp 0ffh		;bbfb
	jp nz,palabra_a_palabra_4		;bbfd
	ld (ix+02bh),e		;bc00   ; la 43: la preposicion
	jp palabra_a_palabra_4		;bc03
es_nombre:
	push hl			;bc06
	ld hl,0d099h		;bc07   ; el estado de la frase
	bit 2,(hl)		;bc0a
	jr nz,es_nombre_3		;bc0c
	cp 003h		;bc0e   ; adjetivo
	jr z,es_nombre_2		;bc10
	cp 002h		;bc12   ; nombre
	jr z,es_nombre_1		;bc14
	ld a,(0d0c9h)		;bc16   ; pronombre
	cp 0ffh		;bc19
	jr z,es_nombre_2		;bc1b   ; pronombre
	ld e,a			;bc1d
	ld a,(0d0cah)		;bc1e   ; su adjetivo
	ld (0d0beh),a		;bc21   ; guarda su adjetivo
	set 6,(hl)		;bc24
es_nombre_1:
	ld a,e			;bc26
	ld (0d0bdh),a		;bc27   ; el nombre
	set 2,(hl)		;bc2a
es_nombre_2:
	jp palabra_a_palabra_3		;bc2c
es_nombre_3:
	bit 6,(hl)		;bc2f
	jr nz,segundo_nombre		;bc31
	set 6,(hl)		;bc33
	cp 003h		;bc35
	jr nz,segundo_nombre		;bc37
	ld (ix+023h),e		;bc39   ; la 35: su adjetivo
	jr es_nombre_2		;bc3c
segundo_nombre:
	bit 3,(hl)		;bc3e
	jr nz,segundo_nombre_2		;bc40
	cp 003h		;bc42
	jr z,es_nombre_2		;bc44
	cp 002h		;bc46
	jr z,segundo_nombre_1		;bc48
	ld a,(0d0c9h)		;bc4a   ; el pronombre
	cp 0ffh		;bc4d
	jr z,es_nombre_2		;bc4f
	ld e,a			;bc51
	ld a,(0d0cah)		;bc52   ; su adjetivo
	ld (0d0c8h),a		;bc55   ; guarda su adjetivo
	set 7,(hl)		;bc58
segundo_nombre_1:
	ld a,e			;bc5a
	ld (0d0c7h),a		;bc5b   ; y el segundo
	set 3,(hl)		;bc5e
	jr es_nombre_2		;bc60
segundo_nombre_2:
	bit 7,(hl)		;bc62
	jr nz,es_nombre_2		;bc64
	set 7,(hl)		;bc66
	cp 003h		;bc68
	jr nz,es_nombre_2		;bc6a
	ld (ix+02dh),e		;bc6c   ; la 45: su adjetivo
	jr es_nombre_2		;bc6f
busca_palabra:		; Las cinco primeras letras, en el vocabulario
	ld a,0dfh		;bc71
	ld de,0cf9dh		;bc73   ; donde se junta
	ld b,005h		;bc76   ; cinco letras
busca_palabra_1:
	dec de			;bc78
	ld (de),a			;bc79
	djnz busca_palabra_1		;bc7a
	ld b,005h		;bc7c
busca_palabra_2:
	call es_letra		;bc7e   ; de cinco en cinco
	jr nc,busca_palabra_4		;bc81
	cpl			;bc83   ; con los bits al reves, como el vocabulario
	ld (de),a			;bc84
	inc de			;bc85
	inc hl			;bc86
	djnz busca_palabra_2		;bc87   ; las demas letras se saltan
busca_palabra_3:
	call es_letra		;bc89   ; C, es una letra
	inc hl			;bc8c   ; las demas letras se saltan
	jr c,busca_palabra_3		;bc8d
	dec hl			;bc8f
busca_palabra_4:
	ld (0cfddh),hl		;bc90   ; guarda donde acaba la palabra
	call salta_espacios		;bc93   ; salta los espacios
	ld bc,(00116h)		;bc96   ; el vocabulario
	push hl			;bc9a
busca_palabra_5:
	ld hl,0cf98h		;bc9b   ; las cinco letras de la palabra
	res 5,(ix-001h)		;bc9e   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
compara_palabra:
	ld d,005h		;bca2
compara_palabra_1:
	ld a,(bc)			;bca4
	or a			;bca5
	jr nz,compara_palabra_2		;bca6   ; un cero: no esta
	pop hl			;bca8
	ret			;bca9
compara_palabra_2:
	cp (hl)			;bcaa
	jr z,compara_palabra_3		;bcab
	set 5,(ix-001h)		;bcad   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
compara_palabra_3:
	inc bc			;bcb1
	inc hl			;bcb2
	dec d			;bcb3
	jr nz,compara_palabra_1		;bcb4
	bit 5,(ix-001h)		;bcb6   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr nz,compara_palabra_4		;bcba   ; no es esta: a la siguiente
	ld a,(bc)			;bcbc
	inc bc			;bcbd
	pop hl			;bcbe
	ret			;bcbf
compara_palabra_4:
	inc bc			;bcc0
	inc bc			;bcc1
	jr busca_palabra_5		;bcc2
salta_espacios:		; Salta los espacios
	ld a,(hl)			;bcc4
	cp 020h		;bcc5
	ret nz			;bcc7
	inc hl			;bcc8
	jr salta_espacios		;bcc9
es_letra:		; C, es una letra
	ld a,(hl)			;bccb   ; letras, cifras y las del espaniol
es_letra_1:
	call es_cifra		;bccc   ; NC, es una cifra
	ccf			;bccf
	ret c			;bcd0
	cp 015h		;bcd1   ; las letras con acento, de la 16 a la 31
	ccf			;bcd3
	ret nc			;bcd4
	cp 020h		;bcd5
	ret c			;bcd7
	cp 041h		;bcd8   ; de la A
	ccf			;bcda
	ret nc			;bcdb
	cp 05bh		;bcdc   ; a la Z
	ret			;bcde
es_cifra:		; NC, es una cifra
	cp 030h		;bcdf   ; del 0
	ret c			;bce1
	cp 03ah		;bce2   ; al 9
	ccf			;bce4
	ret			;bce5

; ----------------------------------------------------------------------
; ===== ESCRIBIR =====
; ----------------------------------------------------------------------
nombre_del_objeto:		; Escribe el nombre del objeto A cambiando "un" por "el"
	push hl			;bce6
	ld hl,00103h		;bce7   ; hay tantos?
	cp (hl)			;bcea
	jr nc,letra_del_nombre_2		;bceb
	call sitio_del_objeto		;bced   ; el nombre del objeto L
nombre_del_objeto_1:
	call letra_del_nombre		;bcf0   ; las dos primeras letras se saltan
	jr z,nombre_del_objeto_1		;bcf3
	bit 4,(ix-003h)		;bcf5   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	jr nz,nombre_del_objeto_2		;bcf9
	and 0dfh		;bcfb
	jr un_por_el_2		;bcfd
nombre_del_objeto_2:
	cp 0aah		;bcff   ; "U"
	jr z,nombre_del_objeto_3		;bd01
	cp 08ah		;bd03   ; "u"
	jr nz,un_por_el_2		;bd05
nombre_del_objeto_3:
	call letra_del_nombre		;bd07   ; y la "n"
	call letra_del_nombre		;bd0a   ; la letra siguiente del nombre
	jr nz,un_por_el		;bd0d
	push af			;bd0f
	ld a,065h		;bd10   ; "el"
	call letra_quiza_mayuscula		;bd12   ; escribe la letra, en mayuscula si toca
	ld a,06ch		;bd15
	call escribe_letra		;bd17   ; la letra A
	jr un_por_el_1		;bd1a
letra_quiza_mayuscula:		; Escribe la letra, en mayuscula si toca
	bit 5,(ix-003h)		;bd1c   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	jr nz,letra_quiza_mayuscula_1		;bd20
	and 0dfh		;bd22
letra_quiza_mayuscula_1:
	jp escribe_letra		;bd24   ; la letra A
un_por_el:
	push af			;bd27
	ld a,06ch		;bd28   ; "la"
	call letra_quiza_mayuscula		;bd2a   ; escribe la letra, en mayuscula si toca
un_por_el_1:
	pop af			;bd2d   ; la letra de antes
un_por_el_2:
	cpl			;bd2e
	call escribe_letra		;bd2f   ; la letra A
	call letra_del_nombre		;bd32   ; la letra siguiente del nombre
	jr un_por_el_2		;bd35
letra_del_nombre:		; La letra siguiente del nombre; Z, un espacio
	ld a,(hl)			;bd37
	cp 0f5h		;bd38   ; el final
	jr z,letra_del_nombre_1		;bd3a
	cp 0d1h		;bd3c   ; o un punto
	jr z,letra_del_nombre_1		;bd3e
	inc hl			;bd40
	cp 0dfh		;bd41
	ret			;bd43
letra_del_nombre_1:
	pop hl			;bd44
letra_del_nombre_2:
	pop hl			;bd45
	ret			;bd46
sitio_del_proceso:		; Donde empieza el proceso A
	ld l,a			;bd47
	push de			;bd48
	ld de,(0010ah)		;bd49   ; los procesos
	jr lee_de_la_tabla		;bd4d   ; la direccion L de la tabla DE
sitio_del_objeto:		; El nombre del objeto L
	ld l,a			;bd4f
sitio_del_objeto_1:
	push de			;bd50
	ld de,(0010ch)		;bd51   ; los nombres de los objetos
	jr lee_de_la_tabla		;bd55   ; la direccion L de la tabla DE
sitio_del_sistema:		; El mensaje del sistema L
	push de			;bd57
	ld de,(00112h)		;bd58   ; los mensajes del sistema
lee_de_la_tabla:		; La direccion L de la tabla DE
	ld h,000h		;bd5c   ; la entrada A de la tabla HL
	add hl,hl			;bd5e
	add hl,de			;bd5f
	ld e,(hl)			;bd60
	inc hl			;bd61
	ld d,(hl)			;bd62
	ex de,hl			;bd63
	pop de			;bd64
	ret			;bd65
al_azar:		; Un numero de 1 a 100 en H
	push af			;bd66
	push bc			;bd67
al_azar_1:
	ld bc,00865h		;bd68   ; por 101
	ld hl,00000h		;bd6b
	ld de,(0d07fh)		;bd6e   ; la semilla
	inc e			;bd72
	ld d,h			;bd73
al_azar_2:
	srl c		;bd74
	jr nc,al_azar_3		;bd76
	add hl,de			;bd78
al_azar_3:
	sla e		;bd79
	rl d		;bd7b
	djnz al_azar_2		;bd7d
	ld (0d07fh),hl		;bd7f   ; guarda la semilla del azar
	ld a,h			;bd82
	or a			;bd83   ; hasta que no sea cero
	jr z,al_azar_1		;bd84
	pop bc			;bd86
	pop af			;bd87
	ret			;bd88
escribe_byte:		; El numero E
	ld d,000h		;bd89
escribe_numero:		; El numero DE
	push hl			;bd8b
	push de			;bd8c
	res 1,(ix-003h)		;bd8d   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	ex de,hl			;bd91
	ld de,02710h		;bd92   ; de diez mil en diez mil
	call una_cifra		;bd95   ; una cifra
	ld de,003e8h		;bd98
	call una_cifra		;bd9b   ; una cifra
	ld de,00064h		;bd9e
	call una_cifra		;bda1   ; una cifra
	ld de,0000ah		;bda4
	call una_cifra		;bda7   ; una cifra
	ld a,l			;bdaa   ; la ultima, siempre
	add a,030h		;bdab
	call escribe_letra		;bdad   ; la letra A
	pop de			;bdb0
	pop hl			;bdb1   ; la ultima, siempre
	ret			;bdb2
una_cifra:		; Una cifra: las veces que cabe DE
	xor a			;bdb3
una_cifra_1:
	inc a			;bdb4
	or a			;bdb5
	sbc hl,de		;bdb6
	jr nc,una_cifra_1		;bdb8
	add hl,de			;bdba   ; lo que sobra
	dec a			;bdbb   ; uno de mas
	jr nz,una_cifra_2		;bdbc
	bit 1,(ix-003h)		;bdbe   ; los ceros de delante no se escriben
	ret z			;bdc2
una_cifra_2:
	set 1,(ix-003h)		;bdc3   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	add a,030h		;bdc7
	jp escribe_letra		;bdc9   ; la letra A

; ----------------------------------------------------------------------
; DATOS salto_de_linea_viejo: Dos instrucciones a las que nadie salta: llamar
;   a 0xBD57 y seguir en 0xBDD8
;   0xbdcc..0xbdd1  (5 bytes)
DATA_salto_de_linea_viejo:
	defb 0cdh,057h,0bdh,018h,005h	; bdcc

; ======================================================================
; CODIGO 0xbdd1..0xbfeb  (538 bytes)
; ======================================================================


mensaje_del_sistema:		; El mensaje del sistema L
	call sitio_del_sistema		;bdd1   ; el mensaje del sistema L
	jr escribe_texto		;bdd4   ; el texto de HL
con_salto_detras:
	set 6,(ix-001h)		;bdd6   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
escribe_texto:		; El texto de HL: al reves de bits; el "_" y la "@" se cambian por el objeto
	ld a,(hl)			;bdda
	cpl			;bddb
	cp 00ah		;bddc   ; el final
	jr z,fin_del_texto		;bdde
	set 5,(ix-003h)		;bde0   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	cp (ix-006h)		;bde4   ; el "_": el objeto, en minusculas
	jr z,escribe_texto_1		;bde7
	cp 040h		;bde9   ; la "@": en mayusculas
	jr nz,escribe_texto_2		;bdeb
	res 5,(ix-003h)		;bded   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
escribe_texto_1:
	set 4,(ix-003h)		;bdf1   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	ld a,(0d0ceh)		;bdf5   ; el ultimo objeto
	call nombre_del_objeto		;bdf8   ; escribe el nombre del objeto A cambiando "un" por "el"
	jr letra_siguiente		;bdfb
escribe_texto_2:
	call escribe_letra		;bdfd   ; la letra A
letra_siguiente:
	inc hl			;be00
	jr escribe_texto		;be01
fin_del_texto:
	bit 6,(ix-001h)		;be03   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ret z			;be07
	res 6,(ix-001h)		;be08   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp salto_de_linea		;be0c   ; escribe un salto de linea
o_mode:
	and 007h		;be0f
	ld e,a			;be11
	ld a,(0d091h)		;be12   ; como escribe la ventana
	and 0f8h		;be15   ; los tres bits de abajo, el juego de letras
	or e			;be17
	ld (0d091h),a		;be18   ; guarda como escribe la ventana
	jp orden_hecha		;be1b   ; con un parametro
o_picture:		; Prepara el dibujo A. Cierta si lo hay y es de localidad
	ld hl,0affdh		;be1e   ; cuantos dibujos hay
	cp (hl)			;be21
	jr nc,o_picture_1		;be22
	ld (0cfa3h),a		;be24   ; se guarda para DISPLAY
	ld e,a			;be27
	call ficha_del_dibujo		;be28   ; los seis bytes de ventana del dibujo E
	bit 7,(hl)		;be2b   ; el bit 7 de su ventana: tiene dibujo propio
	jp nz,cierta_salta_uno		;be2d
o_picture_1:
	jp condicion_falsa		;be30   ; no se cumple
o_display:		; Ensenia el dibujo preparado con PICTURE; con otro numero que no sea 0, solo limpia su sitio
	res 7,(ix-004h)		;be33   ; con dibujo
	or a			;be37
	jr z,o_display_1		;be38
	set 7,(ix-004h)		;be3a   ; sin el
o_display_1:
	push bc			;be3e
	call suelta_la_palabra		;be3f   ; escribe la palabra que estaba esperando
	ld a,(0d091h)		;be42   ; los apunta
	push af			;be45
	res 6,(ix-00ah)		;be46   ; sin partir palabras
	ld a,(0cfa3h)		;be4a   ; el que ha preparado PICTURE
	ld e,a			;be4d
	call pinta_dibujo		;be4e   ; sin partir palabras
	pop af			;be51
	ld (0d091h),a		;be52   ; de fuera de las localidades
	pop bc			;be55
	jp orden_hecha		;be56   ; con un parametro
o_saveat:
	push bc			;be59
	call suelta_la_palabra		;be5a   ; escribe la palabra que estaba esperando
	res 5,(ix-00ah)		;be5d   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;be61   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld hl,(0d08fh)		;be65   ; donde esta el cursor
	ld (0d084h),hl		;be68   ; guarda el cursor guardado
	jr pon_el_cursor_1		;be6b
o_backat:
	push bc			;be6d
	call suelta_la_palabra		;be6e   ; escribe la palabra que estaba esperando
	res 5,(ix-00ah)		;be71   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;be75   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld de,(0d084h)		;be79   ; el cursor guardado
pon_el_cursor:
	call mueve_el_cursor		;be7d   ; lleva el cursor a la fila D y la columna E, si caen dentro
pon_el_cursor_1:
	pop bc			;be80
	jp orden_hecha_0		;be81   ; sin el
o_tab:		; Lleva el cursor a esa columna, en la misma fila
	push bc			;be84
	push af			;be85   ; la columna
	call suelta_la_palabra		;be86   ; escribe la palabra que estaba esperando
	ld a,(0d090h)		;be89   ; la fila de ahora
	ld d,a			;be8c
	pop af			;be8d
	ld e,a			;be8e
	jr o_printat_1		;be8f   ; a la columna, contando desde la ventana
o_printat:		; Lleva el cursor a esa fila y esa columna de la ventana
	ld d,a			;be91   ; la fila
	inc bc			;be92
	ld a,(bc)			;be93   ; la columna
	ld e,a			;be94
	push bc			;be95
	push de			;be96
	call suelta_la_palabra		;be97   ; escribe lo que quede a medias
	pop de			;be9a
	ld a,(0d08dh)		;be9b   ; la primera fila de la ventana
	add a,d			;be9e
	ld d,a			;be9f
o_printat_1:
	ld a,(0d08eh)		;bea0   ; y la primera columna
	add a,e			;bea3
	ld e,a			;bea4
	call mueve_el_cursor		;bea5   ; lleva el cursor a la fila D y la columna E, si caen dentro
	res 5,(ix-00ah)		;bea8   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;beac   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	pop bc			;beb0
	jp orden_hecha		;beb1   ; con un parametro
o_window:		; Escribe en la ventana A
	push bc			;beb4
	call pon_ventana		;beb5   ; la ventana A
	pop bc			;beb8
	jp orden_hecha		;beb9   ; con un parametro
o_centre:		; Centra la ventana
	dec bc			;bebc
	push bc			;bebd
	call suelta_la_palabra		;bebe   ; escribe la palabra que estaba esperando
	ld a,(0d08bh)		;bec1   ; las columnas que tiene
	srl a		;bec4   ; la mitad
	ld h,a			;bec6
	ld a,015h		;bec7   ; 21 es la mitad de 42
	sub h			;bec9
	jr o_winat_2		;beca
o_winat:		; Donde empieza la ventana
	push af			;becc
	push bc			;becd
	call suelta_la_palabra		;bece   ; antes, lo que quede a medias
	pop bc			;bed1
	pop af			;bed2
	cp 018h		;bed3   ; 24 filas
	jr c,o_winat_1		;bed5
	xor a			;bed7
o_winat_1:
	ld (0d08dh),a		;bed8   ; guarda la primera fila
	inc bc			;bedb
	push bc			;bedc
	ld a,(bc)			;bedd
	cp 02ah		;bede   ; 42 columnas
	jr c,o_winat_2		;bee0
	xor a			;bee2
o_winat_2:
	ld (0d08eh),a		;bee3   ; guarda la primera columna
	jr o_winsize_1		;bee6
o_winsize:		; Lo que mide la ventana
	push af			;bee8
	push bc			;bee9
	call suelta_la_palabra		;beea   ; antes, lo que quede a medias
	pop bc			;beed
	pop af			;beee
	dec a			;beef
	ld (0d08ch),a		;bef0   ; guarda las filas de la ventana
	inc bc			;bef3
	push bc			;bef4
	ld a,(bc)			;bef5
	ld (0d08bh),a		;bef6   ; guarda las columnas de la ventana
o_winsize_1:
	call recorta_la_ventana		;bef9   ; que la ventana no se salga de la pantalla
	call cursor_al_principio		;befc   ; lleva el cursor a la esquina de la ventana
	pop bc			;beff
	jp orden_hecha		;bf00   ; con un parametro
o_extern:		; Llama a 0xB005, que es un ret. Solo lleva un parametro
	push bc			;bf03
	call rutina_externa		;bf04   ; A lleva el parametro
	pop bc			;bf07
	jp orden_hecha		;bf08   ; con un parametro
o_sfx:		; Llama a 0xB00A, que es un ret
	inc bc			;bf0b
	push bc			;bf0c
	call rutina_de_sonido		;bf0d   ; A lleva el primer parametro
	pop bc			;bf10
	jp orden_hecha		;bf11   ; con un parametro
o_beep:		; Aqui no suena, y solo lleva un parametro
	jp orden_hecha		;bf14   ; con un parametro
o_paper:		; El color del fondo
	call color_de_la_tabla		;bf17   ; el color A de la tabla de los dibujos
	ld e,0f0h		;bf1a   ; se queda la tinta
	jr o_ink_1		;bf1c
o_ink:		; El color de la tinta
	call color_de_la_tabla		;bf1e   ; el color A de la tabla de los dibujos
	rlca			;bf21
	rlca			;bf22
	rlca			;bf23
	rlca			;bf24
	and 0f0h		;bf25
	ld e,00fh		;bf27
o_ink_1:
	ld d,a			;bf29
	ld a,(0d086h)		;bf2a   ; los colores de la ventana
	and e			;bf2d
	or d			;bf2e
	ld (0d086h),a		;bf2f   ; guarda los colores de la ventana
	ld (0cf85h),a		;bf32   ; guarda el color y su mascara
	jp orden_hecha		;bf35   ; con un parametro
o_border:
	and 00fh		;bf38
	call pon_borde		;bf3a   ; el borde, de color A
	jp orden_hecha		;bf3d   ; con un parametro
o_inkey:		; Cierta si hay una tecla pulsada; la deja en la marca 60
	call con_la_bios		;bf40   ; pone la BIOS
	call 0009ch		;bf43   ; BIOS CHSNS - Tests the status of the keyboard buffer | CHSNS
	jr z,o_inkey_1		;bf46   ; no hay ninguna
	call 0009fh		;bf48   ; BIOS CHGET - One character input (waiting) | CHGET
	ld (0d0d7h),a		;bf4b   ; la marca 60
	call con_toda_la_ram		;bf4e   ; pone toda la RAM
	jp condicion_cierta		;bf51   ; se cumple
o_inkey_1:
	call con_toda_la_ram		;bf54   ; pone toda la RAM
	jp condicion_falsa		;bf57   ; no se cumple
o_ramsave:		; Guarda la partida en la memoria
	ld de,0d29bh		;bf5a   ; la partida guardada en la memoria
	set 0,(ix-003h)		;bf5d   ; ya hay algo guardado
	push bc			;bf61
	ld hl,0d09bh		;bf62   ; las marcas
	ld bc,00200h		;bf65   ; las 256 marcas y los objetos
	jr copia_objetos_1		;bf68
o_ramload:		; Vuelve a la guardada, hasta la marca A
	bit 0,(ix-003h)		;bf6a   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	jr nz,o_ramload_1		;bf6e
	res 2,(ix-001h)		;bf70   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp condicion_falsa		;bf74   ; no se cumple
o_ramload_1:
	inc bc			;bf77
	push bc			;bf78
	ld hl,0d29bh		;bf79   ; la partida guardada en la memoria
	ld de,0d09bh		;bf7c   ; las marcas
	ld c,a			;bf7f   ; hasta la marca que diga
	ld b,000h		;bf80
	inc bc			;bf82
	ldir		;bf83
copia_objetos:		; Copia los 256 sitios de los objetos
	ld hl,0d39bh		;bf85   ; los objetos de esa partida
	ld de,0d19bh		;bf88   ; donde esta cada objeto
	ld bc,00100h		;bf8b
copia_objetos_1:
	ldir		;bf8e   ; copia 256 bytes
	pop bc			;bf90
	jp orden_hecha_0		;bf91   ; sin el
o_save:		; Graba la partida
	push bc			;bf94
	ld hl,(0cfa0h)		;bf95   ; a donde volver si hay un error; 0, al principio
	push hl			;bf98
	ld hl,lbfadh		;bf99   ; si falla, aqui se sigue
	ld (0cfa0h),hl		;bf9c   ; guarda a donde volver si hay un error; 0, al principio
	call pide_el_nombre		;bf9f   ; pide el nombre del fichero y lo apunta en su ficha
	ld l,03dh		;bfa2   ; "prepara la cinta"
	call mensaje_del_sistema		;bfa4   ; el mensaje del sistema L
	call lee_tecla		;bfa7   ; espera una tecla
	call graba		;bfaa   ; graba la partida en la cinta
L_BFAD:
	pop hl			;bfad
	ld (0cfa0h),hl		;bfae   ; guarda a donde volver si hay un error; 0, al principio
	pop bc			;bfb1
	jp orden_hecha		;bfb2   ; con un parametro
o_load:		; Carga una partida
	push bc			;bfb5
	call pide_el_nombre		;bfb6   ; pide el nombre del fichero y lo apunta en su ficha
	call carga		;bfb9   ; carga la partida de la cinta
	res 2,(ix-001h)		;bfbc   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	pop bc			;bfc0
	jp orden_hecha		;bfc1   ; con un parametro
pide_el_nombre:		; Pide el nombre del fichero y lo apunta en su ficha
	ld l,03ch		;bfc4
	call edita_linea		;bfc6   ; pide una linea al jugador, con el mensaje L
	ld de,0bff2h		;bfc9
	ld bc,00008h		;bfcc
pide_el_nombre_1:
	ld a,(hl)			;bfcf
	cp 00dh		;bfd0   ; RETURN
	jr z,pide_el_nombre_2		;bfd2
	cp 020h		;bfd4
	jr z,pide_el_nombre_2		;bfd6
	ldi		;bfd8
	jp pe,pide_el_nombre_1		;bfda
	jr pide_el_nombre_4		;bfdd
pide_el_nombre_2:
	ex de,hl			;bfdf
pide_el_nombre_3:
	ld (hl),020h		;bfe0   ; con espacios
	inc hl			;bfe2
	dec c			;bfe3
	jr nz,pide_el_nombre_3		;bfe4
pide_el_nombre_4:
	ld iy,0bfebh		;bfe6
	ret			;bfea

; ----------------------------------------------------------------------
; DATOS ficha_de_cinta: "TJG" (Tim Gilberts, el autor), 0x200 bytes desde
;   0xD09B
;   0xbfeb..0xbff2  (7 bytes)
DATA_ficha_de_cinta:
	defb 054h,04ah,047h,000h,002h,09bh,0d0h	; bfeb

; ----------------------------------------------------------------------
; DATOS nombre_de_fichero: "DAADV1.0", hasta que se pide otro
;   0xbff2..0xbffa  (8 bytes)
DATA_nombre_de_fichero:
	defb 044h,041h,041h,044h,056h,031h,02eh,030h	; bff2  DAADV1.0

; ======================================================================
; CODIGO 0xbffa..0xc0f2  (248 bytes)
; ======================================================================


color_de_la_tabla:		; El color A de la tabla de los dibujos
	and 00fh		;bffa
	ld e,a			;bffc
	ld d,000h		;bffd
	ld hl,(0aff9h)		;bfff   ; los colores
	inc hl			;c002
	add hl,de			;c003   ; detras del cero
	ld a,(hl)			;c004
	ret			;c005

; ----------------------------------------------------------------------
; ===== PEDIR UNA LINEA =====
; ----------------------------------------------------------------------
pide_linea:		; Con uno de los cuatro mensajes de peticion, al azar
	res 4,(ix-002h)		;c006   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	ld a,(0d0c5h)		;c00a   ; que mensaje pide la orden
	or a			;c00d
	jr z,pide_linea_1		;c00e
	ld l,a			;c010
	ld a,(00106h)		;c011   ; cuantos mensajes del sistema hay
	cp l			;c014
	jr z,pide_linea_1		;c015
	jr nc,edita_linea_1		;c017
pide_linea_1:
	call al_azar		;c019   ; un numero de 1 a 100 en H
	ld a,h			;c01c
	ld l,002h		;c01d
	cp 01eh		;c01f   ; tres de cada diez, el primero
	jr c,edita_linea_1		;c021
	inc l			;c023
	cp 03ch		;c024   ; tres de cada diez, el segundo
	jr c,edita_linea_1		;c026
	inc l			;c028
	cp 05ah		;c029   ; tres de cada diez, el tercero
	jr c,edita_linea_1		;c02b
	inc l			;c02d   ; y uno de cada diez, el cuarto
	jr edita_linea_1		;c02e
edita_linea:		; Pide una linea al jugador, con el mensaje L
	res 2,(ix-001h)		;c030   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	set 4,(ix-002h)		;c034   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	ld (ix-007h),00ch		;c038   ; las letras que caben en la linea
edita_linea_1:
	push hl			;c03c
	ld a,(0d081h)		;c03d   ; la ventana puesta
	ld (0cfd1h),a		;c040   ; la ventana de antes
	ld a,(0d0c4h)		;c043   ; la ventana donde se escribe
	and 007h		;c046
	call nz,pon_ventana		;c048   ; la ventana donde se escribe
	pop hl			;c04b
	call mensaje_del_sistema		;c04c   ; el mensaje del sistema L
	call suelta_la_palabra		;c04f   ; escribe la palabra que estaba esperando
	res 6,(ix-00ah)		;c052   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 3,(ix-003h)		;c056   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	ld a,080h		;c05a
	ld (0d089h),a		;c05c   ; guarda las lineas que quedan para el (mas...)
	ld l,021h		;c05f
	call mensaje_del_sistema		;c061   ; el mensaje del sistema L
	call cuanto_cabe		;c064   ; las letras que caben en lo que queda de ventana
	call cursor_visible		;c067   ; enseniar el cursor
	ld a,(0d08fh)		;c06a   ; la columna del cursor
	ld (0cfd0h),a		;c06d   ; guarda la columna donde empieza la linea
	bit 4,(ix-002h)		;c070   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,edita_linea_2		;c074
	ld a,(0d0cch)		;c076   ; como se cuenta el tiempo
	rlca			;c079
	jr nc,edita_linea_2		;c07a
	rlca			;c07c
	jr nc,edita_linea_2		;c07d   ; sigue la linea que quedo a medias?
	rlca			;c07f
	jr nc,edita_linea_2		;c080
	ld hl,0cf04h		;c082   ; la linea que escribe el jugador
	call escribe_el_resto		;c085   ; escribe lo que queda de linea desde HL
	call vuelve_atras		;c088   ; lleva el cursor a su sitio
	jr espera_tecla_1		;c08b
edita_linea_2:
	xor a			;c08d
	ld (0cf7fh),a		;c08e   ; ninguna letra
	ld hl,0cf04h		;c091   ; la linea que escribe el jugador
	ld a,00dh		;c094
	ld (hl),a			;c096
	ld (0cf7dh),hl		;c097   ; guarda donde esta el cursor en la linea
	jr espera_tecla_1		;c09a
espera_tecla:
	bit 0,(ix+031h)		;c09c   ; la 49: como se cuenta
	jr nz,mira_tecla		;c0a0
espera_tecla_1:
	bit 4,(ix-002h)		;c0a2   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,mira_tecla		;c0a6
	ld a,(0d0cbh)		;c0a8   ; el tiempo para escribir
	or a			;c0ab
	jr z,mira_tecla		;c0ac   ; sin tiempo
	call lee_tecla_o_tiempo		;c0ae
	jr c,mira_tecla_1		;c0b1
	ld hl,(0cf7dh)		;c0b3   ; donde esta el cursor en la linea
	call escribe_el_resto		;c0b6   ; escribe lo que queda de linea desde HL
	call cuantas_lineas		;c0b9   ; las lineas que ocupa lo escrito
	ld a,(0d0cch)		;c0bc   ; como se cuenta el tiempo
	or 0c0h		;c0bf
	jp linea_acabada_1		;c0c1   ; se acabo el tiempo
mira_tecla:
	call lee_tecla		;c0c4   ; espera una tecla
mira_tecla_1:
	cp 008h		;c0c7   ; borrar
	jp z,borra_letra		;c0c9
	cp 01dh		;c0cc   ; cursor a la izquierda
	jp z,cursor_izquierda		;c0ce
	cp 01ch		;c0d1   ; y a la derecha
	jp z,cursor_derecha		;c0d3
	cp 00dh		;c0d6   ; RETURN
	jr nz,mira_tecla_2		;c0d8
	ld a,(0cf7fh)		;c0da   ; cuantas letras lleva
	or a			;c0dd
	jp nz,linea_acabada		;c0de
	jr espera_tecla		;c0e1   ; a esperar otra
mira_tecla_2:
	ld e,a			;c0e3
	ld hl,0c0f2h		;c0e4
mira_tecla_3:
	ld a,(hl)			;c0e7   ; busca la tecla en la tabla
	inc hl			;c0e8
	or a			;c0e9
	jr z,$+29		;c0ea
	cp e			;c0ec   ; es esa?
	jr z,$+25		;c0ed   ; mete la letra E donde esta el cursor
	inc hl			;c0ef
	jr mira_tecla_3		;c0f0

; ----------------------------------------------------------------------
; DATOS letras_espaniolas: Las letras con acento: la del MSX y la del juego
;   0xc0f2..0xc106  (20 bytes)
DATA_letras_espaniolas:
	defb 0a4h,01ah	; c0f2
	defb 0a5h,01bh	; c0f4
	defb 0a0h,015h	; c0f6
	defb 082h,016h	; c0f8
	defb 0a1h,017h	; c0fa
	defb 0a2h,018h	; c0fc
	defb 0a3h,019h	; c0fe
	defb 0b7h,01eh	; c100
	defb 0b6h,01fh	; c102
	defb 000h,000h	; c104

; ======================================================================
; CODIGO 0xc106..0xc33a  (564 bytes)
; ======================================================================


mete_letra:		; Mete la letra E donde esta el cursor
	ld e,(hl)			;c106   ; la del juego
mete_letra_1:
	ld a,(0cf7fh)		;c107   ; cuantas letras lleva
	cp (ix-007h)		;c10a   ; ya no caben mas
	jp z,espera_tecla		;c10d
	ld a,e			;c110
	cp 011h		;c111   ; de la 17
	jp c,espera_tecla		;c113
	cp 05bh		;c116   ; a la Z
	jr c,mete_letra_2		;c118
	cp 061h		;c11a   ; de la a
	jp c,espera_tecla		;c11c
	cp 07bh		;c11f   ; a la z
	jp nc,espera_tecla		;c121
mete_letra_2:
	ld hl,(0cf7dh)		;c124   ; donde esta el cursor en la linea
	push hl			;c127
	ld a,00dh		;c128
	ld b,0ffh		;c12a
	cpir		;c12c
	pop bc			;c12e
	ld a,e			;c12f
	push hl			;c130
	pop de			;c131
	or a			;c132
	sbc hl,bc		;c133
	push hl			;c135
	pop bc			;c136
	push de			;c137
	pop hl			;c138
	dec hl			;c139   ; hace sitio
	lddr		;c13a   ; hace sitio
	ld hl,0cf7fh		;c13c   ; una letra mas
	inc (hl)			;c13f
	ld hl,(0cf7dh)		;c140   ; donde esta el cursor en la linea
	ld (hl),a			;c143
	inc hl			;c144
	ld (0cf7dh),hl		;c145   ; guarda donde esta el cursor en la linea
	dec hl			;c148
	call escribe_el_resto		;c149   ; escribe lo que queda de linea desde HL
	call vuelve_atras		;c14c   ; lleva el cursor a su sitio
	jp espera_tecla		;c14f
linea_acabada:
	ld hl,(0cf7dh)		;c152   ; donde esta el cursor en la linea
	call escribe_el_resto		;c155   ; escribe lo que queda de linea desde HL
	call cuantas_lineas		;c158   ; las lineas que ocupa lo escrito
	call salto_de_linea		;c15b   ; escribe un salto de linea
	ld a,(0d0cch)		;c15e   ; como se cuenta el tiempo
	and 03fh		;c161
	scf			;c163
linea_acabada_1:
	ld (0d0cch),a		;c164   ; guarda como se cuenta el tiempo
	push af			;c167
	call cursor_oculto		;c168   ; esconder el cursor
	bit 3,(ix+031h)		;c16b   ; la 49: como se cuenta
	call nz,limpia_ventana		;c16f   ; borra la ventana y lleva el cursor arriba
	set 6,(ix-00ah)		;c172   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld a,(0cfd1h)		;c176   ; la ventana de antes
	call pon_ventana		;c179   ; la ventana A
	pop af			;c17c   ; la ventana de antes
	push af			;c17d
	jr nc,linea_acabada_7		;c17e
	bit 4,(ix+031h)		;c180   ; la 49: como se cuenta
	ld l,021h		;c184
	call nz,mensaje_del_sistema		;c186   ; el mensaje del sistema L
	ld hl,0cf04h		;c189   ; la linea que escribe el jugador
linea_acabada_2:
	ld a,(hl)			;c18c
	cp 00dh		;c18d
	jr z,linea_acabada_6		;c18f
	push af			;c191
	bit 4,(ix+031h)		;c192   ; la 49: como se cuenta
	call nz,escribe_letra		;c196   ; la letra A
	pop af			;c199
	cp 01ah		;c19a   ; las cinco vocales con acento
	jr c,linea_acabada_3		;c19c
	cp 020h		;c19e   ; las letras con acento, en mayuscula
	jr nc,linea_acabada_3		;c1a0
	or 001h		;c1a2
	jr linea_acabada_4		;c1a4
linea_acabada_3:
	cp 061h		;c1a6
	jr c,linea_acabada_5		;c1a8
	cp 07bh		;c1aa
	jr nc,linea_acabada_5		;c1ac
	and 0dfh		;c1ae   ; a mayusculas
linea_acabada_4:
	ld (hl),a			;c1b0
linea_acabada_5:
	inc hl			;c1b1
	jr linea_acabada_2		;c1b2
linea_acabada_6:
	bit 4,(ix+031h)		;c1b4   ; la 49: como se cuenta
	call nz,salto_de_linea		;c1b8   ; escribe un salto de linea
linea_acabada_7:
	pop af			;c1bb
	ld (ix-007h),078h		;c1bc   ; las letras que caben en la linea
	ld hl,0cf04h		;c1c0   ; la linea que escribe el jugador
	ret			;c1c3
cursor_izquierda:
	ld de,(0cf7dh)		;c1c4   ; donde esta el cursor en la linea
	ld hl,0cf04h		;c1c8   ; la linea que escribe el jugador
	or a			;c1cb
	sbc hl,de		;c1cc
	jr z,cursor_izquierda_1		;c1ce
	dec de			;c1d0
	ld (0cf7dh),de		;c1d1   ; el cursor, una menos
	ld a,008h		;c1d5
	call pinta_letra		;c1d7   ; pinta la letra A, o hace el salto o el borrado
cursor_izquierda_1:
	jp espera_tecla		;c1da
cursor_derecha:
	ld hl,(0cf7dh)		;c1dd   ; donde esta el cursor en la linea
	ld a,(hl)			;c1e0
	cp 00dh		;c1e1
	jr z,cursor_izquierda_1		;c1e3
	inc hl			;c1e5
	ld (0cf7dh),hl		;c1e6   ; una mas
	call pinta_letra		;c1e9   ; pinta la letra A, o hace el salto o el borrado
	jr cursor_izquierda_1		;c1ec
borra_letra:
	ld de,(0cf7dh)		;c1ee   ; donde esta el cursor en la linea
	ld hl,0cf04h		;c1f2   ; la linea que escribe el jugador
	or a			;c1f5
	sbc hl,de		;c1f6
	jr z,cursor_izquierda_1		;c1f8
	push de			;c1fa
	pop hl			;c1fb
	ld a,00dh		;c1fc   ; hasta el final de la linea
	ld b,0ffh		;c1fe
	cpir		;c200
	or a			;c202
	sbc hl,de		;c203
	push hl			;c205
	pop bc			;c206
	push de			;c207
	pop hl			;c208
	dec de			;c209
	ldir		;c20a   ; junta lo de detras
	ld a,008h		;c20c
	call pinta_letra		;c20e   ; pinta la letra A, o hace el salto o el borrado
	ld hl,0cf7fh		;c211   ; cuantas letras lleva
	dec (hl)			;c214
	ld hl,(0cf7dh)		;c215   ; donde esta el cursor en la linea
	dec hl			;c218
	ld (0cf7dh),hl		;c219   ; guarda donde esta el cursor en la linea
	call escribe_el_resto		;c21c   ; escribe lo que queda de linea desde HL
	push hl			;c21f
	ld a,020h		;c220   ; un espacio donde estaba la ultima
	call pinta_letra		;c222   ; pinta la letra A, o hace el salto o el borrado
	pop hl			;c225
	inc hl			;c226
	call vuelve_atras		;c227   ; lleva el cursor a su sitio
	jp espera_tecla		;c22a
escribe_el_resto:		; Escribe lo que queda de linea desde HL
	call cursor_oculto		;c22d   ; esconder el cursor
escribe_el_resto_1:
	ld a,(hl)			;c230
	cp 00dh		;c231
	jp z,cursor_visible		;c233
	call pinta_letra		;c236   ; pinta la letra A, o hace el salto o el borrado
	inc hl			;c239
	jr escribe_el_resto_1		;c23a
vuelve_atras:		; Lleva el cursor a su sitio
	ld de,(0cf7dh)		;c23c   ; donde esta el cursor en la linea
	xor a			;c240
	sbc hl,de		;c241
	ret z			;c243
	call cursor_oculto		;c244   ; esconder el cursor
	ld b,l			;c247
vuelve_atras_1:
	ld a,008h		;c248
	call pinta_letra		;c24a   ; pinta la letra A, o hace el salto o el borrado
	djnz vuelve_atras_1		;c24d
	jp cursor_visible		;c24f   ; enseniar el cursor
cuantas_lineas:		; Las lineas que ocupa lo escrito
	ld de,0cf04h		;c252   ; la linea que escribe el jugador
	or a			;c255
	sbc hl,de		;c256
	ld a,(0cfd0h)		;c258   ; la columna donde empieza la linea
	add a,l			;c25b
	sub (ix-00dh)		;c25c   ; la primera columna
	ld l,(ix-00fh)		;c25f   ; las filas
cuantas_lineas_1:
	sub (ix-010h)		;c262   ; las columnas
	jr c,cuantas_lineas_2		;c265
	dec l			;c267
	jr nz,cuantas_lineas_1		;c268
	ld l,(ix-00fh)		;c26a   ; las filas
cuantas_lineas_2:
	ld a,l			;c26d
	ld (0d089h),a		;c26e   ; guarda las lineas que quedan para el (mas...)
	ret			;c271
cuanto_cabe:		; Las letras que caben en lo que queda de ventana
	ld de,(0d08bh)		;c272   ; las columnas de la ventana
	ld d,000h		;c276
	ld h,d			;c278
	ld l,d			;c279
	ld bc,(0d08bh)		;c27a   ; las columnas de la ventana
	inc b			;c27e
cuanto_cabe_1:
	add hl,de			;c27f   ; columnas por filas
	djnz cuanto_cabe_1		;c280
	ld a,(0d08eh)		;c282   ; la primera columna
	inc a			;c285   ; columnas por filas
	sub (ix-00dh)		;c286   ; la primera columna
	ld e,a			;c289
	or a			;c28a
	sbc hl,de		;c28b
	ld e,(ix-007h)		;c28d   ; las letras que caben en la linea
	push hl			;c290
	or a			;c291
	sbc hl,de		;c292
	pop hl			;c294
	ret nc			;c295
	ld (ix-007h),l		;c296   ; las letras que caben en la linea
	ret			;c299

; ----------------------------------------------------------------------
; ===== LOS DIBUJOS =====
; Son listas de ordenes, las mismas que usaba el Spectrum: PLOT, LINE, FILL, GOSUB, TEXT, PAPER, INK y el final. src/dibujos_a.asm las lleva escritas.
; ----------------------------------------------------------------------
pinta_dibujo:		; El dibujo E
	bit 5,(ix+01dh)		;c29a   ; la marca 29: que se hace con los dibujos
	ret nz			;c29e
	call ficha_del_dibujo		;c29f   ; los seis bytes de ventana del dibujo E
	bit 7,(hl)		;c2a2   ; tiene dibujo?
	jp z,recorre_dibujo		;c2a4
	call prepara_dibujo		;c2a7   ; la trama, el borde y la ventana del dibujo
	bit 3,(ix+01dh)		;c2aa   ; la marca 29: que se hace con los dibujos
	call nz,pon_borde		;c2ae   ; borde nuevo?
	call limpia_ventana		;c2b1   ; borra la ventana y lleva el cursor arriba
	bit 7,(ix-004h)		;c2b4   ; solo el sitio?
	call z,recorre_dibujo		;c2b8   ; no: pinta el dibujo
	bit 4,(ix+01dh)		;c2bb   ; la marca 29: que se hace con los dibujos
	call nz,lee_tecla		;c2bf   ; espera una tecla
	ld a,(0cf87h)		;c2c2   ; el borde de antes
	call pon_borde		;c2c5   ; el borde, de color A
	ret			;c2c8
prepara_dibujo:		; La trama, el borde y la ventana del dibujo
	ld a,(0cf82h)		;c2c9   ; como se pinta
	and 00fh		;c2cc
	ld (0cf82h),a		;c2ce   ; guarda como se pinta
	ld a,(0f3ebh)		;c2d1
	ld (0cf87h),a		;c2d4   ; guarda el borde de antes
pon_ventana_del_dibujo:		; Los colores y la ventana que pide el dibujo
	inc hl			;c2d7
	ld a,(hl)			;c2d8
	push af			;c2d9
	inc hl			;c2da
	ld a,(hl)			;c2db
	ld (0d08dh),a		;c2dc   ; la fila
	inc hl			;c2df
	ld a,(hl)			;c2e0
	ld (0d08eh),a		;c2e1   ; la columna
	inc hl			;c2e4
	ld a,(hl)			;c2e5
	dec a			;c2e6
	ld (0d08ch),a		;c2e7   ; las filas
	inc hl			;c2ea
	ld a,(hl)			;c2eb
	ld (0d08bh),a		;c2ec   ; las columnas
	push de			;c2ef
	call recorta_la_ventana		;c2f0   ; que la ventana no se salga de la pantalla
	pop de			;c2f3
	pop af			;c2f4
	ld l,a			;c2f5
	ld h,000h		;c2f6
	ld (0cf85h),hl		;c2f8   ; guarda el color y su mascara
	ld l,h			;c2fb
	ld (0cf83h),hl		;c2fc   ; guarda el punto donde esta el lapiz
	ret			;c2ff
recorre_dibujo:		; Va orden a orden por el dibujo E
	push ix		;c300
	push iy		;c302
	ld d,000h		;c304
	ld hl,(0aff1h)		;c306   ; la tabla de los dibujos
	ex de,hl			;c309
	add hl,hl			;c30a
	add hl,de			;c30b   ; dos bytes por dibujo
	ld e,(hl)			;c30c
	inc hl			;c30d
	ld d,(hl)			;c30e
	push de			;c30f
	pop ix		;c310
	ld iy,0cf80h		;c312   ; los signos
	ld a,000h		;c316
	ld (0c835h),a		;c318   ; guarda la escala del trozo
	ld (0c836h),a		;c31b   ; sin signos cambiados
	ld (0cf81h),a		;c31e   ; guarda cuantos dibujos hay abiertos
	call orden_de_dibujo		;c321   ; ejecuta la orden de dibujo de IX
	pop iy		;c324
	pop ix		;c326
	ret			;c328
ficha_del_dibujo:		; Los seis bytes de ventana del dibujo E
	ld hl,(0aff3h)		;c329   ; las ventanas de los dibujos
	ld d,000h		;c32c
	add hl,de			;c32e
	add hl,de			;c32f
	add hl,de			;c330
	add hl,de			;c331
	add hl,de			;c332
	add hl,de			;c333
	ret			;c334
avanza_3:		; Salta tres bytes de dibujo
	ld e,003h		;c335
	jp avanza_E		;c337   ; salta E bytes de dibujo

; ----------------------------------------------------------------------
; DATOS salta_uno: Un "ld e,1" al que nadie salta: avanzaria un byte
;   0xc33a..0xc33c  (2 bytes)
DATA_salta_uno:
	defb 01eh,001h	; c33a

; ======================================================================
; CODIGO 0xc33c..0xc357  (27 bytes)
; ======================================================================


avanza_E:		; Salta E bytes de dibujo
	ld d,000h		;c33c
	add ix,de		;c33e
orden_de_dibujo:		; Ejecuta la orden de dibujo de IX
	ld a,(ix+000h)		;c340   ; la orden
	and 007h		;c343   ; los tres bits de abajo
	sla a		;c345   ; por dos
	ld hl,0c357h		;c347
	ld e,a			;c34a
	ld d,000h		;c34b
	add hl,de			;c34d
	ld (0c833h),ix		;c34e   ; por donde va
	ld a,(hl)			;c352
	inc hl			;c353
	ld h,(hl)			;c354
	ld l,a			;c355   ; y salta
	jp (hl)			;c356

; ----------------------------------------------------------------------
; DATOS tabla_de_dibujo: Las ocho ordenes: PLOT, LINE, FILL, GOSUB, TEXT,
;   PAPER, INK y el final
;   0xc357..0xc367  (16 bytes)
DATA_tabla_de_dibujo:
	defw 0c367h,0c378h,0c3c6h,0c460h,0c4b4h,0c53ah,0c54eh,0c575h	; c357

; ======================================================================
; CODIGO 0xc367..0xc3e5  (126 bytes)
; ======================================================================


d_plot:
	ld a,(ix+000h)		;c367   ; la orden
	call modo_de_trazo		;c36a   ; como se pinta
	ld b,(ix+002h)		;c36d   ; el segundo
	ld c,(ix+001h)		;c370   ; el primer numero
	call pinta_punto		;c373   ; pinta el punto
	jr traza_la_linea_3		;c376
d_line:
	ld a,(ix+000h)		;c378   ; la orden
	and 018h		;c37b   ; sin moverse?
	cp 018h		;c37d
	jr nz,traza_la_linea		;c37f
	call punto_nuevo		;c381   ; el punto a donde lleva el desplazamiento
	ld (0cf83h),bc		;c384   ; guarda el punto donde esta el lapiz
	jp avanza_3		;c388   ; salta tres bytes de dibujo
traza_la_linea:
	call modo_de_trazo		;c38b   ; como se pinta
	call lee_desplazamiento		;c38e   ; lo que se mueve, con su escala y sus signos
	ld b,d			;c391
	ld c,e			;c392
	ld e,001h		;c393   ; hacia la derecha
	bit 6,(iy+000h)		;c395   ; hacia la derecha
	jr z,traza_la_linea_1		;c399
	ld e,0ffh		;c39b   ; hacia la izquierda
traza_la_linea_1:
	ld d,001h		;c39d   ; hacia la izquierda
	bit 7,(iy+000h)		;c39f   ; los signos
	jr z,traza_la_linea_2		;c3a3
	ld d,0ffh		;c3a5
traza_la_linea_2:
	call recta		;c3a7   ; de un punto a otro
traza_la_linea_3:
	xor a			;c3aa
	call modo_de_trazo_1		;c3ab
	jp avanza_3		;c3ae   ; salta tres bytes de dibujo
modo_de_trazo:		; Como se pinta: poner, quitar o cambiar
	rrca			;c3b1   ; los bits 3 y 4 de la orden
	rrca			;c3b2
	rrca			;c3b3
	and 003h		;c3b4
	or a			;c3b6
	add a,002h		;c3b7
	and 005h		;c3b9
modo_de_trazo_1:
	ld e,a			;c3bb
	ld a,(0cf82h)		;c3bc   ; como se pinta
	and 0fah		;c3bf   ; los bits 0 y 2
	or e			;c3c1
	ld (0cf82h),a		;c3c2   ; guarda como se pinta
	ret			;c3c5
d_fill:
	ld a,(ix+000h)		;c3c6   ; la orden
	cp 012h		;c3c9   ; 0x12: un bloque de color
	jp z,pinta_un_bloque		;c3cb
	call punto_nuevo		;c3ce   ; el punto a donde lleva el desplazamiento
	bit 5,(ix+000h)		;c3d1   ; con trama?
	jr nz,$+24		;c3d5
	xor a			;c3d7   ; con trama?
	ld hl,0c3e5h		;c3d8
	ld e,l			;c3db
	ld d,h			;c3dc
	call rellena		;c3dd   ; rellena desde un punto, linea a linea, con la trama
	ld e,003h		;c3e0
	jp avanza_E		;c3e2   ; salta E bytes de dibujo

; ----------------------------------------------------------------------
; DATOS trama_llena: Ocho bytes 0xFF: relleno liso
;   0xc3e5..0xc3ed  (8 bytes)
DATA_trama_llena:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c3e5  ........

; ======================================================================
; CODIGO 0xc3ed..0xc789  (924 bytes)
; ======================================================================


fill_con_trama:
	ld a,(ix+003h)		;c3ed   ; la trama, o la columna
	ld l,a			;c3f0
	ld h,000h		;c3f1   ; por ocho
	add hl,hl			;c3f3   ; por ocho
	add hl,hl			;c3f4
	add hl,hl			;c3f5
	ld de,(0aff7h)		;c3f6   ; la letra
	add hl,de			;c3fa
	ld e,l			;c3fb
	ld d,h			;c3fc   ; la segunda, o nada
	xor a			;c3fd
	bit 4,(ix+000h)		;c3fe   ; la orden
	jr z,fill_con_trama_1		;c402
	dec a			;c404   ; la segunda, o nada
fill_con_trama_1:
	call rellena		;c405   ; rellena desde un punto, linea a linea, con la trama
	ld e,004h		;c408
	jp avanza_E		;c40a   ; salta E bytes de dibujo
pinta_un_bloque:		; Cambia el color de un rectangulo de casillas
	ld de,(0cf85h)		;c40d   ; el color y su mascara
	ld a,(ix+002h)		;c411   ; el segundo
	inc a			;c414
	sla a		;c415   ; por ocho
	sla a		;c417
	sla a		;c419
	ld b,a			;c41b
	ld c,000h		;c41c
pinta_un_bloque_1:
	ld a,c			;c41e
	add a,(ix+004h)		;c41f   ; la segunda trama, o el color
	or 020h		;c422
	ld h,a			;c424
	ld a,(ix+003h)		;c425   ; la trama, o la columna
	sla a		;c428
	sla a		;c42a
	sla a		;c42c
	ld l,a			;c42e
	call para_leer		;c42f   ; prepara la VRAM para leer de HL
	push bc			;c432
	push hl			;c433
	ld hl,0d4a4h		;c434   ; sitio de paso
pinta_un_bloque_2:
	in a,(098h)		;c437   ; lee el color
	xor e			;c439
	and d			;c43a
	xor e			;c43b
	ld (hl),a			;c43c
	inc hl			;c43d
	djnz pinta_un_bloque_2		;c43e
	pop hl			;c440
	pop bc			;c441
	push bc			;c442
	call para_escribir		;c443   ; prepara la VRAM para escribir en HL
	ld hl,0d4a4h		;c446   ; sitio de paso
pinta_un_bloque_3:
	ld a,(hl)			;c449
	out (098h),a		;c44a   ; y lo escribe
	inc hl			;c44c
	djnz pinta_un_bloque_3		;c44d
	pop bc			;c44f
	ld a,c			;c450
	cp (ix+001h)		;c451   ; el primer numero
	jr z,pinta_un_bloque_4		;c454
	inc c			;c456
	jp pinta_un_bloque_1		;c457
pinta_un_bloque_4:
	ld de,00005h		;c45a
	jp avanza_E		;c45d   ; salta E bytes de dibujo
d_gosub:
	ld a,(0cf81h)		;c460   ; cuantos dibujos hay abiertos
	cp 00ah		;c463   ; mas de diez, uno dentro de otro: error
	jr nz,d_gosub_1		;c465
	ld a,000h		;c467
	ld (0cf81h),a		;c469   ; guarda cuantos dibujos hay abiertos
	ld (0c835h),a		;c46c   ; guarda la escala del trozo
	ld (0c836h),a		;c46f   ; guarda los signos del trozo
	ld a,068h		;c472
	jp sale_con_error		;c474
d_gosub_1:
	or a			;c477
	jr nz,d_gosub_2		;c478
	ld (0c831h),ix		;c47a   ; guarda el dibujo que ha llamado al primero
d_gosub_2:
	inc (iy+001h)		;c47e   ; uno mas abierto
	push ix		;c481
	ld bc,(0c835h)		;c483   ; la escala del trozo
	ld a,c			;c487
	or b			;c488   ; la escala, en los bits 3 a 5
	push af			;c489
	ld a,(ix+000h)		;c48a   ; la orden
	rrca			;c48d
	rrca			;c48e
	rrca			;c48f
	and 007h		;c490   ; la escala
	ld (0c835h),a		;c492   ; guarda la escala del trozo
	ld a,(0c836h)		;c495   ; los signos del trozo
	xor (ix+000h)		;c498   ; los signos se combinan
	and 0c0h		;c49b
	ld (0c836h),a		;c49d   ; los signos
	ld h,000h		;c4a0
	ld l,(ix+001h)		;c4a2   ; el primer numero
	add hl,hl			;c4a5
	ld de,(0aff1h)		;c4a6   ; la tabla de los dibujos
	add hl,de			;c4aa
	ld e,(hl)			;c4ab
	inc hl			;c4ac
	ld d,(hl)			;c4ad
	push de			;c4ae
	pop ix		;c4af
	jp orden_de_dibujo		;c4b1   ; y sigue por el
d_text:
	ld a,(ix+000h)		;c4b4   ; la orden
	call modo_de_trazo		;c4b7   ; como se pinta
	ld a,(ix+001h)		;c4ba   ; el primer numero
	ld l,a			;c4bd
	ld h,000h		;c4be
	add hl,hl			;c4c0
	add hl,hl			;c4c1
	add hl,hl			;c4c2
	ld de,(0aff7h)		;c4c3   ; la letra
	add hl,de			;c4c7   ; la columna, por ocho
	ex de,hl			;c4c8
	ld a,(ix+003h)		;c4c9   ; la trama, o la columna
	ld h,a			;c4cc
	ld a,(ix+002h)		;c4cd   ; el segundo
	sla a		;c4d0   ; la columna, por ocho
	sla a		;c4d2
	sla a		;c4d4   ; por ocho
	ld l,a			;c4d6
	ld a,(0cf82h)		;c4d7   ; como se pinta
	ld b,0ffh		;c4da
	rra			;c4dc
	jr c,d_text_1		;c4dd
	inc b			;c4df
d_text_1:
	rra			;c4e0
	rra			;c4e1
	sbc a,a			;c4e2
	ld c,a			;c4e3
	call para_leer		;c4e4   ; prepara la VRAM para leer de HL
	push hl			;c4e7
	ld a,008h		;c4e8
	ld hl,0d4a4h		;c4ea   ; sitio de paso
	ex de,hl			;c4ed
d_text_2:
	ex af,af'			;c4ee
	in a,(098h)		;c4ef   ; los puntos que hay
	and b			;c4f1
	xor (hl)			;c4f2
	xor c			;c4f3
	ld (de),a			;c4f4
	inc hl			;c4f5
	inc de			;c4f6
	ex af,af'			;c4f7
	dec a			;c4f8
	jr nz,d_text_2		;c4f9
	pop hl			;c4fb
	push hl			;c4fc
	call para_escribir		;c4fd   ; prepara la VRAM para escribir en HL
	ld hl,0d4a4h		;c500   ; sitio de paso
	ld b,008h		;c503
d_text_3:
	ld a,(hl)			;c505
	out (098h),a		;c506   ; y los de la letra
	inc hl			;c508
	djnz d_text_3		;c509
	pop hl			;c50b
	set 5,h		;c50c
	push hl			;c50e
	ld de,(0cf85h)		;c50f   ; el color y su mascara
	call para_leer		;c513   ; prepara la VRAM para leer de HL
	ld hl,0d4a4h		;c516   ; sitio de paso
	ld b,008h		;c519
d_text_4:
	in a,(098h)		;c51b   ; lee de la VRAM
	xor e			;c51d
	and d			;c51e
	xor e			;c51f
	ld (hl),a			;c520
	inc hl			;c521
	djnz d_text_4		;c522
	pop hl			;c524
	pop bc			;c525
	push bc			;c526
	call para_escribir		;c527   ; prepara la VRAM para escribir en HL
	ld hl,0d4a4h		;c52a   ; sitio de paso
	ld b,008h		;c52d
d_text_5:
	ld a,(hl)			;c52f
	out (098h),a		;c530   ; el color de las ocho lineas
	inc hl			;c532
	djnz d_text_5		;c533
	ld e,004h		;c535
	jp avanza_E		;c537   ; salta E bytes de dibujo
d_paper:
	ld hl,0cf85h		;c53a   ; el color y su mascara
	ld a,(ix+000h)		;c53d   ; la orden
	srl a		;c540
	srl a		;c542
	srl a		;c544
	ld b,00fh		;c546
	bit 4,a		;c548
	jr z,d_ink_1		;c54a   ; el bit 4: brillante o no
	jr d_ink_2		;c54c
d_ink:
	ld hl,0cf85h		;c54e   ; el color y su mascara
	ld a,(ix+000h)		;c551   ; la orden
	rlca			;c554
	ld b,0f0h		;c555
	jr c,d_ink_2		;c557
d_ink_1:
	call cambia_el_color		;c559   ; cambia medio byte de color y apunta su mascara
	xor a			;c55c
	jr d_ink_3		;c55d
d_ink_2:
	ld a,(hl)			;c55f
	call cambia_el_color		;c560   ; cambia medio byte de color y apunta su mascara
	ld a,0ffh		;c563
d_ink_3:
	call cambia_el_color		;c565   ; cambia medio byte de color y apunta su mascara
	ld de,00001h		;c568
	jp avanza_E		;c56b   ; salta E bytes de dibujo
cambia_el_color:		; Cambia medio byte de color y apunta su mascara
	xor (hl)			;c56e   ; solo los bits de B
	and b			;c56f
	xor (hl)			;c570
	ld (hl),a			;c571
	inc hl			;c572
	ld a,b			;c573
	ret			;c574
d_fin:
	ld a,(0cf81h)		;c575   ; cuantos dibujos hay abiertos
	or a			;c578   ; es el ultimo?
	ret z			;c579
	pop bc			;c57a   ; vuelve al que lo llamo
	ld a,b			;c57b
	and 007h		;c57c
	ld (0c835h),a		;c57e   ; guarda la escala del trozo
	ld a,b			;c581
	and 0c0h		;c582
	ld (0c836h),a		;c584   ; guarda los signos del trozo
	pop ix		;c587
	dec (iy+001h)		;c589   ; uno menos
	ld e,002h		;c58c
	jp avanza_E		;c58e   ; salta E bytes de dibujo
punto_nuevo:		; El punto a donde lleva el desplazamiento
	call lee_desplazamiento		;c591   ; lo que se mueve, con su escala y sus signos
	ld bc,(0cf83h)		;c594   ; el punto donde esta el lapiz
	ld a,c			;c598
	bit 6,(iy+000h)		;c599   ; los signos
	jr z,punto_nuevo_1		;c59d
	sub e			;c59f   ; hacia la izquierda
	jp punto_nuevo_2		;c5a0
punto_nuevo_1:
	add a,e			;c5a3   ; o hacia la derecha
punto_nuevo_2:
	ld c,a			;c5a4
	ld a,b			;c5a5
	bit 7,(iy+000h)		;c5a6   ; los signos
	jr z,punto_nuevo_3		;c5aa
	sub d			;c5ac
	jr nc,punto_nuevo_5		;c5ad
	sub 050h		;c5af   ; 176 lineas: da la vuelta
	jp punto_nuevo_5		;c5b1
punto_nuevo_3:
	add a,d			;c5b4
	jr c,punto_nuevo_4		;c5b5
	cp 0b0h		;c5b7
	jr c,punto_nuevo_5		;c5b9
punto_nuevo_4:
	sub 0b0h		;c5bb
punto_nuevo_5:
	ld b,a			;c5bd
	ret			;c5be
lee_desplazamiento:		; Lo que se mueve, con su escala y sus signos
	ld a,(0c835h)		;c5bf   ; la escala del trozo
	and a			;c5c2
	jp nz,lee_desplazamiento_1		;c5c3   ; de tamanio natural
	ld e,(ix+001h)		;c5c6   ; de tamanio natural
	ld d,(ix+002h)		;c5c9   ; el segundo
	jp lee_desplazamiento_2		;c5cc
lee_desplazamiento_1:
	ld d,000h		;c5cf
	ld e,(ix+002h)		;c5d1   ; el segundo
	call a_escala		;c5d4   ; multiplica por B y divide entre ocho
	ld c,l			;c5d7
	ld e,(ix+001h)		;c5d8   ; el primer numero
	call a_escala		;c5db   ; multiplica por B y divide entre ocho
	ld d,c			;c5de
	ld e,l			;c5df
lee_desplazamiento_2:
	ld a,(0c836h)		;c5e0   ; los signos del trozo
	xor (ix+000h)		;c5e3   ; la orden
	ld (0cf80h),a		;c5e6   ; guarda los signos
	ret			;c5e9
a_escala:		; Multiplica por B y divide entre ocho: los trozos se pueden pintar mas pequenios
	ld hl,00000h		;c5ea
	ld b,a			;c5ed
a_escala_1:
	add hl,de			;c5ee
	djnz a_escala_1		;c5ef
	srl h		;c5f1
	rr l		;c5f3
	srl h		;c5f5
	rr l		;c5f7
	srl h		;c5f9
	rr l		;c5fb
	ret			;c5fd
rellena:		; Rellena desde un punto, linea a linea, con la trama
	push iy		;c5fe
	push ix		;c600
	ld (0c839h),sp		;c602   ; guarda la pila: la usa para apuntar los puntos que faltan
	ld ix,0d49ch		;c606   ; la trama
	push ix		;c60a
	ld (0c837h),bc		;c60c   ; guarda el punto donde se empieza a rellenar
	ld c,a			;c610
	ld b,008h		;c611
rellena_1:
	ld a,(de)			;c613   ; el dibujo de la trama
	or (hl)			;c614   ; junta trama y puntos
	xor c			;c615
	inc hl			;c616
	inc de			;c617
	ld (ix+000h),a		;c618   ; la orden
	inc ix		;c61b
	djnz rellena_1		;c61d
	pop ix		;c61f
	ld hl,0d4a4h		;c621   ; sitio de paso
	ld (hl),0ffh		;c624   ; una marca por linea: 0, vacia
	inc hl			;c626
	ld b,0b0h		;c627   ; 176 lineas
rellena_2:
	ld (hl),000h		;c629   ; una marca por linea: 0, vacia
	inc hl			;c62b
	djnz rellena_2		;c62c
	ld (hl),0ffh		;c62e
	ld bc,(0c837h)		;c630   ; el punto donde se empieza a rellenar
	ld d,000h		;c634
rellena_3:
	call mascara_del_punto		;c636   ; el bit del punto, y su direccion
	call para_leer		;c639   ; prepara la VRAM para leer de HL
	in a,(098h)		;c63c   ; esta ya pintado?
	and e			;c63e
	jp nz,rellena_23		;c63f
	ld a,01eh		;c642
	ex af,af'			;c644
	ld hl,0ffffh		;c645
	push hl			;c648
rellena_4:
	ld a,d			;c649
	and 0fch		;c64a
	ld d,a			;c64c
	call mascara_del_punto		;c64d   ; el bit del punto, y su direccion
	ld a,b			;c650
	bit 7,d		;c651
	jr z,rellena_5		;c653
	inc b			;c655
	jp rellena_6		;c656
rellena_5:
	dec b			;c659
rellena_6:
	push bc			;c65a
	exx			;c65b
	ld l,a			;c65c
	ld h,000h		;c65d
	ld de,0d4a5h		;c65f
	add hl,de			;c662
	push hl			;c663
	pop iy		;c664
	and 007h		;c666
	ld (0c66dh),a		;c668
	ld d,(ix+000h)		;c66b   ; la orden
	pop bc			;c66e
	ld a,b			;c66f
	cp 0b0h		;c670   ; fuera por abajo
	call c,mascara_del_punto		;c672   ; el bit del punto, y su direccion
	exx			;c675
	bit 7,d		;c676
	exx			;c678
	jr z,rellena_7		;c679
	ld c,(iy+001h)		;c67b   ; cuantos dibujos, uno dentro de otro
	jp rellena_8		;c67e
rellena_7:
	ld c,(iy-001h)		;c681
rellena_8:
	exx			;c684
rellena_9:
	srl e		;c685
	jr nc,rellena_10		;c687
	ld e,080h		;c689
	inc hl			;c68b
	inc hl			;c68c
	inc hl			;c68d
	inc hl			;c68e
	inc hl			;c68f
	inc hl			;c690
	inc hl			;c691
	inc hl			;c692
	exx			;c693
	inc hl			;c694
	inc hl			;c695
	inc hl			;c696
	inc hl			;c697
	inc hl			;c698
	inc hl			;c699
	inc hl			;c69a
	inc hl			;c69b
	exx			;c69c
rellena_10:
	inc c			;c69d
	jr z,rellena_11		;c69e
	call para_leer		;c6a0   ; prepara la VRAM para leer de HL
	in a,(098h)		;c6a3   ; un byte vacio entero?
	and e			;c6a5
	jr z,rellena_9		;c6a6
rellena_11:
	dec c			;c6a8
	ld (iy+000h),c		;c6a9   ; los signos
	jp rellena_17		;c6ac
rellena_12:
	call para_leer		;c6af   ; prepara la VRAM para leer de HL
	in a,(098h)		;c6b2   ; un punto
	ld (0d49bh),a		;c6b4   ; guarda el byte de la pantalla
	and e			;c6b7
	jp nz,rellena_21		;c6b8
	call para_escribir		;c6bb   ; prepara la VRAM para escribir en HL
	exx			;c6be
	ld a,d			;c6bf
	exx			;c6c0
	and e			;c6c1
	or (ix-001h)		;c6c2
	out (098h),a		;c6c5   ; lo pinta
	push de			;c6c7
	call pinta_color		;c6c8   ; pone el color en el byte de ese punto
	pop de			;c6cb
	ld a,c			;c6cc
	or a			;c6cd
	jp z,rellena_21		;c6ce
	bit 1,d		;c6d1
	jr nz,rellena_16		;c6d3
	exx			;c6d5
	ld e,a			;c6d6
	ld a,c			;c6d7
	or a			;c6d8
	jp z,rellena_13		;c6d9
	cp e			;c6dc
	jp c,rellena_13		;c6dd
	exx			;c6e0
	ld a,d			;c6e1
	or 003h		;c6e2
	ld d,a			;c6e4
	jp rellena_16		;c6e5
rellena_13:
	call para_leer		;c6e8   ; prepara la VRAM para leer de HL
	in a,(098h)		;c6eb   ; lee de la VRAM
	exx			;c6ed
	and e			;c6ee
	jr nz,rellena_14		;c6ef
	scf			;c6f1
rellena_14:
	bit 0,d		;c6f2
	jp nz,rellena_15		;c6f4
	jr nc,rellena_16		;c6f7
	ex af,af'			;c6f9
	dec a			;c6fa
	jr z,rellena_22		;c6fb
	ex af,af'			;c6fd
	push bc			;c6fe   ; un hueco nuevo: lo apunta en la pila
	set 0,d		;c6ff
	jp rellena_16		;c701
rellena_15:
	jp c,rellena_16		;c704
	res 0,d		;c707
rellena_16:
	dec c			;c709
rellena_17:
	sla e		;c70a
	jp nc,rellena_12		;c70c
	ld e,001h		;c70f
rellena_18:
	dec hl			;c711
	dec hl			;c712
	dec hl			;c713
	dec hl			;c714
	dec hl			;c715
	dec hl			;c716
	dec hl			;c717
	dec hl			;c718
	call para_leer		;c719   ; prepara la VRAM para leer de HL
	in a,(098h)		;c71c   ; lee de la VRAM
	exx			;c71e
	dec hl			;c71f
	dec hl			;c720
	dec hl			;c721
	dec hl			;c722
	dec hl			;c723
	dec hl			;c724
	dec hl			;c725
	dec hl			;c726
	or a			;c727
	jr nz,rellena_20		;c728
	exx			;c72a
	bit 1,d		;c72b
	exx			;c72d
	jr nz,rellena_19		;c72e
	call para_leer		;c730   ; prepara la VRAM para leer de HL
	in a,(098h)		;c733   ; lee de la VRAM
	or a			;c735
	jr nz,rellena_20		;c736
	exx			;c738
	bit 0,d		;c739
	exx			;c73b
	jr z,rellena_20		;c73c
rellena_19:
	exx			;c73e
	call para_escribir		;c73f   ; el byte entero
	exx			;c742
	ld a,d			;c743
	exx			;c744
	out (098h),a		;c745   ; a la VRAM
	push de			;c747
	call pinta_color		;c748   ; pone el color en el byte de ese punto
	pop de			;c74b
	ld a,c			;c74c
	sub 008h		;c74d
	ld c,a			;c74f
	jr c,rellena_21		;c750
	jp rellena_18		;c752
rellena_20:
	exx			;c755
	jp rellena_12		;c756
rellena_21:
	ex af,af'			;c759
	inc a			;c75a
	ex af,af'			;c75b
	pop bc			;c75c
	ld a,b			;c75d
	inc a			;c75e
	jp nz,rellena_4		;c75f
rellena_22:
	ld bc,(0c837h)		;c762   ; el punto donde se empieza a rellenar
	bit 7,d		;c766
	jr nz,rellena_23		;c768
	set 7,d		;c76a
	inc b			;c76c
	ld a,b			;c76d   ; fuera?
	cp 0b0h		;c76e
	jp c,rellena_3		;c770
rellena_23:
	ld sp,(0c839h)		;c773   ; la pila guardada
	pop ix		;c777   ; repone los registros
	pop iy		;c779
	ret			;c77b
mascara_del_punto:		; El bit del punto, y su direccion
	push bc			;c77c
	call punto_a_direccion		;c77d   ; la direccion del punto
	ld bc,0c789h		;c780
	add a,c			;c783
	ld c,a			;c784
	ld a,(bc)			;c785
	ld e,a			;c786
	pop bc			;c787
	ret			;c788

; ----------------------------------------------------------------------
; DATOS puntos: Un bit por columna
;   0xc789..0xc791  (8 bytes)
DATA_puntos:
	defb 080h,040h,020h,010h,008h,004h,002h,001h	; c789  .@ .....

; ======================================================================
; CODIGO 0xc791..0xc831  (160 bytes)
; ======================================================================


recta:		; De un punto a otro
	ld a,c			;c791
	cp b			;c792
	jr nc,recta_1		;c793   ; que lado es mas largo?
	ld l,c			;c795
	push de			;c796
	xor a			;c797
	ld e,a			;c798
	jr recta_2		;c799
recta_1:
	or c			;c79b
	ret z			;c79c
	ld l,b			;c79d
	ld b,c			;c79e
	push de			;c79f
	ld d,000h		;c7a0
recta_2:
	ld h,b			;c7a2
	ld a,b			;c7a3
	rra			;c7a4
recta_3:
	add a,l			;c7a5
	jr c,recta_4		;c7a6
	cp h			;c7a8
	jr c,recta_5		;c7a9
recta_4:
	sub h			;c7ab
	ld c,a			;c7ac
	exx			;c7ad
	pop bc			;c7ae   ; un paso en los dos sentidos
	push bc			;c7af
	jr recta_6		;c7b0
recta_5:
	ld c,a			;c7b2
	push de			;c7b3
	exx			;c7b4
	pop bc			;c7b5
recta_6:
	ld hl,(0cf83h)		;c7b6   ; el punto donde esta el lapiz
	ld a,b			;c7b9
	add a,h			;c7ba
	ld b,a			;c7bb
	ld a,c			;c7bc
	inc a			;c7bd
	add a,l			;c7be
	jr c,recta_8		;c7bf
	jr z,recta_9		;c7c1
recta_7:
	dec a			;c7c3
	ld c,a			;c7c4
	call pinta_punto		;c7c5   ; el punto
	exx			;c7c8
	ld a,c			;c7c9
	djnz recta_3		;c7ca
	pop de			;c7cc
	ret			;c7cd
recta_8:
	jr z,recta_7		;c7ce
recta_9:
	ld a,067h		;c7d0   ; error 103: se sale
	jp sale_con_error		;c7d2
pinta_punto:		; Pinta el punto (C, B)
	ld (0cf83h),bc		;c7d5   ; guarda el punto donde esta el lapiz
	call punto_a_direccion		;c7d9   ; la direccion del punto
	ld b,a			;c7dc
	inc b			;c7dd
	ld a,0feh		;c7de
pinta_punto_1:
	rrca			;c7e0
	djnz pinta_punto_1		;c7e1
	ld b,a			;c7e3   ; un cero en el bit del punto
	call para_leer		;c7e4   ; prepara la VRAM para leer de HL
	in a,(098h)		;c7e7   ; lee de la VRAM
	ld c,(iy+002h)		;c7e9   ; como se pinta
	bit 0,c		;c7ec
	jr nz,pinta_punto_2		;c7ee
	and b			;c7f0   ; quitar, poner o cambiar
pinta_punto_2:
	bit 2,c		;c7f1
	jr nz,pinta_punto_3		;c7f3
	xor b			;c7f5
	cpl			;c7f6
pinta_punto_3:
	ld b,a			;c7f7
	call para_escribir		;c7f8   ; prepara la VRAM para escribir en HL
	ld a,b			;c7fb
	out (098h),a		;c7fc   ; el punto
pinta_color:		; Pone el color en el byte de ese punto
	set 5,h		;c7fe   ; los colores, 0x2000 mas alla
	ld de,(0cf85h)		;c800   ; el color y su mascara
	call para_leer		;c804   ; prepara la VRAM para leer de HL
	in a,(098h)		;c807   ; lee de la VRAM
	xor e			;c809
	and d			;c80a
	xor e			;c80b
	push af			;c80c
	call para_escribir		;c80d   ; prepara la VRAM para escribir en HL
	pop af			;c810
	out (098h),a		;c811   ; y su color
	res 5,h		;c813
	ret			;c815
punto_a_direccion:		; La direccion del punto (C, B)
	ld a,0afh		;c816   ; 175 menos la altura: el cero, abajo
	sub b			;c818
	jp c,recta_9		;c819   ; fuera de la pantalla
	ld b,a			;c81c   ; la linea de la casilla
	and 007h		;c81d   ; la linea de la casilla
	ld l,a			;c81f
	ld a,c			;c820
	and 0f8h		;c821
	or l			;c823
	ld l,a			;c824
	ld a,b			;c825
	srl a		;c826
	srl a		;c828
	srl a		;c82a
	ld h,a			;c82c
	ld a,c			;c82d
	and 007h		;c82e
	ret			;c830

; ----------------------------------------------------------------------
; DATOS var_dibujo: Por donde va el dibujo, su escala, sus signos y la pila
;   guardada
;   0xc831..0xc83b  (10 bytes)
DATA_var_dibujo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c831  ..........

; ======================================================================
; CODIGO 0xc83b..0xc8ce  (147 bytes)
; ======================================================================


pulsa_una_tecla:		; Escribe el mensaje del sistema 16 y espera una tecla. La llama lo que se copia a 0xF975 en la primera parte
	call suelta_la_palabra		;c83b   ; lo que quede a medias
	ld l,010h		;c83e   ; el 16, que en este juego esta vacio
	call mensaje_del_sistema		;c840   ; el mensaje del sistema L
	call suelta_la_palabra		;c843   ; escribe la palabra que estaba esperando
	ld a,(0d08ch)		;c846   ; las filas de la ventana
	inc a			;c849   ; y una mas
mas_y_espera:		; Apunta las lineas que caben y espera una tecla
	ld (0d089h),a		;c84a   ; guarda las lineas que quedan para el (mas...)
	bit 2,(ix+031h)		;c84d   ; la 49: como se cuenta
	jr z,lee_tecla		;c851   ; espera una tecla
	ld a,(0d0cbh)		;c853   ; el tiempo para escribir
	or a			;c856
	jr nz,lee_tecla_o_tiempo		;c857
lee_tecla:		; Espera una tecla
	push de			;c859
	call con_la_bios		;c85a   ; pone la BIOS
lee_tecla_1:
	call 0009ch		;c85d   ; BIOS CHSNS - Tests the status of the keyboard buffer | CHSNS
	jr z,lee_tecla_1		;c860   ; todavia no
	jr espera_DE_3		;c862
lee_tecla_o_tiempo:
	push de			;c864
	ld d,(ix+030h)		;c865   ; la 48: el tiempo para escribir
	ld e,000h		;c868
	srl d		;c86a   ; por 64
	rr e		;c86c
	srl d		;c86e
	rr e		;c870
	jr espera_DE_1		;c872
espera_DE:		; DE interrupciones, o una tecla
	push de			;c874
espera_DE_1:
	call con_la_bios		;c875   ; pone la BIOS
	halt			;c878   ; una interrupcion
espera_DE_2:
	call 0009ch		;c879   ; BIOS CHSNS - Tests the status of the keyboard buffer | CHSNS
	jr nz,espera_DE_3		;c87c   ; hay una tecla
	call un_halt		;c87e   ; espera una interrupcion
	dec de			;c881
	ld a,d			;c882
	or e			;c883   ; se acabo el tiempo
	jr nz,espera_DE_2		;c884
	jr espera_DE_4		;c886
espera_DE_3:
	call 0009fh		;c888   ; BIOS CHGET - One character input (waiting) | CHGET
	scf			;c88b
espera_DE_4:
	push af			;c88c
	call con_toda_la_ram		;c88d   ; pone toda la RAM
	pop af			;c890
	pop de			;c891
	ret			;c892

; ----------------------------------------------------------------------
; ===== LAS VENTANAS =====
; ----------------------------------------------------------------------
pon_ventana:		; La ventana A: guarda los 16 bytes de la de ahora y trae los suyos
	cp (ix-01ah)		;c893   ; la ventana que esta puesta
	ret z			;c896
	push af			;c897
	call suelta_la_palabra		;c898   ; escribe la palabra que estaba esperando
	ld a,(0d081h)		;c89b   ; la guarda
	call ficha_de_ventana		;c89e   ; donde se guarda la ventana A
	ex de,hl			;c8a1   ; se guarda la de ahora
	ld hl,0d082h		;c8a2   ; la ficha de la ventana puesta
	ld bc,00010h		;c8a5   ; 16 bytes
	ldir		;c8a8   ; copia 16 bytes
	pop af			;c8aa   ; 16 bytes
	push af			;c8ab
	ld (0d081h),a		;c8ac   ; guarda la ventana puesta
	call ficha_de_ventana		;c8af   ; donde se guarda la ventana A
	ld de,0d082h		;c8b2   ; la ficha de la ventana puesta
	ld bc,00010h		;c8b5   ; y trae la otra
	ldir		;c8b8   ; copia 16 bytes
	ld a,(0d086h)		;c8ba   ; los colores de la ventana
	ld (0cf85h),a		;c8bd   ; los colores de la nueva
	pop af			;c8c0
	ret			;c8c1
ficha_de_ventana:		; Donde se guarda la ventana A
	ld hl,0cfefh		;c8c2   ; la primera ficha, y dieciseis bytes por ventana
	rlca			;c8c5
	rlca			;c8c6
	rlca			;c8c7
	rlca			;c8c8
	ld e,a			;c8c9
	ld d,000h		;c8ca
	add hl,de			;c8cc
	ret			;c8cd

; ----------------------------------------------------------------------
; DATOS limpia_si_toca: Restos de otra version: "bit 6,(ix+29)" y "ret nz".
;   Nadie salta aqui
;   0xc8ce..0xc8d3  (5 bytes)
DATA_limpia_si_toca:
	defb 0ddh,0cbh,01dh,076h,0c0h	; c8ce

; ======================================================================
; CODIGO 0xc8d3..0xcc30  (861 bytes)
; ======================================================================


limpia_ventana:		; Borra la ventana y lleva el cursor arriba
	push bc			;c8d3
	push hl			;c8d4
	push de			;c8d5
	call olvida_la_palabra		;c8d6   ; vacia la palabra pendiente
	call cursor_al_principio		;c8d9   ; lleva el cursor a la esquina de la ventana
	call borra_la_ventana		;c8dc   ; borra la ventana entera
	pop de			;c8df
	pop hl			;c8e0
	pop bc			;c8e1
	ret			;c8e2
cursor_al_principio:		; Lleva el cursor a la esquina de la ventana
	ld a,(0d08dh)		;c8e3   ; la primera fila
	ld (0d090h),a		;c8e6   ; guarda la fila del cursor
	call fila_a_direccion		;c8e9   ; la fila A, como direccion de la VRAM
	ld (0d087h),hl		;c8ec   ; guarda la fila de la VRAM
	ld a,(0d08eh)		;c8ef   ; la primera columna
	ld (0d08fh),a		;c8f2   ; guarda la columna del cursor
	ld a,(0d08ch)		;c8f5   ; las filas de la ventana
	ld (0d089h),a		;c8f8   ; guarda las lineas que quedan para el (mas...)
	ret			;c8fb
mueve_el_cursor:		; Lleva el cursor a la fila D y la columna E, si caen dentro
	ld a,d			;c8fc
	cp (ix-00eh)		;c8fd   ; mas arriba que la ventana?
	jr c,mueve_el_cursor_1		;c900
	ld a,(0d08dh)		;c902   ; la primera fila
	add a,(ix-00fh)		;c905   ; las filas
	cp d			;c908   ; mas abajo?
	jr c,mueve_el_cursor_1		;c909
	ld a,e			;c90b
	cp (ix-00dh)		;c90c   ; a la izquierda?
	jr c,mueve_el_cursor_1		;c90f
	ld a,(0d08eh)		;c911   ; la primera columna
	add a,(ix-010h)		;c914   ; las columnas
	dec a			;c917
	cp e			;c918   ; a la derecha?
	jr nc,mueve_el_cursor_2		;c919
mueve_el_cursor_1:
	ld e,(ix-00dh)		;c91b   ; fuera: en la esquina
	ld d,(ix-00eh)		;c91e   ; la primera fila
mueve_el_cursor_2:
	ld (ix-00ch),e		;c921   ; la columna
	ld a,d			;c924
	ld (0d090h),a		;c925   ; guarda la fila del cursor
	call fila_a_direccion		;c928   ; fuera: en la esquina
	ld (0d087h),hl		;c92b   ; guarda la fila de la VRAM
	ret			;c92e
recorta_la_ventana:		; Que la ventana no se salga de la pantalla
	ld a,(0d08dh)		;c92f   ; la primera fila
	add a,(ix-00fh)		;c932   ; las filas
	cp 018h		;c935   ; 24 filas
	jr c,recorta_la_ventana_1		;c937
	ld a,017h		;c939
	sub (ix-00eh)		;c93b   ; la primera fila
	ld (0d08ch),a		;c93e   ; guarda las filas de la ventana
recorta_la_ventana_1:
	ld a,(0d08eh)		;c941   ; la primera columna
	add a,(ix-010h)		;c944   ; las columnas
	cp 02bh		;c947   ; 42 columnas
	ret c			;c949   ; 24 filas
	ld a,02ah		;c94a
	sub (ix-00dh)		;c94c   ; la primera columna
	ld (0d08bh),a		;c94f   ; guarda las columnas de la ventana
	ret			;c952
salto_de_linea:		; Escribe un salto de linea
	ld a,00dh		;c953
escribe_letra:		; La letra A; de la 128 en adelante, un trozo de los que se repiten
	push ix		;c955
	ld ix,0d09bh		;c957   ; las marcas
	cp 080h		;c95b   ; de la 128 en adelante, un trozo
	jr c,letra_suelta_1		;c95d
	bit 2,(ix-003h)		;c95f   ; 42 columnas
	jr z,letra_suelta_1		;c963
	push hl			;c965
	ld hl,(00108h)		;c966   ; los trozos de texto repetidos
	sub 07fh		;c969   ; de la 128 en adelante
escribe_letra_1:
	bit 7,(hl)		;c96b   ; busca su principio
	inc hl			;c96d
	jr z,escribe_letra_1		;c96e
	dec a			;c970
	jr nz,escribe_letra_1		;c971
escribe_letra_2:
	ld a,(hl)			;c973
	add a,080h		;c974   ; la ultima letra lleva el bit 7
	jr c,letra_suelta_2		;c976
	add a,080h		;c978   ; la ultima letra lleva el bit 7
	call letra_suelta		;c97a   ; junta las letras hasta tener la palabra, para no partirla
	inc hl			;c97d
	jr escribe_letra_2		;c97e
letra_suelta:		; Junta las letras hasta tener la palabra, para no partirla
	push ix		;c980
letra_suelta_1:
	push hl			;c982
letra_suelta_2:
	push de			;c983
	push bc			;c984
	cp 00dh		;c985   ; un salto
	jr z,es_un_salto		;c987
	cp 010h		;c989   ; un mando
	jr c,es_un_mando		;c98b
	bit 0,(ix-00ah)		;c98d   ; las letras de arriba
	jr z,letra_suelta_3		;c991
	or 080h		;c993
letra_suelta_3:
	bit 6,(ix-00ah)		;c995   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr z,letra_suelta_5		;c999
	cp 020h		;c99b   ; un espacio: la palabra esta entera
	jr z,letra_suelta_4		;c99d
	cp 0a0h		;c99f
	jr z,letra_suelta_4		;c9a1
	push af			;c9a3
	ld a,(0cfa5h)		;c9a4   ; cuantas letras hay pendientes
	cp 028h		;c9a7   ; cuarenta letras, sin espacios
	call z,suelta_la_palabra		;c9a9   ; escribe la palabra que estaba esperando
	pop af			;c9ac
	res 5,(ix-00ah)		;c9ad   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld hl,(0cfceh)		;c9b1   ; donde va la letra siguiente
	ld (hl),a			;c9b4   ; la aniade
	inc hl			;c9b5
	ld (0cfceh),hl		;c9b6   ; guarda donde va la letra siguiente
	ld hl,0cfa5h		;c9b9   ; cuantas letras hay pendientes
	inc (hl)			;c9bc
	jr es_un_salto_1		;c9bd
letra_suelta_4:
	bit 5,(ix-00ah)		;c9bf   ; recien saltada, los espacios no cuentan
	jr nz,es_un_salto_1		;c9c3
	push af			;c9c5
	call suelta_la_palabra		;c9c6   ; escribe la palabra que estaba esperando
	pop af			;c9c9
	bit 5,(ix-00ah)		;c9ca   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
letra_suelta_5:
	call z,letra_a_la_ventana		;c9ce   ; escribe la letra y mira si se ha llenado la linea
	jr es_un_salto_1		;c9d1
es_un_salto:
	call suelta_la_palabra		;c9d3   ; escribe la palabra que estaba esperando
	bit 7,(ix-00ah)		;c9d6   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;c9da   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	call z,linea_nueva		;c9de   ; baja de linea y cuenta las que van
es_un_salto_1:
	pop bc			;c9e1
	pop de			;c9e2
	pop hl			;c9e3
	pop ix		;c9e4
	ret			;c9e6
es_un_mando:
	cp 00fh		;c9e7   ; 0x0F: la letra de siempre
	jr nz,es_un_mando_1		;c9e9
	res 0,(ix-00ah)		;c9eb   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr es_un_salto_1		;c9ef
es_un_mando_1:
	cp 00eh		;c9f1   ; 0x0E: la otra
	jr nz,es_un_mando_2		;c9f3
	set 0,(ix-00ah)		;c9f5   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr es_un_salto_1		;c9f9
es_un_mando_2:
	push af			;c9fb
	call suelta_la_palabra		;c9fc   ; escribe la palabra que estaba esperando
	pop af			;c9ff
	cp 00bh		;ca00   ; 0x0B: limpia la ventana
	jr nz,es_un_mando_3		;ca02
	call limpia_ventana		;ca04   ; borra la ventana y lleva el cursor arriba
	jr es_un_salto_1		;ca07
es_un_mando_3:
	cp 00ch		;ca09   ; 0x0C: espera una tecla
	jr nz,es_un_salto_1		;ca0b
	ld a,(0d08ch)		;ca0d   ; las filas de la ventana
	call mas_y_espera		;ca10   ; apunta las lineas que caben y espera una tecla
	jr es_un_salto_1		;ca13
linea_nueva:		; Baja de linea y cuenta las que van
	ld a,00dh		;ca15
	call pinta_letra		;ca17   ; pinta la letra A, o hace el salto o el borrado
cuenta_lineas:		; "(mas...)" al llenarse la ventana
	ld hl,0d089h		;ca1a   ; las lineas que quedan para el (mas...)
	dec (hl)			;ca1d
	ret nz			;ca1e
	ld a,(0d08ch)		;ca1f   ; otra pantalla de lineas
	ld (hl),a			;ca22
	bit 6,(ix-004h)		;ca23   ; bit 6, sin (mas...); 7, dibujo pedido
	ret nz			;ca27
	bit 1,(ix-00ah)		;ca28   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret nz			;ca2c
	ld l,020h		;ca2d
	call sitio_del_sistema		;ca2f   ; el mensaje del sistema L
	ld a,(0d091h)		;ca32   ; como escribe la ventana
	push af			;ca35
	ld a,002h		;ca36   ; con la letra normal
	ld (0d091h),a		;ca38   ; guarda como escribe la ventana
cuenta_lineas_1:
	ld a,(hl)			;ca3b
	cpl			;ca3c
	cp 00ah		;ca3d
	jr z,cuenta_lineas_2		;ca3f
	inc hl			;ca41
	call escribe_letra		;ca42   ; la letra A
	jr cuenta_lineas_1		;ca45
cuenta_lineas_2:
	pop af			;ca47
	ld (0d091h),a		;ca48   ; guarda como escribe la ventana
	bit 1,(ix+031h)		;ca4b   ; la 49: como se cuenta
	jr z,cuenta_lineas_3		;ca4f
	ld a,(0d0cbh)		;ca51   ; el tiempo para escribir
	or a			;ca54
	jr z,cuenta_lineas_3		;ca55
	call lee_tecla_o_tiempo		;ca57   ; con tiempo
	jr cuenta_lineas_4		;ca5a
cuenta_lineas_3:
	call lee_tecla		;ca5c   ; sin el
cuenta_lineas_4:
	ld a,(0d08fh)		;ca5f   ; la columna del cursor
	cp (ix-00dh)		;ca62   ; la primera columna
	ret z			;ca65
	ld a,008h		;ca66
	call pinta_letra		;ca68   ; pinta la letra A, o hace el salto o el borrado
	ld a,020h		;ca6b
	call pinta_letra		;ca6d   ; pinta la letra A, o hace el salto o el borrado
	ld a,008h		;ca70
	call pinta_letra		;ca72   ; pinta la letra A, o hace el salto o el borrado
	jr cuenta_lineas_4		;ca75
letra_a_la_ventana:		; Escribe la letra y mira si se ha llenado la linea
	ld e,a			;ca77
	push de			;ca78
	call pinta_letra		;ca79   ; pinta la letra A, o hace el salto o el borrado
	pop de			;ca7c
	res 7,(ix-00ah)		;ca7d   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld a,(0d08fh)		;ca81   ; la columna del cursor
	cp (ix-00dh)		;ca84   ; la primera columna
	ret nz			;ca87
	ld a,e			;ca88
	cp 020h		;ca89   ; un espacio al final no pasa a la otra linea
	jr nz,letra_a_la_ventana_1		;ca8b
	bit 6,(ix-00ah)		;ca8d   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr z,letra_a_la_ventana_1		;ca91
	set 5,(ix-00ah)		;ca93   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
letra_a_la_ventana_1:
	call cuenta_lineas		;ca97   ; "
	set 7,(ix-00ah)		;ca9a   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret			;ca9e
suelta_la_palabra:		; Escribe la palabra que estaba esperando; si no cabe, en la linea siguiente
	bit 6,(ix-00ah)		;ca9f   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret z			;caa3
	ld a,(0cfa5h)		;caa4   ; cuantas letras hay pendientes
	or a			;caa7
	ret z			;caa8
	ld a,(0d08eh)		;caa9   ; la primera columna
	add a,(ix-010h)		;caac   ; las columnas
	ld hl,0d08fh		;caaf   ; la columna del cursor
	sub (hl)			;cab2   ; lo que queda de linea
	ld hl,0cfa5h		;cab3   ; cuantas letras hay pendientes
	cp (hl)			;cab6
	jr z,suelta_la_palabra_1		;cab7   ; cabe justo?
	jr nc,suelta_la_palabra_2		;cab9
	ld a,(0d08fh)		;cabb   ; no cabe: a la linea siguiente
	cp (ix-00dh)		;cabe   ; la primera columna
	call nz,linea_nueva		;cac1   ; baja de linea y cuenta las que van
	jr suelta_la_palabra_2		;cac4
suelta_la_palabra_1:
	set 5,(ix-00ah)		;cac6   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
suelta_la_palabra_2:
	ld bc,(0cfa4h)		;caca   ; cuantos objetos van, uno dentro de otro
	ld hl,0cfa6h		;cace   ; la palabra pendiente
suelta_la_palabra_3:
	ld a,(hl)			;cad1   ; letra a letra
	push hl			;cad2
	push bc			;cad3
	call letra_a_la_ventana		;cad4   ; escribe la letra y mira si se ha llenado la linea
	pop bc			;cad7
	pop hl			;cad8
	inc hl			;cad9
	djnz suelta_la_palabra_3		;cada
	jr olvida_la_palabra_1		;cadc
olvida_la_palabra:		; Vacia la palabra pendiente
	res 5,(ix-00ah)		;cade   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
olvida_la_palabra_1:
	ld hl,0cfa6h		;cae2   ; la palabra pendiente
	ld (0cfceh),hl		;cae5   ; guarda donde va la letra siguiente
	xor a			;cae8
	ld (0cfa5h),a		;cae9   ; guarda cuantas letras hay pendientes
	ret			;caec
pinta_letra:		; Pinta la letra A, o hace el salto o el borrado
	push hl			;caed
	push de			;caee
	push bc			;caef
	push af			;caf0
	call quita_el_cursor		;caf1   ; quita el cursor, si estaba
	pop af			;caf4
	cp 008h		;caf5
	call z,atras		;caf7   ; una letra hacia atras
	cp 00dh		;cafa
	call z,baja_de_linea		;cafc   ; al principio de la linea siguiente
	or a			;caff
	call nz,dibuja_letra		;cb00   ; letras de seis puntos
	call quita_el_cursor		;cb03   ; quita el cursor, si estaba
	pop bc			;cb06
	pop de			;cb07
	pop hl			;cb08
	ret			;cb09
quita_el_cursor:		; Quita el cursor, si estaba
	bit 3,(ix-00ah)		;cb0a   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret z			;cb0e
pon_cursor:		; Pinta un "_" en el sitio de la letra
	set 4,(ix-00ah)		;cb0f   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld a,05fh		;cb13
	call dibuja_letra		;cb15   ; letras de seis puntos
	res 4,(ix-00ah)		;cb18   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
atras:		; Una letra hacia atras
	ld hl,0d08fh		;cb1c   ; la columna del cursor
	ld a,(0d08eh)		;cb1f   ; la primera columna
	cp (hl)			;cb22
	jr z,atras_1		;cb23
	dec (hl)			;cb25
	jr atras_2		;cb26
atras_1:
	ld hl,0d08dh		;cb28   ; la primera fila
	ld a,(0d090h)		;cb2b   ; la fila del cursor
	cp (hl)			;cb2e
	jr z,atras_2		;cb2f
	dec a			;cb31
	ld (0d090h),a		;cb32   ; a la linea de arriba
	call fila_a_direccion		;cb35   ; la fila A, como direccion de la VRAM
	ld (0d087h),hl		;cb38   ; guarda la fila de la VRAM
	ld a,(0d08eh)		;cb3b   ; la primera columna
	add a,(ix-010h)		;cb3e   ; las columnas
	dec a			;cb41
	ld (0d08fh),a		;cb42   ; guarda la columna del cursor
atras_2:
	xor a			;cb45
	ret			;cb46
baja_de_linea:		; Al principio de la linea siguiente
	ld a,(0d08eh)		;cb47   ; la primera columna
	add a,(ix-010h)		;cb4a   ; las columnas
	cp (ix-00ch)		;cb4d   ; la columna
	jr z,baja_de_linea_1		;cb50
	ld a,020h		;cb52
	call dibuja_letra		;cb54   ; letras de seis puntos
	jr baja_de_linea		;cb57
baja_de_linea_1:
	ld hl,0d090h		;cb59   ; la fila del cursor
	ld a,(0d08dh)		;cb5c   ; la primera fila
	add a,(ix-00fh)		;cb5f   ; las filas
	cp (hl)			;cb62
	jr z,baja_de_linea_2		;cb63
	inc (hl)			;cb65   ; una linea mas
	ld a,(hl)			;cb66
	call fila_a_direccion		;cb67   ; la fila A, como direccion de la VRAM
	ld (0d087h),hl		;cb6a   ; guarda la fila de la VRAM
baja_de_linea_2:
	call z,sube_la_ventana		;cb6d   ; la ultima: sube todo
	ld a,(0d08eh)		;cb70   ; la primera columna
	ld (0d08fh),a		;cb73   ; guarda la columna del cursor
	xor a			;cb76
	ret			;cb77
dibuja_letra:		; Letras de seis puntos: caben 42 por linea, a caballo entre dos bytes
	push af			;cb78
	ld a,(0d08eh)		;cb79   ; la primera columna
	add a,(ix-010h)		;cb7c   ; las columnas
	cp (ix-00ch)		;cb7f   ; se ha acabado la linea?
	jp nz,dibuja_letra_1		;cb82
	call baja_de_linea		;cb85   ; al principio de la linea siguiente
dibuja_letra_1:
	ld a,(0d08fh)		;cb88   ; la columna del cursor
	call letra_a_punto		;cb8b   ; la columna A, en casillas
	and 003h		;cb8e
	bit 1,a		;cb90   ; seis puntos por letra: cuatro letras, tres casillas
	jr z,dibuja_letra_2		;cb92
	inc hl			;cb94
dibuja_letra_2:
	sla l		;cb95
	rl h		;cb97
	sla l		;cb99
	rl h		;cb9b
	sla l		;cb9d
	rl h		;cb9f   ; por ocho
	ld de,(0d087h)		;cba1   ; la fila de la VRAM
	add hl,de			;cba5
	push af			;cba6
	call para_leer		;cba7   ; lee de la VRAM las dos casillas
	ld b,010h		;cbaa   ; dos casillas, dieciseis lineas
	ld de,0cf88h		;cbac   ; las dos casillas de la letra
dibuja_letra_3:
	in a,(098h)		;cbaf   ; las lee
	ld (de),a			;cbb1
	inc de			;cbb2
	djnz dibuja_letra_3		;cbb3
	pop af			;cbb5
	ex (sp),hl			;cbb6
	push hl			;cbb7
	rlca			;cbb8
	ld d,000h		;cbb9
	ld e,a			;cbbb
	ld bc,0ffffh		;cbbc
	bit 4,(ix-00ah)		;cbbf   ; el cursor no borra
	jr nz,dibuja_letra_4		;cbc3
	ld hl,0cc4ch		;cbc5
	add hl,de			;cbc8
	ld c,(hl)			;cbc9
	inc hl			;cbca
	ld b,(hl)			;cbcb
dibuja_letra_4:
	rlc e		;cbcc
	rlc e		;cbce
	ld hl,corre_letra_0		;cbd0
	add hl,de			;cbd3
	ld (0cbebh),hl		;cbd4   ; cambia el "call" de 0xCBEA
	ld de,(0aff7h)		;cbd7   ; la letra
	pop af			;cbdb   ; la letra, por ocho
	ld l,a			;cbdc
	ld h,000h		;cbdd
	add hl,hl			;cbdf
	add hl,hl			;cbe0
	add hl,hl			;cbe1
	add hl,de			;cbe2
	ld de,0cf88h		;cbe3   ; las dos casillas de la letra
	ld a,008h		;cbe6   ; ocho lineas
dibuja_letra_5:
	ex af,af'			;cbe8
una_linea_de_letra:
	push hl			;cbe9
	call corre_letra_0		;cbea   ; la letra, sin correr
	ld a,(de)			;cbed   ; el hueco de la letra
	and b			;cbee
	xor h			;cbef   ; y la letra
	ld (de),a			;cbf0
	inc de			;cbf1
	inc de			;cbf2   ; la casilla de al lado
	inc de			;cbf3
	inc de			;cbf4
	inc de			;cbf5
	inc de			;cbf6
	inc de			;cbf7
	inc de			;cbf8
	ld a,(de)			;cbf9
	and c			;cbfa
	xor l			;cbfb
	ld (de),a			;cbfc
	dec de			;cbfd
	dec de			;cbfe
	dec de			;cbff
	dec de			;cc00
	dec de			;cc01
	dec de			;cc02
	dec de			;cc03
	pop hl			;cc04
	inc hl			;cc05
	ex af,af'			;cc06
	dec a			;cc07
	jr nz,dibuja_letra_5		;cc08
	pop hl			;cc0a
	call para_escribir		;cc0b   ; y las escribe
	ld de,0cf88h		;cc0e   ; las dos casillas de la letra
	ld b,010h		;cc11
una_linea_de_letra_1:
	ld a,(de)			;cc13
	out (098h),a		;cc14   ; las escribe
	inc de			;cc16
	djnz una_linea_de_letra_1		;cc17
	set 5,h		;cc19   ; los colores
	call para_escribir		;cc1b   ; prepara la VRAM para escribir en HL
	ld a,(0cf85h)		;cc1e   ; el color y su mascara
	ld b,010h		;cc21
una_linea_de_letra_2:
	out (098h),a		;cc23   ; a la VRAM
	djnz una_linea_de_letra_2		;cc25
	ld hl,0d08fh		;cc27   ; la columna del cursor
	inc (hl)			;cc2a
	ret			;cc2b
corre_letra_0:		; La letra, sin correr. La instruccion de 0xCBEA salta a una de estas cuatro
	ld h,(hl)			;cc2c
	ld l,000h		;cc2d
	ret			;cc2f

; ----------------------------------------------------------------------
; DATOS sin_uso_4: Cuatro ceros
;   0xcc30..0xcc34  (4 bytes)
DATA_sin_uso_4:
	defb 000h,000h,000h,000h	; cc30

; ======================================================================
; CODIGO 0xcc34..0xcc3a  (6 bytes)
; ======================================================================


corre_letra_2:		; Dos puntos a la derecha
	ld l,(hl)			;cc34
	ld h,000h		;cc35
	add hl,hl			;cc37
	add hl,hl			;cc38
	ret			;cc39

; ----------------------------------------------------------------------
; DATOS sin_uso_5: Dos ceros
;   0xcc3a..0xcc3c  (2 bytes)
DATA_sin_uso_5:
	defb 000h,000h	; cc3a

; ======================================================================
; CODIGO 0xcc3c..0xcc4c  (16 bytes)
; ======================================================================


corre_letra_4:		; Cuatro puntos
	ld l,(hl)			;cc3c
	ld h,000h		;cc3d
	add hl,hl			;cc3f
	add hl,hl			;cc40
	add hl,hl			;cc41
	add hl,hl			;cc42
	ret			;cc43
corre_letra_6:		; Y seis
	ld l,(hl)			;cc44
	ld h,000h		;cc45
	srl l		;cc47
	srl l		;cc49
	ret			;cc4b

; ----------------------------------------------------------------------
; DATOS mascaras_de_letra: Lo que se borra en cada caso
;   0xcc4c..0xcc54  (8 bytes)
DATA_mascaras_de_letra:
	defb 0ffh,003h	; cc4c
	defb 00fh,0fch	; cc4e
	defb 03fh,0f0h	; cc50
	defb 0c0h,0ffh	; cc52

; ======================================================================
; CODIGO 0xcc54..0xcd36  (226 bytes)
; ======================================================================


cursor_visible:		; Enseniar el cursor
	push hl			;cc54
	bit 3,(ix-00ah)		;cc55   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr nz,cursor_oculto_1		;cc59
	set 3,(ix-00ah)		;cc5b   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	call pon_cursor		;cc5f   ; pinta un "_" en el sitio de la letra
	jr cursor_oculto_1		;cc62
cursor_oculto:		; Esconder el cursor
	push hl			;cc64
	call quita_el_cursor		;cc65   ; quita el cursor, si estaba
	res 3,(ix-00ah)		;cc68   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
cursor_oculto_1:
	pop hl			;cc6c
	ret			;cc6d
sube_la_ventana:		; Corre el texto una linea hacia arriba, leyendo y escribiendo en la VRAM
	call ancho_en_bytes		;cc6e   ; cuantas casillas ocupa la ventana a lo ancho
	ld a,(0d08ch)		;cc71   ; las filas de la ventana
	ld c,(ix-00eh)		;cc74   ; la primera fila
	or a			;cc77
	jr z,sube_la_ventana_6		;cc78
	ld b,a			;cc7a   ; fila a fila
	ld a,(0d08ah)		;cc7b   ; las casillas de ancho
	sla a		;cc7e   ; por ocho
	sla a		;cc80
	sla a		;cc82
sube_la_ventana_1:
	push bc			;cc84
	push af			;cc85   ; por ocho
	ld a,c			;cc86
	inc a			;cc87   ; la de abajo
	call sitio_de_la_fila		;cc88   ; la direccion donde empieza la fila en la ventana
	call para_leer		;cc8b   ; prepara la VRAM para leer de HL
	pop af			;cc8e
	push af			;cc8f
	ld b,a			;cc90
	ld de,0d4a4h		;cc91   ; sitio de paso
sube_la_ventana_2:
	in a,(098h)		;cc94   ; los puntos de la fila de abajo
	ld (de),a			;cc96
	inc de			;cc97
	djnz sube_la_ventana_2		;cc98
	set 5,h		;cc9a
	call para_leer		;cc9c   ; prepara la VRAM para leer de HL
	pop af			;cc9f
	push af			;cca0
	ld b,a			;cca1
sube_la_ventana_3:
	in a,(098h)		;cca2   ; y sus colores
	ld (de),a			;cca4
	inc de			;cca5
	djnz sube_la_ventana_3		;cca6
	ld a,c			;cca8
	call sitio_de_la_fila		;cca9   ; la direccion donde empieza la fila en la ventana
	call para_escribir		;ccac   ; prepara la VRAM para escribir en HL
	pop af			;ccaf
	push af			;ccb0
	ld b,a			;ccb1
	ld de,0d4a4h		;ccb2   ; sitio de paso
sube_la_ventana_4:
	ld a,(de)			;ccb5   ; y las escribe en la de arriba
	out (098h),a		;ccb6   ; a la VRAM
	inc de			;ccb8
	djnz sube_la_ventana_4		;ccb9
	set 5,h		;ccbb
	call para_escribir		;ccbd   ; prepara la VRAM para escribir en HL
	pop af			;ccc0
	push af			;ccc1
	ld b,a			;ccc2
sube_la_ventana_5:
	ld a,(de)			;ccc3
	out (098h),a		;ccc4   ; a la VRAM
	inc de			;ccc6
	djnz sube_la_ventana_5		;ccc7
	pop af			;ccc9
	pop bc			;ccca
	inc c			;cccb
	djnz sube_la_ventana_1		;cccc
sube_la_ventana_6:
	ld b,001h		;ccce
	jr borra_la_ventana_1		;ccd0
borra_la_ventana:		; Borra la ventana entera
	ld b,(ix-00fh)		;ccd2   ; las filas
	inc b			;ccd5
	ld c,(ix-00eh)		;ccd6   ; la primera fila
borra_la_ventana_1:
	call ancho_en_bytes		;ccd9   ; cuantas casillas ocupa la ventana a lo ancho
borra_filas:		; Borra B filas desde la C
	ld (0d08ah),a		;ccdc   ; guarda las casillas de ancho
	sla a		;ccdf
	sla a		;cce1
	sla a		;cce3
borra_filas_1:
	push bc			;cce5
	push af			;cce6
	ld a,c			;cce7
	call sitio_de_la_fila		;cce8   ; la direccion donde empieza la fila en la ventana
	call para_escribir		;cceb   ; prepara la VRAM para escribir en HL
	pop af			;ccee
	push af			;ccef
	ld b,a			;ccf0
	xor a			;ccf1   ; a cero
borra_filas_2:
	out (098h),a		;ccf2   ; a cero
	djnz borra_filas_2		;ccf4
	set 5,h		;ccf6   ; los colores
	call para_escribir		;ccf8   ; prepara la VRAM para escribir en HL
	pop af			;ccfb
	push af			;ccfc   ; los colores
	ld b,a			;ccfd
	ld a,(0cf85h)		;ccfe   ; el color y su mascara
borra_filas_3:
	out (098h),a		;cd01   ; y su color
	djnz borra_filas_3		;cd03
	pop af			;cd05
	pop bc			;cd06
	inc c			;cd07
	djnz borra_filas_1		;cd08
	ret			;cd0a
ancho_en_bytes:		; Cuantas casillas ocupa la ventana a lo ancho
	push bc			;cd0b
	push hl			;cd0c
	ld a,(0d08bh)		;cd0d   ; las columnas de la ventana
	ld b,a			;cd10
	srl a		;cd11
	srl a		;cd13
	ld c,a			;cd15
	add a,a			;cd16
	add a,c			;cd17
	ld c,a			;cd18   ; por tres
	ld a,(0d08eh)		;cd19   ; la primera columna
	and 003h		;cd1c
	sla a		;cd1e
	sla a		;cd20
	ld e,a			;cd22
	ld a,b			;cd23
	and 003h		;cd24
	add a,e			;cd26
	ld e,a			;cd27
	ld d,000h		;cd28
	ld hl,0cd36h		;cd2a
	add hl,de			;cd2d
	ld a,(hl)			;cd2e   ; las que tocan por los lados
	add a,c			;cd2f
	ld (0d08ah),a		;cd30   ; guarda las casillas de ancho
	pop hl			;cd33
	pop bc			;cd34
	ret			;cd35

; ----------------------------------------------------------------------
; DATOS casillas: Las casillas de mas segun donde empiece y acabe la ventana
;   0xcd36..0xcd46  (16 bytes)
DATA_casillas:
	defb 000h,001h,002h,003h	; cd36
	defb 001h,002h,003h,003h	; cd3a
	defb 001h,002h,002h,003h	; cd3e
	defb 001h,001h,002h,003h	; cd42

; ======================================================================
; CODIGO 0xcd46..0xcd74  (46 bytes)
; ======================================================================


sitio_de_la_fila:		; La direccion donde empieza la fila en la ventana
	call fila_a_direccion		;cd46   ; la fila A, como direccion de la VRAM
	push hl			;cd49
	ld a,(0d08eh)		;cd4a   ; la primera columna
	call letra_a_punto		;cd4d   ; la columna A, en casillas
	and 003h		;cd50
	jr z,sitio_de_la_fila_1		;cd52
	dec a			;cd54
	ld e,a			;cd55
	add hl,de			;cd56
sitio_de_la_fila_1:
	sla l		;cd57   ; por ocho
	rl h		;cd59
	sla l		;cd5b
	rl h		;cd5d
	sla l		;cd5f
	rl h		;cd61
	pop de			;cd63
	add hl,de			;cd64
	ret			;cd65
letra_a_punto:		; La columna A, en casillas: tres por cada cuatro letras
	ld e,a			;cd66
	srl e		;cd67
	srl e		;cd69
	ld d,000h		;cd6b
	ld hl,00000h		;cd6d
	add hl,de			;cd70
	add hl,de			;cd71
	add hl,de			;cd72
	ret			;cd73

; ----------------------------------------------------------------------
; DATOS un_ret: Un ret suelto, al que nadie salta
;   0xcd74..0xcd75  (1 bytes)
DATA_un_ret:
	defb 0c9h	; cd74

; ======================================================================
; CODIGO 0xcd75..0xcef0  (379 bytes)
; ======================================================================


fila_a_direccion:		; La fila A, como direccion de la VRAM
	ld h,a			;cd75
	ld l,000h		;cd76
	ret			;cd78
para_escribir:		; Prepara la VRAM para escribir en HL
	ld a,l			;cd79
	out (099h),a		;cd7a   ; el puerto de mandos
	ld a,h			;cd7c
	and 03fh		;cd7d
	or 040h		;cd7f
	out (099h),a		;cd81   ; la direccion de la VRAM
	ex (sp),hl			;cd83   ; una espera para el VDP
	ex (sp),hl			;cd84
	ret			;cd85
para_leer:		; Prepara la VRAM para leer de HL
	ld a,l			;cd86
	out (099h),a		;cd87   ; la direccion de la VRAM
	ld a,h			;cd89
	and 03fh		;cd8a
	out (099h),a		;cd8c   ; la direccion de la VRAM
	ex (sp),hl			;cd8e
	ex (sp),hl			;cd8f
	ret			;cd90
pon_borde:		; El borde, de color A
	ld (0f3ebh),a		;cd91
	call con_la_bios		;cd94   ; pone la BIOS
	call 00062h		;cd97   ; BIOS CHGCLR - Changes the screen colors | CHGCLR
	jp con_toda_la_ram		;cd9a   ; pone toda la RAM
con_la_bios:		; Pone la BIOS
	ld a,(0b008h)		;cd9d   ; las ranuras con la BIOS
	out (0a8h),a		;cda0
	ei			;cda2   ; con interrupciones
	ret			;cda3
con_toda_la_ram:		; Pone toda la RAM
	di			;cda4   ; sin interrupciones
	ld a,(0b009h)		;cda5   ; las ranuras con toda la RAM
	out (0a8h),a		;cda8
	ret			;cdaa
un_halt:		; Espera una interrupcion
	halt			;cdab
	ret			;cdac

; ----------------------------------------------------------------------
; ===== LA CINTA =====
; ----------------------------------------------------------------------
graba:		; Graba la partida en la cinta
	push iy		;cdad
	call con_la_bios		;cdaf   ; pone la BIOS
	di			;cdb2
	pop de			;cdb3
	ld bc,0000fh		;cdb4   ; quince bytes
	xor a			;cdb7   ; la cabecera, quince bytes
	call graba_bloque		;cdb8   ; graba un bloque de BC bytes desde DE
	ld c,(iy+003h)		;cdbb   ; lo que ocupa
	ld b,(iy+004h)		;cdbe   ; y byte alto
	ld e,(iy+005h)		;cdc1   ; donde va
	ld d,(iy+006h)		;cdc4   ; y byte alto
	ld a,0ffh		;cdc7   ; los datos
	call graba_bloque		;cdc9   ; graba un bloque de BC bytes desde DE
	jp con_toda_la_ram		;cdcc   ; pone toda la RAM
graba_bloque:		; Graba un bloque de BC bytes desde DE
	push bc			;cdcf
	push de			;cdd0
	push af			;cdd1
	call 000eah		;cdd2   ; BIOS TAPOON - Turns on the cassette motor and writes the header | TAPOON
	pop af			;cdd5   ; una cabecera larga y otra corta
	call 000edh		;cdd6   ; BIOS TAPOUT - Writes data on the tape | TAPOUT
	ld hl,00000h		;cdd9
	pop de			;cddc
	pop bc			;cddd
graba_bloque_1:
	push bc			;cdde
	push de			;cddf
	ld a,(de)			;cde0   ; un byte
	ld e,a			;cde1
	ld d,000h		;cde2
	add hl,de			;cde4   ; suma lo grabado
	push hl			;cde5   ; a la cinta
	call 000edh		;cde6   ; BIOS TAPOUT - Writes data on the tape | a la cinta
	call 000b7h		;cde9   ; BIOS BREAKX - Tests status of CTRL-STOP | BREAKX
	jr c,cinta_cortada_1		;cdec   ; CTRL+STOP
	pop hl			;cdee
	pop de			;cdef
	pop bc			;cdf0
	inc de			;cdf1
	dec bc			;cdf2
	ld a,b			;cdf3
	or c			;cdf4
	jr nz,graba_bloque_1		;cdf5   ; quedan?
	ld a,l			;cdf7
	call 000edh		;cdf8   ; BIOS TAPOUT - Writes data on the tape | y la suma
	call 000f0h		;cdfb   ; BIOS TAPOOF - Stops writing on the tape | TAPOOF
	ret			;cdfe
cinta_cortada:		; Se ha pulsado CTRL+STOP
	call 000e7h		;cdff   ; BIOS TAPIOF - Stops reading from the tape
	jr cinta_cortada_2		;ce02
cinta_cortada_1:
	call 000f0h		;ce04   ; BIOS TAPOOF - Stops writing on the tape
cinta_cortada_2:
	call con_toda_la_ram		;ce07   ; pone toda la RAM
	ld a,065h		;ce0a
	jp sale_con_error		;ce0c
carga:		; Carga la partida de la cinta
	call con_la_bios		;ce0f   ; pone la BIOS
	di			;ce12
carga_1:
	ld de,0d6a4h		;ce13   ; la cabecera que se lee de la cinta
	ld bc,0000fh		;ce16
	xor a			;ce19
	call lee_bloque		;ce1a   ; busca una cabecera
	jr nz,carga_1		;ce1d
	set 6,(ix-004h)		;ce1f   ; bit 6, sin (mas...); 7, dibujo pedido
	ld hl,0cef0h		;ce23
	ld b,008h		;ce26   ; busca una cabecera
	call escribe_b_letras		;ce28   ; escribe B letras desde HL
	ld hl,0d6abh		;ce2b   ; su nombre
	ld b,008h		;ce2e
	call escribe_b_letras		;ce30   ; escribe B letras desde HL
	call salto_de_linea		;ce33   ; escribe un salto de linea
	res 6,(ix-004h)		;ce36   ; bit 6, sin (mas...); 7, dibujo pedido
	push iy		;ce3a
	pop hl			;ce3c
	ld de,00007h		;ce3d
	add hl,de			;ce40   ; detras de la ficha, el nombre
	ld de,0d6abh		;ce41   ; su nombre
	ld b,008h		;ce44
carga_2:
	ld a,(de)			;ce46
	cp (hl)			;ce47   ; es la que se pide?
	inc hl			;ce48
	inc de			;ce49
	jr nz,carga_1		;ce4a   ; es otro
	djnz carga_2		;ce4c   ; es otro
	set 6,(ix-004h)		;ce4e   ; bit 6, sin (mas...); 7, dibujo pedido
	ld hl,0cef8h		;ce52
	ld b,00ch		;ce55
	call escribe_b_letras		;ce57   ; escribe B letras desde HL
	res 6,(ix-004h)		;ce5a   ; bit 6, sin (mas...); 7, dibujo pedido
	ld a,(iy+003h)		;ce5e   ; lo que pide la ficha, o lo que diga la cinta
	ld b,(iy+004h)		;ce61   ; y byte alto
	ld c,a			;ce64
	or b			;ce65
	jr nz,carga_3		;ce66
	ld bc,(0d6a7h)		;ce68   ; lo que ocupa el fichero
	jr carga_4		;ce6c
carga_3:
	ld hl,(0d6a7h)		;ce6e   ; lo que ocupa el fichero
	or a			;ce71
	sbc hl,bc		;ce72
	jr nc,carga_4		;ce74
	ld c,l			;ce76
	ld b,h			;ce77
carga_4:
	ld a,(iy+005h)		;ce78   ; donde va
	ld d,(iy+006h)		;ce7b   ; y byte alto
	ld e,a			;ce7e
	or d			;ce7f
	jr nz,carga_5		;ce80
	ld de,(0d6a9h)		;ce82   ; donde va
carga_5:
	ld a,0ffh		;ce86
	call lee_bloque		;ce88   ; los datos
	jp nz,cinta_mal_1		;ce8b
	jp con_toda_la_ram		;ce8e   ; pone toda la RAM
lee_bloque:		; Lee un bloque de BC bytes en DE; NZ, no era ese
	push de			;ce91
	push bc			;ce92
	push af			;ce93
	call 000e1h		;ce94   ; BIOS TAPION - Reads the header block after turning the cassette motor on | TAPION
	jp c,cinta_cortada		;ce97
	call 000e4h		;ce9a   ; BIOS TAPIN - Reads data from the tape | TAPIN
	jp c,cinta_mal		;ce9d
	ld l,a			;cea0
	pop af			;cea1
	cp l			;cea2   ; la clase de bloque: cabecera o datos
	ld hl,00000h		;cea3
	pop bc			;cea6
	pop de			;cea7
	jr z,lee_bloque_1		;cea8
	call 000e7h		;ceaa   ; BIOS TAPIOF - Stops reading from the tape
	ld a,0ffh		;cead
	or a			;ceaf
	ret			;ceb0
lee_bloque_1:
	push bc			;ceb1
	push de			;ceb2
	push hl			;ceb3
	call 000e4h		;ceb4   ; BIOS TAPIN - Reads data from the tape | un byte de la cinta
	jp c,cinta_mal		;ceb7
	pop hl			;ceba
	pop de			;cebb   ; a su sitio
	ld (de),a			;cebc
	ld c,a			;cebd
	ld b,000h		;cebe
	add hl,bc			;cec0
	call 000b7h		;cec1   ; BIOS BREAKX - Tests status of CTRL-STOP | CTRL+STOP?
	jp c,cinta_cortada		;cec4
	pop bc			;cec7
	inc de			;cec8
	dec bc			;cec9
	ld a,b			;ceca
	or c			;cecb
	jr nz,lee_bloque_1		;cecc
	push hl			;cece
	call 000e4h		;cecf   ; BIOS TAPIN - Reads data from the tape | la suma
	jp c,cinta_mal		;ced2
	call 000e7h		;ced5   ; BIOS TAPIOF - Stops reading from the tape | TAPIOF
	pop hl			;ced8
	cp l			;ced9   ; no cuadra
	jr nz,cinta_mal_1		;ceda
	ret			;cedc
cinta_mal:		; Error de cinta
	call 000e7h		;cedd   ; BIOS TAPIOF - Stops reading from the tape
cinta_mal_1:
	call con_toda_la_ram		;cee0   ; pone toda la RAM
	ld a,066h		;cee3
	jp sale_con_error		;cee5
escribe_b_letras:		; Escribe B letras desde HL
	ld a,(hl)			;cee8
	call escribe_letra		;cee9   ; la letra A
	inc hl			;ceec
	djnz escribe_b_letras		;ceed
	ret			;ceef

; ----------------------------------------------------------------------
; DATOS texto_de_carga: "Nombre: Cargando..."
;   0xcef0..0xcf04  (20 bytes)
DATA_texto_de_carga:
	defb 04eh,06fh,06dh,062h,072h,065h,03ah,020h	; cef0  Nombre: 
	defb 043h,061h,072h,067h,061h,06eh,064h,06fh,02eh,02eh,02eh,00dh	; cef8  Cargando....

; ======================================================================
; CODIGO 0xcf04..0xcf28  (36 bytes)
; ======================================================================


arranque:
	call con_toda_la_ram		;cf04   ; fuera la BIOS
	ld a,(00102h)		;cf07   ; la palabra vacia
	ld (0d095h),a		;cf0a   ; guarda la palabra vacia
	ld (0cf9eh),sp		;cf0d   ; la pila, para los errores
	ld ix,0d09bh		;cf11   ; las marcas
	res 2,(ix-003h)		;cf15   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	ld hl,(00108h)		;cf19   ; trae trozos repetidos?
	ld a,l			;cf1c
	or h			;cf1d
	jp z,otra_partida		;cf1e
	set 2,(ix-003h)		;cf21   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	jp otra_partida		;cf25   ; vuelve al principio

; ----------------------------------------------------------------------
; DATOS resto_de_linea: El sitio de la linea que escribe el jugador
;   0xcf28..0xcf7d  (85 bytes)
DATA_resto_de_linea:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf68  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; cf78

; ----------------------------------------------------------------------
; DATOS var_linea: La linea y los dibujos: donde esta el cursor, cuantas
;   letras, colores, y 16 bytes para pintar letras
;   0xcf7d..0xcfa6  (41 bytes)
DATA_var_linea:
	defb 004h,0cfh,000h,000h,000h,000h,000h,000h,0f1h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; cf7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf9d  .........

; ----------------------------------------------------------------------
; DATOS palabra_pendiente: La palabra que se esta juntando, hasta 40 letras
;   0xcfa6..0xcfce  (40 bytes)
DATA_palabra_pendiente:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfa6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfc6  ........

; ----------------------------------------------------------------------
; DATOS var_frase: Por donde va la frase, los procesos abiertos y el DOALL
;   0xcfce..0xcfdf  (17 bytes)
DATA_var_frase:
	defb 0a6h,0cfh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cfce  ................
	defb 000h	; cfde

; ----------------------------------------------------------------------
; DATOS ventanas_guardadas: Diez fichas de 16 bytes, una por ventana
;   0xcfdf..0xd07f  (160 bytes)
DATA_ventanas_guardadas:
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; cfdf  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; cfef  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; cfff  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d00f  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d01f  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d02f  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d03f  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d04f  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d05f  ........ *.....@
	defb 000h,000h,000h,000h,0f9h,000h,000h,003h,00dh,010h,003h,000h,000h,000h,000h,040h	; d06f  ...............@

; ----------------------------------------------------------------------
; DATOS var_azar: El numero al azar y la ventana de ahora
;   0xd07f..0xd082  (3 bytes)
DATA_var_azar:
	defb 000h,000h,000h	; d07f

; ----------------------------------------------------------------------
; DATOS var_ventana: La ventana de ahora, y por debajo de las marcas, el
;   estado del interprete. El ultimo byte ya es la marca 0
;   0xd082..0xd09c  (26 bytes)
DATA_var_ventana:
	defb 0ffh,0ffh,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d082  ........ *.....@
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h	; d092  ..x.......

; ======================================================================
; CODIGO 0xd09c..0xd0ab  (15 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Esto cae encima de las marcas: se ejecuta una vez y se borra al empezar la partida.
; ----------------------------------------------------------------------
guarda_ranuras:		; Lo ultimo que se ejecuta de la cinta: apunta las ranuras que dejo el primer fichero y arranca
	ld a,(0e040h)		;d09c   ; la configuracion del BASIC
	ld (0b008h),a		;d09f   ; guarda las ranuras con la BIOS
	ld a,(0e03fh)		;d0a2   ; y la de toda la RAM
	ld (0b009h),a		;d0a5   ; guarda las ranuras con toda la RAM
	jp empieza		;d0a8

; ----------------------------------------------------------------------
; DATOS sobra: Un byte de mas
;   0xd0ab..0xd0ac  (1 bytes)
DATA_sobra:
	defb 011h	; d0ab
