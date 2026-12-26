; ==========================================================================
; LA DIOSA DE COZUMEL - MSX (Dinamic) - lleva a su sitio el resto de los dibujos y arranca (primera parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d580


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xd580..0xd581  (1 bytes)
DATA_sobra_antes:
	defb 0cbh	; d580

; ======================================================================
; CODIGO 0xd581..0xd5a1  (32 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, lleva a su sitio lo que se acaba de cargar y pone un parche al interprete.
; ----------------------------------------------------------------------
sube_resto_a:		; El resto de los dibujos, a 0x8167, y arranca el juego
	ld hl,0d0b0h		;d581   ; donde ha cargado
	ld de,08167h		;d584   ; donde va
	ld bc,004d0h		;d587   ; cuanto
	ldir		;d58a   ; copia 1232 bytes
	ld hl,parche_de_anykey		;d58c   ; el parche
	ld de,0f975h		;d58f   ; a 0xF975: es lo que llama la orden ANYKEY
	ld bc,00007h		;d592   ; siete bytes
	ldir		;d595   ; copia 7 bytes
	jp 0d09ch		;d597   ; a guarda_ranuras, en la cola del interprete
parche_de_anykey:		; Se ejecuta en 0xF975: espera una tecla y borra la ventana
	call 0c83bh		;d59a   ; pulsa_una_tecla
	call 0c8d3h		;d59d   ; limpia_ventana
	ret			;d5a0

; ----------------------------------------------------------------------
; DATOS sobra: Un byte de mas
;   0xd5a1..0xd5a2  (1 bytes)
DATA_sobra:
	defb 0d3h	; d5a1
