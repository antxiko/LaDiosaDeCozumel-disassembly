; ==========================================================================
; LA DIOSA DE COZUMEL - MSX (Dinamic) - lleva a su sitio el resto de la base de datos y arranca (segunda parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d74a


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xd74a..0xd74b  (1 bytes)
DATA_sobra_antes:
	defb 0e4h	; d74a

; ======================================================================
; CODIGO 0xd74b..0xd76b  (32 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, lleva a su sitio lo que se acaba de cargar y pone un parche al interprete.
; ----------------------------------------------------------------------
sube_resto_b:		; El resto de la base de datos, a 0x8000, y arranca el juego
	ld hl,0d0b0h		;d74b   ; donde ha cargado
	ld de,08000h		;d74e   ; donde va
	ld bc,0069ah		;d751   ; cuanto
	ldir		;d754   ; copia 1690 bytes
	ld hl,parche_de_anykey		;d756   ; el parche
	ld de,0f975h		;d759   ; a 0xF975: es lo que llama la orden ANYKEY
	ld bc,00007h		;d75c   ; siete bytes
	ldir		;d75f   ; copia 7 bytes
	jp 0d09ch		;d761   ; a guarda_ranuras, en la cola del interprete
parche_de_anykey:		; Se ejecuta en 0xF975: espera una tecla y borra la ventana
	call 0c38bh		;d764   ; aqui tendria que decir 0xC83B: 0xC38B cae en medio de la rutina que dibuja lineas (d_line)
	call 0c8d3h		;d767   ; limpia_ventana
	ret			;d76a

; ----------------------------------------------------------------------
; DATOS sobra: Un byte de mas
;   0xd76b..0xd76c  (1 bytes)
DATA_sobra:
	defb 0a2h	; d76b
