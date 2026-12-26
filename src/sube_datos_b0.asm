; ==========================================================================
; LA DIOSA DE COZUMEL - MSX (Dinamic) - lleva a su sitio el primer trozo de la base de datos (segunda parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c3d0


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xc3d0..0xc3d1  (1 bytes)
DATA_sobra_antes:
	defb 0c5h	; c3d0

; ======================================================================
; CODIGO 0xc3d1..0xc3ee  (29 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_datos_b0:		; El primer trozo de la base de datos, a 0x0100
	di			;c3d1
	ld a,(0e03eh)		;c3d2   ; las subranuras con toda la RAM (0xE03E)
	ld (0ffffh),a		;c3d5
	ld a,(0e03fh)		;c3d8   ; y las ranuras (0xE03F)
	out (0a8h),a		;c3db
	ld hl,084d0h		;c3dd   ; donde ha cargado
	ld de,00100h		;c3e0   ; donde va
	ld bc,03f00h		;c3e3   ; cuanto
	ldir		;c3e6   ; copia 16128 bytes
	ld a,(0e040h)		;c3e8   ; las ranuras del BASIC (0xE040)
	out (0a8h),a		;c3eb
	ret			;c3ed

; ----------------------------------------------------------------------
; DATOS sobra: Un byte de mas
;   0xc3ee..0xc3ef  (1 bytes)
DATA_sobra:
	defb 07eh	; c3ee
