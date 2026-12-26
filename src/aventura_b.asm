; ==========================================================================
; LA DIOSA DE COZUMEL - MSX (Dinamic) - la base de datos de la segunda parte
; ==========================================================================

	org 00100h


; ===== LA CABECERA =====
DATA_cabecera:
; version 2 de DAAD
	defb 002h	; 0100
; el ordenador (4, MSX) y el idioma (1, espaniol)
	defb 041h	; 0101
; la palabra vacia, _
	defb 05fh	; 0102
; cuantos hay: objetos 51, localidades 56, mensajes 183, mensajes del sistema 249 y procesos 73
	defb 033h,038h,0b7h,0f9h,049h	; 0103
; donde esta: letras
	defw 00bbfh	; 0108
; donde esta: procesos
	defw 08608h	; 010a
; donde esta: textos de objetos
	defw 0575bh	; 010c
; donde esta: textos de localidades
	defw 05fbbh	; 010e
; donde esta: textos de mensajes
	defw 0535eh	; 0110
; donde esta: textos de sistema
	defw 0226dh	; 0112
; donde esta: conexiones
	defw 060f9h	; 0114
; donde esta: vocabulario
	defw 00122h	; 0116
; donde esta: donde
	defw 06268h	; 0118
; donde esta: nombres
	defw 06169h	; 011a
; donde esta: pesos
	defw 061cfh	; 011c
; donde esta: extra
	defw 06202h	; 011e
; donde esta: el final
	defw 0869ah	; 0120

; ===== EL VOCABULARIO: cinco letras (al reves de bits), numero y clase =====
DATA_vocabulario:
; ABAJO: nombre 10
	defb 0beh,0bdh,0beh,0b5h,0b0h,00ah,002h	; 0122
; ABAJO: nombre 10
	defb 0beh,0bdh,0beh,0b5h,0b0h,00ah,002h	; 0129
; ABRAZ: verbo 94
	defb 0beh,0bdh,0adh,0beh,0a5h,05eh,000h	; 0130
; ABRE: verbo 90
	defb 0beh,0bdh,0adh,0bah,0dfh,05ah,000h	; 0137
; ABREL: verbo 90
	defb 0beh,0bdh,0adh,0bah,0b3h,05ah,000h	; 013e
; ABRET: verbo 210
	defb 0beh,0bdh,0adh,0bah,0abh,0d2h,000h	; 0145
; ABRIR: verbo 90
	defb 0beh,0bdh,0adh,0b6h,0adh,05ah,000h	; 014c
; ABRO: verbo 90
	defb 0beh,0bdh,0adh,0b0h,0dfh,05ah,000h	; 0153
; ACOMP: verbo 95
	defb 0beh,0bch,0b0h,0b2h,0afh,05fh,000h	; 015a
; AD: verbo 56
	defb 0beh,0bbh,0dfh,0dfh,0dfh,038h,000h	; 0161
; ADIOS: verbo 69
	defb 0beh,0bbh,0b6h,0b0h,0ach,045h,000h	; 0168
; AGARR: verbo 75
	defb 0beh,0b8h,0beh,0adh,0adh,04bh,000h	; 016f
; AGUA: nombre 63
	defb 0beh,0b8h,0aah,0beh,0dfh,03fh,002h	; 0176
; AGUAC: nombre 68
	defb 0beh,0b8h,0aah,0beh,0bch,044h,002h	; 017d
; ALEJA: verbo 204
	defb 0beh,0b3h,0bah,0b5h,0beh,0cch,000h	; 0184
; ALEJO: verbo 204
	defb 0beh,0b3h,0bah,0b5h,0b0h,0cch,000h	; 018b
; ALTAR: nombre 105
	defb 0beh,0b3h,0abh,0beh,0adh,069h,002h	; 0192
; ANILL: nombre 57
	defb 0beh,0b1h,0b6h,0b3h,0b3h,039h,002h	; 0199
; APAGA: verbo 99
	defb 0beh,0afh,0beh,0b8h,0beh,063h,000h	; 01a0
; APAGO: verbo 99
	defb 0beh,0afh,0beh,0b8h,0b0h,063h,000h	; 01a7
; APART: verbo 57
	defb 0beh,0afh,0beh,0adh,0abh,039h,000h	; 01ae
; APLAS: verbo 202
	defb 0beh,0afh,0b3h,0beh,0ach,0cah,000h	; 01b5
; APRET: verbo 205
	defb 0beh,0afh,0adh,0bah,0abh,0cdh,000h	; 01bc
; ARBOL: nombre 166
	defb 0beh,0adh,0bdh,0b0h,0b3h,0a6h,002h	; 01c3
; ARRAN: verbo 207
	defb 0beh,0adh,0adh,0beh,0b1h,0cfh,000h	; 01ca
; ARRAS: verbo 57
	defb 0beh,0adh,0adh,0beh,0ach,039h,000h	; 01d1
; ARRIB: nombre 9
	defb 0beh,0adh,0adh,0b6h,0bdh,009h,002h	; 01d8
; ATACA: verbo 97
	defb 0beh,0abh,0beh,0bch,0beh,061h,000h	; 01df
; ATACO: verbo 97
	defb 0beh,0abh,0beh,0bch,0b0h,061h,000h	; 01e6
; AYUDA: verbo 41
	defb 0beh,0a6h,0aah,0bbh,0beh,029h,000h	; 01ed
; AYUDO: verbo 41
	defb 0beh,0a6h,0aah,0bbh,0b0h,029h,000h	; 01f4
; BAJA: verbo 10
	defb 0bdh,0beh,0b5h,0beh,0dfh,00ah,000h	; 01fb
; BAJAR: verbo 10
	defb 0bdh,0beh,0b5h,0beh,0adh,00ah,000h	; 0202
; BAJO: verbo 10
	defb 0bdh,0beh,0b5h,0b0h,0dfh,00ah,000h	; 0209
; BALA: nombre 70
	defb 0bdh,0beh,0b3h,0beh,0dfh,046h,002h	; 0210
; BARCA: nombre 171
	defb 0bdh,0beh,0adh,0bch,0beh,0abh,002h	; 0217
; BARCO: nombre 171
	defb 0bdh,0beh,0adh,0bch,0b0h,0abh,002h	; 021e
; BARRA: nombre 81
	defb 0bdh,0beh,0adh,0adh,0beh,051h,002h	; 0225
; BASTó: nombre 56
	defb 0bdh,0beh,0ach,0abh,0e7h,038h,002h	; 022c
; BASTO: nombre 56
	defb 0bdh,0beh,0ach,0abh,0b0h,038h,002h	; 0233
; BEBE: verbo 58
	defb 0bdh,0bah,0bdh,0bah,0dfh,03ah,000h	; 023a
; BEBEL: verbo 58
	defb 0bdh,0bah,0bdh,0bah,0b3h,03ah,000h	; 0241
; BEBER: verbo 58
	defb 0bdh,0bah,0bdh,0bah,0adh,03ah,000h	; 0248
; BEBO: verbo 58
	defb 0bdh,0bah,0bdh,0b0h,0dfh,03ah,000h	; 024f
; BESA: verbo 49
	defb 0bdh,0bah,0ach,0beh,0dfh,031h,000h	; 0256
; BESAR: verbo 49
	defb 0bdh,0bah,0ach,0beh,0adh,031h,000h	; 025d
; BESO: verbo 49
	defb 0bdh,0bah,0ach,0b0h,0dfh,031h,000h	; 0264
; BILLE: nombre 58
	defb 0bdh,0b6h,0b3h,0b3h,0bah,03ah,002h	; 026b
; BLOQU: nombre 168
	defb 0bdh,0b3h,0b0h,0aeh,0aah,0a8h,002h	; 0272
; BONAM: adjetivo 2
	defb 0bdh,0b0h,0b1h,0beh,0b2h,002h,003h	; 0279
; BORRA: nombre 29
	defb 0bdh,0b0h,0adh,0adh,0beh,01dh,002h	; 0280
; BOTAS: nombre 79
	defb 0bdh,0b0h,0abh,0beh,0ach,04fh,002h	; 0287
; BOTEL: nombre 52
	defb 0bdh,0b0h,0abh,0bah,0b3h,034h,002h	; 028e
; BUENA: verbo 71
	defb 0bdh,0aah,0bah,0b1h,0beh,047h,000h	; 0295
; BUENO: verbo 71
	defb 0bdh,0aah,0bah,0b1h,0b0h,047h,000h	; 029c
; CóMO: nombre 39
	defb 0bch,0e7h,0b2h,0b0h,0dfh,027h,002h	; 02a3
; CADAV: nombre 107
	defb 0bch,0beh,0bbh,0beh,0a9h,06bh,002h	; 02aa
; CAJóN: nombre 169
	defb 0bch,0beh,0b5h,0e7h,0b1h,0a9h,002h	; 02b1
; CAJON: nombre 169
	defb 0bch,0beh,0b5h,0b0h,0b1h,0a9h,002h	; 02b8
; CALEN: verbo 206
	defb 0bch,0beh,0b3h,0bah,0b1h,0ceh,000h	; 02bf
; CALIE: verbo 206
	defb 0bch,0beh,0b3h,0b6h,0bah,0ceh,000h	; 02c6
; CALLA: verbo 45
	defb 0bch,0beh,0b3h,0b3h,0beh,02dh,000h	; 02cd
; CALZó: nombre 67
	defb 0bch,0beh,0b3h,0a5h,0e7h,043h,002h	; 02d4
; CALZO: nombre 67
	defb 0bch,0beh,0b3h,0a5h,0b0h,043h,002h	; 02db
; CAMIS: nombre 78
	defb 0bch,0beh,0b2h,0b6h,0ach,04eh,002h	; 02e2
; CARGA: verbo 86
	defb 0bch,0beh,0adh,0b8h,0beh,056h,000h	; 02e9
; CARGO: verbo 86
	defb 0bch,0beh,0adh,0b8h,0b0h,056h,000h	; 02f0
; CARTA: nombre 51
	defb 0bch,0beh,0adh,0abh,0beh,033h,002h	; 02f7
; CASA: nombre 173
	defb 0bch,0beh,0ach,0beh,0dfh,0adh,002h	; 02fe
; CASCA: nombre 85
	defb 0bch,0beh,0ach,0bch,0beh,055h,002h	; 0305
; CASCO: nombre 153
	defb 0bch,0beh,0ach,0bch,0b0h,099h,002h	; 030c
; CAVA: verbo 201
	defb 0bch,0beh,0a9h,0beh,0dfh,0c9h,000h	; 0313
; CAVAL: verbo 201
	defb 0bch,0beh,0a9h,0beh,0b3h,0c9h,000h	; 031a
; CAVAR: verbo 201
	defb 0bch,0beh,0a9h,0beh,0adh,0c9h,000h	; 0321
; CAVO: verbo 201
	defb 0bch,0beh,0a9h,0b0h,0dfh,0c9h,000h	; 0328
; CERRA: verbo 91
	defb 0bch,0bah,0adh,0adh,0beh,05bh,000h	; 032f
; CHARC: nombre 165
	defb 0bch,0b7h,0beh,0adh,0bch,0a5h,002h	; 0336
; CHELL: nombre 150
	defb 0bch,0b7h,0bah,0b3h,0b3h,096h,002h	; 033d
; CHICA: nombre 23
	defb 0bch,0b7h,0b6h,0bch,0beh,017h,002h	; 0344
; CHISP: nombre 90
	defb 0bch,0b7h,0b6h,0ach,0afh,05ah,002h	; 034b
; CHISQ: nombre 90
	defb 0bch,0b7h,0b6h,0ach,0aeh,05ah,002h	; 0352
; CIERR: verbo 91
	defb 0bch,0b6h,0bah,0adh,0adh,05bh,000h	; 0359
; CLARO: nombre 174
	defb 0bch,0b3h,0beh,0adh,0b0h,0aeh,002h	; 0360
; COGE: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0dfh,04bh,000h	; 0367
; COGEL: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0b3h,04bh,000h	; 036e
; COGER: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0adh,04bh,000h	; 0375
; COJO: verbo 75
	defb 0bch,0b0h,0b5h,0b0h,0dfh,04bh,000h	; 037c
; COLLA: nombre 82
	defb 0bch,0b0h,0b3h,0b3h,0beh,052h,002h	; 0383
; COME: verbo 110
	defb 0bch,0b0h,0b2h,0bah,0dfh,06eh,000h	; 038a
; COMEL: verbo 110
	defb 0bch,0b0h,0b2h,0bah,0b3h,06eh,000h	; 0391
; COMER: verbo 110
	defb 0bch,0b0h,0b2h,0bah,0adh,06eh,000h	; 0398
; COMO: nombre 39
	defb 0bch,0b0h,0b2h,0b0h,0dfh,027h,002h	; 039f
; COMPR: verbo 74
	defb 0bch,0b0h,0b2h,0afh,0adh,04ah,000h	; 03a6
; CONTA: verbo 70
	defb 0bch,0b0h,0b1h,0abh,0beh,046h,000h	; 03ad
; CONTR: nombre 30
	defb 0bch,0b0h,0b1h,0abh,0adh,01eh,002h	; 03b4
; COSTA: nombre 100
	defb 0bch,0b0h,0ach,0abh,0beh,064h,002h	; 03bb
; COZUM: nombre 100
	defb 0bch,0b0h,0a5h,0aah,0b2h,064h,002h	; 03c2
; CUANT: verbo 51
	defb 0bch,0aah,0beh,0b1h,0abh,033h,000h	; 03c9
; CUENT: verbo 70
	defb 0bch,0aah,0bah,0b1h,0abh,046h,000h	; 03d0
; CUERP: nombre 107
	defb 0bch,0aah,0bah,0adh,0afh,06bh,002h	; 03d7
; DAME: verbo 43
	defb 0bbh,0beh,0b2h,0bah,0dfh,02bh,000h	; 03de
; DAR: verbo 48
	defb 0bbh,0beh,0adh,0dfh,0dfh,030h,000h	; 03e5
; DECIR: verbo 89
	defb 0bbh,0bah,0bch,0b6h,0adh,059h,000h	; 03ec
; DEJA: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0dfh,04ch,000h	; 03f3
; DEJAL: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0b3h,04ch,000h	; 03fa
; DEJAR: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0adh,04ch,000h	; 0401
; DEJO: verbo 76
	defb 0bbh,0bah,0b5h,0b0h,0dfh,04ch,000h	; 0408
; DEME: verbo 43
	defb 0bbh,0bah,0b2h,0bah,0dfh,02bh,000h	; 040f
; DENTR: preposicion 2
	defb 0bbh,0bah,0b1h,0abh,0adh,002h,004h	; 0416
; DEPOS: nombre 50
	defb 0bbh,0bah,0afh,0b0h,0ach,032h,002h	; 041d
; DERRA: verbo 62
	defb 0bbh,0bah,0adh,0adh,0beh,03eh,000h	; 0424
; DESCA: verbo 40
	defb 0bbh,0bah,0ach,0bch,0beh,028h,000h	; 042b
; DESCR: verbo 78
	defb 0bbh,0bah,0ach,0bch,0adh,04eh,000h	; 0432
; DESTA: verbo 90
	defb 0bbh,0bah,0ach,0abh,0beh,05ah,000h	; 0439
; DIBUJ: verbo 46
	defb 0bbh,0b6h,0bdh,0aah,0b5h,02eh,000h	; 0440
; DICIE: verbo 89
	defb 0bbh,0b6h,0bch,0b6h,0bah,059h,000h	; 0447
; DIGO: verbo 89
	defb 0bbh,0b6h,0b8h,0b0h,0dfh,059h,000h	; 044e
; DIJE: verbo 89
	defb 0bbh,0b6h,0b5h,0bah,0dfh,059h,000h	; 0455
; DILE: verbo 89
	defb 0bbh,0b6h,0b3h,0bah,0dfh,059h,000h	; 045c
; DINER: nombre 58
	defb 0bbh,0b6h,0b1h,0bah,0adh,03ah,002h	; 0463
; DIOSA: nombre 162
	defb 0bbh,0b6h,0b0h,0ach,0beh,0a2h,002h	; 046a
; DORMI: verbo 40
	defb 0bbh,0b0h,0adh,0b2h,0b6h,028h,000h	; 0471
; DOY: verbo 48
	defb 0bbh,0b0h,0a6h,0dfh,0dfh,030h,000h	; 0478
; DUEÑO: nombre 31
	defb 0bbh,0aah,0bah,0e4h,0b0h,01fh,002h	; 047f
; DUENO: nombre 31
	defb 0bbh,0aah,0bah,0b1h,0b0h,01fh,002h	; 0486
; DUERM: verbo 40
	defb 0bbh,0aah,0bah,0adh,0b2h,028h,000h	; 048d
; E: nombre 3
	defb 0bah,0dfh,0dfh,0dfh,0dfh,003h,002h	; 0494
; ECHA: verbo 62
	defb 0bah,0bch,0b7h,0beh,0dfh,03eh,000h	; 049b
; ECHAL: verbo 62
	defb 0bah,0bch,0b7h,0beh,0b3h,03eh,000h	; 04a2
; ECHAR: verbo 62
	defb 0bah,0bch,0b7h,0beh,0adh,03eh,000h	; 04a9
; ECHO: verbo 62
	defb 0bah,0bch,0b7h,0b0h,0dfh,03eh,000h	; 04b0
; ELIXI: nombre 161
	defb 0bah,0b3h,0b6h,0a7h,0b6h,0a1h,002h	; 04b7
; EMBAR: nombre 101
	defb 0bah,0b2h,0bdh,0beh,0adh,065h,002h	; 04be
; EMPUJ: verbo 57
	defb 0bah,0b2h,0afh,0aah,0b5h,039h,000h	; 04c5
; EN: preposicion 2
	defb 0bah,0b1h,0dfh,0dfh,0dfh,002h,004h	; 04cc
; ENCEN: verbo 98
	defb 0bah,0b1h,0bch,0bah,0b1h,062h,000h	; 04d3
; ENCIE: verbo 98
	defb 0bah,0b1h,0bch,0b6h,0bah,062h,000h	; 04da
; ENSEÑ: verbo 208
	defb 0bah,0b1h,0ach,0bah,0e4h,0d0h,000h	; 04e1
; ENSEN: verbo 208
	defb 0bah,0b1h,0ach,0bah,0b1h,0d0h,000h	; 04e8
; ENTRA: verbo 11
	defb 0bah,0b1h,0abh,0adh,0beh,00bh,000h	; 04ef
; ENTRO: verbo 11
	defb 0bah,0b1h,0abh,0adh,0b0h,00bh,000h	; 04f6
; ESPER: verbo 40
	defb 0bah,0ach,0afh,0bah,0adh,028h,000h	; 04fd
; ESTAT: nombre 152
	defb 0bah,0ach,0abh,0beh,0abh,098h,002h	; 0504
; ESTE: nombre 3
	defb 0bah,0ach,0abh,0bah,0dfh,003h,002h	; 050b
; ESTER: nombre 84
	defb 0bah,0ach,0abh,0bah,0adh,054h,002h	; 0512
; EX: verbo 80
	defb 0bah,0a7h,0dfh,0dfh,0dfh,050h,000h	; 0519
; EXAMI: verbo 80
	defb 0bah,0a7h,0beh,0b2h,0b6h,050h,000h	; 0520
; EXCAV: verbo 201
	defb 0bah,0a7h,0bch,0beh,0a9h,0c9h,000h	; 0527
; FIGUR: nombre 83
	defb 0b9h,0b6h,0b8h,0aah,0adh,053h,002h	; 052e
; FILTR: nombre 161
	defb 0b9h,0b6h,0b3h,0abh,0adh,0a1h,002h	; 0535
; FIN: verbo 79
	defb 0b9h,0b6h,0b1h,0dfh,0dfh,04fh,000h	; 053c
; FORZA: verbo 90
	defb 0b9h,0b0h,0adh,0a5h,0beh,05ah,000h	; 0543
; FRASC: nombre 54
	defb 0b9h,0adh,0beh,0ach,0bch,036h,002h	; 054a
; FROTA: verbo 206
	defb 0b9h,0adh,0b0h,0abh,0beh,0ceh,000h	; 0551
; FROTO: verbo 206
	defb 0b9h,0adh,0b0h,0abh,0b0h,0ceh,000h	; 0558
; GARRA: nombre 72
	defb 0b8h,0beh,0adh,0adh,0beh,048h,002h	; 055f
; GOLPE: verbo 97
	defb 0b8h,0b0h,0b3h,0afh,0bah,061h,000h	; 0566
; GRABA: verbo 85
	defb 0b8h,0adh,0beh,0bdh,0beh,055h,000h	; 056d
; GRABO: verbo 85
	defb 0b8h,0adh,0beh,0bdh,0b0h,055h,000h	; 0574
; GRACI: verbo 68
	defb 0b8h,0adh,0beh,0bch,0b6h,044h,000h	; 057b
; GRAFI: verbo 46
	defb 0b8h,0adh,0beh,0b9h,0b6h,02eh,000h	; 0582
; GRITA: verbo 92
	defb 0b8h,0adh,0b6h,0abh,0beh,05ch,000h	; 0589
; GRITO: verbo 92
	defb 0b8h,0adh,0b6h,0abh,0b0h,05ch,000h	; 0590
; GUARD: nombre 20
	defb 0b8h,0aah,0beh,0adh,0bbh,014h,002h	; 0597
; GUIÑA: verbo 100
	defb 0b8h,0aah,0b6h,0e4h,0beh,064h,000h	; 059e
; GUIÑO: verbo 100
	defb 0b8h,0aah,0b6h,0e4h,0b0h,064h,000h	; 05a5
; HABLA: verbo 89
	defb 0b7h,0beh,0bdh,0b3h,0beh,059h,000h	; 05ac
; HAY: verbo 72
	defb 0b7h,0beh,0a6h,0dfh,0dfh,048h,000h	; 05b3
; HOJAS: nombre 167
	defb 0b7h,0b0h,0b5h,0beh,0ach,0a7h,002h	; 05ba
; HOLA: verbo 71
	defb 0b7h,0b0h,0b3h,0beh,0dfh,047h,000h	; 05c1
; HUNDI: verbo 205
	defb 0b7h,0aah,0b1h,0bbh,0b6h,0cdh,000h	; 05c8
; I: verbo 77
	defb 0b6h,0dfh,0dfh,0dfh,0dfh,04dh,000h	; 05cf
; INSCR: nombre 159
	defb 0b6h,0b1h,0ach,0bch,0adh,09fh,002h	; 05d6
; INTRO: verbo 83
	defb 0b6h,0b1h,0abh,0adh,0b0h,053h,000h	; 05dd
; INVEN: verbo 77
	defb 0b6h,0b1h,0a9h,0bah,0b1h,04dh,000h	; 05e4
; ISLA: nombre 100
	defb 0b6h,0ach,0b3h,0beh,0dfh,064h,002h	; 05eb
; IX: nombre 18
	defb 0b6h,0a7h,0dfh,0dfh,0dfh,012h,002h	; 05f2
; JADE: nombre 83
	defb 0b5h,0beh,0bbh,0bah,0dfh,053h,002h	; 05f9
; JAULA: nombre 88
	defb 0b5h,0beh,0aah,0b3h,0beh,058h,002h	; 0600
; KUILL: nombre 27
	defb 0b4h,0aah,0b6h,0b3h,0b3h,01bh,002h	; 0607
; LáMPA: nombre 50
	defb 0b3h,0eah,0b2h,0afh,0beh,032h,002h	; 060e
; LAMPA: nombre 50
	defb 0b3h,0beh,0b2h,0afh,0beh,032h,002h	; 0615
; LEE: verbo 80
	defb 0b3h,0bah,0bah,0dfh,0dfh,050h,000h	; 061c
; LEELA: verbo 80
	defb 0b3h,0bah,0bah,0b3h,0beh,050h,000h	; 0623
; LEELO: verbo 80
	defb 0b3h,0bah,0bah,0b3h,0b0h,050h,000h	; 062a
; LEER: verbo 80
	defb 0b3h,0bah,0bah,0adh,0dfh,050h,000h	; 0631
; LEERL: verbo 80
	defb 0b3h,0bah,0bah,0adh,0b3h,050h,000h	; 0638
; LEO: verbo 80
	defb 0b3h,0bah,0b0h,0dfh,0dfh,050h,000h	; 063f
; LEVAN: verbo 200
	defb 0b3h,0bah,0a9h,0beh,0b1h,0c8h,000h	; 0646
; LLAMA: verbo 92
	defb 0b3h,0b3h,0beh,0b2h,0beh,05ch,000h	; 064d
; LLAMO: verbo 92
	defb 0b3h,0b3h,0beh,0b2h,0b0h,05ch,000h	; 0654
; LLAVE: nombre 59
	defb 0b3h,0b3h,0beh,0a9h,0bah,03bh,002h	; 065b
; LLENA: verbo 61
	defb 0b3h,0b3h,0bah,0b1h,0beh,03dh,000h	; 0662
; LLENO: verbo 61
	defb 0b3h,0b3h,0bah,0b1h,0b0h,03dh,000h	; 0669
; LLEVA: verbo 77
	defb 0b3h,0b3h,0bah,0a9h,0beh,04dh,000h	; 0670
; LLEVO: verbo 77
	defb 0b3h,0b3h,0bah,0a9h,0b0h,04dh,000h	; 0677
; LOAD: verbo 86
	defb 0b3h,0b0h,0beh,0bbh,0dfh,056h,000h	; 067e
; LORO: nombre 27
	defb 0b3h,0b0h,0adh,0b0h,0dfh,01bh,002h	; 0685
; LOSA: nombre 158
	defb 0b3h,0b0h,0ach,0beh,0dfh,09eh,002h	; 068c
; LOSET: nombre 164
	defb 0b3h,0b0h,0ach,0bah,0abh,0a4h,002h	; 0693
; LUCHA: verbo 97
	defb 0b3h,0aah,0bch,0b7h,0beh,061h,000h	; 069a
; LUCHO: verbo 97
	defb 0b3h,0aah,0bch,0b7h,0b0h,061h,000h	; 06a1
; LUEGO: conjuncion 2
	defb 0b3h,0aah,0bah,0b8h,0b0h,002h,005h	; 06a8
; MáTAL: verbo 97
	defb 0b2h,0eah,0abh,0beh,0b3h,061h,000h	; 06af
; M: verbo 78
	defb 0b2h,0dfh,0dfh,0dfh,0dfh,04eh,000h	; 06b6
; MACHE: nombre 65
	defb 0b2h,0beh,0bch,0b7h,0bah,041h,002h	; 06bd
; MANTA: nombre 64
	defb 0b2h,0beh,0b1h,0abh,0beh,040h,002h	; 06c4
; MAR: nombre 74
	defb 0b2h,0beh,0adh,0dfh,0dfh,04ah,002h	; 06cb
; MATóN: nombre 21
	defb 0b2h,0beh,0abh,0e7h,0b1h,015h,002h	; 06d2
; MATA: verbo 97
	defb 0b2h,0beh,0abh,0beh,0dfh,061h,000h	; 06d9
; MATAL: verbo 97
	defb 0b2h,0beh,0abh,0beh,0b3h,061h,000h	; 06e0
; MATAR: verbo 97
	defb 0b2h,0beh,0abh,0beh,0adh,061h,000h	; 06e7
; MATO: verbo 97
	defb 0b2h,0beh,0abh,0b0h,0dfh,061h,000h	; 06ee
; MATON: nombre 21
	defb 0b2h,0beh,0abh,0b0h,0b1h,015h,002h	; 06f5
; METE: verbo 83
	defb 0b2h,0bah,0abh,0bah,0dfh,053h,000h	; 06fc
; METEL: verbo 83
	defb 0b2h,0bah,0abh,0bah,0b3h,053h,000h	; 0703
; METER: verbo 83
	defb 0b2h,0bah,0abh,0bah,0adh,053h,000h	; 070a
; METO: verbo 83
	defb 0b2h,0bah,0abh,0b0h,0dfh,053h,000h	; 0711
; MIRA: verbo 78
	defb 0b2h,0b6h,0adh,0beh,0dfh,04eh,000h	; 0718
; MIRAR: verbo 78
	defb 0b2h,0b6h,0adh,0beh,0adh,04eh,000h	; 071f
; MIRO: verbo 78
	defb 0b2h,0b6h,0adh,0b0h,0dfh,04eh,000h	; 0726
; MOMIA: nombre 162
	defb 0b2h,0b0h,0b2h,0b6h,0beh,0a2h,002h	; 072d
; MONED: nombre 58
	defb 0b2h,0b0h,0b1h,0bah,0bbh,03ah,002h	; 0734
; MONO: nombre 32
	defb 0b2h,0b0h,0b1h,0b0h,0dfh,020h,002h	; 073b
; MOSTR: verbo 208
	defb 0b2h,0b0h,0ach,0abh,0adh,0d0h,000h	; 0742
; MOVER: verbo 57
	defb 0b2h,0b0h,0a9h,0bah,0adh,039h,000h	; 0749
; MUELL: nombre 101
	defb 0b2h,0aah,0bah,0b3h,0b3h,065h,002h	; 0750
; MUEVE: verbo 57
	defb 0b2h,0aah,0bah,0a9h,0bah,039h,000h	; 0757
; MUEVO: verbo 57
	defb 0b2h,0aah,0bah,0a9h,0b0h,039h,000h	; 075e
; MUJER: nombre 23
	defb 0b2h,0aah,0b5h,0bah,0adh,017h,002h	; 0765
; MUNIC: nombre 70
	defb 0b2h,0aah,0b1h,0b6h,0bch,046h,002h	; 076c
; MUSGO: nombre 154
	defb 0b2h,0aah,0ach,0b8h,0b0h,09ah,002h	; 0773
; N: nombre 1
	defb 0b1h,0dfh,0dfh,0dfh,0dfh,001h,002h	; 077a
; NADA: verbo 65
	defb 0b1h,0beh,0bbh,0beh,0dfh,041h,000h	; 0781
; NE: nombre 5
	defb 0b1h,0bah,0dfh,0dfh,0dfh,005h,002h	; 0788
; NECES: verbo 43
	defb 0b1h,0bah,0bch,0bah,0ach,02bh,000h	; 078f
; NO: nombre 6
	defb 0b1h,0b0h,0dfh,0dfh,0dfh,006h,002h	; 0796
; NOMBR: verbo 92
	defb 0b1h,0b0h,0b2h,0bdh,0adh,05ch,000h	; 079d
; NORES: nombre 5
	defb 0b1h,0b0h,0adh,0bah,0ach,005h,002h	; 07a4
; NOROE: nombre 6
	defb 0b1h,0b0h,0adh,0b0h,0bah,006h,002h	; 07ab
; NORTE: nombre 1
	defb 0b1h,0b0h,0adh,0abh,0bah,001h,002h	; 07b2
; O: nombre 4
	defb 0b0h,0dfh,0dfh,0dfh,0dfh,004h,002h	; 07b9
; OBJET: nombre 57
	defb 0b0h,0bdh,0b5h,0bah,0abh,039h,002h	; 07c0
; OESTE: nombre 4
	defb 0b0h,0bah,0ach,0abh,0bah,004h,002h	; 07c7
; OJOS: nombre 163
	defb 0b0h,0b5h,0b0h,0ach,0dfh,0a3h,002h	; 07ce
; PAGA: verbo 74
	defb 0afh,0beh,0b8h,0beh,0dfh,04ah,000h	; 07d5
; PAGAL: verbo 74
	defb 0afh,0beh,0b8h,0beh,0b3h,04ah,000h	; 07dc
; PAGAR: verbo 74
	defb 0afh,0beh,0b8h,0beh,0adh,04ah,000h	; 07e3
; PAGO: verbo 74
	defb 0afh,0beh,0b8h,0b0h,0dfh,04ah,000h	; 07ea
; PAJAR: nombre 175
	defb 0afh,0beh,0b5h,0beh,0adh,0afh,002h	; 07f1
; PALEN: adjetivo 5
	defb 0afh,0beh,0b3h,0bah,0b1h,005h,003h	; 07f8
; PANTA: nombre 67
	defb 0afh,0beh,0b1h,0abh,0beh,043h,002h	; 07ff
; PAPEL: nombre 80
	defb 0afh,0beh,0afh,0bah,0b3h,050h,002h	; 0806
; PAQUE: nombre 87
	defb 0afh,0beh,0aeh,0aah,0bah,057h,002h	; 080d
; PASTA: nombre 58
	defb 0afh,0beh,0ach,0abh,0beh,03ah,002h	; 0814
; PEGA: verbo 97
	defb 0afh,0bah,0b8h,0beh,0dfh,061h,000h	; 081b
; PEGAR: verbo 97
	defb 0afh,0bah,0b8h,0beh,0adh,061h,000h	; 0822
; PEGO: verbo 97
	defb 0afh,0bah,0b8h,0b0h,0dfh,061h,000h	; 0829
; PESO: nombre 58
	defb 0afh,0bah,0ach,0b0h,0dfh,03ah,002h	; 0830
; PESOS: nombre 58
	defb 0afh,0bah,0ach,0b0h,0ach,03ah,002h	; 0837
; PETRO: nombre 73
	defb 0afh,0bah,0abh,0adh,0b0h,049h,002h	; 083e
; PIEDR: nombre 168
	defb 0afh,0b6h,0bah,0bbh,0adh,0a8h,002h	; 0845
; POCIO: nombre 161
	defb 0afh,0b0h,0bch,0b6h,0b0h,0a1h,002h	; 084c
; POCO: adverbio 2
	defb 0afh,0b0h,0bch,0b0h,0dfh,002h,001h	; 0853
; PON: verbo 64
	defb 0afh,0b0h,0b1h,0dfh,0dfh,040h,000h	; 085a
; PONER: verbo 64
	defb 0afh,0b0h,0b1h,0bah,0adh,040h,000h	; 0861
; PONGO: verbo 64
	defb 0afh,0b0h,0b1h,0b8h,0b0h,040h,000h	; 0868
; PONLA: verbo 64
	defb 0afh,0b0h,0b1h,0b3h,0beh,040h,000h	; 086f
; PONLO: verbo 64
	defb 0afh,0b0h,0b1h,0b3h,0b0h,040h,000h	; 0876
; PONME: verbo 64
	defb 0afh,0b0h,0b1h,0b2h,0bah,040h,000h	; 087d
; PORCH: nombre 172
	defb 0afh,0b0h,0adh,0bch,0b7h,0ach,002h	; 0884
; PORTI: nombre 103
	defb 0afh,0b0h,0adh,0abh,0b6h,067h,002h	; 088b
; PREGU: verbo 89
	defb 0afh,0adh,0bah,0b8h,0aah,059h,000h	; 0892
; PREND: verbo 98
	defb 0afh,0adh,0bah,0b1h,0bbh,062h,000h	; 0899
; PRESI: verbo 205
	defb 0afh,0adh,0bah,0ach,0b6h,0cdh,000h	; 08a0
; PUERT: nombre 103
	defb 0afh,0aah,0bah,0adh,0abh,067h,002h	; 08a7
; QUéDA: verbo 40
	defb 0aeh,0aah,0e9h,0bbh,0beh,028h,000h	; 08ae
; QUEDA: verbo 40
	defb 0aeh,0aah,0bah,0bbh,0beh,028h,000h	; 08b5
; QUEDO: verbo 40
	defb 0aeh,0aah,0bah,0bbh,0b0h,028h,000h	; 08bc
; QUEMA: verbo 98
	defb 0aeh,0aah,0bah,0b2h,0beh,062h,000h	; 08c3
; QUEMO: verbo 98
	defb 0aeh,0aah,0bah,0b2h,0b0h,062h,000h	; 08ca
; QUIER: verbo 43
	defb 0aeh,0aah,0b6h,0bah,0adh,02bh,000h	; 08d1
; QUINQ: nombre 50
	defb 0aeh,0aah,0b6h,0b1h,0aeh,032h,002h	; 08d8
; QUITA: verbo 82
	defb 0aeh,0aah,0b6h,0abh,0beh,052h,000h	; 08df
; QUITO: verbo 82
	defb 0aeh,0aah,0b6h,0abh,0b0h,052h,000h	; 08e6
; RAM: nombre 76
	defb 0adh,0beh,0b2h,0dfh,0dfh,04ch,002h	; 08ed
; RAMA: nombre 167
	defb 0adh,0beh,0b2h,0beh,0dfh,0a7h,002h	; 08f4
; RAMAS: nombre 167
	defb 0adh,0beh,0b2h,0beh,0ach,0a7h,002h	; 08fb
; RASGA: verbo 90
	defb 0adh,0beh,0ach,0b8h,0beh,05ah,000h	; 0902
; RASGO: verbo 90
	defb 0adh,0beh,0ach,0b8h,0b0h,05ah,000h	; 0909
; RATSO: nombre 20
	defb 0adh,0beh,0abh,0ach,0b0h,014h,002h	; 0910
; REDES: verbo 78
	defb 0adh,0bah,0bbh,0bah,0ach,04eh,000h	; 0917
; REGAL: verbo 48
	defb 0adh,0bah,0b8h,0beh,0b3h,030h,000h	; 091e
; RENDI: verbo 79
	defb 0adh,0bah,0b1h,0bbh,0b6h,04fh,000h	; 0925
; REZA: verbo 104
	defb 0adh,0bah,0a5h,0beh,0dfh,068h,000h	; 092c
; REZAR: verbo 104
	defb 0adh,0bah,0a5h,0beh,0adh,068h,000h	; 0933
; REZO: verbo 104
	defb 0adh,0bah,0a5h,0b0h,0dfh,068h,000h	; 093a
; RIFLE: nombre 66
	defb 0adh,0b6h,0b9h,0b3h,0bah,042h,002h	; 0941
; RINDE: verbo 79
	defb 0adh,0b6h,0b1h,0bbh,0bah,04fh,000h	; 0948
; RINDO: verbo 79
	defb 0adh,0b6h,0b1h,0bbh,0b0h,04fh,000h	; 094f
; ROBA: verbo 124
	defb 0adh,0b0h,0bdh,0beh,0dfh,07ch,000h	; 0956
; ROBAL: verbo 124
	defb 0adh,0b0h,0bdh,0beh,0b3h,07ch,000h	; 095d
; ROBAR: verbo 124
	defb 0adh,0b0h,0bdh,0beh,0adh,07ch,000h	; 0964
; ROBO: verbo 124
	defb 0adh,0b0h,0bdh,0b0h,0dfh,07ch,000h	; 096b
; ROCA: nombre 168
	defb 0adh,0b0h,0bch,0beh,0dfh,0a8h,002h	; 0972
; ROCIA: verbo 211
	defb 0adh,0b0h,0bch,0b6h,0beh,0d3h,000h	; 0979
; ROCIO: verbo 211
	defb 0adh,0b0h,0bch,0b6h,0b0h,0d3h,000h	; 0980
; ROMPE: verbo 90
	defb 0adh,0b0h,0b2h,0afh,0bah,05ah,000h	; 0987
; ROMPO: verbo 90
	defb 0adh,0b0h,0b2h,0afh,0b0h,05ah,000h	; 098e
; RON: nombre 60
	defb 0adh,0b0h,0b1h,0dfh,0dfh,03ch,002h	; 0995
; SéSAM: nombre 151
	defb 0ach,0e9h,0ach,0beh,0b2h,097h,002h	; 099c
; SíGUE: verbo 95
	defb 0ach,0e8h,0b8h,0aah,0bah,05fh,000h	; 09a3
; S: nombre 2
	defb 0ach,0dfh,0dfh,0dfh,0dfh,002h,002h	; 09aa
; SACA: verbo 84
	defb 0ach,0beh,0bch,0beh,0dfh,054h,000h	; 09b1
; SACAL: verbo 84
	defb 0ach,0beh,0bch,0beh,0b3h,054h,000h	; 09b8
; SACAR: verbo 84
	defb 0ach,0beh,0bch,0beh,0adh,054h,000h	; 09bf
; SACO: verbo 84
	defb 0ach,0beh,0bch,0b0h,0dfh,054h,000h	; 09c6
; SAL: verbo 12
	defb 0ach,0beh,0b3h,0dfh,0dfh,00ch,000h	; 09cd
; SALGO: verbo 12
	defb 0ach,0beh,0b3h,0b8h,0b0h,00ch,000h	; 09d4
; SALID: verbo 50
	defb 0ach,0beh,0b3h,0b6h,0bbh,032h,000h	; 09db
; SALIR: verbo 12
	defb 0ach,0beh,0b3h,0b6h,0adh,00ch,000h	; 09e2
; SAVE: verbo 85
	defb 0ach,0beh,0a9h,0bah,0dfh,055h,000h	; 09e9
; SE: nombre 7
	defb 0ach,0bah,0dfh,0dfh,0dfh,007h,002h	; 09f0
; SEGUI: verbo 42
	defb 0ach,0bah,0b8h,0aah,0b6h,02ah,000h	; 09f7
; SELVA: nombre 106
	defb 0ach,0bah,0b3h,0a9h,0beh,06ah,002h	; 09fe
; SERPI: nombre 89
	defb 0ach,0bah,0adh,0afh,0b6h,059h,002h	; 0a05
; SESAM: nombre 151
	defb 0ach,0bah,0ach,0beh,0b2h,097h,002h	; 0a0c
; SI: nombre 19
	defb 0ach,0b6h,0dfh,0dfh,0dfh,013h,002h	; 0a13
; SIGO: verbo 42
	defb 0ach,0b6h,0b8h,0b0h,0dfh,02ah,000h	; 0a1a
; SIGUE: verbo 95
	defb 0ach,0b6h,0b8h,0aah,0bah,05fh,000h	; 0a21
; SO: nombre 8
	defb 0ach,0b0h,0dfh,0dfh,0dfh,008h,002h	; 0a28
; SOBRE: nombre 51
	defb 0ach,0b0h,0bdh,0adh,0bah,033h,002h	; 0a2f
; SOLTA: verbo 76
	defb 0ach,0b0h,0b3h,0abh,0beh,04ch,000h	; 0a36
; SONRE: verbo 122
	defb 0ach,0b0h,0b1h,0adh,0bah,07ah,000h	; 0a3d
; SONRI: verbo 122
	defb 0ach,0b0h,0b1h,0adh,0b6h,07ah,000h	; 0a44
; SORTI: nombre 57
	defb 0ach,0b0h,0adh,0abh,0b6h,039h,002h	; 0a4b
; SUBE: verbo 9
	defb 0ach,0aah,0bdh,0bah,0dfh,009h,000h	; 0a52
; SUBIR: verbo 9
	defb 0ach,0aah,0bdh,0b6h,0adh,009h,000h	; 0a59
; SUBO: verbo 9
	defb 0ach,0aah,0bdh,0b0h,0dfh,009h,000h	; 0a60
; SUELT: verbo 76
	defb 0ach,0aah,0bah,0b3h,0abh,04ch,000h	; 0a67
; SUR: nombre 2
	defb 0ach,0aah,0adh,0dfh,0dfh,002h,002h	; 0a6e
; SURES: nombre 7
	defb 0ach,0aah,0adh,0bah,0ach,007h,002h	; 0a75
; SUROE: nombre 8
	defb 0ach,0aah,0adh,0b0h,0bah,008h,002h	; 0a7c
; SYMBO: nombre 159
	defb 0ach,0a6h,0b2h,0bdh,0b0h,09fh,002h	; 0a83
; TAPóN: nombre 75
	defb 0abh,0beh,0afh,0e7h,0b1h,04bh,002h	; 0a8a
; TAPAR: verbo 91
	defb 0abh,0beh,0afh,0beh,0adh,05bh,000h	; 0a91
; TAPON: nombre 75
	defb 0abh,0beh,0afh,0b0h,0b1h,04bh,002h	; 0a98
; TEMPL: nombre 156
	defb 0abh,0bah,0b2h,0afh,0b3h,09ch,002h	; 0a9f
; TENGA: verbo 72
	defb 0abh,0bah,0b1h,0b8h,0beh,048h,000h	; 0aa6
; TENGO: verbo 73
	defb 0abh,0bah,0b1h,0b8h,0b0h,049h,000h	; 0aad
; TEQUI: nombre 61
	defb 0abh,0bah,0aeh,0aah,0b6h,03dh,002h	; 0ab4
; TEXTO: verbo 47
	defb 0abh,0bah,0a7h,0abh,0b0h,02fh,000h	; 0abb
; TIENE: verbo 72
	defb 0abh,0b6h,0bah,0b1h,0bah,048h,000h	; 0ac2
; TIERR: nombre 170
	defb 0abh,0b6h,0bah,0adh,0adh,0aah,002h	; 0ac9
; TOCA: verbo 94
	defb 0abh,0b0h,0bch,0beh,0dfh,05eh,000h	; 0ad0
; TOCAL: verbo 94
	defb 0abh,0b0h,0bch,0beh,0b3h,05eh,000h	; 0ad7
; TOCAR: verbo 94
	defb 0abh,0b0h,0bch,0beh,0adh,05eh,000h	; 0ade
; TOCO: verbo 94
	defb 0abh,0b0h,0bch,0b0h,0dfh,05eh,000h	; 0ae5
; TODO: nombre 49
	defb 0abh,0b0h,0bbh,0b0h,0dfh,031h,002h	; 0aec
; TOMA: verbo 48
	defb 0abh,0b0h,0b2h,0beh,0dfh,030h,000h	; 0af3
; TOME: verbo 48
	defb 0abh,0b0h,0b2h,0bah,0dfh,030h,000h	; 0afa
; TRADU: verbo 80
	defb 0abh,0adh,0beh,0bbh,0aah,050h,000h	; 0b01
; TUMBA: nombre 157
	defb 0abh,0aah,0b2h,0bdh,0beh,09dh,002h	; 0b08
; TURK: nombre 30
	defb 0abh,0aah,0adh,0b4h,0dfh,01eh,002h	; 0b0f
; UAXAC: adjetivo 4
	defb 0aah,0beh,0a7h,0beh,0bch,004h,003h	; 0b16
; UXMAL: adjetivo 6
	defb 0aah,0a7h,0b2h,0beh,0b3h,006h,003h	; 0b1d
; VACIA: verbo 62
	defb 0a9h,0beh,0bch,0b6h,0beh,03eh,000h	; 0b24
; VACIO: verbo 62
	defb 0a9h,0beh,0bch,0b6h,0b0h,03eh,000h	; 0b2b
; VALE: verbo 19
	defb 0a9h,0beh,0b3h,0bah,0dfh,013h,000h	; 0b32
; VAMON: verbo 95
	defb 0a9h,0beh,0b2h,0b0h,0b1h,05fh,000h	; 0b39
; VAMOS: verbo 95
	defb 0a9h,0beh,0b2h,0b0h,0ach,05fh,000h	; 0b40
; VEGET: nombre 106
	defb 0a9h,0bah,0b8h,0bah,0abh,06ah,002h	; 0b47
; VEN: verbo 95
	defb 0a9h,0bah,0b1h,0dfh,0dfh,05fh,000h	; 0b4e
; VENDE: verbo 208
	defb 0a9h,0bah,0b1h,0bbh,0bah,0d0h,000h	; 0b55
; VENDO: verbo 208
	defb 0a9h,0bah,0b1h,0bbh,0b0h,0d0h,000h	; 0b5c
; VENTA: nombre 104
	defb 0a9h,0bah,0b1h,0abh,0beh,068h,002h	; 0b63
; VENTE: verbo 95
	defb 0a9h,0bah,0b1h,0abh,0bah,05fh,000h	; 0b6a
; VESTI: nombre 71
	defb 0a9h,0bah,0ach,0abh,0b6h,047h,002h	; 0b71
; VIBOR: nombre 89
	defb 0a9h,0b6h,0bdh,0b0h,0adh,059h,002h	; 0b78
; VOLVE: verbo 203
	defb 0a9h,0b0h,0b3h,0a9h,0bah,0cbh,000h	; 0b7f
; VUELV: verbo 203
	defb 0a9h,0aah,0bah,0b3h,0a9h,0cbh,000h	; 0b86
; WHISK: nombre 62
	defb 0a8h,0b7h,0b6h,0ach,0b4h,03eh,002h	; 0b8d
; X: verbo 50
	defb 0a7h,0dfh,0dfh,0dfh,0dfh,032h,000h	; 0b94
; Y: conjuncion 2
	defb 0a6h,0dfh,0dfh,0dfh,0dfh,002h,005h	; 0b9b
; YAXCH: adjetivo 3
	defb 0a6h,0beh,0a7h,0bch,0b7h,003h,003h	; 0ba2
; YUCAT: nombre 171
	defb 0a6h,0aah,0bch,0beh,0abh,0abh,002h	; 0ba9
; ZAPOT: nombre 69
	defb 0a5h,0beh,0afh,0b0h,0abh,045h,002h	; 0bb0
; ZYANY: nombre 23
	defb 0a5h,0a6h,0beh,0b1h,0a6h,017h,002h	; 0bb7
; fin del vocabulario
	defb 000h	; 0bbe

; ===== LOS 128 TROZOS DE TEXTO QUE SE REPITEN: el bit 7 marca la ultima letra =====
DATA_trozos:
; el primero esta vacio
	defb 0ffh	; 0bbf
; 128: " del "
	defb 020h,064h,065h,06ch,0a0h	; 0bc0
; 129: "aba e"
	defb 061h,062h,061h,020h,0e5h	; 0bc5
; 130: "o de "
	defb 06fh,020h,064h,065h,0a0h	; 0bca
; 131: " de "
	defb 020h,064h,065h,0a0h	; 0bcf
; 132: " el "
	defb 020h,065h,06ch,0a0h	; 0bd3
; 133: "aba "
	defb 061h,062h,061h,0a0h	; 0bd7
; 134: " la "
	defb 020h,06ch,061h,0a0h	; 0bdb
; 135: " est"
	defb 020h,065h,073h,0f4h	; 0bdf
; 136: "os "
	defb 06fh,073h,0a0h	; 0be3
; 137: "ent"
	defb 065h,06eh,0f4h	; 0be6
; 138: "as "
	defb 061h,073h,0a0h	; 0be9
; 139: "a "
	defb 061h,0a0h	; 0bec
; 140: "o "
	defb 06fh,0a0h	; 0bee
; 141: "e "
	defb 065h,0a0h	; 0bf0
; 142: "er"
	defb 065h,0f2h	; 0bf2
; 143: "n "
	defb 06eh,0a0h	; 0bf4
; 144: "es"
	defb 065h,0f3h	; 0bf6
; 145: "ar"
	defb 061h,0f2h	; 0bf8
; 146: "al"
	defb 061h,0ech	; 0bfa
; 147: "ad"
	defb 061h,0e4h	; 0bfc
; 148: "or"
	defb 06fh,0f2h	; 0bfe
; 149: "en"
	defb 065h,0eeh	; 0c00
; 150: "as"
	defb 061h,0f3h	; 0c02
; 151: "co"
	defb 063h,0efh	; 0c04
; 152: "ab"
	defb 061h,0e2h	; 0c06
; 153: "an"
	defb 061h,0eeh	; 0c08
; 154: "ac"
	defb 061h,0e3h	; 0c0a
; 155: ", "
	defb 02ch,0a0h	; 0c0c
; 156: "in"
	defb 069h,0eeh	; 0c0e
; 157: "tr"
	defb 074h,0f2h	; 0c10
; 158: ". "
	defb 02eh,0a0h	; 0c12
; 159: "qu"
	defb 071h,0f5h	; 0c14
; 160: "y "
	defb 079h,0a0h	; 0c16
; 161: "el"
	defb 065h,0ech	; 0c18
; 162: "am"
	defb 061h,0edh	; 0c1a
; 163: "os"
	defb 06fh,0f3h	; 0c1c
; 164: "on"
	defb 06fh,0eeh	; 0c1e
; 165: "ti"
	defb 074h,0e9h	; 0c20
; 166: "id"
	defb 069h,0e4h	; 0c22
; 167: "un"
	defb 075h,0eeh	; 0c24
; 168: "ll"
	defb 06ch,0ech	; 0c26
; 169: "pu"
	defb 070h,0f5h	; 0c28
; 170: "po"
	defb 070h,0efh	; 0c2a
; 171: "ur"
	defb 075h,0f2h	; 0c2c
; 172: "te"
	defb 074h,0e5h	; 0c2e
; 173: "ed"
	defb 065h,0e4h	; 0c30
; 174: "re"
	defb 072h,0e5h	; 0c32
; 175: "ic"
	defb 069h,0e3h	; 0c34
; 176: "l "
	defb 06ch,0a0h	; 0c36
; 177: "ió"
	defb 069h,098h	; 0c38
; 178: "st"
	defb 073h,0f4h	; 0c3a
; 179: ""
	defb 07fh,0ffh	; 0c3c
; 180: "ía"
	defb 017h,0e1h	; 0c3e
; 181: "ol"
	defb 06fh,0ech	; 0c40
; 182: "it"
	defb 069h,0f4h	; 0c42
; 183: "o."
	defb 06fh,0aeh	; 0c44
; 184: "la"
	defb 06ch,0e1h	; 0c46
; 185: "é "
	defb 016h,0a0h	; 0c48
; 186: "cu"
	defb 063h,0f5h	; 0c4a
; 187: "de"
	defb 064h,0e5h	; 0c4c
; 188: "a."
	defb 061h,0aeh	; 0c4e
; 189: "le"
	defb 06ch,0e5h	; 0c50
; 190: "mu"
	defb 06dh,0f5h	; 0c52
; 191: "ia"
	defb 069h,0e1h	; 0c54
; 192: "su"
	defb 073h,0f5h	; 0c56
; 193: "ir"
	defb 069h,0f2h	; 0c58
; 194: "ro"
	defb 072h,0efh	; 0c5a
; 195: "ch"
	defb 063h,0e8h	; 0c5c
; 196: ".."
	defb 02eh,0aeh	; 0c5e
; 197: "mp"
	defb 06dh,0f0h	; 0c60
; 198: "."
	defb 02eh,0ffh	; 0c62
; 199: "i "
	defb 069h,0a0h	; 0c64
; 200: "eg"
	defb 065h,0e7h	; 0c66
; 201: "is"
	defb 069h,0f3h	; 0c68
; 202: "En"
	defb 045h,0eeh	; 0c6a
; 203: "bl"
	defb 062h,0ech	; 0c6c
; 204: "vi"
	defb 076h,0e9h	; 0c6e
; 205: "bi"
	defb 062h,0e9h	; 0c70
; 206: " m"
	defb 020h,0edh	; 0c72
; 207: "aj"
	defb 061h,0eah	; 0c74
; 208: "ci"
	defb 063h,0e9h	; 0c76
; 209: "di"
	defb 064h,0e9h	; 0c78
; 210: "to"
	defb 074h,0efh	; 0c7a
; 211: "mb"
	defb 06dh,0e2h	; 0c7c
; 212: "ho"
	defb 068h,0efh	; 0c7e
; 213: "Un"
	defb 055h,0eeh	; 0c80
; 214: "dí"
	defb 064h,097h	; 0c82
; 215: "gu"
	defb 067h,0f5h	; 0c84
; 216: "si"
	defb 073h,0e9h	; 0c86
; 217: " t"
	defb 020h,0f4h	; 0c88
; 218: "eñ"
	defb 065h,09ah	; 0c8a
; 219: "ig"
	defb 069h,0e7h	; 0c8c
; 220: "fr"
	defb 066h,0f2h	; 0c8e
; 221: "av"
	defb 061h,0f6h	; 0c90
; 222: "ma"
	defb 06dh,0e1h	; 0c92
; 223: " n"
	defb 020h,0eeh	; 0c94
; 224: "ul"
	defb 075h,0ech	; 0c96
; 225: "ev"
	defb 065h,0f6h	; 0c98
; 226: " h"
	defb 020h,0e8h	; 0c9a
; 227: "et"
	defb 065h,0f4h	; 0c9c
; 228: "Sa"
	defb 053h,0e1h	; 0c9e
; 229: "ru"
	defb 072h,0f5h	; 0ca0
; 230: "oc"
	defb 06fh,0e3h	; 0ca2
; 231: "pi"
	defb 070h,0e9h	; 0ca4
; 232: "tu"
	defb 074h,0f5h	; 0ca6
; 233: "pa"
	defb 070h,0e1h	; 0ca8
; 234: "ás"
	defb 015h,0f3h	; 0caa
; 235: "ez"
	defb 065h,0fah	; 0cac
; 236: " s"
	defb 020h,0f3h	; 0cae
; 237: "pe"
	defb 070h,0e5h	; 0cb0
; 238: "li"
	defb 06ch,0e9h	; 0cb2
; 239: "du"
	defb 064h,0f5h	; 0cb4
; 240: "ex"
	defb 065h,0f8h	; 0cb6
; 241: "fu"
	defb 066h,0f5h	; 0cb8
; 242: "ob"
	defb 06fh,0e2h	; 0cba
; 243: " l"
	defb 020h,0ech	; 0cbc
; 244: "da"
	defb 064h,0e1h	; 0cbe
; 245: "í "
	defb 017h,0a0h	; 0cc0
; 246: " p"
	defb 020h,0f0h	; 0cc2
; 247: "ec"
	defb 065h,0e3h	; 0cc4
; 248: "o?"
	defb 06fh,0bfh	; 0cc6
; 249: "cl"
	defb 063h,0ech	; 0cc8
; 250: "do"
	defb 064h,0efh	; 0cca
; 251: "ón"
	defb 018h,0eeh	; 0ccc
; 252: ","
	defb 02ch,0ffh	; 0cce
; 253: "em"
	defb 065h,0edh	; 0cd0
; 254: "o:"
	defb 06fh,0bah	; 0cd2
; 255: "lu"
	defb 06ch,0f5h	; 0cd4

; ===== LOS MENSAJES DEL SISTEMA: los textos, con los bits al reves =====
DATA_mensajes_del_sistema_0:
; sistema 0: Está muy oscuro y no puedes ver nada
	defb 0bah,08ch,08bh,0eah,0dfh,092h,08ah,086h,0dfh,090h,08ch,09ch,08ah,08dh,090h,0dfh	; 0cd6
	defb 086h,0dfh,091h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,089h,09ah,08dh,0dfh	; 0ce6
	defb 091h,09eh,09bh,09eh,0f5h	; 0cf6
; sistema 1: Aquí hay 
	defb 0beh,08eh,08ah,0e8h,0dfh,097h,09eh,086h,0dfh,0f5h	; 0cfb
; sistema 2: 
	defb 0f5h	; 0d05
; sistema 3: ir al 
	defb 096h,08dh,0dfh,09eh,093h,0dfh,0f5h	; 0d06
; sistema 4: . 
	defb 0d1h,0dfh,0f5h	; 0d0d
; sistema 5: Oscuro
	defb 0b0h,08ch,09ch,08ah,08dh,090h,0f5h	; 0d10
; sistema 6: No es necesario en esta aventura. / 
	defb 0b1h,090h,0dfh,09ah,08ch,0dfh,091h,09ah,09ch,09ah,08ch,09eh,08dh,096h,090h,0dfh	; 0d17
	defb 09ah,091h,0dfh,09ah,08ch,08bh,09eh,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09eh	; 0d27
	defb 0d1h,0f2h,0f5h	; 0d37
; sistema 7: No puedes 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,0f5h	; 0d3a
; sistema 8: No puedes hacerlo. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,097h,09eh,09ch,09ah,08dh,093h	; 0d45
	defb 090h,0d1h,0f2h,0f5h	; 0d55
; sistema 9: Tienes 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,0f5h	; 0d59
; sistema 10: No tienes nada. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0d1h,0f2h	; 0d61
	defb 0f5h	; 0d71
; sistema 11: Tienes puesto 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,08fh,08ah,09ah,08ch,08bh,090h,0dfh,0f5h	; 0d72
; sistema 12: ? (Si/No)
	defb 0c0h,0dfh,0d7h,0ach,096h,0d0h,0b1h,090h,0d6h,0f5h	; 0d81
; sistema 13: / ¿Lo intentamos otra vez? (Si/No)
	defb 0f2h,0edh,0b3h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,092h,090h,08ch,0dfh	; 0d8b
	defb 090h,08bh,08dh,09eh,0dfh,089h,09ah,085h,0c0h,0dfh,0d7h,0ach,096h,0d0h,0b1h,090h	; 0d9b
	defb 0d6h,0f5h	; 0dab
; sistema 14: Adios...
	defb 0beh,09bh,096h,090h,08ch,0d1h,0d1h,0d1h,0f5h	; 0dad
; sistema 15: Vale. / 
	defb 0a9h,09eh,093h,09ah,0d1h,0f2h,0f5h	; 0db6
; sistema 16: 
	defb 0f5h	; 0dbd
; sistema 17: /
	defb 0d0h,0f5h	; 0dbe
; sistema 18: ¿Estás seguro
	defb 0edh,0bah,08ch,08bh,0eah,08ch,0dfh,08ch,09ah,098h,08ah,08dh,090h,0f5h	; 0dc0
; sistema 19: ¿No te parece que necesitas algo con que encender? / 
	defb 0edh,0b1h,090h,0dfh,08bh,09ah,0dfh,08fh,09eh,08dh,09ah,09ch,09ah,0dfh,08eh,08ah	; 0dce
	defb 09ah,0dfh,091h,09ah,09ch,09ah,08ch,096h,08bh,09eh,08ch,0dfh,09eh,093h,098h,090h	; 0dde
	defb 0dfh,09ch,090h,091h,0dfh,08eh,08ah,09ah,0dfh,09ah,091h,09ch,09ah,091h,09bh,09ah	; 0dee
	defb 08dh,0c0h,0f2h,0f5h	; 0dfe
; sistema 20: ¡Hombre! Sólo con tus manos, ni hablar. / 
	defb 0eeh,0b7h,090h,092h,09dh,08dh,09ah,0deh,0dfh,0ach,0e7h,093h,090h,0dfh,09ch,090h	; 0e02
	defb 091h,0dfh,08bh,08ah,08ch,0dfh,092h,09eh,091h,090h,08ch,0d3h,0dfh,091h,096h,0dfh	; 0e12
	defb 097h,09eh,09dh,093h,09eh,08dh,0d1h,0f2h,0f5h	; 0e22
; sistema 21: 
	defb 0f5h	; 0e2b
; sistema 22: 
	defb 0f5h	; 0e2c
; sistema 23: No lo llevas puesto. / 
	defb 0b1h,090h,0dfh,093h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,08fh,08ah,09ah	; 0e2d
	defb 08ch,08bh,090h,0d1h,0f2h,0f5h	; 0e3d
; sistema 24: No puedes. Llevas _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0d1h,0dfh,0b3h,093h,09ah,089h,09eh	; 0e43
	defb 08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e53
; sistema 25: Ya tienes _. / 
	defb 0a6h,09eh,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e59
; sistema 26: ¡No está a tu alcance! / 
	defb 0eeh,0b1h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,0dfh,08bh,08ah,0dfh,09eh,093h	; 0e67
	defb 09ch,09eh,091h,09ch,09ah,0deh,0f2h,0f5h	; 0e77
; sistema 27: Imposible llevar más trastos. / 
	defb 0b6h,092h,08fh,090h,08ch,096h,09dh,093h,09ah,0dfh,093h,093h,09ah,089h,09eh,08dh	; 0e7f
	defb 0dfh,092h,0eah,08ch,0dfh,08bh,08dh,09eh,08ch,08bh,090h,08ch,0d1h,0f2h,0f5h	; 0e8f
; sistema 28: Pero... ¡si no lo tienes! / 
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,0eeh,08ch,096h,0dfh,091h,090h,0dfh,093h	; 0e9e
	defb 090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0deh,0f2h,0f5h	; 0eae
; sistema 29: Ya llevas _. / 
	defb 0a6h,09eh,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0eb9
; sistema 30: S
	defb 0ach,0f5h	; 0ec7
; sistema 31: N
	defb 0b1h,0f5h	; 0ec9
; sistema 32: más...
	defb 092h,0eah,08ch,0d1h,0d1h,0d1h,0f5h	; 0ecb
; sistema 33: / > 
	defb 0f2h,0c1h,0dfh,0f5h	; 0ed2
; sistema 34: En la Selva
	defb 0bah,091h,0dfh,093h,09eh,0dfh,0ach,09ah,093h,089h,09eh,0f5h	; 0ed6
; sistema 35: El tiempo pasa inexorablemente... / 
	defb 0bah,093h,0dfh,08bh,096h,09ah,092h,08fh,090h,0dfh,08fh,09eh,08ch,09eh,0dfh,096h	; 0ee2
	defb 091h,09ah,087h,090h,08dh,09eh,09dh,093h,09ah,092h,09ah,091h,08bh,09ah,0d1h,0d1h	; 0ef2
	defb 0d1h,0f2h,0f5h	; 0f02
; sistema 36: Coges _. / 
	defb 0bch,090h,098h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0f05
; sistema 37: Te pones _. / 
	defb 0abh,09ah,0dfh,08fh,090h,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0f0f
; sistema 38: Te quitas _. / 
	defb 0abh,09ah,0dfh,08eh,08ah,096h,08bh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0f1c
; sistema 39: Dejas _. / 
	defb 0bbh,09ah,095h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0f2a
; sistema 40: No puedes ponerte _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08fh,090h,091h,09ah,08dh,08bh	; 0f34
	defb 09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0f44
; sistema 41: No puedes quitarte _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh	; 0f4a
	defb 08bh,09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0f5a
; sistema 42: No puedes quitarte _, porque tienes las manos llenas. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh	; 0f61
	defb 08bh,09ah,0dfh,0a0h,0d3h,0dfh,08fh,090h,08dh,08eh,08ah,09ah,0dfh,08bh,096h,09ah	; 0f71
	defb 091h,09ah,08ch,0dfh,093h,09eh,08ch,0dfh,092h,09eh,091h,090h,08ch,0dfh,093h,093h	; 0f81
	defb 09ah,091h,09eh,08ch,0d1h,0f2h,0f5h	; 0f91
; sistema 43: @ pesa demasiado. / 
	defb 0bfh,0dfh,08fh,09ah,08ch,09eh,0dfh,09bh,09ah,092h,09eh,08ch,096h,09eh,09bh,090h	; 0f98
	defb 0d1h,0f2h,0f5h	; 0fa8
; sistema 44: @ está en 
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 0fab
; sistema 45: / @ no está en 
	defb 0f2h,0bfh,0dfh,091h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 0fb6
; sistema 46: , 
	defb 0d3h,0dfh,0f5h	; 0fc5
; sistema 47: y 
	defb 0dfh,086h,0dfh,0f5h	; 0fc8
; sistema 48: . 
	defb 0d1h,0dfh,0f5h	; 0fcc
; sistema 49: No tienes _. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0fcf
; sistema 50: @ no lo llevas. / 
	defb 0bfh,0dfh,091h,090h,0dfh,093h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0d1h,0f2h	; 0fdd
	defb 0f5h	; 0fed
; sistema 51: . / 
	defb 0d1h,0f2h,0f5h	; 0fee
; sistema 52: No hay nada de eso en 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,09ah	; 0ff1
	defb 08ch,090h,0dfh,09ah,091h,0dfh,0f5h	; 1001
; sistema 53: aire. / 
	defb 09eh,096h,08dh,09ah,0d1h,0f2h,0f5h	; 1008
; sistema 54: C
	defb 0bch,0f5h	; 100f
; sistema 55: D
	defb 0bbh,0f5h	; 1011
; sistema 56: 
	defb 0f5h	; 1013
; sistema 57: Error de entrada/salida. / 
	defb 0bah,08dh,08dh,090h,08dh,0dfh,09bh,09ah,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh	; 1014
	defb 0d0h,08ch,09eh,093h,096h,09bh,09eh,0d1h,0f2h,0f5h	; 1024
; sistema 58: 
	defb 0f5h	; 102e
; sistema 59: Nombre erróneo. / 
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09ah,08dh,08dh,0e7h,091h,09ah,090h,0d1h,0f2h	; 102f
	defb 0f5h	; 103f
; sistema 60: Nombre del fichero:
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09bh,09ah,093h,0dfh,099h,096h,09ch,097h,09ah	; 1040
	defb 08dh,090h,0c5h,0f5h	; 1050
; sistema 61: Prepara la cinta... / 
	defb 0afh,08dh,09ah,08fh,09eh,08dh,09eh,0dfh,093h,09eh,0dfh,09ch,096h,091h,08bh,09eh	; 1054
	defb 0d1h,0d1h,0d1h,0f2h,0f5h	; 1064
; sistema 62: ¿Cinta o Disco? (C/D)
	defb 0edh,0bch,096h,091h,08bh,09eh,0dfh,090h,0dfh,0bbh,096h,08ch,09ch,090h,0c0h,0dfh	; 1069
	defb 0d7h,0bch,0d0h,0bbh,0d6h,0f5h	; 1079
; sistema 63: 
	defb 0f5h	; 107f
; sistema 64: 
	defb 0f5h	; 1080
; sistema 65: .
	defb 0d1h,0f5h	; 1081
; sistema 66: ¿Ya estás otra vez hablando sólo? Por favor... ¡Dirígete a alguien! / 
	defb 0edh,0a6h,09eh,0dfh,09ah,08ch,08bh,0eah,08ch,0dfh,090h,08bh,08dh,09eh,0dfh,089h	; 1083
	defb 09ah,085h,0dfh,097h,09eh,09dh,093h,09eh,091h,09bh,090h,0dfh,08ch,0e7h,093h,090h	; 1093
	defb 0c0h,0dfh,0afh,090h,08dh,0dfh,099h,09eh,089h,090h,08dh,0d1h,0d1h,0d1h,0dfh,0eeh	; 10a3
	defb 0bbh,096h,08dh,0e8h,098h,09ah,08bh,09ah,0dfh,09eh,0dfh,09eh,093h,098h,08ah,096h	; 10b3
	defb 09ah,091h,0deh,0f2h,0f5h	; 10c3
; sistema 67: s
	defb 08ch,0f5h	; 10c8
; sistema 68: ".
	defb 0ddh,0d1h,0f5h	; 10ca
; sistema 69: ". / 
	defb 0ddh,0d1h,0f2h,0f5h	; 10cd
; sistema 70: Pero... si no está. / 
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,08ch,096h,0dfh,091h,090h,0dfh,09ah,08ch	; 10d1
	defb 08bh,0eah,0d1h,0f2h,0f5h	; 10e1
; sistema 71: Bebes 
	defb 0bdh,09ah,09dh,09ah,08ch,0dfh,0f5h	; 10e6
; sistema 72: Apagas _.
	defb 0beh,08fh,09eh,098h,09eh,08ch,0dfh,0a0h,0d1h,0f5h	; 10ed
; sistema 73: Ya está cerrad
	defb 0a6h,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0f5h	; 10f7
; sistema 74: Te mira con extrañeza. / 
	defb 0abh,09ah,0dfh,092h,096h,08dh,09eh,0dfh,09ch,090h,091h,0dfh,09ah,087h,08bh,08dh	; 1106
	defb 09eh,0e5h,09ah,085h,09eh,0d1h,0f2h,0f5h	; 1116
; sistema 75: Está vací
	defb 0bah,08ch,08bh,0eah,0dfh,089h,09eh,09ch,0e8h,0f5h	; 111e
; sistema 76: Hay 
	defb 0b7h,09eh,086h,0dfh,0f5h	; 1128
; sistema 77: pesos mejicanos. / 
	defb 0dfh,08fh,09ah,08ch,090h,08ch,0dfh,092h,09ah,095h,096h,09ch,09eh,091h,090h,08ch	; 112d
	defb 0d1h,0f2h,0f5h	; 113d
; sistema 78: Está vací
	defb 0bah,08ch,08bh,0eah,0dfh,089h,09eh,09ch,0e8h,0f5h	; 1140
; sistema 79: Dentro hay 
	defb 0bbh,09ah,091h,08bh,08dh,090h,0dfh,097h,09eh,086h,0dfh,0f5h	; 114a
; sistema 80: 
	defb 0f5h	; 1156
; sistema 81: No tiene mecha, sólo sirve para encender otra cosa.
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,092h,09ah,09ch,097h,09eh,0d3h,0dfh	; 1157
	defb 08ch,0e7h,093h,090h,0dfh,08ch,096h,08dh,089h,09ah,0dfh,08fh,09eh,08dh,09eh,0dfh	; 1167
	defb 09ah,091h,09ch,09ah,091h,09bh,09ah,08dh,0dfh,090h,08bh,08dh,09eh,0dfh,09ch,090h	; 1177
	defb 08ch,09eh,0d1h,0f5h	; 1187
; sistema 82: 
	defb 0f5h	; 118b
; sistema 83: 
	defb 0f5h	; 118c
; sistema 84: Dejas caer todo. / 
	defb 0bbh,09ah,095h,09eh,08ch,0dfh,09ch,09eh,09ah,08dh,0dfh,08bh,090h,09bh,090h,0d1h	; 118d
	defb 0f2h,0f5h	; 119d
; sistema 85: 
	defb 0f5h	; 119f
; sistema 86: No puedes meter _ en
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,092h,09ah,08bh,09ah,08dh,0dfh	; 11a0
	defb 0a0h,0dfh,09ah,091h,0f5h	; 11b0
; sistema 87: _.
	defb 0dfh,0a0h,0d1h,0f5h	; 11b5
; sistema 88: quemándote.
	defb 0dfh,08eh,08ah,09ah,092h,0eah,091h,09bh,090h,08bh,09ah,0d1h,0f5h	; 11b9
; sistema 89: Usando _ como arma atacas a 
	defb 0aah,08ch,09eh,091h,09bh,090h,0dfh,0a0h,0dfh,09ch,090h,092h,090h,0dfh,09eh,08dh	; 11c6
	defb 092h,09eh,0dfh,09eh,08bh,09eh,09ch,09eh,08ch,0dfh,09eh,0dfh,0f5h	; 11d6
; sistema 90: n
	defb 091h,0f5h	; 11e3
; sistema 91: Enciendes _.
	defb 0bah,091h,09ch,096h,09ah,091h,09bh,09ah,08ch,0dfh,0a0h,0d1h,0f5h	; 11e5
; sistema 92: Con tanto meneo, de la botella se derrama un poco de _. / 
	defb 0bch,090h,091h,0dfh,08bh,09eh,091h,08bh,090h,0dfh,092h,09ah,091h,09ah,090h,0d3h	; 11f2
	defb 0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0dfh,08ch	; 1202
	defb 09ah,0dfh,09bh,09ah,08dh,08dh,09eh,092h,09eh,0dfh,08ah,091h,0dfh,08fh,090h,09ch	; 1212
	defb 090h,0dfh,09bh,09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 1222
; sistema 93: Abres _.
	defb 0beh,09dh,08dh,09ah,08ch,0dfh,0a0h,0d1h,0f5h	; 122b
; sistema 94: Pero se rompe.
	defb 0dfh,0afh,09ah,08dh,090h,0dfh,08ch,09ah,0dfh,08dh,090h,092h,08fh,09ah,0d1h,0f5h	; 1234
; sistema 95: Cierras _. / 
	defb 0bch,096h,09ah,08dh,08dh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 1244
; sistema 96: Lo intentas, pero está roto. / 
	defb 0b3h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08ch,0d3h,0dfh,08fh,09ah,08dh	; 1250
	defb 090h,0dfh,09ah,08ch,08bh,0eah,0dfh,08dh,090h,08bh,090h,0d1h,0f2h,0f5h	; 1260
; sistema 97: @ se cae. 
	defb 0dfh,0bfh,0dfh,08ch,09ah,0dfh,09ch,09eh,09ah,0d1h,0dfh,0f5h	; 126e
; sistema 98: Está cerrad
	defb 0bah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0f5h	; 127a
; sistema 99: 
	defb 0f5h	; 1286
; sistema 100: _.
	defb 0a0h,0d1h,0f5h	; 1287
; sistema 101: _. / 
	defb 0a0h,0d1h,0f2h,0f5h	; 128a
; sistema 102: a
	defb 09eh,0f5h	; 128e
; sistema 103: o
	defb 090h,0f5h	; 1290
; sistema 104: @ está cerrad
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0f5h	; 1292
; sistema 105: @ no contiene liquido.
	defb 0bfh,0dfh,091h,090h,0dfh,09ch,090h,091h,08bh,096h,09ah,091h,09ah,0dfh,093h,096h	; 12a0
	defb 08eh,08ah,096h,09bh,090h,0d1h,0f5h	; 12b0
; sistema 106: Es evidente que necesitas un tapón. / 
	defb 0bah,08ch,0dfh,09ah,089h,096h,09bh,09ah,091h,08bh,09ah,0dfh,08eh,08ah,09ah,0dfh	; 12b7
	defb 091h,09ah,09ch,09ah,08ch,096h,08bh,09eh,08ch,0dfh,08ah,091h,0dfh,08bh,09eh,08fh	; 12c7
	defb 0e7h,091h,0d1h,0f2h,0f5h	; 12d7
; sistema 107: Te empiezas a sentir francamente mal. Taquicardia, sudoración profusa y espasmos. Un claro síndrome de envenenamiento. Sientes como,
; dulcemente, la vida te abandona, buscando mejores recipientes. / 
	defb 0abh,09ah,0dfh,09ah,092h,08fh,096h,09ah,085h,09eh,08ch,0dfh,09eh,0dfh,08ch,09ah	; 12dc
	defb 091h,08bh,096h,08dh,0dfh,099h,08dh,09eh,091h,09ch,09eh,092h,09ah,091h,08bh,09ah	; 12ec
	defb 0dfh,092h,09eh,093h,0d1h,0dfh,0abh,09eh,08eh,08ah,096h,09ch,09eh,08dh,09bh,096h	; 12fc
	defb 09eh,0d3h,0dfh,08ch,08ah,09bh,090h,08dh,09eh,09ch,096h,0e7h,091h,0dfh,08fh,08dh	; 130c
	defb 090h,099h,08ah,08ch,09eh,0dfh,086h,0dfh,09ah,08ch,08fh,09eh,08ch,092h,090h,08ch	; 131c
	defb 0d1h,0dfh,0aah,091h,0dfh,09ch,093h,09eh,08dh,090h,0dfh,08ch,0e8h,091h,09bh,08dh	; 132c
	defb 090h,092h,09ah,0dfh,09bh,09ah,0dfh,09ah,091h,089h,09ah,091h,09ah,091h,09eh,092h	; 133c
	defb 096h,09ah,091h,08bh,090h,0d1h,0dfh,0ach,096h,09ah,091h,08bh,09ah,08ch,0dfh,09ch	; 134c
	defb 090h,092h,090h,0d3h,0dfh,09bh,08ah,093h,09ch,09ah,092h,09ah,091h,08bh,09ah,0d3h	; 135c
	defb 0dfh,093h,09eh,0dfh,089h,096h,09bh,09eh,0dfh,08bh,09ah,0dfh,09eh,09dh,09eh,091h	; 136c
	defb 09bh,090h,091h,09eh,0d3h,0dfh,09dh,08ah,08ch,09ch,09eh,091h,09bh,090h,0dfh,092h	; 137c
	defb 09ah,095h,090h,08dh,09ah,08ch,0dfh,08dh,09ah,09ch,096h,08fh,096h,09ah,091h,08bh	; 138c
	defb 09ah,08ch,0d1h,0f2h,0f5h	; 139c
; sistema 108: Te mira con enfado. / 
	defb 0abh,09ah,0dfh,092h,096h,08dh,09eh,0dfh,09ch,090h,091h,0dfh,09ah,091h,099h,09eh	; 13a1
	defb 09bh,090h,0d1h,0f2h,0f5h	; 13b1
; sistema 109: dice: "
	defb 0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 13b6
; sistema 110: Hola cariño...
	defb 0b7h,090h,093h,09eh,0dfh,09ch,09eh,08dh,096h,0e5h,090h,0d1h,0d1h,0d1h,0f5h	; 13bf
; sistema 111: Gracias, pero no necesito _
	defb 0b8h,08dh,09eh,09ch,096h,09eh,08ch,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,091h,090h	; 13ce
	defb 0dfh,091h,09ah,09ch,09ah,08ch,096h,08bh,090h,0dfh,0a0h,0f5h	; 13de
; sistema 112: Eres la única persona decente que he conocido. La verdad es que estoy empezando a quererte. Te acompañaré siempre en tus aventuras
	defb 0bah,08dh,09ah,08ch,0dfh,093h,09eh,0dfh,0e6h,091h,096h,09ch,09eh,0dfh,08fh,09ah	; 13ea
	defb 08dh,08ch,090h,091h,09eh,0dfh,09bh,09ah,09ch,09ah,091h,08bh,09ah,0dfh,08eh,08ah	; 13fa
	defb 09ah,0dfh,097h,09ah,0dfh,09ch,090h,091h,090h,09ch,096h,09bh,090h,0d1h,0dfh,0b3h	; 140a
	defb 09eh,0dfh,089h,09ah,08dh,09bh,09eh,09bh,0dfh,09ah,08ch,0dfh,08eh,08ah,09ah,0dfh	; 141a
	defb 09ah,08ch,08bh,090h,086h,0dfh,09ah,092h,08fh,09ah,085h,09eh,091h,09bh,090h,0dfh	; 142a
	defb 09eh,0dfh,08eh,08ah,09ah,08dh,09ah,08dh,08bh,09ah,0d1h,0dfh,0abh,09ah,0dfh,09eh	; 143a
	defb 09ch,090h,092h,08fh,09eh,0e5h,09eh,08dh,0e9h,0dfh,08ch,096h,09ah,092h,08fh,08dh	; 144a
	defb 09ah,0dfh,09ah,091h,0dfh,08bh,08ah,08ch,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh	; 145a
	defb 09eh,08ch,0f5h	; 146a
; sistema 113: se vá al 
	defb 0dfh,08ch,09ah,0dfh,089h,0eah,0dfh,09eh,093h,0dfh,0f5h	; 146d
; sistema 114: Te dice: "
	defb 0abh,09ah,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 1478
; sistema 115: 
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 1483
	defb 0dfh,0dfh,0dfh,0dfh,0f5h	; 1493
; sistema 116: Pues mira por donde, no caben, son de otro calibre. / 
	defb 0afh,08ah,09ah,08ch,0dfh,092h,096h,08dh,09eh,0dfh,08fh,090h,08dh,0dfh,09bh,090h	; 1498
	defb 091h,09bh,09ah,0d3h,0dfh,091h,090h,0dfh,09ch,09eh,09dh,09ah,091h,0d3h,0dfh,08ch	; 14a8
	defb 090h,091h,0dfh,09bh,09ah,0dfh,090h,08bh,08dh,090h,0dfh,09ch,09eh,093h,096h,09dh	; 14b8
	defb 08dh,09ah,0d1h,0f2h,0f5h	; 14c8
; sistema 117: Vale, pero por favor, no tardes
	defb 0a9h,09eh,093h,09ah,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,08fh,090h,08dh,0dfh,099h	; 14cd
	defb 09eh,089h,090h,08dh,0d3h,0dfh,091h,090h,0dfh,08bh,09eh,08dh,09bh,09ah,08ch,0f5h	; 14dd
; sistema 118: Con un suave "puff" _ se apaga. / 
	defb 0bch,090h,091h,0dfh,08ah,091h,0dfh,08ch,08ah,09eh,089h,09ah,0dfh,0ddh,08fh,08ah	; 14ed
	defb 099h,099h,0ddh,0dfh,0a0h,0dfh,08ch,09ah,0dfh,09eh,08fh,09eh,098h,09eh,0d1h,0f2h	; 14fd
	defb 0f5h	; 150d
; sistema 119: Ya está abiert
	defb 0a6h,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,09dh,096h,09ah,08dh,08bh,0f5h	; 150e
; sistema 120: Hola
	defb 0b7h,090h,093h,09eh,0f5h	; 151d
; sistema 121: Le das un beso a 
	defb 0b3h,09ah,0dfh,09bh,09eh,08ch,0dfh,08ah,091h,0dfh,09dh,09ah,08ch,090h,0dfh,09eh	; 1522
	defb 0dfh,0f5h	; 1532
; sistema 122: La mujer
	defb 0b3h,09eh,0dfh,092h,08ah,095h,09ah,08dh,0f5h	; 1534
; sistema 123: Zyanya
	defb 0a5h,086h,09eh,091h,086h,09eh,0f5h	; 153d
; sistema 124: Me llamo 
	defb 0b2h,09ah,0dfh,093h,093h,09eh,092h,090h,0dfh,0f5h	; 1544
; sistema 125: Está abiert
	defb 0bah,08ch,08bh,0eah,0dfh,09eh,09dh,096h,09ah,08dh,08bh,0f5h	; 154e
; sistema 126: Necesitas la llave. / 
	defb 0b1h,09ah,09ch,09ah,08ch,096h,08bh,09eh,08ch,0dfh,093h,09eh,0dfh,093h,093h,09eh	; 155a
	defb 089h,09ah,0d1h,0f2h,0f5h	; 156a
; sistema 127: No te entiende. / 
	defb 0b1h,090h,0dfh,08bh,09ah,0dfh,09ah,091h,08bh,096h,09ah,091h,09bh,09ah,0d1h,0f2h	; 156f
	defb 0f5h	; 157f
; sistema 128: Con picardía, sonríes a 
	defb 0bch,090h,091h,0dfh,08fh,096h,09ch,09eh,08dh,09bh,0e8h,09eh,0d3h,0dfh,08ch,090h	; 1580
	defb 091h,08dh,0e8h,09ah,08ch,0dfh,09eh,0dfh,0f5h	; 1590
; sistema 129: llega. 
	defb 0dfh,093h,093h,09ah,098h,09eh,0d1h,0dfh,0f5h	; 1599
; sistema 130: Te zampas _. / 
	defb 0abh,09ah,0dfh,085h,09eh,092h,08fh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 15a2
; sistema 131: ¡Iaahg! Vaya porquería de sabor. / 
	defb 0eeh,0b6h,09eh,09eh,097h,098h,0deh,0dfh,0a9h,09eh,086h,09eh,0dfh,08fh,090h,08dh	; 15b0
	defb 08eh,08ah,09ah,08dh,0e8h,09eh,0dfh,09bh,09ah,0dfh,08ch,09eh,09dh,090h,08dh,0d1h	; 15c0
	defb 0f2h,0f5h	; 15d0
; sistema 132: Confía en mi, es mejor que no lo sepas
	defb 0bch,090h,091h,099h,0e8h,09eh,0dfh,09ah,091h,0dfh,092h,096h,0d3h,0dfh,09ah,08ch	; 15d2
	defb 0dfh,092h,09ah,095h,090h,08dh,0dfh,08eh,08ah,09ah,0dfh,091h,090h,0dfh,093h,090h	; 15e2
	defb 0dfh,08ch,09ah,08fh,09eh,08ch,0f5h	; 15f2
; sistema 133: @ cae y se quiebra, el petróleo del depósito se enciende violentamente. Mal asunto.
	defb 0bfh,0dfh,09ch,09eh,09ah,0dfh,086h,0dfh,08ch,09ah,0dfh,08eh,08ah,096h,09ah,09dh	; 15f9
	defb 08dh,09eh,0d3h,0dfh,09ah,093h,0dfh,08fh,09ah,08bh,08dh,0e7h,093h,09ah,090h,0dfh	; 1609
	defb 09bh,09ah,093h,0dfh,09bh,09ah,08fh,0e7h,08ch,096h,08bh,090h,0dfh,08ch,09ah,0dfh	; 1619
	defb 09ah,091h,09ch,096h,09ah,091h,09bh,09ah,0dfh,089h,096h,090h,093h,09ah,091h,08bh	; 1629
	defb 09eh,092h,09ah,091h,08bh,09ah,0d1h,0dfh,0b2h,09eh,093h,0dfh,09eh,08ch,08ah,091h	; 1639
	defb 08bh,090h,0d1h,0f5h	; 1649
; sistema 134: La selva es muy grande. / 
	defb 0b3h,09eh,0dfh,08ch,09ah,093h,089h,09eh,0dfh,09ah,08ch,0dfh,092h,08ah,086h,0dfh	; 164d
	defb 098h,08dh,09eh,091h,09bh,09ah,0d1h,0f2h,0f5h	; 165d
; sistema 135: De nada
	defb 0bbh,09ah,0dfh,091h,09eh,09bh,09eh,0f5h	; 1666
; sistema 136: Guiñas a 
	defb 0b8h,08ah,096h,0e5h,09eh,08ch,0dfh,09eh,0dfh,0f5h	; 166e
; sistema 137: la
	defb 093h,09eh,0f5h	; 1678
; sistema 138: el
	defb 09ah,093h,0f5h	; 167b
; sistema 139: las
	defb 093h,09eh,08ch,0f5h	; 167e
; sistema 140: los
	defb 093h,090h,08ch,0f5h	; 1682
; sistema 141: La
	defb 0b3h,09eh,0f5h	; 1686
; sistema 142: El
	defb 0bah,093h,0f5h	; 1689
; sistema 143: Las
	defb 0b3h,09eh,08ch,0f5h	; 168c
; sistema 144: Los
	defb 0b3h,090h,08ch,0f5h	; 1690
; sistema 145: @ ya tiene 
	defb 0bfh,0dfh,086h,09eh,0dfh,08bh,096h,09ah,091h,09ah,0dfh,0f5h	; 1694
; sistema 146: @ ya está llen
	defb 0bfh,0dfh,086h,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,093h,093h,09ah,091h,0f5h	; 16a0
; sistema 147: Llenas _ desde 
	defb 0b3h,093h,09ah,091h,09eh,08ch,0dfh,0a0h,0dfh,09bh,09ah,08ch,09bh,09ah,0dfh,0f5h	; 16af
; sistema 148: Vacias _ en 
	defb 0a9h,09eh,09ch,096h,09eh,08ch,0dfh,0a0h,0dfh,09ah,091h,0dfh,0f5h	; 16bf
; sistema 149: Pero _ esta vací
	defb 0afh,09ah,08dh,090h,0dfh,0a0h,0dfh,09ah,08ch,08bh,09eh,0dfh,089h,09eh,09ch,0e8h	; 16cc
	defb 0f5h	; 16dc
; sistema 150: No puedes llenar _ con 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,093h,093h,09ah,091h,09eh,08dh	; 16dd
	defb 0dfh,0a0h,0dfh,09ch,090h,091h,0dfh,0f5h	; 16ed
; sistema 151: él
	defb 0e9h,093h,0f5h	; 16f5
; sistema 152: ella
	defb 09ah,093h,093h,09eh,0f5h	; 16f8
; sistema 153: mism
	defb 0dfh,092h,096h,08ch,092h,0f5h	; 16fd
; sistema 154: ¿Con qué?
	defb 0edh,0bch,090h,091h,0dfh,08eh,08ah,0e9h,0c0h,0f5h	; 1703
; sistema 155: el suelo.
	defb 09ah,093h,0dfh,08ch,08ah,09ah,093h,090h,0d1h,0f5h	; 170d
; sistema 156: No hay ninguna salida
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,08ah,091h,09eh,0dfh,08ch	; 1717
	defb 09eh,093h,096h,09bh,09eh,0f5h	; 1727
; sistema 157: Las salidas posibles son 
	defb 0b3h,09eh,08ch,0dfh,08ch,09eh,093h,096h,09bh,09eh,08ch,0dfh,08fh,090h,08ch,096h	; 172d
	defb 09dh,093h,09ah,08ch,0dfh,08ch,090h,091h,0dfh,0f5h	; 173d
; sistema 158: . / 
	defb 0d1h,0f2h,0f5h	; 1747
; sistema 159: , 
	defb 0d3h,0dfh,0f5h	; 174a
; sistema 160: y 
	defb 0dfh,086h,0dfh,0f5h	; 174d
; sistema 161: La única salida es 
	defb 0b3h,09eh,0dfh,0e6h,091h,096h,09ch,09eh,0dfh,08ch,09eh,093h,096h,09bh,09eh,0dfh	; 1751
	defb 09ah,08ch,0dfh,0f5h	; 1761
; sistema 162: Norte
	defb 0b1h,090h,08dh,08bh,09ah,0f5h	; 1765
; sistema 163: Sur
	defb 0ach,08ah,08dh,0f5h	; 176b
; sistema 164: Este
	defb 0bah,08ch,08bh,09ah,0f5h	; 176f
; sistema 165: Oeste
	defb 0b0h,09ah,08ch,08bh,09ah,0f5h	; 1774
; sistema 166: Noreste
	defb 0b1h,090h,08dh,09ah,08ch,08bh,09ah,0f5h	; 177a
; sistema 167: Noroeste
	defb 0b1h,090h,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 1782
; sistema 168: Sureste
	defb 0ach,08ah,08dh,09ah,08ch,08bh,09ah,0f5h	; 178b
; sistema 169: Suroeste
	defb 0ach,08ah,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 1793
; sistema 170: Subir
	defb 0ach,08ah,09dh,096h,08dh,0f5h	; 179c
; sistema 171: Bajar
	defb 0bdh,09eh,095h,09eh,08dh,0f5h	; 17a2
; sistema 172: Entrar
	defb 0bah,091h,08bh,08dh,09eh,08dh,0f5h	; 17a8
; sistema 173: Salir
	defb 0ach,09eh,093h,096h,08dh,0f5h	; 17af
; sistema 174: Aquí está 
	defb 0beh,08eh,08ah,0e8h,0dfh,09ah,08ch,08bh,0eah,0dfh,0f5h	; 17b5
; sistema 175: Aquí están 
	defb 0beh,08eh,08ah,0e8h,0dfh,09ah,08ch,08bh,0eah,091h,0dfh,0f5h	; 17c0
; sistema 176: . 
	defb 0d1h,0dfh,0f5h	; 17cc
; sistema 177: , 
	defb 0d3h,0dfh,0f5h	; 17cf
; sistema 178: y 
	defb 0dfh,086h,0dfh,0f5h	; 17d2
; sistema 179: el guardaespaldas
	defb 09ah,093h,0dfh,098h,08ah,09eh,08dh,09bh,09eh,09ah,08ch,08fh,09eh,093h,09bh,09eh	; 17d6
	defb 08ch,0f5h	; 17e6
; sistema 180: el matón
	defb 09ah,093h,0dfh,092h,09eh,08bh,0e7h,091h,0f5h	; 17e8
; sistema 181: 
	defb 0f5h	; 17f1
; sistema 182: la mujer
	defb 093h,09eh,0dfh,092h,08ah,095h,09ah,08dh,0f5h	; 17f2
; sistema 183: 
	defb 0f5h	; 17fb
; sistema 184: 
	defb 0f5h	; 17fc
; sistema 185: 
	defb 0f5h	; 17fd
; sistema 186: el loro
	defb 09ah,093h,0dfh,093h,090h,08dh,090h,0f5h	; 17fe
; sistema 187: 
	defb 0f5h	; 1806
; sistema 188: el borracho
	defb 09ah,093h,0dfh,09dh,090h,08dh,08dh,09eh,09ch,097h,090h,0f5h	; 1807
; sistema 189: Big Turk
	defb 0bdh,096h,098h,0dfh,0abh,08ah,08dh,094h,0f5h	; 1813
; sistema 190: el dueño del barco
	defb 09ah,093h,0dfh,09bh,08ah,09ah,0e5h,090h,0dfh,09bh,09ah,093h,0dfh,09dh,09eh,08dh	; 181c
	defb 09ch,090h,0f5h	; 182c
; sistema 191: el mono
	defb 09ah,093h,0dfh,092h,090h,091h,090h,0f5h	; 182f
; sistema 192: Hablas con 
	defb 0b7h,09eh,09dh,093h,09eh,08ch,0dfh,09ch,090h,091h,0dfh,0f5h	; 1837
; sistema 193: Es un tipo pequeño y muy moreno. Tiene una mirada de juguetona crueldad y burlón cachondeo en su astuta cara ratonil
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08bh,096h,08fh,090h,0dfh,08fh,09ah,08eh,08ah,09ah	; 1843
	defb 0e5h,090h,0dfh,086h,0dfh,092h,08ah,086h,0dfh,092h,090h,08dh,09ah,091h,090h,0d1h	; 1853
	defb 0dfh,0abh,096h,09ah,091h,09ah,0dfh,08ah,091h,09eh,0dfh,092h,096h,08dh,09eh,09bh	; 1863
	defb 09eh,0dfh,09bh,09ah,0dfh,095h,08ah,098h,08ah,09ah,08bh,090h,091h,09eh,0dfh,09ch	; 1873
	defb 08dh,08ah,09ah,093h,09bh,09eh,09bh,0dfh,086h,0dfh,09dh,08ah,08dh,093h,0e7h,091h	; 1883
	defb 0dfh,09ch,09eh,09ch,097h,090h,091h,09bh,09ah,090h,0dfh,09ah,091h,0dfh,08ch,08ah	; 1893
	defb 0dfh,09eh,08ch,08bh,08ah,08bh,09eh,0dfh,09ch,09eh,08dh,09eh,0dfh,08dh,09eh,08bh	; 18a3
	defb 090h,091h,096h,093h,0f5h	; 18b3
; sistema 194: Es bastante enorme. Y además, tiene una horrorosa pinta de bruto
	defb 0bah,08ch,0dfh,09dh,09eh,08ch,08bh,09eh,091h,08bh,09ah,0dfh,09ah,091h,090h,08dh	; 18b8
	defb 092h,09ah,0d1h,0dfh,0a6h,0dfh,09eh,09bh,09ah,092h,0eah,08ch,0d3h,0dfh,08bh,096h	; 18c8
	defb 09ah,091h,09ah,0dfh,08ah,091h,09eh,0dfh,097h,090h,08dh,08dh,090h,08dh,090h,08ch	; 18d8
	defb 09eh,0dfh,08fh,096h,091h,08bh,09eh,0dfh,09bh,09ah,0dfh,09dh,08dh,08ah,08bh,090h	; 18e8
	defb 0f5h	; 18f8
; sistema 195: 
	defb 0f5h	; 18f9
; sistema 196: Es una tímida joven de suaves y bellos rasgos indios. En su dulce mirada hay una gran tristeza
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,08bh,0e8h,092h,096h,09bh,09eh,0dfh,095h,090h	; 18fa
	defb 089h,09ah,091h,0dfh,09bh,09ah,0dfh,08ch,08ah,09eh,089h,09ah,08ch,0dfh,086h,0dfh	; 190a
	defb 09dh,09ah,093h,093h,090h,08ch,0dfh,08dh,09eh,08ch,098h,090h,08ch,0dfh,096h,091h	; 191a
	defb 09bh,096h,090h,08ch,0d1h,0dfh,0bah,091h,0dfh,08ch,08ah,0dfh,09bh,08ah,093h,09ch	; 192a
	defb 09ah,0dfh,092h,096h,08dh,09eh,09bh,09eh,0dfh,097h,09eh,086h,0dfh,08ah,091h,09eh	; 193a
	defb 0dfh,098h,08dh,09eh,091h,0dfh,08bh,08dh,096h,08ch,08bh,09ah,085h,09eh,0f5h	; 194a
; sistema 197: 
	defb 0f5h	; 1959
; sistema 198: 
	defb 0f5h	; 195a
; sistema 199: 
	defb 0f5h	; 195b
; sistema 200: 
	defb 0f5h	; 195c
; sistema 201: 
	defb 0f5h	; 195d
; sistema 202: Es un flaco personaje, sucio, desastrado y de bastante mal caracter. Te recuerda vagamente a alguien
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,099h,093h,09eh,09ch,090h,0dfh,08fh,09ah,08dh,08ch	; 195e
	defb 090h,091h,09eh,095h,09ah,0d3h,0dfh,08ch,08ah,09ch,096h,090h,0d3h,0dfh,09bh,09ah	; 196e
	defb 08ch,09eh,08ch,08bh,08dh,09eh,09bh,090h,0dfh,086h,0dfh,09bh,09ah,0dfh,09dh,09eh	; 197e
	defb 08ch,08bh,09eh,091h,08bh,09ah,0dfh,092h,09eh,093h,0dfh,09ch,09eh,08dh,09eh,09ch	; 198e
	defb 08bh,09ah,08dh,0d1h,0dfh,0abh,09ah,0dfh,08dh,09ah,09ch,08ah,09ah,08dh,09bh,09eh	; 199e
	defb 0dfh,089h,09eh,098h,09eh,092h,09ah,091h,08bh,09ah,0dfh,09eh,0dfh,09eh,093h,098h	; 19ae
	defb 08ah,096h,09ah,091h,0f5h	; 19be
; sistema 203: Big Turk es un gordo y elegante turcoamericano, enriquecido gracias a sus múltiples chanchullos y a su implacable caracter
	defb 0bdh,096h,098h,0dfh,0abh,08ah,08dh,094h,0dfh,09ah,08ch,0dfh,08ah,091h,0dfh,098h	; 19c3
	defb 090h,08dh,09bh,090h,0dfh,086h,0dfh,09ah,093h,09ah,098h,09eh,091h,08bh,09ah,0dfh	; 19d3
	defb 08bh,08ah,08dh,09ch,090h,09eh,092h,09ah,08dh,096h,09ch,09eh,091h,090h,0d3h,0dfh	; 19e3
	defb 09ah,091h,08dh,096h,08eh,08ah,09ah,09ch,096h,09bh,090h,0dfh,098h,08dh,09eh,09ch	; 19f3
	defb 096h,09eh,08ch,0dfh,09eh,0dfh,08ch,08ah,08ch,0dfh,092h,0e6h,093h,08bh,096h,08fh	; 1a03
	defb 093h,09ah,08ch,0dfh,09ch,097h,09eh,091h,09ch,097h,08ah,093h,093h,090h,08ch,0dfh	; 1a13
	defb 086h,0dfh,09eh,0dfh,08ch,08ah,0dfh,096h,092h,08fh,093h,09eh,09ch,09eh,09dh,093h	; 1a23
	defb 09ah,0dfh,09ch,09eh,08dh,09eh,09ch,08bh,09ah,08dh,0f5h	; 1a33
; sistema 204: Es un reposado cozumelano que deja pasar la vida y se dedica a la compraventa de todo tipo de embarcaciones
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08dh,09ah,08fh,090h,08ch,09eh,09bh,090h,0dfh,09ch	; 1a3e
	defb 090h,085h,08ah,092h,09ah,093h,09eh,091h,090h,0dfh,08eh,08ah,09ah,0dfh,09bh,09ah	; 1a4e
	defb 095h,09eh,0dfh,08fh,09eh,08ch,09eh,08dh,0dfh,093h,09eh,0dfh,089h,096h,09bh,09eh	; 1a5e
	defb 0dfh,086h,0dfh,08ch,09ah,0dfh,09bh,09ah,09bh,096h,09ch,09eh,0dfh,09eh,0dfh,093h	; 1a6e
	defb 09eh,0dfh,09ch,090h,092h,08fh,08dh,09eh,089h,09ah,091h,08bh,09eh,0dfh,09bh,09ah	; 1a7e
	defb 0dfh,08bh,090h,09bh,090h,0dfh,08bh,096h,08fh,090h,0dfh,09bh,09ah,0dfh,09ah,092h	; 1a8e
	defb 09dh,09eh,08dh,09ch,09eh,09ch,096h,090h,091h,09ah,08ch,0f5h	; 1a9e
; sistema 205: Este macaco incontinente es un gran problema para todo el mundo. Está medio loco y Big Turk, que lo adora, le deja hacer lo que le dá la gana
	defb 0bah,08ch,08bh,09ah,0dfh,092h,09eh,09ch,09eh,09ch,090h,0dfh,096h,091h,09ch,090h	; 1aaa
	defb 091h,08bh,096h,091h,09ah,091h,08bh,09ah,0dfh,09ah,08ch,0dfh,08ah,091h,0dfh,098h	; 1aba
	defb 08dh,09eh,091h,0dfh,08fh,08dh,090h,09dh,093h,09ah,092h,09eh,0dfh,08fh,09eh,08dh	; 1aca
	defb 09eh,0dfh,08bh,090h,09bh,090h,0dfh,09ah,093h,0dfh,092h,08ah,091h,09bh,090h,0d1h	; 1ada
	defb 0dfh,0bah,08ch,08bh,0eah,0dfh,092h,09ah,09bh,096h,090h,0dfh,093h,090h,09ch,090h	; 1aea
	defb 0dfh,086h,0dfh,0bdh,096h,098h,0dfh,0abh,08ah,08dh,094h,0d3h,0dfh,08eh,08ah,09ah	; 1afa
	defb 0dfh,093h,090h,0dfh,09eh,09bh,090h,08dh,09eh,0d3h,0dfh,093h,09ah,0dfh,09bh,09ah	; 1b0a
	defb 095h,09eh,0dfh,097h,09eh,09ch,09ah,08dh,0dfh,093h,090h,0dfh,08eh,08ah,09ah,0dfh	; 1b1a
	defb 093h,09ah,0dfh,09bh,0eah,0dfh,093h,09eh,0dfh,098h,09eh,091h,09eh,0f5h	; 1b2a
; sistema 206: Es una lámpara de petróleo con un depósito debajo. Está encendido.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,093h,0eah,092h,08fh,09eh,08dh,09eh,0dfh,09bh	; 1b38
	defb 09ah,0dfh,08fh,09ah,08bh,08dh,0e7h,093h,09ah,090h,0dfh,09ch,090h,091h,0dfh,08ah	; 1b48
	defb 091h,0dfh,09bh,09ah,08fh,0e7h,08ch,096h,08bh,090h,0dfh,09bh,09ah,09dh,09eh,095h	; 1b58
	defb 090h,0d1h,0dfh,0bah,08ch,08bh,0eah,0dfh,09ah,091h,09ch,09ah,091h,09bh,096h,09bh	; 1b68
	defb 090h,0d1h,0f5h	; 1b78
; sistema 207: Es un pequeño sobre de papel bastante fino.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08fh,09ah,08eh,08ah,09ah,0e5h,090h,0dfh,08ch,090h	; 1b7b
	defb 09dh,08dh,09ah,0dfh,09bh,09ah,0dfh,08fh,09eh,08fh,09ah,093h,0dfh,09dh,09eh,08ch	; 1b8b
	defb 08bh,09eh,091h,08bh,09ah,0dfh,099h,096h,091h,090h,0d1h,0f5h	; 1b9b
; sistema 208: 
	defb 0f5h	; 1ba7
; sistema 209: 
	defb 0f5h	; 1ba8
; sistema 210: Es una lámpara de petróleo con un depósito debajo. Está apagado.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,093h,0eah,092h,08fh,09eh,08dh,09eh,0dfh,09bh	; 1ba9
	defb 09ah,0dfh,08fh,09ah,08bh,08dh,0e7h,093h,09ah,090h,0dfh,09ch,090h,091h,0dfh,08ah	; 1bb9
	defb 091h,0dfh,09bh,09ah,08fh,0e7h,08ch,096h,08bh,090h,0dfh,09bh,09ah,09dh,09eh,095h	; 1bc9
	defb 090h,0d1h,0dfh,0bah,08ch,08bh,0eah,0dfh,09eh,08fh,09eh,098h,09eh,09bh,090h,0d1h	; 1bd9
	defb 0f5h	; 1be9
; sistema 211: Es una botella de vidrio.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0dfh,09bh	; 1bea
	defb 09ah,0dfh,089h,096h,09bh,08dh,096h,090h,0d1h,0f5h	; 1bfa
; sistema 212: 
	defb 0f5h	; 1c04
; sistema 213: Es de vidrio y muy finamente trabajado.
	defb 0bah,08ch,0dfh,09bh,09ah,0dfh,089h,096h,09bh,08dh,096h,090h,0dfh,086h,0dfh,092h	; 1c05
	defb 08ah,086h,0dfh,099h,096h,091h,09eh,092h,09ah,091h,08bh,09ah,0dfh,08bh,08dh,09eh	; 1c15
	defb 09dh,09eh,095h,09eh,09bh,090h,0d1h,0f5h	; 1c25
; sistema 214: Una descolorida y raída manta.
	defb 0aah,091h,09eh,0dfh,09bh,09ah,08ch,09ch,090h,093h,090h,08dh,096h,09bh,09eh,0dfh	; 1c2d
	defb 086h,0dfh,08dh,09eh,0e8h,09bh,09eh,0dfh,092h,09eh,091h,08bh,09eh,0d1h,0f5h	; 1c3d
; sistema 215: Es un enorme y afilado cuchillo tropical.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09ah,091h,090h,08dh,092h,09ah,0dfh,086h,0dfh,09eh	; 1c4c
	defb 099h,096h,093h,09eh,09bh,090h,0dfh,09ch,08ah,09ch,097h,096h,093h,093h,090h,0dfh	; 1c5c
	defb 08bh,08dh,090h,08fh,096h,09ch,09eh,093h,0d1h,0f5h	; 1c6c
; sistema 216: Aunque está bastante enmohecido, aún puede servir.
	defb 0beh,08ah,091h,08eh,08ah,09ah,0dfh,09ah,08ch,08bh,0eah,0dfh,09dh,09eh,08ch,08bh	; 1c76
	defb 09eh,091h,08bh,09ah,0dfh,09ah,091h,092h,090h,097h,09ah,09ch,096h,09bh,090h,0d3h	; 1c86
	defb 0dfh,09eh,0e6h,091h,0dfh,08fh,08ah,09ah,09bh,09ah,0dfh,08ch,09ah,08dh,089h,096h	; 1c96
	defb 08dh,0d1h,0f5h	; 1ca6
; sistema 217: Son los típicos pantalones cortos y marrones que llevan todos los aventureros en la selva.
	defb 0ach,090h,091h,0dfh,093h,090h,08ch,0dfh,08bh,0e8h,08fh,096h,09ch,090h,08ch,0dfh	; 1ca9
	defb 08fh,09eh,091h,08bh,09eh,093h,090h,091h,09ah,08ch,0dfh,09ch,090h,08dh,08bh,090h	; 1cb9
	defb 08ch,0dfh,086h,0dfh,092h,09eh,08dh,08dh,090h,091h,09ah,08ch,0dfh,08eh,08ah,09ah	; 1cc9
	defb 0dfh,093h,093h,09ah,089h,09eh,091h,0dfh,08bh,090h,09bh,090h,08ch,0dfh,093h,090h	; 1cd9
	defb 08ch,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09ah,08dh,090h,08ch,0dfh,09ah,091h	; 1ce9
	defb 0dfh,093h,09eh,0dfh,08ch,09ah,093h,089h,09eh,0d1h,0f5h	; 1cf9
; sistema 218: Sabroso fruto tropical muy graso, parecido a una pera grande.
	defb 0ach,09eh,09dh,08dh,090h,08ch,090h,0dfh,099h,08dh,08ah,08bh,090h,0dfh,08bh,08dh	; 1d04
	defb 090h,08fh,096h,09ch,09eh,093h,0dfh,092h,08ah,086h,0dfh,098h,08dh,09eh,08ch,090h	; 1d14
	defb 0d3h,0dfh,08fh,09eh,08dh,09ah,09ch,096h,09bh,090h,0dfh,09eh,0dfh,08ah,091h,09eh	; 1d24
	defb 0dfh,08fh,09ah,08dh,09eh,0dfh,098h,08dh,09eh,091h,09bh,09ah,0d1h,0f5h	; 1d34
; sistema 219: Fruta tropical comestible, de color canela y muy dulce.
	defb 0b9h,08dh,08ah,08bh,09eh,0dfh,08bh,08dh,090h,08fh,096h,09ch,09eh,093h,0dfh,09ch	; 1d42
	defb 090h,092h,09ah,08ch,08bh,096h,09dh,093h,09ah,0d3h,0dfh,09bh,09ah,0dfh,09ch,090h	; 1d52
	defb 093h,090h,08dh,0dfh,09ch,09eh,091h,09ah,093h,09eh,0dfh,086h,0dfh,092h,08ah,086h	; 1d62
	defb 0dfh,09bh,08ah,093h,09ch,09ah,0d1h,0f5h	; 1d72
; sistema 220: Es un proyectil de plomo.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08fh,08dh,090h,086h,09ah,09ch,08bh,096h,093h,0dfh	; 1d7a
	defb 09bh,09ah,0dfh,08fh,093h,090h,092h,090h,0d1h,0f5h	; 1d8a
; sistema 221: Es un bonito vestido de fino algodón.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09dh,090h,091h,096h,08bh,090h,0dfh,089h,09ah,08ch	; 1d94
	defb 08bh,096h,09bh,090h,0dfh,09bh,09ah,0dfh,099h,096h,091h,090h,0dfh,09eh,093h,098h	; 1da4
	defb 090h,09bh,0e7h,091h,0d1h,0f5h	; 1db4
; sistema 222: Tiene piedra, pero no mecha. Sólo produce chispas.
	defb 0abh,096h,09ah,091h,09ah,0dfh,08fh,096h,09ah,09bh,08dh,09eh,0d3h,0dfh,08fh,09ah	; 1dba
	defb 08dh,090h,0dfh,091h,090h,0dfh,092h,09ah,09ch,097h,09eh,0d1h,0dfh,0ach,0e7h,093h	; 1dca
	defb 090h,0dfh,08fh,08dh,090h,09bh,08ah,09ch,09ah,0dfh,09ch,097h,096h,08ch,08fh,09eh	; 1dda
	defb 08ch,0d1h,0f5h	; 1dea
; sistema 223: 
	defb 0f5h	; 1ded
; sistema 224: De buena madera y ricamente tallado. Huele a incienso.
	defb 0bbh,09ah,0dfh,09dh,08ah,09ah,091h,09eh,0dfh,092h,09eh,09bh,09ah,08dh,09eh,0dfh	; 1dee
	defb 086h,0dfh,08dh,096h,09ch,09eh,092h,09ah,091h,08bh,09ah,0dfh,08bh,09eh,093h,093h	; 1dfe
	defb 09eh,09bh,090h,0d1h,0dfh,0b7h,08ah,09ah,093h,09ah,0dfh,09eh,0dfh,096h,091h,09ch	; 1e0e
	defb 096h,09ah,091h,08ch,090h,0d1h,0f5h	; 1e1e
; sistema 225: Es una sortija de oro, lleva la inscripción "A mi hijo".
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,08ch,090h,08dh,08bh,096h,095h,09eh,0dfh,09bh	; 1e25
	defb 09ah,0dfh,090h,08dh,090h,0d3h,0dfh,093h,093h,09ah,089h,09eh,0dfh,093h,09eh,0dfh	; 1e35
	defb 096h,091h,08ch,09ch,08dh,096h,08fh,09ch,096h,0e7h,091h,0dfh,0ddh,0beh,0dfh,092h	; 1e45
	defb 096h,0dfh,097h,096h,095h,090h,0ddh,0d1h,0f5h	; 1e55
; sistema 226: Es una vieja llave.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,089h,096h,09ah,095h,09eh,0dfh,093h,093h,09eh	; 1e5e
	defb 089h,09ah,0d1h,0f5h	; 1e6e
; sistema 227: Son billetes mejicanos.
	defb 0ach,090h,091h,0dfh,09dh,096h,093h,093h,09ah,08bh,09ah,08ch,0dfh,092h,09ah,095h	; 1e72
	defb 096h,09ch,09eh,091h,090h,08ch,0d1h,0f5h	; 1e82
; sistema 228: Es un billete mejicano.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09dh,096h,093h,093h,09ah,08bh,09ah,0dfh,092h,09ah	; 1e8a
	defb 095h,096h,09ch,09eh,091h,090h,0d1h,0f5h	; 1e9a
; sistema 229: Es un tapón de corcho.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08bh,09eh,08fh,0e7h,091h,0dfh,09bh,09ah,0dfh,09ch	; 1ea2
	defb 090h,08dh,09ch,097h,090h,0d1h,0f5h	; 1eb2
; sistema 230: Es una camisa de basta tela.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,09ch,09eh,092h,096h,08ch,09eh,0dfh,09bh,09ah	; 1eb9
	defb 0dfh,09dh,09eh,08ch,08bh,09eh,0dfh,08bh,09ah,093h,09eh,0d1h,0f5h	; 1ec9
; sistema 231: Son unas recias botas. Casualmente son de tu talla.
	defb 0ach,090h,091h,0dfh,08ah,091h,09eh,08ch,0dfh,08dh,09ah,09ch,096h,09eh,08ch,0dfh	; 1ed6
	defb 09dh,090h,08bh,09eh,08ch,0d1h,0dfh,0bch,09eh,08ch,08ah,09eh,093h,092h,09ah,091h	; 1ee6
	defb 08bh,09ah,0dfh,08ch,090h,091h,0dfh,09bh,09ah,0dfh,08bh,08ah,0dfh,08bh,09eh,093h	; 1ef6
	defb 093h,09eh,0d1h,0f5h	; 1f06
; sistema 232: Dice: "Parece un buen hombre, si no es curioso, ayúdale a encontrar su camino hacia el Yucatán"
	defb 0bbh,096h,09ch,09ah,0c5h,0dfh,0ddh,0afh,09eh,08dh,09ah,09ch,09ah,0dfh,08ah,091h	; 1f0a
	defb 0dfh,09dh,08ah,09ah,091h,0dfh,097h,090h,092h,09dh,08dh,09ah,0d3h,0dfh,08ch,096h	; 1f1a
	defb 0dfh,091h,090h,0dfh,09ah,08ch,0dfh,09ch,08ah,08dh,096h,090h,08ch,090h,0d3h,0dfh	; 1f2a
	defb 09eh,086h,0e6h,09bh,09eh,093h,09ah,0dfh,09eh,0dfh,09ah,091h,09ch,090h,091h,08bh	; 1f3a
	defb 08dh,09eh,08dh,0dfh,08ch,08ah,0dfh,09ch,09eh,092h,096h,091h,090h,0dfh,097h,09eh	; 1f4a
	defb 09ch,096h,09eh,0dfh,09ah,093h,0dfh,0a6h,08ah,09ch,09eh,08bh,0eah,091h,0ddh,0f5h	; 1f5a
; sistema 233: Está hecha de bastidor de madera y finos barrotes de alambre.
	defb 0bah,08ch,08bh,0eah,0dfh,097h,09ah,09ch,097h,09eh,0dfh,09bh,09ah,0dfh,09dh,09eh	; 1f6a
	defb 08ch,08bh,096h,09bh,090h,08dh,0dfh,09bh,09ah,0dfh,092h,09eh,09bh,09ah,08dh,09eh	; 1f7a
	defb 0dfh,086h,0dfh,099h,096h,091h,090h,08ch,0dfh,09dh,09eh,08dh,08dh,090h,08bh,09ah	; 1f8a
	defb 08ch,0dfh,09bh,09ah,0dfh,09eh,093h,09eh,092h,09dh,08dh,09ah,0d1h,0f5h	; 1f9a
; sistema 234: Es de madera y está muy sucio.
	defb 0bah,08ch,0dfh,09bh,09ah,0dfh,092h,09eh,09bh,09ah,08dh,09eh,0dfh,086h,0dfh,09ah	; 1fa8
	defb 08ch,08bh,0eah,0dfh,092h,08ah,086h,0dfh,08ch,08ah,09ch,096h,090h,0d1h,0f5h	; 1fb8
; sistema 235: Es un precioso collar de la zona de Yaxchilan.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08fh,08dh,09ah,09ch,096h,090h,08ch,090h,0dfh,09ch	; 1fc7
	defb 090h,093h,093h,09eh,08dh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,085h,090h,091h,09eh	; 1fd7
	defb 0dfh,09bh,09ah,0dfh,0a6h,09eh,087h,09ch,097h,096h,093h,09eh,091h,0d1h,0f5h	; 1fe7
; sistema 236: Es un bello collar de la zona de Uxmal.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09dh,09ah,093h,093h,090h,0dfh,09ch,090h,093h,093h	; 1ff6
	defb 09eh,08dh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,085h,090h,091h,09eh,0dfh,09bh,09ah	; 2006
	defb 0dfh,0aah,087h,092h,09eh,093h,0d1h,0f5h	; 2016
; sistema 237: Es un magnífico collar de la zona de Bonampak.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,092h,09eh,098h,091h,0e8h,099h,096h,09ch,090h,0dfh	; 201e
	defb 09ch,090h,093h,093h,09eh,08dh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,085h,090h,091h	; 202e
	defb 09eh,0dfh,09bh,09ah,0dfh,0bdh,090h,091h,09eh,092h,08fh,09eh,094h,0d1h,0f5h	; 203e
; sistema 238: Es un interesantísimo collar de la zona de Palenque.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,096h,091h,08bh,09ah,08dh,09ah,08ch,09eh,091h,08bh	; 204d
	defb 0e8h,08ch,096h,092h,090h,0dfh,09ch,090h,093h,093h,09eh,08dh,0dfh,09bh,09ah,0dfh	; 205d
	defb 093h,09eh,0dfh,085h,090h,091h,09eh,0dfh,09bh,09ah,0dfh,0afh,09eh,093h,09ah,091h	; 206d
	defb 08eh,08ah,09ah,0d1h,0f5h	; 207d
; sistema 239: Es un raro collar de la zona de Uaxactun.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08dh,09eh,08dh,090h,0dfh,09ch,090h,093h,093h,09eh	; 2082
	defb 08dh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,085h,090h,091h,09eh,0dfh,09bh,09ah,0dfh	; 2092
	defb 0aah,09eh,087h,09eh,09ch,08bh,08ah,091h,0d1h,0f5h	; 20a2
; sistema 240: Es de piedra. Presenta una turbadora mezcla de los rasgos de La Diosa y los de Zyanya... pero en sus mejillas hay surcos de lágrimas.
	defb 0bah,08ch,0dfh,09bh,09ah,0dfh,08fh,096h,09ah,09bh,08dh,09eh,0d1h,0dfh,0afh,08dh	; 20ac
	defb 09ah,08ch,09ah,091h,08bh,09eh,0dfh,08ah,091h,09eh,0dfh,08bh,08ah,08dh,09dh,09eh	; 20bc
	defb 09bh,090h,08dh,09eh,0dfh,092h,09ah,085h,09ch,093h,09eh,0dfh,09bh,09ah,0dfh,093h	; 20cc
	defb 090h,08ch,0dfh,08dh,09eh,08ch,098h,090h,08ch,0dfh,09bh,09ah,0dfh,0b3h,09eh,0dfh	; 20dc
	defb 0bbh,096h,090h,08ch,09eh,0dfh,086h,0dfh,093h,090h,08ch,0dfh,09bh,09ah,0dfh,0a5h	; 20ec
	defb 086h,09eh,091h,086h,09eh,0d1h,0d1h,0d1h,0dfh,08fh,09ah,08dh,090h,0dfh,09ah,091h	; 20fc
	defb 0dfh,08ch,08ah,08ch,0dfh,092h,09ah,095h,096h,093h,093h,09eh,08ch,0dfh,097h,09eh	; 210c
	defb 086h,0dfh,08ch,08ah,08dh,09ch,090h,08ch,0dfh,09bh,09ah,0dfh,093h,0eah,098h,08dh	; 211c
	defb 096h,092h,09eh,08ch,0d1h,0f5h	; 212c
; sistema 241: Hecha con fibra de palma.
	defb 0b7h,09ah,09ch,097h,09eh,0dfh,09ch,090h,091h,0dfh,099h,096h,09dh,08dh,09eh,0dfh	; 2132
	defb 09bh,09ah,0dfh,08fh,09eh,093h,092h,09eh,0d1h,0f5h	; 2142
; sistema 242: Es redondo y hace tilín.
	defb 0bah,08ch,0dfh,08dh,09ah,09bh,090h,091h,09bh,090h,0dfh,086h,0dfh,097h,09eh,09ch	; 214c
	defb 09ah,0dfh,08bh,096h,093h,0e8h,091h,0d1h,0f5h	; 215c
; sistema 243: 
	defb 0f5h	; 2165
; sistema 244: Es una pesada barra de hierro.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,08fh,09ah,08ch,09eh,09bh,09eh,0dfh,09dh,09eh	; 2166
	defb 08dh,08dh,09eh,0dfh,09bh,09ah,0dfh,097h,096h,09ah,08dh,08dh,090h,0d1h,0f5h	; 2176
; sistema 245: Es una bellísima figurilla de verde jade, debe valer una fortuna.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,09dh,09ah,093h,093h,0e8h,08ch,096h,092h,09eh	; 2185
	defb 0dfh,099h,096h,098h,08ah,08dh,096h,093h,093h,09eh,0dfh,09bh,09ah,0dfh,089h,09ah	; 2195
	defb 08dh,09bh,09ah,0dfh,095h,09eh,09bh,09ah,0d3h,0dfh,09bh,09ah,09dh,09ah,0dfh,089h	; 21a5
	defb 09eh,093h,09ah,08dh,0dfh,08ah,091h,09eh,0dfh,099h,090h,08dh,08bh,08ah,091h,09eh	; 21b5
	defb 0d1h,0f5h	; 21c5
; sistema 246: Una serpiente bastante aplastada.
	defb 0aah,091h,09eh,0dfh,08ch,09ah,08dh,08fh,096h,09ah,091h,08bh,09ah,0dfh,09dh,09eh	; 21c7
	defb 08ch,08bh,09eh,091h,08bh,09ah,0dfh,09eh,08fh,093h,09eh,08ch,08bh,09eh,09bh,09eh	; 21d7
	defb 0d1h,0f5h	; 21e7
; sistema 247: Dice: "El poseedor del presente documento es el afortunado dueño de la Yucatana".
	defb 0bbh,096h,09ch,09ah,0c5h,0dfh,0ddh,0bah,093h,0dfh,08fh,090h,08ch,09ah,09ah,09bh	; 21e9
	defb 090h,08dh,0dfh,09bh,09ah,093h,0dfh,08fh,08dh,09ah,08ch,09ah,091h,08bh,09ah,0dfh	; 21f9
	defb 09bh,090h,09ch,08ah,092h,09ah,091h,08bh,090h,0dfh,09ah,08ch,0dfh,09ah,093h,0dfh	; 2209
	defb 09eh,099h,090h,08dh,08bh,08ah,091h,09eh,09bh,090h,0dfh,09bh,08ah,09ah,0e5h,090h	; 2219
	defb 0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,0a6h,08ah,09ch,09eh,08bh,09eh,091h,09eh,0ddh	; 2229
	defb 0d1h,0f5h	; 2239
; sistema 248: Es el cuerpo de la pobre Zyanya asesinada por tí.
	defb 0bah,08ch,0dfh,09ah,093h,0dfh,09ch,08ah,09ah,08dh,08fh,090h,0dfh,09bh,09ah,0dfh	; 223b
	defb 093h,09eh,0dfh,08fh,090h,09dh,08dh,09ah,0dfh,0a5h,086h,09eh,091h,086h,09eh,0dfh	; 224b
	defb 09eh,08ch,09ah,08ch,096h,091h,09eh,09bh,09eh,0dfh,08fh,090h,08dh,0dfh,08bh,0e8h	; 225b
	defb 0d1h,0f5h	; 226b

; ===== LOS MENSAJES DEL SISTEMA: donde esta cada texto =====
DATA_mensajes_del_sistema:
; donde empieza cada uno
	defw 00cd6h,00cfbh,00d05h,00d06h,00d0dh,00d10h,00d17h,00d3ah	; 226d
	defw 00d45h,00d59h,00d61h,00d72h,00d81h,00d8bh,00dadh,00db6h	; 227d
	defw 00dbdh,00dbeh,00dc0h,00dceh,00e02h,00e2bh,00e2ch,00e2dh	; 228d
	defw 00e43h,00e59h,00e67h,00e7fh,00e9eh,00eb9h,00ec7h,00ec9h	; 229d
	defw 00ecbh,00ed2h,00ed6h,00ee2h,00f05h,00f0fh,00f1ch,00f2ah	; 22ad
	defw 00f34h,00f4ah,00f61h,00f98h,00fabh,00fb6h,00fc5h,00fc8h	; 22bd
	defw 00fcch,00fcfh,00fddh,00feeh,00ff1h,01008h,0100fh,01011h	; 22cd
	defw 01013h,01014h,0102eh,0102fh,01040h,01054h,01069h,0107fh	; 22dd
	defw 01080h,01081h,01083h,010c8h,010cah,010cdh,010d1h,010e6h	; 22ed
	defw 010edh,010f7h,01106h,0111eh,01128h,0112dh,01140h,0114ah	; 22fd
	defw 01156h,01157h,0118bh,0118ch,0118dh,0119fh,011a0h,011b5h	; 230d
	defw 011b9h,011c6h,011e3h,011e5h,011f2h,0122bh,01234h,01244h	; 231d
	defw 01250h,0126eh,0127ah,01286h,01287h,0128ah,0128eh,01290h	; 232d
	defw 01292h,012a0h,012b7h,012dch,013a1h,013b6h,013bfh,013ceh	; 233d
	defw 013eah,0146dh,01478h,01483h,01498h,014cdh,014edh,0150eh	; 234d
	defw 0151dh,01522h,01534h,0153dh,01544h,0154eh,0155ah,0156fh	; 235d
	defw 01580h,01599h,015a2h,015b0h,015d2h,015f9h,0164dh,01666h	; 236d
	defw 0166eh,01678h,0167bh,0167eh,01682h,01686h,01689h,0168ch	; 237d
	defw 01690h,01694h,016a0h,016afh,016bfh,016cch,016ddh,016f5h	; 238d
	defw 016f8h,016fdh,01703h,0170dh,01717h,0172dh,01747h,0174ah	; 239d
	defw 0174dh,01751h,01765h,0176bh,0176fh,01774h,0177ah,01782h	; 23ad
	defw 0178bh,01793h,0179ch,017a2h,017a8h,017afh,017b5h,017c0h	; 23bd
	defw 017cch,017cfh,017d2h,017d6h,017e8h,017f1h,017f2h,017fbh	; 23cd
	defw 017fch,017fdh,017feh,01806h,01807h,01813h,0181ch,0182fh	; 23dd
	defw 01837h,01843h,018b8h,018f9h,018fah,01959h,0195ah,0195bh	; 23ed
	defw 0195ch,0195dh,0195eh,019c3h,01a3eh,01aaah,01b38h,01b7bh	; 23fd
	defw 01ba7h,01ba8h,01ba9h,01beah,01c04h,01c05h,01c2dh,01c4ch	; 240d
	defw 01c76h,01ca9h,01d04h,01d42h,01d7ah,01d94h,01dbah,01dedh	; 241d
	defw 01deeh,01e25h,01e5eh,01e72h,01e8ah,01ea2h,01eb9h,01ed6h	; 242d
	defw 01f0ah,01f6ah,01fa8h,01fc7h,01ff6h,0201eh,0204dh,02082h	; 243d
	defw 020ach,02132h,0214ch,02165h,02166h,02185h,021c7h,021e9h	; 244d
	defw 0223bh	; 245d

; ===== LOS MENSAJES: los textos, con los bits al reves =====
DATA_mensajes_0:
; mensaje 0: Un impresionante gordo sonríe falsamente mientras te calibra con mirada astuta
	defb 0aah,091h,0dfh,096h,092h,08fh,08dh,09ah,08ch,096h,090h,091h,09eh,091h,08bh,09ah	; 245f
	defb 0dfh,098h,090h,08dh,09bh,090h,0dfh,08ch,090h,091h,08dh,0e8h,09ah,0dfh,099h,09eh	; 246f
	defb 093h,08ch,09eh,092h,09ah,091h,08bh,09ah,0dfh,092h,096h,09ah,091h,08bh,08dh,09eh	; 247f
	defb 08ch,0dfh,08bh,09ah,0dfh,09ch,09eh,093h,096h,09dh,08dh,09eh,0dfh,09ch,090h,091h	; 248f
	defb 0dfh,092h,096h,08dh,09eh,09bh,09eh,0dfh,09eh,08ch,08bh,08ah,08bh,09eh,0f5h	; 249f
; mensaje 1: Un vivaracho mono amaestrado se te acerca
	defb 0aah,091h,0dfh,089h,096h,089h,09eh,08dh,09eh,09ch,097h,090h,0dfh,092h,090h,091h	; 24ae
	defb 090h,0dfh,09eh,092h,09eh,09ah,08ch,08bh,08dh,09eh,09bh,090h,0dfh,08ch,09ah,0dfh	; 24be
	defb 08bh,09ah,0dfh,09eh,09ch,09ah,08dh,09ch,09eh,0f5h	; 24ce
; mensaje 2: Frente a su mesa de trabajo se encuentra ocupado un afable cozumelano
	defb 0b9h,08dh,09ah,091h,08bh,09ah,0dfh,09eh,0dfh,08ch,08ah,0dfh,092h,09ah,08ch,09eh	; 24d8
	defb 0dfh,09bh,09ah,0dfh,08bh,08dh,09eh,09dh,09eh,095h,090h,0dfh,08ch,09ah,0dfh,09ah	; 24e8
	defb 091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,0dfh,090h,09ch,08ah,08fh,09eh,09bh,090h	; 24f8
	defb 0dfh,08ah,091h,0dfh,09eh,099h,09eh,09dh,093h,09ah,0dfh,09ch,090h,085h,08ah,092h	; 2508
	defb 09ah,093h,09eh,091h,090h,0f5h	; 2518
; mensaje 3: Un borracho discute con un enjaulado loro. El cabreado borracho grita: "Cierra el pico Kuill"
	defb 0aah,091h,0dfh,09dh,090h,08dh,08dh,09eh,09ch,097h,090h,0dfh,09bh,096h,08ch,09ch	; 251e
	defb 08ah,08bh,09ah,0dfh,09ch,090h,091h,0dfh,08ah,091h,0dfh,09ah,091h,095h,09eh,08ah	; 252e
	defb 093h,09eh,09bh,090h,0dfh,093h,090h,08dh,090h,0d1h,0dfh,0bah,093h,0dfh,09ch,09eh	; 253e
	defb 09dh,08dh,09ah,09eh,09bh,090h,0dfh,09dh,090h,08dh,08dh,09eh,09ch,097h,090h,0dfh	; 254e
	defb 098h,08dh,096h,08bh,09eh,0c5h,0dfh,0ddh,0bch,096h,09ah,08dh,08dh,09eh,0dfh,09ah	; 255e
	defb 093h,0dfh,08fh,096h,09ch,090h,0dfh,0b4h,08ah,096h,093h,093h,0ddh,0f5h	; 256e
; mensaje 4: Vas a volver a la Zona I. Necesitas salvar tu posición. ¿Quieres grabarla
	defb 0a9h,09eh,08ch,0dfh,09eh,0dfh,089h,090h,093h,089h,09ah,08dh,0dfh,09eh,0dfh,093h	; 257c
	defb 09eh,0dfh,0a5h,090h,091h,09eh,0dfh,0b6h,0d1h,0dfh,0b1h,09ah,09ch,09ah,08ch,096h	; 258c
	defb 08bh,09eh,08ch,0dfh,08ch,09eh,093h,089h,09eh,08dh,0dfh,08bh,08ah,0dfh,08fh,090h	; 259c
	defb 08ch,096h,09ch,096h,0e7h,091h,0d1h,0dfh,0edh,0aeh,08ah,096h,09ah,08dh,09ah,08ch	; 25ac
	defb 0dfh,098h,08dh,09eh,09dh,09eh,08dh,093h,09eh,0f5h	; 25bc
; mensaje 5: ¿Quieres continuar
	defb 0edh,0aeh,08ah,096h,09ah,08dh,09ah,08ch,0dfh,09ch,090h,091h,08bh,096h,091h,08ah	; 25c6
	defb 09eh,08dh,0f5h	; 25d6
; mensaje 6: ¡Estás intentando mezclar las partes! / Has cargado una posición de la zona I
	defb 0eeh,0bah,08ch,08bh,0eah,08ch,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,091h,09bh	; 25d9
	defb 090h,0dfh,092h,09ah,085h,09ch,093h,09eh,08dh,0dfh,093h,09eh,08ch,0dfh,08fh,09eh	; 25e9
	defb 08dh,08bh,09ah,08ch,0deh,0f2h,0b7h,09eh,08ch,0dfh,09ch,09eh,08dh,098h,09eh,09bh	; 25f9
	defb 090h,0dfh,08ah,091h,09eh,0dfh,08fh,090h,08ch,096h,09ch,096h,0e7h,091h,0dfh,09bh	; 2609
	defb 09ah,0dfh,093h,09eh,0dfh,085h,090h,091h,09eh,0dfh,0b6h,0f5h	; 2619
; mensaje 7: Sientes algo que se arrastra por encima de tus descalzos pies. Miras hacia el suelo en el momento en que un escorpión te clava su aguijón y
; escapa entre la maleza.
	defb 0ach,096h,09ah,091h,08bh,09ah,08ch,0dfh,09eh,093h,098h,090h,0dfh,08eh,08ah,09ah	; 2625
	defb 0dfh,08ch,09ah,0dfh,09eh,08dh,08dh,09eh,08ch,08bh,08dh,09eh,0dfh,08fh,090h,08dh	; 2635
	defb 0dfh,09ah,091h,09ch,096h,092h,09eh,0dfh,09bh,09ah,0dfh,08bh,08ah,08ch,0dfh,09bh	; 2645
	defb 09ah,08ch,09ch,09eh,093h,085h,090h,08ch,0dfh,08fh,096h,09ah,08ch,0d1h,0dfh,0b2h	; 2655
	defb 096h,08dh,09eh,08ch,0dfh,097h,09eh,09ch,096h,09eh,0dfh,09ah,093h,0dfh,08ch,08ah	; 2665
	defb 09ah,093h,090h,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,092h,090h,092h,09ah,091h,08bh	; 2675
	defb 090h,0dfh,09ah,091h,0dfh,08eh,08ah,09ah,0dfh,08ah,091h,0dfh,09ah,08ch,09ch,090h	; 2685
	defb 08dh,08fh,096h,0e7h,091h,0dfh,08bh,09ah,0dfh,09ch,093h,09eh,089h,09eh,0dfh,08ch	; 2695
	defb 08ah,0dfh,09eh,098h,08ah,096h,095h,0e7h,091h,0dfh,086h,0dfh,09ah,08ch,09ch,09eh	; 26a5
	defb 08fh,09eh,0dfh,09ah,091h,08bh,08dh,09ah,0dfh,093h,09eh,0dfh,092h,09eh,093h,09ah	; 26b5
	defb 085h,09eh,0d1h,0f5h	; 26c5
; mensaje 8: Las pesadas botas dificultan tu avance por el pantanoso légamo.
	defb 0b3h,09eh,08ch,0dfh,08fh,09ah,08ch,09eh,09bh,09eh,08ch,0dfh,09dh,090h,08bh,09eh	; 26c9
	defb 08ch,0dfh,09bh,096h,099h,096h,09ch,08ah,093h,08bh,09eh,091h,0dfh,08bh,08ah,0dfh	; 26d9
	defb 09eh,089h,09eh,091h,09ch,09ah,0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,08fh,09eh	; 26e9
	defb 091h,08bh,09eh,091h,090h,08ch,090h,0dfh,093h,0e9h,098h,09eh,092h,090h,0d1h,0f5h	; 26f9
; mensaje 9: Lo intentas, pero el recinto vibra con una misterioso campo de fuerza fuerza que impide tu acceso. Una voz te susurra: "Di las palabras".
	defb 0b3h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08ch,0d3h,0dfh,08fh,09ah,08dh	; 2709
	defb 090h,0dfh,09ah,093h,0dfh,08dh,09ah,09ch,096h,091h,08bh,090h,0dfh,089h,096h,09dh	; 2719
	defb 08dh,09eh,0dfh,09ch,090h,091h,0dfh,08ah,091h,09eh,0dfh,092h,096h,08ch,08bh,09ah	; 2729
	defb 08dh,096h,090h,08ch,090h,0dfh,09ch,09eh,092h,08fh,090h,0dfh,09bh,09ah,0dfh,099h	; 2739
	defb 08ah,09ah,08dh,085h,09eh,0dfh,099h,08ah,09ah,08dh,085h,09eh,0dfh,08eh,08ah,09ah	; 2749
	defb 0dfh,096h,092h,08fh,096h,09bh,09ah,0dfh,08bh,08ah,0dfh,09eh,09ch,09ch,09ah,08ch	; 2759
	defb 090h,0d1h,0dfh,0aah,091h,09eh,0dfh,089h,090h,085h,0dfh,08bh,09ah,0dfh,08ch,08ah	; 2769
	defb 08ch,08ah,08dh,08dh,09eh,0c5h,0dfh,0ddh,0bbh,096h,0dfh,093h,09eh,08ch,0dfh,08fh	; 2779
	defb 09eh,093h,09eh,09dh,08dh,09eh,08ch,0ddh,0d1h,0f5h	; 2789
; mensaje 10: No estás jugando Alí Babá.
	defb 0b1h,090h,0dfh,09ah,08ch,08bh,0eah,08ch,0dfh,095h,08ah,098h,09eh,091h,09bh,090h	; 2793
	defb 0dfh,0beh,093h,0e8h,0dfh,0bdh,09eh,09dh,0eah,0d1h,0f5h	; 27a3
; mensaje 11: El campo chisporrotea, luego con un último parpadeo, desaparece.
	defb 0bah,093h,0dfh,09ch,09eh,092h,08fh,090h,0dfh,09ch,097h,096h,08ch,08fh,090h,08dh	; 27ae
	defb 08dh,090h,08bh,09ah,09eh,0d3h,0dfh,093h,08ah,09ah,098h,090h,0dfh,09ch,090h,091h	; 27be
	defb 0dfh,08ah,091h,0dfh,0e6h,093h,08bh,096h,092h,090h,0dfh,08fh,09eh,08dh,08fh,09eh	; 27ce
	defb 09bh,09ah,090h,0d3h,0dfh,09bh,09ah,08ch,09eh,08fh,09eh,08dh,09ah,09ch,09ah,0d1h	; 27de
	defb 0f5h	; 27ee
; mensaje 12: La atmósfera se agita desenfocando tu visión. Con un suave silbido, el campo de fuerza se crea otra vez.
	defb 0b3h,09eh,0dfh,09eh,08bh,092h,0e7h,08ch,099h,09ah,08dh,09eh,0dfh,08ch,09ah,0dfh	; 27ef
	defb 09eh,098h,096h,08bh,09eh,0dfh,09bh,09ah,08ch,09ah,091h,099h,090h,09ch,09eh,091h	; 27ff
	defb 09bh,090h,0dfh,08bh,08ah,0dfh,089h,096h,08ch,096h,0e7h,091h,0d1h,0dfh,0bch,090h	; 280f
	defb 091h,0dfh,08ah,091h,0dfh,08ch,08ah,09eh,089h,09ah,0dfh,08ch,096h,093h,09dh,096h	; 281f
	defb 09bh,090h,0d3h,0dfh,09ah,093h,0dfh,09ch,09eh,092h,08fh,090h,0dfh,09bh,09ah,0dfh	; 282f
	defb 099h,08ah,09ah,08dh,085h,09eh,0dfh,08ch,09ah,0dfh,09ch,08dh,09ah,09eh,0dfh,090h	; 283f
	defb 08bh,08dh,09eh,0dfh,089h,09ah,085h,0d1h,0f5h	; 284f
; mensaje 13: Andar a oscuras es peligrosísimo.
	defb 0beh,091h,09bh,09eh,08dh,0dfh,09eh,0dfh,090h,08ch,09ch,08ah,08dh,09eh,08ch,0dfh	; 2858
	defb 09ah,08ch,0dfh,08fh,09ah,093h,096h,098h,08dh,090h,08ch,0e8h,08ch,096h,092h,090h	; 2868
	defb 0d1h,0f5h	; 2878
; mensaje 14: El altar central está hecho de alabastro.
	defb 0bah,093h,0dfh,09eh,093h,08bh,09eh,08dh,0dfh,09ch,09ah,091h,08bh,08dh,09eh,093h	; 287a
	defb 0dfh,09ah,08ch,08bh,0eah,0dfh,097h,09ah,09ch,097h,090h,0dfh,09bh,09ah,0dfh,09eh	; 288a
	defb 093h,09eh,09dh,09eh,08ch,08bh,08dh,090h,0d1h,0f5h	; 289a
; mensaje 15: Un brillante musgo lo cubre.
	defb 0dfh,0aah,091h,0dfh,09dh,08dh,096h,093h,093h,09eh,091h,08bh,09ah,0dfh,092h,08ah	; 28a4
	defb 08ch,098h,090h,0dfh,093h,090h,0dfh,09ch,08ah,09dh,08dh,09ah,0d1h,0f5h	; 28b4
; mensaje 16: Es muy suave y palpita despidiendo un fosforescente resplandor verdoso.
	defb 0bah,08ch,0dfh,092h,08ah,086h,0dfh,08ch,08ah,09eh,089h,09ah,0dfh,086h,0dfh,08fh	; 28c2
	defb 09eh,093h,08fh,096h,08bh,09eh,0dfh,09bh,09ah,08ch,08fh,096h,09bh,096h,09ah,091h	; 28d2
	defb 09bh,090h,0dfh,08ah,091h,0dfh,099h,090h,08ch,099h,090h,08dh,09ah,08ch,09ch,09ah	; 28e2
	defb 091h,08bh,09ah,0dfh,08dh,09ah,08ch,08fh,093h,09eh,091h,09bh,090h,08dh,0dfh,089h	; 28f2
	defb 09ah,08dh,09bh,090h,08ch,090h,0d1h,0f5h	; 2902
; mensaje 17: Tocas el musgo y un rayo doloroso te paraliza las manos.
	defb 0abh,090h,09ch,09eh,08ch,0dfh,09ah,093h,0dfh,092h,08ah,08ch,098h,090h,0dfh,086h	; 290a
	defb 0dfh,08ah,091h,0dfh,08dh,09eh,086h,090h,0dfh,09bh,090h,093h,090h,08dh,090h,08ch	; 291a
	defb 090h,0dfh,08bh,09ah,0dfh,08fh,09eh,08dh,09eh,093h,096h,085h,09eh,0dfh,093h,09eh	; 292a
	defb 08ch,0dfh,092h,09eh,091h,090h,08ch,0d1h,0f5h	; 293a
; mensaje 18: Mueves los cascotes que servían de guarida a venenosas serpientes.
	defb 0b2h,08ah,09ah,089h,09ah,08ch,0dfh,093h,090h,08ch,0dfh,09ch,09eh,08ch,09ch,090h	; 2943
	defb 08bh,09ah,08ch,0dfh,08eh,08ah,09ah,0dfh,08ch,09ah,08dh,089h,0e8h,09eh,091h,0dfh	; 2953
	defb 09bh,09ah,0dfh,098h,08ah,09eh,08dh,096h,09bh,09eh,0dfh,09eh,0dfh,089h,09ah,091h	; 2963
	defb 09ah,091h,090h,08ch,09eh,08ch,0dfh,08ch,09ah,08dh,08fh,096h,09ah,091h,08bh,09ah	; 2973
	defb 08ch,0d1h,0f5h	; 2983
; mensaje 19: Una cabreada víbora te mira fijamente, rítmicas ondas espasmódicas recorren su listado cuerpo y su lengua se agita nerviosamente.
	defb 0aah,091h,09eh,0dfh,09ch,09eh,09dh,08dh,09ah,09eh,09bh,09eh,0dfh,089h,0e8h,09dh	; 2986
	defb 090h,08dh,09eh,0dfh,08bh,09ah,0dfh,092h,096h,08dh,09eh,0dfh,099h,096h,095h,09eh	; 2996
	defb 092h,09ah,091h,08bh,09ah,0d3h,0dfh,08dh,0e8h,08bh,092h,096h,09ch,09eh,08ch,0dfh	; 29a6
	defb 090h,091h,09bh,09eh,08ch,0dfh,09ah,08ch,08fh,09eh,08ch,092h,0e7h,09bh,096h,09ch	; 29b6
	defb 09eh,08ch,0dfh,08dh,09ah,09ch,090h,08dh,08dh,09ah,091h,0dfh,08ch,08ah,0dfh,093h	; 29c6
	defb 096h,08ch,08bh,09eh,09bh,090h,0dfh,09ch,08ah,09ah,08dh,08fh,090h,0dfh,086h,0dfh	; 29d6
	defb 08ch,08ah,0dfh,093h,09ah,091h,098h,08ah,09eh,0dfh,08ch,09ah,0dfh,09eh,098h,096h	; 29e6
	defb 08bh,09eh,0dfh,091h,09ah,08dh,089h,096h,090h,08ch,09eh,092h,09ah,091h,08bh,09ah	; 29f6
	defb 0d1h,0f5h	; 2a06
; mensaje 20: Veloz, la serpiente te clava sus colmillos. Luego desaparece entre los escombros.
	defb 0a9h,09ah,093h,090h,085h,0d3h,0dfh,093h,09eh,0dfh,08ch,09ah,08dh,08fh,096h,09ah	; 2a08
	defb 091h,08bh,09ah,0dfh,08bh,09ah,0dfh,09ch,093h,09eh,089h,09eh,0dfh,08ch,08ah,08ch	; 2a18
	defb 0dfh,09ch,090h,093h,092h,096h,093h,093h,090h,08ch,0d1h,0dfh,0b3h,08ah,09ah,098h	; 2a28
	defb 090h,0dfh,09bh,09ah,08ch,09eh,08fh,09eh,08dh,09ah,09ch,09ah,0dfh,09ah,091h,08bh	; 2a38
	defb 08dh,09ah,0dfh,093h,090h,08ch,0dfh,09ah,08ch,09ch,090h,092h,09dh,08dh,090h,08ch	; 2a48
	defb 0d1h,0f5h	; 2a58
; mensaje 21: Con tus pesadas botas aplastas la serpiente.
	defb 0bch,090h,091h,0dfh,08bh,08ah,08ch,0dfh,08fh,09ah,08ch,09eh,09bh,09eh,08ch,0dfh	; 2a5a
	defb 09dh,090h,08bh,09eh,08ch,0dfh,09eh,08fh,093h,09eh,08ch,08bh,09eh,08ch,0dfh,093h	; 2a6a
	defb 09eh,0dfh,08ch,09ah,08dh,08fh,096h,09ah,091h,08bh,09ah,0d1h,0f5h	; 2a7a
; mensaje 22: Son un montón de escombros de piedra que han caido de la decoración.
	defb 0ach,090h,091h,0dfh,08ah,091h,0dfh,092h,090h,091h,08bh,0e7h,091h,0dfh,09bh,09ah	; 2a87
	defb 0dfh,09ah,08ch,09ch,090h,092h,09dh,08dh,090h,08ch,0dfh,09bh,09ah,0dfh,08fh,096h	; 2a97
	defb 09ah,09bh,08dh,09eh,0dfh,08eh,08ah,09ah,0dfh,097h,09eh,091h,0dfh,09ch,09eh,096h	; 2aa7
	defb 09bh,090h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09bh,09ah,09ch,090h,08dh,09eh,09ch	; 2ab7
	defb 096h,0e7h,091h,0d1h,0f5h	; 2ac7
; mensaje 23: La propia humedad del musgo impide que el fuego prospere.
	defb 0b3h,09eh,0dfh,08fh,08dh,090h,08fh,096h,09eh,0dfh,097h,08ah,092h,09ah,09bh,09eh	; 2acc
	defb 09bh,0dfh,09bh,09ah,093h,0dfh,092h,08ah,08ch,098h,090h,0dfh,096h,092h,08fh,096h	; 2adc
	defb 09bh,09ah,0dfh,08eh,08ah,09ah,0dfh,09ah,093h,0dfh,099h,08ah,09ah,098h,090h,0dfh	; 2aec
	defb 08fh,08dh,090h,08ch,08fh,09ah,08dh,09ah,0d1h,0f5h	; 2afc
; mensaje 24: El musgo se quema emitiendo verdosos vapores de terrible olor.
	defb 0bah,093h,0dfh,092h,08ah,08ch,098h,090h,0dfh,08ch,09ah,0dfh,08eh,08ah,09ah,092h	; 2b06
	defb 09eh,0dfh,09ah,092h,096h,08bh,096h,09ah,091h,09bh,090h,0dfh,089h,09ah,08dh,09bh	; 2b16
	defb 090h,08ch,090h,08ch,0dfh,089h,09eh,08fh,090h,08dh,09ah,08ch,0dfh,09bh,09ah,0dfh	; 2b26
	defb 08bh,09ah,08dh,08dh,096h,09dh,093h,09ah,0dfh,090h,093h,090h,08dh,0d1h,0f5h	; 2b36
; mensaje 25: ¿A mordiscos o qué?
	defb 0edh,0beh,0dfh,092h,090h,08dh,09bh,096h,08ch,09ch,090h,08ch,0dfh,090h,0dfh,08eh	; 2b45
	defb 08ah,0e9h,0c0h,0f5h	; 2b55
; mensaje 26: la serpiente, matándola.
	defb 093h,09eh,0dfh,08ch,09ah,08dh,08fh,096h,09ah,091h,08bh,09ah,0d3h,0dfh,092h,09eh	; 2b59
	defb 08bh,0eah,091h,09bh,090h,093h,09eh,0d1h,0f5h	; 2b69
; mensaje 27: Se trata de una temible Aventureromordis Tropical.
	defb 0ach,09ah,0dfh,08bh,08dh,09eh,08bh,09eh,0dfh,09bh,09ah,0dfh,08ah,091h,09eh,0dfh	; 2b72
	defb 08bh,09ah,092h,096h,09dh,093h,09ah,0dfh,0beh,089h,09ah,091h,08bh,08ah,08dh,09ah	; 2b82
	defb 08dh,090h,092h,090h,08dh,09bh,096h,08ch,0dfh,0abh,08dh,090h,08fh,096h,09ch,09eh	; 2b92
	defb 093h,0d1h,0f5h	; 2ba2
; mensaje 28: el musgo.
	defb 09ah,093h,0dfh,092h,08ah,08ch,098h,090h,0d1h,0f5h	; 2ba5
; mensaje 29: En el centro del altar hay una piedra que sobresale un poco.
	defb 0dfh,0bah,091h,0dfh,09ah,093h,0dfh,09ch,09ah,091h,08bh,08dh,090h,0dfh,09bh,09ah	; 2baf
	defb 093h,0dfh,09eh,093h,08bh,09eh,08dh,0dfh,097h,09eh,086h,0dfh,08ah,091h,09eh,0dfh	; 2bbf
	defb 08fh,096h,09ah,09bh,08dh,09eh,0dfh,08eh,08ah,09ah,0dfh,08ch,090h,09dh,08dh,09ah	; 2bcf
	defb 08ch,09eh,093h,09ah,0dfh,08ah,091h,0dfh,08fh,090h,09ch,090h,0d1h,0f5h	; 2bdf
; mensaje 30: Algo te muerde en el oscuridad.
	defb 0beh,093h,098h,090h,0dfh,08bh,09ah,0dfh,092h,08ah,09ah,08dh,09bh,09ah,0dfh,09ah	; 2bed
	defb 091h,0dfh,09ah,093h,0dfh,090h,08ch,09ch,08ah,08dh,096h,09bh,09eh,09bh,0d1h,0f5h	; 2bfd
; mensaje 31: Son los restos de un antiguo templete maya. Sólo queda el armazón de grandes bloques de rocas.
	defb 0ach,090h,091h,0dfh,093h,090h,08ch,0dfh,08dh,09ah,08ch,08bh,090h,08ch,0dfh,09bh	; 2c0d
	defb 09ah,0dfh,08ah,091h,0dfh,09eh,091h,08bh,096h,098h,08ah,090h,0dfh,08bh,09ah,092h	; 2c1d
	defb 08fh,093h,09ah,08bh,09ah,0dfh,092h,09eh,086h,09eh,0d1h,0dfh,0ach,0e7h,093h,090h	; 2c2d
	defb 0dfh,08eh,08ah,09ah,09bh,09eh,0dfh,09ah,093h,0dfh,09eh,08dh,092h,09eh,085h,0e7h	; 2c3d
	defb 091h,0dfh,09bh,09ah,0dfh,098h,08dh,09eh,091h,09bh,09ah,08ch,0dfh,09dh,093h,090h	; 2c4d
	defb 08eh,08ah,09ah,08ch,0dfh,09bh,09ah,0dfh,08dh,090h,09ch,09eh,08ch,0d1h,0f5h	; 2c5d
; mensaje 32: Brilla con un dorado resplandor.
	defb 0bdh,08dh,096h,093h,093h,09eh,0dfh,09ch,090h,091h,0dfh,08ah,091h,0dfh,09bh,090h	; 2c6c
	defb 08dh,09eh,09bh,090h,0dfh,08dh,09ah,08ch,08fh,093h,09eh,091h,09bh,090h,08dh,0d1h	; 2c7c
	defb 0f5h	; 2c8c
; mensaje 33: Empujas la piedra. Oyes el ruido de pesados mecanismos actuando en otra parte del templo.
	defb 0bah,092h,08fh,08ah,095h,09eh,08ch,0dfh,093h,09eh,0dfh,08fh,096h,09ah,09bh,08dh	; 2c8d
	defb 09eh,0d1h,0dfh,0b0h,086h,09ah,08ch,0dfh,09ah,093h,0dfh,08dh,08ah,096h,09bh,090h	; 2c9d
	defb 0dfh,09bh,09ah,0dfh,08fh,09ah,08ch,09eh,09bh,090h,08ch,0dfh,092h,09ah,09ch,09eh	; 2cad
	defb 091h,096h,08ch,092h,090h,08ch,0dfh,09eh,09ch,08bh,08ah,09eh,091h,09bh,090h,0dfh	; 2cbd
	defb 09ah,091h,0dfh,090h,08bh,08dh,09eh,0dfh,08fh,09eh,08dh,08bh,09ah,0dfh,09bh,09ah	; 2ccd
	defb 093h,0dfh,08bh,09ah,092h,08fh,093h,090h,0d1h,0f5h	; 2cdd
; mensaje 34: Es una tumba maya. Está recubierta por una gran losa.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,08bh,08ah,092h,09dh,09eh,0dfh,092h,09eh,086h	; 2ce7
	defb 09eh,0d1h,0dfh,0bah,08ch,08bh,0eah,0dfh,08dh,09ah,09ch,08ah,09dh,096h,09ah,08dh	; 2cf7
	defb 08bh,09eh,0dfh,08fh,090h,08dh,0dfh,08ah,091h,09eh,0dfh,098h,08dh,09eh,091h,0dfh	; 2d07
	defb 093h,090h,08ch,09eh,0d1h,0f5h	; 2d17
; mensaje 35: Está decorada con raras inscripciones.
	defb 0bah,08ch,08bh,0eah,0dfh,09bh,09ah,09ch,090h,08dh,09eh,09bh,09eh,0dfh,09ch,090h	; 2d1d
	defb 091h,0dfh,08dh,09eh,08dh,09eh,08ch,0dfh,096h,091h,08ch,09ch,08dh,096h,08fh,09ch	; 2d2d
	defb 096h,090h,091h,09ah,08ch,0d1h,0f5h	; 2d3d
; mensaje 36: Con tus conocimientos del maya traduces la inscripción. Dice "El altar es el medio para alcanzar a IX CHELL".
	defb 0bch,090h,091h,0dfh,08bh,08ah,08ch,0dfh,09ch,090h,091h,090h,09ch,096h,092h,096h	; 2d44
	defb 09ah,091h,08bh,090h,08ch,0dfh,09bh,09ah,093h,0dfh,092h,09eh,086h,09eh,0dfh,08bh	; 2d54
	defb 08dh,09eh,09bh,08ah,09ch,09ah,08ch,0dfh,093h,09eh,0dfh,096h,091h,08ch,09ch,08dh	; 2d64
	defb 096h,08fh,09ch,096h,0e7h,091h,0d1h,0dfh,0bbh,096h,09ch,09ah,0dfh,0ddh,0bah,093h	; 2d74
	defb 0dfh,09eh,093h,08bh,09eh,08dh,0dfh,09ah,08ch,0dfh,09ah,093h,0dfh,092h,09ah,09bh	; 2d84
	defb 096h,090h,0dfh,08fh,09eh,08dh,09eh,0dfh,09eh,093h,09ch,09eh,091h,085h,09eh,08dh	; 2d94
	defb 0dfh,09eh,0dfh,0b6h,0a7h,0dfh,0bch,0b7h,0bah,0b3h,0b3h,0ddh,0d1h,0f5h	; 2da4
; mensaje 37: Levantas la losa con _, se cae y se rompe en mil pedazos. La tumba está abierta.
	defb 0b3h,09ah,089h,09eh,091h,08bh,09eh,08ch,0dfh,093h,09eh,0dfh,093h,090h,08ch,09eh	; 2db2
	defb 0dfh,09ch,090h,091h,0dfh,0a0h,0d3h,0dfh,08ch,09ah,0dfh,09ch,09eh,09ah,0dfh,086h	; 2dc2
	defb 0dfh,08ch,09ah,0dfh,08dh,090h,092h,08fh,09ah,0dfh,09ah,091h,0dfh,092h,096h,093h	; 2dd2
	defb 0dfh,08fh,09ah,09bh,09eh,085h,090h,08ch,0d1h,0dfh,0b3h,09eh,0dfh,08bh,08ah,092h	; 2de2
	defb 09dh,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,09dh,096h,09ah,08dh,08bh,09eh,0d1h	; 2df2
	defb 0f5h	; 2e02
; mensaje 38: Lo intentas pero, aunque buen conocedor del maya, no eres capaz de armar el rompecabezas de pequeños fragmentos de losa.
	defb 0b3h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,08fh,09ah,08dh,090h	; 2e03
	defb 0d3h,0dfh,09eh,08ah,091h,08eh,08ah,09ah,0dfh,09dh,08ah,09ah,091h,0dfh,09ch,090h	; 2e13
	defb 091h,090h,09ch,09ah,09bh,090h,08dh,0dfh,09bh,09ah,093h,0dfh,092h,09eh,086h,09eh	; 2e23
	defb 0d3h,0dfh,091h,090h,0dfh,09ah,08dh,09ah,08ch,0dfh,09ch,09eh,08fh,09eh,085h,0dfh	; 2e33
	defb 09bh,09ah,0dfh,09eh,08dh,092h,09eh,08dh,0dfh,09ah,093h,0dfh,08dh,090h,092h,08fh	; 2e43
	defb 09ah,09ch,09eh,09dh,09ah,085h,09eh,08ch,0dfh,09bh,09ah,0dfh,08fh,09ah,08eh,08ah	; 2e53
	defb 09ah,0e5h,090h,08ch,0dfh,099h,08dh,09eh,098h,092h,09ah,091h,08bh,090h,08ch,0dfh	; 2e63
	defb 09bh,09ah,0dfh,093h,090h,08ch,09eh,0d1h,0f5h	; 2e73
; mensaje 39: Es una falsa tumba, quizá ocupada en el pasado, pero vacía ahora.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,099h,09eh,093h,08ch,09eh,0dfh,08bh,08ah,092h	; 2e7c
	defb 09dh,09eh,0d3h,0dfh,08eh,08ah,096h,085h,0eah,0dfh,090h,09ch,08ah,08fh,09eh,09bh	; 2e8c
	defb 09eh,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,08fh,09eh,08ch,09eh,09bh,090h,0d3h,0dfh	; 2e9c
	defb 08fh,09ah,08dh,090h,0dfh,089h,09eh,09ch,0e8h,09eh,0dfh,09eh,097h,090h,08dh,09eh	; 2eac
	defb 0d1h,0f5h	; 2ebc
; mensaje 40: Ves el inicio de una pasaje descendente que se pierde en la oscuridad, a un lado, encajando perfectamente con la pared, hay una loseta.
	defb 0a9h,09ah,08ch,0dfh,09ah,093h,0dfh,096h,091h,096h,09ch,096h,090h,0dfh,09bh,09ah	; 2ebe
	defb 0dfh,08ah,091h,09eh,0dfh,08fh,09eh,08ch,09eh,095h,09ah,0dfh,09bh,09ah,08ch,09ch	; 2ece
	defb 09ah,091h,09bh,09ah,091h,08bh,09ah,0dfh,08eh,08ah,09ah,0dfh,08ch,09ah,0dfh,08fh	; 2ede
	defb 096h,09ah,08dh,09bh,09ah,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,090h,08ch,09ch,08ah	; 2eee
	defb 08dh,096h,09bh,09eh,09bh,0d3h,0dfh,09eh,0dfh,08ah,091h,0dfh,093h,09eh,09bh,090h	; 2efe
	defb 0d3h,0dfh,09ah,091h,09ch,09eh,095h,09eh,091h,09bh,090h,0dfh,08fh,09ah,08dh,099h	; 2f0e
	defb 09ah,09ch,08bh,09eh,092h,09ah,091h,08bh,09ah,0dfh,09ch,090h,091h,0dfh,093h,09eh	; 2f1e
	defb 0dfh,08fh,09eh,08dh,09ah,09bh,0d3h,0dfh,097h,09eh,086h,0dfh,08ah,091h,09eh,0dfh	; 2f2e
	defb 093h,090h,08ch,09ah,08bh,09eh,0d1h,0f5h	; 2f3e
; mensaje 41: Es muy pesada, no puedes levantarla.
	defb 0bah,08ch,0dfh,092h,08ah,086h,0dfh,08fh,09ah,08ch,09eh,09bh,09eh,0d3h,0dfh,091h	; 2f46
	defb 090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,093h,09ah,089h,09eh,091h,08bh,09eh	; 2f56
	defb 08dh,093h,09eh,0d1h,0f5h	; 2f66
; mensaje 42: Tengo miedo
	defb 0abh,09ah,091h,098h,090h,0dfh,092h,096h,09ah,09bh,090h,0f5h	; 2f6b
; mensaje 43: , si vas a bajar, ¡prefiero quedarme aquí arriba!
	defb 0d3h,0dfh,08ch,096h,0dfh,089h,09eh,08ch,0dfh,09eh,0dfh,09dh,09eh,095h,09eh,08dh	; 2f77
	defb 0d3h,0dfh,0eeh,08fh,08dh,09ah,099h,096h,09ah,08dh,090h,0dfh,08eh,08ah,09ah,09bh	; 2f87
	defb 09eh,08dh,092h,09ah,0dfh,09eh,08eh,08ah,0e8h,0dfh,09eh,08dh,08dh,096h,09dh,09eh	; 2f97
	defb 0deh,0f5h	; 2fa7
; mensaje 44: Si vas delante te seguiré, pero mantente cerca de mi
	defb 0ach,096h,0dfh,089h,09eh,08ch,0dfh,09bh,09ah,093h,09eh,091h,08bh,09ah,0dfh,08bh	; 2fa9
	defb 09ah,0dfh,08ch,09ah,098h,08ah,096h,08dh,0e9h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh	; 2fb9
	defb 092h,09eh,091h,08bh,09ah,091h,08bh,09ah,0dfh,09ch,09ah,08dh,09ch,09eh,0dfh,09bh	; 2fc9
	defb 09ah,0dfh,092h,096h,0f5h	; 2fd9
; mensaje 45: Con un chirriante y rasposo ruido de roce entre pesados bloques de piedra, la loseta se cierra de nuevo.
	defb 0bch,090h,091h,0dfh,08ah,091h,0dfh,09ch,097h,096h,08dh,08dh,096h,09eh,091h,08bh	; 2fde
	defb 09ah,0dfh,086h,0dfh,08dh,09eh,08ch,08fh,090h,08ch,090h,0dfh,08dh,08ah,096h,09bh	; 2fee
	defb 090h,0dfh,09bh,09ah,0dfh,08dh,090h,09ch,09ah,0dfh,09ah,091h,08bh,08dh,09ah,0dfh	; 2ffe
	defb 08fh,09ah,08ch,09eh,09bh,090h,08ch,0dfh,09dh,093h,090h,08eh,08ah,09ah,08ch,0dfh	; 300e
	defb 09bh,09ah,0dfh,08fh,096h,09ah,09bh,08dh,09eh,0d3h,0dfh,093h,09eh,0dfh,093h,090h	; 301e
	defb 08ch,09ah,08bh,09eh,0dfh,08ch,09ah,0dfh,09ch,096h,09ah,08dh,08dh,09eh,0dfh,09bh	; 302e
	defb 09ah,0dfh,091h,08ah,09ah,089h,090h,0d1h,0f5h	; 303e
; mensaje 46: No puedes salir, la loseta esta firmemente bloqueada.
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08ch,09eh,093h,096h,08dh,0d3h	; 3047
	defb 0dfh,093h,09eh,0dfh,093h,090h,08ch,09ah,08bh,09eh,0dfh,09ah,08ch,08bh,09eh,0dfh	; 3057
	defb 099h,096h,08dh,092h,09ah,092h,09ah,091h,08bh,09ah,0dfh,09dh,093h,090h,08eh,08ah	; 3067
	defb 09ah,09eh,09bh,09eh,0d1h,0f5h	; 3077
; mensaje 47: Ix Chell, La Diosa del Amor, abre sus ojos.
	defb 0b6h,087h,0dfh,0bch,097h,09ah,093h,093h,0d3h,0dfh,0b3h,09eh,0dfh,0bbh,096h,090h	; 307d
	defb 08ch,09eh,0dfh,09bh,09ah,093h,0dfh,0beh,092h,090h,08dh,0d3h,0dfh,09eh,09dh,08dh	; 308d
	defb 09ah,0dfh,08ch,08ah,08ch,0dfh,090h,095h,090h,08ch,0d1h,0f5h	; 309d
; mensaje 48: Es hermosa. Su mirada penetra hasta el fondo de tu alma despertando sensaciones y anhelos de una gran intensidad. ¡Estás enamorado!
	defb 0bah,08ch,0dfh,097h,09ah,08dh,092h,090h,08ch,09eh,0d1h,0dfh,0ach,08ah,0dfh,092h	; 30a9
	defb 096h,08dh,09eh,09bh,09eh,0dfh,08fh,09ah,091h,09ah,08bh,08dh,09eh,0dfh,097h,09eh	; 30b9
	defb 08ch,08bh,09eh,0dfh,09ah,093h,0dfh,099h,090h,091h,09bh,090h,0dfh,09bh,09ah,0dfh	; 30c9
	defb 08bh,08ah,0dfh,09eh,093h,092h,09eh,0dfh,09bh,09ah,08ch,08fh,09ah,08dh,08bh,09eh	; 30d9
	defb 091h,09bh,090h,0dfh,08ch,09ah,091h,08ch,09eh,09ch,096h,090h,091h,09ah,08ch,0dfh	; 30e9
	defb 086h,0dfh,09eh,091h,097h,09ah,093h,090h,08ch,0dfh,09bh,09ah,0dfh,08ah,091h,09eh	; 30f9
	defb 0dfh,098h,08dh,09eh,091h,0dfh,096h,091h,08bh,09ah,091h,08ch,096h,09bh,09eh,09bh	; 3109
	defb 0d1h,0dfh,0eeh,0bah,08ch,08bh,0eah,08ch,0dfh,09ah,091h,09eh,092h,090h,08dh,09eh	; 3119
	defb 09bh,090h,0deh,0f5h	; 3129
; mensaje 49: Zyanya, dándose cuenta de tu estado, saca de entre sus ropas un pequeño frasco y te lo ofrece.
	defb 0a5h,086h,09eh,091h,086h,09eh,0d3h,0dfh,09bh,0eah,091h,09bh,090h,08ch,09ah,0dfh	; 312d
	defb 09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,0dfh,08bh,08ah,0dfh,09ah,08ch,08bh	; 313d
	defb 09eh,09bh,090h,0d3h,0dfh,08ch,09eh,09ch,09eh,0dfh,09bh,09ah,0dfh,09ah,091h,08bh	; 314d
	defb 08dh,09ah,0dfh,08ch,08ah,08ch,0dfh,08dh,090h,08fh,09eh,08ch,0dfh,08ah,091h,0dfh	; 315d
	defb 08fh,09ah,08eh,08ah,09ah,0e5h,090h,0dfh,099h,08dh,09eh,08ch,09ch,090h,0dfh,086h	; 316d
	defb 0dfh,08bh,09ah,0dfh,093h,090h,0dfh,090h,099h,08dh,09ah,09ch,09ah,0d1h,0f5h	; 317d
; mensaje 50: No puedes apartar tu alma de IX CHELL, nada te interesa sino tu amor por ella.
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,09eh,08fh,09eh,08dh,08bh,09eh	; 318c
	defb 08dh,0dfh,08bh,08ah,0dfh,09eh,093h,092h,09eh,0dfh,09bh,09ah,0dfh,0b6h,0a7h,0dfh	; 319c
	defb 0bch,0b7h,0bah,0b3h,0b3h,0d3h,0dfh,091h,09eh,09bh,09eh,0dfh,08bh,09ah,0dfh,096h	; 31ac
	defb 091h,08bh,09ah,08dh,09ah,08ch,09eh,0dfh,08ch,096h,091h,090h,0dfh,08bh,08ah,0dfh	; 31bc
	defb 09eh,092h,090h,08dh,0dfh,08fh,090h,08dh,0dfh,09ah,093h,093h,09eh,0d1h,0f5h	; 31cc
; mensaje 51: ¡Eres uno con Ix Chell, no puedes separarte de ella!
	defb 0eeh,0bah,08dh,09ah,08ch,0dfh,08ah,091h,090h,0dfh,09ch,090h,091h,0dfh,0b6h,087h	; 31db
	defb 0dfh,0bch,097h,09ah,093h,093h,0d3h,0dfh,091h,090h,0dfh,08fh,08ah,09ah,09bh,09ah	; 31eb
	defb 08ch,0dfh,08ch,09ah,08fh,09eh,08dh,09eh,08dh,08bh,09ah,0dfh,09bh,09ah,0dfh,09ah	; 31fb
	defb 093h,093h,09eh,0deh,0f5h	; 320b
; mensaje 52: Al beber del filtro contra el mal de amores ves la realidad... ¡La diosa es una vieja momia!
	defb 0beh,093h,0dfh,09dh,09ah,09dh,09ah,08dh,0dfh,09bh,09ah,093h,0dfh,099h,096h,093h	; 3210
	defb 08bh,08dh,090h,0dfh,09ch,090h,091h,08bh,08dh,09eh,0dfh,09ah,093h,0dfh,092h,09eh	; 3220
	defb 093h,0dfh,09bh,09ah,0dfh,09eh,092h,090h,08dh,09ah,08ch,0dfh,089h,09ah,08ch,0dfh	; 3230
	defb 093h,09eh,0dfh,08dh,09ah,09eh,093h,096h,09bh,09eh,09bh,0d1h,0d1h,0d1h,0dfh,0eeh	; 3240
	defb 0b3h,09eh,0dfh,09bh,096h,090h,08ch,09eh,0dfh,09ah,08ch,0dfh,08ah,091h,09eh,0dfh	; 3250
	defb 089h,096h,09ah,095h,09eh,0dfh,092h,090h,092h,096h,09eh,0deh,0f5h	; 3260
; mensaje 53: Es una antigua momia maya en muy buen estado de conservación.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,09eh,091h,08bh,096h,098h,08ah,09eh,0dfh,092h	; 326d
	defb 090h,092h,096h,09eh,0dfh,092h,09eh,086h,09eh,0dfh,09ah,091h,0dfh,092h,08ah,086h	; 327d
	defb 0dfh,09dh,08ah,09ah,091h,0dfh,09ah,08ch,08bh,09eh,09bh,090h,0dfh,09bh,09ah,0dfh	; 328d
	defb 09ch,090h,091h,08ch,09ah,08dh,089h,09eh,09ch,096h,0e7h,091h,0d1h,0f5h	; 329d
; mensaje 54: Libre ya del poder del amor mágico, notas que a los pies de la momia hay una figurilla de jade.
	defb 0b3h,096h,09dh,08dh,09ah,0dfh,086h,09eh,0dfh,09bh,09ah,093h,0dfh,08fh,090h,09bh	; 32ab
	defb 09ah,08dh,0dfh,09bh,09ah,093h,0dfh,09eh,092h,090h,08dh,0dfh,092h,0eah,098h,096h	; 32bb
	defb 09ch,090h,0d3h,0dfh,091h,090h,08bh,09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,09eh,0dfh	; 32cb
	defb 093h,090h,08ch,0dfh,08fh,096h,09ah,08ch,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,092h	; 32db
	defb 090h,092h,096h,09eh,0dfh,097h,09eh,086h,0dfh,08ah,091h,09eh,0dfh,099h,096h,098h	; 32eb
	defb 08ah,08dh,096h,093h,093h,09eh,0dfh,09bh,09ah,0dfh,095h,09eh,09bh,09ah,0d1h,0f5h	; 32fb
; mensaje 55: Su belleza es sobrecogedora.
	defb 0ach,08ah,0dfh,09dh,09ah,093h,093h,09ah,085h,09eh,0dfh,09ah,08ch,0dfh,08ch,090h	; 330b
	defb 09dh,08dh,09ah,09ch,090h,098h,09ah,09bh,090h,08dh,09eh,0d1h,0f5h	; 331b
; mensaje 56: Tiene un dibujo IX CHELL dormida.
	defb 0abh,096h,09ah,091h,09ah,0dfh,08ah,091h,0dfh,09bh,096h,09dh,08ah,095h,090h,0dfh	; 3328
	defb 0b6h,0a7h,0dfh,0bch,0b7h,0bah,0b3h,0b3h,0dfh,09bh,090h,08dh,092h,096h,09bh,09eh	; 3338
	defb 0d1h,0f5h	; 3348
; mensaje 57: Cierras los ojos de la diosa. Con ruidos de pétreos mecanismos la loseta se abre mágicamente.
	defb 0bch,096h,09ah,08dh,08dh,09eh,08ch,0dfh,093h,090h,08ch,0dfh,090h,095h,090h,08ch	; 334a
	defb 0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09bh,096h,090h,08ch,09eh,0d1h,0dfh,0bch,090h	; 335a
	defb 091h,0dfh,08dh,08ah,096h,09bh,090h,08ch,0dfh,09bh,09ah,0dfh,08fh,0e9h,08bh,08dh	; 336a
	defb 09ah,090h,08ch,0dfh,092h,09ah,09ch,09eh,091h,096h,08ch,092h,090h,08ch,0dfh,093h	; 337a
	defb 09eh,0dfh,093h,090h,08ch,09ah,08bh,09eh,0dfh,08ch,09ah,0dfh,09eh,09dh,08dh,09ah	; 338a
	defb 0dfh,092h,0eah,098h,096h,09ch,09eh,092h,09ah,091h,08bh,09ah,0d1h,0f5h	; 339a
; mensaje 58: Amor mío, ahora todo me parece diferente, la luz más clara, los ruidos de la selva más amigables. ¡Cambiará nuestra suerte!
	defb 0beh,092h,090h,08dh,0dfh,092h,0e8h,090h,0d3h,0dfh,09eh,097h,090h,08dh,09eh,0dfh	; 33a8
	defb 08bh,090h,09bh,090h,0dfh,092h,09ah,0dfh,08fh,09eh,08dh,09ah,09ch,09ah,0dfh,09bh	; 33b8
	defb 096h,099h,09ah,08dh,09ah,091h,08bh,09ah,0d3h,0dfh,093h,09eh,0dfh,093h,08ah,085h	; 33c8
	defb 0dfh,092h,0eah,08ch,0dfh,09ch,093h,09eh,08dh,09eh,0d3h,0dfh,093h,090h,08ch,0dfh	; 33d8
	defb 08dh,08ah,096h,09bh,090h,08ch,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,08ch,09ah,093h	; 33e8
	defb 089h,09eh,0dfh,092h,0eah,08ch,0dfh,09eh,092h,096h,098h,09eh,09dh,093h,09ah,08ch	; 33f8
	defb 0d1h,0dfh,0eeh,0bch,09eh,092h,09dh,096h,09eh,08dh,0eah,0dfh,091h,08ah,09ah,08ch	; 3408
	defb 08bh,08dh,09eh,0dfh,08ch,08ah,09ah,08dh,08bh,09ah,0deh,0f5h	; 3418
; mensaje 59: , mientras chapoteas por el suelo lleno de charcos, tu pie tropieza con algo
	defb 0d3h,0dfh,092h,096h,09ah,091h,08bh,08dh,09eh,08ch,0dfh,09ch,097h,09eh,08fh,090h	; 3424
	defb 08bh,09ah,09eh,08ch,0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,08ch,08ah,09ah,093h	; 3434
	defb 090h,0dfh,093h,093h,09ah,091h,090h,0dfh,09bh,09ah,0dfh,09ch,097h,09eh,08dh,09ch	; 3444
	defb 090h,08ch,0d3h,0dfh,08bh,08ah,0dfh,08fh,096h,09ah,0dfh,08bh,08dh,090h,08fh,096h	; 3454
	defb 09ah,085h,09eh,0dfh,09ch,090h,091h,0dfh,09eh,093h,098h,090h,0f5h	; 3464
; mensaje 60: Examinas el charco y encuentras un collar de estilo Bonampak.
	defb 0bah,087h,09eh,092h,096h,091h,09eh,08ch,0dfh,09ah,093h,0dfh,09ch,097h,09eh,08dh	; 3471
	defb 09ch,090h,0dfh,086h,0dfh,09ah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,08ch,0dfh	; 3481
	defb 08ah,091h,0dfh,09ch,090h,093h,093h,09eh,08dh,0dfh,09bh,09ah,0dfh,09ah,08ch,08bh	; 3491
	defb 096h,093h,090h,0dfh,0bdh,090h,091h,09eh,092h,08fh,09eh,094h,0d1h,0f5h	; 34a1
; mensaje 61: , casi caes al pisar una zona de tierra más blanda y sin malezas
	defb 0d3h,0dfh,09ch,09eh,08ch,096h,0dfh,09ch,09eh,09ah,08ch,0dfh,09eh,093h,0dfh,08fh	; 34af
	defb 096h,08ch,09eh,08dh,0dfh,08ah,091h,09eh,0dfh,085h,090h,091h,09eh,0dfh,09bh,09ah	; 34bf
	defb 0dfh,08bh,096h,09ah,08dh,08dh,09eh,0dfh,092h,0eah,08ch,0dfh,09dh,093h,09eh,091h	; 34cf
	defb 09bh,09eh,0dfh,086h,0dfh,08ch,096h,091h,0dfh,092h,09eh,093h,09ah,085h,09eh,08ch	; 34df
	defb 0f5h	; 34ef
; mensaje 62: Cavas en la blanda tierra y encuentras un collar de estilo Yaxchilán.
	defb 0bch,09eh,089h,09eh,08ch,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,09dh,093h,09eh,091h	; 34f0
	defb 09bh,09eh,0dfh,08bh,096h,09ah,08dh,08dh,09eh,0dfh,086h,0dfh,09ah,091h,09ch,08ah	; 3500
	defb 09ah,091h,08bh,08dh,09eh,08ch,0dfh,08ah,091h,0dfh,09ch,090h,093h,093h,09eh,08dh	; 3510
	defb 0dfh,09bh,09ah,0dfh,09ah,08ch,08bh,096h,093h,090h,0dfh,0a6h,09eh,087h,09ch,097h	; 3520
	defb 096h,093h,0eah,091h,0d1h,0f5h	; 3530
; mensaje 63: , a un lado del camino hay un curioso montón de hojas y ramitas
	defb 0d3h,0dfh,09eh,0dfh,08ah,091h,0dfh,093h,09eh,09bh,090h,0dfh,09bh,09ah,093h,0dfh	; 3536
	defb 09ch,09eh,092h,096h,091h,090h,0dfh,097h,09eh,086h,0dfh,08ah,091h,0dfh,09ch,08ah	; 3546
	defb 08dh,096h,090h,08ch,090h,0dfh,092h,090h,091h,08bh,0e7h,091h,0dfh,09bh,09ah,0dfh	; 3556
	defb 097h,090h,095h,09eh,08ch,0dfh,086h,0dfh,08dh,09eh,092h,096h,08bh,09eh,08ch,0f5h	; 3566
; mensaje 64: Encuentras un collar de estilo Uaxactun.
	defb 0bah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,08ch,0dfh,08ah,091h,0dfh,09ch,090h	; 3576
	defb 093h,093h,09eh,08dh,0dfh,09bh,09ah,0dfh,09ah,08ch,08bh,096h,093h,090h,0dfh,0aah	; 3586
	defb 09eh,087h,09eh,09ch,08bh,08ah,091h,0d1h,0f5h	; 3596
; mensaje 65: . Una ráfaga de viento hace brillar algo en una alta rama
	defb 0d1h,0dfh,0aah,091h,09eh,0dfh,08dh,0eah,099h,09eh,098h,09eh,0dfh,09bh,09ah,0dfh	; 359f
	defb 089h,096h,09ah,091h,08bh,090h,0dfh,097h,09eh,09ch,09ah,0dfh,09dh,08dh,096h,093h	; 35af
	defb 093h,09eh,08dh,0dfh,09eh,093h,098h,090h,0dfh,09ah,091h,0dfh,08ah,091h,09eh,0dfh	; 35bf
	defb 09eh,093h,08bh,09eh,0dfh,08dh,09eh,092h,09eh,0f5h	; 35cf
; mensaje 66: Está muy alta.
	defb 0bah,08ch,08bh,0eah,0dfh,092h,08ah,086h,0dfh,09eh,093h,08bh,09eh,0d1h,0f5h	; 35d9
; mensaje 67: Subes por el árbol hasta alcanzar la rama.
	defb 0ach,08ah,09dh,09ah,08ch,0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,0eah,08dh,09dh	; 35e8
	defb 090h,093h,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,09eh,093h,09ch,09eh,091h,085h,09eh	; 35f8
	defb 08dh,0dfh,093h,09eh,0dfh,08dh,09eh,092h,09eh,0d1h,0f5h	; 3608
; mensaje 68: Es una rama muy ancha.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,08dh,09eh,092h,09eh,0dfh,092h,08ah,086h,0dfh	; 3613
	defb 09eh,091h,09ch,097h,09eh,0d1h,0f5h	; 3623
; mensaje 69: Te espero, no soy muy buena escalando árboles
	defb 0abh,09ah,0dfh,09ah,08ch,08fh,09ah,08dh,090h,0d3h,0dfh,091h,090h,0dfh,08ch,090h	; 362a
	defb 086h,0dfh,092h,08ah,086h,0dfh,09dh,08ah,09ah,091h,09eh,0dfh,09ah,08ch,09ch,09eh	; 363a
	defb 093h,09eh,091h,09bh,090h,0dfh,0eah,08dh,09dh,090h,093h,09ah,08ch,0f5h	; 364a
; mensaje 70: . Al lado del camino hay un pequeño túmulo de piedras
	defb 0d1h,0dfh,0beh,093h,0dfh,093h,09eh,09bh,090h,0dfh,09bh,09ah,093h,0dfh,09ch,09eh	; 3658
	defb 092h,096h,091h,090h,0dfh,097h,09eh,086h,0dfh,08ah,091h,0dfh,08fh,09ah,08eh,08ah	; 3668
	defb 09ah,0e5h,090h,0dfh,08bh,0e6h,092h,08ah,093h,090h,0dfh,09bh,09ah,0dfh,08fh,096h	; 3678
	defb 09ah,09bh,08dh,09eh,08ch,0f5h	; 3688
; mensaje 71: Encuentras un collar de estilo Uxmal.
	defb 0bah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,08ch,0dfh,08ah,091h,0dfh,09ch,090h	; 368e
	defb 093h,093h,09eh,08dh,0dfh,09bh,09ah,0dfh,09ah,08ch,08bh,096h,093h,090h,0dfh,0aah	; 369e
	defb 087h,092h,09eh,093h,0d1h,0f5h	; 36ae
; mensaje 72: Soy IX CHELL... Recuerdame...
	defb 0ach,090h,086h,0dfh,0b6h,0a7h,0dfh,0bch,0b7h,0bah,0b3h,0b3h,0d1h,0d1h,0d1h,0dfh	; 36b4
	defb 0adh,09ah,09ch,08ah,09ah,08dh,09bh,09eh,092h,09ah,0d1h,0d1h,0d1h,0f5h	; 36c4
; mensaje 73: Con doliente ansia recuerdas la hermosura de la diosa.
	defb 0bch,090h,091h,0dfh,09bh,090h,093h,096h,09ah,091h,08bh,09ah,0dfh,09eh,091h,08ch	; 36d2
	defb 096h,09eh,0dfh,08dh,09ah,09ch,08ah,09ah,08dh,09bh,09eh,08ch,0dfh,093h,09eh,0dfh	; 36e2
	defb 097h,09ah,08dh,092h,090h,08ch,08ah,08dh,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh	; 36f2
	defb 09bh,096h,090h,08ch,09eh,0d1h,0f5h	; 3702
; mensaje 74: La dolorosa sensación de haber dejado atrás el amor de la Diosa dificulta tus movimientos.
	defb 0b3h,09eh,0dfh,09bh,090h,093h,090h,08dh,090h,08ch,09eh,0dfh,08ch,09ah,091h,08ch	; 3709
	defb 09eh,09ch,096h,0e7h,091h,0dfh,09bh,09ah,0dfh,097h,09eh,09dh,09ah,08dh,0dfh,09bh	; 3719
	defb 09ah,095h,09eh,09bh,090h,0dfh,09eh,08bh,08dh,0eah,08ch,0dfh,09ah,093h,0dfh,09eh	; 3729
	defb 092h,090h,08dh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,0bbh,096h,090h,08ch,09eh,0dfh	; 3739
	defb 09bh,096h,099h,096h,09ch,08ah,093h,08bh,09eh,0dfh,08bh,08ah,08ch,0dfh,092h,090h	; 3749
	defb 089h,096h,092h,096h,09ah,091h,08bh,090h,08ch,0d1h,0f5h	; 3759
; mensaje 75: No puedes avanzar con libertad, el recuerdo de Ix Chell dificulta tu separación. Deseas volver.
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,09eh,089h,09eh,091h,085h,09eh	; 3764
	defb 08dh,0dfh,09ch,090h,091h,0dfh,093h,096h,09dh,09ah,08dh,08bh,09eh,09bh,0d3h,0dfh	; 3774
	defb 09ah,093h,0dfh,08dh,09ah,09ch,08ah,09ah,08dh,09bh,090h,0dfh,09bh,09ah,0dfh,0b6h	; 3784
	defb 087h,0dfh,0bch,097h,09ah,093h,093h,0dfh,09bh,096h,099h,096h,09ch,08ah,093h,08bh	; 3794
	defb 09eh,0dfh,08bh,08ah,0dfh,08ch,09ah,08fh,09eh,08dh,09eh,09ch,096h,0e7h,091h,0d1h	; 37a4
	defb 0dfh,0bbh,09ah,08ch,09ah,09eh,08ch,0dfh,089h,090h,093h,089h,09ah,08dh,0d1h,0f5h	; 37b4
; mensaje 76: Recibes la llamada mental de la diosa. Haces un viaje astral hacia ella a través del tiempo y del espacio...
	defb 0adh,09ah,09ch,096h,09dh,09ah,08ch,0dfh,093h,09eh,0dfh,093h,093h,09eh,092h,09eh	; 37c4
	defb 09bh,09eh,0dfh,092h,09ah,091h,08bh,09eh,093h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh	; 37d4
	defb 09bh,096h,090h,08ch,09eh,0d1h,0dfh,0b7h,09eh,09ch,09ah,08ch,0dfh,08ah,091h,0dfh	; 37e4
	defb 089h,096h,09eh,095h,09ah,0dfh,09eh,08ch,08bh,08dh,09eh,093h,0dfh,097h,09eh,09ch	; 37f4
	defb 096h,09eh,0dfh,09ah,093h,093h,09eh,0dfh,09eh,0dfh,08bh,08dh,09eh,089h,0e9h,08ch	; 3804
	defb 0dfh,09bh,09ah,093h,0dfh,08bh,096h,09ah,092h,08fh,090h,0dfh,086h,0dfh,09bh,09ah	; 3814
	defb 093h,0dfh,09ah,08ch,08fh,09eh,09ch,096h,090h,0d1h,0d1h,0d1h,0f5h	; 3824
; mensaje 77: Han colaborado: / Eva Samitier Cáceres y Juan Muñoz Falcó. / Hello to Chus Montané, nos alegramos que hayas podido llegar hasta aquí.
	defb 0b7h,09eh,091h,0dfh,09ch,090h,093h,09eh,09dh,090h,08dh,09eh,09bh,090h,0c5h,0f2h	; 3831
	defb 0bah,089h,09eh,0dfh,0ach,09eh,092h,096h,08bh,096h,09ah,08dh,0dfh,0bch,0eah,09ch	; 3841
	defb 09ah,08dh,09ah,08ch,0dfh,086h,0dfh,0b5h,08ah,09eh,091h,0dfh,0b2h,08ah,0e5h,090h	; 3851
	defb 085h,0dfh,0b9h,09eh,093h,09ch,0e7h,0d1h,0f2h,0b7h,09ah,093h,093h,090h,0dfh,08bh	; 3861
	defb 090h,0dfh,0bch,097h,08ah,08ch,0dfh,0b2h,090h,091h,08bh,09eh,091h,0e9h,0d3h,0dfh	; 3871
	defb 091h,090h,08ch,0dfh,09eh,093h,09ah,098h,08dh,09eh,092h,090h,08ch,0dfh,08eh,08ah	; 3881
	defb 09ah,0dfh,097h,09eh,086h,09eh,08ch,0dfh,08fh,090h,09bh,096h,09bh,090h,0dfh,093h	; 3891
	defb 093h,09ah,098h,09eh,08dh,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,09eh,08eh,08ah,0e8h	; 38a1
	defb 0d1h,0f5h	; 38b1
; mensaje 78: Imposible alejarte más. Eres uno con Ix Chell.
	defb 0b6h,092h,08fh,090h,08ch,096h,09dh,093h,09ah,0dfh,09eh,093h,09ah,095h,09eh,08dh	; 38b3
	defb 08bh,09ah,0dfh,092h,0eah,08ch,0d1h,0dfh,0bah,08dh,09ah,08ch,0dfh,08ah,091h,090h	; 38c3
	defb 0dfh,09ch,090h,091h,0dfh,0b6h,087h,0dfh,0bch,097h,09ah,093h,093h,0d1h,0f5h	; 38d3
; mensaje 79: Con alegría vas hacia los amantes brazos de IX CHELL.
	defb 0bch,090h,091h,0dfh,09eh,093h,09ah,098h,08dh,0e8h,09eh,0dfh,089h,09eh,08ch,0dfh	; 38e2
	defb 097h,09eh,09ch,096h,09eh,0dfh,093h,090h,08ch,0dfh,09eh,092h,09eh,091h,08bh,09ah	; 38f2
	defb 08ch,0dfh,09dh,08dh,09eh,085h,090h,08ch,0dfh,09bh,09ah,0dfh,0b6h,0a7h,0dfh,0bch	; 3902
	defb 0b7h,0bah,0b3h,0b3h,0d1h,0f5h	; 3912
; mensaje 80: @ entra en violenta reacción al contactar con 
	defb 0bfh,0dfh,09ah,091h,08bh,08dh,09eh,0dfh,09ah,091h,0dfh,089h,096h,090h,093h,09ah	; 3918
	defb 091h,08bh,09eh,0dfh,08dh,09ah,09eh,09ch,09ch,096h,0e7h,091h,0dfh,09eh,093h,0dfh	; 3928
	defb 09ch,090h,091h,08bh,09eh,09ch,08bh,09eh,08dh,0dfh,09ch,090h,091h,0dfh,0f5h	; 3938
; mensaje 81: El collar empieza a endurecerse. Intentas arrancártelo, pero al tocarlo te quemas los dedos. El helado cepo aprieta cada vez más... no puedes
; respirar... ¡Aghhhh!
	defb 0bah,093h,0dfh,09ch,090h,093h,093h,09eh,08dh,0dfh,09ah,092h,08fh,096h,09ah,085h	; 3947
	defb 09eh,0dfh,09eh,0dfh,09ah,091h,09bh,08ah,08dh,09ah,09ch,09ah,08dh,08ch,09ah,0d1h	; 3957
	defb 0dfh,0b6h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,09eh,08dh,08dh,09eh,091h,09ch	; 3967
	defb 0eah,08dh,08bh,09ah,093h,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,09eh,093h,0dfh	; 3977
	defb 08bh,090h,09ch,09eh,08dh,093h,090h,0dfh,08bh,09ah,0dfh,08eh,08ah,09ah,092h,09eh	; 3987
	defb 08ch,0dfh,093h,090h,08ch,0dfh,09bh,09ah,09bh,090h,08ch,0d1h,0dfh,0bah,093h,0dfh	; 3997
	defb 097h,09ah,093h,09eh,09bh,090h,0dfh,09ch,09ah,08fh,090h,0dfh,09eh,08fh,08dh,096h	; 39a7
	defb 09ah,08bh,09eh,0dfh,09ch,09eh,09bh,09eh,0dfh,089h,09ah,085h,0dfh,092h,0eah,08ch	; 39b7
	defb 0d1h,0d1h,0d1h,0dfh,091h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08dh,09ah	; 39c7
	defb 08ch,08fh,096h,08dh,09eh,08dh,0d1h,0d1h,0d1h,0dfh,0eeh,0beh,098h,097h,097h,097h	; 39d7
	defb 097h,0deh,0f5h	; 39e7
; mensaje 82: @ está frio. Empieza a vibrar.
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,099h,08dh,096h,090h,0d1h,0dfh,0bah,092h,08fh	; 39ea
	defb 096h,09ah,085h,09eh,0dfh,09eh,0dfh,089h,096h,09dh,08dh,09eh,08dh,0d1h,0f5h	; 39fa
; mensaje 83: @ está helado. Vibra con más fuerza.
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,097h,09ah,093h,09eh,09bh,090h,0d1h,0dfh,0a9h	; 3a09
	defb 096h,09dh,08dh,09eh,0dfh,09ch,090h,091h,0dfh,092h,0eah,08ch,0dfh,099h,08ah,09ah	; 3a19
	defb 08dh,085h,09eh,0d1h,0f5h	; 3a29
; mensaje 84: Frotas _
	defb 0b9h,08dh,090h,08bh,09eh,08ch,0dfh,0a0h,0f5h	; 3a2e
; mensaje 85: y, en tu mente, revela su verdadero nombre: "Escucha mortal, tengo la fuerza de la 
	defb 0dfh,086h,0d3h,0dfh,09ah,091h,0dfh,08bh,08ah,0dfh,092h,09ah,091h,08bh,09ah,0d3h	; 3a37
	defb 0dfh,08dh,09ah,089h,09ah,093h,09eh,0dfh,08ch,08ah,0dfh,089h,09ah,08dh,09bh,09eh	; 3a47
	defb 09bh,09ah,08dh,090h,0dfh,091h,090h,092h,09dh,08dh,09ah,0c5h,0dfh,0ddh,0bah,08ch	; 3a57
	defb 09ch,08ah,09ch,097h,09eh,0dfh,092h,090h,08dh,08bh,09eh,093h,0d3h,0dfh,08bh,09ah	; 3a67
	defb 091h,098h,090h,0dfh,093h,09eh,0dfh,099h,08ah,09ah,08dh,085h,09eh,0dfh,09bh,09ah	; 3a77
	defb 0dfh,093h,09eh,0dfh,0f5h	; 3a87
; mensaje 86: Amnesia Absoluta
	defb 0beh,092h,091h,09ah,08ch,096h,09eh,0dfh,0beh,09dh,08ch,090h,093h,08ah,08bh,09eh	; 3a8c
	defb 0f5h	; 3a9c
; mensaje 87: Inocente Juventud
	defb 0b6h,091h,090h,09ch,09ah,091h,08bh,09ah,0dfh,0b5h,08ah,089h,09ah,091h,08bh,08ah	; 3a9d
	defb 09bh,0f5h	; 3aad
; mensaje 88: Eterna Felicidad
	defb 0bah,08bh,09ah,08dh,091h,09eh,0dfh,0b9h,09ah,093h,096h,09ch,096h,09bh,09eh,09bh	; 3aaf
	defb 0f5h	; 3abf
; mensaje 89: Gran Desilusión
	defb 0b8h,08dh,09eh,091h,0dfh,0bbh,09ah,08ch,096h,093h,08ah,08ch,096h,0e7h,091h,0f5h	; 3ac0
; mensaje 90: Inmensa Sabiduría
	defb 0b6h,091h,092h,09ah,091h,08ch,09eh,0dfh,0ach,09eh,09dh,096h,09bh,08ah,08dh,0e8h	; 3ad0
	defb 09eh,0f5h	; 3ae0
; mensaje 91: Despiertas desorientado y vagas por la isla sin saber que hacer. ¡Lo has olvidado todo!
	defb 0bbh,09ah,08ch,08fh,096h,09ah,08dh,08bh,09eh,08ch,0dfh,09bh,09ah,08ch,090h,08dh	; 3ae2
	defb 096h,09ah,091h,08bh,09eh,09bh,090h,0dfh,086h,0dfh,089h,09eh,098h,09eh,08ch,0dfh	; 3af2
	defb 08fh,090h,08dh,0dfh,093h,09eh,0dfh,096h,08ch,093h,09eh,0dfh,08ch,096h,091h,0dfh	; 3b02
	defb 08ch,09eh,09dh,09ah,08dh,0dfh,08eh,08ah,09ah,0dfh,097h,09eh,09ch,09ah,08dh,0d1h	; 3b12
	defb 0dfh,0eeh,0b3h,090h,0dfh,097h,09eh,08ch,0dfh,090h,093h,089h,096h,09bh,09eh,09bh	; 3b22
	defb 090h,0dfh,08bh,090h,09bh,090h,0deh,0f5h	; 3b32
; mensaje 92: Eres tan inmensamente sabiondo que decides no perder más el tiempo jugando aventuras.
	defb 0bah,08dh,09ah,08ch,0dfh,08bh,09eh,091h,0dfh,096h,091h,092h,09ah,091h,08ch,09eh	; 3b3a
	defb 092h,09ah,091h,08bh,09ah,0dfh,08ch,09eh,09dh,096h,090h,091h,09bh,090h,0dfh,08eh	; 3b4a
	defb 08ah,09ah,0dfh,09bh,09ah,09ch,096h,09bh,09ah,08ch,0dfh,091h,090h,0dfh,08fh,09ah	; 3b5a
	defb 08dh,09bh,09ah,08dh,0dfh,092h,0eah,08ch,0dfh,09ah,093h,0dfh,08bh,096h,09ah,092h	; 3b6a
	defb 08fh,090h,0dfh,095h,08ah,098h,09eh,091h,09bh,090h,0dfh,09eh,089h,09ah,091h,08bh	; 3b7a
	defb 08ah,08dh,09eh,08ch,0d1h,0f5h	; 3b8a
; mensaje 93: El collar se funde con tu misma esencia y sufres la Gran Desilusión de ver a la diosa tal como es: una vieja momia carcomida por el odio y
; que desea tu alma para aumentar su poder. ¡Quedas libre de su recuerdo para siempre!
	defb 0bah,093h,0dfh,09ch,090h,093h,093h,09eh,08dh,0dfh,08ch,09ah,0dfh,099h,08ah,091h	; 3b90
	defb 09bh,09ah,0dfh,09ch,090h,091h,0dfh,08bh,08ah,0dfh,092h,096h,08ch,092h,09eh,0dfh	; 3ba0
	defb 09ah,08ch,09ah,091h,09ch,096h,09eh,0dfh,086h,0dfh,08ch,08ah,099h,08dh,09ah,08ch	; 3bb0
	defb 0dfh,093h,09eh,0dfh,0b8h,08dh,09eh,091h,0dfh,0bbh,09ah,08ch,096h,093h,08ah,08ch	; 3bc0
	defb 096h,0e7h,091h,0dfh,09bh,09ah,0dfh,089h,09ah,08dh,0dfh,09eh,0dfh,093h,09eh,0dfh	; 3bd0
	defb 09bh,096h,090h,08ch,09eh,0dfh,08bh,09eh,093h,0dfh,09ch,090h,092h,090h,0dfh,09ah	; 3be0
	defb 08ch,0c5h,0dfh,08ah,091h,09eh,0dfh,089h,096h,09ah,095h,09eh,0dfh,092h,090h,092h	; 3bf0
	defb 096h,09eh,0dfh,09ch,09eh,08dh,09ch,090h,092h,096h,09bh,09eh,0dfh,08fh,090h,08dh	; 3c00
	defb 0dfh,09ah,093h,0dfh,090h,09bh,096h,090h,0dfh,086h,0dfh,08eh,08ah,09ah,0dfh,09bh	; 3c10
	defb 09ah,08ch,09ah,09eh,0dfh,08bh,08ah,0dfh,09eh,093h,092h,09eh,0dfh,08fh,09eh,08dh	; 3c20
	defb 09eh,0dfh,09eh,08ah,092h,09ah,091h,08bh,09eh,08dh,0dfh,08ch,08ah,0dfh,08fh,090h	; 3c30
	defb 09bh,09ah,08dh,0d1h,0dfh,0eeh,0aeh,08ah,09ah,09bh,09eh,08ch,0dfh,093h,096h,09dh	; 3c40
	defb 08dh,09ah,0dfh,09bh,09ah,0dfh,08ch,08ah,0dfh,08dh,09ah,09ch,08ah,09ah,08dh,09bh	; 3c50
	defb 090h,0dfh,08fh,09eh,08dh,09eh,0dfh,08ch,096h,09ah,092h,08fh,08dh,09ah,0deh,0f5h	; 3c60
; mensaje 94: La isla tiembla mientras todos los collares desaparecen de éste mundo. En lo profundo de la selva, se oye el último aullido de un Ser
; Demoníaco.
	defb 0b3h,09eh,0dfh,096h,08ch,093h,09eh,0dfh,08bh,096h,09ah,092h,09dh,093h,09eh,0dfh	; 3c70
	defb 092h,096h,09ah,091h,08bh,08dh,09eh,08ch,0dfh,08bh,090h,09bh,090h,08ch,0dfh,093h	; 3c80
	defb 090h,08ch,0dfh,09ch,090h,093h,093h,09eh,08dh,09ah,08ch,0dfh,09bh,09ah,08ch,09eh	; 3c90
	defb 08fh,09eh,08dh,09ah,09ch,09ah,091h,0dfh,09bh,09ah,0dfh,0e9h,08ch,08bh,09ah,0dfh	; 3ca0
	defb 092h,08ah,091h,09bh,090h,0d1h,0dfh,0bah,091h,0dfh,093h,090h,0dfh,08fh,08dh,090h	; 3cb0
	defb 099h,08ah,091h,09bh,090h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,08ch,09ah,093h,089h	; 3cc0
	defb 09eh,0d3h,0dfh,08ch,09ah,0dfh,090h,086h,09ah,0dfh,09ah,093h,0dfh,0e6h,093h,08bh	; 3cd0
	defb 096h,092h,090h,0dfh,09eh,08ah,093h,093h,096h,09bh,090h,0dfh,09bh,09ah,0dfh,08ah	; 3ce0
	defb 091h,0dfh,0ach,09ah,08dh,0dfh,0bbh,09ah,092h,090h,091h,0e8h,09eh,09ch,090h,0d1h	; 3cf0
	defb 0f5h	; 3d00
; mensaje 95: Eres un inocente bebito que sólo sabe balbucear incoherencias.
	defb 0bah,08dh,09ah,08ch,0dfh,08ah,091h,0dfh,096h,091h,090h,09ch,09ah,091h,08bh,09ah	; 3d01
	defb 0dfh,09dh,09ah,09dh,096h,08bh,090h,0dfh,08eh,08ah,09ah,0dfh,08ch,0e7h,093h,090h	; 3d11
	defb 0dfh,08ch,09eh,09dh,09ah,0dfh,09dh,09eh,093h,09dh,08ah,09ch,09ah,09eh,08dh,0dfh	; 3d21
	defb 096h,091h,09ch,090h,097h,09ah,08dh,09ah,091h,09ch,096h,09eh,08ch,0d1h,0f5h	; 3d31
; mensaje 96: Es móvil, evidentemente sirvió para activar algún mecanismo.
	defb 0bah,08ch,0dfh,092h,0e7h,089h,096h,093h,0d3h,0dfh,09ah,089h,096h,09bh,09ah,091h	; 3d40
	defb 08bh,09ah,092h,09ah,091h,08bh,09ah,0dfh,08ch,096h,08dh,089h,096h,0e7h,0dfh,08fh	; 3d50
	defb 09eh,08dh,09eh,0dfh,09eh,09ch,08bh,096h,089h,09eh,08dh,0dfh,09eh,093h,098h,0e6h	; 3d60
	defb 091h,0dfh,092h,09ah,09ch,09eh,091h,096h,08ch,092h,090h,0d1h,0f5h	; 3d70
; mensaje 97: No puedes ir desnudo.
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,096h,08dh,0dfh,09bh,09ah,08ch	; 3d7d
	defb 091h,08ah,09bh,090h,0d1h,0f5h	; 3d8d
; mensaje 98: Es un soberbio ejemplar de Lorus Tropicalis Escandalosus. Mientras lo examinas se te hace otra caquita.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08ch,090h,09dh,09ah,08dh,09dh,096h,090h,0dfh,09ah	; 3d93
	defb 095h,09ah,092h,08fh,093h,09eh,08dh,0dfh,09bh,09ah,0dfh,0b3h,090h,08dh,08ah,08ch	; 3da3
	defb 0dfh,0abh,08dh,090h,08fh,096h,09ch,09eh,093h,096h,08ch,0dfh,0bah,08ch,09ch,09eh	; 3db3
	defb 091h,09bh,09eh,093h,090h,08ch,08ah,08ch,0d1h,0dfh,0b2h,096h,09ah,091h,08bh,08dh	; 3dc3
	defb 09eh,08ch,0dfh,093h,090h,0dfh,09ah,087h,09eh,092h,096h,091h,09eh,08ch,0dfh,08ch	; 3dd3
	defb 09ah,0dfh,08bh,09ah,0dfh,097h,09eh,09ch,09ah,0dfh,090h,08bh,08dh,09eh,0dfh,09ch	; 3de3
	defb 09eh,08eh,08ah,096h,08bh,09eh,0d1h,0f5h	; 3df3
; mensaje 99: En el aire aparece la imagen iracunda del rostro de Ix Chell. Con despecho y rencor exclama: "Pobre mortal que has rechazado el más grande
; amor que jamás existió, siempre me interpondré entre tí y tus anhelos".
	defb 0bah,091h,0dfh,09ah,093h,0dfh,09eh,096h,08dh,09ah,0dfh,09eh,08fh,09eh,08dh,09ah	; 3dfb
	defb 09ch,09ah,0dfh,093h,09eh,0dfh,096h,092h,09eh,098h,09ah,091h,0dfh,096h,08dh,09eh	; 3e0b
	defb 09ch,08ah,091h,09bh,09eh,0dfh,09bh,09ah,093h,0dfh,08dh,090h,08ch,08bh,08dh,090h	; 3e1b
	defb 0dfh,09bh,09ah,0dfh,0b6h,087h,0dfh,0bch,097h,09ah,093h,093h,0d1h,0dfh,0bch,090h	; 3e2b
	defb 091h,0dfh,09bh,09ah,08ch,08fh,09ah,09ch,097h,090h,0dfh,086h,0dfh,08dh,09ah,091h	; 3e3b
	defb 09ch,090h,08dh,0dfh,09ah,087h,09ch,093h,09eh,092h,09eh,0c5h,0dfh,0ddh,0afh,090h	; 3e4b
	defb 09dh,08dh,09ah,0dfh,092h,090h,08dh,08bh,09eh,093h,0dfh,08eh,08ah,09ah,0dfh,097h	; 3e5b
	defb 09eh,08ch,0dfh,08dh,09ah,09ch,097h,09eh,085h,09eh,09bh,090h,0dfh,09ah,093h,0dfh	; 3e6b
	defb 092h,0eah,08ch,0dfh,098h,08dh,09eh,091h,09bh,09ah,0dfh,09eh,092h,090h,08dh,0dfh	; 3e7b
	defb 08eh,08ah,09ah,0dfh,095h,09eh,092h,0eah,08ch,0dfh,09ah,087h,096h,08ch,08bh,096h	; 3e8b
	defb 0e7h,0d3h,0dfh,08ch,096h,09ah,092h,08fh,08dh,09ah,0dfh,092h,09ah,0dfh,096h,091h	; 3e9b
	defb 08bh,09ah,08dh,08fh,090h,091h,09bh,08dh,0e9h,0dfh,09ah,091h,08bh,08dh,09ah,0dfh	; 3eab
	defb 08bh,0e8h,0dfh,086h,0dfh,08bh,08ah,08ch,0dfh,09eh,091h,097h,09ah,093h,090h,08ch	; 3ebb
	defb 0ddh,0d1h,0f5h	; 3ecb
; mensaje 100: La aterrada Zyanya se estremece y entra en convulsivos espasmos. Los ojos le giran locamente y emite roncos gemidos mientras sus rasgos se
; alteran adoptando los de IX Chell. Con un agudo alarido final acaba la transformación. Atónito contemplas como la querida jóven se ha
; convertido en una parodia pétrea de la diosa.
	defb 0b3h,09eh,0dfh,09eh,08bh,09ah,08dh,08dh,09eh,09bh,09eh,0dfh,0a5h,086h,09eh,091h	; 3ece
	defb 086h,09eh,0dfh,08ch,09ah,0dfh,09ah,08ch,08bh,08dh,09ah,092h,09ah,09ch,09ah,0dfh	; 3ede
	defb 086h,0dfh,09ah,091h,08bh,08dh,09eh,0dfh,09ah,091h,0dfh,09ch,090h,091h,089h,08ah	; 3eee
	defb 093h,08ch,096h,089h,090h,08ch,0dfh,09ah,08ch,08fh,09eh,08ch,092h,090h,08ch,0d1h	; 3efe
	defb 0dfh,0b3h,090h,08ch,0dfh,090h,095h,090h,08ch,0dfh,093h,09ah,0dfh,098h,096h,08dh	; 3f0e
	defb 09eh,091h,0dfh,093h,090h,09ch,09eh,092h,09ah,091h,08bh,09ah,0dfh,086h,0dfh,09ah	; 3f1e
	defb 092h,096h,08bh,09ah,0dfh,08dh,090h,091h,09ch,090h,08ch,0dfh,098h,09ah,092h,096h	; 3f2e
	defb 09bh,090h,08ch,0dfh,092h,096h,09ah,091h,08bh,08dh,09eh,08ch,0dfh,08ch,08ah,08ch	; 3f3e
	defb 0dfh,08dh,09eh,08ch,098h,090h,08ch,0dfh,08ch,09ah,0dfh,09eh,093h,08bh,09ah,08dh	; 3f4e
	defb 09eh,091h,0dfh,09eh,09bh,090h,08fh,08bh,09eh,091h,09bh,090h,0dfh,093h,090h,08ch	; 3f5e
	defb 0dfh,09bh,09ah,0dfh,0b6h,0a7h,0dfh,0bch,097h,09ah,093h,093h,0d1h,0dfh,0bch,090h	; 3f6e
	defb 091h,0dfh,08ah,091h,0dfh,09eh,098h,08ah,09bh,090h,0dfh,09eh,093h,09eh,08dh,096h	; 3f7e
	defb 09bh,090h,0dfh,099h,096h,091h,09eh,093h,0dfh,09eh,09ch,09eh,09dh,09eh,0dfh,093h	; 3f8e
	defb 09eh,0dfh,08bh,08dh,09eh,091h,08ch,099h,090h,08dh,092h,09eh,09ch,096h,0e7h,091h	; 3f9e
	defb 0d1h,0dfh,0beh,08bh,0e7h,091h,096h,08bh,090h,0dfh,09ch,090h,091h,08bh,09ah,092h	; 3fae
	defb 08fh,093h,09eh,08ch,0dfh,09ch,090h,092h,090h,0dfh,093h,09eh,0dfh,08eh,08ah,09ah	; 3fbe
	defb 08dh,096h,09bh,09eh,0dfh,095h,0e7h,089h,09ah,091h,0dfh,08ch,09ah,0dfh,097h,09eh	; 3fce
	defb 0dfh,09ch,090h,091h,089h,09ah,08dh,08bh,096h,09bh,090h,0dfh,09ah,091h,0dfh,08ah	; 3fde
	defb 091h,09eh,0dfh,08fh,09eh,08dh,090h,09bh,096h,09eh,0dfh,08fh,0e9h,08bh,08dh,09ah	; 3fee
	defb 09eh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09bh,096h,090h,08ch,09eh,0d1h,0f5h	; 3ffe
; mensaje 101: El borracho dice: "
	defb 0bah,093h,0dfh,09dh,090h,08dh,08dh,09eh,09ch,097h,090h,0dfh,09bh,096h,09ch,09ah	; 400d
	defb 0c5h,0dfh,0ddh,0f5h	; 401d
; mensaje 102: Gracias. Era un regalo de mama que el celoso de mi hermano me había robado. Como soy agradecido, te regalo éste loro parlanchín, su nombre es
; Kuill
	defb 0b8h,08dh,09eh,09ch,096h,09eh,08ch,0d1h,0dfh,0bah,08dh,09eh,0dfh,08ah,091h,0dfh	; 4021
	defb 08dh,09ah,098h,09eh,093h,090h,0dfh,09bh,09ah,0dfh,092h,09eh,092h,09eh,0dfh,08eh	; 4031
	defb 08ah,09ah,0dfh,09ah,093h,0dfh,09ch,09ah,093h,090h,08ch,090h,0dfh,09bh,09ah,0dfh	; 4041
	defb 092h,096h,0dfh,097h,09ah,08dh,092h,09eh,091h,090h,0dfh,092h,09ah,0dfh,097h,09eh	; 4051
	defb 09dh,0e8h,09eh,0dfh,08dh,090h,09dh,09eh,09bh,090h,0d1h,0dfh,0bch,090h,092h,090h	; 4061
	defb 0dfh,08ch,090h,086h,0dfh,09eh,098h,08dh,09eh,09bh,09ah,09ch,096h,09bh,090h,0d3h	; 4071
	defb 0dfh,08bh,09ah,0dfh,08dh,09ah,098h,09eh,093h,090h,0dfh,0e9h,08ch,08bh,09ah,0dfh	; 4081
	defb 093h,090h,08dh,090h,0dfh,08fh,09eh,08dh,093h,09eh,091h,09ch,097h,0e8h,091h,0d3h	; 4091
	defb 0dfh,08ch,08ah,0dfh,091h,090h,092h,09dh,08dh,09ah,0dfh,09ah,08ch,0dfh,0b4h,08ah	; 40a1
	defb 096h,093h,093h,0f5h	; 40b1
; mensaje 103: Intentas coger _.
	defb 0b6h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,09ch,090h,098h,09ah,08dh,0dfh,0a0h	; 40b5
	defb 0d1h,0f5h	; 40c5
; mensaje 104: Aparta esas manazas, éste es mi loro favorito
	defb 0beh,08fh,09eh,08dh,08bh,09eh,0dfh,09ah,08ch,09eh,08ch,0dfh,092h,09eh,091h,09eh	; 40c7
	defb 085h,09eh,08ch,0d3h,0dfh,0e9h,08ch,08bh,09ah,0dfh,09ah,08ch,0dfh,092h,096h,0dfh	; 40d7
	defb 093h,090h,08dh,090h,0dfh,099h,09eh,089h,090h,08dh,096h,08bh,090h,0f5h	; 40e7
; mensaje 105: Kuill sube presto a tu hombro.
	defb 0b4h,08ah,096h,093h,093h,0dfh,08ch,08ah,09dh,09ah,0dfh,08fh,08dh,09ah,08ch,08bh	; 40f5
	defb 090h,0dfh,09eh,0dfh,08bh,08ah,0dfh,097h,090h,092h,09dh,08dh,090h,0d1h,0f5h	; 4105
; mensaje 106: libertad
	defb 093h,096h,09dh,09ah,08dh,08bh,09eh,09bh,0f5h	; 4114
; mensaje 107: carcelero
	defb 09ch,09eh,08dh,09ch,09ah,093h,09ah,08dh,090h,0f5h	; 411d
; mensaje 108: socorro
	defb 08ch,090h,09ch,090h,08dh,08dh,090h,0f5h	; 4127
; mensaje 109: callate tú
	defb 09ch,09eh,093h,093h,09eh,08bh,09ah,0dfh,08bh,0e6h,0f5h	; 412f
; mensaje 110: pasta... pasta...
	defb 08fh,09eh,08ch,08bh,09eh,0d1h,0d1h,0d1h,0dfh,08fh,09eh,08ch,08bh,09eh,0d1h,0d1h	; 413a
	defb 0d1h,0f5h	; 414a
; mensaje 111: por fin libre
	defb 08fh,090h,08dh,0dfh,099h,096h,091h,0dfh,093h,096h,09dh,08dh,09ah,0f5h	; 414c
; mensaje 112: Kuill dice: "
	defb 0b4h,08ah,096h,093h,093h,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 415a
; mensaje 113: Llevas a Kuill en tu hombro.
	defb 0b3h,093h,09ah,089h,09eh,08ch,0dfh,09eh,0dfh,0b4h,08ah,096h,093h,093h,0dfh,09ah	; 4168
	defb 091h,0dfh,08bh,08ah,0dfh,097h,090h,092h,09dh,08dh,090h,0d1h,0f5h	; 4178
; mensaje 114: Kuill aletea furiosamente dentro de la jaula, ésta se abre y el loro escapa.
	defb 0b4h,08ah,096h,093h,093h,0dfh,09eh,093h,09ah,08bh,09ah,09eh,0dfh,099h,08ah,08dh	; 4185
	defb 096h,090h,08ch,09eh,092h,09ah,091h,08bh,09ah,0dfh,09bh,09ah,091h,08bh,08dh,090h	; 4195
	defb 0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,095h,09eh,08ah,093h,09eh,0d3h,0dfh,0e9h,08ch	; 41a5
	defb 08bh,09eh,0dfh,08ch,09ah,0dfh,09eh,09dh,08dh,09ah,0dfh,086h,0dfh,09ah,093h,0dfh	; 41b5
	defb 093h,090h,08dh,090h,0dfh,09ah,08ch,09ch,09eh,08fh,09eh,0d1h,0f5h	; 41c5
; mensaje 115: Gritando, "¡A la selva no!".
	defb 0b8h,08dh,096h,08bh,09eh,091h,09bh,090h,0d3h,0dfh,0ddh,0eeh,0beh,0dfh,093h,09eh	; 41d2
	defb 0dfh,08ch,09ah,093h,089h,09eh,0dfh,091h,090h,0deh,0ddh,0d1h,0f5h	; 41e2
; mensaje 116: Kuill sale volando.
	defb 0b4h,08ah,096h,093h,093h,0dfh,08ch,09eh,093h,09ah,0dfh,089h,090h,093h,09eh,091h	; 41ef
	defb 09bh,090h,0d1h,0f5h	; 41ff
; mensaje 117: Kuill se hace una caquita en tu hombro.
	defb 0b4h,08ah,096h,093h,093h,0dfh,08ch,09ah,0dfh,097h,09eh,09ch,09ah,0dfh,08ah,091h	; 4203
	defb 09eh,0dfh,09ch,09eh,08eh,08ah,096h,08bh,09eh,0dfh,09ah,091h,0dfh,08bh,08ah,0dfh	; 4213
	defb 097h,090h,092h,09dh,08dh,090h,0d1h,0f5h	; 4223
; mensaje 118: Desde el interior alguien grita: "Ratso, ven aquí".
	defb 0bbh,09ah,08ch,09bh,09ah,0dfh,09ah,093h,0dfh,096h,091h,08bh,09ah,08dh,096h,090h	; 422b
	defb 08dh,0dfh,09eh,093h,098h,08ah,096h,09ah,091h,0dfh,098h,08dh,096h,08bh,09eh,0c5h	; 423b
	defb 0dfh,0ddh,0adh,09eh,08bh,08ch,090h,0d3h,0dfh,089h,09ah,091h,0dfh,09eh,08eh,08ah	; 424b
	defb 0e8h,0ddh,0d1h,0f5h	; 425b
; mensaje 119: Ratso va a decirte algo, pero se gira y entra en la hacienda.
	defb 0adh,09eh,08bh,08ch,090h,0dfh,089h,09eh,0dfh,09eh,0dfh,09bh,09ah,09ch,096h,08dh	; 425f
	defb 08bh,09ah,0dfh,09eh,093h,098h,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,08ch,09ah	; 426f
	defb 0dfh,098h,096h,08dh,09eh,0dfh,086h,0dfh,09ah,091h,08bh,08dh,09eh,0dfh,09ah,091h	; 427f
	defb 0dfh,093h,09eh,0dfh,097h,09eh,09ch,096h,09ah,091h,09bh,09eh,0d1h,0f5h	; 428f
; mensaje 120: El matón dice: "
	defb 0bah,093h,0dfh,092h,09eh,08bh,0e7h,091h,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh	; 429d
	defb 0f5h	; 42ad
; mensaje 121: Si quieres pasar, dame 20 pesos
	defb 0ach,096h,0dfh,08eh,08ah,096h,09ah,08dh,09ah,08ch,0dfh,08fh,09eh,08ch,09eh,08dh	; 42ae
	defb 0d3h,0dfh,09bh,09eh,092h,09ah,0dfh,0cdh,0cfh,0dfh,08fh,09ah,08ch,090h,08ch,0f5h	; 42be
; mensaje 122: Das 20 pesos al matón.
	defb 0bbh,09eh,08ch,0dfh,0cdh,0cfh,0dfh,08fh,09ah,08ch,090h,08ch,0dfh,09eh,093h,0dfh	; 42ce
	defb 092h,09eh,08bh,0e7h,091h,0d1h,0f5h	; 42de
; mensaje 123: Me haré el loco por un rato
	defb 0b2h,09ah,0dfh,097h,09eh,08dh,0e9h,0dfh,09ah,093h,0dfh,093h,090h,09ch,090h,0dfh	; 42e5
	defb 08fh,090h,08dh,0dfh,08ah,091h,0dfh,08dh,09eh,08bh,090h,0f5h	; 42f5
; mensaje 124: El codicioso matón se va hacia el este.
	defb 0bah,093h,0dfh,09ch,090h,09bh,096h,09ch,096h,090h,08ch,090h,0dfh,092h,09eh,08bh	; 4301
	defb 0e7h,091h,0dfh,08ch,09ah,0dfh,089h,09eh,0dfh,097h,09eh,09ch,096h,09eh,0dfh,09ah	; 4311
	defb 093h,0dfh,09ah,08ch,08bh,09ah,0d1h,0f5h	; 4321
; mensaje 125: ¿De dónde has sacado esa joya?", señalando el jade.
	defb 0edh,0bbh,09ah,0dfh,09bh,0e7h,091h,09bh,09ah,0dfh,097h,09eh,08ch,0dfh,08ch,09eh	; 4329
	defb 09ch,09eh,09bh,090h,0dfh,09ah,08ch,09eh,0dfh,095h,090h,086h,09eh,0c0h,0ddh,0d3h	; 4339
	defb 0dfh,08ch,09ah,0e5h,09eh,093h,09eh,091h,09bh,090h,0dfh,09ah,093h,0dfh,095h,09eh	; 4349
	defb 09bh,09ah,0d1h,0f5h	; 4359
; mensaje 126: Pero... ¿Cómo pudiste entrar?
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,0edh,0bch,0e7h,092h,090h,0dfh,08fh,08ah	; 435d
	defb 09bh,096h,08ch,08bh,09ah,0dfh,09ah,091h,08bh,08dh,09eh,08dh,0c0h,0f5h	; 436d
; mensaje 127: Ratso dice: "
	defb 0adh,09eh,08bh,08ch,090h,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 437b
; mensaje 128: Ratso llega.
	defb 0adh,09eh,08bh,08ch,090h,0dfh,093h,093h,09ah,098h,09eh,0d1h,0f5h	; 4389
; mensaje 129: No se pué entrá
	defb 0b1h,090h,0dfh,08ch,09ah,0dfh,08fh,08ah,0e9h,0dfh,09ah,091h,08bh,08dh,0eah,0f5h	; 4396
; mensaje 130: El collar actúa con toda su potencia, sientes un intenso mareo y te desvaneces.
	defb 0bah,093h,0dfh,09ch,090h,093h,093h,09eh,08dh,0dfh,09eh,09ch,08bh,0e6h,09eh,0dfh	; 43a6
	defb 09ch,090h,091h,0dfh,08bh,090h,09bh,09eh,0dfh,08ch,08ah,0dfh,08fh,090h,08bh,09ah	; 43b6
	defb 091h,09ch,096h,09eh,0d3h,0dfh,08ch,096h,09ah,091h,08bh,09ah,08ch,0dfh,08ah,091h	; 43c6
	defb 0dfh,096h,091h,08bh,09ah,091h,08ch,090h,0dfh,092h,09eh,08dh,09ah,090h,0dfh,086h	; 43d6
	defb 0dfh,08bh,09ah,0dfh,09bh,09ah,08ch,089h,09eh,091h,09ah,09ch,09ah,08ch,0d1h,0f5h	; 43e6
; mensaje 131: Big Turk dice: "
	defb 0bdh,096h,098h,0dfh,0abh,08ah,08dh,094h,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh	; 43f6
	defb 0f5h	; 4406
; mensaje 132: El dueño dice: "
	defb 0bah,093h,0dfh,09bh,08ah,09ah,0e5h,090h,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh	; 4407
	defb 0f5h	; 4417
; mensaje 133: Si quieres comprar un barco, tendrás que pagarlo con dinero
	defb 0ach,096h,0dfh,08eh,08ah,096h,09ah,08dh,09ah,08ch,0dfh,09ch,090h,092h,08fh,08dh	; 4418
	defb 09eh,08dh,0dfh,08ah,091h,0dfh,09dh,09eh,08dh,09ch,090h,0d3h,0dfh,08bh,09ah,091h	; 4428
	defb 09bh,08dh,0eah,08ch,0dfh,08eh,08ah,09ah,0dfh,08fh,09eh,098h,09eh,08dh,093h,090h	; 4438
	defb 0dfh,09ch,090h,091h,0dfh,09bh,096h,091h,09ah,08dh,090h,0f5h	; 4448
; mensaje 134: Muéstrame lo que tienes y a lo mejor hacemos negocio
	defb 0b2h,08ah,0e9h,08ch,08bh,08dh,09eh,092h,09ah,0dfh,093h,090h,0dfh,08eh,08ah,09ah	; 4454
	defb 0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,086h,0dfh,09eh,0dfh,093h,090h,0dfh,092h	; 4464
	defb 09ah,095h,090h,08dh,0dfh,097h,09eh,09ch,09ah,092h,090h,08ch,0dfh,091h,09ah,098h	; 4474
	defb 090h,09ch,096h,090h,0f5h	; 4484
; mensaje 135: Pero cuate, ¡Sólo llevas eso! Olvídalo
	defb 0afh,09ah,08dh,090h,0dfh,09ch,08ah,09eh,08bh,09ah,0d3h,0dfh,0eeh,0ach,0e7h,093h	; 4489
	defb 090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,09ah,08ch,090h,0deh,0dfh,0b0h,093h	; 4499
	defb 089h,0e8h,09bh,09eh,093h,090h,0f5h	; 44a9
; mensaje 136: Trato hecho. Aquí tienes los papeles de La Yucatana. Debe estar llegando ahorita mismo al embarcadero
	defb 0abh,08dh,09eh,08bh,090h,0dfh,097h,09ah,09ch,097h,090h,0d1h,0dfh,0beh,08eh,08ah	; 44b0
	defb 0e8h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,093h,090h,08ch,0dfh,08fh,09eh,08fh	; 44c0
	defb 09ah,093h,09ah,08ch,0dfh,09bh,09ah,0dfh,0b3h,09eh,0dfh,0a6h,08ah,09ch,09eh,08bh	; 44d0
	defb 09eh,091h,09eh,0d1h,0dfh,0bbh,09ah,09dh,09ah,0dfh,09ah,08ch,08bh,09eh,08dh,0dfh	; 44e0
	defb 093h,093h,09ah,098h,09eh,091h,09bh,090h,0dfh,09eh,097h,090h,08dh,096h,08bh,09eh	; 44f0
	defb 0dfh,092h,096h,08ch,092h,090h,0dfh,09eh,093h,0dfh,09ah,092h,09dh,09eh,08dh,09ch	; 4500
	defb 09eh,09bh,09ah,08dh,090h,0f5h	; 4510
; mensaje 137: ¡Vigensita guadalupeñia! ¡Cosita má mona, oshe!", cogiendo la figurilla de jade, "Ahora é pa mí, quiyo
	defb 0eeh,0a9h,096h,098h,09ah,091h,08ch,096h,08bh,09eh,0dfh,098h,08ah,09eh,09bh,09eh	; 4516
	defb 093h,08ah,08fh,09ah,0e5h,096h,09eh,0deh,0dfh,0eeh,0bch,090h,08ch,096h,08bh,09eh	; 4526
	defb 0dfh,092h,0eah,0dfh,092h,090h,091h,09eh,0d3h,0dfh,090h,08ch,097h,09ah,0deh,0ddh	; 4536
	defb 0d3h,0dfh,09ch,090h,098h,096h,09ah,091h,09bh,090h,0dfh,093h,09eh,0dfh,099h,096h	; 4546
	defb 098h,08ah,08dh,096h,093h,093h,09eh,0dfh,09bh,09ah,0dfh,095h,09eh,09bh,09ah,0d3h	; 4556
	defb 0dfh,0ddh,0beh,097h,090h,08dh,09eh,0dfh,0e9h,0dfh,08fh,09eh,0dfh,092h,0e8h,0d3h	; 4566
	defb 0dfh,08eh,08ah,096h,086h,090h,0f5h	; 4576
; mensaje 138: Ratso, llamando a la puerta, dice: "Jefesito, aquín stá un tipeho que quié charte una ojeá". Del interior llega una respuesta. Con una mirada
; suspicaz, Ratso te dice: "Tira pá entro, que'l Big Turk te vá a vé". Y con saltarín paso sale de la estancia.
	defb 0adh,09eh,08bh,08ch,090h,0d3h,0dfh,093h,093h,09eh,092h,09eh,091h,09bh,090h,0dfh	; 457d
	defb 09eh,0dfh,093h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0d3h,0dfh,09bh,096h,09ch	; 458d
	defb 09ah,0c5h,0dfh,0ddh,0b5h,09ah,099h,09ah,08ch,096h,08bh,090h,0d3h,0dfh,09eh,08eh	; 459d
	defb 08ah,0e8h,091h,0dfh,08ch,08bh,0eah,0dfh,08ah,091h,0dfh,08bh,096h,08fh,09ah,097h	; 45ad
	defb 090h,0dfh,08eh,08ah,09ah,0dfh,08eh,08ah,096h,0e9h,0dfh,09ch,097h,09eh,08dh,08bh	; 45bd
	defb 09ah,0dfh,08ah,091h,09eh,0dfh,090h,095h,09ah,0eah,0ddh,0d1h,0dfh,0bbh,09ah,093h	; 45cd
	defb 0dfh,096h,091h,08bh,09ah,08dh,096h,090h,08dh,0dfh,093h,093h,09ah,098h,09eh,0dfh	; 45dd
	defb 08ah,091h,09eh,0dfh,08dh,09ah,08ch,08fh,08ah,09ah,08ch,08bh,09eh,0d1h,0dfh,0bch	; 45ed
	defb 090h,091h,0dfh,08ah,091h,09eh,0dfh,092h,096h,08dh,09eh,09bh,09eh,0dfh,08ch,08ah	; 45fd
	defb 08ch,08fh,096h,09ch,09eh,085h,0d3h,0dfh,0adh,09eh,08bh,08ch,090h,0dfh,08bh,09ah	; 460d
	defb 0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0abh,096h,08dh,09eh,0dfh,08fh,0eah,0dfh	; 461d
	defb 09ah,091h,08bh,08dh,090h,0d3h,0dfh,08eh,08ah,09ah,0d8h,093h,0dfh,0bdh,096h,098h	; 462d
	defb 0dfh,0abh,08ah,08dh,094h,0dfh,08bh,09ah,0dfh,089h,0eah,0dfh,09eh,0dfh,089h,0e9h	; 463d
	defb 0ddh,0d1h,0dfh,0a6h,0dfh,09ch,090h,091h,0dfh,08ch,09eh,093h,08bh,09eh,08dh,0e8h	; 464d
	defb 091h,0dfh,08fh,09eh,08ch,090h,0dfh,08ch,09eh,093h,09ah,0dfh,09bh,09ah,0dfh,093h	; 465d
	defb 09eh,0dfh,09ah,08ch,08bh,09eh,091h,09ch,096h,09eh,0d1h,0f5h	; 466d
; mensaje 139: Veamos forastero, ¿Tienes algo para vender?
	defb 0a9h,09ah,09eh,092h,090h,08ch,0dfh,099h,090h,08dh,09eh,08ch,08bh,09ah,08dh,090h	; 4679
	defb 0d3h,0dfh,0edh,0abh,096h,09ah,091h,09ah,08ch,0dfh,09eh,093h,098h,090h,0dfh,08fh	; 4689
	defb 09eh,08dh,09eh,0dfh,089h,09ah,091h,09bh,09ah,08dh,0c0h,0f5h	; 4699
; mensaje 140: Hmmm, interesante figurilla.
	defb 0b7h,092h,092h,092h,0d3h,0dfh,096h,091h,08bh,09ah,08dh,09ah,08ch,09eh,091h,08bh	; 46a5
	defb 09ah,0dfh,099h,096h,098h,08ah,08dh,096h,093h,093h,09eh,0d1h,0f5h	; 46b5
; mensaje 141: Te doy 
	defb 0abh,09ah,0dfh,09bh,090h,086h,0dfh,0f5h	; 46c2
; mensaje 142: Contento, Big Turk coge la figurilla y te dá 
	defb 0bch,090h,091h,08bh,09ah,091h,08bh,090h,0d3h,0dfh,0bdh,096h,098h,0dfh,0abh,08ah	; 46ca
	defb 08dh,094h,0dfh,09ch,090h,098h,09ah,0dfh,093h,09eh,0dfh,099h,096h,098h,08ah,08dh	; 46da
	defb 096h,093h,093h,09eh,0dfh,086h,0dfh,08bh,09ah,0dfh,09bh,0eah,0dfh,0f5h	; 46ea
; mensaje 143: Cabreado y casi llorando, sube la oferta diciendo: "
	defb 0bch,09eh,09dh,08dh,09ah,09eh,09bh,090h,0dfh,086h,0dfh,09ch,09eh,08ch,096h,0dfh	; 46f8
	defb 093h,093h,090h,08dh,09eh,091h,09bh,090h,0d3h,0dfh,08ch,08ah,09dh,09ah,0dfh,093h	; 4708
	defb 09eh,0dfh,090h,099h,09ah,08dh,08bh,09eh,0dfh,09bh,096h,09ch,096h,09ah,091h,09bh	; 4718
	defb 090h,0c5h,0dfh,0ddh,0f5h	; 4728
; mensaje 144: Al borde del infarto, gime: "Esta es mi última oferta". Hace una pausa y al fin parece decidirse: "
	defb 0beh,093h,0dfh,09dh,090h,08dh,09bh,09ah,0dfh,09bh,09ah,093h,0dfh,096h,091h,099h	; 472d
	defb 09eh,08dh,08bh,090h,0d3h,0dfh,098h,096h,092h,09ah,0c5h,0dfh,0ddh,0bah,08ch,08bh	; 473d
	defb 09eh,0dfh,09ah,08ch,0dfh,092h,096h,0dfh,0e6h,093h,08bh,096h,092h,09eh,0dfh,090h	; 474d
	defb 099h,09ah,08dh,08bh,09eh,0ddh,0d1h,0dfh,0b7h,09eh,09ch,09ah,0dfh,08ah,091h,09eh	; 475d
	defb 0dfh,08fh,09eh,08ah,08ch,09eh,0dfh,086h,0dfh,09eh,093h,0dfh,099h,096h,091h,0dfh	; 476d
	defb 08fh,09eh,08dh,09ah,09ch,09ah,0dfh,09bh,09ah,09ch,096h,09bh,096h,08dh,08ch,09ah	; 477d
	defb 0c5h,0dfh,0ddh,0f5h	; 478d
; mensaje 145: Big Turk llora, se retuerce las sudorosas manos, y dice "No podré ni alimentar a mi mamasita". Por fin, con un grueso suspiro musita: "
	defb 0bdh,096h,098h,0dfh,0abh,08ah,08dh,094h,0dfh,093h,093h,090h,08dh,09eh,0d3h,0dfh	; 4791
	defb 08ch,09ah,0dfh,08dh,09ah,08bh,08ah,09ah,08dh,09ch,09ah,0dfh,093h,09eh,08ch,0dfh	; 47a1
	defb 08ch,08ah,09bh,090h,08dh,090h,08ch,09eh,08ch,0dfh,092h,09eh,091h,090h,08ch,0d3h	; 47b1
	defb 0dfh,086h,0dfh,09bh,096h,09ch,09ah,0dfh,0ddh,0b1h,090h,0dfh,08fh,090h,09bh,08dh	; 47c1
	defb 0e9h,0dfh,091h,096h,0dfh,09eh,093h,096h,092h,09ah,091h,08bh,09eh,08dh,0dfh,09eh	; 47d1
	defb 0dfh,092h,096h,0dfh,092h,09eh,092h,09eh,08ch,096h,08bh,09eh,0ddh,0d1h,0dfh,0afh	; 47e1
	defb 090h,08dh,0dfh,099h,096h,091h,0d3h,0dfh,09ch,090h,091h,0dfh,08ah,091h,0dfh,098h	; 47f1
	defb 08dh,08ah,09ah,08ch,090h,0dfh,08ch,08ah,08ch,08fh,096h,08dh,090h,0dfh,092h,08ah	; 4801
	defb 08ch,096h,08bh,09eh,0c5h,0dfh,0ddh,0f5h	; 4811
; mensaje 146: ¡Te has pasado de listo! Big Turk, mostrando su verdadera calaña, opta por la fuerza. Te defiendes con furia. Con tanto forcejeo, la frágil
; figurilla cae al suelo y se hace polvo. Loco de furor, el contrabandista te saca a patadas de la habitación.
	defb 0eeh,0abh,09ah,0dfh,097h,09eh,08ch,0dfh,08fh,09eh,08ch,09eh,09bh,090h,0dfh,09bh	; 4819
	defb 09ah,0dfh,093h,096h,08ch,08bh,090h,0deh,0dfh,0bdh,096h,098h,0dfh,0abh,08ah,08dh	; 4829
	defb 094h,0d3h,0dfh,092h,090h,08ch,08bh,08dh,09eh,091h,09bh,090h,0dfh,08ch,08ah,0dfh	; 4839
	defb 089h,09ah,08dh,09bh,09eh,09bh,09ah,08dh,09eh,0dfh,09ch,09eh,093h,09eh,0e5h,09eh	; 4849
	defb 0d3h,0dfh,090h,08fh,08bh,09eh,0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh,099h,08ah	; 4859
	defb 09ah,08dh,085h,09eh,0d1h,0dfh,0abh,09ah,0dfh,09bh,09ah,099h,096h,09ah,091h,09bh	; 4869
	defb 09ah,08ch,0dfh,09ch,090h,091h,0dfh,099h,08ah,08dh,096h,09eh,0d1h,0dfh,0bch,090h	; 4879
	defb 091h,0dfh,08bh,09eh,091h,08bh,090h,0dfh,099h,090h,08dh,09ch,09ah,095h,09ah,090h	; 4889
	defb 0d3h,0dfh,093h,09eh,0dfh,099h,08dh,0eah,098h,096h,093h,0dfh,099h,096h,098h,08ah	; 4899
	defb 08dh,096h,093h,093h,09eh,0dfh,09ch,09eh,09ah,0dfh,09eh,093h,0dfh,08ch,08ah,09ah	; 48a9
	defb 093h,090h,0dfh,086h,0dfh,08ch,09ah,0dfh,097h,09eh,09ch,09ah,0dfh,08fh,090h,093h	; 48b9
	defb 089h,090h,0d1h,0dfh,0b3h,090h,09ch,090h,0dfh,09bh,09ah,0dfh,099h,08ah,08dh,090h	; 48c9
	defb 08dh,0d3h,0dfh,09ah,093h,0dfh,09ch,090h,091h,08bh,08dh,09eh,09dh,09eh,091h,09bh	; 48d9
	defb 096h,08ch,08bh,09eh,0dfh,08bh,09ah,0dfh,08ch,09eh,09ch,09eh,0dfh,09eh,0dfh,08fh	; 48e9
	defb 09eh,08bh,09eh,09bh,09eh,08ch,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,097h,09eh,09dh	; 48f9
	defb 096h,08bh,09eh,09ch,096h,0e7h,091h,0d1h,0f5h	; 4909
; mensaje 147: Pués venga, que se vea
	defb 0afh,08ah,0e9h,08ch,0dfh,089h,09ah,091h,098h,09eh,0d3h,0dfh,08eh,08ah,09ah,0dfh	; 4912
	defb 08ch,09ah,0dfh,089h,09ah,09eh,0f5h	; 4922
; mensaje 148: ¡Ratso, ven aquí! Tu dejaste entrar a éste idiota, sácalo de aquí". Y Big Turk vuelve a observar las monadas del mono.
	defb 0eeh,0adh,09eh,08bh,08ch,090h,0d3h,0dfh,089h,09ah,091h,0dfh,09eh,08eh,08ah,0e8h	; 4929
	defb 0deh,0dfh,0abh,08ah,0dfh,09bh,09ah,095h,09eh,08ch,08bh,09ah,0dfh,09ah,091h,08bh	; 4939
	defb 08dh,09eh,08dh,0dfh,09eh,0dfh,0e9h,08ch,08bh,09ah,0dfh,096h,09bh,096h,090h,08bh	; 4949
	defb 09eh,0d3h,0dfh,08ch,0eah,09ch,09eh,093h,090h,0dfh,09bh,09ah,0dfh,09eh,08eh,08ah	; 4959
	defb 0e8h,0ddh,0d1h,0dfh,0a6h,0dfh,0bdh,096h,098h,0dfh,0abh,08ah,08dh,094h,0dfh,089h	; 4969
	defb 08ah,09ah,093h,089h,09ah,0dfh,09eh,0dfh,090h,09dh,08ch,09ah,08dh,089h,09eh,08dh	; 4979
	defb 0dfh,093h,09eh,08ch,0dfh,092h,090h,091h,09eh,09bh,09eh,08ch,0dfh,09bh,09ah,093h	; 4989
	defb 0dfh,092h,090h,091h,090h,0d1h,0f5h	; 4999
; mensaje 149: Ratso te lleva a empellones hasta el patio.
	defb 0adh,09eh,08bh,08ch,090h,0dfh,08bh,09ah,0dfh,093h,093h,09ah,089h,09eh,0dfh,09eh	; 49a0
	defb 0dfh,09ah,092h,08fh,09ah,093h,093h,090h,091h,09ah,08ch,0dfh,097h,09eh,08ch,08bh	; 49b0
	defb 09eh,0dfh,09ah,093h,0dfh,08fh,09eh,08bh,096h,090h,0d1h,0f5h	; 49c0
; mensaje 150: El delirante mono te salta encima e intenta quitarte la figurilla, tan emonocionado, que se le escapan espasmódicos chorritos de piss.
	defb 0bah,093h,0dfh,09bh,09ah,093h,096h,08dh,09eh,091h,08bh,09ah,0dfh,092h,090h,091h	; 49cc
	defb 090h,0dfh,08bh,09ah,0dfh,08ch,09eh,093h,08bh,09eh,0dfh,09ah,091h,09ch,096h,092h	; 49dc
	defb 09eh,0dfh,09ah,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,0dfh,08eh,08ah,096h,08bh	; 49ec
	defb 09eh,08dh,08bh,09ah,0dfh,093h,09eh,0dfh,099h,096h,098h,08ah,08dh,096h,093h,093h	; 49fc
	defb 09eh,0d3h,0dfh,08bh,09eh,091h,0dfh,09ah,092h,090h,091h,090h,09ch,096h,090h,091h	; 4a0c
	defb 09eh,09bh,090h,0d3h,0dfh,08eh,08ah,09ah,0dfh,08ch,09ah,0dfh,093h,09ah,0dfh,09ah	; 4a1c
	defb 08ch,09ch,09eh,08fh,09eh,091h,0dfh,09ah,08ch,08fh,09eh,08ch,092h,0e7h,09bh,096h	; 4a2c
	defb 09ch,090h,08ch,0dfh,09ch,097h,090h,08dh,08dh,096h,08bh,090h,08ch,0dfh,09bh,09ah	; 4a3c
	defb 0dfh,08fh,096h,08ch,08ch,0d1h,0f5h	; 4a4c
; mensaje 151: Girando la cabeza y con una babosa sonrisa, el loco animal te hace un juguetón corte de mangas.
	defb 0b8h,096h,08dh,09eh,091h,09bh,090h,0dfh,093h,09eh,0dfh,09ch,09eh,09dh,09ah,085h	; 4a53
	defb 09eh,0dfh,086h,0dfh,09ch,090h,091h,0dfh,08ah,091h,09eh,0dfh,09dh,09eh,09dh,090h	; 4a63
	defb 08ch,09eh,0dfh,08ch,090h,091h,08dh,096h,08ch,09eh,0d3h,0dfh,09ah,093h,0dfh,093h	; 4a73
	defb 090h,09ch,090h,0dfh,09eh,091h,096h,092h,09eh,093h,0dfh,08bh,09ah,0dfh,097h,09eh	; 4a83
	defb 09ch,09ah,0dfh,08ah,091h,0dfh,095h,08ah,098h,08ah,09ah,08bh,0e7h,091h,0dfh,09ch	; 4a93
	defb 090h,08dh,08bh,09ah,0dfh,09bh,09ah,0dfh,092h,09eh,091h,098h,09eh,08ch,0d1h,0f5h	; 4aa3
; mensaje 152: Echas un poco de _ en 
	defb 0bah,09ch,097h,09eh,08ch,0dfh,08ah,091h,0dfh,08fh,090h,09ch,090h,0dfh,09bh,09ah	; 4ab3
	defb 0dfh,0a0h,0dfh,09ah,091h,0dfh,0f5h	; 4ac3
; mensaje 153: Sin el mágico poder del preciado elixir, el frasco se desintegra.
	defb 0ach,096h,091h,0dfh,09ah,093h,0dfh,092h,0eah,098h,096h,09ch,090h,0dfh,08fh,090h	; 4aca
	defb 09bh,09ah,08dh,0dfh,09bh,09ah,093h,0dfh,08fh,08dh,09ah,09ch,096h,09eh,09bh,090h	; 4ada
	defb 0dfh,09ah,093h,096h,087h,096h,08dh,0d3h,0dfh,09ah,093h,0dfh,099h,08dh,09eh,08ch	; 4aea
	defb 09ch,090h,0dfh,08ch,09ah,0dfh,09bh,09ah,08ch,096h,091h,08bh,09ah,098h,08dh,09eh	; 4afa
	defb 0d1h,0f5h	; 4b0a
; mensaje 154: El mono se aleja haciendo monadas con _.
	defb 0bah,093h,0dfh,092h,090h,091h,090h,0dfh,08ch,09ah,0dfh,09eh,093h,09ah,095h,09eh	; 4b0c
	defb 0dfh,097h,09eh,09ch,096h,09ah,091h,09bh,090h,0dfh,092h,090h,091h,09eh,09bh,09eh	; 4b1c
	defb 08ch,0dfh,09ch,090h,091h,0dfh,0a0h,0d1h,0f5h	; 4b2c
; mensaje 155: Para tu sorpresa, el mono te rechaza con bastante fuerza.
	defb 0afh,09eh,08dh,09eh,0dfh,08bh,08ah,0dfh,08ch,090h,08dh,08fh,08dh,09ah,08ch,09eh	; 4b35
	defb 0d3h,0dfh,09ah,093h,0dfh,092h,090h,091h,090h,0dfh,08bh,09ah,0dfh,08dh,09ah,09ch	; 4b45
	defb 097h,09eh,085h,09eh,0dfh,09ch,090h,091h,0dfh,09dh,09eh,08ch,08bh,09eh,091h,08bh	; 4b55
	defb 09ah,0dfh,099h,08ah,09ah,08dh,085h,09eh,0d1h,0f5h	; 4b65
; mensaje 156: Big Turk, que tiene gran cariño a su mono, enloquece y, sacando su legendaria cimitarra, te rebana el cuello, mientras exclama: "¡Monicida!
	defb 0bdh,096h,098h,0dfh,0abh,08ah,08dh,094h,0d3h,0dfh,08eh,08ah,09ah,0dfh,08bh,096h	; 4b6f
	defb 09ah,091h,09ah,0dfh,098h,08dh,09eh,091h,0dfh,09ch,09eh,08dh,096h,0e5h,090h,0dfh	; 4b7f
	defb 09eh,0dfh,08ch,08ah,0dfh,092h,090h,091h,090h,0d3h,0dfh,09ah,091h,093h,090h,08eh	; 4b8f
	defb 08ah,09ah,09ch,09ah,0dfh,086h,0d3h,0dfh,08ch,09eh,09ch,09eh,091h,09bh,090h,0dfh	; 4b9f
	defb 08ch,08ah,0dfh,093h,09ah,098h,09ah,091h,09bh,09eh,08dh,096h,09eh,0dfh,09ch,096h	; 4baf
	defb 092h,096h,08bh,09eh,08dh,08dh,09eh,0d3h,0dfh,08bh,09ah,0dfh,08dh,09ah,09dh,09eh	; 4bbf
	defb 091h,09eh,0dfh,09ah,093h,0dfh,09ch,08ah,09ah,093h,093h,090h,0d3h,0dfh,092h,096h	; 4bcf
	defb 09ah,091h,08bh,08dh,09eh,08ch,0dfh,09ah,087h,09ch,093h,09eh,092h,09eh,0c5h,0dfh	; 4bdf
	defb 0ddh,0eeh,0b2h,090h,091h,096h,09ch,096h,09bh,09eh,0deh,0f5h	; 4bef
; mensaje 157: Ratso se vé sorprendido por tu ataque, pero siendo un gran experto en callejeras lides, te ensarta con su navaja.
	defb 0adh,09eh,08bh,08ch,090h,0dfh,08ch,09ah,0dfh,089h,0e9h,0dfh,08ch,090h,08dh,08fh	; 4bfb
	defb 08dh,09ah,091h,09bh,096h,09bh,090h,0dfh,08fh,090h,08dh,0dfh,08bh,08ah,0dfh,09eh	; 4c0b
	defb 08bh,09eh,08eh,08ah,09ah,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,08ch,096h,09ah,091h	; 4c1b
	defb 09bh,090h,0dfh,08ah,091h,0dfh,098h,08dh,09eh,091h,0dfh,09ah,087h,08fh,09ah,08dh	; 4c2b
	defb 08bh,090h,0dfh,09ah,091h,0dfh,09ch,09eh,093h,093h,09ah,095h,09ah,08dh,09eh,08ch	; 4c3b
	defb 0dfh,093h,096h,09bh,09ah,08ch,0d3h,0dfh,08bh,09ah,0dfh,09ah,091h,08ch,09eh,08dh	; 4c4b
	defb 08bh,09eh,0dfh,09ch,090h,091h,0dfh,08ch,08ah,0dfh,091h,09eh,089h,09eh,095h,09eh	; 4c5b
	defb 0d1h,0f5h	; 4c6b
; mensaje 158: Tu impetuosa acción reúne a un grupo de espontáneos que te llevan hasta el árbol más cercano donde eres ahorcado.
	defb 0abh,08ah,0dfh,096h,092h,08fh,09ah,08bh,08ah,090h,08ch,09eh,0dfh,09eh,09ch,09ch	; 4c6d
	defb 096h,0e7h,091h,0dfh,08dh,09ah,0e6h,091h,09ah,0dfh,09eh,0dfh,08ah,091h,0dfh,098h	; 4c7d
	defb 08dh,08ah,08fh,090h,0dfh,09bh,09ah,0dfh,09ah,08ch,08fh,090h,091h,08bh,0eah,091h	; 4c8d
	defb 09ah,090h,08ch,0dfh,08eh,08ah,09ah,0dfh,08bh,09ah,0dfh,093h,093h,09ah,089h,09eh	; 4c9d
	defb 091h,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,09ah,093h,0dfh,0eah,08dh,09dh,090h,093h	; 4cad
	defb 0dfh,092h,0eah,08ch,0dfh,09ch,09ah,08dh,09ch,09eh,091h,090h,0dfh,09bh,090h,091h	; 4cbd
	defb 09bh,09ah,0dfh,09ah,08dh,09ah,08ch,0dfh,09eh,097h,090h,08dh,09ch,09eh,09bh,090h	; 4ccd
	defb 0d1h,0f5h	; 4cdd
; mensaje 159: Gritas como un loco, pero están muy lejos.
	defb 0b8h,08dh,096h,08bh,09eh,08ch,0dfh,09ch,090h,092h,090h,0dfh,08ah,091h,0dfh,093h	; 4cdf
	defb 090h,09ch,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,09ah,08ch,08bh,0eah,091h,0dfh	; 4cef
	defb 092h,08ah,086h,0dfh,093h,09ah,095h,090h,08ch,0d1h,0f5h	; 4cff
; mensaje 160: Llega un barco al pequeño muelle.
	defb 0b3h,093h,09ah,098h,09eh,0dfh,08ah,091h,0dfh,09dh,09eh,08dh,09ch,090h,0dfh,09eh	; 4d0a
	defb 093h,0dfh,08fh,09ah,08eh,08ah,09ah,0e5h,090h,0dfh,092h,08ah,09ah,093h,093h,09ah	; 4d1a
	defb 0d1h,0f5h	; 4d2a
; mensaje 161: Al examinarlo, te das cuenta de que no es La Yucatana.
	defb 0beh,093h,0dfh,09ah,087h,09eh,092h,096h,091h,09eh,08dh,093h,090h,0d3h,0dfh,08bh	; 4d2c
	defb 09ah,0dfh,09bh,09eh,08ch,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,0dfh	; 4d3c
	defb 08eh,08ah,09ah,0dfh,091h,090h,0dfh,09ah,08ch,0dfh,0b3h,09eh,0dfh,0a6h,08ah,09ch	; 4d4c
	defb 09eh,08bh,09eh,091h,09eh,0d1h,0f5h	; 4d5c
; mensaje 162: Es La Yucatana, una barca muy marinera. La conduce un experto nativo.
	defb 0bah,08ch,0dfh,0b3h,09eh,0dfh,0a6h,08ah,09ch,09eh,08bh,09eh,091h,09eh,0d3h,0dfh	; 4d63
	defb 08ah,091h,09eh,0dfh,09dh,09eh,08dh,09ch,09eh,0dfh,092h,08ah,086h,0dfh,092h,09eh	; 4d73
	defb 08dh,096h,091h,09ah,08dh,09eh,0d1h,0dfh,0b3h,09eh,0dfh,09ch,090h,091h,09bh,08ah	; 4d83
	defb 09ch,09ah,0dfh,08ah,091h,0dfh,09ah,087h,08fh,09ah,08dh,08bh,090h,0dfh,091h,09eh	; 4d93
	defb 08bh,096h,089h,090h,0d1h,0f5h	; 4da3
; mensaje 163: Intentas subir, pero el remero no te deja. Insistes, pero su machete es muy convincente. La barca se aleja.
	defb 0b6h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,08ch,08ah,09dh,096h,08dh,0d3h,0dfh	; 4da9
	defb 08fh,09ah,08dh,090h,0dfh,09ah,093h,0dfh,08dh,09ah,092h,09ah,08dh,090h,0dfh,091h	; 4db9
	defb 090h,0dfh,08bh,09ah,0dfh,09bh,09ah,095h,09eh,0d1h,0dfh,0b6h,091h,08ch,096h,08ch	; 4dc9
	defb 08bh,09ah,08ch,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,08ch,08ah,0dfh,092h,09eh,09ch	; 4dd9
	defb 097h,09ah,08bh,09ah,0dfh,09ah,08ch,0dfh,092h,08ah,086h,0dfh,09ch,090h,091h,089h	; 4de9
	defb 096h,091h,09ch,09ah,091h,08bh,09ah,0d1h,0dfh,0b3h,09eh,0dfh,09dh,09eh,08dh,09ch	; 4df9
	defb 09eh,0dfh,08ch,09ah,0dfh,09eh,093h,09ah,095h,09eh,0d1h,0f5h	; 4e09
; mensaje 164: Subes a La Yucatana. Das el contrato al conductor quien lo lee y te sonríe mientras dice: "Acomódese patroncito, que nos vamos".
	defb 0ach,08ah,09dh,09ah,08ch,0dfh,09eh,0dfh,0b3h,09eh,0dfh,0a6h,08ah,09ch,09eh,08bh	; 4e15
	defb 09eh,091h,09eh,0d1h,0dfh,0bbh,09eh,08ch,0dfh,09ah,093h,0dfh,09ch,090h,091h,08bh	; 4e25
	defb 08dh,09eh,08bh,090h,0dfh,09eh,093h,0dfh,09ch,090h,091h,09bh,08ah,09ch,08bh,090h	; 4e35
	defb 08dh,0dfh,08eh,08ah,096h,09ah,091h,0dfh,093h,090h,0dfh,093h,09ah,09ah,0dfh,086h	; 4e45
	defb 0dfh,08bh,09ah,0dfh,08ch,090h,091h,08dh,0e8h,09ah,0dfh,092h,096h,09ah,091h,08bh	; 4e55
	defb 08dh,09eh,08ch,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0beh,09ch,090h,092h,0e7h	; 4e65
	defb 09bh,09ah,08ch,09ah,0dfh,08fh,09eh,08bh,08dh,090h,091h,09ch,096h,08bh,090h,0d3h	; 4e75
	defb 0dfh,08eh,08ah,09ah,0dfh,091h,090h,08ch,0dfh,089h,09eh,092h,090h,08ch,0ddh,0d1h	; 4e85
	defb 0f5h	; 4e95
; mensaje 165: Oyes un fuerte aleteo y sientes la suave presión de unas uñitas en tu hombro, Kuill está de nuevo en su sitio favorito.
	defb 0b0h,086h,09ah,08ch,0dfh,08ah,091h,0dfh,099h,08ah,09ah,08dh,08bh,09ah,0dfh,09eh	; 4e96
	defb 093h,09ah,08bh,09ah,090h,0dfh,086h,0dfh,08ch,096h,09ah,091h,08bh,09ah,08ch,0dfh	; 4ea6
	defb 093h,09eh,0dfh,08ch,08ah,09eh,089h,09ah,0dfh,08fh,08dh,09ah,08ch,096h,0e7h,091h	; 4eb6
	defb 0dfh,09bh,09ah,0dfh,08ah,091h,09eh,08ch,0dfh,08ah,0e5h,096h,08bh,09eh,08ch,0dfh	; 4ec6
	defb 09ah,091h,0dfh,08bh,08ah,0dfh,097h,090h,092h,09dh,08dh,090h,0d3h,0dfh,0b4h,08ah	; 4ed6
	defb 096h,093h,093h,0dfh,09ah,08ch,08bh,0eah,0dfh,09bh,09ah,0dfh,091h,08ah,09ah,089h	; 4ee6
	defb 090h,0dfh,09ah,091h,0dfh,08ch,08ah,0dfh,08ch,096h,08bh,096h,090h,0dfh,099h,09eh	; 4ef6
	defb 089h,090h,08dh,096h,08bh,090h,0d1h,0f5h	; 4f06
; mensaje 166: Al principio, Kuill se aparta sorprendido, pero luego coge el dinero.
	defb 0beh,093h,0dfh,08fh,08dh,096h,091h,09ch,096h,08fh,096h,090h,0d3h,0dfh,0b4h,08ah	; 4f0e
	defb 096h,093h,093h,0dfh,08ch,09ah,0dfh,09eh,08fh,09eh,08dh,08bh,09eh,0dfh,08ch,090h	; 4f1e
	defb 08dh,08fh,08dh,09ah,091h,09bh,096h,09bh,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh	; 4f2e
	defb 093h,08ah,09ah,098h,090h,0dfh,09ch,090h,098h,09ah,0dfh,09ah,093h,0dfh,09bh,096h	; 4f3e
	defb 091h,09ah,08dh,090h,0d1h,0f5h	; 4f4e
; mensaje 167: Kuill te mira con la cabeza ladeada... luego con un "¡No!" se aparta. Es evidente que no le gusta _.
	defb 0b4h,08ah,096h,093h,093h,0dfh,08bh,09ah,0dfh,092h,096h,08dh,09eh,0dfh,09ch,090h	; 4f54
	defb 091h,0dfh,093h,09eh,0dfh,09ch,09eh,09dh,09ah,085h,09eh,0dfh,093h,09eh,09bh,09ah	; 4f64
	defb 09eh,09bh,09eh,0d1h,0d1h,0d1h,0dfh,093h,08ah,09ah,098h,090h,0dfh,09ch,090h,091h	; 4f74
	defb 0dfh,08ah,091h,0dfh,0ddh,0eeh,0b1h,090h,0deh,0ddh,0dfh,08ch,09ah,0dfh,09eh,08fh	; 4f84
	defb 09eh,08dh,08bh,09eh,0d1h,0dfh,0bah,08ch,0dfh,09ah,089h,096h,09bh,09ah,091h,08bh	; 4f94
	defb 09ah,0dfh,08eh,08ah,09ah,0dfh,091h,090h,0dfh,093h,09ah,0dfh,098h,08ah,08ch,08bh	; 4fa4
	defb 09eh,0dfh,0a0h,0d1h,0f5h	; 4fb4
; mensaje 168: Ratso y un amigo salen de la jungla y te asaltan. Intentas resistir, pero ya tienes bastante experiencia sobre ésta gente, así que,
; resignado, les dejas hacer. Te quitan la pasta que te dió Big Turk y, entre burlonas risas, escapan de nuevo a la jungla.
	defb 0adh,09eh,08bh,08ch,090h,0dfh,086h,0dfh,08ah,091h,0dfh,09eh,092h,096h,098h,090h	; 4fb9
	defb 0dfh,08ch,09eh,093h,09ah,091h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,095h,08ah,091h	; 4fc9
	defb 098h,093h,09eh,0dfh,086h,0dfh,08bh,09ah,0dfh,09eh,08ch,09eh,093h,08bh,09eh,091h	; 4fd9
	defb 0d1h,0dfh,0b6h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,08dh,09ah,08ch,096h,08ch	; 4fe9
	defb 08bh,096h,08dh,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,086h,09eh,0dfh,08bh,096h,09ah	; 4ff9
	defb 091h,09ah,08ch,0dfh,09dh,09eh,08ch,08bh,09eh,091h,08bh,09ah,0dfh,09ah,087h,08fh	; 5009
	defb 09ah,08dh,096h,09ah,091h,09ch,096h,09eh,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,0e9h	; 5019
	defb 08ch,08bh,09eh,0dfh,098h,09ah,091h,08bh,09ah,0d3h,0dfh,09eh,08ch,0e8h,0dfh,08eh	; 5029
	defb 08ah,09ah,0d3h,0dfh,08dh,09ah,08ch,096h,098h,091h,09eh,09bh,090h,0d3h,0dfh,093h	; 5039
	defb 09ah,08ch,0dfh,09bh,09ah,095h,09eh,08ch,0dfh,097h,09eh,09ch,09ah,08dh,0d1h,0dfh	; 5049
	defb 0abh,09ah,0dfh,08eh,08ah,096h,08bh,09eh,091h,0dfh,093h,09eh,0dfh,08fh,09eh,08ch	; 5059
	defb 08bh,09eh,0dfh,08eh,08ah,09ah,0dfh,08bh,09ah,0dfh,09bh,096h,0e7h,0dfh,0bdh,096h	; 5069
	defb 098h,0dfh,0abh,08ah,08dh,094h,0dfh,086h,0d3h,0dfh,09ah,091h,08bh,08dh,09ah,0dfh	; 5079
	defb 09dh,08ah,08dh,093h,090h,091h,09eh,08ch,0dfh,08dh,096h,08ch,09eh,08ch,0d3h,0dfh	; 5089
	defb 09ah,08ch,09ch,09eh,08fh,09eh,091h,0dfh,09bh,09ah,0dfh,091h,08ah,09ah,089h,090h	; 5099
	defb 0dfh,09eh,0dfh,093h,09eh,0dfh,095h,08ah,091h,098h,093h,09eh,0d1h,0f5h	; 50a9
; mensaje 169: ¿Quieres utilizar la posición grabada en RAM
	defb 0edh,0aeh,08ah,096h,09ah,08dh,09ah,08ch,0dfh,08ah,08bh,096h,093h,096h,085h,09eh	; 50b7
	defb 08dh,0dfh,093h,09eh,0dfh,08fh,090h,08ch,096h,09ch,096h,0e7h,091h,0dfh,098h,08dh	; 50c7
	defb 09eh,09dh,09eh,09bh,09eh,0dfh,09ah,091h,0dfh,0adh,0beh,0b2h,0f5h	; 50d7
; mensaje 170: El barco retorna a sus faenas en alta mar.
	defb 0bah,093h,0dfh,09dh,09eh,08dh,09ch,090h,0dfh,08dh,09ah,08bh,090h,08dh,091h,09eh	; 50e4
	defb 0dfh,09eh,0dfh,08ch,08ah,08ch,0dfh,099h,09eh,09ah,091h,09eh,08ch,0dfh,09ah,091h	; 50f4
	defb 0dfh,09eh,093h,08bh,09eh,0dfh,092h,09eh,08dh,0d1h,0f5h	; 5104
; mensaje 171: ¡Felicidades! Has terminado La Diosa de Cozumel. Te esperamos en Los Templos Sagrados.
	defb 0eeh,0b9h,09ah,093h,096h,09ch,096h,09bh,09eh,09bh,09ah,08ch,0deh,0dfh,0b7h,09eh	; 510f
	defb 08ch,0dfh,08bh,09ah,08dh,092h,096h,091h,09eh,09bh,090h,0dfh,0b3h,09eh,0dfh,0bbh	; 511f
	defb 096h,090h,08ch,09eh,0dfh,09bh,09ah,0dfh,0bch,090h,085h,08ah,092h,09ah,093h,0d1h	; 512f
	defb 0dfh,0abh,09ah,0dfh,09ah,08ch,08fh,09ah,08dh,09eh,092h,090h,08ch,0dfh,09ah,091h	; 513f
	defb 0dfh,0b3h,090h,08ch,0dfh,0abh,09ah,092h,08fh,093h,090h,08ch,0dfh,0ach,09eh,098h	; 514f
	defb 08dh,09eh,09bh,090h,08ch,0d1h,0f5h	; 515f
; mensaje 172: pesos mejicanos".
	defb 0dfh,08fh,09ah,08ch,090h,08ch,0dfh,092h,09ah,095h,096h,09ch,09eh,091h,090h,08ch	; 5166
	defb 0ddh,0d1h,0f5h	; 5176
; mensaje 173: Estos charcos son criaderos de los mosquitos responsables del paludismo de la zona. Pero también, algunos guardan raros objetos, caídos del
; botín de algún extraviado ladrón de ruinas.
	defb 0bah,08ch,08bh,090h,08ch,0dfh,09ch,097h,09eh,08dh,09ch,090h,08ch,0dfh,08ch,090h	; 5179
	defb 091h,0dfh,09ch,08dh,096h,09eh,09bh,09ah,08dh,090h,08ch,0dfh,09bh,09ah,0dfh,093h	; 5189
	defb 090h,08ch,0dfh,092h,090h,08ch,08eh,08ah,096h,08bh,090h,08ch,0dfh,08dh,09ah,08ch	; 5199
	defb 08fh,090h,091h,08ch,09eh,09dh,093h,09ah,08ch,0dfh,09bh,09ah,093h,0dfh,08fh,09eh	; 51a9
	defb 093h,08ah,09bh,096h,08ch,092h,090h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,085h,090h	; 51b9
	defb 091h,09eh,0d1h,0dfh,0afh,09ah,08dh,090h,0dfh,08bh,09eh,092h,09dh,096h,0e9h,091h	; 51c9
	defb 0d3h,0dfh,09eh,093h,098h,08ah,091h,090h,08ch,0dfh,098h,08ah,09eh,08dh,09bh,09eh	; 51d9
	defb 091h,0dfh,08dh,09eh,08dh,090h,08ch,0dfh,090h,09dh,095h,09ah,08bh,090h,08ch,0d3h	; 51e9
	defb 0dfh,09ch,09eh,0e8h,09bh,090h,08ch,0dfh,09bh,09ah,093h,0dfh,09dh,090h,08bh,0e8h	; 51f9
	defb 091h,0dfh,09bh,09ah,0dfh,09eh,093h,098h,0e6h,091h,0dfh,09ah,087h,08bh,08dh,09eh	; 5209
	defb 089h,096h,09eh,09bh,090h,0dfh,093h,09eh,09bh,08dh,0e7h,091h,0dfh,09bh,09ah,0dfh	; 5219
	defb 08dh,08ah,096h,091h,09eh,08ch,0d1h,0f5h	; 5229
; mensaje 174: El juego ha terminado para tí.
	defb 0bah,093h,0dfh,095h,08ah,09ah,098h,090h,0dfh,097h,09eh,0dfh,08bh,09ah,08dh,092h	; 5231
	defb 096h,091h,09eh,09bh,090h,0dfh,08fh,09eh,08dh,09eh,0dfh,08bh,0e8h,0d1h,0f5h	; 5241
; mensaje 175: Los hay de todas clases, altos y pequeños.
	defb 0b3h,090h,08ch,0dfh,097h,09eh,086h,0dfh,09bh,09ah,0dfh,08bh,090h,09bh,09eh,08ch	; 5250
	defb 0dfh,09ch,093h,09eh,08ch,09ah,08ch,0d3h,0dfh,09eh,093h,08bh,090h,08ch,0dfh,086h	; 5260
	defb 0dfh,08fh,09ah,08eh,08ah,09ah,0e5h,090h,08ch,0d1h,0f5h	; 5270
; mensaje 176: 
	defb 0f5h	; 527b
; mensaje 177: Son unos seres voladores y con un pico.
	defb 0ach,090h,091h,0dfh,08ah,091h,090h,08ch,0dfh,08ch,09ah,08dh,09ah,08ch,0dfh,089h	; 527c
	defb 090h,093h,09eh,09bh,090h,08dh,09ah,08ch,0dfh,086h,0dfh,09ch,090h,091h,0dfh,08ah	; 528c
	defb 091h,0dfh,08fh,096h,09ch,090h,0d1h,0f5h	; 529c
; mensaje 178: 
	defb 0f5h	; 52a4
; mensaje 179: Son los típicos materiales usados por los antiguos mayas para construir sus templetes.
	defb 0ach,090h,091h,0dfh,093h,090h,08ch,0dfh,08bh,0e8h,08fh,096h,09ch,090h,08ch,0dfh	; 52a5
	defb 092h,09eh,08bh,09ah,08dh,096h,09eh,093h,09ah,08ch,0dfh,08ah,08ch,09eh,09bh,090h	; 52b5
	defb 08ch,0dfh,08fh,090h,08dh,0dfh,093h,090h,08ch,0dfh,09eh,091h,08bh,096h,098h,08ah	; 52c5
	defb 090h,08ch,0dfh,092h,09eh,086h,09eh,08ch,0dfh,08fh,09eh,08dh,09eh,0dfh,09ch,090h	; 52d5
	defb 091h,08ch,08bh,08dh,08ah,096h,08dh,0dfh,08ch,08ah,08ch,0dfh,08bh,09ah,092h,08fh	; 52e5
	defb 093h,09ah,08bh,09ah,08ch,0d1h,0f5h	; 52f5
; mensaje 180: Se extiende ante la casa.
	defb 0ach,09ah,0dfh,09ah,087h,08bh,096h,09ah,091h,09bh,09ah,0dfh,09eh,091h,08bh,09ah	; 52fc
	defb 0dfh,093h,09eh,0dfh,09ch,09eh,08ch,09eh,0d1h,0f5h	; 530c
; mensaje 181: Es una porción de selva que ha sido despejada.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,08fh,090h,08dh,09ch,096h,0e7h,091h,0dfh,09bh	; 5316
	defb 09ah,0dfh,08ch,09ah,093h,089h,09eh,0dfh,08eh,08ah,09ah,0dfh,097h,09eh,0dfh,08ch	; 5326
	defb 096h,09bh,090h,0dfh,09bh,09ah,08ch,08fh,09ah,095h,09eh,09bh,09eh,0d1h,0f5h	; 5336
; mensaje 182: Está firmemente cerrada.
	defb 0bah,08ch,08bh,0eah,0dfh,099h,096h,08dh,092h,09ah,092h,09ah,091h,08bh,09ah,0dfh	; 5345
	defb 09ch,09ah,08dh,08dh,09eh,09bh,09eh,0d1h,0f5h	; 5355

; ===== LOS MENSAJES: donde esta cada texto =====
DATA_mensajes:
; donde empieza cada uno
	defw 0245fh,024aeh,024d8h,0251eh,0257ch,025c6h,025d9h,02625h	; 535e
	defw 026c9h,02709h,02793h,027aeh,027efh,02858h,0287ah,028a4h	; 536e
	defw 028c2h,0290ah,02943h,02986h,02a08h,02a5ah,02a87h,02acch	; 537e
	defw 02b06h,02b45h,02b59h,02b72h,02ba5h,02bafh,02bedh,02c0dh	; 538e
	defw 02c6ch,02c8dh,02ce7h,02d1dh,02d44h,02db2h,02e03h,02e7ch	; 539e
	defw 02ebeh,02f46h,02f6bh,02f77h,02fa9h,02fdeh,03047h,0307dh	; 53ae
	defw 030a9h,0312dh,0318ch,031dbh,03210h,0326dh,032abh,0330bh	; 53be
	defw 03328h,0334ah,033a8h,03424h,03471h,034afh,034f0h,03536h	; 53ce
	defw 03576h,0359fh,035d9h,035e8h,03613h,0362ah,03658h,0368eh	; 53de
	defw 036b4h,036d2h,03709h,03764h,037c4h,03831h,038b3h,038e2h	; 53ee
	defw 03918h,03947h,039eah,03a09h,03a2eh,03a37h,03a8ch,03a9dh	; 53fe
	defw 03aafh,03ac0h,03ad0h,03ae2h,03b3ah,03b90h,03c70h,03d01h	; 540e
	defw 03d40h,03d7dh,03d93h,03dfbh,03eceh,0400dh,04021h,040b5h	; 541e
	defw 040c7h,040f5h,04114h,0411dh,04127h,0412fh,0413ah,0414ch	; 542e
	defw 0415ah,04168h,04185h,041d2h,041efh,04203h,0422bh,0425fh	; 543e
	defw 0429dh,042aeh,042ceh,042e5h,04301h,04329h,0435dh,0437bh	; 544e
	defw 04389h,04396h,043a6h,043f6h,04407h,04418h,04454h,04489h	; 545e
	defw 044b0h,04516h,0457dh,04679h,046a5h,046c2h,046cah,046f8h	; 546e
	defw 0472dh,04791h,04819h,04912h,04929h,049a0h,049cch,04a53h	; 547e
	defw 04ab3h,04acah,04b0ch,04b35h,04b6fh,04bfbh,04c6dh,04cdfh	; 548e
	defw 04d0ah,04d2ch,04d63h,04da9h,04e15h,04e96h,04f0eh,04f54h	; 549e
	defw 04fb9h,050b7h,050e4h,0510fh,05166h,05179h,05231h,05250h	; 54ae
	defw 0527bh,0527ch,052a4h,052a5h,052fch,05316h,05345h	; 54be

; ===== LOS OBJETOS: los textos, con los bits al reves =====
DATA_nombres_de_objetos_0:
; objeto 0: Un quinqué encendido.
	defb 0aah,091h,0dfh,08eh,08ah,096h,091h,08eh,08ah,0e9h,0dfh,09ah,091h,09ch,09ah,091h	; 54cc
	defb 09bh,096h,09bh,090h,0d1h,0f5h	; 54dc
; objeto 1: Un sobre.
	defb 0aah,091h,0dfh,08ch,090h,09dh,08dh,09ah,0d1h,0f5h	; 54e2
; objeto 2: 
	defb 0f5h	; 54ec
; objeto 3: Un barril.
	defb 0aah,091h,0dfh,09dh,09eh,08dh,08dh,096h,093h,0d1h,0f5h	; 54ed
; objeto 4: Un quinqué.
	defb 0aah,091h,0dfh,08eh,08ah,096h,091h,08eh,08ah,0e9h,0d1h,0f5h	; 54f8
; objeto 5: Una botella.
	defb 0aah,091h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0d1h,0f5h	; 5504
; objeto 6: 
	defb 0f5h	; 5511
; objeto 7: Un frasco
	defb 0aah,091h,0dfh,099h,08dh,09eh,08ch,09ch,090h,0f5h	; 5512
; objeto 8: Una manta.
	defb 0aah,091h,09eh,0dfh,092h,09eh,091h,08bh,09eh,0d1h,0f5h	; 551c
; objeto 9: Un machete.
	defb 0aah,091h,0dfh,092h,09eh,09ch,097h,09ah,08bh,09ah,0d1h,0f5h	; 5527
; objeto 10: Un rifle.
	defb 0aah,091h,0dfh,08dh,096h,099h,093h,09ah,0d1h,0f5h	; 5533
; objeto 11: Unos pantalones cortos.
	defb 0aah,091h,090h,08ch,0dfh,08fh,09eh,091h,08bh,09eh,093h,090h,091h,09ah,08ch,0dfh	; 553d
	defb 09ch,090h,08dh,08bh,090h,08ch,0d1h,0f5h	; 554d
; objeto 12: Un aguacate.
	defb 0aah,091h,0dfh,09eh,098h,08ah,09eh,09ch,09eh,08bh,09ah,0d1h,0f5h	; 5555
; objeto 13: Un zapote.
	defb 0aah,091h,0dfh,085h,09eh,08fh,090h,08bh,09ah,0d1h,0f5h	; 5562
; objeto 14: Unas municiones.
	defb 0aah,091h,09eh,08ch,0dfh,092h,08ah,091h,096h,09ch,096h,090h,091h,09ah,08ch,0d1h	; 556d
	defb 0f5h	; 557d
; objeto 15: Un vestido.
	defb 0aah,091h,0dfh,089h,09ah,08ch,08bh,096h,09bh,090h,0d1h,0f5h	; 557e
; objeto 16: Un chisquero.
	defb 0aah,091h,0dfh,09ch,097h,096h,08ch,08eh,08ah,09ah,08dh,090h,0d1h,0f5h	; 558a
; objeto 17: 
	defb 0f5h	; 5598
; objeto 18: Un bastón.
	defb 0aah,091h,0dfh,09dh,09eh,08ch,08bh,0e7h,091h,0d1h,0f5h	; 5599
; objeto 19: Una sortija.
	defb 0aah,091h,09eh,0dfh,08ch,090h,08dh,08bh,096h,095h,09eh,0d1h,0f5h	; 55a4
; objeto 20: Una llave
	defb 0aah,091h,09eh,0dfh,093h,093h,09eh,089h,09ah,0f5h	; 55b1
; objeto 21: Unos billetes.
	defb 0aah,091h,090h,08ch,0dfh,09dh,096h,093h,093h,09ah,08bh,09ah,08ch,0d1h,0f5h	; 55bb
; objeto 22: Un billete.
	defb 0aah,091h,0dfh,09dh,096h,093h,093h,09ah,08bh,09ah,0d1h,0f5h	; 55ca
; objeto 23: Un tapón.
	defb 0aah,091h,0dfh,08bh,09eh,08fh,0e7h,091h,0d1h,0f5h	; 55d6
; objeto 24: Una camisa.
	defb 0aah,091h,09eh,0dfh,09ch,09eh,092h,096h,08ch,09eh,0d1h,0f5h	; 55e0
; objeto 25: Unas botas.
	defb 0aah,091h,09eh,08ch,0dfh,09dh,090h,08bh,09eh,08ch,0d1h,0f5h	; 55ec
; objeto 26: Un papel.
	defb 0aah,091h,0dfh,08fh,09eh,08fh,09ah,093h,0d1h,0f5h	; 55f8
; objeto 27: Una jaula.
	defb 0aah,091h,09eh,0dfh,095h,09eh,08ah,093h,09eh,0d1h,0f5h	; 5602
; objeto 28: Un cajón.
	defb 0aah,091h,0dfh,09ch,09eh,095h,0e7h,091h,0d1h,0f5h	; 560d
; objeto 29: Un collar de Yaxchilán.
	defb 0aah,091h,0dfh,09ch,090h,093h,093h,09eh,08dh,0dfh,09bh,09ah,0dfh,0a6h,09eh,087h	; 5617
	defb 09ch,097h,096h,093h,0eah,091h,0d1h,0f5h	; 5627
; objeto 30: Un collar de Uxmal.
	defb 0aah,091h,0dfh,09ch,090h,093h,093h,09eh,08dh,0dfh,09bh,09ah,0dfh,0aah,087h,092h	; 562f
	defb 09eh,093h,0d1h,0f5h	; 563f
; objeto 31: Un collar de Bonampak.
	defb 0aah,091h,0dfh,09ch,090h,093h,093h,09eh,08dh,0dfh,09bh,09ah,0dfh,0bdh,090h,091h	; 5643
	defb 09eh,092h,08fh,09eh,094h,0d1h,0f5h	; 5653
; objeto 32: Un collar de Palenque.
	defb 0aah,091h,0dfh,09ch,090h,093h,093h,09eh,08dh,0dfh,09bh,09ah,0dfh,0afh,09eh,093h	; 565a
	defb 09ah,091h,08eh,08ah,09ah,0d1h,0f5h	; 566a
; objeto 33: Un collar de Uaxactun.
	defb 0aah,091h,0dfh,09ch,090h,093h,093h,09eh,08dh,0dfh,09bh,09ah,0dfh,0aah,09eh,087h	; 5671
	defb 09eh,09ch,08bh,08ah,091h,0d1h,0f5h	; 5681
; objeto 34: Una estatua de piedra.
	defb 0aah,091h,09eh,0dfh,09ah,08ch,08bh,09eh,08bh,08ah,09eh,0dfh,09bh,09ah,0dfh,08fh	; 5688
	defb 096h,09ah,09bh,08dh,09eh,0d1h,0f5h	; 5698
; objeto 35: Una estera.
	defb 0aah,091h,09eh,0dfh,09ah,08ch,08bh,09ah,08dh,09eh,0d1h,0f5h	; 569f
; objeto 36: Un cascabel.
	defb 0aah,091h,0dfh,09ch,09eh,08ch,09ch,09eh,09dh,09ah,093h,0d1h,0f5h	; 56ab
; objeto 37: Un paquete.
	defb 0aah,091h,0dfh,08fh,09eh,08eh,08ah,09ah,08bh,09ah,0d1h,0f5h	; 56b8
; objeto 38: Una barra de hierro.
	defb 0aah,091h,09eh,0dfh,09dh,09eh,08dh,08dh,09eh,0dfh,09bh,09ah,0dfh,097h,096h,09ah	; 56c4
	defb 08dh,08dh,090h,0d1h,0f5h	; 56d4
; objeto 39: Una figurilla de Jade.
	defb 0aah,091h,09eh,0dfh,099h,096h,098h,08ah,08dh,096h,093h,093h,09eh,0dfh,09bh,09ah	; 56d9
	defb 0dfh,0b5h,09eh,09bh,09ah,0d1h,0f5h	; 56e9
; objeto 40: Una serpiente aplastada.
	defb 0aah,091h,09eh,0dfh,08ch,09ah,08dh,08fh,096h,09ah,091h,08bh,09ah,0dfh,09eh,08fh	; 56f0
	defb 093h,09eh,08ch,08bh,09eh,09bh,09eh,0d1h,0f5h	; 5700
; objeto 41: Un papel.
	defb 0aah,091h,0dfh,08fh,09eh,08fh,09ah,093h,0d1h,0f5h	; 5709
; objeto 42: Un cadáver.
	defb 0aah,091h,0dfh,09ch,09eh,09bh,0eah,089h,09ah,08dh,0d1h,0f5h	; 5713
; objeto 43: Un loro.
	defb 0aah,091h,0dfh,093h,090h,08dh,090h,0d1h,0f5h	; 571f
; objeto 44: Una puerta
	defb 0aah,091h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0f5h	; 5728
; objeto 45: agua
	defb 09eh,098h,08ah,09eh,0f5h	; 5733
; objeto 46: ron
	defb 08dh,090h,091h,0f5h	; 5738
; objeto 47: tequila
	defb 08bh,09ah,08eh,08ah,096h,093h,09eh,0f5h	; 573c
; objeto 48: whisky
	defb 088h,097h,096h,08ch,094h,086h,0f5h	; 5744
; objeto 49: petróleo
	defb 08fh,09ah,08bh,08dh,0e7h,093h,09ah,090h,0f5h	; 574b
; objeto 50: elixir
	defb 09ah,093h,096h,087h,096h,08dh,0f5h	; 5754

; ===== LOS OBJETOS: donde esta cada texto =====
DATA_nombres_de_objetos:
; donde empieza cada uno
	defw 054cch,054e2h,054ech,054edh,054f8h,05504h,05511h,05512h	; 575b
	defw 0551ch,05527h,05533h,0553dh,05555h,05562h,0556dh,0557eh	; 576b
	defw 0558ah,05598h,05599h,055a4h,055b1h,055bbh,055cah,055d6h	; 577b
	defw 055e0h,055ech,055f8h,05602h,0560dh,05617h,0562fh,05643h	; 578b
	defw 0565ah,05671h,05688h,0569fh,056abh,056b8h,056c4h,056d9h	; 579b
	defw 056f0h,05709h,05713h,0571fh,05728h,05733h,05738h,0573ch	; 57ab
	defw 05744h,0574bh,05754h	; 57bb

; ===== LAS LOCALIDADES: los textos, con los bits al reves =====
DATA_localidades_0:
; localidad 0: DIOSA de COZUMEL - Parte II /  / Para jugar debes cargar una posición. / 
	defb 0bbh,0b6h,0b0h,0ach,0beh,07ch,0bch,0b0h,0a5h,0aah,0b2h,0bah,0b3h,0dfh,0d2h,0dfh	; 57c1
	defb 0afh,06eh,08bh,072h,0b6h,0b6h,0f2h,0f2h,0afh,06eh,074h,095h,08ah,098h,06eh,0dfh	; 57d1
	defb 044h,09dh,06fh,0dfh,09ch,06eh,098h,06eh,0dfh,058h,074h,08fh,05ch,050h,04eh,091h	; 57e1
	defb 0d1h,0f2h,0f5h	; 57f1
; localidad 1: Bifurcación
	defb 0bdh,096h,099h,054h,09ch,065h,04eh,091h,0f5h	; 57f4
; localidad 2: Senda tortuosa
	defb 0ach,06ah,09bh,074h,08bh,06bh,017h,05ch,09eh,0f5h	; 57fd
; localidad 3: Senda tortuosa
	defb 0ach,06ah,09bh,074h,08bh,06bh,017h,05ch,09eh,0f5h	; 5807
; localidad 4: Senda tortuosa
	defb 0ach,06ah,09bh,074h,08bh,06bh,017h,05ch,09eh,0f5h	; 5811
; localidad 5: Frente al templo
	defb 0b9h,08dh,076h,072h,06dh,0dfh,053h,03ah,093h,090h,0f5h	; 581b
; localidad 6: Pórtico interior
	defb 0afh,0e7h,08dh,05ah,09ch,073h,063h,08bh,071h,096h,06bh,0f5h	; 5826
; localidad 7: Ala oeste
	defb 0beh,093h,074h,090h,06fh,053h,0f5h	; 5832
; localidad 8: Ala este
	defb 0beh,047h,078h,09ah,0f5h	; 5839
; localidad 9: Sepulcro
	defb 0ach,09ah,056h,093h,09ch,03dh,0f5h	; 583e
; localidad 10: La Diosa
	defb 0b3h,074h,0bbh,096h,05ch,09eh,0f5h	; 5845
; localidad 11: Despacho
	defb 0bbh,06fh,08fh,065h,02bh,0f5h	; 584c
; localidad 12: Camino al Cedral
	defb 0bch,05dh,063h,073h,06dh,0dfh,0bch,052h,08dh,06dh,0f5h	; 5852
; localidad 13: Salón
	defb 0ach,06dh,004h,0f5h	; 585d
; localidad 14: Calle
	defb 0bch,06dh,042h,0f5h	; 5861
; localidad 15: Porche de casa
	defb 0afh,06bh,03ch,09ah,07ch,09ch,069h,09eh,0f5h	; 5865
; localidad 16: Patio
	defb 0afh,09eh,05ah,090h,0f5h	; 586e
; localidad 17: Camino a la hacienda
	defb 0bch,05dh,063h,073h,09eh,079h,097h,065h,096h,06ah,00bh,0f5h	; 5873
; localidad 18: Calle
	defb 0bch,06dh,042h,0f5h	; 587f
; localidad 19: Casa
	defb 0bch,069h,09eh,0f5h	; 5883
; localidad 20: Calle
	defb 0bch,06dh,042h,0f5h	; 5887
; localidad 21: Embarcadero
	defb 0bah,02ch,06eh,09ch,06ch,071h,090h,0f5h	; 588b
; localidad 22: La Yucatana
	defb 0b3h,074h,0a6h,08ah,09ch,09eh,08bh,066h,09eh,0f5h	; 5893
; localidad 23: Camino al Cedral
	defb 0bch,05dh,063h,073h,06dh,0dfh,0bch,052h,08dh,06dh,0f5h	; 589d
; localidad 24: Camino del sur
	defb 0bch,05dh,063h,090h,07fh,08ch,054h,0f5h	; 58a8
; localidad 25: Encima de un árbol
	defb 035h,02fh,021h,07ch,08ah,070h,0eah,08dh,09dh,04ah,0f5h	; 58b0
; localidad 26: Al lado de la roca
	defb 0beh,04fh,093h,06ch,07dh,093h,074h,03dh,09ch,09eh,0f5h	; 58bb
; localidad 27: ¡BOOM! / 
	defb 0eeh,0bdh,0b0h,0b0h,0b2h,0deh,0f2h,0f5h	; 58c6
; localidad 28: Estás muerto. / 
	defb 0bah,04dh,015h,0dfh,041h,071h,08bh,048h,0f2h,0f5h	; 58ce
; localidad 29: Estás perdido en la selva
	defb 0bah,04dh,015h,009h,071h,09bh,059h,073h,06ah,079h,08ch,05eh,089h,09eh,0f5h	; 58d8
; localidad 30: Llegas a una bifurcación en medio de la lujuriosa selva. Al norte queda San Marcos, hacia el suroeste parte el camino a El Cedral y al
; sureste se interna en la maleza un pequeño sendero
	defb 0b3h,042h,098h,075h,074h,058h,074h,032h,099h,054h,09ch,065h,04eh,070h,09ah,070h	; 58e7
	defb 092h,052h,096h,07dh,093h,074h,000h,095h,054h,096h,05ch,074h,08ch,05eh,089h,09eh	; 58f7
	defb 061h,0beh,04fh,091h,06bh,08bh,072h,060h,052h,074h,01bh,070h,0b2h,06eh,068h,08ch	; 5907
	defb 064h,097h,065h,040h,07bh,08ch,054h,090h,06fh,08bh,072h,08fh,06eh,053h,07bh,09ch	; 5917
	defb 05dh,063h,073h,074h,0bah,04fh,0bch,052h,08dh,06dh,0dfh,05fh,06dh,013h,054h,06fh	; 5927
	defb 08bh,072h,08ch,072h,063h,08bh,071h,091h,074h,06ah,079h,092h,06dh,014h,074h,08ah	; 5937
	defb 070h,012h,060h,025h,073h,08ch,06ah,09bh,071h,090h,0f5h	; 5947
; localidad 31: El sendero, estrecho y retorcido, está casi invadido por la selva. Un olor a madera húmeda y en descomposición impregna el ambiente. Hace
; mucho calor
	defb 0bah,04fh,08ch,06ah,09bh,071h,090h,0d3h,078h,051h,03ch,073h,05fh,051h,08bh,06bh	; 5952
	defb 09ch,059h,090h,0d3h,078h,0eah,0dfh,09ch,069h,038h,063h,089h,06ch,059h,073h,08fh	; 5962
	defb 06bh,079h,08ch,05eh,089h,09eh,061h,0aah,070h,04ah,06bh,0dfh,074h,092h,06ch,071h	; 5972
	defb 074h,097h,0e6h,092h,052h,074h,05fh,09ah,070h,09bh,06fh,068h,03ah,05ch,050h,04eh	; 5982
	defb 070h,096h,03ah,051h,098h,091h,09eh,07bh,05dh,032h,076h,09ah,061h,0b7h,065h,072h	; 5992
	defb 041h,03ch,073h,09ch,06dh,06bh,0f5h	; 59a2
; localidad 32: Continúas en el estrechísimo sendero de la selva tropical, sólo acompañado por el canto de desconocidos pájaros. El suelo está cubierto de
; pegajosos charcos de lodo
	defb 0bch,05bh,08bh,063h,0e6h,075h,06ah,07bh,06fh,062h,09ah,03ch,0e8h,027h,092h,073h	; 59a9
	defb 08ch,06ah,09bh,071h,07dh,093h,074h,08ch,05eh,089h,074h,062h,090h,08fh,050h,06dh	; 59b9
	defb 064h,08ch,0e7h,093h,073h,09eh,068h,03ah,09eh,0e5h,06ch,073h,08fh,06bh,07bh,09ch	; 59c9
	defb 066h,08bh,07dh,09bh,06fh,068h,091h,019h,059h,077h,08fh,0eah,095h,06eh,05ch,061h	; 59d9
	defb 0bah,04fh,03fh,05eh,090h,078h,0eah,0dfh,045h,032h,071h,08bh,07dh,08fh,037h,030h	; 59e9
	defb 05ch,077h,03ch,06eh,068h,08ch,07ch,093h,090h,005h,0f5h	; 59f9
; localidad 33: El calor es sofocante y la vegetación casi obstruye el camino. Es muy difícil avanzar. Ruidos de todas clases de bichos llenan el ambiente
	defb 0bah,04fh,09ch,06dh,06bh,0dfh,06fh,013h,090h,099h,019h,066h,08bh,072h,086h,079h	; 5a04
	defb 089h,037h,01ch,065h,04eh,070h,09ch,069h,038h,00dh,08ch,062h,08ah,086h,09ah,07bh	; 5a14
	defb 09ch,05dh,063h,090h,061h,0bah,08ch,0dfh,041h,05fh,02eh,099h,0e8h,02fh,04fh,022h	; 5a24
	defb 066h,085h,06eh,061h,0adh,08ah,059h,05ch,07ch,02dh,09bh,075h,006h,069h,06fh,07ch	; 5a34
	defb 09dh,050h,097h,077h,057h,06ah,066h,07bh,05dh,032h,076h,09ah,0f5h	; 5a44
; localidad 34: El estrecho sendero termina en un amplio claro rodeado por la selva. Frente a ti, y armonizando perfectamente con su entorno, se encuentra un
; templete Maya
	defb 0bah,093h,078h,051h,03ch,073h,08ch,06ah,09bh,071h,073h,08bh,071h,092h,063h,074h	; 5a51
	defb 09ah,070h,08ah,070h,05dh,08fh,011h,073h,006h,06eh,073h,03dh,044h,06ch,073h,08fh	; 5a61
	defb 06bh,079h,08ch,05eh,089h,09eh,061h,0b9h,08dh,076h,072h,074h,05ah,064h,05fh,06eh	; 5a71
	defb 092h,05bh,096h,085h,066h,09bh,073h,08fh,071h,099h,008h,08bh,05dh,076h,072h,068h	; 5a81
	defb 070h,03fh,0dfh,076h,06bh,091h,090h,064h,08ch,072h,06ah,045h,076h,08dh,074h,08ah	; 5a91
	defb 070h,053h,03ah,042h,08bh,072h,0b2h,09eh,086h,09eh,0f5h	; 5aa1
; localidad 35: En el pórtico interior hay una suave penumbra, el techo es bastante bajo y muy deteriorado. A ambos lados, oscuras entradas presagian
; misterio
	defb 035h,07bh,08fh,0e7h,08dh,05ah,09ch,073h,063h,08bh,071h,096h,06bh,01dh,09eh,05fh	; 5aac
	defb 058h,074h,03fh,022h,072h,08fh,06ah,08ah,02ch,08dh,09eh,0d3h,07bh,053h,03ch,073h	; 5abc
	defb 06fh,0dfh,09dh,069h,08bh,066h,08bh,072h,09dh,030h,073h,05fh,041h,05fh,044h,08bh	; 5acc
	defb 071h,096h,06bh,06ch,090h,061h,0beh,0dfh,05dh,09dh,077h,093h,06ch,05ch,064h,05ch	; 5adc
	defb 09ch,054h,075h,076h,08dh,06ch,075h,08fh,08dh,06fh,09eh,098h,040h,070h,092h,096h	; 5aec
	defb 04dh,071h,096h,090h,0f5h	; 5afc
; localidad 36: La mortecina luz crea sombras fantasmagóricas en las húmedas paredes de la cámara. Hay un altar central y varios cascotes
	defb 0b3h,074h,092h,06bh,053h,09ch,063h,074h,000h,085h,0dfh,09ch,051h,074h,08ch,090h	; 5b01
	defb 02ch,08dh,075h,099h,066h,08bh,069h,021h,098h,0e7h,08dh,050h,075h,09ah,070h,093h	; 5b11
	defb 075h,097h,0e6h,092h,052h,075h,08fh,06eh,052h,06fh,07ch,093h,074h,09ch,0eah,092h	; 5b21
	defb 06eh,09eh,061h,0b7h,09eh,05fh,08ah,070h,06dh,08bh,06eh,0dfh,09ch,076h,08dh,06dh	; 5b31
	defb 0dfh,05fh,089h,06eh,096h,077h,09ch,069h,068h,08bh,06fh,0f5h	; 5b41
; localidad 37: La parpadeante luz te deja ver una estancia presidida por una tumba
	defb 0b3h,074h,08fh,06eh,08fh,06ch,09ah,066h,08bh,072h,000h,085h,026h,072h,044h,095h	; 5b4d
	defb 074h,089h,071h,0dfh,058h,09eh,078h,066h,02fh,074h,08fh,08dh,06fh,059h,059h,074h	; 5b5d
	defb 08fh,06bh,0dfh,058h,074h,017h,02ch,09eh,0f5h	; 5b6d
; localidad 38: La cámara sepulcral alberga el cuerpo incorrupto de la Diosa del Amor
	defb 0b3h,074h,09ch,0eah,092h,06eh,074h,08ch,09ah,056h,093h,09ch,08dh,06dh,0dfh,06dh	; 5b76
	defb 09dh,071h,098h,09eh,07bh,045h,071h,08fh,073h,063h,09ch,06bh,01ah,08fh,08bh,07dh	; 5b86
	defb 093h,074h,0bbh,096h,05ch,09eh,07fh,0beh,092h,06bh,0f5h	; 5b96
; localidad 39: Miras fijamente a la hermosa cara de la diosa. Con una dulce sonrisa, ella te pregunta: "¿Quieres volver o te alejas de mi?"
	defb 0b2h,03eh,075h,099h,096h,095h,05dh,076h,072h,09eh,079h,097h,071h,092h,05ch,074h	; 5ba1
	defb 09ch,06eh,09eh,07ch,093h,074h,02eh,05ch,09eh,061h,0bch,090h,070h,058h,074h,09bh	; 5bb1
	defb 01fh,09ch,072h,08ch,05bh,08dh,036h,09eh,064h,05eh,093h,074h,08bh,072h,08fh,051h	; 5bc1
	defb 098h,058h,08bh,09eh,0c5h,0dfh,0ddh,0edh,0aeh,08ah,096h,071h,06fh,0dfh,089h,04ah	; 5bd1
	defb 089h,071h,0dfh,073h,08bh,072h,06dh,09ah,095h,069h,07ch,092h,096h,0c0h,0ddh,0f5h	; 5be1
; localidad 40: Te encuentras en el despacho del contrabandista Big Turk. Lo tiene bien decorado gracias a sus ilícitas ganancias
	defb 0abh,072h,06ah,045h,076h,08dh,075h,06ah,07bh,09bh,06fh,08fh,065h,02bh,07fh,068h	; 5bf1
	defb 091h,062h,067h,066h,02eh,04dh,074h,0bdh,024h,0dfh,0abh,054h,094h,061h,0b3h,073h	; 5c01
	defb 05ah,06ah,072h,032h,09ah,070h,044h,09ch,06bh,06ch,073h,098h,08dh,065h,096h,075h	; 5c11
	defb 074h,03fh,08ch,0dfh,096h,093h,0e8h,09ch,049h,075h,098h,066h,066h,02fh,069h,0f5h	; 5c21
; localidad 41: El camino principal de la isla está solitario. Pero entre el murmullo de las hojas de los frondosos árboles y el canto de las abundantes aves
; te llegan ruidos de un lugar habitado
	defb 0bah,04fh,09ch,05dh,063h,073h,08fh,08dh,063h,02fh,08fh,06dh,07ch,093h,074h,036h	; 5c31
	defb 047h,078h,0eah,013h,04ah,049h,06eh,096h,090h,061h,0afh,071h,073h,076h,051h,07bh	; 5c41
	defb 092h,054h,041h,057h,07dh,093h,075h,02bh,095h,069h,07ch,093h,077h,023h,05bh,09bh	; 5c51
	defb 05ch,077h,0eah,08dh,09dh,04ah,06fh,0dfh,086h,07bh,09ch,066h,08bh,07dh,093h,075h	; 5c61
	defb 067h,058h,09bh,066h,08bh,06fh,0dfh,022h,06fh,026h,072h,057h,037h,09eh,070h,01ah	; 5c71
	defb 059h,05ch,07ch,08ah,070h,000h,098h,06eh,01dh,067h,049h,06ch,090h,0f5h	; 5c81
; localidad 42: Estás en el gran salón de la casa, cerca a un gran aparador. La puerta que conduce al despacho queda al norte
	defb 0bah,04dh,015h,0dfh,06ah,07bh,098h,08dh,09eh,070h,08ch,06dh,004h,07ch,093h,074h	; 5c8f
	defb 09ch,069h,09eh,064h,09ch,071h,09ch,074h,074h,08ah,070h,098h,08dh,09eh,070h,09eh	; 5c9f
	defb 08fh,06eh,06ch,06bh,061h,0b3h,074h,056h,071h,08bh,074h,060h,072h,068h,091h,010h	; 5caf
	defb 09ch,072h,06dh,0dfh,09bh,06fh,08fh,065h,097h,073h,060h,052h,074h,06dh,020h,06bh	; 5cbf
	defb 053h,0f5h	; 5ccf
; localidad 43: Estás en la calle de entrada a El Cedral, que se prolonga hacia el sur. Al norte queda el camino de la selva. Al este queda el porche de una
; casa
	defb 0bah,04dh,015h,0dfh,06ah,079h,09ch,06dh,042h,07ch,076h,08dh,06ch,074h,074h,0bah	; 5cd1
	defb 04fh,0bch,052h,08dh,06dh,064h,060h,072h,08ch,072h,08fh,08dh,04ah,05bh,098h,074h	; 5ce1
	defb 097h,065h,040h,07bh,08ch,054h,061h,0beh,04fh,091h,06bh,08bh,072h,060h,052h,09eh	; 5cf1
	defb 07bh,09ch,05dh,063h,07dh,093h,074h,08ch,05eh,089h,09eh,061h,0beh,093h,078h,072h	; 5d01
	defb 060h,052h,09eh,07bh,08fh,06bh,03ch,09ah,07ch,058h,074h,09ch,069h,09eh,0f5h	; 5d11
; localidad 44: Estás en el porche de la más alejada casa del pueblo. Ventanas y puerta están firmemente cerradas
	defb 0bah,04dh,015h,0dfh,06ah,07bh,08fh,06bh,03ch,09ah,07ch,093h,074h,092h,015h,0dfh	; 5d20
	defb 06dh,09ah,095h,06ch,074h,09ch,069h,09eh,07fh,056h,09ah,034h,090h,061h,0a9h,076h	; 5d30
	defb 066h,075h,05fh,056h,071h,08bh,09eh,078h,0eah,070h,099h,03eh,092h,002h,076h,072h	; 5d40
	defb 09ch,071h,08dh,06ch,069h,0f5h	; 5d50
; localidad 45: En realidad, el patio de la hacienda sirve de lugar de reunión para los matones que protegen al propietario y a sus turbios negocios
	defb 0bah,070h,051h,06dh,059h,06ch,0d3h,07bh,016h,05ah,07dh,093h,074h,097h,065h,096h	; 5d56
	defb 06ah,09bh,074h,08ch,03eh,089h,09ah,07ch,000h,098h,06eh,07ch,051h,058h,04eh,070h	; 5d66
	defb 08fh,06eh,074h,093h,077h,021h,08bh,05bh,06fh,0dfh,060h,072h,08fh,03dh,053h,098h	; 5d76
	defb 09ah,070h,06dh,009h,03dh,018h,01ch,06eh,096h,073h,05fh,074h,03fh,08ch,026h,054h	; 5d86
	defb 032h,077h,091h,037h,090h,02fh,05ch,0f5h	; 5d96
; localidad 46: El camino vecinal comunica el pueblo con la hacienda de uno de los hombres más ricos de Cozumel
	defb 0bah,04fh,09ch,05dh,063h,073h,089h,008h,063h,06dh,0dfh,068h,092h,058h,050h,09eh	; 5d9e
	defb 07bh,056h,09ah,034h,073h,068h,091h,079h,097h,065h,096h,06ah,00bh,07ch,058h,07dh	; 5dae
	defb 093h,077h,02bh,02ch,08dh,06fh,031h,015h,0dfh,08dh,096h,068h,08ch,07ch,0bch,090h	; 5dbe
	defb 085h,08ah,092h,05eh,0f5h	; 5dce
; localidad 47: El Cedral es un pueblo donde se respira un aire de actividad, aventura y comercio ilegal. Desde ésta parte de la calle sale un camino hacia
; el Oeste
	defb 0bah,04fh,0bch,052h,08dh,06dh,0dfh,06fh,0dfh,08ah,070h,056h,09ah,034h,073h,09bh	; 5dd3
	defb 05bh,09bh,072h,08ch,072h,08dh,06fh,08fh,03eh,074h,08ah,070h,09eh,096h,051h,07ch	; 5de3
	defb 065h,05ah,089h,059h,06ch,064h,022h,076h,054h,074h,05fh,068h,092h,071h,02fh,073h	; 5df3
	defb 096h,042h,098h,06dh,061h,0bbh,06fh,09bh,072h,0e9h,04dh,074h,08fh,06eh,053h,07ch	; 5e03
	defb 093h,074h,09ch,06dh,093h,072h,08ch,06dh,072h,08ah,070h,09ch,05dh,063h,073h,097h	; 5e13
	defb 065h,040h,07bh,0b0h,06fh,053h,0f5h	; 5e23
; localidad 48: Entras en la casa del dueño del barco. Las decoradas paredes hablan de una vida dedicada al mar
	defb 035h,062h,075h,06ah,079h,09ch,069h,09eh,07fh,010h,025h,090h,07fh,09dh,06eh,068h	; 5e2a
	defb 061h,0b3h,075h,044h,09ch,06bh,06ch,075h,08fh,06eh,052h,06fh,01dh,067h,093h,066h	; 5e3a
	defb 07ch,058h,074h,089h,059h,074h,09bh,052h,050h,06ch,074h,06dh,031h,06eh,0f5h	; 5e4a
; localidad 49: Estás al final de la calle central, muy cerca oyes el ruido del mar
	defb 0bah,04dh,015h,0dfh,06dh,0dfh,099h,063h,06dh,07ch,093h,074h,09ch,06dh,093h,072h	; 5e59
	defb 09ch,076h,08dh,06dh,064h,041h,05fh,09ch,071h,09ch,074h,090h,086h,06fh,07bh,01ah	; 5e69
	defb 059h,090h,07fh,092h,06eh,0f5h	; 5e79
; localidad 50: El embarcadero del Cedral está limpio y bien cuidado. El mar está tranquilo y a lo lejos se ven barcas de pesca
	defb 0bah,04fh,09ah,02ch,06eh,09ch,06ch,071h,090h,07fh,0bch,052h,08dh,06dh,078h,0eah	; 5e7f
	defb 0dfh,011h,03ah,096h,073h,05fh,032h,09ah,070h,045h,059h,06ch,090h,061h,0bah,04fh	; 5e8f
	defb 092h,06eh,078h,0eah,0dfh,062h,066h,060h,096h,093h,073h,05fh,074h,093h,073h,042h	; 5e9f
	defb 095h,077h,08ch,072h,089h,09ah,070h,09dh,06eh,09ch,069h,07ch,08fh,06fh,09ch,09eh	; 5eaf
	defb 0f5h	; 5ebf
; localidad 51: Estás, por fin, en la barca Yucatana, con el loro Kuill. Fatigado te adormeces mientras te diriges hacia nuevas aventuras...
	defb 0bah,04dh,015h,064h,08fh,06bh,0dfh,099h,063h,064h,06ah,079h,09dh,06eh,09ch,074h	; 5ec0
	defb 0a6h,08ah,09ch,09eh,08bh,066h,09eh,064h,068h,091h,07bh,093h,06bh,073h,0b4h,08ah	; 5ed0
	defb 096h,057h,061h,0b9h,09eh,05ah,098h,06ch,073h,08bh,072h,06ch,06bh,092h,008h,06fh	; 5ee0
	defb 031h,096h,076h,08dh,075h,08bh,072h,09bh,03eh,024h,06fh,01dh,065h,096h,074h,091h	; 5ef0
	defb 08ah,01eh,075h,022h,076h,054h,069h,03bh,0d1h,0f5h	; 5f00
; localidad 52: Estás en el camino del Cedral, rodeado de altos árboles y una seca masa de arbustos y malezas
	defb 0bah,04dh,015h,0dfh,06ah,07bh,09ch,05dh,063h,090h,07fh,0bch,052h,08dh,06dh,064h	; 5f0a
	defb 03dh,044h,06ch,07dh,06dh,08bh,077h,0eah,08dh,09dh,04ah,06fh,0dfh,05fh,058h,074h	; 5f1a
	defb 08ch,008h,074h,092h,069h,09eh,07ch,06eh,09dh,08ah,04dh,077h,05fh,092h,06dh,014h	; 5f2a
	defb 069h,0f5h	; 5f3a
; localidad 53: Estás en el camino que comunica San Marcos con el sur de la isla
	defb 0bah,04dh,015h,0dfh,06ah,07bh,09ch,05dh,063h,073h,060h,072h,068h,092h,058h,050h	; 5f3c
	defb 074h,01bh,070h,0b2h,06eh,09ch,077h,068h,091h,07bh,08ch,054h,07ch,093h,074h,036h	; 5f4c
	defb 047h,0f5h	; 5f5c
; localidad 54: Desde lo alto del árbol puedes ver el pueblo de El Cedral al sur
	defb 0bbh,06fh,09bh,072h,093h,073h,06dh,02dh,07fh,0eah,08dh,09dh,090h,04fh,056h,052h	; 5f5e
	defb 06fh,0dfh,089h,071h,07bh,056h,09ah,034h,07dh,0bah,04fh,0bch,052h,08dh,06dh,0dfh	; 5f6e
	defb 06dh,013h,054h,0f5h	; 5f7e
; localidad 55: Esta zona del camino tiene un aire tétrico y sombrío, debido a la gran roca que domina el paisaje
	defb 0bah,04dh,074h,085h,05bh,09eh,07fh,09ch,05dh,063h,073h,05ah,06ah,072h,08ah,070h	; 5f82
	defb 09eh,03eh,072h,08bh,0e9h,062h,050h,073h,05fh,08ch,090h,02ch,08dh,0e8h,090h,064h	; 5f92
	defb 044h,09dh,059h,073h,09eh,079h,098h,08dh,09eh,070h,03dh,09ch,074h,060h,072h,005h	; 5fa2
	defb 092h,063h,09eh,07bh,016h,036h,030h,09ah,0f5h	; 5fb2

; ===== LAS LOCALIDADES: donde esta cada texto =====
DATA_localidades:
; donde empieza cada uno
	defw 057c1h,057f4h,057fdh,05807h,05811h,0581bh,05826h,05832h	; 5fbb
	defw 05839h,0583eh,05845h,0584ch,05852h,0585dh,05861h,05865h	; 5fcb
	defw 0586eh,05873h,0587fh,05883h,05887h,0588bh,05893h,0589dh	; 5fdb
	defw 058a8h,058b0h,058bbh,058c6h,058ceh,058d8h,058e7h,05952h	; 5feb
	defw 059a9h,05a04h,05a51h,05aach,05b01h,05b4dh,05b76h,05ba1h	; 5ffb
	defw 05bf1h,05c31h,05c8fh,05cd1h,05d20h,05d56h,05d9eh,05dd3h	; 600b
	defw 05e2ah,05e59h,05e7fh,05ec0h,05f0ah,05f3ch,05f5eh,05f82h	; 601b
; desde 0: nada
	defb 0ffh	; 602b
; desde 1: nada
	defb 0ffh	; 602c
; desde 2: nada
	defb 0ffh	; 602d
; desde 3: nada
	defb 0ffh	; 602e
; desde 4: nada
	defb 0ffh	; 602f
; desde 5: nada
	defb 0ffh	; 6030
; desde 6: nada
	defb 0ffh	; 6031
; desde 7: nada
	defb 0ffh	; 6032
; desde 8: nada
	defb 0ffh	; 6033
; desde 9: nada
	defb 0ffh	; 6034
; desde 10: nada
	defb 0ffh	; 6035
; desde 11: nada
	defb 0ffh	; 6036
; desde 12: nada
	defb 0ffh	; 6037
; desde 13: nada
	defb 0ffh	; 6038
; desde 14: nada
	defb 0ffh	; 6039
; desde 15: nada
	defb 0ffh	; 603a
; desde 16: nada
	defb 0ffh	; 603b
; desde 17: nada
	defb 0ffh	; 603c
; desde 18: nada
	defb 0ffh	; 603d
; desde 19: nada
	defb 0ffh	; 603e
; desde 20: nada
	defb 0ffh	; 603f
; desde 21: nada
	defb 0ffh	; 6040
; desde 22: nada
	defb 0ffh	; 6041
; desde 23: nada
	defb 0ffh	; 6042
; desde 24: nada
	defb 0ffh	; 6043
; desde 25: nada
	defb 0ffh	; 6044
; desde 26: nada
	defb 0ffh	; 6045
; desde 27: nada
	defb 0ffh	; 6046
; desde 28: nada
	defb 0ffh	; 6047
; desde 29: nada
	defb 0ffh	; 6048
; desde 30: N a 55, SE a 31, SO a 52, E a 29, O a 29, S a 29
	defb 001h,037h,007h,01fh,008h,034h,003h,01dh,004h,01dh,002h,01dh,0ffh	; 6049
; desde 31: NO a 30, SE a 32, S a 29, N a 29, E a 29, O a 29
	defb 006h,01eh,007h,020h,002h,01dh,001h,01dh,003h,01dh,004h,01dh,0ffh	; 6056
; desde 32: SE a 33, NO a 31, S a 29, N a 29, E a 29, O a 29
	defb 007h,021h,006h,01fh,002h,01dh,001h,01dh,003h,01dh,004h,01dh,0ffh	; 6063
; desde 33: S a 34, NO a 32, N a 29, E a 29, O a 29
	defb 002h,022h,006h,020h,001h,01dh,003h,01dh,004h,01dh,0ffh	; 6070
; desde 34: N a 33, S a 35
	defb 001h,021h,002h,023h,0ffh	; 607b
; desde 35: N a 34, E a 37, O a 36
	defb 001h,022h,003h,025h,004h,024h,0ffh	; 6080
; desde 36: E a 35
	defb 003h,023h,0ffh	; 6087
; desde 37: O a 35
	defb 004h,023h,0ffh	; 608a
; desde 38: SUBE a 37
	defb 009h,025h,0ffh	; 608d
; desde 39: nada
	defb 0ffh	; 6090
; desde 40: S a 42
	defb 002h,02ah,0ffh	; 6091
; desde 41: N a 29, NE a 52, E a 29, S a 43, O a 29
	defb 001h,01dh,005h,034h,003h,01dh,002h,02bh,004h,01dh,0ffh	; 6094
; desde 42: N a 40, S a 45
	defb 001h,028h,002h,02dh,0ffh	; 609f
; desde 43: N a 41, E a 44, S a 47, O a 29
	defb 001h,029h,003h,02ch,002h,02fh,004h,01dh,0ffh	; 60a4
; desde 44: O a 43
	defb 004h,02bh,0ffh	; 60ad
; desde 45: N a 42, E a 46
	defb 001h,02ah,003h,02eh,0ffh	; 60b0
; desde 46: N a 29, E a 47, S a 29, O a 45
	defb 001h,01dh,003h,02fh,002h,01dh,004h,02dh,0ffh	; 60b5
; desde 47: N a 43, E a 48, S a 49, O a 46
	defb 001h,02bh,003h,030h,002h,031h,004h,02eh,0ffh	; 60be
; desde 48: O a 47
	defb 004h,02fh,0ffh	; 60c7
; desde 49: N a 47, E a 29, S a 50, O a 29
	defb 001h,02fh,003h,01dh,002h,032h,004h,01dh,0ffh	; 60ca
; desde 50: N a 49
	defb 001h,031h,0ffh	; 60d3
; desde 51: nada
	defb 0ffh	; 60d6
; desde 52: NE a 30, S a 29, N a 29, E a 29, O a 29, SO a 41
	defb 005h,01eh,002h,01dh,001h,01dh,003h,01dh,004h,01dh,008h,029h,0ffh	; 60d7
; desde 53: S a 55, O a 29, N a 53, E a 29
	defb 002h,037h,004h,01dh,001h,035h,003h,01dh,0ffh	; 60e4
; desde 54: BAJA a 52
	defb 00ah,034h,0ffh	; 60ed
; desde 55: S a 30, O a 29, N a 53, E a 29
	defb 002h,01eh,004h,01dh,001h,035h,003h,01dh,0ffh	; 60f0

; ===== LAS CONEXIONES: palabra y localidad =====
DATA_conexiones:
; donde empieza la de cada localidad
	defw 0602bh,0602ch,0602dh,0602eh,0602fh,06030h,06031h,06032h	; 60f9
	defw 06033h,06034h,06035h,06036h,06037h,06038h,06039h,0603ah	; 6109
	defw 0603bh,0603ch,0603dh,0603eh,0603fh,06040h,06041h,06042h	; 6119
	defw 06043h,06044h,06045h,06046h,06047h,06048h,06049h,06056h	; 6129
	defw 06063h,06070h,0607bh,06080h,06087h,0608ah,0608dh,06090h	; 6139
	defw 06091h,06094h,0609fh,060a4h,060adh,060b0h,060b5h,060beh	; 6149
	defw 060c7h,060cah,060d3h,060d6h,060d7h,060e4h,060edh,060f0h	; 6159

; ===== EL NOMBRE Y EL ADJETIVO DE CADA OBJETO =====
DATA_palabras_de_objetos:
	defb 032h,0ffh	; 6169
	defb 033h,0ffh	; 616b
	defb 0ffh,0ffh	; 616d
	defb 0ffh,0ffh	; 616f
	defb 032h,0ffh	; 6171
	defb 034h,0ffh	; 6173
	defb 048h,0ffh	; 6175
	defb 036h,0ffh	; 6177
	defb 040h,0ffh	; 6179
	defb 041h,0ffh	; 617b
	defb 042h,0ffh	; 617d
	defb 043h,0ffh	; 617f
	defb 044h,0ffh	; 6181
	defb 045h,0ffh	; 6183
	defb 046h,0ffh	; 6185
	defb 047h,0ffh	; 6187
	defb 05ah,0ffh	; 6189
	defb 05ah,0ffh	; 618b
	defb 038h,0ffh	; 618d
	defb 039h,0ffh	; 618f
	defb 03bh,0ffh	; 6191
	defb 03ah,0ffh	; 6193
	defb 03ah,0ffh	; 6195
	defb 04bh,0ffh	; 6197
	defb 04eh,0ffh	; 6199
	defb 04fh,0ffh	; 619b
	defb 050h,0ffh	; 619d
	defb 058h,0ffh	; 619f
	defb 0a9h,0ffh	; 61a1
	defb 052h,003h	; 61a3
	defb 052h,006h	; 61a5
	defb 052h,002h	; 61a7
	defb 052h,005h	; 61a9
	defb 052h,004h	; 61ab
	defb 098h,0ffh	; 61ad
	defb 054h,0ffh	; 61af
	defb 055h,0ffh	; 61b1
	defb 057h,0ffh	; 61b3
	defb 051h,0ffh	; 61b5
	defb 053h,0ffh	; 61b7
	defb 059h,0ffh	; 61b9
	defb 050h,0ffh	; 61bb
	defb 06bh,0ffh	; 61bd
	defb 01bh,0ffh	; 61bf
	defb 067h,0ffh	; 61c1
	defb 03fh,0ffh	; 61c3
	defb 03ch,0ffh	; 61c5
	defb 03dh,0ffh	; 61c7
	defb 03eh,0ffh	; 61c9
	defb 049h,0ffh	; 61cb
	defb 0a1h,0ffh	; 61cd

; ===== LO QUE PESA: bit 6, guarda cosas; bit 7, se puede poner =====
DATA_pesos:
	defb 009h,041h,041h,07fh,009h,006h,001h,001h,086h,006h,006h,081h,001h,001h,001h,081h	; 61cf
	defb 001h,001h,005h,081h,001h,001h,001h,001h,081h,083h,001h,043h,07fh,081h,081h,081h	; 61df
	defb 081h,081h,03fh,003h,001h,001h,00ah,007h,001h,001h,03fh,001h,041h,001h,001h,001h	; 61ef
	defb 001h,001h,001h	; 61ff

; ===== LAS DIECISEIS CLASES DE CADA OBJETO, que pone el autor y mira HASAT (solo en la version 2) =====
DATA_clases_de_objetos:
; 0: la 3, la 14
; 1: la 0, la 1, la 3, la 7, la 14
; 3: la 14
; 4: la 3, la 10, la 12, la 14
; 5: la 3, la 7, la 10, la 12
; 6: la 10, la 12
; 7: la 7, la 10, la 14
; 8: la 1, la 12
; 9: la 12, la 13, la 14
; 10: la 12, la 13, la 14
; 11: la 1, la 7, la 14, la 15
; 12: la 7, la 8, la 12, la 14
; 13: la 7, la 8, la 12, la 14
; 14: la 7, la 12, la 15
; 15: la 1, la 12, la 14
; 16: la 0, la 7, la 12, la 14
; 17: la 0, la 7, la 12, la 14
; 18: la 13, la 14
; 19: la 0, la 7, la 14
; 20: la 0, la 7
; 21: la 1, la 14, la 15
; 22: la 1, la 14
; 23: la 0, la 7, la 14
; 24: la 1, la 12
; 25: la 1, la 15
; 26: la 0, la 1, la 7, la 14
; 27: la 3
; 28: la 12, la 14
; 29: la 0, la 14
; 30: la 0, la 14
; 31: la 0, la 14
; 32: la 0, la 14
; 33: la 0, la 14
; 35: la 1
; 36: la 0, la 7, la 14
; 37: la 14
; 38: la 13
; 40: la 1, la 8, la 11
; 41: la 0, la 1, la 7, la 14
; 42: la 14
; 43: la 7, la 14
; 45: la 9, la 14
; 46: la 1, la 2, la 9, la 14
; 47: la 1, la 2, la 9
; 48: la 1, la 2, la 9, la 14
; 49: la 1, la 9, la 11, la 12, la 14
; 50: la 9, la 14
	defb 040h,008h	; 6202
	defb 040h,08bh	; 6204
	defb 000h,000h	; 6206
	defb 040h,000h	; 6208
	defb 054h,008h	; 620a
	defb 014h,088h	; 620c
	defb 014h,000h	; 620e
	defb 044h,080h	; 6210
	defb 010h,002h	; 6212
	defb 070h,000h	; 6214
	defb 070h,000h	; 6216
	defb 0c0h,082h	; 6218
	defb 051h,080h	; 621a
	defb 051h,080h	; 621c
	defb 090h,080h	; 621e
	defb 050h,002h	; 6220
	defb 050h,081h	; 6222
	defb 050h,081h	; 6224
	defb 060h,000h	; 6226
	defb 040h,081h	; 6228
	defb 000h,081h	; 622a
	defb 0c0h,002h	; 622c
	defb 040h,002h	; 622e
	defb 040h,081h	; 6230
	defb 010h,002h	; 6232
	defb 080h,002h	; 6234
	defb 040h,083h	; 6236
	defb 000h,008h	; 6238
	defb 050h,000h	; 623a
	defb 040h,001h	; 623c
	defb 040h,001h	; 623e
	defb 040h,001h	; 6240
	defb 040h,001h	; 6242
	defb 040h,001h	; 6244
	defb 000h,000h	; 6246
	defb 000h,002h	; 6248
	defb 040h,081h	; 624a
	defb 040h,000h	; 624c
	defb 020h,000h	; 624e
	defb 000h,000h	; 6250
	defb 009h,002h	; 6252
	defb 040h,083h	; 6254
	defb 040h,000h	; 6256
	defb 040h,080h	; 6258
	defb 000h,000h	; 625a
	defb 042h,000h	; 625c
	defb 042h,006h	; 625e
	defb 002h,006h	; 6260
	defb 042h,006h	; 6262
	defb 05ah,002h	; 6264
	defb 042h,000h	; 6266

; ===== DONDE EMPIEZA CADA OBJETO: 252 en ninguna parte, 253 puesto, 254 encima =====
DATA_donde_empiezan:
; 0 Un quinqué encendido.: en ninguna parte
; 1 Un sobre.: en ninguna parte
; 2 : en ninguna parte
; 3 Un barril.: en ninguna parte
; 4 Un quinqué.: 15
; 5 Una botella.: 16
; 6 : 18
; 7 Un frasco: en ninguna parte
; 8 Una manta.: 15
; 9 Un machete.: 17
; 10 Un rifle.: 17
; 11 Unos pantalones cortos.: en ninguna parte
; 12 Un aguacate.: 16
; 13 Un zapote.: 16
; 14 Unas municiones.: 17
; 15 Un vestido.: 18
; 16 Un chisquero.: 15
; 17 : en ninguna parte
; 18 Un bastón.: 8
; 19 Una sortija.: en ninguna parte
; 20 Una llave: en ninguna parte
; 21 Unos billetes.: en ninguna parte
; 22 Un billete.: en ninguna parte
; 23 Un tapón.: en ninguna parte
; 24 Una camisa.: 18
; 25 Unas botas.: en ninguna parte
; 26 Un papel.: 1
; 27 Una jaula.: en ninguna parte
; 28 Un cajón.: 42
; 29 Un collar de Yaxchilán.: en ninguna parte
; 30 Un collar de Uxmal.: en ninguna parte
; 31 Un collar de Bonampak.: en ninguna parte
; 32 Un collar de Palenque.: 54
; 33 Un collar de Uaxactun.: en ninguna parte
; 34 Una estatua de piedra.: en ninguna parte
; 35 Una estera.: 9
; 36 Un cascabel.: 49
; 37 Un paquete.: 3
; 38 Una barra de hierro.: 23
; 39 Una figurilla de Jade.: en ninguna parte
; 40 Una serpiente aplastada.: en ninguna parte
; 41 Un papel.: en ninguna parte
; 42 Un cadáver.: en ninguna parte
; 43 Un loro.: en ninguna parte
; 44 Una puerta: en ninguna parte
; 45 agua: en ninguna parte
; 46 ron: en ninguna parte
; 47 tequila: en ninguna parte
; 48 whisky: en ninguna parte
; 49 petróleo: en ninguna parte
; 50 elixir: en ninguna parte
	defb 0fch,0fch,0fch,0fch,00fh,010h,012h,0fch,00fh,011h,011h,0fch,010h,010h,011h,012h	; 6268
	defb 00fh,0fch,008h,0fch,0fch,0fch,0fch,0fch,012h,0fch,001h,0fch,02ah,0fch,0fch,0fch	; 6278
	defb 036h,0fch,0fch,009h,031h,003h,017h,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; 6288
	defb 0fch,0fch,0fch,0ffh	; 6298
; 0, _ _: AT 0; RAMLOAD 255; GOTO 0; WINDOW 1; MES 169; QUIT; RAMLOAD 255; PROCESS 11
	defb 000h,000h,03fh,0ffh,025h,000h,04eh,001h,04dh,0a9h,014h,03fh,0ffh,04bh,00bh,0ffh	; 629c
; 0, _ _: AT 0; WINDOW 1; WINAT 0,0; WINSIZE 25,127; CLS; TAB 8; DESC 0; LOAD 0; ATGT 26; CLS; PROCESS 11; RAMSAVE
	defb 000h,000h,04eh,001h,052h,000h,000h,06bh,019h,07fh,01dh,076h,008h,013h,000h,01ah	; 62ac
	defb 000h,002h,01ah,01dh,04bh,00bh,03eh,0ffh	; 62bc
; 0, _ _: AT 0; END
	defb 000h,000h,015h,0ffh	; 62c4
; 0, _ _: ATLT 27; MESSAGE 6; ANYKEY; GOTO 0; END
	defb 003h,01bh,026h,006h,018h,025h,000h,015h,0ffh	; 62c8
; 0, _ _: AT 27; ZERO 252; PICTURE 27; PROCESS 45; WINDOW 0; DISPLAY 0; ANYKEY; WINDOW 7; CLS; WINDOW 1; GOTO 28
	defb 000h,01bh,00bh,0fch,054h,01bh,04bh,02dh,04eh,000h,01ch,000h,018h,04eh,007h,01dh	; 62d1
	defb 04eh,001h,025h,01ch,0ffh	; 62e1
; 0, _ _: AT 27; DESC 27; ANYKEY; GOTO 28
	defb 000h,01bh,013h,01bh,018h,025h,01ch,0ffh	; 62e6
; 0, _ _: AT 28; ZERO 252; PICTURE 28; CLEAR 85; PROCESS 44; WINDOW 7; CLS; WINDOW 0; PROCESS 42; WINDOW 1; END
	defb 000h,01ch,00bh,0fch,054h,01ch,030h,055h,04bh,02ch,04eh,007h,01dh,04eh,000h,04bh	; 62ee
	defb 02ah,04eh,001h,015h,0ffh	; 62fe
; 0, _ _: AT 28; DESC 28; ANYKEY; END
	defb 000h,01ch,013h,01ch,018h,015h,0ffh	; 6303
; 0, _ _: CLEAR 28; NOTZERO 0; ABSENT 0; SET 28
	defb 030h,01ch,00ch,000h,005h,000h,02fh,01ch,0ffh	; 630a
; 0, _ _: COPYFF 38,2; GT 2,29; MINUS 2,26; GT 2,26; CLEAR 2
	defb 07dh,026h,002h,00eh,002h,01dh,032h,002h,01ah,00eh,002h,01ah,030h,002h,0ffh	; 6313
; 0, _ _: AT 13; LET 2,12
	defb 000h,00dh,033h,002h,00ch,0ffh	; 6322
; 0, _ _: ZERO 252; ZERO 28; NOTZERO 2; NOTSAME 2,85; PICTURE @2; PROCESS 44; WINDOW 0; PROCESS 43; COPYFF 2,85; SKIP 2
	defb 00bh,0fch,00bh,01ch,00ch,002h,050h,002h,055h,0d4h,002h,04bh,02ch,04eh,000h,04bh	; 6328
	defb 02bh,07dh,002h,055h,074h,002h,0ffh	; 6338
; 0, _ _: NOTZERO 85; NOTSAME 2,85; PROCESS 45; PROCESS 47
	defb 00ch,055h,050h,002h,055h,04bh,02dh,04bh,02fh,0ffh	; 633f
; 0, _ _: NOTZERO 85; NOTZERO 28; PROCESS 45; PROCESS 47
	defb 00ch,055h,00ch,01ch,04bh,02dh,04bh,02fh,0ffh	; 6349
; 0, _ _: WINDOW 3; PRINTAT 0,0; SYSMESS 115; TAB 0
	defb 04eh,003h,063h,000h,000h,036h,073h,076h,000h,0ffh	; 6352
; 0, _ _: ZERO 28; GT 38,29; LT 38,56; COPYFF 38,2; MINUS 2,29; DESC @2
	defb 00bh,01ch,00eh,026h,01dh,00fh,026h,038h,07dh,026h,002h,032h,002h,01dh,093h,002h	; 635c
	defb 0ffh	; 636c
; 0, _ _: ZERO 28; AT 29; SYSMESS 34
	defb 00bh,01ch,000h,01dh,036h,022h,0ffh	; 636d
; 0, _ _: NOTZERO 28; SYSMESS 5
	defb 00ch,01ch,036h,005h,0ffh	; 6374
; 0, _ _: CLEAR 87; WINDOW 1; NOTZERO 28; SYSMESS 0
	defb 030h,057h,04eh,001h,00ch,01ch,036h,000h,0ffh	; 6379
; 0, _ _: ZERO 28; DESC @38
	defb 00bh,01ch,093h,026h,0ffh	; 6382
; 0, _ _: PROCESS 3
	defb 04bh,003h,0ffh	; 6387
; 0, _ _: PROCESS 1
	defb 04bh,001h,0ffh	; 638a

; ----- proceso 0: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_0:
; _ _
	defb 0ffh,0ffh,09ch,062h	; 638d
; _ _
	defb 0ffh,0ffh,0ach,062h	; 6391
; _ _
	defb 0ffh,0ffh,0c4h,062h	; 6395
; _ _
	defb 0ffh,0ffh,0c8h,062h	; 6399
; _ _
	defb 0ffh,0ffh,0d1h,062h	; 639d
; _ _
	defb 0ffh,0ffh,0e6h,062h	; 63a1
; _ _
	defb 0ffh,0ffh,0eeh,062h	; 63a5
; _ _
	defb 0ffh,0ffh,003h,063h	; 63a9
; _ _
	defb 0ffh,0ffh,00ah,063h	; 63ad
; _ _
	defb 0ffh,0ffh,013h,063h	; 63b1
; _ _
	defb 0ffh,0ffh,022h,063h	; 63b5
; _ _
	defb 0ffh,0ffh,028h,063h	; 63b9
; _ _
	defb 0ffh,0ffh,03fh,063h	; 63bd
; _ _
	defb 0ffh,0ffh,049h,063h	; 63c1
; _ _
	defb 0ffh,0ffh,052h,063h	; 63c5
; _ _
	defb 0ffh,0ffh,05ch,063h	; 63c9
; _ _
	defb 0ffh,0ffh,06dh,063h	; 63cd
; _ _
	defb 0ffh,0ffh,074h,063h	; 63d1
; _ _
	defb 0ffh,0ffh,079h,063h	; 63d5
; _ _
	defb 0ffh,0ffh,082h,063h	; 63d9
; _ _
	defb 0ffh,0ffh,087h,063h	; 63dd
; _ _
	defb 0ffh,0ffh,08ah,063h	; 63e1
; fin del proceso 0
	defb 000h,000h	; 63e5
; 1, _ _: PROCESS 12; MINUS 157,1; EQ 156,6; EQ 157,1; CLEAR 156
	defb 04bh,00ch,032h,09dh,001h,00dh,09ch,006h,00dh,09dh,001h,030h,09ch,0ffh	; 63e7
; 1, _ _: MINUS 162,1; MINUS 172,1; MINUS 152,1; MINUS 70,1; MINUS 77,1; MINUS 143,1
	defb 032h,0a2h,001h,032h,0ach,001h,032h,098h,001h,032h,046h,001h,032h,04dh,001h,032h	; 63f5
	defb 08fh,001h,0ffh	; 6405
; 1, _ _: CARRIED 5; NOTZERO 223; NOTZERO 227; CHANCE 15; SETCO @231; SYSMESS 92; MINUS 227,1; ZERO 227; SETCO 5; SYSMESS 75; PROCESS 40; SYSMESS 51
	defb 008h,005h,00ch,0dfh,00ch,0e3h,00ah,00fh,0b8h,0e7h,036h,05ch,032h,0e3h,001h,00bh	; 6408
	defb 0e3h,038h,005h,036h,04bh,04bh,028h,036h,033h,0ffh	; 6418
; 1, _ _: MINUS 131,1; EQ 131,1; SYSMESS 107; GOTO 28; SET 87; RESTART
	defb 032h,083h,001h,00dh,083h,001h,036h,06bh,025h,01ch,02fh,057h,075h,0ffh	; 6422
; 1, _ _: ISNOTAT 0,252; MINUS 226,1; ZERO 226; SWAP 4,0; PRESENT 4; SYSMESS 118; SET 87; RESTART
	defb 058h,000h,0fch,032h,0e2h,001h,00bh,0e2h,02dh,004h,000h,004h,004h,036h,076h,02fh	; 6430
	defb 057h,075h,0ffh	; 6440
; 1, _ _: PROCESS 4
	defb 04bh,004h,0ffh	; 6443
; 1, _ _: LET 130,144
	defb 033h,082h,090h,0ffh	; 6446
; 1, _ _: CLEAR @130; PLUS 130,5; LT 130,205; SKIP 255
	defb 0b0h,082h,031h,082h,005h,00fh,082h,0cdh,074h,0ffh,0ffh	; 644a
; 1, _ _: PARSE 0; PROCESS 2; REDO
	defb 049h,000h,04bh,002h,06ch,0ffh	; 6455
; 1, _ _: EQ 31,255; PLUS 32,1; CLEAR 31; SKIP 1
	defb 00dh,01fh,0ffh,031h,020h,001h,030h,01fh,074h,001h,0ffh	; 645b
; 1, _ _: PLUS 31,1
	defb 031h,01fh,001h,0ffh	; 6466
; 1, DECIR _: EQ 34,255; NOTAT 34; NOTAT 35; PROCESS 26; ISNDONE; SYSMESS 66; REDO
	defb 00dh,022h,0ffh,001h,022h,001h,023h,04bh,01ah,073h,036h,042h,06ch,0ffh	; 646a
; 1, _ _: WHATO
	defb 064h,0ffh	; 6478
; 1, _ _: GT 33,19; LT 33,33; SYNONYM 89,255
	defb 00eh,021h,013h,00fh,021h,021h,024h,059h,0ffh,0ffh	; 647a
; 1, CóMO _: SYNONYM 110,255
	defb 024h,06eh,0ffh,0ffh	; 6484
; 1, DAR _: HASAT 1; PROCESS 31; COPYFF 210,34; PLUS 34,46
	defb 03ah,001h,04bh,01fh,07dh,0d2h,022h,031h,022h,02eh,0ffh	; 6488
; 1, PON _: PREP 2; HASAT 1; SYNONYM 62,255
	defb 044h,002h,03ah,001h,024h,03eh,0ffh,0ffh	; 6493
; 1, PON _: PREP 2; SYNONYM 83,255
	defb 044h,002h,024h,053h,0ffh,0ffh	; 649b
; 1, _ _: PROCESS 5; ISDONE; REDO
	defb 04bh,005h,072h,06ch,0ffh	; 64a1
; 1, _ _: LT 33,14; AT 29; PROCESS 15; RESTART
	defb 00fh,021h,00eh,000h,01dh,04bh,00fh,075h,0ffh	; 64a6
; 1, _ _: COPYFF 38,2; MOVE 38; COPYFF 2,69; PROCESS 28; RESTART
	defb 07dh,026h,002h,06ah,026h,07dh,002h,045h,04bh,01ch,075h,0ffh	; 64af
; 1, _ _: NEWTEXT; GT 33,13; SYSMESS 8; REDO
	defb 05ch,00eh,021h,00dh,036h,008h,06ch,0ffh	; 64bb
; 1, _ _: SYSMESS 7; LT 33,9; SYSMESS 3
	defb 036h,007h,00fh,021h,009h,036h,003h,0ffh	; 64c3
; 1, _ _: COPYFF 33,2; PLUS 2,161; SYSMESS @2; SYSMESS 4; PROCESS 16; REDO
	defb 07dh,021h,002h,031h,002h,0a1h,0b6h,002h,036h,004h,04bh,010h,06ch,0ffh	; 64cb

; ----- proceso 1: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_1:
; _ _
	defb 0ffh,0ffh,0e7h,063h	; 64d9
; _ _
	defb 0ffh,0ffh,0f5h,063h	; 64dd
; _ _
	defb 0ffh,0ffh,008h,064h	; 64e1
; _ _
	defb 0ffh,0ffh,022h,064h	; 64e5
; _ _
	defb 0ffh,0ffh,030h,064h	; 64e9
; _ _
	defb 0ffh,0ffh,043h,064h	; 64ed
; _ _
	defb 0ffh,0ffh,046h,064h	; 64f1
; _ _
	defb 0ffh,0ffh,04ah,064h	; 64f5
; _ _
	defb 0ffh,0ffh,055h,064h	; 64f9
; _ _
	defb 0ffh,0ffh,05bh,064h	; 64fd
; _ _
	defb 0ffh,0ffh,066h,064h	; 6501
; DECIR _
	defb 059h,0ffh,06ah,064h	; 6505
; _ _
	defb 0ffh,0ffh,078h,064h	; 6509
; _ _
	defb 0ffh,0ffh,07ah,064h	; 650d
; CóMO _
	defb 027h,0ffh,084h,064h	; 6511
; DAR _
	defb 030h,0ffh,088h,064h	; 6515
; PON _
	defb 040h,0ffh,093h,064h	; 6519
; PON _
	defb 040h,0ffh,09bh,064h	; 651d
; _ _
	defb 0ffh,0ffh,0a1h,064h	; 6521
; _ _
	defb 0ffh,0ffh,0a6h,064h	; 6525
; _ _
	defb 0ffh,0ffh,0afh,064h	; 6529
; _ _
	defb 0ffh,0ffh,0bbh,064h	; 652d
; _ _
	defb 0ffh,0ffh,0c3h,064h	; 6531
; _ _
	defb 0ffh,0ffh,0cbh,064h	; 6535
; fin del proceso 1
	defb 000h,000h	; 6539
; 2, _ _: HASAT 87; NEWLINE; SYSMESS 35; DONE
	defb 03ah,057h,034h,036h,023h,016h,0ffh	; 653b
; 2, _ _: SYSMESS 6
	defb 036h,006h,0ffh	; 6542

; ----- proceso 2: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_2:
; _ _
	defb 0ffh,0ffh,03bh,065h	; 6545
; _ _
	defb 0ffh,0ffh,042h,065h	; 6549
; fin del proceso 2
	defb 000h,000h	; 654d
; 3, _ _: AT 51; PAUSE 50; NEWLINE; NEWLINE; MESSAGE 171; NEWLINE; END
	defb 000h,033h,023h,032h,034h,034h,026h,0abh,034h,015h,0ffh	; 654f
; 3, _ _: AT 39; SYSMESS 65; NEWLINE; DONE
	defb 000h,027h,036h,041h,034h,016h,0ffh	; 655a
; 3, _ _: AT 38; NOTZERO 248; ZERO 101; SYSMESS 65; SPACE; MESSAGE 51; END
	defb 000h,026h,00ch,0f8h,00bh,065h,036h,041h,039h,026h,033h,015h,0ffh	; 6561
; 3, _ _: GT 156,9; ZERO 158; NOTZERO 155; NOTAT 54; COPYFF 38,155
	defb 00eh,09ch,009h,00bh,09eh,00ch,09bh,001h,036h,07dh,026h,09bh,0ffh	; 656e
; 3, _ _: ISNOTAT 43,27; NOTZERO 119; ZERO 178; COPYFF 38,175
	defb 058h,02bh,01bh,00ch,077h,00bh,0b2h,07dh,026h,0afh,0ffh	; 657b
; 3, _ _: NOTZERO 28; SYSMESS 65; NEWLINE; DONE
	defb 00ch,01ch,036h,041h,034h,016h,0ffh	; 6586
; 3, _ _: AT 32; NOTZERO 248; ZERO 125; MES 59
	defb 000h,020h,00ch,0f8h,00bh,07dh,04dh,03bh,0ffh	; 658d
; 3, _ _: AT 31; NOTZERO 248; ZERO 126; MES 61
	defb 000h,01fh,00ch,0f8h,00bh,07eh,04dh,03dh,0ffh	; 6596
; 3, _ _: AT 30; NOTZERO 248; ZERO 127; MES 63
	defb 000h,01eh,00ch,0f8h,00bh,07fh,04dh,03fh,0ffh	; 659f
; 3, _ _: AT 52; NOTZERO 248; ISAT 32,54; MES 65
	defb 000h,034h,00ch,0f8h,037h,020h,036h,04dh,041h,0ffh	; 65a8
; 3, _ _: AT 41; NOTZERO 248; ZERO 129; MES 70
	defb 000h,029h,00ch,0f8h,00bh,081h,04dh,046h,0ffh	; 65b2
; 3, _ _: SYSMESS 4
	defb 036h,004h,0ffh	; 65bb
; 3, _ _: AT 48; ZERO 251; MES 2; SYSMESS 4; SET 251
	defb 000h,030h,00bh,0fbh,04dh,002h,036h,004h,02fh,0fbh,0ffh	; 65be
; 3, _ _: AT 40; ZERO 239; MES 0; SYSMESS 4; SET 239; SET 194
	defb 000h,028h,00bh,0efh,04dh,000h,036h,004h,02fh,0efh,02fh,0c2h,0ffh	; 65c9
; 3, _ _: AT 40; ZERO 202; MES 1; SYSMESS 4; SET 204
	defb 000h,028h,00bh,0cah,04dh,001h,036h,004h,02fh,0cch,0ffh	; 65d6
; 3, _ _: AT 44; ZERO 118; MES 3; SYSMESS 4; SET 189
	defb 000h,02ch,00bh,076h,04dh,003h,036h,004h,02fh,0bdh,0ffh	; 65e1
; 3, _ _: NOTZERO 120; SAME 38,175; SET 179
	defb 00ch,078h,04ch,026h,0afh,02fh,0b3h,0ffh	; 65ec
; 3, _ _: LISTOBJ; PROCESS 22
	defb 03ch,04bh,016h,0ffh	; 65f4
; 3, _ _: NOTZERO 120; SAME 38,175; MES 113; SPACE
	defb 00ch,078h,04ch,026h,0afh,04dh,071h,039h,0ffh	; 65f8
; 3, _ _: AT 44; ZERO 118; CREATE 27; PLACE 43,27; SET 118
	defb 000h,02ch,00bh,076h,02ch,01bh,02eh,02bh,01bh,02fh,076h,0ffh	; 6601
; 3, _ _: NEWLINE
	defb 034h,0ffh	; 660d

; ----- proceso 3: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_3:
; _ _
	defb 0ffh,0ffh,04fh,065h	; 660f
; _ _
	defb 0ffh,0ffh,05ah,065h	; 6613
; _ _
	defb 0ffh,0ffh,061h,065h	; 6617
; _ _
	defb 0ffh,0ffh,06eh,065h	; 661b
; _ _
	defb 0ffh,0ffh,07bh,065h	; 661f
; _ _
	defb 0ffh,0ffh,086h,065h	; 6623
; _ _
	defb 0ffh,0ffh,08dh,065h	; 6627
; _ _
	defb 0ffh,0ffh,096h,065h	; 662b
; _ _
	defb 0ffh,0ffh,09fh,065h	; 662f
; _ _
	defb 0ffh,0ffh,0a8h,065h	; 6633
; _ _
	defb 0ffh,0ffh,0b2h,065h	; 6637
; _ _
	defb 0ffh,0ffh,0bbh,065h	; 663b
; _ _
	defb 0ffh,0ffh,0beh,065h	; 663f
; _ _
	defb 0ffh,0ffh,0c9h,065h	; 6643
; _ _
	defb 0ffh,0ffh,0d6h,065h	; 6647
; _ _
	defb 0ffh,0ffh,0e1h,065h	; 664b
; _ _
	defb 0ffh,0ffh,0ech,065h	; 664f
; _ _
	defb 0ffh,0ffh,0f4h,065h	; 6653
; _ _
	defb 0ffh,0ffh,0f8h,065h	; 6657
; _ _
	defb 0ffh,0ffh,001h,066h	; 665b
; _ _
	defb 0ffh,0ffh,00dh,066h	; 665f
; fin del proceso 3
	defb 000h,000h	; 6663
; 4, _ _: NOTZERO 0; ABSENT 0; SET 28; PLUS 134,1; GT 134,2; MESSAGE 13; ZERO 131; GT 134,4; CHANCE 50; MESSAGE 30; LET 131,3
	defb 00ch,000h,005h,000h,02fh,01ch,031h,086h,001h,00eh,086h,002h,026h,00dh,00bh,083h	; 6665
	defb 00eh,086h,004h,00ah,032h,026h,01eh,033h,083h,003h,0ffh	; 6675
; 4, _ _: PRESENT 7; ZERO 229; DESTROY 7; MESSAGE 153
	defb 004h,007h,00bh,0e5h,02bh,007h,026h,099h,0ffh	; 6680
; 4, _ _: ATGT 39; ATLT 51; NOTAT 41; NOTWORN 15; NOTWORN 11; MESSAGE 97; ANYKEY; MESSAGE 158; GOTO 28; SET 87; RESTART
	defb 002h,027h,003h,033h,001h,029h,007h,00fh,007h,00bh,026h,061h,018h,026h,09eh,025h	; 6689
	defb 01ch,02fh,057h,075h,0ffh	; 6699
; 4, _ _: ATGT 30; ATLT 40; NOTWORN 25; ZERO 131; CHANCE 20; MESSAGE 7; LET 131,4
	defb 002h,01eh,003h,028h,007h,019h,00bh,083h,00ah,014h,026h,007h,033h,083h,004h,0ffh	; 669e
; 4, _ _: NOTZERO 135; PLUS 135,1
	defb 00ch,087h,031h,087h,001h,0ffh	; 66ae
; 4, _ _: EQ 135,5; ZERO 28; MESSAGE 20; CLEAR 135; LET 131,4
	defb 00dh,087h,005h,00bh,01ch,026h,014h,030h,087h,033h,083h,004h,0ffh	; 66b4
; 4, _ _: EQ 135,5; NOTZERO 28; MESSAGE 30; CLEAR 135; LET 131,4
	defb 00dh,087h,005h,00ch,01ch,026h,01eh,030h,087h,033h,083h,004h,0ffh	; 66c1
; 4, _ _: ZERO 28; NOTZERO 135; NOTEQ 135,255; MESSAGE 19
	defb 00bh,01ch,00ch,087h,04fh,087h,0ffh,026h,013h,0ffh	; 66ce
; 4, _ _: AT 37; SAME 155,38; ZERO 71; EQ 156,10; LET 156,11; NOTZERO 138; CLEAR 2; PROCESS 10; SYSMESS 109; MES 42; SYSMESS 69; LET 156,8
	defb 000h,025h,04ch,09bh,026h,00bh,047h,00dh,09ch,00ah,033h,09ch,00bh,00ch,08ah,030h	; 66d8
	defb 002h,04bh,00ah,036h,06dh,04dh,02ah,036h,045h,033h,09ch,008h,0ffh	; 66e8
; 4, _ _: AT 38; ZERO 28; LT 71,128; NOTZERO 71; PLUS 71,1; EQ 71,3; MESSAGE 47; ZERO 252; LET 2,39; PICTURE @2; PROCESS 44; WINDOW 0; PROCESS 43;
; COPYFF 2,85; WINDOW 1
	defb 000h,026h,00bh,01ch,00fh,047h,080h,00ch,047h,031h,047h,001h,00dh,047h,003h,026h	; 66f5
	defb 02fh,00bh,0fch,033h,002h,027h,0d4h,002h,04bh,02ch,04eh,000h,04bh,02bh,07dh,002h	; 6705
	defb 055h,04eh,001h,0ffh	; 6715
; 4, _ _: EQ 71,5; MESSAGE 48; SAME 38,155; NOTZERO 98; MESSAGE 49; CREATE 7; LET 233,50; LET 229,3; CLEAR 225
	defb 00dh,047h,005h,026h,030h,04ch,026h,09bh,00ch,062h,026h,031h,02ch,007h,033h,0e9h	; 6719
	defb 032h,033h,0e5h,003h,030h,0e1h,0ffh	; 6729
; 4, _ _: GT 71,5; LT 71,128; MESSAGE 50
	defb 00eh,047h,005h,00fh,047h,080h,026h,032h,0ffh	; 6730
; 4, _ _: EQ 71,10; MESSAGE 51; SET 87; GOTO 28; RESTART
	defb 00dh,047h,00ah,026h,033h,02fh,057h,025h,01ch,075h,0ffh	; 6739
; 4, _ _: AT 38; ZERO 71; MESSAGE 45; CLEAR 138; PLUS 71,1
	defb 000h,026h,00bh,047h,026h,02dh,030h,08ah,031h,047h,001h,0ffh	; 6744
; 4, _ _: AT 34; SAME 155,38; EQ 71,254; ZERO 248; CLEAR 2; PROCESS 10; SYSMESS 109; MES 58; SYSMESS 69; SET 248
	defb 000h,022h,04ch,09bh,026h,00dh,047h,0feh,00bh,0f8h,030h,002h,04bh,00ah,036h,06dh	; 6750
	defb 04dh,03ah,036h,045h,02fh,0f8h,0ffh	; 6760
; 4, _ _: NOTZERO 250; MINUS 111,1; NOTEQ 111,7; GT 111,4; SETCO @250; MESSAGE 83
	defb 00ch,0fah,032h,06fh,001h,04fh,06fh,007h,00eh,06fh,004h,0b8h,0fah,026h,053h,0ffh	; 6767
; 4, _ _: NOTZERO 250; EQ 111,5; MESSAGE 81; SET 87; GOTO 28; RESTART
	defb 00ch,0fah,00dh,06fh,005h,026h,051h,02fh,057h,025h,01ch,075h,0ffh	; 6777
; 4, _ _: EQ 111,1; EQ 250,31; MES 130; SPACE; MESSAGE 51; MESSAGE 174; END
	defb 00dh,06fh,001h,00dh,0fah,01fh,04dh,082h,039h,026h,033h,026h,0aeh,015h,0ffh	; 6784
; 4, _ _: EQ 111,1; EQ 250,29; MES 130; SPACE; MESSAGE 91; MESSAGE 174; END
	defb 00dh,06fh,001h,00dh,0fah,01dh,04dh,082h,039h,026h,05bh,026h,0aeh,015h,0ffh	; 6793
; 4, _ _: EQ 111,1; EQ 250,33; MES 130; SPACE; MESSAGE 92; MESSAGE 174; END
	defb 00dh,06fh,001h,00dh,0fah,021h,04dh,082h,039h,026h,05ch,026h,0aeh,015h,0ffh	; 67a2
; 4, _ _: EQ 111,1; EQ 250,30; MES 130; SPACE; MESSAGE 95; MESSAGE 174; END
	defb 00dh,06fh,001h,00dh,0fah,01eh,04dh,082h,039h,026h,05fh,026h,0aeh,015h,0ffh	; 67b1
; 4, _ _: EQ 111,1; EQ 250,32; MES 130; SPACE; MESSAGE 93; ANYKEY; MESSAGE 99; ANYKEY
	defb 00dh,06fh,001h,00dh,0fah,020h,04dh,082h,039h,026h,05dh,018h,026h,063h,018h,0ffh	; 67c0
; 4, _ _: EQ 111,1; EQ 250,32; COPYFF 155,2; COPYFF 38,3; COPYFF 155,38; PLACE 34,255; CLEAR 155; COPYFF 3,38; SAME 38,2; MESSAGE 100; ANYKEY
	defb 00dh,06fh,001h,00dh,0fah,020h,07dh,09bh,002h,07dh,026h,003h,07dh,09bh,026h,02eh	; 67d0
	defb 022h,0ffh,030h,09bh,07dh,003h,026h,04ch,026h,002h,026h,064h,018h,0ffh	; 67e0
; 4, _ _: EQ 111,1; EQ 250,32; MESSAGE 94; SET 101; DESTROY 29; DESTROY 30; DESTROY 31; DESTROY 32; DESTROY 33; SET 125; SET 126; SET 127; SET 128; SET
; 129; SET 133; DONE
	defb 00dh,06fh,001h,00dh,0fah,020h,026h,05eh,02fh,065h,02bh,01dh,02bh,01eh,02bh,01fh	; 67ee
	defb 02bh,020h,02bh,021h,02fh,07dh,02fh,07eh,02fh,07fh,02fh,080h,02fh,081h,02fh,085h	; 67fe
	defb 016h,0ffh	; 680e
; 4, _ _: PRESENT 27; ISAT 43,27; CHANCE 50; MES 112; PROCESS 60; SYSMESS 69
	defb 004h,01bh,037h,02bh,01bh,00ah,032h,04dh,070h,04bh,03ch,036h,045h,0ffh	; 6810
; 4, _ _: SAME 175,38; CHANCE 30; MES 112; PROCESS 60; SYSMESS 69; SKIP 1
	defb 04ch,0afh,026h,00ah,01eh,04dh,070h,04bh,03ch,036h,045h,074h,001h,0ffh	; 681e
; 4, _ _: NOTZERO 120; SAME 38,175; CHANCE 10; MESSAGE 117
	defb 00ch,078h,04ch,026h,0afh,00ah,00ah,026h,075h,0ffh	; 682c
; 4, _ _: SAME 145,38; ZERO 146; CARRIED 39; NOTSAME 38,140; CHANCE 80; MES 120; MESSAGE 125; LET 146,2
	defb 04ch,091h,026h,00bh,092h,008h,027h,050h,026h,08ch,00ah,050h,04dh,078h,026h,07dh	; 6836
	defb 033h,092h,002h,0ffh	; 6846
; 4, _ _: AT 45; SAME 38,140; ZERO 143; MESSAGE 118; PAUSE 50; MESSAGE 119; LET 140,40
	defb 000h,02dh,04ch,026h,08ch,00bh,08fh,026h,076h,023h,032h,026h,077h,033h,08ch,028h	; 684a
	defb 0ffh	; 685a
; 4, _ _: AT 42; SAME 38,140; MESSAGE 138; LET 140,252; LET 143,6; SET 238
	defb 000h,02ah,04ch,026h,08ch,026h,08ah,033h,08ch,0fch,033h,08fh,006h,02fh,0eeh,0ffh	; 685b
; 4, _ _: AT 42; EQ 143,1; MESSAGE 128; LET 140,42
	defb 000h,02ah,00dh,08fh,001h,026h,080h,033h,08ch,02ah,0ffh	; 686b
; 4, _ _: AT 42; SAME 38,140; PRESENT 39; MES 127; MES 137; SYSMESS 69; DESTROY 39
	defb 000h,02ah,04ch,026h,08ch,004h,027h,04dh,07fh,04dh,089h,036h,045h,02bh,027h,0ffh	; 6876
; 4, _ _: AT 42; SAME 38,140; NOTZERO 122; ISAT 39,28; MES 127; MES 137; SYSMESS 69; DESTROY 39
	defb 000h,02ah,04ch,026h,08ch,00ch,07ah,037h,027h,01ch,04dh,07fh,04dh,089h,036h,045h	; 6886
	defb 02bh,027h,0ffh	; 6896
; 4, _ _: AT 40; ZERO 206; ZERO 193; ZERO 191; CHANCE 50; MES 131; MES 139; SYSMESS 69
	defb 000h,028h,00bh,0ceh,00bh,0c1h,00bh,0bfh,00ah,032h,04dh,083h,04dh,08bh,036h,045h	; 6899
	defb 0ffh	; 68a9
; 4, _ _: AT 46; ISAT 39,45; DESTROY 39; SET 191
	defb 000h,02eh,037h,027h,02dh,02bh,027h,02fh,0bfh,0ffh	; 68aa
; 4, _ _: AT 46; ISAT 39,40; DESTROY 39; SET 191
	defb 000h,02eh,037h,027h,028h,02bh,027h,02fh,0bfh,0ffh	; 68b4
; 4, _ _: AT 46; ISAT 39,42; DESTROY 39; SET 191
	defb 000h,02eh,037h,027h,02ah,02bh,027h,02fh,0bfh,0ffh	; 68be
; 4, _ _: AT 46; NOTZERO 122; ISAT 39,28; DESTROY 39; SET 191
	defb 000h,02eh,00ch,07ah,037h,027h,01ch,02bh,027h,02fh,0bfh,0ffh	; 68c8
; 4, _ _: AT 46; NOTZERO 191; PROCESS 50; ISDONE; MESSAGE 168; DESTROY 21; DESTROY 22
	defb 000h,02eh,00ch,0bfh,04bh,032h,072h,026h,0a8h,02bh,015h,02bh,016h,0ffh	; 68d4
; 4, _ _: AT 50; NOTZERO 207; MINUS 207,10; ZERO 207; MESSAGE 170; CLEAR 207; CLEAR 208
	defb 000h,032h,00ch,0cfh,032h,0cfh,00ah,00bh,0cfh,026h,0aah,030h,0cfh,030h,0d0h,0ffh	; 68e2
; 4, _ _: AT 50; ZERO 207; CHANCE 20; RANDOM 207; MESSAGE 160; CHANCE 50; SET 208; PLUS 207,20
	defb 000h,032h,00bh,0cfh,00ah,014h,05fh,0cfh,026h,0a0h,00ah,032h,02fh,0d0h,031h,0cfh	; 68f2
	defb 014h,0ffh	; 6902

; ----- proceso 4: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_4:
; _ _
	defb 0ffh,0ffh,065h,066h	; 6904
; _ _
	defb 0ffh,0ffh,080h,066h	; 6908
; _ _
	defb 0ffh,0ffh,089h,066h	; 690c
; _ _
	defb 0ffh,0ffh,09eh,066h	; 6910
; _ _
	defb 0ffh,0ffh,0aeh,066h	; 6914
; _ _
	defb 0ffh,0ffh,0b4h,066h	; 6918
; _ _
	defb 0ffh,0ffh,0c1h,066h	; 691c
; _ _
	defb 0ffh,0ffh,0ceh,066h	; 6920
; _ _
	defb 0ffh,0ffh,0d8h,066h	; 6924
; _ _
	defb 0ffh,0ffh,0f5h,066h	; 6928
; _ _
	defb 0ffh,0ffh,019h,067h	; 692c
; _ _
	defb 0ffh,0ffh,030h,067h	; 6930
; _ _
	defb 0ffh,0ffh,039h,067h	; 6934
; _ _
	defb 0ffh,0ffh,044h,067h	; 6938
; _ _
	defb 0ffh,0ffh,050h,067h	; 693c
; _ _
	defb 0ffh,0ffh,067h,067h	; 6940
; _ _
	defb 0ffh,0ffh,077h,067h	; 6944
; _ _
	defb 0ffh,0ffh,084h,067h	; 6948
; _ _
	defb 0ffh,0ffh,093h,067h	; 694c
; _ _
	defb 0ffh,0ffh,0a2h,067h	; 6950
; _ _
	defb 0ffh,0ffh,0b1h,067h	; 6954
; _ _
	defb 0ffh,0ffh,0c0h,067h	; 6958
; _ _
	defb 0ffh,0ffh,0d0h,067h	; 695c
; _ _
	defb 0ffh,0ffh,0eeh,067h	; 6960
; _ _
	defb 0ffh,0ffh,010h,068h	; 6964
; _ _
	defb 0ffh,0ffh,01eh,068h	; 6968
; _ _
	defb 0ffh,0ffh,02ch,068h	; 696c
; _ _
	defb 0ffh,0ffh,036h,068h	; 6970
; _ _
	defb 0ffh,0ffh,04ah,068h	; 6974
; _ _
	defb 0ffh,0ffh,05bh,068h	; 6978
; _ _
	defb 0ffh,0ffh,06bh,068h	; 697c
; _ _
	defb 0ffh,0ffh,076h,068h	; 6980
; _ _
	defb 0ffh,0ffh,086h,068h	; 6984
; _ _
	defb 0ffh,0ffh,099h,068h	; 6988
; _ _
	defb 0ffh,0ffh,0aah,068h	; 698c
; _ _
	defb 0ffh,0ffh,0b4h,068h	; 6990
; _ _
	defb 0ffh,0ffh,0beh,068h	; 6994
; _ _
	defb 0ffh,0ffh,0c8h,068h	; 6998
; _ _
	defb 0ffh,0ffh,0d4h,068h	; 699c
; _ _
	defb 0ffh,0ffh,0e2h,068h	; 69a0
; _ _
	defb 0ffh,0ffh,0f2h,068h	; 69a4
; fin del proceso 4
	defb 000h,000h	; 69a8
; 5, SE _: AT 31; ZERO 132; WORN 25; SET 132; MESSAGE 8; SET 87; NOTDONE
	defb 000h,01fh,00bh,084h,006h,019h,02fh,084h,026h,008h,02fh,057h,067h,0ffh	; 69aa
; 5, ENTRA _: AT 34; SYNONYM 2,255
	defb 000h,022h,024h,002h,0ffh,0ffh	; 69b8
; 5, S _: AT 34; ZERO 133; MESSAGE 9; DONE
	defb 000h,022h,00bh,085h,026h,009h,016h,0ffh	; 69be
; 5, SAL _: AT 35; SYNONYM 1,255
	defb 000h,023h,024h,001h,0ffh,0ffh	; 69c6
; 5, N _: AT 35; ZERO 133; MESSAGE 9; DONE
	defb 000h,023h,00bh,085h,026h,009h,016h,0ffh	; 69cc
; 5, EX TEMPL: AT 34; MES 31; ZERO 133; SPACE; MES 32
	defb 000h,022h,04dh,01fh,00bh,085h,039h,04dh,020h,0ffh	; 69d4
; 5, EX TEMPL: AT 34; NEWLINE; DONE
	defb 000h,022h,034h,016h,0ffh	; 69de
; 5, EX BLOQU: AT 34; MESSAGE 179; DONE
	defb 000h,022h,026h,0b3h,016h,0ffh	; 69e3
; 5, EX CLARO: AT 34; MESSAGE 181; DONE
	defb 000h,022h,026h,0b5h,016h,0ffh	; 69e9
; 5, ABRE PORTI: ATGT 33; ATLT 36; SYSMESS 119; SYSMESS 103; SYSMESS 51; DONE
	defb 002h,021h,003h,024h,036h,077h,036h,067h,036h,033h,016h,0ffh	; 69ef
; 5, CERRA PORTI: ATGT 33; ATLT 36; NOTDONE
	defb 002h,021h,003h,024h,067h,0ffh	; 69fb
; 5, EX PORTI: ATGT 33; ATLT 36; SYSMESS 125; SYSMESS 103; SYSMESS 65; ZERO 133; SPACE; MESSAGE 32; DONE
	defb 002h,021h,003h,024h,036h,07dh,036h,067h,036h,041h,00bh,085h,039h,026h,020h,016h	; 6a01
	defb 0ffh	; 6a11
; 5, EX PORTI: ATGT 33; ATLT 36; NEWLINE; DONE
	defb 002h,021h,003h,024h,034h,016h,0ffh	; 6a12
; 5, DECIR TEMPL: ZERO 101; SET 34
	defb 00bh,065h,02fh,022h,0ffh	; 6a19
; 5, DECIR _: EQ 34,255; ATGT 33; ATLT 36; ZERO 101; PROCESS 71; ISDONE; DONE
	defb 00dh,022h,0ffh,002h,021h,003h,024h,00bh,065h,04bh,047h,072h,016h,0ffh	; 6a1e
; 5, _ _: ATGT 33; ATLT 36; ZERO 101; PROCESS 72; ISDONE; DONE
	defb 002h,021h,003h,024h,00bh,065h,04bh,048h,072h,016h,0ffh	; 6a2c
; 5, O _: AT 35; SET 0; NOTDONE
	defb 000h,023h,02fh,000h,067h,0ffh	; 6a37
; 5, E _: AT 36; CLEAR 0; LT 135,255; CLEAR 135
	defb 000h,024h,030h,000h,00fh,087h,0ffh,030h,087h,0ffh	; 6a3d
; 5, E _: AT 36; NOTDONE
	defb 000h,024h,067h,0ffh	; 6a47
; 5, E _: AT 35; SET 0; NOTDONE
	defb 000h,023h,02fh,000h,067h,0ffh	; 6a4b
; 5, O _: AT 37; CLEAR 0; LET 156,10; NOTDONE
	defb 000h,025h,030h,000h,033h,09ch,00ah,067h,0ffh	; 6a51
; 5, ENTRA _: AT 37; SYNONYM 10,255
	defb 000h,025h,024h,00ah,0ffh,0ffh	; 6a5a
; 5, BAJA _: AT 37; NOTZERO 139; NOTZERO 138; GOTO 38; RESTART
	defb 000h,025h,00ch,08bh,00ch,08ah,025h,026h,075h,0ffh	; 6a60
; 5, SUBE _: AT 38; SYNONYM 12,255
	defb 000h,026h,024h,00ch,0ffh,0ffh	; 6a6a
; 5, SAL _: AT 38; NOTZERO 138; ZERO 135; MESSAGE 19; SET 87; LET 135,4
	defb 000h,026h,00ch,08ah,00bh,087h,026h,013h,02fh,057h,033h,087h,004h,0ffh	; 6a70
; 5, SAL _: AT 38; NOTZERO 138; GOTO 37; RESTART
	defb 000h,026h,00ch,08ah,025h,025h,075h,0ffh	; 6a7e
; 5, SAL _: AT 38; MESSAGE 46; DONE
	defb 000h,026h,026h,02eh,016h,0ffh	; 6a86
; 5, _ _: NOTZERO 0; ABSENT 0; SKIP 1
	defb 00ch,000h,005h,000h,074h,001h,0ffh	; 6a8c
; 5, _ _: PROCESS 52; ISDONE; DONE
	defb 04bh,034h,072h,016h,0ffh	; 6a93
; 5, EX ARBOL: ATGT 29; ATLT 35; MESSAGE 175; DONE
	defb 002h,01dh,003h,023h,026h,0afh,016h,0ffh	; 6a98
; 5, EX ARBOL: AT 52; MESSAGE 175; DONE
	defb 000h,034h,026h,0afh,016h,0ffh	; 6aa0
; 5, EX ARBOL: AT 41; MESSAGE 175; DONE
	defb 000h,029h,026h,0afh,016h,0ffh	; 6aa6
; 5, EX PAJAR: ATGT 29; ATLT 35; MESSAGE 177; DONE
	defb 002h,01dh,003h,023h,026h,0b1h,016h,0ffh	; 6aac
; 5, EX PAJAR: AT 52; MESSAGE 177; DONE
	defb 000h,034h,026h,0b1h,016h,0ffh	; 6ab4
; 5, EX PAJAR: AT 41; MESSAGE 177; DONE
	defb 000h,029h,026h,0b1h,016h,0ffh	; 6aba
; 5, EX CASA: ATGT 42; ATLT 45; MESSAGE 182; DONE
	defb 002h,02ah,003h,02dh,026h,0b6h,016h,0ffh	; 6ac0
; 5, EX PORCH: ATGT 42; ATLT 45; MESSAGE 180; DONE
	defb 002h,02ah,003h,02dh,026h,0b4h,016h,0ffh	; 6ac8
; 5, EX CHARC: AT 32; NOTZERO 248; ZERO 125; MESSAGE 60; CREATE 31; SET 125; DONE
	defb 000h,020h,00ch,0f8h,00bh,07dh,026h,03ch,02ch,01fh,02fh,07dh,016h,0ffh	; 6ad0
; 5, EX CHARC: AT 32; MESSAGE 173; DONE
	defb 000h,020h,026h,0adh,016h,0ffh	; 6ade
; 5, CAVA _: AT 31; SYNONYM 80,170
	defb 000h,01fh,024h,050h,0aah,0ffh	; 6ae4
; 5, EX TIERR: AT 31; NOTZERO 248; ZERO 126; MESSAGE 62; CREATE 29; SET 126; DONE
	defb 000h,01fh,00ch,0f8h,00bh,07eh,026h,03eh,02ch,01dh,02fh,07eh,016h,0ffh	; 6aea
; 5, APART HOJAS: AT 30; SYNONYM 80,167
	defb 000h,01eh,024h,050h,0a7h,0ffh	; 6af8
; 5, EX HOJAS: AT 30; NOTZERO 248; ZERO 127; MESSAGE 64; CREATE 33; SET 127; DONE
	defb 000h,01eh,00ch,0f8h,00bh,07fh,026h,040h,02ch,021h,02fh,07fh,016h,0ffh	; 6afe
; 5, EX HOJAS: AT 52; NOTZERO 248; MESSAGE 66; DONE
	defb 000h,034h,00ch,0f8h,026h,042h,016h,0ffh	; 6b0c
; 5, SUBE _: AT 52; NOTZERO 248; SAME 38,155; CLEAR 2; PROCESS 10; SYSMESS 109; MES 69; SYSMESS 69; MESSAGE 67
	defb 000h,034h,00ch,0f8h,04ch,026h,09bh,030h,002h,04bh,00ah,036h,06dh,04dh,045h,036h	; 6b14
	defb 045h,026h,043h,0ffh	; 6b24
; 5, SUBE _: AT 52; NOTZERO 248; SET 87; GOTO 54; RESTART
	defb 000h,034h,00ch,0f8h,02fh,057h,025h,036h,075h,0ffh	; 6b28
; 5, EX HOJAS: AT 54; MESSAGE 68; DONE
	defb 000h,036h,026h,044h,016h,0ffh	; 6b32
; 5, APART BLOQU: AT 41; SYNONYM 80,168
	defb 000h,029h,024h,050h,0a8h,0ffh	; 6b38
; 5, APART BLOQU: AT 41; SYNONYM 80,168
	defb 000h,029h,024h,050h,0a8h,0ffh	; 6b3e
; 5, EX BLOQU: AT 41; NOTZERO 248; ZERO 129; MESSAGE 71; CREATE 30; SET 129; DONE
	defb 000h,029h,00ch,0f8h,00bh,081h,026h,047h,02ch,01eh,02fh,081h,016h,0ffh	; 6b44
; 5, S _: AT 41; ZERO 101; NOTZERO 248; MESSAGE 78; DONE
	defb 000h,029h,00bh,065h,00ch,0f8h,026h,04eh,016h,0ffh	; 6b52
; 5, N _: AT 53; ZERO 101; NOTZERO 248; MESSAGE 78; DONE
	defb 000h,035h,00bh,065h,00ch,0f8h,026h,04eh,016h,0ffh	; 6b5c
; 5, N _: AT 53; MES 4; GOTO 24; QUIT; SAVE 0; MES 5; GOTO 53; QUIT; DONE
	defb 000h,035h,04dh,004h,025h,018h,014h,019h,000h,04dh,005h,025h,035h,014h,016h,0ffh	; 6b66
; 5, N _: AT 24; GOTO 53; RESTART
	defb 000h,018h,025h,035h,075h,0ffh	; 6b76
; 5, N _: AT 53; EXIT 0
	defb 000h,035h,06eh,000h,0ffh	; 6b7c
; 5, CALEN COLLA: NOTZERO 250; GT 111,4; SETCO @250; LET 111,4; MES 84; MES 85; PLUS 51,57; MES @51; SYSMESS 69; DONE
	defb 00ch,0fah,00eh,06fh,004h,0b8h,0fah,033h,06fh,004h,04dh,054h,04dh,055h,031h,033h	; 6b81
	defb 039h,0cdh,033h,036h,045h,016h,0ffh	; 6b91
; 5, CALEN COLLA: WORN @51; MES 84; SYSMESS 51; DONE
	defb 086h,033h,04dh,054h,036h,033h,016h,0ffh	; 6b98
; 5, CALEN COLLA: CARRIED @51; MES 84; SYSMESS 51; DONE
	defb 088h,033h,04dh,054h,036h,033h,016h,0ffh	; 6ba0
; 5, CALEN COLLA: SYSMESS 28; DONE
	defb 036h,01ch,016h,0ffh	; 6ba8
; 5, DAR _: NOUN2 29; SAME 38,185; LET 3,57; PROCESS 7; DONE
	defb 045h,01dh,04ch,026h,0b9h,033h,003h,039h,04bh,007h,016h,0ffh	; 6bac
; 5, DECIR BORRA: SAME 38,185; PROCESS 56; DONE
	defb 04ch,026h,0b9h,04bh,038h,016h,0ffh	; 6bb8
; 5, DAR BILLE: NOUN2 27; SAME 38,175; PROCESS 50; ISDONE; PROCESS 62; DONE
	defb 045h,01bh,04ch,026h,0afh,04bh,032h,072h,04bh,03eh,016h,0ffh	; 6bbf
; 5, DAR _: NOUN2 27; SAME 38,175; CARRIED @51; MESSAGE 167; DONE
	defb 045h,01bh,04ch,026h,0afh,088h,033h,026h,0a7h,016h,0ffh	; 6bcb
; 5, DAR _: NOUN2 27; SAME 38,175; SYSMESS 28; DONE
	defb 045h,01bh,04ch,026h,0afh,036h,01ch,016h,0ffh	; 6bd6
; 5, DAR _: NOUN2 27; PRESENT 27; ISAT 43,27; NOTDONE
	defb 045h,01bh,004h,01bh,037h,02bh,01bh,067h,0ffh	; 6bdf
; 5, DAR _: NOUN2 27; PRESENT 43; NOTDONE
	defb 045h,01bh,004h,02bh,067h,0ffh	; 6be8
; 5, DECIR KUILL: SAME 38,175; PROCESS 59; DONE
	defb 04ch,026h,0afh,04bh,03bh,016h,0ffh	; 6bee
; 5, DECIR KUILL: PRESENT 27; ISAT 43,27; PROCESS 59; DONE
	defb 004h,01bh,037h,02bh,01bh,04bh,03bh,016h,0ffh	; 6bf5
; 5, O _: AT 46; NOTZERO 191; LET 140,45; LET 143,3
	defb 000h,02eh,00ch,0bfh,033h,08ch,02dh,033h,08fh,003h,0ffh	; 6bfe
; 5, O _: AT 46; NOTDONE
	defb 000h,02eh,067h,0ffh	; 6c09
; 5, E _: AT 45; LET 140,252; CLEAR 143; NOTDONE
	defb 000h,02dh,033h,08ch,0fch,030h,08fh,067h,0ffh	; 6c0d
; 5, SAL _: ATGT 39; ATLT 43; NOTAT 41; SYNONYM 2,255
	defb 002h,027h,003h,02bh,001h,029h,024h,002h,0ffh,0ffh	; 6c16
; 5, ENTRA _: ATGT 41; ATLT 46; NOTAT 43; NOTAT 44; SYNONYM 1,255
	defb 002h,029h,003h,02eh,001h,02bh,001h,02ch,024h,001h,0ffh,0ffh	; 6c20
; 5, COMPR MATóN: SAME 38,145; SYNONYM 48,58; WHATO; LET 3,64; PROCESS 7; DONE
	defb 04ch,026h,091h,024h,030h,03ah,064h,033h,003h,040h,04bh,007h,016h,0ffh	; 6c2c
; 5, DAR _: NOUN2 21; SAME 38,145; LET 3,64; PROCESS 7; DONE
	defb 045h,015h,04ch,026h,091h,033h,003h,040h,04bh,007h,016h,0ffh	; 6c3a
; 5, DECIR MATóN: SAME 38,145; PROCESS 63; DONE
	defb 04ch,026h,091h,04bh,03fh,016h,0ffh	; 6c46
; 5, N _: NOTSAME 38,145; SKIP 4
	defb 050h,026h,091h,074h,004h,0ffh	; 6c4d
; 5, N _: SAME 38,140; SKIP 3
	defb 04ch,026h,08ch,074h,003h,0ffh	; 6c53
; 5, N _: EQ 146,2; MES 120; MESSAGE 125; DONE
	defb 00dh,092h,002h,04dh,078h,026h,07dh,016h,0ffh	; 6c59
; 5, _ _: EQ 146,3; MES 120; MES 126; SYSMESS 69; DONE
	defb 00dh,092h,003h,04dh,078h,04dh,07eh,036h,045h,016h,0ffh	; 6c62
; 5, N _: MES 120; MES 121; SYSMESS 69; DONE
	defb 04dh,078h,04dh,079h,036h,045h,016h,0ffh	; 6c6d
; 5, DAR _: NOUN2 20; SAME 38,140; LET 3,66; PROCESS 7; DONE
	defb 045h,014h,04ch,026h,08ch,033h,003h,042h,04bh,007h,016h,0ffh	; 6c75
; 5, DECIR GUARD: SAME 38,140; PROCESS 65; DONE
	defb 04ch,026h,08ch,04bh,041h,016h,0ffh	; 6c81
; 5, N _: ATGT 41; ATLT 46; NOTAT 43; NOTAT 44; SAME 38,140; MES 127; MES 129; SYSMESS 69; DONE
	defb 002h,029h,003h,02eh,001h,02bh,001h,02ch,04ch,026h,08ch,04dh,07fh,04dh,081h,036h	; 6c88
	defb 045h,016h,0ffh	; 6c98
; 5, N _: AT 45; LET 143,5; NOTDONE
	defb 000h,02dh,033h,08fh,005h,067h,0ffh	; 6c9b
; 5, S _: AT 42; CLEAR 143; NOTDONE
	defb 000h,02ah,030h,08fh,067h,0ffh	; 6ca2
; 5, N _: AT 42; ZERO 238; SYSMESS 98; SYSMESS 102; SYSMESS 51; DONE
	defb 000h,02ah,00bh,0eeh,036h,062h,036h,066h,036h,033h,016h,0ffh	; 6ca8
; 5, N _: AT 42; NOTDONE
	defb 000h,02ah,067h,0ffh	; 6cb4
; 5, S _: AT 40; CLEAR 238; NOTDONE
	defb 000h,028h,030h,0eeh,067h,0ffh	; 6cb8
; 5, ENSEÑ _: NOUN2 30; SAME 38,190; SYNONYM 48,255
	defb 045h,01eh,04ch,026h,0beh,024h,030h,0ffh,0ffh	; 6cbe
; 5, DAR _: NOUN2 30; SAME 38,190; LET 3,70; PROCESS 7; DONE
	defb 045h,01eh,04ch,026h,0beh,033h,003h,046h,04bh,007h,016h,0ffh	; 6cc7
; 5, DECIR CONTR: SAME 38,190; PROCESS 69; DONE
	defb 04ch,026h,0beh,04bh,045h,016h,0ffh	; 6cd3
; 5, ENTRA _: AT 47; SYNONYM 3,255; NOTDONE
	defb 000h,02fh,024h,003h,0ffh,067h,0ffh	; 6cda
; 5, SAL _: AT 48; SYNONYM 4,255; NOTDONE
	defb 000h,030h,024h,004h,0ffh,067h,0ffh	; 6ce1
; 5, ENSEÑ _: NOUN2 31; SAME 38,195; SYNONYM 48,255
	defb 045h,01fh,04ch,026h,0c3h,024h,030h,0ffh,0ffh	; 6ce8
; 5, COMPR DUEÑO: SYNONYM 74,171
	defb 024h,04ah,0abh,0ffh	; 6cf1
; 5, COMPR BARCA: SYNONYM 48,58; SAME 38,195; LET 3,68; PROCESS 7; DONE
	defb 024h,030h,03ah,04ch,026h,0c3h,033h,003h,044h,04bh,007h,016h,0ffh	; 6cf5
; 5, DAR _: NOUN2 31; SAME 38,195; LET 3,68; PROCESS 7; DONE
	defb 045h,01fh,04ch,026h,0c3h,033h,003h,044h,04bh,007h,016h,0ffh	; 6d02
; 5, COMPR BARCA: SAME 38,195; SYNONYM 43,171; PROCESS 67; DONE
	defb 04ch,026h,0c3h,024h,02bh,0abh,04bh,043h,016h,0ffh	; 6d0e
; 5, DECIR DUEÑO: SAME 38,195; PROCESS 67; DONE
	defb 04ch,026h,0c3h,04bh,043h,016h,0ffh	; 6d18
; 5, APART MONO: SAME 38,200; MESSAGE 155; DONE
	defb 04ch,026h,0c8h,026h,09bh,016h,0ffh	; 6d1f
; 5, DAR CASCA: NOUN2 32; SAME 38,200; CARRIED 36; DESTROY 36; MESSAGE 154; SET 202; DONE
	defb 045h,020h,04ch,026h,0c8h,008h,024h,02bh,024h,026h,09ah,02fh,0cah,016h,0ffh	; 6d26
; 5, DAR CASCA: NOUN2 32; SAME 38,200; SYSMESS 28; DONE
	defb 045h,020h,04ch,026h,0c8h,036h,01ch,016h,0ffh	; 6d35
; 5, DAR _: NOUN2 32; SAME 38,200; NOTDONE
	defb 045h,020h,04ch,026h,0c8h,067h,0ffh	; 6d3e
; 5, DECIR MONO: SAME 38,200; PROCESS 30; MESSAGE 151; DONE
	defb 04ch,026h,0c8h,04bh,01eh,026h,097h,016h,0ffh	; 6d45
; 5, GRITA _: AT 50; MESSAGE 159; DONE
	defb 000h,032h,026h,09fh,016h,0ffh	; 6d4e
; 5, EX BARCA: AT 50; NOTZERO 207; ZERO 208; MESSAGE 161; DONE
	defb 000h,032h,00ch,0cfh,00bh,0d0h,026h,0a1h,016h,0ffh	; 6d54
; 5, EX BARCA: AT 50; NOTZERO 207; MESSAGE 162; DONE
	defb 000h,032h,00ch,0cfh,026h,0a2h,016h,0ffh	; 6d5e
; 5, EX BARCA: AT 50; SYSMESS 26; DONE
	defb 000h,032h,036h,01ah,016h,0ffh	; 6d66
; 5, SUBE BARCA: AT 50; NOTZERO 207; NOTZERO 208; CARRIED 41; MESSAGE 164; ANYKEY; MESSAGE 165; GOTO 51; ANYKEY; RESTART
	defb 000h,032h,00ch,0cfh,00ch,0d0h,008h,029h,026h,0a4h,018h,026h,0a5h,025h,033h,018h	; 6d6c
	defb 075h,0ffh	; 6d7c
; 5, SUBE BARCA: AT 50; NOTZERO 207; MESSAGE 163; CLEAR 207; DONE
	defb 000h,032h,00ch,0cfh,026h,0a3h,030h,0cfh,016h,0ffh	; 6d7e
; 5, SUBE BARCA: AT 50; SYSMESS 26; DONE
	defb 000h,032h,036h,01ah,016h,0ffh	; 6d88
; 5, CARGA RIFLE: COPYFF 34,44; SYNONYM 83,70
	defb 07dh,022h,02ch,024h,053h,046h,0ffh	; 6d8e
; 5, AD _: MESSAGE 77; DONE
	defb 026h,04dh,016h,0ffh	; 6d95
; 5, DIBUJ _: CLEAR 252; RESTART
	defb 030h,0fch,075h,0ffh	; 6d99
; 5, TEXTO _: SET 252; PROCESS 47; RESTART
	defb 02fh,0fch,04bh,02fh,075h,0ffh	; 6d9d
; 5, GRABA RAM: RAMSAVE; SYSMESS 15; RESTART
	defb 03eh,036h,00fh,075h,0ffh	; 6da3
; 5, GRABA _: SAVE 0; RESTART
	defb 019h,000h,075h,0ffh	; 6da8
; 5, CARGA RAM: RAMLOAD 255; PROCESS 47; RESTART
	defb 03fh,0ffh,04bh,02fh,075h,0ffh	; 6dac
; 5, CARGA RAM: NOTDONE
	defb 067h,0ffh	; 6db2
; 5, CARGA _: PROCESS 46; PROCESS 47; RESTART
	defb 04bh,02eh,04bh,02fh,075h,0ffh	; 6db4
; 5, FIN _: SYSMESS 18; QUIT; END
	defb 036h,012h,014h,015h,0ffh	; 6dba
; 5, FIN _: DONE
	defb 016h,0ffh	; 6dbf
; 5, _ _: AT 39; PROCESS 54; RESTART
	defb 000h,027h,04bh,036h,075h,0ffh	; 6dc1
; 5, SALID _: AT 29; SYSMESS 134; DONE
	defb 000h,01dh,036h,086h,016h,0ffh	; 6dc7
; 5, SALID _: PROCESS 16; DONE
	defb 04bh,010h,016h,0ffh	; 6dcd
; 5, REZA _: OK
	defb 017h,0ffh	; 6dd1
; 5, DESCA _: SYSMESS 35; DONE
	defb 036h,023h,016h,0ffh	; 6dd3
; 5, DECIR CHICA: SAME 38,155; PROCESS 58; DONE
	defb 04ch,026h,09bh,04bh,03ah,016h,0ffh	; 6dd7
; 5, COME _: NOTCARR @51; PRESENT @51; SYSMESS 49; DONE
	defb 089h,033h,084h,033h,036h,031h,016h,0ffh	; 6dde
; 5, COME _: NOTCARR @51; SYSMESS 26; DONE
	defb 089h,033h,036h,01ah,016h,0ffh	; 6de6
; 5, COME _: HASAT 0; DESTROY @51; SYSMESS 130; HASAT 3; SYSMESS 131; LET 131,3
	defb 03ah,000h,0abh,033h,036h,082h,03ah,003h,036h,083h,033h,083h,003h,0ffh	; 6dec
; 5, BEBE _: HASNAT 1; NOTDONE
	defb 03bh,001h,067h,0ffh	; 6dfa
; 5, BEBE _: PROCESS 31; ISNDONE; SYSMESS 28; DONE
	defb 04bh,01fh,073h,036h,01ch,016h,0ffh	; 6dfe
; 5, BEBE _: NOTCARR @210; COPYFF 210,51; SYSMESS 50; DONE
	defb 089h,0d2h,07dh,0d2h,033h,036h,032h,016h,0ffh	; 6e05
; 5, BEBE _: SYSMESS 71; CLEAR 2; PROCESS 35; SYSMESS 100; NEWLINE; CLEAR @213; HASAT 3; SYSMESS 131; LET 131,3
	defb 036h,047h,030h,002h,04bh,023h,036h,064h,034h,0b0h,0d5h,03ah,003h,036h,083h,033h	; 6e0e
	defb 083h,003h,0ffh	; 6e1e
; 5, BEBE _: EQ @214,50; MESSAGE 52; LET 71,254
	defb 08dh,0d6h,032h,026h,034h,033h,047h,0feh,0ffh	; 6e21
; 5, ABRE DEPOS: CARRIED 0; SYSMESS 93; NEWLINE; GOTO 27; RESTART
	defb 008h,000h,036h,05dh,034h,025h,01bh,075h,0ffh	; 6e2a
; 5, ABRE JAULA: PRESENT 27; ZERO 119; MES 103; SPACE; MES 101; MES 104; SYSMESS 69; DONE
	defb 004h,01bh,00bh,077h,04dh,067h,039h,04dh,065h,04dh,068h,036h,045h,016h,0ffh	; 6e33
; 5, ABRE _: PROCESS 36
	defb 04bh,024h,0ffh	; 6e42
; 5, INTRO TAPóN: PREP 2; NOUN2 52; SYNONYM 91,52; WHATO
	defb 044h,002h,045h,034h,024h,05bh,034h,064h,0ffh	; 6e45
; 5, ATACA CARTA: SYNONYM 91,255
	defb 024h,05bh,0ffh,0ffh	; 6e4e
; 5, CERRA _: PROCESS 36
	defb 04bh,024h,0ffh	; 6e52
; 5, DEJA TODO: DOALL 254
	defb 055h,0feh,0ffh	; 6e55
; 5, DEJA KUILL: CARRIED 43; MESSAGE 116; DESTROY 43; LET 175,44; SET 178; CLEAR 120; DONE
	defb 008h,02bh,026h,074h,02bh,02bh,033h,0afh,02ch,02fh,0b2h,030h,078h,016h,0ffh	; 6e58
; 5, DEJA _: AUTOD; DONE
	defb 020h,016h,0ffh	; 6e67
; 5, QUITA TODO: DOALL 253
	defb 055h,0fdh,0ffh	; 6e6a
; 5, QUITA _: AUTOR
	defb 022h,0ffh	; 6e6d
; 5, QUITA COLLA: CLEAR 111; CLEAR 250
	defb 030h,06fh,030h,0fah,0ffh	; 6e6f
; 5, QUITA _: DONE
	defb 016h,0ffh	; 6e74
; 5, PON TODO: DOALL 254
	defb 055h,0feh,0ffh	; 6e76
; 5, PON _: AUTOW
	defb 021h,0ffh	; 6e79
; 5, PON COLLA: NOTZERO 250; MES 80; COPYFF 250,51; SYSMESS 100; SPACE; MESSAGE 81; SET 87; GOTO 28; RESTART
	defb 00ch,0fah,04dh,050h,07dh,0fah,033h,036h,064h,039h,026h,051h,02fh,057h,025h,01ch	; 6e7b
	defb 075h,0ffh	; 6e8b
; 5, PON COLLA: MESSAGE 82; COPYFF 51,250; LET 111,8
	defb 026h,052h,07dh,033h,0fah,033h,06fh,008h,0ffh	; 6e8d
; 5, PON _: DONE
	defb 016h,0ffh	; 6e96
; 5, INTRO _: PROCESS 48; ABSENT @25; SYSMESS 26; NEWTEXT; DONE
	defb 04bh,030h,085h,019h,036h,01ah,05ch,016h,0ffh	; 6e98
; 5, INTRO _: NOUN2 51; ZERO 73; SETCO 1; PROCESS 38; DONE
	defb 045h,033h,00bh,049h,038h,001h,04bh,026h,016h,0ffh	; 6ea1
; 5, INTRO _: NOUN2 88; ZERO 97; SETCO 27; PROCESS 38; DONE
	defb 045h,058h,00bh,061h,038h,01bh,04bh,026h,016h,0ffh	; 6eab
; 5, INTRO BALA: NOUN2 66; CARRIED 14; SYSMESS 116; DONE
	defb 045h,042h,008h,00eh,036h,074h,016h,0ffh	; 6eb5
; 5, INTRO _: ZERO 26; NEWTEXT; NOTDONE
	defb 00bh,01ah,05ch,067h,0ffh	; 6ebd
; 5, INTRO TODO: DOALL 254
	defb 055h,0feh,0ffh	; 6ec2
; 5, INTRO _: HASAT 160; HASNAT 8; SYSMESS 86; COPYFF 25,51; SYSMESS 87; NEWLINE; DONE
	defb 03ah,0a0h,03bh,008h,036h,056h,07dh,019h,033h,036h,057h,034h,016h,0ffh	; 6ec5
; 5, INTRO _: NOUN2 88; HASNAT 15; SYSMESS 86; COPYFF 25,51; SYSMESS 87; NEWLINE; DONE
	defb 045h,058h,03bh,00fh,036h,056h,07dh,019h,033h,036h,057h,034h,016h,0ffh	; 6ed3
; 5, INTRO _: AUTOP @25
	defb 0e8h,019h,0ffh	; 6ee1
; 5, INTRO KUILL: CLEAR 97; SETCO 27; SYSMESS 95; DONE
	defb 030h,061h,038h,01bh,036h,05fh,016h,0ffh	; 6ee4
; 5, SACA _: PROCESS 48; ZERO 26; NEWTEXT; NOTDONE
	defb 04bh,030h,00bh,01ah,05ch,067h,0ffh	; 6eec
; 5, SACA _: ABSENT @25; SYSMESS 26; NEWTEXT; DONE
	defb 085h,019h,036h,01ah,05ch,016h,0ffh	; 6ef3
; 5, SACA _: NOUN2 51; ZERO 73; SETCO 1; PROCESS 38; DONE
	defb 045h,033h,00bh,049h,038h,001h,04bh,026h,016h,0ffh	; 6efa
; 5, SACA _: NOUN2 88; ZERO 97; SETCO 27; PROCESS 38; DONE
	defb 045h,058h,00bh,061h,038h,01bh,04bh,026h,016h,0ffh	; 6f04
; 5, SACA TODO: DOALL @25
	defb 0d5h,019h,0ffh	; 6f0e
; 5, SACA _: AUTOT @25; DONE
	defb 0e9h,019h,016h,0ffh	; 6f11
; 5, ENCEN CHISP: CARRIED 16; SYSMESS 91; SYSMESS 81; DONE
	defb 008h,010h,036h,05bh,036h,051h,016h,0ffh	; 6f15
; 5, ENCEN _: NOTCARR 16; SYSMESS 19; DONE
	defb 009h,010h,036h,013h,016h,0ffh	; 6f1d
; 5, ENCEN BOTEL: PRESENT 5; NOTZERO 223; NOTZERO 227; EQ 231,49; GOTO 27; RESTART
	defb 004h,005h,00ch,0dfh,00ch,0e3h,00dh,0e7h,031h,025h,01bh,075h,0ffh	; 6f23
; 5, ENCEN PETRO: AT 36; NOTZERO 136; LT 136,255; SYNONYM 255,154
	defb 000h,024h,00ch,088h,00fh,088h,0ffh,024h,0ffh,09ah,0ffh	; 6f30
; 5, ENCEN MUSGO: AT 36; NOTZERO 136; LT 136,255; MESSAGE 24; SET 136; DONE
	defb 000h,024h,00ch,088h,00fh,088h,0ffh,026h,018h,02fh,088h,016h,0ffh	; 6f3b
; 5, ENCEN MUSGO: AT 36; ZERO 136; MESSAGE 23; DONE
	defb 000h,024h,00bh,088h,026h,017h,016h,0ffh	; 6f48
; 5, ENCEN MUSGO: SYSMESS 26; DONE
	defb 036h,01ah,016h,0ffh	; 6f50
; 5, ENCEN DEPOS: PRESENT 4; NOTZERO 222; NOTZERO 226; SETCO @230; HASAT 9; GOTO 27; RESTART
	defb 004h,004h,00ch,0deh,00ch,0e2h,0b8h,0e6h,03ah,009h,025h,01bh,075h,0ffh	; 6f54
; 5, ENCEN DEPOS: PRESENT 4; NOTZERO 226; SETCO @230; HASAT 9; NOTZERO 0; SWAP 0,4; SYSMESS 91; NEWLINE; SET 87; RESTART
	defb 004h,004h,00ch,0e2h,0b8h,0e6h,03ah,009h,00ch,000h,02dh,000h,004h,036h,05bh,034h	; 6f62
	defb 02fh,057h,075h,0ffh	; 6f72
; 5, ENCEN DEPOS: PRESENT 4; NOTZERO 226; SETCO @230; HASAT 9; SWAP 0,4; SYSMESS 91; NEWLINE; DONE
	defb 004h,004h,00ch,0e2h,0b8h,0e6h,03ah,009h,02dh,000h,004h,036h,05bh,034h,016h,0ffh	; 6f76
; 5, APAGA DEPOS: PRESENT 0; NOTZERO 0; SWAP 0,4; SYSMESS 72; NEWLINE; SET 87; RESTART
	defb 004h,000h,00ch,000h,02dh,000h,004h,036h,048h,034h,02fh,057h,075h,0ffh	; 6f86
; 5, APAGA DEPOS: PRESENT 0; SWAP 0,4; SYSMESS 72; NEWLINE; DONE
	defb 004h,000h,02dh,000h,004h,036h,048h,034h,016h,0ffh	; 6f94
; 5, _ _: NOTZERO 0; ABSENT 0; SYSMESS 0; SYSMESS 51; DONE
	defb 00ch,000h,005h,000h,036h,000h,036h,033h,016h,0ffh	; 6f9e
; 5, SONRE CHICA: NOTSAME 38,155; SYSMESS 70; DONE
	defb 050h,026h,09bh,036h,046h,016h,0ffh	; 6fa8
; 5, SONRE CHICA: SYSMESS 128; SET 2; PROCESS 10; SYSMESS 51
	defb 036h,080h,02fh,002h,04bh,00ah,036h,033h,0ffh	; 6faf
; 5, SONRE CHICA: DONE
	defb 016h,0ffh	; 6fb8
; 5, GUIÑA CHICA: NOTSAME 38,155; SYSMESS 70; DONE
	defb 050h,026h,09bh,036h,046h,016h,0ffh	; 6fba
; 5, GUIÑA CHICA: SYSMESS 136; SET 2; PROCESS 10; SYSMESS 51
	defb 036h,088h,02fh,002h,04bh,00ah,036h,033h,0ffh	; 6fc1
; 5, GUIÑA CHICA: DONE
	defb 016h,0ffh	; 6fca
; 5, BESA CHICA: NOTSAME 38,155; SYSMESS 70; DONE
	defb 050h,026h,09bh,036h,046h,016h,0ffh	; 6fcc
; 5, BESA CHICA: SYSMESS 121; SET 2; PROCESS 10; SYSMESS 65; SPACE
	defb 036h,079h,02fh,002h,04bh,00ah,036h,041h,039h,0ffh	; 6fd3
; 5, BESA CHICA: SYSMESS 114; SYSMESS 110; SYSMESS 69; DONE
	defb 036h,072h,036h,06eh,036h,045h,016h,0ffh	; 6fdd
; 5, DAR _: NOUN2 23; SAME 38,155; LET 3,8; PROCESS 7; DONE
	defb 045h,017h,04ch,026h,09bh,033h,003h,008h,04bh,007h,016h,0ffh	; 6fe5
; 5, ATACA KUILL: PRESENT 43; MESSAGE 116; DESTROY 43; LET 175,44; SET 178; CLEAR 120; DONE
	defb 004h,02bh,026h,074h,02bh,02bh,033h,0afh,02ch,02fh,0b2h,030h,078h,016h,0ffh	; 6ff1
; 5, ATACA KUILL: SAME 175,38; SYSMESS 26; DONE
	defb 04ch,0afh,026h,036h,01ah,016h,0ffh	; 7000
; 5, ATACA _: LT 34,20; GT 34,32; NOTDONE
	defb 00fh,022h,014h,00eh,022h,020h,067h,0ffh	; 7007
; 5, ATACA _: PROCESS 6; ISNDONE; DONE
	defb 04bh,006h,073h,016h,0ffh	; 700f
; 5, ATACA _: PROCESS 29; ISNDONE; SYSMESS 20; DONE
	defb 04bh,01dh,073h,036h,014h,016h,0ffh	; 7014
; 5, ATACA _: COPYFF 34,2; MINUS 2,20; SYSMESS 89; PLUS 2,179; PROCESS 25; SYSMESS 51
	defb 07dh,022h,002h,032h,002h,014h,036h,059h,031h,002h,0b3h,04bh,019h,036h,033h,0ffh	; 701b
; 5, ATACA CONTR: NOTSAME 140,38; MESSAGE 128
	defb 050h,08ch,026h,026h,080h,0ffh	; 702b
; 5, ATACA CONTR: MESSAGE 157; SET 87; GOTO 28; RESTART
	defb 026h,09dh,02fh,057h,025h,01ch,075h,0ffh	; 7031
; 5, ATACA GUARD: MESSAGE 157; SET 87; GOTO 28; RESTART
	defb 026h,09dh,02fh,057h,025h,01ch,075h,0ffh	; 7039
; 5, ATACA MATóN: NOTSAME 140,38; MESSAGE 128
	defb 050h,08ch,026h,026h,080h,0ffh	; 7041
; 5, ATACA MATóN: MESSAGE 157; SET 87; GOTO 28; RESTART
	defb 026h,09dh,02fh,057h,025h,01ch,075h,0ffh	; 7047
; 5, ATACA MONO: SAME 38,190; MESSAGE 156; SET 87; GOTO 28; RESTART
	defb 04ch,026h,0beh,026h,09ch,02fh,057h,025h,01ch,075h,0ffh	; 704f
; 5, ATACA _: CLEAR @130
	defb 0b0h,082h,0ffh	; 705a
; 5, ATACA CHICA: ATLT 40; CREATE 42; DONE
	defb 003h,028h,02ch,02ah,016h,0ffh	; 705d
; 5, ATACA CHICA: ATGT 51; CREATE 42; DONE
	defb 002h,033h,02ch,02ah,016h,0ffh	; 7063
; 5, ATACA _: MESSAGE 158; SET 87; GOTO 28; RESTART
	defb 026h,09eh,02fh,057h,025h,01ch,075h,0ffh	; 7069
; 5, DERRA _: NOUN2 255; PROCESS 31; ISDONE; PRESENT @210; SET 216; PROCESS 34; DONE
	defb 045h,0ffh,04bh,01fh,072h,084h,0d2h,02fh,0d8h,04bh,022h,016h,0ffh	; 7071
; 5, DERRA _: LT 44,255; PROCESS 49; PROCESS 31; ISDONE; PRESENT @210; PROCESS 33; WHATO; PROCESS 31; ISDONE; PRESENT @210; PROCESS 34; DONE
	defb 00fh,02ch,0ffh,04bh,031h,04bh,01fh,072h,084h,0d2h,04bh,021h,064h,04bh,01fh,072h	; 707e
	defb 084h,0d2h,04bh,022h,016h,0ffh	; 708e
; 5, DERRA _: HASAT 1; SYSMESS 26; DONE
	defb 03ah,001h,036h,01ah,016h,0ffh	; 7094
; 5, DERRA _: HASAT 2; SYSMESS 26; DONE
	defb 03ah,002h,036h,01ah,016h,0ffh	; 709a
; 5, DERRA _: NOTEQ 51,255; SYSMESS 105; NEWLINE; DONE
	defb 04fh,033h,0ffh,036h,069h,034h,016h,0ffh	; 70a0
; 5, DERRA _: NOTDONE
	defb 067h,0ffh	; 70a8
; 5, LLENA _: NOUN2 255; SYSMESS 154; NEWLINE; DONE
	defb 045h,0ffh,036h,09ah,034h,016h,0ffh	; 70aa
; 5, LLENA _: PROCESS 31; ISDONE; PRESENT @210; PROCESS 33; PROCESS 49; PROCESS 31; ISDONE; PRESENT @210; PROCESS 34; DONE
	defb 04bh,01fh,072h,084h,0d2h,04bh,021h,04bh,031h,04bh,01fh,072h,084h,0d2h,04bh,022h	; 70b1
	defb 016h,0ffh	; 70c1
; 5, LLENA _: HASAT 1; SYSMESS 26; DONE
	defb 03ah,001h,036h,01ah,016h,0ffh	; 70c3
; 5, LLENA _: HASAT 2; SYSMESS 26; DONE
	defb 03ah,002h,036h,01ah,016h,0ffh	; 70c9
; 5, LLENA _: NOTEQ 51,255; SYSMESS 105; NEWLINE; DONE
	defb 04fh,033h,0ffh,036h,069h,034h,016h,0ffh	; 70cf
; 5, LLENA _: NOTDONE
	defb 067h,0ffh	; 70d7
; 5, AGARR KUILL: ISAT 43,27; SYNONYM 75,88
	defb 037h,02bh,01bh,024h,04bh,058h,0ffh	; 70d9
; 5, AGARR KUILL: SAME 38,175; MES 103; PROCESS 13; LET 175,254; CREATE 43; CLEAR 178; GET 43; DONE
	defb 04ch,026h,0afh,04dh,067h,04bh,00dh,033h,0afh,0feh,02ch,02bh,030h,0b2h,028h,02bh	; 70e0
	defb 016h,0ffh	; 70f0
; 5, AGARR _: NOTEQ 34,27; CARRIED 43; MESSAGE 116; DESTROY 43; LET 175,44; SET 178; CLEAR 120
	defb 04fh,022h,01bh,008h,02bh,026h,074h,02bh,02bh,033h,0afh,02ch,02fh,0b2h,030h,078h	; 70f2
	defb 0ffh	; 7102
; 5, AGARR TODO: DOALL 255
	defb 055h,0ffh,0ffh	; 7103
; 5, AGARR JAULA: PRESENT 27; ZERO 119; MES 103; SPACE; MES 101; MES 104; SYSMESS 69; DONE
	defb 004h,01bh,00bh,077h,04dh,067h,039h,04dh,065h,04dh,068h,036h,045h,016h,0ffh	; 7106
; 5, AGARR _: AUTOG; DONE
	defb 01fh,016h,0ffh	; 7115
; 5, DESCR _: PREP 2; SYNONYM 80,255
	defb 044h,002h,024h,050h,0ffh,0ffh	; 7118
; 5, DESCR _: RESTART
	defb 075h,0ffh	; 711e
; 5, EX _: PREP 2; HASAT 31; PROCESS 20; NEWLINE; DONE
	defb 044h,002h,03ah,01fh,04bh,014h,034h,016h,0ffh	; 7120
; 5, EX _: PREP 2; HASAT 2; PROCESS 21; NEWLINE; DONE
	defb 044h,002h,03ah,002h,04bh,015h,034h,016h,0ffh	; 7129
; 5, EX SELVA: AT 29; SYSMESS 134; DONE
	defb 000h,01dh,036h,086h,016h,0ffh	; 7132
; 5, EX KUILL: PRESENT 43; MESSAGE 98; DONE
	defb 004h,02bh,026h,062h,016h,0ffh	; 7138
; 5, EX KUILL: PRESENT 27; ISAT 43,27; MESSAGE 98; DONE
	defb 004h,01bh,037h,02bh,01bh,026h,062h,016h,0ffh	; 713e
; 5, EX KUILL: SAME 38,175; MESSAGE 98; DONE
	defb 04ch,026h,0afh,026h,062h,016h,0ffh	; 7147
; 5, EX CHICA: PRESENT 42; SYNONYM 80,107
	defb 004h,02ah,024h,050h,06bh,0ffh	; 714e
; 5, EX _: LT 34,20; SKIP 3
	defb 00fh,022h,014h,074h,003h,0ffh	; 7154
; 5, EX _: GT 34,32; SKIP 2
	defb 00eh,022h,020h,074h,002h,0ffh	; 715a
; 5, EX _: PROCESS 6; ISNDONE; DONE
	defb 04bh,006h,073h,016h,0ffh	; 7160
; 5, EX _: PLUS 2,193; SYSMESS @2; SYSMESS 51; DONE
	defb 031h,002h,0c1h,0b6h,002h,036h,033h,016h,0ffh	; 7165
; 5, EX PORTI: PROCESS 37; ZERO 2; SYSMESS 26; DONE
	defb 04bh,025h,00bh,002h,036h,01ah,016h,0ffh	; 716e
; 5, EX PORTI: ZERO @2; SYSMESS 98; SYSMESS 102; SYSMESS 51; DONE
	defb 08bh,002h,036h,062h,036h,066h,036h,033h,016h,0ffh	; 7176
; 5, EX PORTI: SYSMESS 125; SYSMESS 102; SYSMESS 51; DONE
	defb 036h,07dh,036h,066h,036h,033h,016h,0ffh	; 7180
; 5, CONTA BILLE: PROCESS 19; DONE
	defb 04bh,013h,016h,0ffh	; 7188
; 5, EX _: PROCESS 19
	defb 04bh,013h,0ffh	; 718c
; 5, I _: NOTZERO 0; ABSENT 0; ABSENT 17; SYSMESS 0; NEWLINE; DONE
	defb 00ch,000h,005h,000h,005h,011h,036h,000h,034h,016h,0ffh	; 718f
; 5, I _: ZERO 1; NOTWORN 19; NOTWORN 15; NOTWORN 11; NOTWORN 25; NOTWORN 24; NOTWORN 8; SYSMESS 10; DONE
	defb 00bh,001h,007h,013h,007h,00fh,007h,00bh,007h,019h,007h,018h,007h,008h,036h,00ah	; 719a
	defb 016h,0ffh	; 71aa
; 5, I _: NOTZERO 1; SYSMESS 9; LISTAT 254
	defb 00ch,001h,036h,009h,04ah,0feh,0ffh	; 71ac
; 5, I _: NOTWORN 19; NOTWORN 15; NOTWORN 11; NOTWORN 25; NOTWORN 24; NOTWORN 8; NEWLINE; DONE
	defb 007h,013h,007h,00fh,007h,00bh,007h,019h,007h,018h,007h,008h,034h,016h,0ffh	; 71b3
; 5, I _: SYSMESS 11; LISTAT 253; NEWLINE; DONE
	defb 036h,00bh,04ah,0fdh,034h,016h,0ffh	; 71c2
; 5, DECIR _: GT 34,19; LT 34,33; SYSMESS 70; DONE
	defb 00eh,022h,013h,00fh,022h,021h,036h,046h,016h,0ffh	; 71c9
; 5, DAR _: GT 44,19; LT 44,33; SYSMESS 70; DONE
	defb 00eh,02ch,013h,00fh,02ch,021h,036h,046h,016h,0ffh	; 71d3

; ----- proceso 5: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_5:
; SE _
	defb 007h,0ffh,0aah,069h	; 71dd
; ENTRA _
	defb 00bh,0ffh,0b8h,069h	; 71e1
; S _
	defb 002h,0ffh,0beh,069h	; 71e5
; SAL _
	defb 00ch,0ffh,0c6h,069h	; 71e9
; N _
	defb 001h,0ffh,0cch,069h	; 71ed
; EX TEMPL
	defb 050h,09ch,0d4h,069h	; 71f1
; EX TEMPL
	defb 050h,09ch,0deh,069h	; 71f5
; EX BLOQU
	defb 050h,0a8h,0e3h,069h	; 71f9
; EX CLARO
	defb 050h,0aeh,0e9h,069h	; 71fd
; ABRE PORTI
	defb 05ah,067h,0efh,069h	; 7201
; CERRA PORTI
	defb 05bh,067h,0fbh,069h	; 7205
; EX PORTI
	defb 050h,067h,001h,06ah	; 7209
; EX PORTI
	defb 050h,067h,012h,06ah	; 720d
; DECIR TEMPL
	defb 059h,09ch,019h,06ah	; 7211
; DECIR _
	defb 059h,0ffh,01eh,06ah	; 7215
; _ _
	defb 0ffh,0ffh,02ch,06ah	; 7219
; O _
	defb 004h,0ffh,037h,06ah	; 721d
; E _
	defb 003h,0ffh,03dh,06ah	; 7221
; E _
	defb 003h,0ffh,047h,06ah	; 7225
; E _
	defb 003h,0ffh,04bh,06ah	; 7229
; O _
	defb 004h,0ffh,051h,06ah	; 722d
; ENTRA _
	defb 00bh,0ffh,05ah,06ah	; 7231
; BAJA _
	defb 00ah,0ffh,060h,06ah	; 7235
; SUBE _
	defb 009h,0ffh,06ah,06ah	; 7239
; SAL _
	defb 00ch,0ffh,070h,06ah	; 723d
; SAL _
	defb 00ch,0ffh,07eh,06ah	; 7241
; SAL _
	defb 00ch,0ffh,086h,06ah	; 7245
; _ _
	defb 0ffh,0ffh,08ch,06ah	; 7249
; _ _
	defb 0ffh,0ffh,093h,06ah	; 724d
; EX ARBOL
	defb 050h,0a6h,098h,06ah	; 7251
; EX ARBOL
	defb 050h,0a6h,0a0h,06ah	; 7255
; EX ARBOL
	defb 050h,0a6h,0a6h,06ah	; 7259
; EX PAJAR
	defb 050h,0afh,0ach,06ah	; 725d
; EX PAJAR
	defb 050h,0afh,0b4h,06ah	; 7261
; EX PAJAR
	defb 050h,0afh,0bah,06ah	; 7265
; EX CASA
	defb 050h,0adh,0c0h,06ah	; 7269
; EX PORCH
	defb 050h,0ach,0c8h,06ah	; 726d
; EX CHARC
	defb 050h,0a5h,0d0h,06ah	; 7271
; EX CHARC
	defb 050h,0a5h,0deh,06ah	; 7275
; CAVA _
	defb 0c9h,0ffh,0e4h,06ah	; 7279
; EX TIERR
	defb 050h,0aah,0eah,06ah	; 727d
; APART HOJAS
	defb 039h,0a7h,0f8h,06ah	; 7281
; EX HOJAS
	defb 050h,0a7h,0feh,06ah	; 7285
; EX HOJAS
	defb 050h,0a7h,00ch,06bh	; 7289
; SUBE _
	defb 009h,0ffh,014h,06bh	; 728d
; SUBE _
	defb 009h,0ffh,028h,06bh	; 7291
; EX HOJAS
	defb 050h,0a7h,032h,06bh	; 7295
; APART BLOQU
	defb 039h,0a8h,038h,06bh	; 7299
; APART BLOQU
	defb 039h,0a8h,03eh,06bh	; 729d
; EX BLOQU
	defb 050h,0a8h,044h,06bh	; 72a1
; S _
	defb 002h,0ffh,052h,06bh	; 72a5
; N _
	defb 001h,0ffh,05ch,06bh	; 72a9
; N _
	defb 001h,0ffh,066h,06bh	; 72ad
; N _
	defb 001h,0ffh,076h,06bh	; 72b1
; N _
	defb 001h,0ffh,07ch,06bh	; 72b5
; CALEN COLLA
	defb 0ceh,052h,081h,06bh	; 72b9
; CALEN COLLA
	defb 0ceh,052h,098h,06bh	; 72bd
; CALEN COLLA
	defb 0ceh,052h,0a0h,06bh	; 72c1
; CALEN COLLA
	defb 0ceh,052h,0a8h,06bh	; 72c5
; DAR _
	defb 030h,0ffh,0ach,06bh	; 72c9
; DECIR BORRA
	defb 059h,01dh,0b8h,06bh	; 72cd
; DAR BILLE
	defb 030h,03ah,0bfh,06bh	; 72d1
; DAR _
	defb 030h,0ffh,0cbh,06bh	; 72d5
; DAR _
	defb 030h,0ffh,0d6h,06bh	; 72d9
; DAR _
	defb 030h,0ffh,0dfh,06bh	; 72dd
; DAR _
	defb 030h,0ffh,0e8h,06bh	; 72e1
; DECIR KUILL
	defb 059h,01bh,0eeh,06bh	; 72e5
; DECIR KUILL
	defb 059h,01bh,0f5h,06bh	; 72e9
; O _
	defb 004h,0ffh,0feh,06bh	; 72ed
; O _
	defb 004h,0ffh,009h,06ch	; 72f1
; E _
	defb 003h,0ffh,00dh,06ch	; 72f5
; SAL _
	defb 00ch,0ffh,016h,06ch	; 72f9
; ENTRA _
	defb 00bh,0ffh,020h,06ch	; 72fd
; COMPR MATóN
	defb 04ah,015h,02ch,06ch	; 7301
; DAR _
	defb 030h,0ffh,03ah,06ch	; 7305
; DECIR MATóN
	defb 059h,015h,046h,06ch	; 7309
; N _
	defb 001h,0ffh,04dh,06ch	; 730d
; N _
	defb 001h,0ffh,053h,06ch	; 7311
; N _
	defb 001h,0ffh,059h,06ch	; 7315
; _ _
	defb 0ffh,0ffh,062h,06ch	; 7319
; N _
	defb 001h,0ffh,06dh,06ch	; 731d
; DAR _
	defb 030h,0ffh,075h,06ch	; 7321
; DECIR GUARD
	defb 059h,014h,081h,06ch	; 7325
; N _
	defb 001h,0ffh,088h,06ch	; 7329
; N _
	defb 001h,0ffh,09bh,06ch	; 732d
; S _
	defb 002h,0ffh,0a2h,06ch	; 7331
; N _
	defb 001h,0ffh,0a8h,06ch	; 7335
; N _
	defb 001h,0ffh,0b4h,06ch	; 7339
; S _
	defb 002h,0ffh,0b8h,06ch	; 733d
; ENSEÑ _
	defb 0d0h,0ffh,0beh,06ch	; 7341
; DAR _
	defb 030h,0ffh,0c7h,06ch	; 7345
; DECIR CONTR
	defb 059h,01eh,0d3h,06ch	; 7349
; ENTRA _
	defb 00bh,0ffh,0dah,06ch	; 734d
; SAL _
	defb 00ch,0ffh,0e1h,06ch	; 7351
; ENSEÑ _
	defb 0d0h,0ffh,0e8h,06ch	; 7355
; COMPR DUEÑO
	defb 04ah,01fh,0f1h,06ch	; 7359
; COMPR BARCA
	defb 04ah,0abh,0f5h,06ch	; 735d
; DAR _
	defb 030h,0ffh,002h,06dh	; 7361
; COMPR BARCA
	defb 04ah,0abh,00eh,06dh	; 7365
; DECIR DUEÑO
	defb 059h,01fh,018h,06dh	; 7369
; APART MONO
	defb 039h,020h,01fh,06dh	; 736d
; DAR CASCA
	defb 030h,055h,026h,06dh	; 7371
; DAR CASCA
	defb 030h,055h,035h,06dh	; 7375
; DAR _
	defb 030h,0ffh,03eh,06dh	; 7379
; DECIR MONO
	defb 059h,020h,045h,06dh	; 737d
; GRITA _
	defb 05ch,0ffh,04eh,06dh	; 7381
; EX BARCA
	defb 050h,0abh,054h,06dh	; 7385
; EX BARCA
	defb 050h,0abh,05eh,06dh	; 7389
; EX BARCA
	defb 050h,0abh,066h,06dh	; 738d
; SUBE BARCA
	defb 009h,0abh,06ch,06dh	; 7391
; SUBE BARCA
	defb 009h,0abh,07eh,06dh	; 7395
; SUBE BARCA
	defb 009h,0abh,088h,06dh	; 7399
; CARGA RIFLE
	defb 056h,042h,08eh,06dh	; 739d
; AD _
	defb 038h,0ffh,095h,06dh	; 73a1
; DIBUJ _
	defb 02eh,0ffh,099h,06dh	; 73a5
; TEXTO _
	defb 02fh,0ffh,09dh,06dh	; 73a9
; GRABA RAM
	defb 055h,04ch,0a3h,06dh	; 73ad
; GRABA _
	defb 055h,0ffh,0a8h,06dh	; 73b1
; CARGA RAM
	defb 056h,04ch,0ach,06dh	; 73b5
; CARGA RAM
	defb 056h,04ch,0b2h,06dh	; 73b9
; CARGA _
	defb 056h,0ffh,0b4h,06dh	; 73bd
; FIN _
	defb 04fh,0ffh,0bah,06dh	; 73c1
; FIN _
	defb 04fh,0ffh,0bfh,06dh	; 73c5
; _ _
	defb 0ffh,0ffh,0c1h,06dh	; 73c9
; SALID _
	defb 032h,0ffh,0c7h,06dh	; 73cd
; SALID _
	defb 032h,0ffh,0cdh,06dh	; 73d1
; REZA _
	defb 068h,0ffh,0d1h,06dh	; 73d5
; DESCA _
	defb 028h,0ffh,0d3h,06dh	; 73d9
; DECIR CHICA
	defb 059h,017h,0d7h,06dh	; 73dd
; COME _
	defb 06eh,0ffh,0deh,06dh	; 73e1
; COME _
	defb 06eh,0ffh,0e6h,06dh	; 73e5
; COME _
	defb 06eh,0ffh,0ech,06dh	; 73e9
; BEBE _
	defb 03ah,0ffh,0fah,06dh	; 73ed
; BEBE _
	defb 03ah,0ffh,0feh,06dh	; 73f1
; BEBE _
	defb 03ah,0ffh,005h,06eh	; 73f5
; BEBE _
	defb 03ah,0ffh,00eh,06eh	; 73f9
; BEBE _
	defb 03ah,0ffh,021h,06eh	; 73fd
; ABRE DEPOS
	defb 05ah,032h,02ah,06eh	; 7401
; ABRE JAULA
	defb 05ah,058h,033h,06eh	; 7405
; ABRE _
	defb 05ah,0ffh,042h,06eh	; 7409
; INTRO TAPóN
	defb 053h,04bh,045h,06eh	; 740d
; ATACA CARTA
	defb 061h,033h,04eh,06eh	; 7411
; CERRA _
	defb 05bh,0ffh,052h,06eh	; 7415
; DEJA TODO
	defb 04ch,031h,055h,06eh	; 7419
; DEJA KUILL
	defb 04ch,01bh,058h,06eh	; 741d
; DEJA _
	defb 04ch,0ffh,067h,06eh	; 7421
; QUITA TODO
	defb 052h,031h,06ah,06eh	; 7425
; QUITA _
	defb 052h,0ffh,06dh,06eh	; 7429
; QUITA COLLA
	defb 052h,052h,06fh,06eh	; 742d
; QUITA _
	defb 052h,0ffh,074h,06eh	; 7431
; PON TODO
	defb 040h,031h,076h,06eh	; 7435
; PON _
	defb 040h,0ffh,079h,06eh	; 7439
; PON COLLA
	defb 040h,052h,07bh,06eh	; 743d
; PON COLLA
	defb 040h,052h,08dh,06eh	; 7441
; PON _
	defb 040h,0ffh,096h,06eh	; 7445
; INTRO _
	defb 053h,0ffh,098h,06eh	; 7449
; INTRO _
	defb 053h,0ffh,0a1h,06eh	; 744d
; INTRO _
	defb 053h,0ffh,0abh,06eh	; 7451
; INTRO BALA
	defb 053h,046h,0b5h,06eh	; 7455
; INTRO _
	defb 053h,0ffh,0bdh,06eh	; 7459
; INTRO TODO
	defb 053h,031h,0c2h,06eh	; 745d
; INTRO _
	defb 053h,0ffh,0c5h,06eh	; 7461
; INTRO _
	defb 053h,0ffh,0d3h,06eh	; 7465
; INTRO _
	defb 053h,0ffh,0e1h,06eh	; 7469
; INTRO KUILL
	defb 053h,01bh,0e4h,06eh	; 746d
; SACA _
	defb 054h,0ffh,0ech,06eh	; 7471
; SACA _
	defb 054h,0ffh,0f3h,06eh	; 7475
; SACA _
	defb 054h,0ffh,0fah,06eh	; 7479
; SACA _
	defb 054h,0ffh,004h,06fh	; 747d
; SACA TODO
	defb 054h,031h,00eh,06fh	; 7481
; SACA _
	defb 054h,0ffh,011h,06fh	; 7485
; ENCEN CHISP
	defb 062h,05ah,015h,06fh	; 7489
; ENCEN _
	defb 062h,0ffh,01dh,06fh	; 748d
; ENCEN BOTEL
	defb 062h,034h,023h,06fh	; 7491
; ENCEN PETRO
	defb 062h,049h,030h,06fh	; 7495
; ENCEN MUSGO
	defb 062h,09ah,03bh,06fh	; 7499
; ENCEN MUSGO
	defb 062h,09ah,048h,06fh	; 749d
; ENCEN MUSGO
	defb 062h,09ah,050h,06fh	; 74a1
; ENCEN DEPOS
	defb 062h,032h,054h,06fh	; 74a5
; ENCEN DEPOS
	defb 062h,032h,062h,06fh	; 74a9
; ENCEN DEPOS
	defb 062h,032h,076h,06fh	; 74ad
; APAGA DEPOS
	defb 063h,032h,086h,06fh	; 74b1
; APAGA DEPOS
	defb 063h,032h,094h,06fh	; 74b5
; _ _
	defb 0ffh,0ffh,09eh,06fh	; 74b9
; SONRE CHICA
	defb 07ah,017h,0a8h,06fh	; 74bd
; SONRE CHICA
	defb 07ah,017h,0afh,06fh	; 74c1
; SONRE CHICA
	defb 07ah,017h,0b8h,06fh	; 74c5
; GUIÑA CHICA
	defb 064h,017h,0bah,06fh	; 74c9
; GUIÑA CHICA
	defb 064h,017h,0c1h,06fh	; 74cd
; GUIÑA CHICA
	defb 064h,017h,0cah,06fh	; 74d1
; BESA CHICA
	defb 031h,017h,0cch,06fh	; 74d5
; BESA CHICA
	defb 031h,017h,0d3h,06fh	; 74d9
; BESA CHICA
	defb 031h,017h,0ddh,06fh	; 74dd
; DAR _
	defb 030h,0ffh,0e5h,06fh	; 74e1
; ATACA KUILL
	defb 061h,01bh,0f1h,06fh	; 74e5
; ATACA KUILL
	defb 061h,01bh,000h,070h	; 74e9
; ATACA _
	defb 061h,0ffh,007h,070h	; 74ed
; ATACA _
	defb 061h,0ffh,00fh,070h	; 74f1
; ATACA _
	defb 061h,0ffh,014h,070h	; 74f5
; ATACA _
	defb 061h,0ffh,01bh,070h	; 74f9
; ATACA CONTR
	defb 061h,01eh,02bh,070h	; 74fd
; ATACA CONTR
	defb 061h,01eh,031h,070h	; 7501
; ATACA GUARD
	defb 061h,014h,039h,070h	; 7505
; ATACA MATóN
	defb 061h,015h,041h,070h	; 7509
; ATACA MATóN
	defb 061h,015h,047h,070h	; 750d
; ATACA MONO
	defb 061h,020h,04fh,070h	; 7511
; ATACA _
	defb 061h,0ffh,05ah,070h	; 7515
; ATACA CHICA
	defb 061h,017h,05dh,070h	; 7519
; ATACA CHICA
	defb 061h,017h,063h,070h	; 751d
; ATACA _
	defb 061h,0ffh,069h,070h	; 7521
; DERRA _
	defb 03eh,0ffh,071h,070h	; 7525
; DERRA _
	defb 03eh,0ffh,07eh,070h	; 7529
; DERRA _
	defb 03eh,0ffh,094h,070h	; 752d
; DERRA _
	defb 03eh,0ffh,09ah,070h	; 7531
; DERRA _
	defb 03eh,0ffh,0a0h,070h	; 7535
; DERRA _
	defb 03eh,0ffh,0a8h,070h	; 7539
; LLENA _
	defb 03dh,0ffh,0aah,070h	; 753d
; LLENA _
	defb 03dh,0ffh,0b1h,070h	; 7541
; LLENA _
	defb 03dh,0ffh,0c3h,070h	; 7545
; LLENA _
	defb 03dh,0ffh,0c9h,070h	; 7549
; LLENA _
	defb 03dh,0ffh,0cfh,070h	; 754d
; LLENA _
	defb 03dh,0ffh,0d7h,070h	; 7551
; AGARR KUILL
	defb 04bh,01bh,0d9h,070h	; 7555
; AGARR KUILL
	defb 04bh,01bh,0e0h,070h	; 7559
; AGARR _
	defb 04bh,0ffh,0f2h,070h	; 755d
; AGARR TODO
	defb 04bh,031h,003h,071h	; 7561
; AGARR JAULA
	defb 04bh,058h,006h,071h	; 7565
; AGARR _
	defb 04bh,0ffh,015h,071h	; 7569
; DESCR _
	defb 04eh,0ffh,018h,071h	; 756d
; DESCR _
	defb 04eh,0ffh,01eh,071h	; 7571
; EX _
	defb 050h,0ffh,020h,071h	; 7575
; EX _
	defb 050h,0ffh,029h,071h	; 7579
; EX SELVA
	defb 050h,06ah,032h,071h	; 757d
; EX KUILL
	defb 050h,01bh,038h,071h	; 7581
; EX KUILL
	defb 050h,01bh,03eh,071h	; 7585
; EX KUILL
	defb 050h,01bh,047h,071h	; 7589
; EX CHICA
	defb 050h,017h,04eh,071h	; 758d
; EX _
	defb 050h,0ffh,054h,071h	; 7591
; EX _
	defb 050h,0ffh,05ah,071h	; 7595
; EX _
	defb 050h,0ffh,060h,071h	; 7599
; EX _
	defb 050h,0ffh,065h,071h	; 759d
; EX PORTI
	defb 050h,067h,06eh,071h	; 75a1
; EX PORTI
	defb 050h,067h,076h,071h	; 75a5
; EX PORTI
	defb 050h,067h,080h,071h	; 75a9
; CONTA BILLE
	defb 046h,03ah,088h,071h	; 75ad
; EX _
	defb 050h,0ffh,08ch,071h	; 75b1
; I _
	defb 04dh,0ffh,08fh,071h	; 75b5
; I _
	defb 04dh,0ffh,09ah,071h	; 75b9
; I _
	defb 04dh,0ffh,0ach,071h	; 75bd
; I _
	defb 04dh,0ffh,0b3h,071h	; 75c1
; I _
	defb 04dh,0ffh,0c2h,071h	; 75c5
; DECIR _
	defb 059h,0ffh,0c9h,071h	; 75c9
; DAR _
	defb 030h,0ffh,0d3h,071h	; 75cd
; fin del proceso 5
	defb 000h,000h	; 75d1
; 6, _ _: COPYFF 34,2; MINUS 2,20; LET 130,140; ADD 2,130; ADD 2,130; ADD 2,130; ADD 2,130; ADD 2,130; NOTSAME @130,38; SYSMESS 70; NOTDONE
	defb 07dh,022h,002h,032h,002h,014h,033h,082h,08ch,047h,002h,082h,047h,002h,082h,047h	; 75d3
	defb 002h,082h,047h,002h,082h,047h,002h,082h,0d0h,082h,026h,036h,046h,067h,0ffh	; 75e3

; ----- proceso 6: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_6:
; _ _
	defb 0ffh,0ffh,0d3h,075h	; 75f2
; fin del proceso 6
	defb 000h,000h	; 75f6
; 7, DAR _: CARRIED @51; NOTZERO 3; PROCESS @3; ISDONE; DONE
	defb 088h,033h,00ch,003h,0cbh,003h,072h,016h,0ffh	; 75f8
; 7, DAR _: CARRIED @51; MES @2; SYSMESS 111; SYSMESS 69; DONE
	defb 088h,033h,0cdh,002h,036h,06fh,036h,045h,016h,0ffh	; 7601
; 7, DAR _: WORN @51; SYSMESS 24; DONE
	defb 086h,033h,036h,018h,016h,0ffh	; 760b
; 7, DAR _: SYSMESS 28; DONE
	defb 036h,01ch,016h,0ffh	; 7611

; ----- proceso 7: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_7:
; DAR _
	defb 030h,0ffh,0f8h,075h	; 7615
; DAR _
	defb 030h,0ffh,001h,076h	; 7619
; DAR _
	defb 030h,0ffh,00bh,076h	; 761d
; DAR _
	defb 030h,0ffh,011h,076h	; 7621
; fin del proceso 7
	defb 000h,000h	; 7625
; 8, DAR _: CLEAR 2; PROCESS 10; SYSMESS 109; SYSMESS 111; SYSMESS 69; DONE
	defb 030h,002h,04bh,00ah,036h,06dh,036h,06fh,036h,045h,016h,0ffh	; 7627

; ----- proceso 8: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_8:
; DAR _
	defb 030h,0ffh,027h,076h	; 7633
; fin del proceso 8
	defb 000h,000h	; 7637
; 9, DESCA _: SYSMESS 114; SYSMESS 117; SYSMESS 69; SET 158; DONE
	defb 036h,072h,036h,075h,036h,045h,02fh,09eh,016h,0ffh	; 7639
; 9, GRITA CóMO: SYSMESS 114; SYSMESS 124; SYSMESS 123; SYSMESS 69; SET 65; DONE
	defb 036h,072h,036h,07ch,036h,07bh,036h,045h,02fh,041h,016h,0ffh	; 7643
; 9, I _: SYNONYM 72,255
	defb 024h,048h,0ffh,0ffh	; 764f
; 9, HAY _: SYSMESS 114; SYSMESS 132; SYSMESS 69; DONE
	defb 036h,072h,036h,084h,036h,045h,016h,0ffh	; 7653
; 9, BUENA _: SYSMESS 114; SYSMESS 110; SYSMESS 69; DONE
	defb 036h,072h,036h,06eh,036h,045h,016h,0ffh	; 765b
; 9, GRACI _: SYSMESS 114; SYSMESS 135; SYSMESS 69; DONE
	defb 036h,072h,036h,087h,036h,045h,016h,0ffh	; 7663
; 9, ACOMP _: EQ 156,10; CLEAR 158; SYSMESS 114; SYSMESS 112; SYSMESS 69; DONE
	defb 00dh,09ch,00ah,030h,09eh,036h,072h,036h,070h,036h,045h,016h,0ffh	; 766b
; 9, _ _: SYSMESS 74
	defb 036h,04ah,0ffh	; 7678

; ----- proceso 9: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_9:
; DESCA _
	defb 028h,0ffh,039h,076h	; 767b
; GRITA CóMO
	defb 05ch,027h,043h,076h	; 767f
; I _
	defb 04dh,0ffh,04fh,076h	; 7683
; HAY _
	defb 048h,0ffh,053h,076h	; 7687
; BUENA _
	defb 047h,0ffh,05bh,076h	; 768b
; GRACI _
	defb 044h,0ffh,063h,076h	; 768f
; ACOMP _
	defb 05fh,0ffh,06bh,076h	; 7693
; _ _
	defb 0ffh,0ffh,078h,076h	; 7697
; fin del proceso 9
	defb 000h,000h	; 769b
; 10, _ _: ZERO 65; ZERO 2; SYSMESS 122; DONE
	defb 00bh,041h,00bh,002h,036h,07ah,016h,0ffh	; 769d
; 10, _ _: ZERO 65; SYSMESS 182; DONE
	defb 00bh,041h,036h,0b6h,016h,0ffh	; 76a5
; 10, _ _: SYSMESS 123
	defb 036h,07bh,0ffh	; 76ab

; ----- proceso 10: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_10:
; _ _
	defb 0ffh,0ffh,09dh,076h	; 76ae
; _ _
	defb 0ffh,0ffh,0a5h,076h	; 76b2
; _ _
	defb 0ffh,0ffh,0abh,076h	; 76b6
; fin del proceso 10
	defb 000h,000h	; 76ba
; 11, _ _: WINDOW 2; WINAT 1,0; WINSIZE 14,127; WINDOW 3; WINAT 0,0; WINSIZE 1,127; MODE 2; PROCESS 47
	defb 04eh,002h,052h,001h,000h,06bh,00eh,07fh,04eh,003h,052h,000h,000h,06bh,001h,07fh	; 76bc
	defb 051h,002h,04bh,02fh,0ffh	; 76cc

; ----- proceso 11: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_11:
; _ _
	defb 0ffh,0ffh,0bch,076h	; 76d1
; fin del proceso 11
	defb 000h,000h	; 76d5
; 12, _ _: WINDOW 3; LET 2,41
	defb 04eh,003h,033h,002h,029h,0ffh	; 76d7
; 12, _ _: PRINTAT 0,0; ZERO 32; GT 31,9; MINUS 2,1; GT 31,99; MINUS 2,1
	defb 063h,000h,000h,00bh,020h,00eh,01fh,009h,032h,002h,001h,00eh,01fh,063h,032h,002h	; 76dd
	defb 001h,0ffh	; 76ed
; 12, _ _: NOTZERO 32; MINUS 2,2; GT 32,2; MINUS 2,1; EQ 32,3; LT 31,232; PLUS 2,1
	defb 00ch,020h,032h,002h,002h,00eh,020h,002h,032h,002h,001h,00dh,020h,003h,00fh,01fh	; 76ef
	defb 0e8h,031h,002h,001h,0ffh	; 76ff
; 12, _ _: GT 32,38; MINUS 2,1; EQ 32,39; LT 31,16; PLUS 2,1
	defb 00eh,020h,026h,032h,002h,001h,00dh,020h,027h,00fh,01fh,010h,031h,002h,001h,0ffh	; 7704
; 12, _ _: TAB @2; DPRINT 31; WINDOW 1; NOTDONE
	defb 0f6h,002h,01bh,01fh,04eh,001h,067h,0ffh	; 7714

; ----- proceso 12: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_12:
; _ _
	defb 0ffh,0ffh,0d7h,076h	; 771c
; _ _
	defb 0ffh,0ffh,0ddh,076h	; 7720
; _ _
	defb 0ffh,0ffh,0efh,076h	; 7724
; _ _
	defb 0ffh,0ffh,004h,077h	; 7728
; _ _
	defb 0ffh,0ffh,014h,077h	; 772c
; fin del proceso 12
	defb 000h,000h	; 7730
; 13, _ _: ZERO 1; NEWLINE; NOTDONE
	defb 00bh,001h,034h,067h,0ffh	; 7732
; 13, _ _: SPACE; SYSMESS 84; PROCESS 14
	defb 039h,036h,054h,04bh,00eh,0ffh	; 7737

; ----- proceso 13: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_13:
; _ _
	defb 0ffh,0ffh,032h,077h	; 773d
; _ _
	defb 0ffh,0ffh,037h,077h	; 7741
; fin del proceso 13
	defb 000h,000h	; 7745
; 14, _ _: CLEAR 2
	defb 030h,002h,0ffh	; 7747
; 14, _ _: CARRIED @2; CREATE @2; EQ 2,0; SETCO 0; SYSMESS 133; GOTO 27; SET 87; RESTART
	defb 088h,002h,0ach,002h,00dh,002h,000h,038h,000h,036h,085h,025h,01bh,02fh,057h,075h	; 774a
	defb 0ffh	; 775a
; 14, _ _: PLUS 2,1; LT 2,50; SKIP 254
	defb 031h,002h,001h,00fh,002h,032h,074h,0feh,0ffh	; 775b

; ----- proceso 14: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_14:
; _ _
	defb 0ffh,0ffh,047h,077h	; 7764
; _ _
	defb 0ffh,0ffh,04ah,077h	; 7768
; _ _
	defb 0ffh,0ffh,05bh,077h	; 776c
; fin del proceso 14
	defb 000h,000h	; 7770
; 15, _ _: NOTZERO 70; CHANCE 80; SKIP 2
	defb 00ch,046h,00ah,050h,074h,002h,0ffh	; 7772
; 15, _ _: CLEAR 70; CHANCE 50; GOTO @69; DONE
	defb 030h,046h,00ah,032h,0a5h,045h,016h,0ffh	; 7779
; 15, _ _: GOTO 55; DONE
	defb 025h,037h,016h,0ffh	; 7781
; 15, _ _: CLEAR 2; CHANCE 50; SKIP 3
	defb 030h,002h,00ah,032h,074h,003h,0ffh	; 7785
; 15, _ _: EQ 2,51; DONE
	defb 00dh,002h,033h,016h,0ffh	; 778c
; 15, _ _: COPYOF @2,3; EQ 3,29; PLACE @2,34
	defb 0f7h,002h,003h,00dh,003h,01dh,0aeh,002h,022h,0ffh	; 7791
; 15, _ _: PLUS 2,1; SKIP 253
	defb 031h,002h,001h,074h,0fdh,0ffh	; 779b

; ----- proceso 15: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_15:
; _ _
	defb 0ffh,0ffh,072h,077h	; 77a1
; _ _
	defb 0ffh,0ffh,079h,077h	; 77a5
; _ _
	defb 0ffh,0ffh,081h,077h	; 77a9
; _ _
	defb 0ffh,0ffh,085h,077h	; 77ad
; _ _
	defb 0ffh,0ffh,08ch,077h	; 77b1
; _ _
	defb 0ffh,0ffh,091h,077h	; 77b5
; _ _
	defb 0ffh,0ffh,09bh,077h	; 77b9
; fin del proceso 15
	defb 000h,000h	; 77bd
; 16, _ _: CLEAR 3; LET 2,156; LET 33,1; PROCESS 17; GT 3,1; SYSMESS 160
	defb 030h,003h,033h,002h,09ch,033h,021h,001h,04bh,011h,00eh,003h,001h,036h,0a0h,0ffh	; 77bf
; 16, _ _: EQ 3,1; SYSMESS 161
	defb 00dh,003h,001h,036h,0a1h,0ffh	; 77cf
; 16, _ _: SYSMESS @2; SYSMESS 158
	defb 0b6h,002h,036h,09eh,0ffh	; 77d5

; ----- proceso 16: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_16:
; _ _
	defb 0ffh,0ffh,0bfh,077h	; 77da
; _ _
	defb 0ffh,0ffh,0cfh,077h	; 77de
; _ _
	defb 0ffh,0ffh,0d5h,077h	; 77e2
; fin del proceso 16
	defb 000h,000h	; 77e6
; 17, _ _: COPYFF 38,80; MOVE 80; PROCESS 18
	defb 07dh,026h,050h,06ah,050h,04bh,012h,0ffh	; 77e8
; 17, _ _: PLUS 33,1; LT 33,13; REDO
	defb 031h,021h,001h,00fh,021h,00dh,06ch,0ffh	; 77f0

; ----- proceso 17: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_17:
; _ _
	defb 0ffh,0ffh,0e8h,077h	; 77f8
; _ _
	defb 0ffh,0ffh,0f0h,077h	; 77fc
; fin del proceso 17
	defb 000h,000h	; 7800
; 18, _ _: EQ 3,1; SYSMESS 157
	defb 00dh,003h,001h,036h,09dh,0ffh	; 7802
; 18, _ _: GT 3,1; SYSMESS 159
	defb 00eh,003h,001h,036h,09fh,0ffh	; 7808
; 18, _ _: NOTZERO 3; SYSMESS @2
	defb 00ch,003h,0b6h,002h,0ffh	; 780e
; 18, _ _: COPYFF 33,2; PLUS 2,161; PLUS 3,1
	defb 07dh,021h,002h,031h,002h,0a1h,031h,003h,001h,0ffh	; 7813

; ----- proceso 18: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_18:
; _ _
	defb 0ffh,0ffh,002h,078h	; 781d
; _ _
	defb 0ffh,0ffh,008h,078h	; 7821
; _ _
	defb 0ffh,0ffh,00eh,078h	; 7825
; _ _
	defb 0ffh,0ffh,013h,078h	; 7829
; fin del proceso 18
	defb 000h,000h	; 782d
; 19, _ _: EQ 51,255; NOTDONE
	defb 00dh,033h,0ffh,067h,0ffh	; 782f
; 19, _ _: ABSENT @51; SYSMESS 26; DONE
	defb 085h,033h,036h,01ah,016h,0ffh	; 7834
; 19, _ _: COPYFF 51,2; PLUS 2,206; SYSMESS @2
	defb 07dh,033h,002h,031h,002h,0ceh,0b6h,002h,0ffh	; 783a
; 19, _ BILLE: PRESENT 21; SPACE; SYSMESS 76; PRINT 79; SYSMESS 77; DONE
	defb 004h,015h,039h,036h,04ch,035h,04fh,036h,04dh,016h,0ffh	; 7843
; 19, _ _: HASAT 31; SPACE; PROCESS 20
	defb 03ah,01fh,039h,04bh,014h,0ffh	; 784e
; 19, _ _: HASAT 2; PROCESS 21
	defb 03ah,002h,04bh,015h,0ffh	; 7854
; 19, _ _: NEWLINE
	defb 034h,0ffh	; 7859

; ----- proceso 19: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_19:
; _ _
	defb 0ffh,0ffh,02fh,078h	; 785b
; _ _
	defb 0ffh,0ffh,034h,078h	; 785f
; _ _
	defb 0ffh,0ffh,03ah,078h	; 7863
; _ BILLE
	defb 0ffh,03ah,043h,078h	; 7867
; _ _
	defb 0ffh,0ffh,04eh,078h	; 786b
; _ _
	defb 0ffh,0ffh,054h,078h	; 786f
; _ _
	defb 0ffh,0ffh,059h,078h	; 7873
; fin del proceso 19
	defb 000h,000h	; 7877
; 20, _ CARTA: ZERO 73; SYSMESS 98; PROCESS 40; SYSMESS 65; DONE
	defb 00bh,049h,036h,062h,04bh,028h,036h,041h,016h,0ffh	; 7879
; 20, _ CARTA: EQ 55,1; SYSMESS 78; PROCESS 40; SYSMESS 65; DONE
	defb 00dh,037h,001h,036h,04eh,04bh,028h,036h,041h,016h,0ffh	; 7883
; 20, _ JAULA: ZERO 97; SYSMESS 98; PROCESS 40; SYSMESS 65; SPACE
	defb 00bh,061h,036h,062h,04bh,028h,036h,041h,039h,0ffh	; 788e
; 20, _ JAULA: EQ 55,3; SYSMESS 78; PROCESS 40; SYSMESS 65; DONE
	defb 00dh,037h,003h,036h,04eh,04bh,028h,036h,041h,016h,0ffh	; 7898
; 20, _ CAJóN: NOTEQ 122,255; SYSMESS 98; PROCESS 40; SYSMESS 65; DONE
	defb 04fh,07ah,0ffh,036h,062h,04bh,028h,036h,041h,016h,0ffh	; 78a3
; 20, _ CAJóN: EQ 55,63; SYSMESS 78; PROCESS 40; SYSMESS 65; DONE
	defb 00dh,037h,03fh,036h,04eh,04bh,028h,036h,041h,016h,0ffh	; 78ae
; 20, _ _: SYSMESS 79
	defb 036h,04fh,0ffh	; 78b9
; 20, _ _: LISTAT @51
	defb 0cah,033h,0ffh	; 78bc

; ----- proceso 20: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_20:
; _ CARTA
	defb 0ffh,033h,079h,078h	; 78bf
; _ CARTA
	defb 0ffh,033h,083h,078h	; 78c3
; _ JAULA
	defb 0ffh,058h,08eh,078h	; 78c7
; _ JAULA
	defb 0ffh,058h,098h,078h	; 78cb
; _ CAJóN
	defb 0ffh,0a9h,0a3h,078h	; 78cf
; _ CAJóN
	defb 0ffh,0a9h,0aeh,078h	; 78d3
; _ _
	defb 0ffh,0ffh,0b9h,078h	; 78d7
; _ _
	defb 0ffh,0ffh,0bch,078h	; 78db
; fin del proceso 20
	defb 000h,000h	; 78df
; 21, _ _: PROCESS 32; ZERO @212; SPACE; SYSMESS 98; PROCESS 40; SYSMESS 65; DONE
	defb 04bh,020h,08bh,0d4h,039h,036h,062h,04bh,028h,036h,041h,016h,0ffh	; 78e1
; 21, _ _: NOTZERO @212; ZERO @213; SPACE; SYSMESS 75; PROCESS 40; SYSMESS 65; DONE
	defb 08ch,0d4h,08bh,0d5h,039h,036h,04bh,04bh,028h,036h,041h,016h,0ffh	; 78ee
; 21, _ _: SPACE; SYSMESS 79; PLUS 51,226; COPYFF @51,51; SYSMESS 100
	defb 039h,036h,04fh,031h,033h,0e2h,0fdh,033h,033h,036h,064h,0ffh	; 78fb

; ----- proceso 21: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_21:
; _ _
	defb 0ffh,0ffh,0e1h,078h	; 7907
; _ _
	defb 0ffh,0ffh,0eeh,078h	; 790b
; _ _
	defb 0ffh,0ffh,0fbh,078h	; 790f
; fin del proceso 21
	defb 000h,000h	; 7913
; 22, _ _: CLEAR 3; CLEAR 2; LET 80,179; LET 75,140; PROCESS 23; GT 3,1; SYSMESS 178
	defb 030h,003h,030h,002h,033h,050h,0b3h,033h,04bh,08ch,04bh,017h,00eh,003h,001h,036h	; 7915
	defb 0b2h,0ffh	; 7925
; 22, _ _: EQ 3,1; SYSMESS 174
	defb 00dh,003h,001h,036h,0aeh,0ffh	; 7927
; 22, _ _: NOTZERO 2; PROCESS 25; SYSMESS 176
	defb 00ch,002h,04bh,019h,036h,0b0h,0ffh	; 792d

; ----- proceso 22: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_22:
; _ _
	defb 0ffh,0ffh,015h,079h	; 7934
; _ _
	defb 0ffh,0ffh,027h,079h	; 7938
; _ _
	defb 0ffh,0ffh,02dh,079h	; 793c
; fin del proceso 22
	defb 000h,000h	; 7940
; 23, _ _: SAME @75,38; COPYFF 75,92; PLUS 92,4; ZERO @92; PROCESS 24
	defb 0cch,04bh,026h,07dh,04bh,05ch,031h,05ch,004h,08bh,05ch,04bh,018h,0ffh	; 7942
; 23, _ _: PLUS 80,1; PLUS 75,5; LT 75,205; REDO
	defb 031h,050h,001h,031h,04bh,005h,00fh,04bh,0cdh,06ch,0ffh	; 7950

; ----- proceso 23: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_23:
; _ _
	defb 0ffh,0ffh,042h,079h	; 795b
; _ _
	defb 0ffh,0ffh,050h,079h	; 795f
; fin del proceso 23
	defb 000h,000h	; 7963
; 24, _ _: EQ 3,1; SYSMESS 175
	defb 00dh,003h,001h,036h,0afh,0ffh	; 7965
; 24, _ _: GT 3,1; SYSMESS 177
	defb 00eh,003h,001h,036h,0b1h,0ffh	; 796b
; 24, _ _: NOTZERO 3; PROCESS 25
	defb 00ch,003h,04bh,019h,0ffh	; 7971
; 24, _ _: PLUS 3,1; COPYFF 80,2
	defb 031h,003h,001h,07dh,050h,002h,0ffh	; 7976

; ----- proceso 24: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_24:
; _ _
	defb 0ffh,0ffh,065h,079h	; 797d
; _ _
	defb 0ffh,0ffh,06bh,079h	; 7981
; _ _
	defb 0ffh,0ffh,071h,079h	; 7985
; _ _
	defb 0ffh,0ffh,076h,079h	; 7989
; fin del proceso 24
	defb 000h,000h	; 798d
; 25, _ _: EQ 2,182; NOTZERO 65; SYSMESS 123; DONE
	defb 00dh,002h,0b6h,00ch,041h,036h,07bh,016h,0ffh	; 798f
; 25, _ _: SYSMESS @2
	defb 0b6h,002h,0ffh	; 7998

; ----- proceso 25: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_25:
; _ _
	defb 0ffh,0ffh,08fh,079h	; 799b
; _ _
	defb 0ffh,0ffh,098h,079h	; 799f
; fin del proceso 25
	defb 000h,000h	; 79a3
; 26, _ _: LET 2,20; LET 130,140
	defb 033h,002h,014h,033h,082h,08ch,0ffh	; 79a5
; 26, _ _: LT 34,255; SAME @130,38; SET 34; NOTDONE
	defb 00fh,022h,0ffh,0cch,082h,026h,02fh,022h,067h,0ffh	; 79ac
; 26, _ _: SAME @130,38; COPYFF 2,34
	defb 0cch,082h,026h,07dh,002h,022h,0ffh	; 79b6
; 26, _ _: PLUS 2,1; PLUS 130,5; LT 130,205; SKIP 253
	defb 031h,002h,001h,031h,082h,005h,00fh,082h,0cdh,074h,0fdh,0ffh	; 79bd
; 26, _ _: LT 34,33; EQ 34,29; SYNONYM 255,29
	defb 00fh,022h,021h,00dh,022h,01dh,024h,0ffh,01dh,0ffh	; 79c9

; ----- proceso 26: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_26:
; _ _
	defb 0ffh,0ffh,0a5h,079h	; 79d3
; _ _
	defb 0ffh,0ffh,0ach,079h	; 79d7
; _ _
	defb 0ffh,0ffh,0b6h,079h	; 79db
; _ _
	defb 0ffh,0ffh,0bdh,079h	; 79df
; _ _
	defb 0ffh,0ffh,0c9h,079h	; 79e3
; fin del proceso 26
	defb 000h,000h	; 79e7
; 27, _ _: NOTDONE
	defb 067h,0ffh	; 79e9

; ----- proceso 27: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_27:
; _ _
	defb 0ffh,0ffh,0e9h,079h	; 79eb
; fin del proceso 27
	defb 000h,000h	; 79ef
; 28, _ _: AT 29; ZERO 70; LET 70,5; PROCESS 61
	defb 000h,01dh,00bh,046h,033h,046h,005h,04bh,03dh,0ffh	; 79f1
; 28, _ _: AT 52; PROCESS 61
	defb 000h,034h,04bh,03dh,0ffh	; 79fb
; 28, _ _: NOTCARR 21; ISNOTAT 21,44; DESTROY 21
	defb 009h,015h,058h,015h,02ch,02bh,015h,0ffh	; 7a00
; 28, _ _: NOTCARR 22; ISNOTAT 22,44; DESTROY 22
	defb 009h,016h,058h,016h,02ch,02bh,016h,0ffh	; 7a08
; 28, _ _: NOTZERO 248; ZERO 101; PROCESS 53
	defb 00ch,0f8h,00bh,065h,04bh,035h,0ffh	; 7a10
; 28, _ _: NOTDONE
	defb 067h,0ffh	; 7a17

; ----- proceso 28: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_28:
; _ _
	defb 0ffh,0ffh,0f1h,079h	; 7a19
; _ _
	defb 0ffh,0ffh,0fbh,079h	; 7a1d
; _ _
	defb 0ffh,0ffh,000h,07ah	; 7a21
; _ _
	defb 0ffh,0ffh,008h,07ah	; 7a25
; _ _
	defb 0ffh,0ffh,010h,07ah	; 7a29
; _ _
	defb 0ffh,0ffh,017h,07ah	; 7a2d
; fin del proceso 28
	defb 000h,000h	; 7a31
; 29, _ _: CLEAR 80; PROCESS 49; LT 51,255; CARRIED @51; HASAT 5; DONE
	defb 030h,050h,04bh,031h,00fh,033h,0ffh,088h,033h,03ah,005h,016h,0ffh	; 7a33
; 29, _ _: CARRIED @80; SETCO @80; HASAT 5; DONE
	defb 088h,050h,0b8h,050h,03ah,005h,016h,0ffh	; 7a40
; 29, _ _: PLUS 80,1; LT 80,50; SKIP 254
	defb 031h,050h,001h,00fh,050h,032h,074h,0feh,0ffh	; 7a48
; 29, _ _: NOTDONE
	defb 067h,0ffh	; 7a51

; ----- proceso 29: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_29:
; _ _
	defb 0ffh,0ffh,033h,07ah	; 7a53
; _ _
	defb 0ffh,0ffh,040h,07ah	; 7a57
; _ _
	defb 0ffh,0ffh,048h,07ah	; 7a5b
; _ _
	defb 0ffh,0ffh,051h,07ah	; 7a5f
; fin del proceso 29
	defb 000h,000h	; 7a63
; 30, _ _: SYSMESS 192; COPYFF 34,2; LET 3,179; PLUS 2,159; PROCESS 25; SYSMESS 176
	defb 036h,0c0h,07dh,022h,002h,033h,003h,0b3h,031h,002h,09fh,04bh,019h,036h,0b0h,0ffh	; 7a65

; ----- proceso 30: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_30:
; _ _
	defb 0ffh,0ffh,065h,07ah	; 7a75
; fin del proceso 30
	defb 000h,000h	; 7a79
; 31, _ _: HASAT 2; PROCESS 32; DONE
	defb 03ah,002h,04bh,020h,016h,0ffh	; 7a7b
; 31, _ _: HASNAT 1; SET 210; NOTDONE
	defb 03bh,001h,02fh,0d2h,067h,0ffh	; 7a81
; 31, _ _: CLEAR 2; COPYFF 51,3
	defb 030h,002h,07dh,033h,003h,0ffh	; 7a87
; 31, _ _: SETCO @2; HASAT 2; PROCESS 32; NOTZERO @212; NOTZERO @213; SAME @214,3; WHATO; DONE
	defb 0b8h,002h,03ah,002h,04bh,020h,08ch,0d4h,08ch,0d5h,0cch,0d6h,003h,064h,016h,0ffh	; 7a8d
; 31, _ _: PLUS 2,1; LT 2,8; SKIP 254
	defb 031h,002h,001h,00fh,002h,008h,074h,0feh,0ffh	; 7a9d
; 31, _ _: NOTDONE
	defb 067h,0ffh	; 7aa6

; ----- proceso 31: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_31:
; _ _
	defb 0ffh,0ffh,07bh,07ah	; 7aa8
; _ _
	defb 0ffh,0ffh,081h,07ah	; 7aac
; _ _
	defb 0ffh,0ffh,087h,07ah	; 7ab0
; _ _
	defb 0ffh,0ffh,08dh,07ah	; 7ab4
; _ _
	defb 0ffh,0ffh,09dh,07ah	; 7ab8
; _ _
	defb 0ffh,0ffh,0a6h,07ah	; 7abc
; fin del proceso 31
	defb 000h,000h	; 7ac0
; 32, _ _: HASNAT 2; NOTDONE
	defb 03bh,002h,067h,0ffh	; 7ac2
; 32, _ _: COPYFF 51,210; COPYFF 54,211; COPYFF 51,212; PLUS 212,218; COPYFF 51,214; PLUS 214,226; COPYFF 51,213; PLUS 213,222; COPYFF 51,215; PLUS
; 215,230
	defb 07dh,033h,0d2h,07dh,036h,0d3h,07dh,033h,0d4h,031h,0d4h,0dah,07dh,033h,0d6h,031h	; 7ac6
	defb 0d6h,0e2h,07dh,033h,0d5h,031h,0d5h,0deh,07dh,033h,0d7h,031h,0d7h,0e6h,0ffh	; 7ad6

; ----- proceso 32: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_32:
; _ _
	defb 0ffh,0ffh,0c2h,07ah	; 7ae5
; _ _
	defb 0ffh,0ffh,0c6h,07ah	; 7ae9
; fin del proceso 32
	defb 000h,000h	; 7aed
; 33, _ _: COPYFF 210,216; COPYFF 211,217; COPYFF 212,218; COPYFF 214,220; COPYFF 213,219; COPYFF 215,221
	defb 07dh,0d2h,0d8h,07dh,0d3h,0d9h,07dh,0d4h,0dah,07dh,0d6h,0dch,07dh,0d5h,0dbh,07dh	; 7aef
	defb 0d7h,0ddh,0ffh	; 7aff

; ----- proceso 33: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_33:
; _ _
	defb 0ffh,0ffh,0efh,07ah	; 7b02
; fin del proceso 33
	defb 000h,000h	; 7b06
; 34, _ _: SETCO @210; NOTSAME 210,216; SKIP 3
	defb 0b8h,0d2h,050h,0d2h,0d8h,074h,003h,0ffh	; 7b08
; 34, _ _: SYSMESS 150; HASAT 6; SYSMESS 151; SKIP 1
	defb 036h,096h,03ah,006h,036h,097h,074h,001h,0ffh	; 7b10
; 34, _ _: SYSMESS 152
	defb 036h,098h,0ffh	; 7b19
; 34, _ _: SYSMESS 153; PROCESS 40; SYSMESS 51; DONE
	defb 036h,099h,04bh,028h,036h,033h,016h,0ffh	; 7b1c
; 34, _ _: ZERO @212; PROCESS 38; DONE
	defb 08bh,0d4h,04bh,026h,016h,0ffh	; 7b24
; 34, _ _: ZERO @213; SYSMESS 149; PROCESS 40; SYSMESS 51; DONE
	defb 08bh,0d5h,036h,095h,04bh,028h,036h,033h,016h,0ffh	; 7b2a
; 34, _ _: EQ 216,254; ADVERB 2; MINUS @213,1; COPYFF @214,2; SETCO @2; MES 152; SKIP 1
	defb 00dh,0d8h,0feh,011h,002h,0b2h,0d5h,001h,0fdh,0d6h,002h,0b8h,002h,04dh,098h,074h	; 7b34
	defb 001h,0ffh	; 7b44
; 34, _ _: EQ 216,254; CLEAR @213; SYSMESS 148
	defb 00dh,0d8h,0feh,0b0h,0d5h,036h,094h,0ffh	; 7b46
; 34, _ _: EQ 216,254; MESSAGE 28; COPYFF @214,2; SETCO @2; HASAT 9; LET 136,10
	defb 00dh,0d8h,0feh,026h,01ch,0fdh,0d6h,002h,0b8h,002h,03ah,009h,033h,088h,00ah,0ffh	; 7b4e
; 34, _ _: EQ 216,254; DONE
	defb 00dh,0d8h,0feh,016h,0ffh	; 7b5e
; 34, _ _: EQ 216,255; CLEAR @213; SYSMESS 148; SYSMESS 155; NEWLINE; DONE
	defb 00dh,0d8h,0ffh,0b0h,0d5h,036h,094h,036h,09bh,034h,016h,0ffh	; 7b63
; 34, _ _: SETCO @216; ZERO @218; PROCESS 38; DONE
	defb 0b8h,0d8h,08bh,0dah,04bh,026h,016h,0ffh	; 7b6f
; 34, _ _: NOTZERO @219; COPYFF @220,2; SYSMESS 145; SETCO @2; SYSMESS 101; DONE
	defb 08ch,0dbh,0fdh,0dch,002h,036h,091h,0b8h,002h,036h,065h,016h,0ffh	; 7b77
; 34, _ _: COPYFF @221,2; SAME @219,2; SYSMESS 146; PROCESS 40; SYSMESS 51; DONE
	defb 0fdh,0ddh,002h,0cch,0dbh,002h,036h,092h,04bh,028h,036h,033h,016h,0ffh	; 7b84
; 34, _ _: COPYFF @214,2; COPYBF @220,2; COPYFF @213,3; COPYFF @221,80; SUB @219,80; SMALLER 80,3; COPYBF @219,80; SUB 80,3; COPYBF @213,3; COPYFF
; 216,51; SYSMESS 147; COPYFF 210,51; SYSMESS 101; DONE
	defb 0fdh,0d6h,002h,0feh,0dch,002h,0fdh,0d5h,003h,0fdh,0ddh,050h,0c8h,0dbh,050h,071h	; 7b92
	defb 050h,003h,0feh,0dbh,050h,048h,050h,003h,0feh,0d5h,003h,07dh,0d8h,033h,036h,093h	; 7ba2
	defb 07dh,0d2h,033h,036h,065h,016h,0ffh	; 7bb2
; 34, _ _: COPYBF @219,3; CLEAR @213; COPYFF 210,51; SYSMESS 148; COPYFF 216,51; SYSMESS 101
	defb 0feh,0dbh,003h,0b0h,0d5h,07dh,0d2h,033h,036h,094h,07dh,0d8h,033h,036h,065h,0ffh	; 7bb9

; ----- proceso 34: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_34:
; _ _
	defb 0ffh,0ffh,008h,07bh	; 7bc9
; _ _
	defb 0ffh,0ffh,010h,07bh	; 7bcd
; _ _
	defb 0ffh,0ffh,019h,07bh	; 7bd1
; _ _
	defb 0ffh,0ffh,01ch,07bh	; 7bd5
; _ _
	defb 0ffh,0ffh,024h,07bh	; 7bd9
; _ _
	defb 0ffh,0ffh,02ah,07bh	; 7bdd
; _ _
	defb 0ffh,0ffh,034h,07bh	; 7be1
; _ _
	defb 0ffh,0ffh,046h,07bh	; 7be5
; _ _
	defb 0ffh,0ffh,04eh,07bh	; 7be9
; _ _
	defb 0ffh,0ffh,05eh,07bh	; 7bed
; _ _
	defb 0ffh,0ffh,063h,07bh	; 7bf1
; _ _
	defb 0ffh,0ffh,06fh,07bh	; 7bf5
; _ _
	defb 0ffh,0ffh,077h,07bh	; 7bf9
; _ _
	defb 0ffh,0ffh,084h,07bh	; 7bfd
; _ _
	defb 0ffh,0ffh,092h,07bh	; 7c01
; _ _
	defb 0ffh,0ffh,0b9h,07bh	; 7c05
; fin del proceso 34
	defb 000h,000h	; 7c09
; 35, _ _: PLUS 2,137; HASAT 6; PLUS 2,1
	defb 031h,002h,089h,03ah,006h,031h,002h,001h,0ffh	; 7c0b
; 35, _ _: HASAT 7; PLUS 2,2
	defb 03ah,007h,031h,002h,002h,0ffh	; 7c14
; 35, _ _: SYSMESS @2; SPACE
	defb 0b6h,002h,039h,0ffh	; 7c1a

; ----- proceso 35: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_35:
; _ _
	defb 0ffh,0ffh,00bh,07ch	; 7c1e
; _ _
	defb 0ffh,0ffh,014h,07ch	; 7c22
; _ _
	defb 0ffh,0ffh,01ah,07ch	; 7c26
; fin del proceso 35
	defb 000h,000h	; 7c2a
; 36, _ _: PROCESS 37
	defb 04bh,025h,0ffh	; 7c2c
; 36, _ CARTA: LET 2,73
	defb 033h,002h,049h,0ffh	; 7c2f
; 36, _ JAULA: LET 2,97
	defb 033h,002h,061h,0ffh	; 7c33
; 36, _ DEPOS: LET 2,222
	defb 033h,002h,0deh,0ffh	; 7c37
; 36, _ BOTEL: LET 2,223
	defb 033h,002h,0dfh,0ffh	; 7c3b
; 36, _ FRASC: LET 2,225
	defb 033h,002h,0e1h,0ffh	; 7c3f
; 36, _ CAJóN: LET 2,122
	defb 033h,002h,07ah,0ffh	; 7c43
; 36, _ _: NOTEQ 51,44; ABSENT @51; SYSMESS 26; DONE
	defb 04fh,033h,02ch,085h,033h,036h,01ah,016h,0ffh	; 7c47
; 36, _ _: ZERO 2; NOTDONE
	defb 00bh,002h,067h,0ffh	; 7c50
; 36, _ _: HASAT 11; NOTCARR @51; SYSMESS 28; DONE
	defb 03ah,00bh,089h,033h,036h,01ch,016h,0ffh	; 7c54
; 36, ABRE _: NOTZERO @2; SYSMESS 119; PROCESS 40; SYSMESS 51; DONE
	defb 08ch,002h,036h,077h,04bh,028h,036h,033h,016h,0ffh	; 7c5c
; 36, CERRA _: ZERO @2; SYSMESS 73; PROCESS 40; SYSMESS 51; DONE
	defb 08bh,002h,036h,049h,04bh,028h,036h,033h,016h,0ffh	; 7c66
; 36, _ PORTI: SYSMESS 126; DONE
	defb 036h,07eh,016h,0ffh	; 7c70
; 36, ABRE _: SET @2; SYSMESS 93
	defb 0afh,002h,036h,05dh,0ffh	; 7c74
; 36, ABRE JAULA: ISAT 43,27; SPACE; MES 105; COPYFF 38,175; DESTROY 43; SET 120
	defb 037h,02bh,01bh,039h,04dh,069h,07dh,026h,0afh,02bh,02bh,02fh,078h,0ffh	; 7c79
; 36, ABRE BOTEL: CREATE 23; SYSMESS 97; NEWLINE; DONE
	defb 02ch,017h,036h,061h,034h,016h,0ffh	; 7c87
; 36, ABRE CARTA: SYSMESS 94
	defb 036h,05eh,0ffh	; 7c8e
; 36, ABRE _: NEWLINE; DONE
	defb 034h,016h,0ffh	; 7c91
; 36, CERRA CARTA: SYSMESS 96; DONE
	defb 036h,060h,016h,0ffh	; 7c94
; 36, CERRA BOTEL: NOTCARR 23; SYSMESS 106; DONE
	defb 009h,017h,036h,06ah,016h,0ffh	; 7c98
; 36, CERRA _: CLEAR @2; SYSMESS 95
	defb 0b0h,002h,036h,05fh,0ffh	; 7c9e
; 36, CERRA BOTEL: DESTROY 23
	defb 02bh,017h,0ffh	; 7ca3

; ----- proceso 36: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_36:
; _ _
	defb 0ffh,0ffh,02ch,07ch	; 7ca6
; _ CARTA
	defb 0ffh,033h,02fh,07ch	; 7caa
; _ JAULA
	defb 0ffh,058h,033h,07ch	; 7cae
; _ DEPOS
	defb 0ffh,032h,037h,07ch	; 7cb2
; _ BOTEL
	defb 0ffh,034h,03bh,07ch	; 7cb6
; _ FRASC
	defb 0ffh,036h,03fh,07ch	; 7cba
; _ CAJóN
	defb 0ffh,0a9h,043h,07ch	; 7cbe
; _ _
	defb 0ffh,0ffh,047h,07ch	; 7cc2
; _ _
	defb 0ffh,0ffh,050h,07ch	; 7cc6
; _ _
	defb 0ffh,0ffh,054h,07ch	; 7cca
; ABRE _
	defb 05ah,0ffh,05ch,07ch	; 7cce
; CERRA _
	defb 05bh,0ffh,066h,07ch	; 7cd2
; _ PORTI
	defb 0ffh,067h,070h,07ch	; 7cd6
; ABRE _
	defb 05ah,0ffh,074h,07ch	; 7cda
; ABRE JAULA
	defb 05ah,058h,079h,07ch	; 7cde
; ABRE BOTEL
	defb 05ah,034h,087h,07ch	; 7ce2
; ABRE CARTA
	defb 05ah,033h,08eh,07ch	; 7ce6
; ABRE _
	defb 05ah,0ffh,091h,07ch	; 7cea
; CERRA CARTA
	defb 05bh,033h,094h,07ch	; 7cee
; CERRA BOTEL
	defb 05bh,034h,098h,07ch	; 7cf2
; CERRA _
	defb 05bh,0ffh,09eh,07ch	; 7cf6
; CERRA BOTEL
	defb 05bh,034h,0a3h,07ch	; 7cfa
; fin del proceso 36
	defb 000h,000h	; 7cfe
; 37, _ _: CLEAR 2; ATGT 39; ATLT 43; NOTAT 41; LET 2,238
	defb 030h,002h,002h,027h,003h,02bh,001h,029h,033h,002h,0eeh,0ffh	; 7d00
; 37, _ _: NOTZERO 191; AT 45; LET 2,238
	defb 00ch,0bfh,000h,02dh,033h,002h,0eeh,0ffh	; 7d0c
; 37, _ _: ATGT 46; ATLT 49; LET 2,96
	defb 002h,02eh,003h,031h,033h,002h,060h,0ffh	; 7d14

; ----- proceso 37: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_37:
; _ _
	defb 0ffh,0ffh,000h,07dh	; 7d1c
; _ _
	defb 0ffh,0ffh,00ch,07dh	; 7d20
; _ _
	defb 0ffh,0ffh,014h,07dh	; 7d24
; fin del proceso 37
	defb 000h,000h	; 7d28
; 38, _ _: SYSMESS 104; PROCESS 40; SYSMESS 51
	defb 036h,068h,04bh,028h,036h,033h,0ffh	; 7d2a

; ----- proceso 38: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_38:
; _ _
	defb 0ffh,0ffh,02ah,07dh	; 7d31
; fin del proceso 38
	defb 000h,000h	; 7d35
; 39, _ _: SYSMESS 119; PROCESS 40; SYSMESS 51
	defb 036h,077h,04bh,028h,036h,033h,0ffh	; 7d37

; ----- proceso 39: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_39:
; _ _
	defb 0ffh,0ffh,037h,07dh	; 7d3e
; fin del proceso 39
	defb 000h,000h	; 7d42
; 40, _ _: HASAT 6; SYSMESS 103; DONE
	defb 03ah,006h,036h,067h,016h,0ffh	; 7d44
; 40, _ _: SYSMESS 102
	defb 036h,066h,0ffh	; 7d4a

; ----- proceso 40: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_40:
; _ _
	defb 0ffh,0ffh,044h,07dh	; 7d4d
; _ _
	defb 0ffh,0ffh,04ah,07dh	; 7d51
; fin del proceso 40
	defb 000h,000h	; 7d55
; 41, _ _: HASAT 7; SYSMESS 90
	defb 03ah,007h,036h,05ah,0ffh	; 7d57

; ----- proceso 41: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_41:
; _ _
	defb 0ffh,0ffh,057h,07dh	; 7d5c
; fin del proceso 41
	defb 000h,000h	; 7d60
; 42, _ _: DISPLAY 0
	defb 01ch,000h,0ffh	; 7d62

; ----- proceso 42: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_42:
; _ _
	defb 0ffh,0ffh,062h,07dh	; 7d65
; fin del proceso 42
	defb 000h,000h	; 7d69
; 43, _ _: DISPLAY @28
	defb 09ch,01ch,0ffh	; 7d6b

; ----- proceso 43: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_43:
; _ _
	defb 0ffh,0ffh,06bh,07dh	; 7d6e
; fin del proceso 43
	defb 000h,000h	; 7d72
; 44, _ _: ZERO 85; PROCESS 45; WINDOW 1; CLS; WINAT 15,0; WINSIZE 10,127
	defb 00bh,055h,04bh,02dh,04eh,001h,01dh,052h,00fh,000h,06bh,00ah,07fh,0ffh	; 7d74

; ----- proceso 44: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_44:
; _ _
	defb 0ffh,0ffh,074h,07dh	; 7d82
; fin del proceso 44
	defb 000h,000h	; 7d86
; 45, _ _: NOTZERO 87; ANYKEY; CLEAR 87
	defb 00ch,057h,018h,030h,057h,0ffh	; 7d88

; ----- proceso 45: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_45:
; _ _
	defb 0ffh,0ffh,088h,07dh	; 7d8e
; fin del proceso 45
	defb 000h,000h	; 7d92
; 46, _ _: LOAD 0
	defb 01ah,000h,0ffh	; 7d94

; ----- proceso 46: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_46:
; _ _
	defb 0ffh,0ffh,094h,07dh	; 7d97
; fin del proceso 46
	defb 000h,000h	; 7d9b
; 47, _ _: WINDOW 2; CLS; WINDOW 3; CLS; WINDOW 1; WINAT 2,0; WINSIZE 23,127; CLS; CLEAR 85
	defb 04eh,002h,01dh,04eh,003h,01dh,04eh,001h,052h,002h,000h,06bh,017h,07fh,01dh,030h	; 7d9d
	defb 055h,0ffh	; 7dad

; ----- proceso 47: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_47:
; _ _
	defb 0ffh,0ffh,09dh,07dh	; 7daf
; fin del proceso 47
	defb 000h,000h	; 7db3
; 48, _ _: PROCESS 49; COPYFF 51,25; COPYFF 54,27; COPYFF 56,26; COPYFF 58,39; COPYFF 59,40; WHATO; NOTDONE
	defb 04bh,031h,07dh,033h,019h,07dh,036h,01bh,07dh,038h,01ah,07dh,03ah,027h,07dh,03bh	; 7db5
	defb 028h,064h,067h,0ffh	; 7dc5

; ----- proceso 48: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_48:
; _ _
	defb 0ffh,0ffh,0b5h,07dh	; 7dc9
; fin del proceso 48
	defb 000h,000h	; 7dcd
; 49, _ _: COPYFF 34,2; COPYFF 35,3; COPYFF 44,34; COPYFF 45,35; WHATO; COPYFF 2,34; COPYFF 3,35
	defb 07dh,022h,002h,07dh,023h,003h,07dh,02ch,022h,07dh,02dh,023h,064h,07dh,002h,022h	; 7dcf
	defb 07dh,003h,023h,0ffh	; 7ddf

; ----- proceso 49: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_49:
; _ _
	defb 0ffh,0ffh,0cfh,07dh	; 7de3
; fin del proceso 49
	defb 000h,000h	; 7de7
; 50, _ _: CARRIED 21; DONE
	defb 008h,015h,016h,0ffh	; 7de9
; 50, _ _: NOTCARR 22; NOTDONE
	defb 009h,016h,067h,0ffh	; 7ded

; ----- proceso 50: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_50:
; _ _
	defb 0ffh,0ffh,0e9h,07dh	; 7df1
; _ _
	defb 0ffh,0ffh,0edh,07dh	; 7df5
; fin del proceso 50
	defb 000h,000h	; 7df9
; 51, _ _: ZERO 79; DESTROY 22; DESTROY 21; DONE
	defb 00bh,04fh,02bh,016h,02bh,015h,016h,0ffh	; 7dfb
; 51, _ _: EQ 79,1; SETCO 21; SWAP 21,22; CARRIED 22
	defb 00dh,04fh,001h,038h,015h,02dh,015h,016h,008h,016h,0ffh	; 7e03

; ----- proceso 51: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_51:
; _ _
	defb 0ffh,0ffh,0fbh,07dh	; 7e0e
; _ _
	defb 0ffh,0ffh,003h,07eh	; 7e12
; fin del proceso 51
	defb 000h,000h	; 7e16
; 52, EX ALTAR: AT 36; MES 14; LT 136,255; MESSAGE 15; DONE
	defb 000h,024h,04dh,00eh,00fh,088h,0ffh,026h,00fh,016h,0ffh	; 7e18
; 52, EX ALTAR: AT 36; ZERO 138; MES 29
	defb 000h,024h,00bh,08ah,04dh,01dh,0ffh	; 7e23
; 52, EX ALTAR: AT 36; NEWLINE; DONE
	defb 000h,024h,034h,016h,0ffh	; 7e2a
; 52, EX MUSGO: AT 36; LT 136,255; MESSAGE 16; DONE
	defb 000h,024h,00fh,088h,0ffh,026h,010h,016h,0ffh	; 7e2f
; 52, EX MUSGO: AT 36; SYSMESS 26; DONE
	defb 000h,024h,036h,01ah,016h,0ffh	; 7e38
; 52, AGARR MUSGO: AT 36; SYNONYM 94,255
	defb 000h,024h,024h,05eh,0ffh,0ffh	; 7e3e
; 52, QUITA MUSGO: AT 36; SYNONYM 94,255
	defb 000h,024h,024h,05eh,0ffh,0ffh	; 7e44
; 52, ARRAN MUSGO: AT 36; SYNONYM 94,255
	defb 000h,024h,024h,05eh,0ffh,0ffh	; 7e4a
; 52, ABRAZ MUSGO: AT 36; LT 136,255; MES 17; PROCESS 13; DONE
	defb 000h,024h,00fh,088h,0ffh,04dh,011h,04bh,00dh,016h,0ffh	; 7e50
; 52, ROCIA MUSGO: AT 36; NOTEQ 44,255; COPYFF 44,34; SYNONYM 62,255; LET 44,154; LET 36,2; WHATO
	defb 000h,024h,04fh,02ch,0ffh,07dh,02ch,022h,024h,03eh,0ffh,033h,02ch,09ah,033h,024h	; 7e5b
	defb 002h,064h,0ffh	; 7e6b
; 52, DERRA _: NOUN2 154; AT 36; LT 136,255; PROCESS 31; ISDONE; PRESENT @210; LET 216,254; PROCESS 34; DONE
	defb 045h,09ah,000h,024h,00fh,088h,0ffh,04bh,01fh,072h,084h,0d2h,033h,0d8h,0feh,04bh	; 7e6e
	defb 022h,016h,0ffh	; 7e7e
; 52, DERRA _: NOUN2 154; AT 36; LT 136,255; SYSMESS 26; DONE
	defb 045h,09ah,000h,024h,00fh,088h,0ffh,036h,01ah,016h,0ffh	; 7e81
; 52, EX BLOQU: AT 36; ZERO 138; EQ 136,255; MESSAGE 96; DONE
	defb 000h,024h,00bh,08ah,00dh,088h,0ffh,026h,060h,016h,0ffh	; 7e8c
; 52, APART BLOQU: AT 36; SYNONYM 205,255
	defb 000h,024h,024h,0cdh,0ffh,0ffh	; 7e97
; 52, APART BLOQU: AT 36; SYNONYM 205,255
	defb 000h,024h,024h,0cdh,0ffh,0ffh	; 7e9d
; 52, APRET BLOQU: AT 36; ZERO 138; EQ 136,255; MESSAGE 33; SET 138; DONE
	defb 000h,024h,00bh,08ah,00dh,088h,0ffh,026h,021h,02fh,08ah,016h,0ffh	; 7ea3
; 52, APART CASCO: AT 36; SYNONYM 80,255
	defb 000h,024h,024h,050h,0ffh,0ffh	; 7eb0
; 52, EX CASCO: AT 36; MESSAGE 22; ZERO 135; MESSAGE 18; LET 135,1; DONE
	defb 000h,024h,026h,016h,00bh,087h,026h,012h,033h,087h,001h,016h,0ffh	; 7eb6
; 52, EX CASCO: AT 36; DONE
	defb 000h,024h,016h,0ffh	; 7ec3
; 52, EX SERPI: NOTZERO 135; LT 135,255; MESSAGE 27; DONE
	defb 00ch,087h,00fh,087h,0ffh,026h,01bh,016h,0ffh	; 7ec7
; 52, ATACA SERPI: NOTZERO 135; LT 135,255; PROCESS 29; ISDONE; SYSMESS 89; MESSAGE 26; SET 135; CREATE 40; DONE
	defb 00ch,087h,00fh,087h,0ffh,04bh,01dh,072h,036h,059h,026h,01ah,02fh,087h,02ch,028h	; 7ed0
	defb 016h,0ffh	; 7ee0
; 52, ATACA SERPI: NOTZERO 135; LT 135,255; SYSMESS 20; DONE
	defb 00ch,087h,00fh,087h,0ffh,036h,014h,016h,0ffh	; 7ee2
; 52, APLAS SERPI: NOTZERO 135; LT 135,255; WORN 25; SET 135; CREATE 40; MESSAGE 21; DONE
	defb 00ch,087h,00fh,087h,0ffh,006h,019h,02fh,087h,02ch,028h,026h,015h,016h,0ffh	; 7eeb
; 52, APLAS SERPI: NOTZERO 135; LT 135,255; MESSAGE 20; CLEAR 135; DONE
	defb 00ch,087h,00fh,087h,0ffh,026h,014h,030h,087h,016h,0ffh	; 7efa
; 52, APLAS SERPI: ABSENT 40; SYSMESS 26; DONE
	defb 005h,028h,036h,01ah,016h,0ffh	; 7f05
; 52, EX TUMBA: AT 37; ZERO 139; MESSAGE 34; DONE
	defb 000h,025h,00bh,08bh,026h,022h,016h,0ffh	; 7f0b
; 52, EX TUMBA: AT 37; ZERO 138; MESSAGE 39; DONE
	defb 000h,025h,00bh,08ah,026h,027h,016h,0ffh	; 7f13
; 52, EX TUMBA: AT 37; MESSAGE 40; EQ 156,8; CLEAR 2; PROCESS 10; SYSMESS 109; MES 42; MES 43; SYSMESS 69
	defb 000h,025h,026h,028h,00dh,09ch,008h,030h,002h,04bh,00ah,036h,06dh,04dh,02ah,04dh	; 7f1b
	defb 02bh,036h,045h,0ffh	; 7f2b
; 52, EX TUMBA: AT 37; DONE
	defb 000h,025h,016h,0ffh	; 7f2f
; 52, EX LOSA: AT 37; MESSAGE 35; DONE
	defb 000h,025h,026h,023h,016h,0ffh	; 7f33
; 52, EX INSCR: AT 37; ZERO 139; MESSAGE 36; DONE
	defb 000h,025h,00bh,08bh,026h,024h,016h,0ffh	; 7f39
; 52, EX INSCR: AT 37; MESSAGE 38; DONE
	defb 000h,025h,026h,026h,016h,0ffh	; 7f41
; 52, ABRE TUMBA: SYNONYM 200,158
	defb 024h,0c8h,09eh,0ffh	; 7f47
; 52, ABRE LOSA: SYNONYM 200,255
	defb 024h,0c8h,0ffh,0ffh	; 7f4b
; 52, LEVAN LOSA: NOUN2 81; ZERO 139; SETCO 38; MESSAGE 37; SET 139; DONE
	defb 045h,051h,00bh,08bh,038h,026h,026h,025h,02fh,08bh,016h,0ffh	; 7f4f
; 52, LEVAN LOSA: ZERO 139; MESSAGE 41; DONE
	defb 00bh,08bh,026h,029h,016h,0ffh	; 7f5b
; 52, LEVAN LOSA: NOTZERO 139; SYSMESS 119; SYSMESS 102; SYSMESS 51; DONE
	defb 00ch,08bh,036h,077h,036h,066h,036h,033h,016h,0ffh	; 7f61
; 52, EX OJOS: EQ 71,3; SYNONYM 80,162
	defb 00dh,047h,003h,024h,050h,0a2h,0ffh	; 7f6b
; 52, EX IX: AT 38; SYNONYM 255,162
	defb 000h,026h,024h,0ffh,0a2h,0ffh	; 7f72
; 52, EX CHELL: AT 38; SYNONYM 255,162
	defb 000h,026h,024h,0ffh,0a2h,0ffh	; 7f78
; 52, EX DIOSA: AT 38; LT 71,128; MESSAGE 55
	defb 000h,026h,00fh,047h,080h,026h,037h,0ffh	; 7f7e
; 52, EX DIOSA: AT 38; LT 71,3; LET 71,3; MESSAGE 47; ZERO 252; LET 2,39; PICTURE @2; PROCESS 44; WINDOW 0; PROCESS 43; COPYFF 2,85; WINDOW 1
	defb 000h,026h,00fh,047h,003h,033h,047h,003h,026h,02fh,00bh,0fch,033h,002h,027h,0d4h	; 7f86
	defb 002h,04bh,02ch,04eh,000h,04bh,02bh,07dh,002h,055h,04eh,001h,0ffh	; 7f96
; 52, EX DIOSA: AT 38; LT 71,128; DONE
	defb 000h,026h,00fh,047h,080h,016h,0ffh	; 7fa3
; 52, EX DIOSA: AT 38; MES 53
	defb 000h,026h,04dh,035h,0ffh	; 7faa
; 52, EX DIOSA: AT 38; ZERO 247; SPACE; MES 54; CREATE 39; SET 247
	defb 000h,026h,00bh,0f7h,039h,04dh,036h,02ch,027h,02fh,0f7h,0ffh	; 7faf
; 52, EX DIOSA: AT 38; NEWLINE; DONE
	defb 000h,026h,034h,016h,0ffh	; 7fbb
; 52, EX LOSET: AT 38; ZERO 138; MESSAGE 56; DONE
	defb 000h,026h,00bh,08ah,026h,038h,016h,0ffh	; 7fc0
; 52, CERRA OJOS: AT 38; LT 71,128; NOTDONE
	defb 000h,026h,00fh,047h,080h,067h,0ffh	; 7fc8
; 52, CERRA OJOS: AT 38; ZERO 138; MESSAGE 57; SET 138; DONE
	defb 000h,026h,00bh,08ah,026h,039h,02fh,08ah,016h,0ffh	; 7fcf
; 52, ABRE OJOS: AT 38; NOTZERO 138; MESSAGE 45; CLEAR 138; DONE
	defb 000h,026h,00ch,08ah,026h,02dh,030h,08ah,016h,0ffh	; 7fd9

; ----- proceso 52: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_52:
; EX ALTAR
	defb 050h,069h,018h,07eh	; 7fe3
; EX ALTAR
	defb 050h,069h,023h,07eh	; 7fe7
; EX ALTAR
	defb 050h,069h,02ah,07eh	; 7feb
; EX MUSGO
	defb 050h,09ah,02fh,07eh	; 7fef
; EX MUSGO
	defb 050h,09ah,038h,07eh	; 7ff3
; AGARR MUSGO
	defb 04bh,09ah,03eh,07eh	; 7ff7
; QUITA MUSGO
	defb 052h,09ah,044h,07eh	; 7ffb
; ARRAN MUSGO
	defb 0cfh,09ah,04ah,07eh	; 7fff
; ABRAZ MUSGO
	defb 05eh,09ah,050h,07eh	; 8003
; ROCIA MUSGO
	defb 0d3h,09ah,05bh,07eh	; 8007
; DERRA _
	defb 03eh,0ffh,06eh,07eh	; 800b
; DERRA _
	defb 03eh,0ffh,081h,07eh	; 800f
; EX BLOQU
	defb 050h,0a8h,08ch,07eh	; 8013
; APART BLOQU
	defb 039h,0a8h,097h,07eh	; 8017
; APART BLOQU
	defb 039h,0a8h,09dh,07eh	; 801b
; APRET BLOQU
	defb 0cdh,0a8h,0a3h,07eh	; 801f
; APART CASCO
	defb 039h,099h,0b0h,07eh	; 8023
; EX CASCO
	defb 050h,099h,0b6h,07eh	; 8027
; EX CASCO
	defb 050h,099h,0c3h,07eh	; 802b
; EX SERPI
	defb 050h,059h,0c7h,07eh	; 802f
; ATACA SERPI
	defb 061h,059h,0d0h,07eh	; 8033
; ATACA SERPI
	defb 061h,059h,0e2h,07eh	; 8037
; APLAS SERPI
	defb 0cah,059h,0ebh,07eh	; 803b
; APLAS SERPI
	defb 0cah,059h,0fah,07eh	; 803f
; APLAS SERPI
	defb 0cah,059h,005h,07fh	; 8043
; EX TUMBA
	defb 050h,09dh,00bh,07fh	; 8047
; EX TUMBA
	defb 050h,09dh,013h,07fh	; 804b
; EX TUMBA
	defb 050h,09dh,01bh,07fh	; 804f
; EX TUMBA
	defb 050h,09dh,02fh,07fh	; 8053
; EX LOSA
	defb 050h,09eh,033h,07fh	; 8057
; EX INSCR
	defb 050h,09fh,039h,07fh	; 805b
; EX INSCR
	defb 050h,09fh,041h,07fh	; 805f
; ABRE TUMBA
	defb 05ah,09dh,047h,07fh	; 8063
; ABRE LOSA
	defb 05ah,09eh,04bh,07fh	; 8067
; LEVAN LOSA
	defb 0c8h,09eh,04fh,07fh	; 806b
; LEVAN LOSA
	defb 0c8h,09eh,05bh,07fh	; 806f
; LEVAN LOSA
	defb 0c8h,09eh,061h,07fh	; 8073
; EX OJOS
	defb 050h,0a3h,06bh,07fh	; 8077
; EX IX
	defb 050h,012h,072h,07fh	; 807b
; EX CHELL
	defb 050h,096h,078h,07fh	; 807f
; EX DIOSA
	defb 050h,0a2h,07eh,07fh	; 8083
; EX DIOSA
	defb 050h,0a2h,086h,07fh	; 8087
; EX DIOSA
	defb 050h,0a2h,0a3h,07fh	; 808b
; EX DIOSA
	defb 050h,0a2h,0aah,07fh	; 808f
; EX DIOSA
	defb 050h,0a2h,0afh,07fh	; 8093
; EX DIOSA
	defb 050h,0a2h,0bbh,07fh	; 8097
; EX LOSET
	defb 050h,0a4h,0c0h,07fh	; 809b
; CERRA OJOS
	defb 05bh,0a3h,0c8h,07fh	; 809f
; CERRA OJOS
	defb 05bh,0a3h,0cfh,07fh	; 80a3
; ABRE OJOS
	defb 05ah,0a3h,0d9h,07fh	; 80a7
; fin del proceso 52
	defb 000h,000h	; 80ab
; 53, NO _: EQ 69,33; MESSAGE 72; PAUSE 25
	defb 00dh,045h,021h,026h,048h,023h,019h,0ffh	; 80ad
; 53, NO _: EQ 69,32; MESSAGE 73; PAUSE 50
	defb 00dh,045h,020h,026h,049h,023h,032h,0ffh	; 80b5
; 53, NO _: EQ 69,31; MESSAGE 74; SET 87
	defb 00dh,045h,01fh,026h,04ah,02fh,057h,0ffh	; 80bd
; 53, SO _: EQ 69,30; MESSAGE 75; SET 87
	defb 00dh,045h,01eh,026h,04bh,02fh,057h,0ffh	; 80c5
; 53, SO _: EQ 69,52; NOTEQ 250,32; MESSAGE 76; SET 87; COPYFF 38,103; GOTO 39; RESTART
	defb 00dh,045h,034h,04fh,0fah,020h,026h,04ch,02fh,057h,07dh,026h,067h,025h,027h,075h	; 80cd
	defb 0ffh	; 80dd
; 53, N _: EQ 69,30; NOTEQ 250,32; MESSAGE 76; SET 87; COPYFF 38,103; GOTO 39; RESTART
	defb 00dh,045h,01eh,04fh,0fah,020h,026h,04ch,02fh,057h,07dh,026h,067h,025h,027h,075h	; 80de
	defb 0ffh	; 80ee
; 53, S _: EQ 69,33; MESSAGE 79; PAUSE 20
	defb 00dh,045h,021h,026h,04fh,023h,014h,0ffh	; 80ef
; 53, SE _: EQ 69,32; MESSAGE 79; PAUSE 30
	defb 00dh,045h,020h,026h,04fh,023h,01eh,0ffh	; 80f7
; 53, SE _: EQ 69,31; MESSAGE 79; PAUSE 40
	defb 00dh,045h,01fh,026h,04fh,023h,028h,0ffh	; 80ff
; 53, SE _: EQ 69,30; MESSAGE 79; PAUSE 50
	defb 00dh,045h,01eh,026h,04fh,023h,032h,0ffh	; 8107
; 53, NE _: EQ 69,52; MESSAGE 79; PAUSE 60
	defb 00dh,045h,034h,026h,04fh,023h,03ch,0ffh	; 810f
; 53, NE _: EQ 69,41; MESSAGE 79; PAUSE 70
	defb 00dh,045h,029h,026h,04fh,023h,046h,0ffh	; 8117
; 53, S _: EQ 69,55; MESSAGE 79; PAUSE 70
	defb 00dh,045h,037h,026h,04fh,023h,046h,0ffh	; 811f

; ----- proceso 53: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_53:
; NO _
	defb 006h,0ffh,0adh,080h	; 8127
; NO _
	defb 006h,0ffh,0b5h,080h	; 812b
; NO _
	defb 006h,0ffh,0bdh,080h	; 812f
; SO _
	defb 008h,0ffh,0c5h,080h	; 8133
; SO _
	defb 008h,0ffh,0cdh,080h	; 8137
; N _
	defb 001h,0ffh,0deh,080h	; 813b
; S _
	defb 002h,0ffh,0efh,080h	; 813f
; SE _
	defb 007h,0ffh,0f7h,080h	; 8143
; SE _
	defb 007h,0ffh,0ffh,080h	; 8147
; SE _
	defb 007h,0ffh,007h,081h	; 814b
; NE _
	defb 005h,0ffh,00fh,081h	; 814f
; NE _
	defb 005h,0ffh,017h,081h	; 8153
; S _
	defb 002h,0ffh,01fh,081h	; 8157
; fin del proceso 53
	defb 000h,000h	; 815b
; 54, DECIR _: PARSE 1; DONE
	defb 049h,001h,016h,0ffh	; 815d
; 54, ALEJA _: SYNONYM 6,255
	defb 024h,006h,0ffh,0ffh	; 8161
; 54, NO _: COPYFF 103,38
	defb 07dh,067h,026h,0ffh	; 8165
; 54, VOLVE _: SYNONYM 19,255
	defb 024h,013h,0ffh,0ffh	; 8169
; 54, VALE _: MESSAGE 51; END
	defb 026h,033h,015h,0ffh	; 816d

; ----- proceso 54: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_54:
; DECIR _
	defb 059h,0ffh,05dh,081h	; 8171
; ALEJA _
	defb 0cch,0ffh,061h,081h	; 8175
; NO _
	defb 006h,0ffh,065h,081h	; 8179
; VOLVE _
	defb 0cbh,0ffh,069h,081h	; 817d
; VALE _
	defb 013h,0ffh,06dh,081h	; 8181
; fin del proceso 54
	defb 000h,000h	; 8185
; 55, _ _: PRESENT 21; SETCO 21; ADD 2,79; DONE
	defb 004h,015h,038h,015h,047h,002h,04fh,016h,0ffh	; 8187
; 55, _ _: PRESENT 22; ADD 2,79; SWAP 22,21; SKIP 2
	defb 004h,016h,047h,002h,04fh,02dh,016h,015h,074h,002h,0ffh	; 8190
; 55, _ _: COPYFF 2,79; DESTROY 22; CREATE 21
	defb 07dh,002h,04fh,02bh,016h,02ch,015h,0ffh	; 819b
; 55, _ _: NOTDONE
	defb 067h,0ffh	; 81a3
; 55, _ _: CARRIED 21; DONE
	defb 008h,015h,016h,0ffh	; 81a5

; ----- proceso 55: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_55:
; _ _
	defb 0ffh,0ffh,087h,081h	; 81a9
; _ _
	defb 0ffh,0ffh,090h,081h	; 81ad
; _ _
	defb 0ffh,0ffh,09bh,081h	; 81b1
; _ _
	defb 0ffh,0ffh,0a3h,081h	; 81b5
; _ _
	defb 0ffh,0ffh,0a5h,081h	; 81b9
; fin del proceso 55
	defb 000h,000h	; 81bd
; 56, _ _: PROCESS 30; PARSE 1; SYSMESS 127; DONE
	defb 04bh,01eh,049h,001h,036h,07fh,016h,0ffh	; 81bf
; 56, BUENA _: SYSMESS 114; SYSMESS 120; SYSMESS 69; DONE
	defb 036h,072h,036h,078h,036h,045h,016h,0ffh	; 81c7
; 56, ADIOS _: SYSMESS 114; SYSMESS 14; SYSMESS 69; DONE
	defb 036h,072h,036h,00eh,036h,045h,016h,0ffh	; 81cf
; 56, GRACI _: SYSMESS 114; SYSMESS 135; SYSMESS 69; DONE
	defb 036h,072h,036h,087h,036h,045h,016h,0ffh	; 81d7
; 56, _ _: SYSMESS 74
	defb 036h,04ah,0ffh	; 81df

; ----- proceso 56: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_56:
; _ _
	defb 0ffh,0ffh,0bfh,081h	; 81e2
; BUENA _
	defb 047h,0ffh,0c7h,081h	; 81e6
; ADIOS _
	defb 045h,0ffh,0cfh,081h	; 81ea
; GRACI _
	defb 044h,0ffh,0d7h,081h	; 81ee
; _ _
	defb 0ffh,0ffh,0dfh,081h	; 81f2
; fin del proceso 56
	defb 000h,000h	; 81f6
; 57, DAR ANILL: MES 101; MES 102; SYSMESS 69; SET 119; DESTROY 19; DONE
	defb 04dh,065h,04dh,066h,036h,045h,02fh,077h,02bh,013h,016h,0ffh	; 81f8
; 57, DAR _: MES 101; SYSMESS 111; SYSMESS 69; DONE
	defb 04dh,065h,036h,06fh,036h,045h,016h,0ffh	; 8204

; ----- proceso 57: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_57:
; DAR ANILL
	defb 030h,039h,0f8h,081h	; 820c
; DAR _
	defb 030h,0ffh,004h,082h	; 8210
; fin del proceso 57
	defb 000h,000h	; 8214
; 58, _ _: PROCESS 30; PARSE 1; SYSMESS 127; DONE
	defb 04bh,01eh,049h,001h,036h,07fh,016h,0ffh	; 8216
; 58, SUBE _: AT 52; NOTZERO 248; CLEAR 2; PROCESS 10; SYSMESS 109; MES 69; SYSMESS 69; DONE
	defb 000h,034h,00ch,0f8h,030h,002h,04bh,00ah,036h,06dh,04dh,045h,036h,045h,016h,0ffh	; 821e
; 58, HAY NO: AT 37; SYNONYM 10,255
	defb 000h,025h,024h,00ah,0ffh,0ffh	; 822e
; 58, ACOMP _: AT 37; SYNONYM 10,255
	defb 000h,025h,024h,00ah,0ffh,0ffh	; 8234
; 58, ENTRA _: AT 37; SYNONYM 10,255
	defb 000h,025h,024h,00ah,0ffh,0ffh	; 823a
; 58, BAJA _: AT 37; NOTZERO 138; NOTZERO 139; EQ 156,9; SYSMESS 114; MES 44; SYSMESS 69; LET 156,11; DONE
	defb 000h,025h,00ch,08ah,00ch,08bh,00dh,09ch,009h,036h,072h,04dh,02ch,036h,045h,033h	; 8240
	defb 09ch,00bh,016h,0ffh	; 8250
; 58, BAJA _: AT 37; NOTZERO 138; NOTZERO 139; EQ 156,8; SYSMESS 114; MES 42; MES 43; SYSMESS 69; LET 156,9; DONE
	defb 000h,025h,00ch,08ah,00ch,08bh,00dh,09ch,008h,036h,072h,04dh,02ah,04dh,02bh,036h	; 8254
	defb 045h,033h,09ch,009h,016h,0ffh	; 8264
; 58, _ _: EQ 156,11; SYSMESS 114; MES 42; SYSMESS 69; DONE
	defb 00dh,09ch,00bh,036h,072h,04dh,02ah,036h,045h,016h,0ffh	; 826a
; 58, _ _: PROCESS 9
	defb 04bh,009h,0ffh	; 8275

; ----- proceso 58: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_58:
; _ _
	defb 0ffh,0ffh,016h,082h	; 8278
; SUBE _
	defb 009h,0ffh,01eh,082h	; 827c
; HAY NO
	defb 048h,006h,02eh,082h	; 8280
; ACOMP _
	defb 05fh,0ffh,034h,082h	; 8284
; ENTRA _
	defb 00bh,0ffh,03ah,082h	; 8288
; BAJA _
	defb 00ah,0ffh,040h,082h	; 828c
; BAJA _
	defb 00ah,0ffh,054h,082h	; 8290
; _ _
	defb 0ffh,0ffh,06ah,082h	; 8294
; _ _
	defb 0ffh,0ffh,075h,082h	; 8298
; fin del proceso 58
	defb 000h,000h	; 829c
; 59, _ _: MES 112; PARSE 1; PROCESS 60; SYSMESS 69; DONE
	defb 04dh,070h,049h,001h,04bh,03ch,036h,045h,016h,0ffh	; 829e
; 59, CALLA _: MES 109; SYSMESS 69; DONE
	defb 04dh,06dh,036h,045h,016h,0ffh	; 82a8
; 59, _ _: PROCESS 60; SYSMESS 69
	defb 04bh,03ch,036h,045h,0ffh	; 82ae

; ----- proceso 59: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_59:
; _ _
	defb 0ffh,0ffh,09eh,082h	; 82b3
; CALLA _
	defb 02dh,0ffh,0a8h,082h	; 82b7
; _ _
	defb 0ffh,0ffh,0aeh,082h	; 82bb
; fin del proceso 59
	defb 000h,000h	; 82bf
; 60, _ _: SET 179; ISNOTAT 43,27; SKIP 3
	defb 02fh,0b3h,058h,02bh,01bh,074h,003h,0ffh	; 82c1
; 60, _ _: CHANCE 25; MES 106; DONE
	defb 00ah,019h,04dh,06ah,016h,0ffh	; 82c9
; 60, _ _: CHANCE 50; MES 107; DONE
	defb 00ah,032h,04dh,06bh,016h,0ffh	; 82cf
; 60, _ _: MES 108; DONE
	defb 04dh,06ch,016h,0ffh	; 82d5
; 60, _ _: MES 111
	defb 04dh,06fh,0ffh	; 82d9

; ----- proceso 60: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_60:
; _ _
	defb 0ffh,0ffh,0c1h,082h	; 82dc
; _ _
	defb 0ffh,0ffh,0c9h,082h	; 82e0
; _ _
	defb 0ffh,0ffh,0cfh,082h	; 82e4
; _ _
	defb 0ffh,0ffh,0d5h,082h	; 82e8
; _ _
	defb 0ffh,0ffh,0d9h,082h	; 82ec
; fin del proceso 60
	defb 000h,000h	; 82f0
; 61, _ _: CARRIED 43; DESTROY 43; COPYFF 69,175
	defb 008h,02bh,02bh,02bh,07dh,045h,0afh,0ffh	; 82f2
; 61, _ _: CARRIED 27; ISAT 43,27; MES 114; SPACE; SET 97; COPYFF 69,175; DESTROY 43
	defb 008h,01bh,037h,02bh,01bh,04dh,072h,039h,02fh,061h,07dh,045h,0afh,02bh,02bh,0ffh	; 82fa
; 61, _ _: SAME 69,175; MES 115; SPACE; MESSAGE 116; LET 175,44; SET 178; CLEAR 120; SET 87
	defb 04ch,045h,0afh,04dh,073h,039h,026h,074h,033h,0afh,02ch,02fh,0b2h,030h,078h,02fh	; 830a
	defb 057h,0ffh	; 831a

; ----- proceso 61: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_61:
; _ _
	defb 0ffh,0ffh,0f2h,082h	; 831c
; _ _
	defb 0ffh,0ffh,0fah,082h	; 8320
; _ _
	defb 0ffh,0ffh,00ah,083h	; 8324
; fin del proceso 61
	defb 000h,000h	; 8328
; 62, _ _: MESSAGE 166; PAUSE 50; MES 112; MES 110; SYSMESS 69; PAUSE 50; MESSAGE 116; PAUSE 50; SET 178; CLEAR 120; LET 175,44; GT 79,249; LET 175,252
	defb 026h,0a6h,023h,032h,04dh,070h,04dh,06eh,036h,045h,023h,032h,026h,074h,023h,032h	; 832a
	defb 02fh,0b2h,030h,078h,033h,0afh,02ch,00eh,04fh,0f9h,033h,0afh,0fch,0ffh	; 833a
; 62, _ _: CARRIED 22; PLACE 22,44; DONE
	defb 008h,016h,02eh,016h,02ch,016h,0ffh	; 8348
; 62, _ _: PLACE 21,44
	defb 02eh,015h,02ch,0ffh	; 834f

; ----- proceso 62: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_62:
; _ _
	defb 0ffh,0ffh,02ah,083h	; 8353
; _ _
	defb 0ffh,0ffh,048h,083h	; 8357
; _ _
	defb 0ffh,0ffh,04fh,083h	; 835b
; fin del proceso 62
	defb 000h,000h	; 835f
; 63, DECIR _: PROCESS 30; PARSE 1; SYSMESS 127; DONE
	defb 04bh,01eh,049h,001h,036h,07fh,016h,0ffh	; 8361
; 63, DECIR IX: NOUN2 150; SYNONYM 18,150
	defb 045h,096h,024h,012h,096h,0ffh	; 8369
; 63, IX CHELL: EQ 146,3; LET 146,1; SPACE; MESSAGE 124; LET 145,252; DONE
	defb 00dh,092h,003h,033h,092h,001h,039h,026h,07ch,033h,091h,0fch,016h,0ffh	; 836f
; 63, _ TEMPL: EQ 146,2; LET 146,3
	defb 00dh,092h,002h,033h,092h,003h,0ffh	; 837d
; 63, _ _: EQ 146,2; SYSMESS 114; MESSAGE 125; DONE
	defb 00dh,092h,002h,036h,072h,026h,07dh,016h,0ffh	; 8384
; 63, _ _: EQ 146,3; SYSMESS 114; MES 126; SYSMESS 69; DONE
	defb 00dh,092h,003h,036h,072h,04dh,07eh,036h,045h,016h,0ffh	; 838d
; 63, N _: MES 120; MES 121; SYSMESS 69; DONE
	defb 04dh,078h,04dh,079h,036h,045h,016h,0ffh	; 8398
; 63, BUENA _: SYSMESS 114; SYSMESS 120; SYSMESS 69; DONE
	defb 036h,072h,036h,078h,036h,045h,016h,0ffh	; 83a0
; 63, ADIOS _: SYSMESS 114; SYSMESS 14; SYSMESS 69; DONE
	defb 036h,072h,036h,00eh,036h,045h,016h,0ffh	; 83a8
; 63, _ _: SYSMESS 74
	defb 036h,04ah,0ffh	; 83b0

; ----- proceso 63: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_63:
; DECIR _
	defb 059h,0ffh,061h,083h	; 83b3
; DECIR IX
	defb 059h,012h,069h,083h	; 83b7
; IX CHELL
	defb 012h,096h,06fh,083h	; 83bb
; _ TEMPL
	defb 0ffh,09ch,07dh,083h	; 83bf
; _ _
	defb 0ffh,0ffh,084h,083h	; 83c3
; _ _
	defb 0ffh,0ffh,08dh,083h	; 83c7
; N _
	defb 001h,0ffh,098h,083h	; 83cb
; BUENA _
	defb 047h,0ffh,0a0h,083h	; 83cf
; ADIOS _
	defb 045h,0ffh,0a8h,083h	; 83d3
; _ _
	defb 0ffh,0ffh,0b0h,083h	; 83d7
; fin del proceso 63
	defb 000h,000h	; 83db
; 64, DAR BILLE: GT 79,19; MES 122; SPACE; SYSMESS 114; MES 123; SYSMESS 69; MESSAGE 124; MINUS 79,20; PROCESS 51; LET 145,252; DONE
	defb 00eh,04fh,013h,04dh,07ah,039h,036h,072h,04dh,07bh,036h,045h,026h,07ch,032h,04fh	; 83dd
	defb 014h,04bh,033h,033h,091h,0fch,016h,0ffh	; 83ed
; 64, DAR BILLE: MES 120; MES 121; SYSMESS 69; DONE
	defb 04dh,078h,04dh,079h,036h,045h,016h,0ffh	; 83f5
; 64, DAR _: MES 120; SYSMESS 111; SYSMESS 69; DONE
	defb 04dh,078h,036h,06fh,036h,045h,016h,0ffh	; 83fd

; ----- proceso 64: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_64:
; DAR BILLE
	defb 030h,03ah,0ddh,083h	; 8405
; DAR BILLE
	defb 030h,03ah,0f5h,083h	; 8409
; DAR _
	defb 030h,0ffh,0fdh,083h	; 840d
; fin del proceso 64
	defb 000h,000h	; 8411
; 65, _ _: PROCESS 30; PARSE 1; SYSMESS 127; DONE
	defb 04bh,01eh,049h,001h,036h,07fh,016h,0ffh	; 8413
; 65, BUENA _: SYSMESS 114; SYSMESS 120; SYSMESS 69; DONE
	defb 036h,072h,036h,078h,036h,045h,016h,0ffh	; 841b
; 65, ADIOS _: SYSMESS 114; SYSMESS 14; SYSMESS 69; DONE
	defb 036h,072h,036h,00eh,036h,045h,016h,0ffh	; 8423
; 65, _ _: SYSMESS 74
	defb 036h,04ah,0ffh	; 842b

; ----- proceso 65: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_65:
; _ _
	defb 0ffh,0ffh,013h,084h	; 842e
; BUENA _
	defb 047h,0ffh,01bh,084h	; 8432
; ADIOS _
	defb 045h,0ffh,023h,084h	; 8436
; _ _
	defb 0ffh,0ffh,02bh,084h	; 843a
; fin del proceso 65
	defb 000h,000h	; 843e
; 66, DAR _: MES 127; SYSMESS 111; SYSMESS 69; DONE
	defb 04dh,07fh,036h,06fh,036h,045h,016h,0ffh	; 8440

; ----- proceso 66: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_66:
; DAR _
	defb 030h,0ffh,040h,084h	; 8448
; fin del proceso 66
	defb 000h,000h	; 844c
; 67, DECIR _: PROCESS 30; PARSE 1; SYSMESS 127; DONE
	defb 04bh,01eh,049h,001h,036h,07fh,016h,0ffh	; 844e
; 67, CUANT _: ZERO 198; SYSMESS 114; MES 134; SYSMESS 69; DONE
	defb 00bh,0c6h,036h,072h,04dh,086h,036h,045h,016h,0ffh	; 8456
; 67, DAME BARCA: ZERO 198; SYSMESS 114; MES 133; SYSMESS 69; DONE
	defb 00bh,0c6h,036h,072h,04dh,085h,036h,045h,016h,0ffh	; 8460
; 67, BUENA _: SYSMESS 114; SYSMESS 120; SYSMESS 69; DONE
	defb 036h,072h,036h,078h,036h,045h,016h,0ffh	; 846a
; 67, ADIOS _: SYSMESS 114; SYSMESS 14; SYSMESS 69; DONE
	defb 036h,072h,036h,00eh,036h,045h,016h,0ffh	; 8472
; 67, GRACI _: SYSMESS 114; SYSMESS 135; SYSMESS 69; DONE
	defb 036h,072h,036h,087h,036h,045h,016h,0ffh	; 847a
; 67, _ _: SYSMESS 74
	defb 036h,04ah,0ffh	; 8482

; ----- proceso 67: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_67:
; DECIR _
	defb 059h,0ffh,04eh,084h	; 8485
; CUANT _
	defb 033h,0ffh,056h,084h	; 8489
; DAME BARCA
	defb 02bh,0abh,060h,084h	; 848d
; BUENA _
	defb 047h,0ffh,06ah,084h	; 8491
; ADIOS _
	defb 045h,0ffh,072h,084h	; 8495
; GRACI _
	defb 044h,0ffh,07ah,084h	; 8499
; _ _
	defb 0ffh,0ffh,082h,084h	; 849d
; fin del proceso 67
	defb 000h,000h	; 84a1
; 68, _ FIGUR: ZERO 198; MES 132; SYSMESS 111; SYSMESS 65; SPACE; MES 133; SYSMESS 69; DONE
	defb 00bh,0c6h,04dh,084h,036h,06fh,036h,041h,039h,04dh,085h,036h,045h,016h,0ffh	; 84a3
; 68, _ BILLE: ZERO 198; LT 79,250; MES 132; MES 135; SYSMESS 69; DONE
	defb 00bh,0c6h,00fh,04fh,0fah,04dh,084h,04dh,087h,036h,045h,016h,0ffh	; 84b2
; 68, _ BILLE: ZERO 198; MINUS 79,250; PROCESS 51; MES 132; MES 136; SYSMESS 69; CREATE 41; SET 198; DONE
	defb 00bh,0c6h,032h,04fh,0fah,04bh,033h,04dh,084h,04dh,088h,036h,045h,02ch,029h,02fh	; 84bf
	defb 0c6h,016h,0ffh	; 84cf
; 68, _ _: MES 132; SYSMESS 111; SYSMESS 69; DONE
	defb 04dh,084h,036h,06fh,036h,045h,016h,0ffh	; 84d2

; ----- proceso 68: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_68:
; _ FIGUR
	defb 0ffh,053h,0a3h,084h	; 84da
; _ BILLE
	defb 0ffh,03ah,0b2h,084h	; 84de
; _ BILLE
	defb 0ffh,03ah,0bfh,084h	; 84e2
; _ _
	defb 0ffh,0ffh,0d2h,084h	; 84e6
; fin del proceso 68
	defb 000h,000h	; 84ea
; 69, _ _: PROCESS 30; PARSE 1; SYSMESS 127; DONE
	defb 04bh,01eh,049h,001h,036h,07fh,016h,0ffh	; 84ec
; 69, NO _: EQ 193,250; CLEAR 193; MESSAGE 146; DESTROY 39; GOTO 42; SET 87; RESTART
	defb 00dh,0c1h,0fah,030h,0c1h,026h,092h,02bh,027h,025h,02ah,02fh,057h,075h,0ffh	; 84f4
; 69, NO _: GT 193,49; PLUS 193,50; MES @192; PLUS 192,1; MES 141; PRINT 193; MESSAGE 172; DONE
	defb 00eh,0c1h,031h,031h,0c1h,032h,0cdh,0c0h,031h,0c0h,001h,04dh,08dh,035h,0c1h,026h	; 8503
	defb 0ach,016h,0ffh	; 8513
; 69, VALE _: GT 193,49; COPYFF 193,2; MES 142; PRINT 2; SYSMESS 77; PROCESS 55; DESTROY 39; SET 191; DONE
	defb 00eh,0c1h,031h,07dh,0c1h,002h,04dh,08eh,035h,002h,036h,04dh,04bh,037h,02bh,027h	; 8516
	defb 02fh,0bfh,016h,0ffh	; 8526
; 69, NO _: NEWLINE; MES 131; MESSAGE 148; ANYKEY; MESSAGE 149; SET 87; LET 140,45; CLEAR 238; GOTO 45; RESTART
	defb 034h,04dh,083h,026h,094h,018h,026h,095h,02fh,057h,033h,08ch,02dh,030h,0eeh,025h	; 852a
	defb 02dh,075h,0ffh	; 853a
; 69, VALE _: SYSMESS 114; MES 147; SYSMESS 69; SET 206; DONE
	defb 036h,072h,04dh,093h,036h,045h,02fh,0ceh,016h,0ffh	; 853d
; 69, BUENA _: SYSMESS 114; SYSMESS 120; SYSMESS 69; DONE
	defb 036h,072h,036h,078h,036h,045h,016h,0ffh	; 8547
; 69, ADIOS _: SYSMESS 114; SYSMESS 14; SYSMESS 69; DONE
	defb 036h,072h,036h,00eh,036h,045h,016h,0ffh	; 854f
; 69, GRACI _: SYSMESS 114; SYSMESS 135; SYSMESS 69; DONE
	defb 036h,072h,036h,087h,036h,045h,016h,0ffh	; 8557
; 69, _ _: SYSMESS 74
	defb 036h,04ah,0ffh	; 855f

; ----- proceso 69: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_69:
; _ _
	defb 0ffh,0ffh,0ech,084h	; 8562
; NO _
	defb 006h,0ffh,0f4h,084h	; 8566
; NO _
	defb 006h,0ffh,003h,085h	; 856a
; VALE _
	defb 013h,0ffh,016h,085h	; 856e
; NO _
	defb 006h,0ffh,02ah,085h	; 8572
; VALE _
	defb 013h,0ffh,03dh,085h	; 8576
; BUENA _
	defb 047h,0ffh,047h,085h	; 857a
; ADIOS _
	defb 045h,0ffh,04fh,085h	; 857e
; GRACI _
	defb 044h,0ffh,057h,085h	; 8582
; _ _
	defb 0ffh,0ffh,05fh,085h	; 8586
; fin del proceso 69
	defb 000h,000h	; 858a
; 70, _ FIGUR: ZERO 193; ZERO 202; MESSAGE 150; DONE
	defb 00bh,0c1h,00bh,0cah,026h,096h,016h,0ffh	; 858c
; 70, _ FIGUR: ZERO 193; LET 193,100; LET 192,143; MES 131; MES 140; SPACE; SKIP 1
	defb 00bh,0c1h,033h,0c1h,064h,033h,0c0h,08fh,04dh,083h,04dh,08ch,039h,074h,001h,0ffh	; 8594
; 70, _ FIGUR: MES 131
	defb 04dh,083h,0ffh	; 85a4
; 70, _ FIGUR: MES 141; PRINT 193; MESSAGE 172; DONE
	defb 04dh,08dh,035h,0c1h,026h,0ach,016h,0ffh	; 85a7
; 70, _ _: MES 131; SYSMESS 111; SYSMESS 69; DONE
	defb 04dh,083h,036h,06fh,036h,045h,016h,0ffh	; 85af

; ----- proceso 70: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_70:
; _ FIGUR
	defb 0ffh,053h,08ch,085h	; 85b7
; _ FIGUR
	defb 0ffh,053h,094h,085h	; 85bb
; _ FIGUR
	defb 0ffh,053h,0a4h,085h	; 85bf
; _ FIGUR
	defb 0ffh,053h,0a7h,085h	; 85c3
; _ _
	defb 0ffh,0ffh,0afh,085h	; 85c7
; fin del proceso 70
	defb 000h,000h	; 85cb
; 71, _ _: PARSE 1; SYSMESS 6; DONE
	defb 049h,001h,036h,006h,016h,0ffh	; 85cd
; 71, _ _: PROCESS 72
	defb 04bh,048h,0ffh	; 85d3

; ----- proceso 71: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_71:
; _ _
	defb 0ffh,0ffh,0cdh,085h	; 85d6
; _ _
	defb 0ffh,0ffh,0d3h,085h	; 85da
; fin del proceso 71
	defb 000h,000h	; 85de
; 72, ABRET SéSAM: AT 34; ZERO 133; MESSAGE 10; DONE
	defb 000h,022h,00bh,085h,026h,00ah,016h,0ffh	; 85e0
; 72, IX IX: NOUN2 150; ZERO 133; SET 133; MESSAGE 11; DONE
	defb 045h,096h,00bh,085h,02fh,085h,026h,00bh,016h,0ffh	; 85e8
; 72, IX IX: NOUN2 150; CLEAR 133; MESSAGE 12; DONE
	defb 045h,096h,030h,085h,026h,00ch,016h,0ffh	; 85f2

; ----- proceso 72: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_72:
; ABRET SéSAM
	defb 0d2h,097h,0e0h,085h	; 85fa
; IX IX
	defb 012h,012h,0e8h,085h	; 85fe
; IX IX
	defb 012h,012h,0f2h,085h	; 8602
; fin del proceso 72
	defb 000h,000h	; 8606

; ===== LOS PROCESOS =====
DATA_procesos:
; donde empieza cada uno
	defw 0638dh,064d9h,06545h,0660fh,06904h,071ddh,075f2h,07615h	; 8608
	defw 07633h,0767bh,076aeh,076d1h,0771ch,0773dh,07764h,077a1h	; 8618
	defw 077dah,077f8h,0781dh,0785bh,078bfh,07907h,07934h,0795bh	; 8628
	defw 0797dh,0799bh,079d3h,079ebh,07a19h,07a53h,07a75h,07aa8h	; 8638
	defw 07ae5h,07b02h,07bc9h,07c1eh,07ca6h,07d1ch,07d31h,07d3eh	; 8648
	defw 07d4dh,07d5ch,07d65h,07d6eh,07d82h,07d8eh,07d97h,07dafh	; 8658
	defw 07dc9h,07de3h,07df1h,07e0eh,07fe3h,08127h,08171h,081a9h	; 8668
	defw 081e2h,0820ch,08278h,082b3h,082dch,0831ch,08353h,083b3h	; 8678
	defw 08405h,0842eh,08448h,08485h,084dah,08562h,085b7h,085d6h	; 8688
	defw 085fah	; 8698
