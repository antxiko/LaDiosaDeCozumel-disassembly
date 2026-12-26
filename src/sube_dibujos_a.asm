; ==========================================================================
; LA DIOSA DE COZUMEL - MSX (Dinamic) - lleva a su sitio casi todos los dibujos (primera parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b369


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xb369..0xb36a  (1 bytes)
DATA_sobra_antes:
	defb 002h	; b369

; ======================================================================
; CODIGO 0xb36a..0xb376  (12 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_dibujos_a:		; Casi todos los dibujos, de 0x8637 a 0xAFFF
	ld hl,089a0h		;b36a   ; los 1232 bytes de delante no se copian: son un trozo repetido de la base de datos
	ld de,08637h		;b36d   ; donde van
	ld bc,029c9h		;b370   ; cuantos
	ldir		;b373   ; copia 10697 bytes
	ret			;b375

; ----------------------------------------------------------------------
; DATOS sobra: Un byte de mas
;   0xb376..0xb377  (1 bytes)
DATA_sobra:
	defb 002h	; b376
