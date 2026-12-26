; ==========================================================================
; LA DIOSA DE COZUMEL - MSX (Dinamic) - lleva a su sitio el primer trozo de la base de datos (primera parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c2f0


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xc2f0..0xc2f1  (1 bytes)
DATA_sobra_antes:
	defb 0cdh	; c2f0

; ======================================================================
; CODIGO 0xc2f1..0xc30e  (29 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_datos_a0:		; El primer trozo de la base de datos, a 0x0100
	di			;c2f1
	ld a,(0e03eh)		;c2f2   ; las subranuras con toda la RAM (0xE03E)
	ld (0ffffh),a		;c2f5
	ld a,(0e03fh)		;c2f8   ; y las ranuras (0xE03F)
	out (0a8h),a		;c2fb
	ld hl,084d0h		;c2fd   ; donde ha cargado
	ld de,00100h		;c300   ; donde va
	ld bc,03e20h		;c303   ; cuanto
	ldir		;c306   ; copia 15904 bytes
	ld a,(0e040h)		;c308   ; las ranuras del BASIC (0xE040)
	out (0a8h),a		;c30b
	ret			;c30d

; ----------------------------------------------------------------------
; DATOS sobra: Un byte de mas
;   0xc30e..0xc30f  (1 bytes)
DATA_sobra:
	defb 056h	; c30e
