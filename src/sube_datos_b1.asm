; ==========================================================================
; LA DIOSA DE COZUMEL - MSX (Dinamic) - lleva a su sitio el segundo trozo de la base de datos (segunda parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c4d0


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xc4d0..0xc4d1  (1 bytes)
DATA_sobra_antes:
	defb 0cbh	; c4d0

; ======================================================================
; CODIGO 0xc4d1..0xc4ee  (29 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_datos_b1:		; El segundo, a 0x4000
	di			;c4d1
	ld a,(0e03eh)		;c4d2   ; las subranuras con toda la RAM (0xE03E)
	ld (0ffffh),a		;c4d5
	ld a,(0e03fh)		;c4d8   ; y las ranuras (0xE03F)
	out (0a8h),a		;c4db
	ld hl,084d0h		;c4dd   ; donde ha cargado
	ld de,04000h		;c4e0   ; donde va
	ld bc,04000h		;c4e3   ; cuanto
	ldir		;c4e6   ; copia 16384 bytes
	ld a,(0e040h)		;c4e8   ; las ranuras del BASIC (0xE040)
	out (0a8h),a		;c4eb
	ret			;c4ed

; ----------------------------------------------------------------------
; DATOS sobra: Un byte de mas
;   0xc4ee..0xc4ef  (1 bytes)
DATA_sobra:
	defb 008h	; c4ee
