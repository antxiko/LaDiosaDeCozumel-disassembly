; ==========================================================================
; LA DIOSA DE COZUMEL - MSX (Dinamic) - la base de datos de la primera parte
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
; cuantos hay: objetos 51, localidades 55, mensajes 154, mensajes del sistema 249 y procesos 71
	defb 033h,037h,09ah,0f9h,047h	; 0103
; donde esta: letras
	defw 00aa0h	; 0108
; donde esta: procesos
	defw 07cb1h	; 010a
; donde esta: textos de objetos
	defw 04dcbh	; 010c
; donde esta: textos de localidades
	defw 0583fh	; 010e
; donde esta: textos de mensajes
	defw 04a72h	; 0110
; donde esta: textos de sistema
	defw 01fb6h	; 0112
; donde esta: conexiones
	defw 05966h	; 0114
; donde esta: vocabulario
	defw 00122h	; 0116
; donde esta: donde
	defw 05ad3h	; 0118
; donde esta: nombres
	defw 059d4h	; 011a
; donde esta: pesos
	defw 05a3ah	; 011c
; donde esta: extra
	defw 05a6dh	; 011e
; donde esta: el final
	defw 07d3fh	; 0120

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
; ABRIR: verbo 90
	defb 0beh,0bdh,0adh,0b6h,0adh,05ah,000h	; 0145
; ABRO: verbo 90
	defb 0beh,0bdh,0adh,0b0h,0dfh,05ah,000h	; 014c
; ACOMP: verbo 95
	defb 0beh,0bch,0b0h,0b2h,0afh,05fh,000h	; 0153
; AD: verbo 56
	defb 0beh,0bbh,0dfh,0dfh,0dfh,038h,000h	; 015a
; ADIOS: verbo 69
	defb 0beh,0bbh,0b6h,0b0h,0ach,045h,000h	; 0161
; AGARR: verbo 75
	defb 0beh,0b8h,0beh,0adh,0adh,04bh,000h	; 0168
; AGUA: nombre 63
	defb 0beh,0b8h,0aah,0beh,0dfh,03fh,002h	; 016f
; AGUAC: nombre 68
	defb 0beh,0b8h,0aah,0beh,0bch,044h,002h	; 0176
; AHOGA: verbo 206
	defb 0beh,0b7h,0b0h,0b8h,0beh,0ceh,000h	; 017d
; AHOGO: verbo 206
	defb 0beh,0b7h,0b0h,0b8h,0b0h,0ceh,000h	; 0184
; ALTAR: nombre 105
	defb 0beh,0b3h,0abh,0beh,0adh,069h,002h	; 018b
; AMEN: verbo 209
	defb 0beh,0b2h,0bah,0b1h,0dfh,0d1h,000h	; 0192
; ANILL: nombre 57
	defb 0beh,0b1h,0b6h,0b3h,0b3h,039h,002h	; 0199
; APAGA: verbo 99
	defb 0beh,0afh,0beh,0b8h,0beh,063h,000h	; 01a0
; APAGO: verbo 99
	defb 0beh,0afh,0beh,0b8h,0b0h,063h,000h	; 01a7
; APART: verbo 57
	defb 0beh,0afh,0beh,0adh,0abh,039h,000h	; 01ae
; ARCAD: nombre 159
	defb 0beh,0adh,0bch,0beh,0bbh,09fh,002h	; 01b5
; ARRAS: verbo 57
	defb 0beh,0adh,0adh,0beh,0ach,039h,000h	; 01bc
; ARRIB: nombre 9
	defb 0beh,0adh,0adh,0b6h,0bdh,009h,002h	; 01c3
; ATACA: verbo 97
	defb 0beh,0abh,0beh,0bch,0beh,061h,000h	; 01ca
; ATACO: verbo 97
	defb 0beh,0abh,0beh,0bch,0b0h,061h,000h	; 01d1
; AYUDA: verbo 41
	defb 0beh,0a6h,0aah,0bbh,0beh,029h,000h	; 01d8
; AYUDO: verbo 41
	defb 0beh,0a6h,0aah,0bbh,0b0h,029h,000h	; 01df
; BAJA: verbo 10
	defb 0bdh,0beh,0b5h,0beh,0dfh,00ah,000h	; 01e6
; BAJAR: verbo 10
	defb 0bdh,0beh,0b5h,0beh,0adh,00ah,000h	; 01ed
; BAJO: verbo 10
	defb 0bdh,0beh,0b5h,0b0h,0dfh,00ah,000h	; 01f4
; BALA: nombre 70
	defb 0bdh,0beh,0b3h,0beh,0dfh,046h,002h	; 01fb
; BANCO: nombre 163
	defb 0bdh,0beh,0b1h,0bch,0b0h,0a3h,002h	; 0202
; BARRA: nombre 81
	defb 0bdh,0beh,0adh,0adh,0beh,051h,002h	; 0209
; BARRI: nombre 86
	defb 0bdh,0beh,0adh,0adh,0b6h,056h,002h	; 0210
; BASTó: nombre 56
	defb 0bdh,0beh,0ach,0abh,0e7h,038h,002h	; 0217
; BASTO: nombre 56
	defb 0bdh,0beh,0ach,0abh,0b0h,038h,002h	; 021e
; BEBE: verbo 58
	defb 0bdh,0bah,0bdh,0bah,0dfh,03ah,000h	; 0225
; BEBEL: verbo 58
	defb 0bdh,0bah,0bdh,0bah,0b3h,03ah,000h	; 022c
; BEBER: verbo 58
	defb 0bdh,0bah,0bdh,0bah,0adh,03ah,000h	; 0233
; BEBO: verbo 58
	defb 0bdh,0bah,0bdh,0b0h,0dfh,03ah,000h	; 023a
; BESA: verbo 49
	defb 0bdh,0bah,0ach,0beh,0dfh,031h,000h	; 0241
; BESAR: verbo 49
	defb 0bdh,0bah,0ach,0beh,0adh,031h,000h	; 0248
; BESO: verbo 49
	defb 0bdh,0bah,0ach,0b0h,0dfh,031h,000h	; 024f
; BILLE: nombre 58
	defb 0bdh,0b6h,0b3h,0b3h,0bah,03ah,002h	; 0256
; BORRA: nombre 24
	defb 0bdh,0b0h,0adh,0adh,0beh,018h,002h	; 025d
; BOTAS: nombre 79
	defb 0bdh,0b0h,0abh,0beh,0ach,04fh,002h	; 0264
; BOTEL: nombre 52
	defb 0bdh,0b0h,0abh,0bah,0b3h,034h,002h	; 026b
; BUENA: verbo 71
	defb 0bdh,0aah,0bah,0b1h,0beh,047h,000h	; 0272
; BUENO: verbo 71
	defb 0bdh,0aah,0bah,0b1h,0b0h,047h,000h	; 0279
; CóMO: nombre 39
	defb 0bch,0e7h,0b2h,0b0h,0dfh,027h,002h	; 0280
; CADAV: nombre 107
	defb 0bch,0beh,0bbh,0beh,0a9h,06bh,002h	; 0287
; CALLA: verbo 45
	defb 0bch,0beh,0b3h,0b3h,0beh,02dh,000h	; 028e
; CALZó: nombre 67
	defb 0bch,0beh,0b3h,0a5h,0e7h,043h,002h	; 0295
; CALZO: nombre 67
	defb 0bch,0beh,0b3h,0a5h,0b0h,043h,002h	; 029c
; CAMIS: nombre 78
	defb 0bch,0beh,0b2h,0b6h,0ach,04eh,002h	; 02a3
; CANOA: nombre 101
	defb 0bch,0beh,0b1h,0b0h,0beh,065h,002h	; 02aa
; CARGA: verbo 86
	defb 0bch,0beh,0adh,0b8h,0beh,056h,000h	; 02b1
; CARGO: verbo 86
	defb 0bch,0beh,0adh,0b8h,0b0h,056h,000h	; 02b8
; CARTA: nombre 51
	defb 0bch,0beh,0adh,0abh,0beh,033h,002h	; 02bf
; CARTE: nombre 154
	defb 0bch,0beh,0adh,0abh,0bah,09ah,002h	; 02c6
; CASCA: nombre 85
	defb 0bch,0beh,0ach,0bch,0beh,055h,002h	; 02cd
; CEPIL: nombre 150
	defb 0bch,0bah,0afh,0b6h,0b3h,096h,002h	; 02d4
; CERRA: verbo 91
	defb 0bch,0bah,0adh,0adh,0beh,05bh,000h	; 02db
; CHICA: nombre 23
	defb 0bch,0b7h,0b6h,0bch,0beh,017h,002h	; 02e2
; CHISP: nombre 90
	defb 0bch,0b7h,0b6h,0ach,0afh,05ah,002h	; 02e9
; CHISQ: nombre 90
	defb 0bch,0b7h,0b6h,0ach,0aeh,05ah,002h	; 02f0
; CIERR: verbo 91
	defb 0bch,0b6h,0bah,0adh,0adh,05bh,000h	; 02f7
; COGE: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0dfh,04bh,000h	; 02fe
; COGEL: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0b3h,04bh,000h	; 0305
; COGER: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0adh,04bh,000h	; 030c
; COJO: verbo 75
	defb 0bch,0b0h,0b5h,0b0h,0dfh,04bh,000h	; 0313
; COLLA: nombre 82
	defb 0bch,0b0h,0b3h,0b3h,0beh,052h,002h	; 031a
; COME: verbo 110
	defb 0bch,0b0h,0b2h,0bah,0dfh,06eh,000h	; 0321
; COMEL: verbo 110
	defb 0bch,0b0h,0b2h,0bah,0b3h,06eh,000h	; 0328
; COMER: verbo 110
	defb 0bch,0b0h,0b2h,0bah,0adh,06eh,000h	; 032f
; COMO: nombre 39
	defb 0bch,0b0h,0b2h,0b0h,0dfh,027h,002h	; 0336
; COMPR: verbo 74
	defb 0bch,0b0h,0b2h,0afh,0adh,04ah,000h	; 033d
; CONTA: verbo 70
	defb 0bch,0b0h,0b1h,0abh,0beh,046h,000h	; 0344
; COPA: nombre 54
	defb 0bch,0b0h,0afh,0beh,0dfh,036h,002h	; 034b
; COSTA: nombre 100
	defb 0bch,0b0h,0ach,0abh,0beh,064h,002h	; 0352
; COZUM: nombre 100
	defb 0bch,0b0h,0a5h,0aah,0b2h,064h,002h	; 0359
; CUáL: nombre 38
	defb 0bch,0aah,0eah,0b3h,0dfh,026h,002h	; 0360
; CUADR: nombre 162
	defb 0bch,0aah,0beh,0bbh,0adh,0a2h,002h	; 0367
; CUAL: nombre 38
	defb 0bch,0aah,0beh,0b3h,0dfh,026h,002h	; 036e
; CUANT: verbo 51
	defb 0bch,0aah,0beh,0b1h,0abh,033h,000h	; 0375
; CUENT: verbo 70
	defb 0bch,0aah,0bah,0b1h,0abh,046h,000h	; 037c
; CUERP: nombre 107
	defb 0bch,0aah,0bah,0adh,0afh,06bh,002h	; 0383
; CURA: nombre 25
	defb 0bch,0aah,0adh,0beh,0dfh,019h,002h	; 038a
; DAME: verbo 43
	defb 0bbh,0beh,0b2h,0bah,0dfh,02bh,000h	; 0391
; DAR: verbo 48
	defb 0bbh,0beh,0adh,0dfh,0dfh,030h,000h	; 0398
; DECIR: verbo 89
	defb 0bbh,0bah,0bch,0b6h,0adh,059h,000h	; 039f
; DEJA: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0dfh,04ch,000h	; 03a6
; DEJAL: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0b3h,04ch,000h	; 03ad
; DEJAR: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0adh,04ch,000h	; 03b4
; DEJO: verbo 76
	defb 0bbh,0bah,0b5h,0b0h,0dfh,04ch,000h	; 03bb
; DEME: verbo 43
	defb 0bbh,0bah,0b2h,0bah,0dfh,02bh,000h	; 03c2
; DENTR: preposicion 2
	defb 0bbh,0bah,0b1h,0abh,0adh,002h,004h	; 03c9
; DEPOS: nombre 50
	defb 0bbh,0bah,0afh,0b0h,0ach,032h,002h	; 03d0
; DERRA: verbo 62
	defb 0bbh,0bah,0adh,0adh,0beh,03eh,000h	; 03d7
; DESCA: verbo 40
	defb 0bbh,0bah,0ach,0bch,0beh,028h,000h	; 03de
; DESCR: verbo 78
	defb 0bbh,0bah,0ach,0bch,0adh,04eh,000h	; 03e5
; DESTA: verbo 90
	defb 0bbh,0bah,0ach,0abh,0beh,05ah,000h	; 03ec
; DIBUJ: verbo 46
	defb 0bbh,0b6h,0bdh,0aah,0b5h,02eh,000h	; 03f3
; DICIE: verbo 89
	defb 0bbh,0b6h,0bch,0b6h,0bah,059h,000h	; 03fa
; DIGO: verbo 89
	defb 0bbh,0b6h,0b8h,0b0h,0dfh,059h,000h	; 0401
; DIJE: verbo 89
	defb 0bbh,0b6h,0b5h,0bah,0dfh,059h,000h	; 0408
; DILE: verbo 89
	defb 0bbh,0b6h,0b3h,0bah,0dfh,059h,000h	; 040f
; DINER: nombre 58
	defb 0bbh,0b6h,0b1h,0bah,0adh,03ah,002h	; 0416
; DORMI: verbo 40
	defb 0bbh,0b0h,0adh,0b2h,0b6h,028h,000h	; 041d
; DOY: verbo 48
	defb 0bbh,0b0h,0a6h,0dfh,0dfh,030h,000h	; 0424
; DUERM: verbo 40
	defb 0bbh,0aah,0bah,0adh,0b2h,028h,000h	; 042b
; E: nombre 3
	defb 0bah,0dfh,0dfh,0dfh,0dfh,003h,002h	; 0432
; ECHA: verbo 62
	defb 0bah,0bch,0b7h,0beh,0dfh,03eh,000h	; 0439
; ECHAL: verbo 62
	defb 0bah,0bch,0b7h,0beh,0b3h,03eh,000h	; 0440
; ECHAR: verbo 62
	defb 0bah,0bch,0b7h,0beh,0adh,03eh,000h	; 0447
; ECHO: verbo 62
	defb 0bah,0bch,0b7h,0b0h,0dfh,03eh,000h	; 044e
; EMBAR: nombre 101
	defb 0bah,0b2h,0bdh,0beh,0adh,065h,002h	; 0455
; EMPUJ: verbo 57
	defb 0bah,0b2h,0afh,0aah,0b5h,039h,000h	; 045c
; EN: preposicion 2
	defb 0bah,0b1h,0dfh,0dfh,0dfh,002h,004h	; 0463
; ENCEN: verbo 98
	defb 0bah,0b1h,0bch,0bah,0b1h,062h,000h	; 046a
; ENCER: nombre 152
	defb 0bah,0b1h,0bch,0bah,0adh,098h,002h	; 0471
; ENCIE: verbo 98
	defb 0bah,0b1h,0bch,0b6h,0bah,062h,000h	; 0478
; ENTRA: verbo 11
	defb 0bah,0b1h,0abh,0adh,0beh,00bh,000h	; 047f
; ENTRO: verbo 11
	defb 0bah,0b1h,0abh,0adh,0b0h,00bh,000h	; 0486
; ESCAU: nombre 157
	defb 0bah,0ach,0bch,0beh,0aah,09dh,002h	; 048d
; ESCUE: nombre 165
	defb 0bah,0ach,0bch,0aah,0bah,0a5h,002h	; 0494
; ESCUR: verbo 208
	defb 0bah,0ach,0bch,0aah,0adh,0d0h,000h	; 049b
; ESPER: verbo 40
	defb 0bah,0ach,0afh,0bah,0adh,028h,000h	; 04a2
; ESTE: nombre 3
	defb 0bah,0ach,0abh,0bah,0dfh,003h,002h	; 04a9
; ESTER: nombre 84
	defb 0bah,0ach,0abh,0bah,0adh,054h,002h	; 04b0
; EX: verbo 80
	defb 0bah,0a7h,0dfh,0dfh,0dfh,050h,000h	; 04b7
; EXAMI: verbo 80
	defb 0bah,0a7h,0beh,0b2h,0b6h,050h,000h	; 04be
; FALTA: nombre 38
	defb 0b9h,0beh,0b3h,0abh,0beh,026h,002h	; 04c5
; FANTA: nombre 160
	defb 0b9h,0beh,0b1h,0abh,0beh,0a0h,002h	; 04cc
; FIGUR: nombre 83
	defb 0b9h,0b6h,0b8h,0aah,0adh,053h,002h	; 04d3
; FIN: verbo 79
	defb 0b9h,0b6h,0b1h,0dfh,0dfh,04fh,000h	; 04da
; FORZA: verbo 90
	defb 0b9h,0b0h,0adh,0a5h,0beh,05ah,000h	; 04e1
; FRUTA: nombre 155
	defb 0b9h,0adh,0aah,0abh,0beh,09bh,002h	; 04e8
; FRUTO: nombre 155
	defb 0b9h,0adh,0aah,0abh,0b0h,09bh,002h	; 04ef
; FUENT: nombre 164
	defb 0b9h,0aah,0bah,0b1h,0abh,0a4h,002h	; 04f6
; GARRA: nombre 72
	defb 0b8h,0beh,0adh,0adh,0beh,048h,002h	; 04fd
; GOLPE: verbo 97
	defb 0b8h,0b0h,0b3h,0afh,0bah,061h,000h	; 0504
; GRABA: verbo 85
	defb 0b8h,0adh,0beh,0bdh,0beh,055h,000h	; 050b
; GRABO: verbo 85
	defb 0b8h,0adh,0beh,0bdh,0b0h,055h,000h	; 0512
; GRACI: verbo 68
	defb 0b8h,0adh,0beh,0bch,0b6h,044h,000h	; 0519
; GRAFI: verbo 46
	defb 0b8h,0adh,0beh,0b9h,0b6h,02eh,000h	; 0520
; GUIÑA: verbo 100
	defb 0b8h,0aah,0b6h,0e4h,0beh,064h,000h	; 0527
; GUIÑO: verbo 100
	defb 0b8h,0aah,0b6h,0e4h,0b0h,064h,000h	; 052e
; HABLA: verbo 89
	defb 0b7h,0beh,0bdh,0b3h,0beh,059h,000h	; 0535
; HAY: verbo 72
	defb 0b7h,0beh,0a6h,0dfh,0dfh,048h,000h	; 053c
; HOLA: verbo 71
	defb 0b7h,0b0h,0b3h,0beh,0dfh,047h,000h	; 0543
; I: verbo 77
	defb 0b6h,0dfh,0dfh,0dfh,0dfh,04dh,000h	; 054a
; IGLES: nombre 151
	defb 0b6h,0b8h,0b3h,0bah,0ach,097h,002h	; 0551
; INTRO: verbo 83
	defb 0b6h,0b1h,0abh,0adh,0b0h,053h,000h	; 0558
; INVEN: verbo 77
	defb 0b6h,0b1h,0a9h,0bah,0b1h,04dh,000h	; 055f
; INVIT: verbo 210
	defb 0b6h,0b1h,0a9h,0b6h,0abh,0d2h,000h	; 0566
; ISLA: nombre 100
	defb 0b6h,0ach,0b3h,0beh,0dfh,064h,002h	; 056d
; JADE: nombre 83
	defb 0b5h,0beh,0bbh,0bah,0dfh,053h,002h	; 0574
; JAULA: nombre 88
	defb 0b5h,0beh,0aah,0b3h,0beh,058h,002h	; 057b
; LáMPA: nombre 50
	defb 0b3h,0eah,0b2h,0afh,0beh,032h,002h	; 0582
; LAMPA: nombre 50
	defb 0b3h,0beh,0b2h,0afh,0beh,032h,002h	; 0589
; LEE: verbo 80
	defb 0b3h,0bah,0bah,0dfh,0dfh,050h,000h	; 0590
; LEELA: verbo 80
	defb 0b3h,0bah,0bah,0b3h,0beh,050h,000h	; 0597
; LEELO: verbo 80
	defb 0b3h,0bah,0bah,0b3h,0b0h,050h,000h	; 059e
; LEER: verbo 80
	defb 0b3h,0bah,0bah,0adh,0dfh,050h,000h	; 05a5
; LEERL: verbo 80
	defb 0b3h,0bah,0bah,0adh,0b3h,050h,000h	; 05ac
; LEO: verbo 80
	defb 0b3h,0bah,0b0h,0dfh,0dfh,050h,000h	; 05b3
; LETRE: nombre 154
	defb 0b3h,0bah,0abh,0adh,0bah,09ah,002h	; 05ba
; LIBRO: nombre 158
	defb 0b3h,0b6h,0bdh,0adh,0b0h,09eh,002h	; 05c1
; LIMOS: nombre 58
	defb 0b3h,0b6h,0b2h,0b0h,0ach,03ah,002h	; 05c8
; LLAMA: verbo 92
	defb 0b3h,0b3h,0beh,0b2h,0beh,05ch,000h	; 05cf
; LLAMO: verbo 92
	defb 0b3h,0b3h,0beh,0b2h,0b0h,05ch,000h	; 05d6
; LLAVE: nombre 59
	defb 0b3h,0b3h,0beh,0a9h,0bah,03bh,002h	; 05dd
; LLENA: verbo 61
	defb 0b3h,0b3h,0bah,0b1h,0beh,03dh,000h	; 05e4
; LLENO: verbo 61
	defb 0b3h,0b3h,0bah,0b1h,0b0h,03dh,000h	; 05eb
; LLEVA: verbo 77
	defb 0b3h,0b3h,0bah,0a9h,0beh,04dh,000h	; 05f2
; LLEVO: verbo 77
	defb 0b3h,0b3h,0bah,0a9h,0b0h,04dh,000h	; 05f9
; LLORA: verbo 205
	defb 0b3h,0b3h,0b0h,0adh,0beh,0cdh,000h	; 0600
; LLORO: verbo 205
	defb 0b3h,0b3h,0b0h,0adh,0b0h,0cdh,000h	; 0607
; LOAD: verbo 86
	defb 0b3h,0b0h,0beh,0bbh,0dfh,056h,000h	; 060e
; LUCHA: verbo 97
	defb 0b3h,0aah,0bch,0b7h,0beh,061h,000h	; 0615
; LUCHO: verbo 97
	defb 0b3h,0aah,0bch,0b7h,0b0h,061h,000h	; 061c
; LUEGO: conjuncion 2
	defb 0b3h,0aah,0bah,0b8h,0b0h,002h,005h	; 0623
; MáTAL: verbo 97
	defb 0b2h,0eah,0abh,0beh,0b3h,061h,000h	; 062a
; M: verbo 78
	defb 0b2h,0dfh,0dfh,0dfh,0dfh,04eh,000h	; 0631
; MACHE: nombre 65
	defb 0b2h,0beh,0bch,0b7h,0bah,041h,002h	; 0638
; MAEST: nombre 26
	defb 0b2h,0beh,0bah,0ach,0abh,01ah,002h	; 063f
; MANTA: nombre 64
	defb 0b2h,0beh,0b1h,0abh,0beh,040h,002h	; 0646
; MAPA: nombre 153
	defb 0b2h,0beh,0afh,0beh,0dfh,099h,002h	; 064d
; MAR: nombre 74
	defb 0b2h,0beh,0adh,0dfh,0dfh,04ah,002h	; 0654
; MATA: verbo 97
	defb 0b2h,0beh,0abh,0beh,0dfh,061h,000h	; 065b
; MATAL: verbo 97
	defb 0b2h,0beh,0abh,0beh,0b3h,061h,000h	; 0662
; MATAR: verbo 97
	defb 0b2h,0beh,0abh,0beh,0adh,061h,000h	; 0669
; MATO: verbo 97
	defb 0b2h,0beh,0abh,0b0h,0dfh,061h,000h	; 0670
; METE: verbo 83
	defb 0b2h,0bah,0abh,0bah,0dfh,053h,000h	; 0677
; METEL: verbo 83
	defb 0b2h,0bah,0abh,0bah,0b3h,053h,000h	; 067e
; METER: verbo 83
	defb 0b2h,0bah,0abh,0bah,0adh,053h,000h	; 0685
; METO: verbo 83
	defb 0b2h,0bah,0abh,0b0h,0dfh,053h,000h	; 068c
; MIRA: verbo 78
	defb 0b2h,0b6h,0adh,0beh,0dfh,04eh,000h	; 0693
; MIRAR: verbo 78
	defb 0b2h,0b6h,0adh,0beh,0adh,04eh,000h	; 069a
; MIRO: verbo 78
	defb 0b2h,0b6h,0adh,0b0h,0dfh,04eh,000h	; 06a1
; MONED: nombre 58
	defb 0b2h,0b0h,0b1h,0bah,0bbh,03ah,002h	; 06a8
; MOVER: verbo 57
	defb 0b2h,0b0h,0a9h,0bah,0adh,039h,000h	; 06af
; MUELL: nombre 101
	defb 0b2h,0aah,0bah,0b3h,0b3h,065h,002h	; 06b6
; MUEVE: verbo 57
	defb 0b2h,0aah,0bah,0a9h,0bah,039h,000h	; 06bd
; MUEVO: verbo 57
	defb 0b2h,0aah,0bah,0a9h,0b0h,039h,000h	; 06c4
; MUJER: nombre 23
	defb 0b2h,0aah,0b5h,0bah,0adh,017h,002h	; 06cb
; MUNIC: nombre 70
	defb 0b2h,0aah,0b1h,0b6h,0bch,046h,002h	; 06d2
; N: nombre 1
	defb 0b1h,0dfh,0dfh,0dfh,0dfh,001h,002h	; 06d9
; NADA: verbo 65
	defb 0b1h,0beh,0bbh,0beh,0dfh,041h,000h	; 06e0
; NADAL: verbo 65
	defb 0b1h,0beh,0bbh,0beh,0b3h,041h,000h	; 06e7
; NADAR: verbo 65
	defb 0b1h,0beh,0bbh,0beh,0adh,041h,000h	; 06ee
; NADO: verbo 65
	defb 0b1h,0beh,0bbh,0b0h,0dfh,041h,000h	; 06f5
; NE: nombre 5
	defb 0b1h,0bah,0dfh,0dfh,0dfh,005h,002h	; 06fc
; NECES: verbo 43
	defb 0b1h,0bah,0bch,0bah,0ach,02bh,000h	; 0703
; NO: nombre 6
	defb 0b1h,0b0h,0dfh,0dfh,0dfh,006h,002h	; 070a
; NOMBR: verbo 92
	defb 0b1h,0b0h,0b2h,0bdh,0adh,05ch,000h	; 0711
; NORES: nombre 5
	defb 0b1h,0b0h,0adh,0bah,0ach,005h,002h	; 0718
; NOROE: nombre 6
	defb 0b1h,0b0h,0adh,0b0h,0bah,006h,002h	; 071f
; NORTE: nombre 1
	defb 0b1h,0b0h,0adh,0abh,0bah,001h,002h	; 0726
; O: nombre 4
	defb 0b0h,0dfh,0dfh,0dfh,0dfh,004h,002h	; 072d
; OBJET: nombre 57
	defb 0b0h,0bdh,0b5h,0bah,0abh,039h,002h	; 0734
; OESTE: nombre 4
	defb 0b0h,0bah,0ach,0abh,0bah,004h,002h	; 073b
; PAGA: verbo 74
	defb 0afh,0beh,0b8h,0beh,0dfh,04ah,000h	; 0742
; PAGAL: verbo 74
	defb 0afh,0beh,0b8h,0beh,0b3h,04ah,000h	; 0749
; PAGAR: verbo 74
	defb 0afh,0beh,0b8h,0beh,0adh,04ah,000h	; 0750
; PAGO: verbo 74
	defb 0afh,0beh,0b8h,0b0h,0dfh,04ah,000h	; 0757
; PANTA: nombre 67
	defb 0afh,0beh,0b1h,0abh,0beh,043h,002h	; 075e
; PAPEL: nombre 80
	defb 0afh,0beh,0afh,0bah,0b3h,050h,002h	; 0765
; PAQUE: nombre 87
	defb 0afh,0beh,0aeh,0aah,0bah,057h,002h	; 076c
; PASTA: nombre 58
	defb 0afh,0beh,0ach,0abh,0beh,03ah,002h	; 0773
; PEGA: verbo 97
	defb 0afh,0bah,0b8h,0beh,0dfh,061h,000h	; 077a
; PEGAR: verbo 97
	defb 0afh,0bah,0b8h,0beh,0adh,061h,000h	; 0781
; PEGO: verbo 97
	defb 0afh,0bah,0b8h,0b0h,0dfh,061h,000h	; 0788
; PESO: nombre 58
	defb 0afh,0bah,0ach,0b0h,0dfh,03ah,002h	; 078f
; PESOS: nombre 58
	defb 0afh,0bah,0ach,0b0h,0ach,03ah,002h	; 0796
; PETRO: nombre 73
	defb 0afh,0bah,0abh,0adh,0b0h,049h,002h	; 079d
; PIZAR: nombre 152
	defb 0afh,0b6h,0a5h,0beh,0adh,098h,002h	; 07a4
; PON: verbo 64
	defb 0afh,0b0h,0b1h,0dfh,0dfh,040h,000h	; 07ab
; PONER: verbo 64
	defb 0afh,0b0h,0b1h,0bah,0adh,040h,000h	; 07b2
; PONGO: verbo 64
	defb 0afh,0b0h,0b1h,0b8h,0b0h,040h,000h	; 07b9
; PONLA: verbo 64
	defb 0afh,0b0h,0b1h,0b3h,0beh,040h,000h	; 07c0
; PONLO: verbo 64
	defb 0afh,0b0h,0b1h,0b3h,0b0h,040h,000h	; 07c7
; PONME: verbo 64
	defb 0afh,0b0h,0b1h,0b2h,0bah,040h,000h	; 07ce
; PORTI: nombre 103
	defb 0afh,0b0h,0adh,0abh,0b6h,067h,002h	; 07d5
; PREGU: verbo 89
	defb 0afh,0adh,0bah,0b8h,0aah,059h,000h	; 07dc
; PREND: verbo 98
	defb 0afh,0adh,0bah,0b1h,0bbh,062h,000h	; 07e3
; PUERT: nombre 103
	defb 0afh,0aah,0bah,0adh,0abh,067h,002h	; 07ea
; QUéDA: verbo 40
	defb 0aeh,0aah,0e9h,0bbh,0beh,028h,000h	; 07f1
; QUEDA: verbo 40
	defb 0aeh,0aah,0bah,0bbh,0beh,028h,000h	; 07f8
; QUEDO: verbo 40
	defb 0aeh,0aah,0bah,0bbh,0b0h,028h,000h	; 07ff
; QUEMA: verbo 98
	defb 0aeh,0aah,0bah,0b2h,0beh,062h,000h	; 0806
; QUEMO: verbo 98
	defb 0aeh,0aah,0bah,0b2h,0b0h,062h,000h	; 080d
; QUIER: verbo 43
	defb 0aeh,0aah,0b6h,0bah,0adh,02bh,000h	; 0814
; QUINQ: nombre 50
	defb 0aeh,0aah,0b6h,0b1h,0aeh,032h,002h	; 081b
; QUITA: verbo 82
	defb 0aeh,0aah,0b6h,0abh,0beh,052h,000h	; 0822
; QUITO: verbo 82
	defb 0aeh,0aah,0b6h,0abh,0b0h,052h,000h	; 0829
; RAM: nombre 76
	defb 0adh,0beh,0b2h,0dfh,0dfh,04ch,002h	; 0830
; RASGA: verbo 90
	defb 0adh,0beh,0ach,0b8h,0beh,05ah,000h	; 0837
; RASGO: verbo 90
	defb 0adh,0beh,0ach,0b8h,0b0h,05ah,000h	; 083e
; REDES: verbo 78
	defb 0adh,0bah,0bbh,0bah,0ach,04eh,000h	; 0845
; REGAL: verbo 48
	defb 0adh,0bah,0b8h,0beh,0b3h,030h,000h	; 084c
; RENDI: verbo 79
	defb 0adh,0bah,0b1h,0bbh,0b6h,04fh,000h	; 0853
; REZA: verbo 104
	defb 0adh,0bah,0a5h,0beh,0dfh,068h,000h	; 085a
; REZAR: verbo 104
	defb 0adh,0bah,0a5h,0beh,0adh,068h,000h	; 0861
; REZO: verbo 104
	defb 0adh,0bah,0a5h,0b0h,0dfh,068h,000h	; 0868
; RIFLE: nombre 66
	defb 0adh,0b6h,0b9h,0b3h,0bah,042h,002h	; 086f
; RINDE: verbo 79
	defb 0adh,0b6h,0b1h,0bbh,0bah,04fh,000h	; 0876
; RINDO: verbo 79
	defb 0adh,0b6h,0b1h,0bbh,0b0h,04fh,000h	; 087d
; ROBA: verbo 124
	defb 0adh,0b0h,0bdh,0beh,0dfh,07ch,000h	; 0884
; ROBAL: verbo 124
	defb 0adh,0b0h,0bdh,0beh,0b3h,07ch,000h	; 088b
; ROBAR: verbo 124
	defb 0adh,0b0h,0bdh,0beh,0adh,07ch,000h	; 0892
; ROBO: verbo 124
	defb 0adh,0b0h,0bdh,0b0h,0dfh,07ch,000h	; 0899
; ROMPE: verbo 90
	defb 0adh,0b0h,0b2h,0afh,0bah,05ah,000h	; 08a0
; ROMPO: verbo 90
	defb 0adh,0b0h,0b2h,0afh,0b0h,05ah,000h	; 08a7
; RON: nombre 60
	defb 0adh,0b0h,0b1h,0dfh,0dfh,03ch,002h	; 08ae
; SíGUE: verbo 95
	defb 0ach,0e8h,0b8h,0aah,0bah,05fh,000h	; 08b5
; S: nombre 2
	defb 0ach,0dfh,0dfh,0dfh,0dfh,002h,002h	; 08bc
; SACA: verbo 84
	defb 0ach,0beh,0bch,0beh,0dfh,054h,000h	; 08c3
; SACAL: verbo 84
	defb 0ach,0beh,0bch,0beh,0b3h,054h,000h	; 08ca
; SACAR: verbo 84
	defb 0ach,0beh,0bch,0beh,0adh,054h,000h	; 08d1
; SACO: verbo 84
	defb 0ach,0beh,0bch,0b0h,0dfh,054h,000h	; 08d8
; SAL: verbo 12
	defb 0ach,0beh,0b3h,0dfh,0dfh,00ch,000h	; 08df
; SALGO: verbo 12
	defb 0ach,0beh,0b3h,0b8h,0b0h,00ch,000h	; 08e6
; SALID: verbo 50
	defb 0ach,0beh,0b3h,0b6h,0bbh,032h,000h	; 08ed
; SALIR: verbo 12
	defb 0ach,0beh,0b3h,0b6h,0adh,00ch,000h	; 08f4
; SAVE: verbo 85
	defb 0ach,0beh,0a9h,0bah,0dfh,055h,000h	; 08fb
; SE: nombre 7
	defb 0ach,0bah,0dfh,0dfh,0dfh,007h,002h	; 0902
; SECA: verbo 207
	defb 0ach,0bah,0bch,0beh,0dfh,0cfh,000h	; 0909
; SECAL: verbo 207
	defb 0ach,0bah,0bch,0beh,0b3h,0cfh,000h	; 0910
; SECAR: verbo 207
	defb 0ach,0bah,0bch,0beh,0adh,0cfh,000h	; 0917
; SECO: verbo 207
	defb 0ach,0bah,0bch,0b0h,0dfh,0cfh,000h	; 091e
; SEGUI: verbo 42
	defb 0ach,0bah,0b8h,0aah,0b6h,02ah,000h	; 0925
; SELVA: nombre 106
	defb 0ach,0bah,0b3h,0a9h,0beh,06ah,002h	; 092c
; SERPI: nombre 89
	defb 0ach,0bah,0adh,0afh,0b6h,059h,002h	; 0933
; SI: nombre 19
	defb 0ach,0b6h,0dfh,0dfh,0dfh,013h,002h	; 093a
; SIGO: verbo 42
	defb 0ach,0b6h,0b8h,0b0h,0dfh,02ah,000h	; 0941
; SIGUE: verbo 95
	defb 0ach,0b6h,0b8h,0aah,0bah,05fh,000h	; 0948
; SO: nombre 8
	defb 0ach,0b0h,0dfh,0dfh,0dfh,008h,002h	; 094f
; SOBRE: nombre 51
	defb 0ach,0b0h,0bdh,0adh,0bah,033h,002h	; 0956
; SOLTA: verbo 76
	defb 0ach,0b0h,0b3h,0abh,0beh,04ch,000h	; 095d
; SONRE: verbo 122
	defb 0ach,0b0h,0b1h,0adh,0bah,07ah,000h	; 0964
; SONRI: verbo 122
	defb 0ach,0b0h,0b1h,0adh,0b6h,07ah,000h	; 096b
; SORTI: nombre 57
	defb 0ach,0b0h,0adh,0abh,0b6h,039h,002h	; 0972
; SUBE: verbo 9
	defb 0ach,0aah,0bdh,0bah,0dfh,009h,000h	; 0979
; SUBIR: verbo 9
	defb 0ach,0aah,0bdh,0b6h,0adh,009h,000h	; 0980
; SUBO: verbo 9
	defb 0ach,0aah,0bdh,0b0h,0dfh,009h,000h	; 0987
; SUELT: verbo 76
	defb 0ach,0aah,0bah,0b3h,0abh,04ch,000h	; 098e
; SUR: nombre 2
	defb 0ach,0aah,0adh,0dfh,0dfh,002h,002h	; 0995
; SURES: nombre 7
	defb 0ach,0aah,0adh,0bah,0ach,007h,002h	; 099c
; SUROE: nombre 8
	defb 0ach,0aah,0adh,0b0h,0bah,008h,002h	; 09a3
; TABER: nombre 22
	defb 0abh,0beh,0bdh,0bah,0adh,016h,002h	; 09aa
; TAPóN: nombre 75
	defb 0abh,0beh,0afh,0e7h,0b1h,04bh,002h	; 09b1
; TAPAR: verbo 91
	defb 0abh,0beh,0afh,0beh,0adh,05bh,000h	; 09b8
; TAPON: nombre 75
	defb 0abh,0beh,0afh,0b0h,0b1h,04bh,002h	; 09bf
; TENGO: verbo 73
	defb 0abh,0bah,0b1h,0b8h,0b0h,049h,000h	; 09c6
; TEQUI: nombre 61
	defb 0abh,0bah,0aeh,0aah,0b6h,03dh,002h	; 09cd
; TEXTO: verbo 47
	defb 0abh,0bah,0a7h,0abh,0b0h,02fh,000h	; 09d4
; TIBUR: nombre 157
	defb 0abh,0b6h,0bdh,0aah,0adh,09dh,002h	; 09db
; TIENE: verbo 72
	defb 0abh,0b6h,0bah,0b1h,0bah,048h,000h	; 09e2
; TOCA: verbo 94
	defb 0abh,0b0h,0bch,0beh,0dfh,05eh,000h	; 09e9
; TOCAL: verbo 94
	defb 0abh,0b0h,0bch,0beh,0b3h,05eh,000h	; 09f0
; TOCAR: verbo 94
	defb 0abh,0b0h,0bch,0beh,0adh,05eh,000h	; 09f7
; TOCO: verbo 94
	defb 0abh,0b0h,0bch,0b0h,0dfh,05eh,000h	; 09fe
; TODO: nombre 49
	defb 0abh,0b0h,0bbh,0b0h,0dfh,031h,002h	; 0a05
; TOMA: verbo 48
	defb 0abh,0b0h,0b2h,0beh,0dfh,030h,000h	; 0a0c
; TOME: verbo 48
	defb 0abh,0b0h,0b2h,0bah,0dfh,030h,000h	; 0a13
; VACIA: verbo 62
	defb 0a9h,0beh,0bch,0b6h,0beh,03eh,000h	; 0a1a
; VACIO: verbo 62
	defb 0a9h,0beh,0bch,0b6h,0b0h,03eh,000h	; 0a21
; VALE: verbo 19
	defb 0a9h,0beh,0b3h,0bah,0dfh,013h,000h	; 0a28
; VAMON: verbo 95
	defb 0a9h,0beh,0b2h,0b0h,0b1h,05fh,000h	; 0a2f
; VAMOS: verbo 95
	defb 0a9h,0beh,0b2h,0b0h,0ach,05fh,000h	; 0a36
; VASO: nombre 54
	defb 0a9h,0beh,0ach,0b0h,0dfh,036h,002h	; 0a3d
; VEGET: nombre 106
	defb 0a9h,0bah,0b8h,0bah,0abh,06ah,002h	; 0a44
; VEN: verbo 95
	defb 0a9h,0bah,0b1h,0dfh,0dfh,05fh,000h	; 0a4b
; VENDE: nombre 28
	defb 0a9h,0bah,0b1h,0bbh,0bah,01ch,002h	; 0a52
; VENTA: nombre 104
	defb 0a9h,0bah,0b1h,0abh,0beh,068h,002h	; 0a59
; VENTE: verbo 95
	defb 0a9h,0bah,0b1h,0abh,0bah,05fh,000h	; 0a60
; VESTI: nombre 71
	defb 0a9h,0bah,0ach,0abh,0b6h,047h,002h	; 0a67
; VIBOR: nombre 89
	defb 0a9h,0b6h,0bdh,0b0h,0adh,059h,002h	; 0a6e
; VIDRI: nombre 161
	defb 0a9h,0b6h,0bbh,0adh,0b6h,0a1h,002h	; 0a75
; WHISK: nombre 62
	defb 0a8h,0b7h,0b6h,0ach,0b4h,03eh,002h	; 0a7c
; X: verbo 50
	defb 0a7h,0dfh,0dfh,0dfh,0dfh,032h,000h	; 0a83
; Y: conjuncion 2
	defb 0a6h,0dfh,0dfh,0dfh,0dfh,002h,005h	; 0a8a
; ZAPOT: nombre 69
	defb 0a5h,0beh,0afh,0b0h,0abh,045h,002h	; 0a91
; ZYANY: nombre 23
	defb 0a5h,0a6h,0beh,0b1h,0a6h,017h,002h	; 0a98
; fin del vocabulario
	defb 000h	; 0a9f

; ===== LOS 128 TROZOS DE TEXTO QUE SE REPITEN: el bit 7 marca la ultima letra =====
DATA_trozos:
; el primero esta vacio
	defb 0ffh	; 0aa0
; 128: " del "
	defb 020h,064h,065h,06ch,0a0h	; 0aa1
; 129: "aba e"
	defb 061h,062h,061h,020h,0e5h	; 0aa6
; 130: "o de "
	defb 06fh,020h,064h,065h,0a0h	; 0aab
; 131: " de "
	defb 020h,064h,065h,0a0h	; 0ab0
; 132: " el "
	defb 020h,065h,06ch,0a0h	; 0ab4
; 133: "aba "
	defb 061h,062h,061h,0a0h	; 0ab8
; 134: " la "
	defb 020h,06ch,061h,0a0h	; 0abc
; 135: " est"
	defb 020h,065h,073h,0f4h	; 0ac0
; 136: "os "
	defb 06fh,073h,0a0h	; 0ac4
; 137: "ent"
	defb 065h,06eh,0f4h	; 0ac7
; 138: "as "
	defb 061h,073h,0a0h	; 0aca
; 139: "a "
	defb 061h,0a0h	; 0acd
; 140: "o "
	defb 06fh,0a0h	; 0acf
; 141: "e "
	defb 065h,0a0h	; 0ad1
; 142: "er"
	defb 065h,0f2h	; 0ad3
; 143: "n "
	defb 06eh,0a0h	; 0ad5
; 144: "es"
	defb 065h,0f3h	; 0ad7
; 145: "ar"
	defb 061h,0f2h	; 0ad9
; 146: "al"
	defb 061h,0ech	; 0adb
; 147: "ad"
	defb 061h,0e4h	; 0add
; 148: "or"
	defb 06fh,0f2h	; 0adf
; 149: "en"
	defb 065h,0eeh	; 0ae1
; 150: "as"
	defb 061h,0f3h	; 0ae3
; 151: "co"
	defb 063h,0efh	; 0ae5
; 152: "ab"
	defb 061h,0e2h	; 0ae7
; 153: "an"
	defb 061h,0eeh	; 0ae9
; 154: "ac"
	defb 061h,0e3h	; 0aeb
; 155: ", "
	defb 02ch,0a0h	; 0aed
; 156: "in"
	defb 069h,0eeh	; 0aef
; 157: "tr"
	defb 074h,0f2h	; 0af1
; 158: ". "
	defb 02eh,0a0h	; 0af3
; 159: "qu"
	defb 071h,0f5h	; 0af5
; 160: "y "
	defb 079h,0a0h	; 0af7
; 161: "el"
	defb 065h,0ech	; 0af9
; 162: "am"
	defb 061h,0edh	; 0afb
; 163: "os"
	defb 06fh,0f3h	; 0afd
; 164: "on"
	defb 06fh,0eeh	; 0aff
; 165: "ti"
	defb 074h,0e9h	; 0b01
; 166: "id"
	defb 069h,0e4h	; 0b03
; 167: "un"
	defb 075h,0eeh	; 0b05
; 168: "ll"
	defb 06ch,0ech	; 0b07
; 169: "pu"
	defb 070h,0f5h	; 0b09
; 170: "po"
	defb 070h,0efh	; 0b0b
; 171: "ur"
	defb 075h,0f2h	; 0b0d
; 172: "te"
	defb 074h,0e5h	; 0b0f
; 173: "ed"
	defb 065h,0e4h	; 0b11
; 174: "re"
	defb 072h,0e5h	; 0b13
; 175: "ic"
	defb 069h,0e3h	; 0b15
; 176: "l "
	defb 06ch,0a0h	; 0b17
; 177: "ió"
	defb 069h,098h	; 0b19
; 178: "st"
	defb 073h,0f4h	; 0b1b
; 179: ""
	defb 07fh,0ffh	; 0b1d
; 180: "ía"
	defb 017h,0e1h	; 0b1f
; 181: "ol"
	defb 06fh,0ech	; 0b21
; 182: "it"
	defb 069h,0f4h	; 0b23
; 183: "o."
	defb 06fh,0aeh	; 0b25
; 184: "la"
	defb 06ch,0e1h	; 0b27
; 185: "é "
	defb 016h,0a0h	; 0b29
; 186: "cu"
	defb 063h,0f5h	; 0b2b
; 187: "de"
	defb 064h,0e5h	; 0b2d
; 188: "a."
	defb 061h,0aeh	; 0b2f
; 189: "le"
	defb 06ch,0e5h	; 0b31
; 190: "mu"
	defb 06dh,0f5h	; 0b33
; 191: "ia"
	defb 069h,0e1h	; 0b35
; 192: "su"
	defb 073h,0f5h	; 0b37
; 193: "ir"
	defb 069h,0f2h	; 0b39
; 194: "ro"
	defb 072h,0efh	; 0b3b
; 195: "ch"
	defb 063h,0e8h	; 0b3d
; 196: ".."
	defb 02eh,0aeh	; 0b3f
; 197: "mp"
	defb 06dh,0f0h	; 0b41
; 198: "."
	defb 02eh,0ffh	; 0b43
; 199: "i "
	defb 069h,0a0h	; 0b45
; 200: "eg"
	defb 065h,0e7h	; 0b47
; 201: "is"
	defb 069h,0f3h	; 0b49
; 202: "En"
	defb 045h,0eeh	; 0b4b
; 203: "bl"
	defb 062h,0ech	; 0b4d
; 204: "vi"
	defb 076h,0e9h	; 0b4f
; 205: "bi"
	defb 062h,0e9h	; 0b51
; 206: " m"
	defb 020h,0edh	; 0b53
; 207: "aj"
	defb 061h,0eah	; 0b55
; 208: "ci"
	defb 063h,0e9h	; 0b57
; 209: "di"
	defb 064h,0e9h	; 0b59
; 210: "to"
	defb 074h,0efh	; 0b5b
; 211: "mb"
	defb 06dh,0e2h	; 0b5d
; 212: "ho"
	defb 068h,0efh	; 0b5f
; 213: "Un"
	defb 055h,0eeh	; 0b61
; 214: "dí"
	defb 064h,097h	; 0b63
; 215: "gu"
	defb 067h,0f5h	; 0b65
; 216: "si"
	defb 073h,0e9h	; 0b67
; 217: " t"
	defb 020h,0f4h	; 0b69
; 218: "eñ"
	defb 065h,09ah	; 0b6b
; 219: "ig"
	defb 069h,0e7h	; 0b6d
; 220: "fr"
	defb 066h,0f2h	; 0b6f
; 221: "av"
	defb 061h,0f6h	; 0b71
; 222: "ma"
	defb 06dh,0e1h	; 0b73
; 223: " n"
	defb 020h,0eeh	; 0b75
; 224: "ul"
	defb 075h,0ech	; 0b77
; 225: "ev"
	defb 065h,0f6h	; 0b79
; 226: " h"
	defb 020h,0e8h	; 0b7b
; 227: "et"
	defb 065h,0f4h	; 0b7d
; 228: "Sa"
	defb 053h,0e1h	; 0b7f
; 229: "ru"
	defb 072h,0f5h	; 0b81
; 230: "oc"
	defb 06fh,0e3h	; 0b83
; 231: "pi"
	defb 070h,0e9h	; 0b85
; 232: "tu"
	defb 074h,0f5h	; 0b87
; 233: "pa"
	defb 070h,0e1h	; 0b89
; 234: "ás"
	defb 015h,0f3h	; 0b8b
; 235: "ez"
	defb 065h,0fah	; 0b8d
; 236: " s"
	defb 020h,0f3h	; 0b8f
; 237: "pe"
	defb 070h,0e5h	; 0b91
; 238: "li"
	defb 06ch,0e9h	; 0b93
; 239: "du"
	defb 064h,0f5h	; 0b95
; 240: "ex"
	defb 065h,0f8h	; 0b97
; 241: "fu"
	defb 066h,0f5h	; 0b99
; 242: "ob"
	defb 06fh,0e2h	; 0b9b
; 243: " l"
	defb 020h,0ech	; 0b9d
; 244: "da"
	defb 064h,0e1h	; 0b9f
; 245: "í "
	defb 017h,0a0h	; 0ba1
; 246: " p"
	defb 020h,0f0h	; 0ba3
; 247: "ec"
	defb 065h,0e3h	; 0ba5
; 248: "o?"
	defb 06fh,0bfh	; 0ba7
; 249: "cl"
	defb 063h,0ech	; 0ba9
; 250: "do"
	defb 064h,0efh	; 0bab
; 251: "ón"
	defb 018h,0eeh	; 0bad
; 252: ","
	defb 02ch,0ffh	; 0baf
; 253: "em"
	defb 065h,0edh	; 0bb1
; 254: "o:"
	defb 06fh,0bah	; 0bb3
; 255: "lu"
	defb 06ch,0f5h	; 0bb5

; ===== LOS MENSAJES DEL SISTEMA: los textos, con los bits al reves =====
DATA_mensajes_del_sistema_0:
; sistema 0: 
	defb 0f5h	; 0bb7
; sistema 1: Aquí hay 
	defb 0beh,08eh,08ah,0e8h,0dfh,097h,09eh,086h,0dfh,0f5h	; 0bb8
; sistema 2: 
	defb 0f5h	; 0bc2
; sistema 3: ir al 
	defb 096h,08dh,0dfh,09eh,093h,0dfh,0f5h	; 0bc3
; sistema 4: . 
	defb 0d1h,0dfh,0f5h	; 0bca
; sistema 5: 
	defb 0f5h	; 0bcd
; sistema 6: No es necesario en esta aventura. / 
	defb 0b1h,090h,0dfh,09ah,08ch,0dfh,091h,09ah,09ch,09ah,08ch,09eh,08dh,096h,090h,0dfh	; 0bce
	defb 09ah,091h,0dfh,09ah,08ch,08bh,09eh,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09eh	; 0bde
	defb 0d1h,0f2h,0f5h	; 0bee
; sistema 7: No puedes 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,0f5h	; 0bf1
; sistema 8: No puedes hacerlo. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,097h,09eh,09ch,09ah,08dh,093h	; 0bfc
	defb 090h,0d1h,0f2h,0f5h	; 0c0c
; sistema 9: Tienes 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,0f5h	; 0c10
; sistema 10: No tienes nada. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0d1h,0f2h	; 0c18
	defb 0f5h	; 0c28
; sistema 11: Tienes puesto 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,08fh,08ah,09ah,08ch,08bh,090h,0dfh,0f5h	; 0c29
; sistema 12: ? (Si/No)
	defb 0c0h,0dfh,0d7h,0ach,096h,0d0h,0b1h,090h,0d6h,0f5h	; 0c38
; sistema 13: / ¿Lo intentamos otra vez? (Si/No)
	defb 0f2h,0edh,0b3h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,092h,090h,08ch,0dfh	; 0c42
	defb 090h,08bh,08dh,09eh,0dfh,089h,09ah,085h,0c0h,0dfh,0d7h,0ach,096h,0d0h,0b1h,090h	; 0c52
	defb 0d6h,0f5h	; 0c62
; sistema 14: Adios...
	defb 0beh,09bh,096h,090h,08ch,0d1h,0d1h,0d1h,0f5h	; 0c64
; sistema 15: Vale. / 
	defb 0a9h,09eh,093h,09ah,0d1h,0f2h,0f5h	; 0c6d
; sistema 16: 
	defb 0f5h	; 0c74
; sistema 17: /
	defb 0d0h,0f5h	; 0c75
; sistema 18: ¿Estás seguro
	defb 0edh,0bah,08ch,08bh,0eah,08ch,0dfh,08ch,09ah,098h,08ah,08dh,090h,0f5h	; 0c77
; sistema 19: ¿No te parece que necesitas algo con que encender? / 
	defb 0edh,0b1h,090h,0dfh,08bh,09ah,0dfh,08fh,09eh,08dh,09ah,09ch,09ah,0dfh,08eh,08ah	; 0c85
	defb 09ah,0dfh,091h,09ah,09ch,09ah,08ch,096h,08bh,09eh,08ch,0dfh,09eh,093h,098h,090h	; 0c95
	defb 0dfh,09ch,090h,091h,0dfh,08eh,08ah,09ah,0dfh,09ah,091h,09ch,09ah,091h,09bh,09ah	; 0ca5
	defb 08dh,0c0h,0f2h,0f5h	; 0cb5
; sistema 20: ¡Hombre! Sólo con tus manos, ni hablar. / 
	defb 0eeh,0b7h,090h,092h,09dh,08dh,09ah,0deh,0dfh,0ach,0e7h,093h,090h,0dfh,09ch,090h	; 0cb9
	defb 091h,0dfh,08bh,08ah,08ch,0dfh,092h,09eh,091h,090h,08ch,0d3h,0dfh,091h,096h,0dfh	; 0cc9
	defb 097h,09eh,09dh,093h,09eh,08dh,0d1h,0f2h,0f5h	; 0cd9
; sistema 21: 
	defb 0f5h	; 0ce2
; sistema 22: 
	defb 0f5h	; 0ce3
; sistema 23: No lo llevas puesto. / 
	defb 0b1h,090h,0dfh,093h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,08fh,08ah,09ah	; 0ce4
	defb 08ch,08bh,090h,0d1h,0f2h,0f5h	; 0cf4
; sistema 24: No puedes. Llevas _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0d1h,0dfh,0b3h,093h,09ah,089h,09eh	; 0cfa
	defb 08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0d0a
; sistema 25: Ya tienes _. / 
	defb 0a6h,09eh,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0d10
; sistema 26: ¡No está a tu alcance! / 
	defb 0eeh,0b1h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,0dfh,08bh,08ah,0dfh,09eh,093h	; 0d1e
	defb 09ch,09eh,091h,09ch,09ah,0deh,0f2h,0f5h	; 0d2e
; sistema 27: Imposible llevar más trastos. / 
	defb 0b6h,092h,08fh,090h,08ch,096h,09dh,093h,09ah,0dfh,093h,093h,09ah,089h,09eh,08dh	; 0d36
	defb 0dfh,092h,0eah,08ch,0dfh,08bh,08dh,09eh,08ch,08bh,090h,08ch,0d1h,0f2h,0f5h	; 0d46
; sistema 28: Pero... ¡si no lo tienes! / 
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,0eeh,08ch,096h,0dfh,091h,090h,0dfh,093h	; 0d55
	defb 090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0deh,0f2h,0f5h	; 0d65
; sistema 29: Ya llevas _. / 
	defb 0a6h,09eh,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0d70
; sistema 30: S
	defb 0ach,0f5h	; 0d7e
; sistema 31: N
	defb 0b1h,0f5h	; 0d80
; sistema 32: más...
	defb 092h,0eah,08ch,0d1h,0d1h,0d1h,0f5h	; 0d82
; sistema 33: / > 
	defb 0f2h,0c1h,0dfh,0f5h	; 0d89
; sistema 34: En la Selva
	defb 0bah,091h,0dfh,093h,09eh,0dfh,0ach,09ah,093h,089h,09eh,0f5h	; 0d8d
; sistema 35: El tiempo pasa inexorablemente... / 
	defb 0bah,093h,0dfh,08bh,096h,09ah,092h,08fh,090h,0dfh,08fh,09eh,08ch,09eh,0dfh,096h	; 0d99
	defb 091h,09ah,087h,090h,08dh,09eh,09dh,093h,09ah,092h,09ah,091h,08bh,09ah,0d1h,0d1h	; 0da9
	defb 0d1h,0f2h,0f5h	; 0db9
; sistema 36: Coges _. / 
	defb 0bch,090h,098h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0dbc
; sistema 37: Te pones _. / 
	defb 0abh,09ah,0dfh,08fh,090h,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0dc6
; sistema 38: Te quitas _. / 
	defb 0abh,09ah,0dfh,08eh,08ah,096h,08bh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0dd3
; sistema 39: Dejas _. / 
	defb 0bbh,09ah,095h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0de1
; sistema 40: No puedes ponerte _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08fh,090h,091h,09ah,08dh,08bh	; 0deb
	defb 09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0dfb
; sistema 41: No puedes quitarte _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh	; 0e01
	defb 08bh,09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e11
; sistema 42: No puedes quitarte _, porque tienes las manos llenas. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh	; 0e18
	defb 08bh,09ah,0dfh,0a0h,0d3h,0dfh,08fh,090h,08dh,08eh,08ah,09ah,0dfh,08bh,096h,09ah	; 0e28
	defb 091h,09ah,08ch,0dfh,093h,09eh,08ch,0dfh,092h,09eh,091h,090h,08ch,0dfh,093h,093h	; 0e38
	defb 09ah,091h,09eh,08ch,0d1h,0f2h,0f5h	; 0e48
; sistema 43: @ pesa demasiado. / 
	defb 0bfh,0dfh,08fh,09ah,08ch,09eh,0dfh,09bh,09ah,092h,09eh,08ch,096h,09eh,09bh,090h	; 0e4f
	defb 0d1h,0f2h,0f5h	; 0e5f
; sistema 44: @ está en 
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 0e62
; sistema 45: / @ no está en 
	defb 0f2h,0bfh,0dfh,091h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 0e6d
; sistema 46: , 
	defb 0d3h,0dfh,0f5h	; 0e7c
; sistema 47: y 
	defb 0dfh,086h,0dfh,0f5h	; 0e7f
; sistema 48: . 
	defb 0d1h,0dfh,0f5h	; 0e83
; sistema 49: No tienes _. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e86
; sistema 50: @ no lo llevas. / 
	defb 0bfh,0dfh,091h,090h,0dfh,093h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0d1h,0f2h	; 0e94
	defb 0f5h	; 0ea4
; sistema 51: . / 
	defb 0d1h,0f2h,0f5h	; 0ea5
; sistema 52: No hay nada de eso en 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,09ah	; 0ea8
	defb 08ch,090h,0dfh,09ah,091h,0dfh,0f5h	; 0eb8
; sistema 53: aire. / 
	defb 09eh,096h,08dh,09ah,0d1h,0f2h,0f5h	; 0ebf
; sistema 54: C
	defb 0bch,0f5h	; 0ec6
; sistema 55: D
	defb 0bbh,0f5h	; 0ec8
; sistema 56: 
	defb 0f5h	; 0eca
; sistema 57: Error de entrada/salida. / 
	defb 0bah,08dh,08dh,090h,08dh,0dfh,09bh,09ah,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh	; 0ecb
	defb 0d0h,08ch,09eh,093h,096h,09bh,09eh,0d1h,0f2h,0f5h	; 0edb
; sistema 58: 
	defb 0f5h	; 0ee5
; sistema 59: Nombre erróneo. / 
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09ah,08dh,08dh,0e7h,091h,09ah,090h,0d1h,0f2h	; 0ee6
	defb 0f5h	; 0ef6
; sistema 60: Nombre del fichero:
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09bh,09ah,093h,0dfh,099h,096h,09ch,097h,09ah	; 0ef7
	defb 08dh,090h,0c5h,0f5h	; 0f07
; sistema 61: Prepara la cinta... / 
	defb 0afh,08dh,09ah,08fh,09eh,08dh,09eh,0dfh,093h,09eh,0dfh,09ch,096h,091h,08bh,09eh	; 0f0b
	defb 0d1h,0d1h,0d1h,0f2h,0f5h	; 0f1b
; sistema 62: ¿Cinta o Disco? (C/D)
	defb 0edh,0bch,096h,091h,08bh,09eh,0dfh,090h,0dfh,0bbh,096h,08ch,09ch,090h,0c0h,0dfh	; 0f20
	defb 0d7h,0bch,0d0h,0bbh,0d6h,0f5h	; 0f30
; sistema 63: 
	defb 0f5h	; 0f36
; sistema 64: 
	defb 0f5h	; 0f37
; sistema 65: .
	defb 0d1h,0f5h	; 0f38
; sistema 66: ¿Ya estás otra vez hablando sólo? Por favor... ¡Dirígete a alguien! / 
	defb 0edh,0a6h,09eh,0dfh,09ah,08ch,08bh,0eah,08ch,0dfh,090h,08bh,08dh,09eh,0dfh,089h	; 0f3a
	defb 09ah,085h,0dfh,097h,09eh,09dh,093h,09eh,091h,09bh,090h,0dfh,08ch,0e7h,093h,090h	; 0f4a
	defb 0c0h,0dfh,0afh,090h,08dh,0dfh,099h,09eh,089h,090h,08dh,0d1h,0d1h,0d1h,0dfh,0eeh	; 0f5a
	defb 0bbh,096h,08dh,0e8h,098h,09ah,08bh,09ah,0dfh,09eh,0dfh,09eh,093h,098h,08ah,096h	; 0f6a
	defb 09ah,091h,0deh,0f2h,0f5h	; 0f7a
; sistema 67: s
	defb 08ch,0f5h	; 0f7f
; sistema 68: ".
	defb 0ddh,0d1h,0f5h	; 0f81
; sistema 69: ". / 
	defb 0ddh,0d1h,0f2h,0f5h	; 0f84
; sistema 70: Pero... si no está. / 
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,08ch,096h,0dfh,091h,090h,0dfh,09ah,08ch	; 0f88
	defb 08bh,0eah,0d1h,0f2h,0f5h	; 0f98
; sistema 71: Bebes 
	defb 0bdh,09ah,09dh,09ah,08ch,0dfh,0f5h	; 0f9d
; sistema 72: Apagas _.
	defb 0beh,08fh,09eh,098h,09eh,08ch,0dfh,0a0h,0d1h,0f5h	; 0fa4
; sistema 73: Ya está cerrad
	defb 0a6h,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0f5h	; 0fae
; sistema 74: Te mira con extrañeza. / 
	defb 0abh,09ah,0dfh,092h,096h,08dh,09eh,0dfh,09ch,090h,091h,0dfh,09ah,087h,08bh,08dh	; 0fbd
	defb 09eh,0e5h,09ah,085h,09eh,0d1h,0f2h,0f5h	; 0fcd
; sistema 75: Está vací
	defb 0bah,08ch,08bh,0eah,0dfh,089h,09eh,09ch,0e8h,0f5h	; 0fd5
; sistema 76: Hay 
	defb 0b7h,09eh,086h,0dfh,0f5h	; 0fdf
; sistema 77: pesos mejicanos. / 
	defb 0dfh,08fh,09ah,08ch,090h,08ch,0dfh,092h,09ah,095h,096h,09ch,09eh,091h,090h,08ch	; 0fe4
	defb 0d1h,0f2h,0f5h	; 0ff4
; sistema 78: Está vací
	defb 0bah,08ch,08bh,0eah,0dfh,089h,09eh,09ch,0e8h,0f5h	; 0ff7
; sistema 79: Dentro hay 
	defb 0bbh,09ah,091h,08bh,08dh,090h,0dfh,097h,09eh,086h,0dfh,0f5h	; 1001
; sistema 80: 
	defb 0f5h	; 100d
; sistema 81: No tiene mecha, sólo sirve para encender otra cosa.
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,092h,09ah,09ch,097h,09eh,0d3h,0dfh	; 100e
	defb 08ch,0e7h,093h,090h,0dfh,08ch,096h,08dh,089h,09ah,0dfh,08fh,09eh,08dh,09eh,0dfh	; 101e
	defb 09ah,091h,09ch,09ah,091h,09bh,09ah,08dh,0dfh,090h,08bh,08dh,09eh,0dfh,09ch,090h	; 102e
	defb 08ch,09eh,0d1h,0f5h	; 103e
; sistema 82: 
	defb 0f5h	; 1042
; sistema 83: 
	defb 0f5h	; 1043
; sistema 84: Dejas caer todo. / 
	defb 0bbh,09ah,095h,09eh,08ch,0dfh,09ch,09eh,09ah,08dh,0dfh,08bh,090h,09bh,090h,0d1h	; 1044
	defb 0f2h,0f5h	; 1054
; sistema 85: 
	defb 0f5h	; 1056
; sistema 86: No puedes meter _ en
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,092h,09ah,08bh,09ah,08dh,0dfh	; 1057
	defb 0a0h,0dfh,09ah,091h,0f5h	; 1067
; sistema 87: _.
	defb 0dfh,0a0h,0d1h,0f5h	; 106c
; sistema 88: quemándote.
	defb 0dfh,08eh,08ah,09ah,092h,0eah,091h,09bh,090h,08bh,09ah,0d1h,0f5h	; 1070
; sistema 89: Usando _ como arma atacas a 
	defb 0aah,08ch,09eh,091h,09bh,090h,0dfh,0a0h,0dfh,09ch,090h,092h,090h,0dfh,09eh,08dh	; 107d
	defb 092h,09eh,0dfh,09eh,08bh,09eh,09ch,09eh,08ch,0dfh,09eh,0dfh,0f5h	; 108d
; sistema 90: n
	defb 091h,0f5h	; 109a
; sistema 91: Enciendes _.
	defb 0bah,091h,09ch,096h,09ah,091h,09bh,09ah,08ch,0dfh,0a0h,0d1h,0f5h	; 109c
; sistema 92: Con tanto meneo, de la botella se derrama un poco de _. / 
	defb 0bch,090h,091h,0dfh,08bh,09eh,091h,08bh,090h,0dfh,092h,09ah,091h,09ah,090h,0d3h	; 10a9
	defb 0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0dfh,08ch	; 10b9
	defb 09ah,0dfh,09bh,09ah,08dh,08dh,09eh,092h,09eh,0dfh,08ah,091h,0dfh,08fh,090h,09ch	; 10c9
	defb 090h,0dfh,09bh,09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 10d9
; sistema 93: Abres _.
	defb 0beh,09dh,08dh,09ah,08ch,0dfh,0a0h,0d1h,0f5h	; 10e2
; sistema 94: Pero se rompe.
	defb 0dfh,0afh,09ah,08dh,090h,0dfh,08ch,09ah,0dfh,08dh,090h,092h,08fh,09ah,0d1h,0f5h	; 10eb
; sistema 95: Cierras _. / 
	defb 0bch,096h,09ah,08dh,08dh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 10fb
; sistema 96: Lo intentas, pero está roto. / 
	defb 0b3h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08ch,0d3h,0dfh,08fh,09ah,08dh	; 1107
	defb 090h,0dfh,09ah,08ch,08bh,0eah,0dfh,08dh,090h,08bh,090h,0d1h,0f2h,0f5h	; 1117
; sistema 97: @ se cae. 
	defb 0dfh,0bfh,0dfh,08ch,09ah,0dfh,09ch,09eh,09ah,0d1h,0dfh,0f5h	; 1125
; sistema 98: Está cerrad
	defb 0bah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0f5h	; 1131
; sistema 99: 
	defb 0f5h	; 113d
; sistema 100: _.
	defb 0a0h,0d1h,0f5h	; 113e
; sistema 101: _. / 
	defb 0a0h,0d1h,0f2h,0f5h	; 1141
; sistema 102: a
	defb 09eh,0f5h	; 1145
; sistema 103: o
	defb 090h,0f5h	; 1147
; sistema 104: @ está cerrad
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0f5h	; 1149
; sistema 105: @ no contiene liquido.
	defb 0bfh,0dfh,091h,090h,0dfh,09ch,090h,091h,08bh,096h,09ah,091h,09ah,0dfh,093h,096h	; 1157
	defb 08eh,08ah,096h,09bh,090h,0d1h,0f5h	; 1167
; sistema 106: Es evidente que necesitas un tapón. / 
	defb 0bah,08ch,0dfh,09ah,089h,096h,09bh,09ah,091h,08bh,09ah,0dfh,08eh,08ah,09ah,0dfh	; 116e
	defb 091h,09ah,09ch,09ah,08ch,096h,08bh,09eh,08ch,0dfh,08ah,091h,0dfh,08bh,09eh,08fh	; 117e
	defb 0e7h,091h,0d1h,0f2h,0f5h	; 118e
; sistema 107: Te empiezas a sentir francamente mal. Taquicardia, sudoración profusa y espasmos. Un claro síndrome de envenenamiento. Sientes como,
; dulcemente, la vida te abandona, buscando mejores recipientes. / 
	defb 0abh,09ah,0dfh,09ah,092h,08fh,096h,09ah,085h,09eh,08ch,0dfh,09eh,0dfh,08ch,09ah	; 1193
	defb 091h,08bh,096h,08dh,0dfh,099h,08dh,09eh,091h,09ch,09eh,092h,09ah,091h,08bh,09ah	; 11a3
	defb 0dfh,092h,09eh,093h,0d1h,0dfh,0abh,09eh,08eh,08ah,096h,09ch,09eh,08dh,09bh,096h	; 11b3
	defb 09eh,0d3h,0dfh,08ch,08ah,09bh,090h,08dh,09eh,09ch,096h,0e7h,091h,0dfh,08fh,08dh	; 11c3
	defb 090h,099h,08ah,08ch,09eh,0dfh,086h,0dfh,09ah,08ch,08fh,09eh,08ch,092h,090h,08ch	; 11d3
	defb 0d1h,0dfh,0aah,091h,0dfh,09ch,093h,09eh,08dh,090h,0dfh,08ch,0e8h,091h,09bh,08dh	; 11e3
	defb 090h,092h,09ah,0dfh,09bh,09ah,0dfh,09ah,091h,089h,09ah,091h,09ah,091h,09eh,092h	; 11f3
	defb 096h,09ah,091h,08bh,090h,0d1h,0dfh,0ach,096h,09ah,091h,08bh,09ah,08ch,0dfh,09ch	; 1203
	defb 090h,092h,090h,0d3h,0dfh,09bh,08ah,093h,09ch,09ah,092h,09ah,091h,08bh,09ah,0d3h	; 1213
	defb 0dfh,093h,09eh,0dfh,089h,096h,09bh,09eh,0dfh,08bh,09ah,0dfh,09eh,09dh,09eh,091h	; 1223
	defb 09bh,090h,091h,09eh,0d3h,0dfh,09dh,08ah,08ch,09ch,09eh,091h,09bh,090h,0dfh,092h	; 1233
	defb 09ah,095h,090h,08dh,09ah,08ch,0dfh,08dh,09ah,09ch,096h,08fh,096h,09ah,091h,08bh	; 1243
	defb 09ah,08ch,0d1h,0f2h,0f5h	; 1253
; sistema 108: Te mira con enfado. / 
	defb 0abh,09ah,0dfh,092h,096h,08dh,09eh,0dfh,09ch,090h,091h,0dfh,09ah,091h,099h,09eh	; 1258
	defb 09bh,090h,0d1h,0f2h,0f5h	; 1268
; sistema 109: dice: "
	defb 0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 126d
; sistema 110: Hola cariño...
	defb 0b7h,090h,093h,09eh,0dfh,09ch,09eh,08dh,096h,0e5h,090h,0d1h,0d1h,0d1h,0f5h	; 1276
; sistema 111: Gracias, pero no necesito _
	defb 0b8h,08dh,09eh,09ch,096h,09eh,08ch,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,091h,090h	; 1285
	defb 0dfh,091h,09ah,09ch,09ah,08ch,096h,08bh,090h,0dfh,0a0h,0f5h	; 1295
; sistema 112: Eres la única persona decente que he conocido. La verdad es que estoy empezando a quererte. Te acompañaré siempre en tus aventuras
	defb 0bah,08dh,09ah,08ch,0dfh,093h,09eh,0dfh,0e6h,091h,096h,09ch,09eh,0dfh,08fh,09ah	; 12a1
	defb 08dh,08ch,090h,091h,09eh,0dfh,09bh,09ah,09ch,09ah,091h,08bh,09ah,0dfh,08eh,08ah	; 12b1
	defb 09ah,0dfh,097h,09ah,0dfh,09ch,090h,091h,090h,09ch,096h,09bh,090h,0d1h,0dfh,0b3h	; 12c1
	defb 09eh,0dfh,089h,09ah,08dh,09bh,09eh,09bh,0dfh,09ah,08ch,0dfh,08eh,08ah,09ah,0dfh	; 12d1
	defb 09ah,08ch,08bh,090h,086h,0dfh,09ah,092h,08fh,09ah,085h,09eh,091h,09bh,090h,0dfh	; 12e1
	defb 09eh,0dfh,08eh,08ah,09ah,08dh,09ah,08dh,08bh,09ah,0d1h,0dfh,0abh,09ah,0dfh,09eh	; 12f1
	defb 09ch,090h,092h,08fh,09eh,0e5h,09eh,08dh,0e9h,0dfh,08ch,096h,09ah,092h,08fh,08dh	; 1301
	defb 09ah,0dfh,09ah,091h,0dfh,08bh,08ah,08ch,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh	; 1311
	defb 09eh,08ch,0f5h	; 1321
; sistema 113: se vá al 
	defb 0dfh,08ch,09ah,0dfh,089h,0eah,0dfh,09eh,093h,0dfh,0f5h	; 1324
; sistema 114: Te dice: "
	defb 0abh,09ah,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 132f
; sistema 115: 
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 133a
	defb 0dfh,0dfh,0dfh,0dfh,0f5h	; 134a
; sistema 116: Pues mira por donde, no caben, son de otro calibre. / 
	defb 0afh,08ah,09ah,08ch,0dfh,092h,096h,08dh,09eh,0dfh,08fh,090h,08dh,0dfh,09bh,090h	; 134f
	defb 091h,09bh,09ah,0d3h,0dfh,091h,090h,0dfh,09ch,09eh,09dh,09ah,091h,0d3h,0dfh,08ch	; 135f
	defb 090h,091h,0dfh,09bh,09ah,0dfh,090h,08bh,08dh,090h,0dfh,09ch,09eh,093h,096h,09dh	; 136f
	defb 08dh,09ah,0d1h,0f2h,0f5h	; 137f
; sistema 117: Vale, pero por favor, no tardes
	defb 0a9h,09eh,093h,09ah,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,08fh,090h,08dh,0dfh,099h	; 1384
	defb 09eh,089h,090h,08dh,0d3h,0dfh,091h,090h,0dfh,08bh,09eh,08dh,09bh,09ah,08ch,0f5h	; 1394
; sistema 118: Con un suave "puff" _ se apaga. / 
	defb 0bch,090h,091h,0dfh,08ah,091h,0dfh,08ch,08ah,09eh,089h,09ah,0dfh,0ddh,08fh,08ah	; 13a4
	defb 099h,099h,0ddh,0dfh,0a0h,0dfh,08ch,09ah,0dfh,09eh,08fh,09eh,098h,09eh,0d1h,0f2h	; 13b4
	defb 0f5h	; 13c4
; sistema 119: Ya está abiert
	defb 0a6h,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,09dh,096h,09ah,08dh,08bh,0f5h	; 13c5
; sistema 120: Hola
	defb 0b7h,090h,093h,09eh,0f5h	; 13d4
; sistema 121: Le das un beso a 
	defb 0b3h,09ah,0dfh,09bh,09eh,08ch,0dfh,08ah,091h,0dfh,09dh,09ah,08ch,090h,0dfh,09eh	; 13d9
	defb 0dfh,0f5h	; 13e9
; sistema 122: La mujer
	defb 0b3h,09eh,0dfh,092h,08ah,095h,09ah,08dh,0f5h	; 13eb
; sistema 123: Zyanya
	defb 0a5h,086h,09eh,091h,086h,09eh,0f5h	; 13f4
; sistema 124: Me llamo 
	defb 0b2h,09ah,0dfh,093h,093h,09eh,092h,090h,0dfh,0f5h	; 13fb
; sistema 125: Está abiert
	defb 0bah,08ch,08bh,0eah,0dfh,09eh,09dh,096h,09ah,08dh,08bh,0f5h	; 1405
; sistema 126: Necesitas la llave. / 
	defb 0b1h,09ah,09ch,09ah,08ch,096h,08bh,09eh,08ch,0dfh,093h,09eh,0dfh,093h,093h,09eh	; 1411
	defb 089h,09ah,0d1h,0f2h,0f5h	; 1421
; sistema 127: No te entiende. / 
	defb 0b1h,090h,0dfh,08bh,09ah,0dfh,09ah,091h,08bh,096h,09ah,091h,09bh,09ah,0d1h,0f2h	; 1426
	defb 0f5h	; 1436
; sistema 128: Con picardía, sonríes a 
	defb 0bch,090h,091h,0dfh,08fh,096h,09ch,09eh,08dh,09bh,0e8h,09eh,0d3h,0dfh,08ch,090h	; 1437
	defb 091h,08dh,0e8h,09ah,08ch,0dfh,09eh,0dfh,0f5h	; 1447
; sistema 129: llega. 
	defb 0dfh,093h,093h,09ah,098h,09eh,0d1h,0dfh,0f5h	; 1450
; sistema 130: Te zampas _. / 
	defb 0abh,09ah,0dfh,085h,09eh,092h,08fh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 1459
; sistema 131: ¡Iaahg! Vaya porquería de sabor. / 
	defb 0eeh,0b6h,09eh,09eh,097h,098h,0deh,0dfh,0a9h,09eh,086h,09eh,0dfh,08fh,090h,08dh	; 1467
	defb 08eh,08ah,09ah,08dh,0e8h,09eh,0dfh,09bh,09ah,0dfh,08ch,09eh,09dh,090h,08dh,0d1h	; 1477
	defb 0f2h,0f5h	; 1487
; sistema 132: Confía en mi, es mejor que no lo sepas
	defb 0bch,090h,091h,099h,0e8h,09eh,0dfh,09ah,091h,0dfh,092h,096h,0d3h,0dfh,09ah,08ch	; 1489
	defb 0dfh,092h,09ah,095h,090h,08dh,0dfh,08eh,08ah,09ah,0dfh,091h,090h,0dfh,093h,090h	; 1499
	defb 0dfh,08ch,09ah,08fh,09eh,08ch,0f5h	; 14a9
; sistema 133: @ cae y se quiebra, el petróleo del depósito se enciende violentamente. Mal asunto.
	defb 0bfh,0dfh,09ch,09eh,09ah,0dfh,086h,0dfh,08ch,09ah,0dfh,08eh,08ah,096h,09ah,09dh	; 14b0
	defb 08dh,09eh,0d3h,0dfh,09ah,093h,0dfh,08fh,09ah,08bh,08dh,0e7h,093h,09ah,090h,0dfh	; 14c0
	defb 09bh,09ah,093h,0dfh,09bh,09ah,08fh,0e7h,08ch,096h,08bh,090h,0dfh,08ch,09ah,0dfh	; 14d0
	defb 09ah,091h,09ch,096h,09ah,091h,09bh,09ah,0dfh,089h,096h,090h,093h,09ah,091h,08bh	; 14e0
	defb 09eh,092h,09ah,091h,08bh,09ah,0d1h,0dfh,0b2h,09eh,093h,0dfh,09eh,08ch,08ah,091h	; 14f0
	defb 08bh,090h,0d1h,0f5h	; 1500
; sistema 134: La selva es muy grande. / 
	defb 0b3h,09eh,0dfh,08ch,09ah,093h,089h,09eh,0dfh,09ah,08ch,0dfh,092h,08ah,086h,0dfh	; 1504
	defb 098h,08dh,09eh,091h,09bh,09ah,0d1h,0f2h,0f5h	; 1514
; sistema 135: De nada
	defb 0bbh,09ah,0dfh,091h,09eh,09bh,09eh,0f5h	; 151d
; sistema 136: Guiñas a 
	defb 0b8h,08ah,096h,0e5h,09eh,08ch,0dfh,09eh,0dfh,0f5h	; 1525
; sistema 137: la
	defb 093h,09eh,0f5h	; 152f
; sistema 138: el
	defb 09ah,093h,0f5h	; 1532
; sistema 139: las
	defb 093h,09eh,08ch,0f5h	; 1535
; sistema 140: los
	defb 093h,090h,08ch,0f5h	; 1539
; sistema 141: La
	defb 0b3h,09eh,0f5h	; 153d
; sistema 142: El
	defb 0bah,093h,0f5h	; 1540
; sistema 143: Las
	defb 0b3h,09eh,08ch,0f5h	; 1543
; sistema 144: Los
	defb 0b3h,090h,08ch,0f5h	; 1547
; sistema 145: @ ya tiene 
	defb 0bfh,0dfh,086h,09eh,0dfh,08bh,096h,09ah,091h,09ah,0dfh,0f5h	; 154b
; sistema 146: @ ya está llen
	defb 0bfh,0dfh,086h,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,093h,093h,09ah,091h,0f5h	; 1557
; sistema 147: Llenas _ desde 
	defb 0b3h,093h,09ah,091h,09eh,08ch,0dfh,0a0h,0dfh,09bh,09ah,08ch,09bh,09ah,0dfh,0f5h	; 1566
; sistema 148: Vacias _ en 
	defb 0a9h,09eh,09ch,096h,09eh,08ch,0dfh,0a0h,0dfh,09ah,091h,0dfh,0f5h	; 1576
; sistema 149: Pero _ esta vací
	defb 0afh,09ah,08dh,090h,0dfh,0a0h,0dfh,09ah,08ch,08bh,09eh,0dfh,089h,09eh,09ch,0e8h	; 1583
	defb 0f5h	; 1593
; sistema 150: No puedes llenar _ con 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,093h,093h,09ah,091h,09eh,08dh	; 1594
	defb 0dfh,0a0h,0dfh,09ch,090h,091h,0dfh,0f5h	; 15a4
; sistema 151: él
	defb 0e9h,093h,0f5h	; 15ac
; sistema 152: ella
	defb 09ah,093h,093h,09eh,0f5h	; 15af
; sistema 153: mism
	defb 0dfh,092h,096h,08ch,092h,0f5h	; 15b4
; sistema 154: ¿Con qué?
	defb 0edh,0bch,090h,091h,0dfh,08eh,08ah,0e9h,0c0h,0f5h	; 15ba
; sistema 155: el suelo.
	defb 09ah,093h,0dfh,08ch,08ah,09ah,093h,090h,0d1h,0f5h	; 15c4
; sistema 156: No hay ninguna salida
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,08ah,091h,09eh,0dfh,08ch	; 15ce
	defb 09eh,093h,096h,09bh,09eh,0f5h	; 15de
; sistema 157: Las salidas posibles son 
	defb 0b3h,09eh,08ch,0dfh,08ch,09eh,093h,096h,09bh,09eh,08ch,0dfh,08fh,090h,08ch,096h	; 15e4
	defb 09dh,093h,09ah,08ch,0dfh,08ch,090h,091h,0dfh,0f5h	; 15f4
; sistema 158: . / 
	defb 0d1h,0f2h,0f5h	; 15fe
; sistema 159: , 
	defb 0d3h,0dfh,0f5h	; 1601
; sistema 160: y 
	defb 0dfh,086h,0dfh,0f5h	; 1604
; sistema 161: La única salida es 
	defb 0b3h,09eh,0dfh,0e6h,091h,096h,09ch,09eh,0dfh,08ch,09eh,093h,096h,09bh,09eh,0dfh	; 1608
	defb 09ah,08ch,0dfh,0f5h	; 1618
; sistema 162: Norte
	defb 0b1h,090h,08dh,08bh,09ah,0f5h	; 161c
; sistema 163: Sur
	defb 0ach,08ah,08dh,0f5h	; 1622
; sistema 164: Este
	defb 0bah,08ch,08bh,09ah,0f5h	; 1626
; sistema 165: Oeste
	defb 0b0h,09ah,08ch,08bh,09ah,0f5h	; 162b
; sistema 166: Noreste
	defb 0b1h,090h,08dh,09ah,08ch,08bh,09ah,0f5h	; 1631
; sistema 167: Noroeste
	defb 0b1h,090h,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 1639
; sistema 168: Sureste
	defb 0ach,08ah,08dh,09ah,08ch,08bh,09ah,0f5h	; 1642
; sistema 169: Suroeste
	defb 0ach,08ah,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 164a
; sistema 170: Subir
	defb 0ach,08ah,09dh,096h,08dh,0f5h	; 1653
; sistema 171: Bajar
	defb 0bdh,09eh,095h,09eh,08dh,0f5h	; 1659
; sistema 172: Entrar
	defb 0bah,091h,08bh,08dh,09eh,08dh,0f5h	; 165f
; sistema 173: Salir
	defb 0ach,09eh,093h,096h,08dh,0f5h	; 1666
; sistema 174: Aquí está 
	defb 0beh,08eh,08ah,0e8h,0dfh,09ah,08ch,08bh,0eah,0dfh,0f5h	; 166c
; sistema 175: Aquí están 
	defb 0beh,08eh,08ah,0e8h,0dfh,09ah,08ch,08bh,0eah,091h,0dfh,0f5h	; 1677
; sistema 176: . 
	defb 0d1h,0dfh,0f5h	; 1683
; sistema 177: , 
	defb 0d3h,0dfh,0f5h	; 1686
; sistema 178: y 
	defb 0dfh,086h,0dfh,0f5h	; 1689
; sistema 179: 
	defb 0f5h	; 168d
; sistema 180: 
	defb 0f5h	; 168e
; sistema 181: el tabernero
	defb 09ah,093h,0dfh,08bh,09eh,09dh,09ah,08dh,091h,09ah,08dh,090h,0f5h	; 168f
; sistema 182: la mujer
	defb 093h,09eh,0dfh,092h,08ah,095h,09ah,08dh,0f5h	; 169c
; sistema 183: el borracho
	defb 09ah,093h,0dfh,09dh,090h,08dh,08dh,09eh,09ch,097h,090h,0f5h	; 16a5
; sistema 184: el cura
	defb 09ah,093h,0dfh,09ch,08ah,08dh,09eh,0f5h	; 16b1
; sistema 185: el maestro
	defb 09ah,093h,0dfh,092h,09eh,09ah,08ch,08bh,08dh,090h,0f5h	; 16b9
; sistema 186: 
	defb 0f5h	; 16c4
; sistema 187: el vendedor
	defb 09ah,093h,0dfh,089h,09ah,091h,09bh,09ah,09bh,090h,08dh,0f5h	; 16c5
; sistema 188: 
	defb 0f5h	; 16d1
; sistema 189: 
	defb 0f5h	; 16d2
; sistema 190: 
	defb 0f5h	; 16d3
; sistema 191: 
	defb 0f5h	; 16d4
; sistema 192: Hablas con 
	defb 0b7h,09eh,09dh,093h,09eh,08ch,0dfh,09ch,090h,091h,0dfh,0f5h	; 16d5
; sistema 193: 
	defb 0f5h	; 16e1
; sistema 194: 
	defb 0f5h	; 16e2
; sistema 195: Es un malencarado personaje que dirige su taberna con gran severidad
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,092h,09eh,093h,09ah,091h,09ch,09eh,08dh,09eh,09bh	; 16e3
	defb 090h,0dfh,08fh,09ah,08dh,08ch,090h,091h,09eh,095h,09ah,0dfh,08eh,08ah,09ah,0dfh	; 16f3
	defb 09bh,096h,08dh,096h,098h,09ah,0dfh,08ch,08ah,0dfh,08bh,09eh,09dh,09ah,08dh,091h	; 1703
	defb 09eh,0dfh,09ch,090h,091h,0dfh,098h,08dh,09eh,091h,0dfh,08ch,09ah,089h,09ah,08dh	; 1713
	defb 096h,09bh,09eh,09bh,0f5h	; 1723
; sistema 196: Es una tímida joven de suaves y bellos rasgos indios. En su dulce mirada hay una gran tristeza
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,08bh,0e8h,092h,096h,09bh,09eh,0dfh,095h,090h	; 1728
	defb 089h,09ah,091h,0dfh,09bh,09ah,0dfh,08ch,08ah,09eh,089h,09ah,08ch,0dfh,086h,0dfh	; 1738
	defb 09dh,09ah,093h,093h,090h,08ch,0dfh,08dh,09eh,08ch,098h,090h,08ch,0dfh,096h,091h	; 1748
	defb 09bh,096h,090h,08ch,0d1h,0dfh,0bah,091h,0dfh,08ch,08ah,0dfh,09bh,08ah,093h,09ch	; 1758
	defb 09ah,0dfh,092h,096h,08dh,09eh,09bh,09eh,0dfh,097h,09eh,086h,0dfh,08ah,091h,09eh	; 1768
	defb 0dfh,098h,08dh,09eh,091h,0dfh,08bh,08dh,096h,08ch,08bh,09ah,085h,09eh,0f5h	; 1778
; sistema 197: Es el típico y siempre alegre borrachín de tabernas, despreocupado y pesado pero, en el fondo, un pobre diablo
	defb 0bah,08ch,0dfh,09ah,093h,0dfh,08bh,0e8h,08fh,096h,09ch,090h,0dfh,086h,0dfh,08ch	; 1787
	defb 096h,09ah,092h,08fh,08dh,09ah,0dfh,09eh,093h,09ah,098h,08dh,09ah,0dfh,09dh,090h	; 1797
	defb 08dh,08dh,09eh,09ch,097h,0e8h,091h,0dfh,09bh,09ah,0dfh,08bh,09eh,09dh,09ah,08dh	; 17a7
	defb 091h,09eh,08ch,0d3h,0dfh,09bh,09ah,08ch,08fh,08dh,09ah,090h,09ch,08ah,08fh,09eh	; 17b7
	defb 09bh,090h,0dfh,086h,0dfh,08fh,09ah,08ch,09eh,09bh,090h,0dfh,08fh,09ah,08dh,090h	; 17c7
	defb 0d3h,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,099h,090h,091h,09bh,090h,0d3h,0dfh,08ah	; 17d7
	defb 091h,0dfh,08fh,090h,09dh,08dh,09ah,0dfh,09bh,096h,09eh,09dh,093h,090h,0f5h	; 17e7
; sistema 198: Es un reseco cura rural, de raída sotana y escasos medios, pero que sabe tomar la vida con filosofía
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08dh,09ah,08ch,09ah,09ch,090h,0dfh,09ch,08ah,08dh	; 17f6
	defb 09eh,0dfh,08dh,08ah,08dh,09eh,093h,0d3h,0dfh,09bh,09ah,0dfh,08dh,09eh,0e8h,09bh	; 1806
	defb 09eh,0dfh,08ch,090h,08bh,09eh,091h,09eh,0dfh,086h,0dfh,09ah,08ch,09ch,09eh,08ch	; 1816
	defb 090h,08ch,0dfh,092h,09ah,09bh,096h,090h,08ch,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh	; 1826
	defb 08eh,08ah,09ah,0dfh,08ch,09eh,09dh,09ah,0dfh,08bh,090h,092h,09eh,08dh,0dfh,093h	; 1836
	defb 09eh,0dfh,089h,096h,09bh,09eh,0dfh,09ch,090h,091h,0dfh,099h,096h,093h,090h,08ch	; 1846
	defb 090h,099h,0e8h,09eh,0f5h	; 1856
; sistema 199: Es el típico frustrado que intenta darse importancia y pomposidad para olvidar lo que no ha llegado a ser
	defb 0bah,08ch,0dfh,09ah,093h,0dfh,08bh,0e8h,08fh,096h,09ch,090h,0dfh,099h,08dh,08ah	; 185b
	defb 08ch,08bh,08dh,09eh,09bh,090h,0dfh,08eh,08ah,09ah,0dfh,096h,091h,08bh,09ah,091h	; 186b
	defb 08bh,09eh,0dfh,09bh,09eh,08dh,08ch,09ah,0dfh,096h,092h,08fh,090h,08dh,08bh,09eh	; 187b
	defb 091h,09ch,096h,09eh,0dfh,086h,0dfh,08fh,090h,092h,08fh,090h,08ch,096h,09bh,09eh	; 188b
	defb 09bh,0dfh,08fh,09eh,08dh,09eh,0dfh,090h,093h,089h,096h,09bh,09eh,08dh,0dfh,093h	; 189b
	defb 090h,0dfh,08eh,08ah,09ah,0dfh,091h,090h,0dfh,097h,09eh,0dfh,093h,093h,09ah,098h	; 18ab
	defb 09eh,09bh,090h,0dfh,09eh,0dfh,08ch,09ah,08dh,0f5h	; 18bb
; sistema 200: 
	defb 0f5h	; 18c5
; sistema 201: Es un malicioso indígena, mal vestido y mal calzado, pero con una nativa intuición para la vagancia
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,092h,09eh,093h,096h,09ch,096h,090h,08ch,090h,0dfh	; 18c6
	defb 096h,091h,09bh,0e8h,098h,09ah,091h,09eh,0d3h,0dfh,092h,09eh,093h,0dfh,089h,09ah	; 18d6
	defb 08ch,08bh,096h,09bh,090h,0dfh,086h,0dfh,092h,09eh,093h,0dfh,09ch,09eh,093h,085h	; 18e6
	defb 09eh,09bh,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,09ch,090h,091h,0dfh,08ah,091h	; 18f6
	defb 09eh,0dfh,091h,09eh,08bh,096h,089h,09eh,0dfh,096h,091h,08bh,08ah,096h,09ch,096h	; 1906
	defb 0e7h,091h,0dfh,08fh,09eh,08dh,09eh,0dfh,093h,09eh,0dfh,089h,09eh,098h,09eh,091h	; 1916
	defb 09ch,096h,09eh,0f5h	; 1926
; sistema 202: 
	defb 0f5h	; 192a
; sistema 203: 
	defb 0f5h	; 192b
; sistema 204: 
	defb 0f5h	; 192c
; sistema 205: 
	defb 0f5h	; 192d
; sistema 206: Es una lámpara de petróleo con un depósito debajo. Está encendido.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,093h,0eah,092h,08fh,09eh,08dh,09eh,0dfh,09bh	; 192e
	defb 09ah,0dfh,08fh,09ah,08bh,08dh,0e7h,093h,09ah,090h,0dfh,09ch,090h,091h,0dfh,08ah	; 193e
	defb 091h,0dfh,09bh,09ah,08fh,0e7h,08ch,096h,08bh,090h,0dfh,09bh,09ah,09dh,09eh,095h	; 194e
	defb 090h,0d1h,0dfh,0bah,08ch,08bh,0eah,0dfh,09ah,091h,09ch,09ah,091h,09bh,096h,09bh	; 195e
	defb 090h,0d1h,0f5h	; 196e
; sistema 207: Es un pequeño sobre de papel bastante fino.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08fh,09ah,08eh,08ah,09ah,0e5h,090h,0dfh,08ch,090h	; 1971
	defb 09dh,08dh,09ah,0dfh,09bh,09ah,0dfh,08fh,09eh,08fh,09ah,093h,0dfh,09dh,09eh,08ch	; 1981
	defb 08bh,09eh,091h,08bh,09ah,0dfh,099h,096h,091h,090h,0d1h,0f5h	; 1991
; sistema 208: 
	defb 0f5h	; 199d
; sistema 209: Está hecho de madera y muy desajustado.
	defb 0bah,08ch,08bh,0eah,0dfh,097h,09ah,09ch,097h,090h,0dfh,09bh,09ah,0dfh,092h,09eh	; 199e
	defb 09bh,09ah,08dh,09eh,0dfh,086h,0dfh,092h,08ah,086h,0dfh,09bh,09ah,08ch,09eh,095h	; 19ae
	defb 08ah,08ch,08bh,09eh,09bh,090h,0d1h,0f5h	; 19be
; sistema 210: Es una lámpara de petróleo con un depósito debajo. Está apagado.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,093h,0eah,092h,08fh,09eh,08dh,09eh,0dfh,09bh	; 19c6
	defb 09ah,0dfh,08fh,09ah,08bh,08dh,0e7h,093h,09ah,090h,0dfh,09ch,090h,091h,0dfh,08ah	; 19d6
	defb 091h,0dfh,09bh,09ah,08fh,0e7h,08ch,096h,08bh,090h,0dfh,09bh,09ah,09dh,09eh,095h	; 19e6
	defb 090h,0d1h,0dfh,0bah,08ch,08bh,0eah,0dfh,09eh,08fh,09eh,098h,09eh,09bh,090h,0d1h	; 19f6
	defb 0f5h	; 1a06
; sistema 211: Es una botella de vidrio.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0dfh,09bh	; 1a07
	defb 09ah,0dfh,089h,096h,09bh,08dh,096h,090h,0d1h,0f5h	; 1a17
; sistema 212: Es una vasija ancha y redonda con largo cuello.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,089h,09eh,08ch,096h,095h,09eh,0dfh,09eh,091h	; 1a21
	defb 09ch,097h,09eh,0dfh,086h,0dfh,08dh,09ah,09bh,090h,091h,09bh,09eh,0dfh,09ch,090h	; 1a31
	defb 091h,0dfh,093h,09eh,08dh,098h,090h,0dfh,09ch,08ah,09ah,093h,093h,090h,0d1h,0f5h	; 1a41
; sistema 213: Es un barato vaso de tosco vidrio.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09dh,09eh,08dh,09eh,08bh,090h,0dfh,089h,09eh,08ch	; 1a51
	defb 090h,0dfh,09bh,09ah,0dfh,08bh,090h,08ch,09ch,090h,0dfh,089h,096h,09bh,08dh,096h	; 1a61
	defb 090h,0d1h,0f5h	; 1a71
; sistema 214: Una descolorida y raída manta.
	defb 0aah,091h,09eh,0dfh,09bh,09ah,08ch,09ch,090h,093h,090h,08dh,096h,09bh,09eh,0dfh	; 1a74
	defb 086h,0dfh,08dh,09eh,0e8h,09bh,09eh,0dfh,092h,09eh,091h,08bh,09eh,0d1h,0f5h	; 1a84
; sistema 215: Es un enorme y afilado cuchillo tropical.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09ah,091h,090h,08dh,092h,09ah,0dfh,086h,0dfh,09eh	; 1a93
	defb 099h,096h,093h,09eh,09bh,090h,0dfh,09ch,08ah,09ch,097h,096h,093h,093h,090h,0dfh	; 1aa3
	defb 08bh,08dh,090h,08fh,096h,09ch,09eh,093h,0d1h,0f5h	; 1ab3
; sistema 216: Aunque está bastante enmohecido, aún puede servir.
	defb 0beh,08ah,091h,08eh,08ah,09ah,0dfh,09ah,08ch,08bh,0eah,0dfh,09dh,09eh,08ch,08bh	; 1abd
	defb 09eh,091h,08bh,09ah,0dfh,09ah,091h,092h,090h,097h,09ah,09ch,096h,09bh,090h,0d3h	; 1acd
	defb 0dfh,09eh,0e6h,091h,0dfh,08fh,08ah,09ah,09bh,09ah,0dfh,08ch,09ah,08dh,089h,096h	; 1add
	defb 08dh,0d1h,0f5h	; 1aed
; sistema 217: Son los típicos pantalones cortos y marrones que llevan todos los aventureros en la selva.
	defb 0ach,090h,091h,0dfh,093h,090h,08ch,0dfh,08bh,0e8h,08fh,096h,09ch,090h,08ch,0dfh	; 1af0
	defb 08fh,09eh,091h,08bh,09eh,093h,090h,091h,09ah,08ch,0dfh,09ch,090h,08dh,08bh,090h	; 1b00
	defb 08ch,0dfh,086h,0dfh,092h,09eh,08dh,08dh,090h,091h,09ah,08ch,0dfh,08eh,08ah,09ah	; 1b10
	defb 0dfh,093h,093h,09ah,089h,09eh,091h,0dfh,08bh,090h,09bh,090h,08ch,0dfh,093h,090h	; 1b20
	defb 08ch,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09ah,08dh,090h,08ch,0dfh,09ah,091h	; 1b30
	defb 0dfh,093h,09eh,0dfh,08ch,09ah,093h,089h,09eh,0d1h,0f5h	; 1b40
; sistema 218: Sabroso fruto tropical muy graso, parecido a una pera grande.
	defb 0ach,09eh,09dh,08dh,090h,08ch,090h,0dfh,099h,08dh,08ah,08bh,090h,0dfh,08bh,08dh	; 1b4b
	defb 090h,08fh,096h,09ch,09eh,093h,0dfh,092h,08ah,086h,0dfh,098h,08dh,09eh,08ch,090h	; 1b5b
	defb 0d3h,0dfh,08fh,09eh,08dh,09ah,09ch,096h,09bh,090h,0dfh,09eh,0dfh,08ah,091h,09eh	; 1b6b
	defb 0dfh,08fh,09ah,08dh,09eh,0dfh,098h,08dh,09eh,091h,09bh,09ah,0d1h,0f5h	; 1b7b
; sistema 219: Fruta tropical comestible, de color canela y muy dulce.
	defb 0b9h,08dh,08ah,08bh,09eh,0dfh,08bh,08dh,090h,08fh,096h,09ch,09eh,093h,0dfh,09ch	; 1b89
	defb 090h,092h,09ah,08ch,08bh,096h,09dh,093h,09ah,0d3h,0dfh,09bh,09ah,0dfh,09ch,090h	; 1b99
	defb 093h,090h,08dh,0dfh,09ch,09eh,091h,09ah,093h,09eh,0dfh,086h,0dfh,092h,08ah,086h	; 1ba9
	defb 0dfh,09bh,08ah,093h,09ch,09ah,0d1h,0f5h	; 1bb9
; sistema 220: Es un proyectil de plomo.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08fh,08dh,090h,086h,09ah,09ch,08bh,096h,093h,0dfh	; 1bc1
	defb 09bh,09ah,0dfh,08fh,093h,090h,092h,090h,0d1h,0f5h	; 1bd1
; sistema 221: Es un bonito vestido de fino algodón.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09dh,090h,091h,096h,08bh,090h,0dfh,089h,09ah,08ch	; 1bdb
	defb 08bh,096h,09bh,090h,0dfh,09bh,09ah,0dfh,099h,096h,091h,090h,0dfh,09eh,093h,098h	; 1beb
	defb 090h,09bh,0e7h,091h,0d1h,0f5h	; 1bfb
; sistema 222: Tiene piedra, pero no mecha. Sólo produce chispas.
	defb 0abh,096h,09ah,091h,09ah,0dfh,08fh,096h,09ah,09bh,08dh,09eh,0d3h,0dfh,08fh,09ah	; 1c01
	defb 08dh,090h,0dfh,091h,090h,0dfh,092h,09ah,09ch,097h,09eh,0d1h,0dfh,0ach,0e7h,093h	; 1c11
	defb 090h,0dfh,08fh,08dh,090h,09bh,08ah,09ch,09ah,0dfh,09ch,097h,096h,08ch,08fh,09eh	; 1c21
	defb 08ch,0d1h,0f5h	; 1c31
; sistema 223: 
	defb 0f5h	; 1c34
; sistema 224: De buena madera y ricamente tallado. Huele a incienso.
	defb 0bbh,09ah,0dfh,09dh,08ah,09ah,091h,09eh,0dfh,092h,09eh,09bh,09ah,08dh,09eh,0dfh	; 1c35
	defb 086h,0dfh,08dh,096h,09ch,09eh,092h,09ah,091h,08bh,09ah,0dfh,08bh,09eh,093h,093h	; 1c45
	defb 09eh,09bh,090h,0d1h,0dfh,0b7h,08ah,09ah,093h,09ah,0dfh,09eh,0dfh,096h,091h,09ch	; 1c55
	defb 096h,09ah,091h,08ch,090h,0d1h,0f5h	; 1c65
; sistema 225: Es una sortija de oro, lleva la inscripción "A mi hijo".
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,08ch,090h,08dh,08bh,096h,095h,09eh,0dfh,09bh	; 1c6c
	defb 09ah,0dfh,090h,08dh,090h,0d3h,0dfh,093h,093h,09ah,089h,09eh,0dfh,093h,09eh,0dfh	; 1c7c
	defb 096h,091h,08ch,09ch,08dh,096h,08fh,09ch,096h,0e7h,091h,0dfh,0ddh,0beh,0dfh,092h	; 1c8c
	defb 096h,0dfh,097h,096h,095h,090h,0ddh,0d1h,0f5h	; 1c9c
; sistema 226: Es una vieja llave.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,089h,096h,09ah,095h,09eh,0dfh,093h,093h,09eh	; 1ca5
	defb 089h,09ah,0d1h,0f5h	; 1cb5
; sistema 227: Son billetes mejicanos.
	defb 0ach,090h,091h,0dfh,09dh,096h,093h,093h,09ah,08bh,09ah,08ch,0dfh,092h,09ah,095h	; 1cb9
	defb 096h,09ch,09eh,091h,090h,08ch,0d1h,0f5h	; 1cc9
; sistema 228: Es un billete mejicano.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09dh,096h,093h,093h,09ah,08bh,09ah,0dfh,092h,09ah	; 1cd1
	defb 095h,096h,09ch,09eh,091h,090h,0d1h,0f5h	; 1ce1
; sistema 229: Es un tapón de corcho.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08bh,09eh,08fh,0e7h,091h,0dfh,09bh,09ah,0dfh,09ch	; 1ce9
	defb 090h,08dh,09ch,097h,090h,0d1h,0f5h	; 1cf9
; sistema 230: Es una camisa de basta tela.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,09ch,09eh,092h,096h,08ch,09eh,0dfh,09bh,09ah	; 1d00
	defb 0dfh,09dh,09eh,08ch,08bh,09eh,0dfh,08bh,09ah,093h,09eh,0d1h,0f5h	; 1d10
; sistema 231: Son unas recias botas. Casualmente son de tu talla.
	defb 0ach,090h,091h,0dfh,08ah,091h,09eh,08ch,0dfh,08dh,09ah,09ch,096h,09eh,08ch,0dfh	; 1d1d
	defb 09dh,090h,08bh,09eh,08ch,0d1h,0dfh,0bch,09eh,08ch,08ah,09eh,093h,092h,09ah,091h	; 1d2d
	defb 08bh,09ah,0dfh,08ch,090h,091h,0dfh,09bh,09ah,0dfh,08bh,08ah,0dfh,08bh,09eh,093h	; 1d3d
	defb 093h,09eh,0d1h,0f5h	; 1d4d
; sistema 232: Dice: "Parece un buen hombre, si no es curioso, ayúdale a encontrar su camino hacia el Yucatán"
	defb 0bbh,096h,09ch,09ah,0c5h,0dfh,0ddh,0afh,09eh,08dh,09ah,09ch,09ah,0dfh,08ah,091h	; 1d51
	defb 0dfh,09dh,08ah,09ah,091h,0dfh,097h,090h,092h,09dh,08dh,09ah,0d3h,0dfh,08ch,096h	; 1d61
	defb 0dfh,091h,090h,0dfh,09ah,08ch,0dfh,09ch,08ah,08dh,096h,090h,08ch,090h,0d3h,0dfh	; 1d71
	defb 09eh,086h,0e6h,09bh,09eh,093h,09ah,0dfh,09eh,0dfh,09ah,091h,09ch,090h,091h,08bh	; 1d81
	defb 08dh,09eh,08dh,0dfh,08ch,08ah,0dfh,09ch,09eh,092h,096h,091h,090h,0dfh,097h,09eh	; 1d91
	defb 09ch,096h,09eh,0dfh,09ah,093h,0dfh,0a6h,08ah,09ch,09eh,08bh,0eah,091h,0ddh,0f5h	; 1da1
; sistema 233: Está hecha de bastidor de madera y finos barrotes de alambre.
	defb 0bah,08ch,08bh,0eah,0dfh,097h,09ah,09ch,097h,09eh,0dfh,09bh,09ah,0dfh,09dh,09eh	; 1db1
	defb 08ch,08bh,096h,09bh,090h,08dh,0dfh,09bh,09ah,0dfh,092h,09eh,09bh,09ah,08dh,09eh	; 1dc1
	defb 0dfh,086h,0dfh,099h,096h,091h,090h,08ch,0dfh,09dh,09eh,08dh,08dh,090h,08bh,09ah	; 1dd1
	defb 08ch,0dfh,09bh,09ah,0dfh,09eh,093h,09eh,092h,09dh,08dh,09ah,0d1h,0f5h	; 1de1
; sistema 234: 
	defb 0f5h	; 1def
; sistema 235: 
	defb 0f5h	; 1df0
; sistema 236: 
	defb 0f5h	; 1df1
; sistema 237: 
	defb 0f5h	; 1df2
; sistema 238: 
	defb 0f5h	; 1df3
; sistema 239: 
	defb 0f5h	; 1df4
; sistema 240: Es de piedra. Presenta una turbadora mezcla de los rasgos de La Diosa y los de Zyanya... pero en sus mejillas hay surcos de lágrimas.
	defb 0bah,08ch,0dfh,09bh,09ah,0dfh,08fh,096h,09ah,09bh,08dh,09eh,0d1h,0dfh,0afh,08dh	; 1df5
	defb 09ah,08ch,09ah,091h,08bh,09eh,0dfh,08ah,091h,09eh,0dfh,08bh,08ah,08dh,09dh,09eh	; 1e05
	defb 09bh,090h,08dh,09eh,0dfh,092h,09ah,085h,09ch,093h,09eh,0dfh,09bh,09ah,0dfh,093h	; 1e15
	defb 090h,08ch,0dfh,08dh,09eh,08ch,098h,090h,08ch,0dfh,09bh,09ah,0dfh,0b3h,09eh,0dfh	; 1e25
	defb 0bbh,096h,090h,08ch,09eh,0dfh,086h,0dfh,093h,090h,08ch,0dfh,09bh,09ah,0dfh,0a5h	; 1e35
	defb 086h,09eh,091h,086h,09eh,0d1h,0d1h,0d1h,0dfh,08fh,09ah,08dh,090h,0dfh,09ah,091h	; 1e45
	defb 0dfh,08ch,08ah,08ch,0dfh,092h,09ah,095h,096h,093h,093h,09eh,08ch,0dfh,097h,09eh	; 1e55
	defb 086h,0dfh,08ch,08ah,08dh,09ch,090h,08ch,0dfh,09bh,09ah,0dfh,093h,0eah,098h,08dh	; 1e65
	defb 096h,092h,09eh,08ch,0d1h,0f5h	; 1e75
; sistema 241: Hecha con fibra de palma.
	defb 0b7h,09ah,09ch,097h,09eh,0dfh,09ch,090h,091h,0dfh,099h,096h,09dh,08dh,09eh,0dfh	; 1e7b
	defb 09bh,09ah,0dfh,08fh,09eh,093h,092h,09eh,0d1h,0f5h	; 1e8b
; sistema 242: Es redondo y hace tilín.
	defb 0bah,08ch,0dfh,08dh,09ah,09bh,090h,091h,09bh,090h,0dfh,086h,0dfh,097h,09eh,09ch	; 1e95
	defb 09ah,0dfh,08bh,096h,093h,0e8h,091h,0d1h,0f5h	; 1ea5
; sistema 243: 
	defb 0f5h	; 1eae
; sistema 244: Es una pesada barra de hierro.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,08fh,09ah,08ch,09eh,09bh,09eh,0dfh,09dh,09eh	; 1eaf
	defb 08dh,08dh,09eh,0dfh,09bh,09ah,0dfh,097h,096h,09ah,08dh,08dh,090h,0d1h,0f5h	; 1ebf
; sistema 245: Es una bellísima figurilla de verde jade, debe valer una fortuna.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,09dh,09ah,093h,093h,0e8h,08ch,096h,092h,09eh	; 1ece
	defb 0dfh,099h,096h,098h,08ah,08dh,096h,093h,093h,09eh,0dfh,09bh,09ah,0dfh,089h,09ah	; 1ede
	defb 08dh,09bh,09ah,0dfh,095h,09eh,09bh,09ah,0d3h,0dfh,09bh,09ah,09dh,09ah,0dfh,089h	; 1eee
	defb 09eh,093h,09ah,08dh,0dfh,08ah,091h,09eh,0dfh,099h,090h,08dh,08bh,08ah,091h,09eh	; 1efe
	defb 0d1h,0f5h	; 1f0e
; sistema 246: Una serpiente bastante aplastada.
	defb 0aah,091h,09eh,0dfh,08ch,09ah,08dh,08fh,096h,09ah,091h,08bh,09ah,0dfh,09dh,09eh	; 1f10
	defb 08ch,08bh,09eh,091h,08bh,09ah,0dfh,09eh,08fh,093h,09eh,08ch,08bh,09eh,09bh,09eh	; 1f20
	defb 0d1h,0f5h	; 1f30
; sistema 247: Dice: "El poseedor del presente documento es el afortunado dueño de la Yucatana".
	defb 0bbh,096h,09ch,09ah,0c5h,0dfh,0ddh,0bah,093h,0dfh,08fh,090h,08ch,09ah,09ah,09bh	; 1f32
	defb 090h,08dh,0dfh,09bh,09ah,093h,0dfh,08fh,08dh,09ah,08ch,09ah,091h,08bh,09ah,0dfh	; 1f42
	defb 09bh,090h,09ch,08ah,092h,09ah,091h,08bh,090h,0dfh,09ah,08ch,0dfh,09ah,093h,0dfh	; 1f52
	defb 09eh,099h,090h,08dh,08bh,08ah,091h,09eh,09bh,090h,0dfh,09bh,08ah,09ah,0e5h,090h	; 1f62
	defb 0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,0a6h,08ah,09ch,09eh,08bh,09eh,091h,09eh,0ddh	; 1f72
	defb 0d1h,0f5h	; 1f82
; sistema 248: Es el cuerpo de la pobre Zyanya asesinada por tí.
	defb 0bah,08ch,0dfh,09ah,093h,0dfh,09ch,08ah,09ah,08dh,08fh,090h,0dfh,09bh,09ah,0dfh	; 1f84
	defb 093h,09eh,0dfh,08fh,090h,09dh,08dh,09ah,0dfh,0a5h,086h,09eh,091h,086h,09eh,0dfh	; 1f94
	defb 09eh,08ch,09ah,08ch,096h,091h,09eh,09bh,09eh,0dfh,08fh,090h,08dh,0dfh,08bh,0e8h	; 1fa4
	defb 0d1h,0f5h	; 1fb4

; ===== LOS MENSAJES DEL SISTEMA: donde esta cada texto =====
DATA_mensajes_del_sistema:
; donde empieza cada uno
	defw 00bb7h,00bb8h,00bc2h,00bc3h,00bcah,00bcdh,00bceh,00bf1h	; 1fb6
	defw 00bfch,00c10h,00c18h,00c29h,00c38h,00c42h,00c64h,00c6dh	; 1fc6
	defw 00c74h,00c75h,00c77h,00c85h,00cb9h,00ce2h,00ce3h,00ce4h	; 1fd6
	defw 00cfah,00d10h,00d1eh,00d36h,00d55h,00d70h,00d7eh,00d80h	; 1fe6
	defw 00d82h,00d89h,00d8dh,00d99h,00dbch,00dc6h,00dd3h,00de1h	; 1ff6
	defw 00debh,00e01h,00e18h,00e4fh,00e62h,00e6dh,00e7ch,00e7fh	; 2006
	defw 00e83h,00e86h,00e94h,00ea5h,00ea8h,00ebfh,00ec6h,00ec8h	; 2016
	defw 00ecah,00ecbh,00ee5h,00ee6h,00ef7h,00f0bh,00f20h,00f36h	; 2026
	defw 00f37h,00f38h,00f3ah,00f7fh,00f81h,00f84h,00f88h,00f9dh	; 2036
	defw 00fa4h,00faeh,00fbdh,00fd5h,00fdfh,00fe4h,00ff7h,01001h	; 2046
	defw 0100dh,0100eh,01042h,01043h,01044h,01056h,01057h,0106ch	; 2056
	defw 01070h,0107dh,0109ah,0109ch,010a9h,010e2h,010ebh,010fbh	; 2066
	defw 01107h,01125h,01131h,0113dh,0113eh,01141h,01145h,01147h	; 2076
	defw 01149h,01157h,0116eh,01193h,01258h,0126dh,01276h,01285h	; 2086
	defw 012a1h,01324h,0132fh,0133ah,0134fh,01384h,013a4h,013c5h	; 2096
	defw 013d4h,013d9h,013ebh,013f4h,013fbh,01405h,01411h,01426h	; 20a6
	defw 01437h,01450h,01459h,01467h,01489h,014b0h,01504h,0151dh	; 20b6
	defw 01525h,0152fh,01532h,01535h,01539h,0153dh,01540h,01543h	; 20c6
	defw 01547h,0154bh,01557h,01566h,01576h,01583h,01594h,015ach	; 20d6
	defw 015afh,015b4h,015bah,015c4h,015ceh,015e4h,015feh,01601h	; 20e6
	defw 01604h,01608h,0161ch,01622h,01626h,0162bh,01631h,01639h	; 20f6
	defw 01642h,0164ah,01653h,01659h,0165fh,01666h,0166ch,01677h	; 2106
	defw 01683h,01686h,01689h,0168dh,0168eh,0168fh,0169ch,016a5h	; 2116
	defw 016b1h,016b9h,016c4h,016c5h,016d1h,016d2h,016d3h,016d4h	; 2126
	defw 016d5h,016e1h,016e2h,016e3h,01728h,01787h,017f6h,0185bh	; 2136
	defw 018c5h,018c6h,0192ah,0192bh,0192ch,0192dh,0192eh,01971h	; 2146
	defw 0199dh,0199eh,019c6h,01a07h,01a21h,01a51h,01a74h,01a93h	; 2156
	defw 01abdh,01af0h,01b4bh,01b89h,01bc1h,01bdbh,01c01h,01c34h	; 2166
	defw 01c35h,01c6ch,01ca5h,01cb9h,01cd1h,01ce9h,01d00h,01d1dh	; 2176
	defw 01d51h,01db1h,01defh,01df0h,01df1h,01df2h,01df3h,01df4h	; 2186
	defw 01df5h,01e7bh,01e95h,01eaeh,01eafh,01eceh,01f10h,01f32h	; 2196
	defw 01f84h	; 21a6

; ===== LOS MENSAJES: los textos, con los bits al reves =====
DATA_mensajes_0:
; mensaje 0: ¡Estás intentando mezclar las partes! / Has cargado una posición de la Zona II.
	defb 0eeh,0bah,08ch,08bh,0eah,08ch,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,091h,09bh	; 21a8
	defb 090h,0dfh,092h,09ah,085h,09ch,093h,09eh,08dh,0dfh,093h,09eh,08ch,0dfh,08fh,09eh	; 21b8
	defb 08dh,08bh,09ah,08ch,0deh,0f2h,0b7h,09eh,08ch,0dfh,09ch,09eh,08dh,098h,09eh,09bh	; 21c8
	defb 090h,0dfh,08ah,091h,09eh,0dfh,08fh,090h,08ch,096h,09ch,096h,0e7h,091h,0dfh,09bh	; 21d8
	defb 09ah,0dfh,093h,09eh,0dfh,0a5h,090h,091h,09eh,0dfh,0b6h,0b6h,0d1h,0f5h	; 21e8
; mensaje 1: Nadas con gran estilo hasta cansarte.
	defb 0b1h,09eh,09bh,09eh,08ch,0dfh,09ch,090h,091h,0dfh,098h,08dh,09eh,091h,0dfh,09ah	; 21f6
	defb 08ch,08bh,096h,093h,090h,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,09ch,09eh,091h,08ch	; 2206
	defb 09eh,08dh,08bh,09ah,0d1h,0f5h	; 2216
; mensaje 2: ¡Justo a tiempo! Estas aguas están infestadas de tiburones.
	defb 0eeh,0b5h,08ah,08ch,08bh,090h,0dfh,09eh,0dfh,08bh,096h,09ah,092h,08fh,090h,0deh	; 221c
	defb 0dfh,0bah,08ch,08bh,09eh,08ch,0dfh,09eh,098h,08ah,09eh,08ch,0dfh,09ah,08ch,08bh	; 222c
	defb 0eah,091h,0dfh,096h,091h,099h,09ah,08ch,08bh,09eh,09bh,09eh,08ch,0dfh,09bh,09ah	; 223c
	defb 0dfh,08bh,096h,09dh,08ah,08dh,090h,091h,09ah,08ch,0d1h,0f5h	; 224c
; mensaje 3: Lloras, pero sólo consigues aumentar el nivel del, ya de por sí vasto Caribe, lo que facilita tu ahogamiento.
	defb 0b3h,093h,090h,08dh,09eh,08ch,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,08ch,0e7h,093h	; 2258
	defb 090h,0dfh,09ch,090h,091h,08ch,096h,098h,08ah,09ah,08ch,0dfh,09eh,08ah,092h,09ah	; 2268
	defb 091h,08bh,09eh,08dh,0dfh,09ah,093h,0dfh,091h,096h,089h,09ah,093h,0dfh,09bh,09ah	; 2278
	defb 093h,0d3h,0dfh,086h,09eh,0dfh,09bh,09ah,0dfh,08fh,090h,08dh,0dfh,08ch,0e8h,0dfh	; 2288
	defb 089h,09eh,08ch,08bh,090h,0dfh,0bch,09eh,08dh,096h,09dh,09ah,0d3h,0dfh,093h,090h	; 2298
	defb 0dfh,08eh,08ah,09ah,0dfh,099h,09eh,09ch,096h,093h,096h,08bh,09eh,0dfh,08bh,08ah	; 22a8
	defb 0dfh,09eh,097h,090h,098h,09eh,092h,096h,09ah,091h,08bh,090h,0d1h,0f5h	; 22b8
; mensaje 4: Por tonto te ahogas... GHHgg PHhhag...
	defb 0afh,090h,08dh,0dfh,08bh,090h,091h,08bh,090h,0dfh,08bh,09ah,0dfh,09eh,097h,090h	; 22c6
	defb 098h,09eh,08ch,0d1h,0d1h,0d1h,0dfh,0b8h,0b7h,0b7h,098h,098h,0dfh,0afh,0b7h,097h	; 22d6
	defb 097h,09eh,098h,0d1h,0d1h,0d1h,0f5h	; 22e6
; mensaje 5: Tu amor por el mar es realmente conmovedor.
	defb 0abh,08ah,0dfh,09eh,092h,090h,08dh,0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,092h	; 22ed
	defb 09eh,08dh,0dfh,09ah,08ch,0dfh,08dh,09ah,09eh,093h,092h,09ah,091h,08bh,09ah,0dfh	; 22fd
	defb 09ch,090h,091h,092h,090h,089h,09ah,09bh,090h,08dh,0d1h,0f5h	; 230d
; mensaje 6: Peligrosamente cerca nada un tiburón.
	defb 0afh,09ah,093h,096h,098h,08dh,090h,08ch,09eh,092h,09ah,091h,08bh,09ah,0dfh,09ch	; 2319
	defb 09ah,08dh,09ch,09eh,0dfh,091h,09eh,09bh,09eh,0dfh,08ah,091h,0dfh,08bh,096h,09dh	; 2329
	defb 08ah,08dh,0e7h,091h,0d1h,0f5h	; 2339
; mensaje 7: El fiero escualo te devora...
	defb 0bah,093h,0dfh,099h,096h,09ah,08dh,090h,0dfh,09ah,08ch,09ch,08ah,09eh,093h,090h	; 233f
	defb 0dfh,08bh,09ah,0dfh,09bh,09ah,089h,090h,08dh,09eh,0d1h,0d1h,0d1h,0f5h	; 234f
; mensaje 8: Muy cabreado, el vendedor te ataca con su machete.
	defb 0b2h,08ah,086h,0dfh,09ch,09eh,09dh,08dh,09ah,09eh,09bh,090h,0d3h,0dfh,09ah,093h	; 235d
	defb 0dfh,089h,09ah,091h,09bh,09ah,09bh,090h,08dh,0dfh,08bh,09ah,0dfh,09eh,08bh,09eh	; 236d
	defb 09ch,09eh,0dfh,09ch,090h,091h,0dfh,08ch,08ah,0dfh,092h,09eh,09ch,097h,09ah,08bh	; 237d
	defb 09ah,0d1h,0f5h	; 238d
; mensaje 9: ¡Vaya cara! ¿En tu pueblo no se compra?
	defb 0eeh,0a9h,09eh,086h,09eh,0dfh,09ch,09eh,08dh,09eh,0deh,0dfh,0edh,0bah,091h,0dfh	; 2390
	defb 08bh,08ah,0dfh,08fh,08ah,09ah,09dh,093h,090h,0dfh,091h,090h,0dfh,08ch,09ah,0dfh	; 23a0
	defb 09ch,090h,092h,08fh,08dh,09eh,0c0h,0f5h	; 23b0
; mensaje 10: Vale pues, déme algo que llenar...".
	defb 0a9h,09eh,093h,09ah,0dfh,08fh,08ah,09ah,08ch,0d3h,0dfh,09bh,0e9h,092h,09ah,0dfh	; 23b8
	defb 09eh,093h,098h,090h,0dfh,08eh,08ah,09ah,0dfh,093h,093h,09ah,091h,09eh,08dh,0d1h	; 23c8
	defb 0d1h,0d1h,0ddh,0d1h,0f5h	; 23d8
; mensaje 11: Se rompe y caes al mar.
	defb 0ach,09ah,0dfh,08dh,090h,092h,08fh,09ah,0dfh,086h,0dfh,09ch,09eh,09ah,08ch,0dfh	; 23dd
	defb 09eh,093h,0dfh,092h,09eh,08dh,0d1h,0f5h	; 23ed
; mensaje 12: ¡De repente una fuerte ola se lleva _!
	defb 0eeh,0bbh,09ah,0dfh,08dh,09ah,08fh,09ah,091h,08bh,09ah,0dfh,08ah,091h,09eh,0dfh	; 23f5
	defb 099h,08ah,09ah,08dh,08bh,09ah,0dfh,090h,093h,09eh,0dfh,08ch,09ah,0dfh,093h,093h	; 2405
	defb 09ah,089h,09eh,0dfh,0a0h,0deh,0f5h	; 2415
; mensaje 13: Pero... ¡Si ya estás servido!
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,0eeh,0ach,096h,0dfh,086h,09eh,0dfh,09ah	; 241c
	defb 08ch,08bh,0eah,08ch,0dfh,08ch,09ah,08dh,089h,096h,09bh,090h,0deh,0f5h	; 242c
; mensaje 14: El tabernero dice: "
	defb 0bah,093h,0dfh,08bh,09eh,09dh,09ah,08dh,091h,09ah,08dh,090h,0dfh,09bh,096h,09ch	; 243a
	defb 09ah,0c5h,0dfh,0ddh,0f5h	; 244a
; mensaje 15: ¿Qué vá a tomar?
	defb 0edh,0aeh,08ah,0e9h,0dfh,089h,0eah,0dfh,09eh,0dfh,08bh,090h,092h,09eh,08dh,0c0h	; 244f
	defb 0f5h	; 245f
; mensaje 16: Aquí tiene su bebida
	defb 0beh,08eh,08ah,0e8h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,08ch,08ah,0dfh,09dh,09ah	; 2460
	defb 09dh,096h,09bh,09eh,0f5h	; 2470
; mensaje 17: Forastero, debe usted 
	defb 0b9h,090h,08dh,09eh,08ch,08bh,09ah,08dh,090h,0d3h,0dfh,09bh,09ah,09dh,09ah,0dfh	; 2475
	defb 08ah,08ch,08bh,09ah,09bh,0dfh,0f5h	; 2485
; mensaje 18: Allí lo pone bien claro", señalando un sucio cartel.
	defb 0beh,093h,093h,0e8h,0dfh,093h,090h,0dfh,08fh,090h,091h,09ah,0dfh,09dh,096h,09ah	; 248c
	defb 091h,0dfh,09ch,093h,09eh,08dh,090h,0ddh,0d3h,0dfh,08ch,09ah,0e5h,09eh,093h,09eh	; 249c
	defb 091h,09bh,090h,0dfh,08ah,091h,0dfh,08ch,08ah,09ch,096h,090h,0dfh,09ch,09eh,08dh	; 24ac
	defb 08bh,09ah,093h,0d1h,0f5h	; 24bc
; mensaje 19: te sonríe amistosamente. 
	defb 0dfh,08bh,09ah,0dfh,08ch,090h,091h,08dh,0e8h,09ah,0dfh,09eh,092h,096h,08ch,08bh	; 24c1
	defb 090h,08ch,09eh,092h,09ah,091h,08bh,09ah,0d1h,0dfh,0f5h	; 24d1
; mensaje 20: ". Luego, con un coqueto ademán añade: "Voy a cambiarme", volviendo al poco rato mucho más presentable.
	defb 0ddh,0d1h,0dfh,0b3h,08ah,09ah,098h,090h,0d3h,0dfh,09ch,090h,091h,0dfh,08ah,091h	; 24dc
	defb 0dfh,09ch,090h,08eh,08ah,09ah,08bh,090h,0dfh,09eh,09bh,09ah,092h,0eah,091h,0dfh	; 24ec
	defb 09eh,0e5h,09eh,09bh,09ah,0c5h,0dfh,0ddh,0a9h,090h,086h,0dfh,09eh,0dfh,09ch,09eh	; 24fc
	defb 092h,09dh,096h,09eh,08dh,092h,09ah,0ddh,0d3h,0dfh,089h,090h,093h,089h,096h,09ah	; 250c
	defb 091h,09bh,090h,0dfh,09eh,093h,0dfh,08fh,090h,09ch,090h,0dfh,08dh,09eh,08bh,090h	; 251c
	defb 0dfh,092h,08ah,09ch,097h,090h,0dfh,092h,0eah,08ch,0dfh,08fh,08dh,09ah,08ch,09ah	; 252c
	defb 091h,08bh,09eh,09dh,093h,09ah,0d1h,0f5h	; 253c
; mensaje 21: ¿Quieres venir conmigo?
	defb 0edh,0aeh,08ah,096h,09ah,08dh,09ah,08ch,0dfh,089h,09ah,091h,096h,08dh,0dfh,09ch	; 2544
	defb 090h,091h,092h,096h,098h,090h,0c0h,0f5h	; 2554
; mensaje 22: Es una lástima... un chico tan guapo
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,093h,0eah,08ch,08bh,096h,092h,09eh,0d1h,0d1h	; 255c
	defb 0d1h,0dfh,08ah,091h,0dfh,09ch,097h,096h,09ch,090h,0dfh,08bh,09eh,091h,0dfh,098h	; 256c
	defb 08ah,09eh,08fh,090h,0f5h	; 257c
; mensaje 23: No creas que me gusta hacer ésto, pero el malvado tabernero me obliga... mi fracaso de hoy me costará muy caro.
	defb 0b1h,090h,0dfh,09ch,08dh,09ah,09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,092h,09ah,0dfh	; 2581
	defb 098h,08ah,08ch,08bh,09eh,0dfh,097h,09eh,09ch,09ah,08dh,0dfh,0e9h,08ch,08bh,090h	; 2591
	defb 0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,09ah,093h,0dfh,092h,09eh,093h,089h,09eh,09bh	; 25a1
	defb 090h,0dfh,08bh,09eh,09dh,09ah,08dh,091h,09ah,08dh,090h,0dfh,092h,09ah,0dfh,090h	; 25b1
	defb 09dh,093h,096h,098h,09eh,0d1h,0d1h,0d1h,0dfh,092h,096h,0dfh,099h,08dh,09eh,09ch	; 25c1
	defb 09eh,08ch,090h,0dfh,09bh,09ah,0dfh,097h,090h,086h,0dfh,092h,09ah,0dfh,09ch,090h	; 25d1
	defb 08ch,08bh,09eh,08dh,0eah,0dfh,092h,08ah,086h,0dfh,09ch,09eh,08dh,090h,0d1h,0f5h	; 25e1
; mensaje 24: ¡No puedo ir con ésta ropa indecente!
	defb 0eeh,0b1h,090h,0dfh,08fh,08ah,09ah,09bh,090h,0dfh,096h,08dh,0dfh,09ch,090h,091h	; 25f1
	defb 0dfh,0e9h,08ch,08bh,09eh,0dfh,08dh,090h,08fh,09eh,0dfh,096h,091h,09bh,09ah,09ch	; 2601
	defb 09ah,091h,08bh,09ah,0deh,0f5h	; 2611
; mensaje 25: Observado por el tabernero, te dirijes con ella hacia la puerta norte. 
	defb 0b0h,09dh,08ch,09ah,08dh,089h,09eh,09bh,090h,0dfh,08fh,090h,08dh,0dfh,09ah,093h	; 2617
	defb 0dfh,08bh,09eh,09dh,09ah,08dh,091h,09ah,08dh,090h,0d3h,0dfh,08bh,09ah,0dfh,09bh	; 2627
	defb 096h,08dh,096h,095h,09ah,08ch,0dfh,09ch,090h,091h,0dfh,09ah,093h,093h,09eh,0dfh	; 2637
	defb 097h,09eh,09ch,096h,09eh,0dfh,093h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0dfh	; 2647
	defb 091h,090h,08dh,08bh,09ah,0d1h,0dfh,0f5h	; 2657
; mensaje 26: De bastante mala gana, la jóven se gana su dinero.
	defb 0bbh,09ah,0dfh,09dh,09eh,08ch,08bh,09eh,091h,08bh,09ah,0dfh,092h,09eh,093h,09eh	; 265f
	defb 0dfh,098h,09eh,091h,09eh,0d3h,0dfh,093h,09eh,0dfh,095h,0e7h,089h,09ah,091h,0dfh	; 266f
	defb 08ch,09ah,0dfh,098h,09eh,091h,09eh,0dfh,08ch,08ah,0dfh,09bh,096h,091h,09ah,08dh	; 267f
	defb 090h,0d1h,0f5h	; 268f
; mensaje 27: La chica vuelve a la taberna.
	defb 0b3h,09eh,0dfh,09ch,097h,096h,09ch,09eh,0dfh,089h,08ah,09ah,093h,089h,09ah,0dfh	; 2692
	defb 09eh,0dfh,093h,09eh,0dfh,08bh,09eh,09dh,09ah,08dh,091h,09eh,0d1h,0f5h	; 26a2
; mensaje 28: No tienes suficiente pasta
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,08ch,08ah,099h,096h,09ch,096h	; 26b0
	defb 09ah,091h,08bh,09ah,0dfh,08fh,09eh,08ch,08bh,09eh,0f5h	; 26c0
; mensaje 29: Eso es muy peligroso en éstas tierras
	defb 0bah,08ch,090h,0dfh,09ah,08ch,0dfh,092h,08ah,086h,0dfh,08fh,09ah,093h,096h,098h	; 26cb
	defb 08dh,090h,08ch,090h,0dfh,09ah,091h,0dfh,0e9h,08ch,08bh,09eh,08ch,0dfh,08bh,096h	; 26db
	defb 09ah,08dh,08dh,09eh,08ch,0f5h	; 26eb
; mensaje 30: Gracias
	defb 0b8h,08dh,09eh,09ch,096h,09eh,08ch,0f5h	; 26f1
; mensaje 31: Te dice: "Mi opresor me exige 30 pesos cada vez que otorgo mis favores... ¿Quieres dármelos?". 
	defb 0abh,09ah,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0b2h,096h,0dfh,090h,08fh,08dh	; 26f9
	defb 09ah,08ch,090h,08dh,0dfh,092h,09ah,0dfh,09ah,087h,096h,098h,09ah,0dfh,0cch,0cfh	; 2709
	defb 0dfh,08fh,09ah,08ch,090h,08ch,0dfh,09ch,09eh,09bh,09eh,0dfh,089h,09ah,085h,0dfh	; 2719
	defb 08eh,08ah,09ah,0dfh,090h,08bh,090h,08dh,098h,090h,0dfh,092h,096h,08ch,0dfh,099h	; 2729
	defb 09eh,089h,090h,08dh,09ah,08ch,0d1h,0d1h,0d1h,0dfh,0edh,0aeh,08ah,096h,09ah,08dh	; 2739
	defb 09ah,08ch,0dfh,09bh,0eah,08dh,092h,09ah,093h,090h,08ch,0c0h,0ddh,0d1h,0dfh,0f5h	; 2749
; mensaje 32: Juntos os encamináis a la playa.
	defb 0b5h,08ah,091h,08bh,090h,08ch,0dfh,090h,08ch,0dfh,09ah,091h,09ch,09eh,092h,096h	; 2759
	defb 091h,0eah,096h,08ch,0dfh,09eh,0dfh,093h,09eh,0dfh,08fh,093h,09eh,086h,09eh,0d1h	; 2769
	defb 0f5h	; 2779
; mensaje 33: El borracho dice: "
	defb 0bah,093h,0dfh,09dh,090h,08dh,08dh,09eh,09ch,097h,090h,0dfh,09bh,096h,09ch,09ah	; 277a
	defb 0c5h,0dfh,0ddh,0f5h	; 278a
; mensaje 34: Hola froraszero, como estzás, ¡jip!
	defb 0b7h,090h,093h,09eh,0dfh,099h,08dh,090h,08dh,09eh,08ch,085h,09ah,08dh,090h,0d3h	; 278e
	defb 0dfh,09ch,090h,092h,090h,0dfh,09ah,08ch,08bh,085h,0eah,08ch,0d3h,0dfh,0eeh,095h	; 279e
	defb 096h,08fh,0deh,0f5h	; 27ae
; mensaje 35: En ésta isla la bebida es mala, pero fuerte
	defb 0bah,091h,0dfh,0e9h,08ch,08bh,09eh,0dfh,096h,08ch,093h,09eh,0dfh,093h,09eh,0dfh	; 27b2
	defb 09dh,09ah,09dh,096h,09bh,09eh,0dfh,09ah,08ch,0dfh,092h,09eh,093h,09eh,0d3h,0dfh	; 27c2
	defb 08fh,09ah,08dh,090h,0dfh,099h,08ah,09ah,08dh,08bh,09ah,0f5h	; 27d2
; mensaje 36: No concibo la vida sin un buen licor
	defb 0b1h,090h,0dfh,09ch,090h,091h,09ch,096h,09dh,090h,0dfh,093h,09eh,0dfh,089h,096h	; 27de
	defb 09bh,09eh,0dfh,08ch,096h,091h,0dfh,08ah,091h,0dfh,09dh,08ah,09ah,091h,0dfh,093h	; 27ee
	defb 096h,09ch,090h,08dh,0f5h	; 27fe
; mensaje 37: Molesto por su rollo, le atizas. 
	defb 0b2h,090h,093h,09ah,08ch,08bh,090h,0dfh,08fh,090h,08dh,0dfh,08ch,08ah,0dfh,08dh	; 2803
	defb 090h,093h,093h,090h,0d3h,0dfh,093h,09ah,0dfh,09eh,08bh,096h,085h,09eh,08ch,0d1h	; 2813
	defb 0dfh,0f5h	; 2823
; mensaje 38: El tabernero te mira amenazadoramente. 
	defb 0bah,093h,0dfh,08bh,09eh,09dh,09ah,08dh,091h,09ah,08dh,090h,0dfh,08bh,09ah,0dfh	; 2825
	defb 092h,096h,08dh,09eh,0dfh,09eh,092h,09ah,091h,09eh,085h,09eh,09bh,090h,08dh,09eh	; 2835
	defb 092h,09ah,091h,08bh,09ah,0d1h,0dfh,0f5h	; 2845
; mensaje 39: ¡Fuera de mi local o eres hombre muerto!
	defb 0eeh,0b9h,08ah,09ah,08dh,09eh,0dfh,09bh,09ah,0dfh,092h,096h,0dfh,093h,090h,09ch	; 284d
	defb 09eh,093h,0dfh,090h,0dfh,09ah,08dh,09ah,08ch,0dfh,097h,090h,092h,09dh,08dh,09ah	; 285d
	defb 0dfh,092h,08ah,09ah,08dh,08bh,090h,0deh,0f5h	; 286d
; mensaje 40: Lo apartas de un empujón. 
	defb 0b3h,090h,0dfh,09eh,08fh,09eh,08dh,08bh,09eh,08ch,0dfh,09bh,09ah,0dfh,08ah,091h	; 2876
	defb 0dfh,09ah,092h,08fh,08ah,095h,0e7h,091h,0d1h,0dfh,0f5h	; 2886
; mensaje 41: ¡Asqueroso forastero!
	defb 0eeh,0beh,08ch,08eh,08ah,09ah,08dh,090h,08ch,090h,0dfh,099h,090h,08dh,09eh,08ch	; 2891
	defb 08bh,09ah,08dh,090h,0deh,0f5h	; 28a1
; mensaje 42: Amigo, estoy seco. Dame un poco de ron
	defb 0beh,092h,096h,098h,090h,0d3h,0dfh,09ah,08ch,08bh,090h,086h,0dfh,08ch,09ah,09ch	; 28a7
	defb 090h,0d1h,0dfh,0bbh,09eh,092h,09ah,0dfh,08ah,091h,0dfh,08fh,090h,09ch,090h,0dfh	; 28b7
	defb 09bh,09ah,0dfh,08dh,090h,091h,0f5h	; 28c7
; mensaje 43: Oye, dame algún dinerito, así podré comprar mas bebida a tu salud
	defb 0b0h,086h,09ah,0d3h,0dfh,09bh,09eh,092h,09ah,0dfh,09eh,093h,098h,0e6h,091h,0dfh	; 28ce
	defb 09bh,096h,091h,09ah,08dh,096h,08bh,090h,0d3h,0dfh,09eh,08ch,0e8h,0dfh,08fh,090h	; 28de
	defb 09bh,08dh,0e9h,0dfh,09ch,090h,092h,08fh,08dh,09eh,08dh,0dfh,092h,09eh,08ch,0dfh	; 28ee
	defb 09dh,09ah,09dh,096h,09bh,09eh,0dfh,09eh,0dfh,08bh,08ah,0dfh,08ch,09eh,093h,08ah	; 28fe
	defb 09bh,0f5h	; 290e
; mensaje 44: Rechazar un cocido cozumelano es una de las mayores ofensas que puedes hacerle a uno de sus habitantes. Muy enfadado, el cura retira la
; comida y te saca de su sacristía.
	defb 0adh,09ah,09ch,097h,09eh,085h,09eh,08dh,0dfh,08ah,091h,0dfh,09ch,090h,09ch,096h	; 2910
	defb 09bh,090h,0dfh,09ch,090h,085h,08ah,092h,09ah,093h,09eh,091h,090h,0dfh,09ah,08ch	; 2920
	defb 0dfh,08ah,091h,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,092h,09eh,086h,090h	; 2930
	defb 08dh,09ah,08ch,0dfh,090h,099h,09ah,091h,08ch,09eh,08ch,0dfh,08eh,08ah,09ah,0dfh	; 2940
	defb 08fh,08ah,09ah,09bh,09ah,08ch,0dfh,097h,09eh,09ch,09ah,08dh,093h,09ah,0dfh,09eh	; 2950
	defb 0dfh,08ah,091h,090h,0dfh,09bh,09ah,0dfh,08ch,08ah,08ch,0dfh,097h,09eh,09dh,096h	; 2960
	defb 08bh,09eh,091h,08bh,09ah,08ch,0d1h,0dfh,0b2h,08ah,086h,0dfh,09ah,091h,099h,09eh	; 2970
	defb 09bh,09eh,09bh,090h,0d3h,0dfh,09ah,093h,0dfh,09ch,08ah,08dh,09eh,0dfh,08dh,09ah	; 2980
	defb 08bh,096h,08dh,09eh,0dfh,093h,09eh,0dfh,09ch,090h,092h,096h,09bh,09eh,0dfh,086h	; 2990
	defb 0dfh,08bh,09ah,0dfh,08ch,09eh,09ch,09eh,0dfh,09bh,09ah,0dfh,08ch,08ah,0dfh,08ch	; 29a0
	defb 09eh,09ch,08dh,096h,08ch,08bh,0e8h,09eh,0d1h,0f5h	; 29b0
; mensaje 45: Eres un tío grande, pero pareces cansado... toma la llave de mi casa
	defb 0bah,08dh,09ah,08ch,0dfh,08ah,091h,0dfh,08bh,0e8h,090h,0dfh,098h,08dh,09eh,091h	; 29ba
	defb 09bh,09ah,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,08fh,09eh,08dh,09ah,09ch,09ah,08ch	; 29ca
	defb 0dfh,09ch,09eh,091h,08ch,09eh,09bh,090h,0d1h,0d1h,0d1h,0dfh,08bh,090h,092h,09eh	; 29da
	defb 0dfh,093h,09eh,0dfh,093h,093h,09eh,089h,09ah,0dfh,09bh,09ah,0dfh,092h,096h,0dfh	; 29ea
	defb 09ch,09eh,08ch,09eh,0f5h	; 29fa
; mensaje 46: Pero... ¡Qué te has creído, tío listo!
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,0eeh,0aeh,08ah,0e9h,0dfh,08bh,09ah,0dfh	; 29ff
	defb 097h,09eh,08ch,0dfh,09ch,08dh,09ah,0e8h,09bh,090h,0d3h,0dfh,08bh,0e8h,090h,0dfh	; 2a0f
	defb 093h,096h,08ch,08bh,090h,0deh,0f5h	; 2a1f
; mensaje 47: Tras la barra está un serio tabernero observándote atentamente mientras pretende estar muy ocupado. Una joven mujer te mira esforzándose en
; parecer seductora, mientras dirige atemorizadas miradas al dueño del local. Un ruidoso y sucio borracho, apestando a ron barato, te saluda
; alegremente intentando abrazarte
	defb 0abh,08dh,09eh,08ch,0dfh,093h,09eh,0dfh,09dh,09eh,08dh,08dh,09eh,0dfh,09ah,08ch	; 2a26
	defb 08bh,0eah,0dfh,08ah,091h,0dfh,08ch,09ah,08dh,096h,090h,0dfh,08bh,09eh,09dh,09ah	; 2a36
	defb 08dh,091h,09ah,08dh,090h,0dfh,090h,09dh,08ch,09ah,08dh,089h,0eah,091h,09bh,090h	; 2a46
	defb 08bh,09ah,0dfh,09eh,08bh,09ah,091h,08bh,09eh,092h,09ah,091h,08bh,09ah,0dfh,092h	; 2a56
	defb 096h,09ah,091h,08bh,08dh,09eh,08ch,0dfh,08fh,08dh,09ah,08bh,09ah,091h,09bh,09ah	; 2a66
	defb 0dfh,09ah,08ch,08bh,09eh,08dh,0dfh,092h,08ah,086h,0dfh,090h,09ch,08ah,08fh,09eh	; 2a76
	defb 09bh,090h,0d1h,0dfh,0aah,091h,09eh,0dfh,095h,090h,089h,09ah,091h,0dfh,092h,08ah	; 2a86
	defb 095h,09ah,08dh,0dfh,08bh,09ah,0dfh,092h,096h,08dh,09eh,0dfh,09ah,08ch,099h,090h	; 2a96
	defb 08dh,085h,0eah,091h,09bh,090h,08ch,09ah,0dfh,09ah,091h,0dfh,08fh,09eh,08dh,09ah	; 2aa6
	defb 09ch,09ah,08dh,0dfh,08ch,09ah,09bh,08ah,09ch,08bh,090h,08dh,09eh,0d3h,0dfh,092h	; 2ab6
	defb 096h,09ah,091h,08bh,08dh,09eh,08ch,0dfh,09bh,096h,08dh,096h,098h,09ah,0dfh,09eh	; 2ac6
	defb 08bh,09ah,092h,090h,08dh,096h,085h,09eh,09bh,09eh,08ch,0dfh,092h,096h,08dh,09eh	; 2ad6
	defb 09bh,09eh,08ch,0dfh,09eh,093h,0dfh,09bh,08ah,09ah,0e5h,090h,0dfh,09bh,09ah,093h	; 2ae6
	defb 0dfh,093h,090h,09ch,09eh,093h,0d1h,0dfh,0aah,091h,0dfh,08dh,08ah,096h,09bh,090h	; 2af6
	defb 08ch,090h,0dfh,086h,0dfh,08ch,08ah,09ch,096h,090h,0dfh,09dh,090h,08dh,08dh,09eh	; 2b06
	defb 09ch,097h,090h,0d3h,0dfh,09eh,08fh,09ah,08ch,08bh,09eh,091h,09bh,090h,0dfh,09eh	; 2b16
	defb 0dfh,08dh,090h,091h,0dfh,09dh,09eh,08dh,09eh,08bh,090h,0d3h,0dfh,08bh,09ah,0dfh	; 2b26
	defb 08ch,09eh,093h,08ah,09bh,09eh,0dfh,09eh,093h,09ah,098h,08dh,09ah,092h,09ah,091h	; 2b36
	defb 08bh,09ah,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,091h,09bh,090h,0dfh,09eh,09dh	; 2b46
	defb 08dh,09eh,085h,09eh,08dh,08bh,09ah,0f5h	; 2b56
; mensaje 48: Un cura se apoya trabajosamente en los gastados bancos para disimular su cojera
	defb 0aah,091h,0dfh,09ch,08ah,08dh,09eh,0dfh,08ch,09ah,0dfh,09eh,08fh,090h,086h,09eh	; 2b5e
	defb 0dfh,08bh,08dh,09eh,09dh,09eh,095h,090h,08ch,09eh,092h,09ah,091h,08bh,09ah,0dfh	; 2b6e
	defb 09ah,091h,0dfh,093h,090h,08ch,0dfh,098h,09eh,08ch,08bh,09eh,09bh,090h,08ch,0dfh	; 2b7e
	defb 09dh,09eh,091h,09ch,090h,08ch,0dfh,08fh,09eh,08dh,09eh,0dfh,09bh,096h,08ch,096h	; 2b8e
	defb 092h,08ah,093h,09eh,08dh,0dfh,08ch,08ah,0dfh,09ch,090h,095h,09ah,08dh,09eh,0f5h	; 2b9e
; mensaje 49: Un curioso personaje, de revueltos pelos y cara de pocos amigos lee un grueso libro
	defb 0aah,091h,0dfh,09ch,08ah,08dh,096h,090h,08ch,090h,0dfh,08fh,09ah,08dh,08ch,090h	; 2bae
	defb 091h,09eh,095h,09ah,0d3h,0dfh,09bh,09ah,0dfh,08dh,09ah,089h,08ah,09ah,093h,08bh	; 2bbe
	defb 090h,08ch,0dfh,08fh,09ah,093h,090h,08ch,0dfh,086h,0dfh,09ch,09eh,08dh,09eh,0dfh	; 2bce
	defb 09bh,09ah,0dfh,08fh,090h,09ch,090h,08ch,0dfh,09eh,092h,096h,098h,090h,08ch,0dfh	; 2bde
	defb 093h,09ah,09ah,0dfh,08ah,091h,0dfh,098h,08dh,08ah,09ah,08ch,090h,0dfh,093h,096h	; 2bee
	defb 09dh,08dh,090h,0f5h	; 2bfe
; mensaje 50: Malhumorado, saca un enorme objeto negro y te lo incrusta en la barriga. Mirando con disimulo, ves que se trata de un temible Smith & Wesson
; del 45. Tratas de explicarte... oyes un ¡BANG!
	defb 0b2h,09eh,093h,097h,08ah,092h,090h,08dh,09eh,09bh,090h,0d3h,0dfh,08ch,09eh,09ch	; 2c02
	defb 09eh,0dfh,08ah,091h,0dfh,09ah,091h,090h,08dh,092h,09ah,0dfh,090h,09dh,095h,09ah	; 2c12
	defb 08bh,090h,0dfh,091h,09ah,098h,08dh,090h,0dfh,086h,0dfh,08bh,09ah,0dfh,093h,090h	; 2c22
	defb 0dfh,096h,091h,09ch,08dh,08ah,08ch,08bh,09eh,0dfh,09ah,091h,0dfh,093h,09eh,0dfh	; 2c32
	defb 09dh,09eh,08dh,08dh,096h,098h,09eh,0d1h,0dfh,0b2h,096h,08dh,09eh,091h,09bh,090h	; 2c42
	defb 0dfh,09ch,090h,091h,0dfh,09bh,096h,08ch,096h,092h,08ah,093h,090h,0d3h,0dfh,089h	; 2c52
	defb 09ah,08ch,0dfh,08eh,08ah,09ah,0dfh,08ch,09ah,0dfh,08bh,08dh,09eh,08bh,09eh,0dfh	; 2c62
	defb 09bh,09ah,0dfh,08ah,091h,0dfh,08bh,09ah,092h,096h,09dh,093h,09ah,0dfh,0ach,092h	; 2c72
	defb 096h,08bh,097h,0dfh,0d9h,0dfh,0a8h,09ah,08ch,08ch,090h,091h,0dfh,09bh,09ah,093h	; 2c82
	defb 0dfh,0cbh,0cah,0d1h,0dfh,0abh,08dh,09eh,08bh,09eh,08ch,0dfh,09bh,09ah,0dfh,09ah	; 2c92
	defb 087h,08fh,093h,096h,09ch,09eh,08dh,08bh,09ah,0d1h,0d1h,0d1h,0dfh,090h,086h,09ah	; 2ca2
	defb 08ch,0dfh,08ah,091h,0dfh,0eeh,0bdh,0beh,0b1h,0b8h,0deh,0f5h	; 2cb2
; mensaje 51: Su precio es 
	defb 0ach,08ah,0dfh,08fh,08dh,09ah,09ch,096h,090h,0dfh,09ah,08ch,0dfh,0f5h	; 2cbe
; mensaje 52: Lees un nombre borroso, algo parecido a I* *h*l*, pero no se distingue con claridad.
	defb 0b3h,09ah,09ah,08ch,0dfh,08ah,091h,0dfh,091h,090h,092h,09dh,08dh,09ah,0dfh,09dh	; 2ccc
	defb 090h,08dh,08dh,090h,08ch,090h,0d3h,0dfh,09eh,093h,098h,090h,0dfh,08fh,09eh,08dh	; 2cdc
	defb 09ah,09ch,096h,09bh,090h,0dfh,09eh,0dfh,0b6h,0d5h,0dfh,0d5h,097h,0d5h,093h,0d5h	; 2cec
	defb 0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,091h,090h,0dfh,08ch,09ah,0dfh,09bh,096h,08ch	; 2cfc
	defb 08bh,096h,091h,098h,08ah,09ah,0dfh,09ch,090h,091h,0dfh,09ch,093h,09eh,08dh,096h	; 2d0c
	defb 09bh,09eh,09bh,0d1h,0f5h	; 2d1c
; mensaje 53: pesos
	defb 0dfh,08fh,09ah,08ch,090h,08ch,0f5h	; 2d21
; mensaje 54: . Además c
	defb 0d1h,0dfh,0beh,09bh,09ah,092h,0eah,08ch,0dfh,09ch,0f5h	; 2d28
; mensaje 55: C
	defb 0bch,0f5h	; 2d33
; mensaje 56: reo que ése es mi vaso
	defb 08dh,09ah,090h,0dfh,08eh,08ah,09ah,0dfh,0e9h,08ch,09ah,0dfh,09ah,08ch,0dfh,092h	; 2d35
	defb 096h,0dfh,089h,09eh,08ch,090h,0f5h	; 2d45
; mensaje 57: Das _ al borracho.
	defb 0bbh,09eh,08ch,0dfh,0a0h,0dfh,09eh,093h,0dfh,09dh,090h,08dh,08dh,09eh,09ch,097h	; 2d4c
	defb 090h,0d1h,0f5h	; 2d5c
; mensaje 58: Lo bebe con sonora avidez.
	defb 0b3h,090h,0dfh,09dh,09ah,09dh,09ah,0dfh,09ch,090h,091h,0dfh,08ch,090h,091h,090h	; 2d5f
	defb 08dh,09eh,0dfh,09eh,089h,096h,09bh,09ah,085h,0d1h,0f5h	; 2d6f
; mensaje 59: No. Sólo te vendo lo que hay dentro. ¿Quieres?
	defb 0b1h,090h,0d1h,0dfh,0ach,0e7h,093h,090h,0dfh,08bh,09ah,0dfh,089h,09ah,091h,09bh	; 2d7a
	defb 090h,0dfh,093h,090h,0dfh,08eh,08ah,09ah,0dfh,097h,09eh,086h,0dfh,09bh,09ah,091h	; 2d8a
	defb 08bh,08dh,090h,0d1h,0dfh,0edh,0aeh,08ah,096h,09ah,08dh,09ah,08ch,0c0h,0f5h	; 2d9a
; mensaje 60: está parada junto al mar envidiando la libertad de la olas
	defb 0dfh,09ah,08ch,08bh,0eah,0dfh,08fh,09eh,08dh,09eh,09bh,09eh,0dfh,095h,08ah,091h	; 2da9
	defb 08bh,090h,0dfh,09eh,093h,0dfh,092h,09eh,08dh,0dfh,09ah,091h,089h,096h,09bh,096h	; 2db9
	defb 09eh,091h,09bh,090h,0dfh,093h,09eh,0dfh,093h,096h,09dh,09ah,08dh,08bh,09eh,09bh	; 2dc9
	defb 0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,090h,093h,09eh,08ch,0f5h	; 2dd9
; mensaje 61: ¡No debe Ud. nada!
	defb 0eeh,0b1h,090h,0dfh,09bh,09ah,09dh,09ah,0dfh,0aah,09bh,0d1h,0dfh,091h,09eh,09bh	; 2de5
	defb 09eh,0deh,0f5h	; 2df5
; mensaje 62: Intentas coger _. 
	defb 0b6h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,09ch,090h,098h,09ah,08dh,0dfh,0a0h	; 2df8
	defb 0d1h,0dfh,0f5h	; 2e08
; mensaje 63: para comprar _.
	defb 0dfh,08fh,09eh,08dh,09eh,0dfh,09ch,090h,092h,08fh,08dh,09eh,08dh,0dfh,0a0h,0d1h	; 2e0b
	defb 0f5h	; 2e1b
; mensaje 64: No hay necesidad. 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09ah,09ch,09ah,08ch,096h,09bh,09eh,09bh	; 2e1c
	defb 0d1h,0dfh,0f5h	; 2e2c
; mensaje 65: Compras _, por 
	defb 0bch,090h,092h,08fh,08dh,09eh,08ch,0dfh,0a0h,0d3h,0dfh,08fh,090h,08dh,0dfh,0f5h	; 2e2f
; mensaje 66: Vas a entrar a la Zona II. Necesitas salvar tu posición. ¿Quieres grabarla
	defb 0a9h,09eh,08ch,0dfh,09eh,0dfh,09ah,091h,08bh,08dh,09eh,08dh,0dfh,09eh,0dfh,093h	; 2e3f
	defb 09eh,0dfh,0a5h,090h,091h,09eh,0dfh,0b6h,0b6h,0d1h,0dfh,0b1h,09ah,09ch,09ah,08ch	; 2e4f
	defb 096h,08bh,09eh,08ch,0dfh,08ch,09eh,093h,089h,09eh,08dh,0dfh,08bh,08ah,0dfh,08fh	; 2e5f
	defb 090h,08ch,096h,09ch,096h,0e7h,091h,0d1h,0dfh,0edh,0aeh,08ah,096h,09ah,08dh,09ah	; 2e6f
	defb 08ch,0dfh,098h,08dh,09eh,09dh,09eh,08dh,093h,09eh,0f5h	; 2e7f
; mensaje 67: Tu posición ha sido salvada. ¿Quieres continuar en la Zona I
	defb 0abh,08ah,0dfh,08fh,090h,08ch,096h,09ch,096h,0e7h,091h,0dfh,097h,09eh,0dfh,08ch	; 2e8a
	defb 096h,09bh,090h,0dfh,08ch,09eh,093h,089h,09eh,09bh,09eh,0d1h,0dfh,0edh,0aeh,08ah	; 2e9a
	defb 096h,09ah,08dh,09ah,08ch,0dfh,09ch,090h,091h,08bh,096h,091h,08ah,09eh,08dh,0dfh	; 2eaa
	defb 09ah,091h,0dfh,093h,09eh,0dfh,0a5h,090h,091h,09eh,0dfh,0b6h,0f5h	; 2eba
; mensaje 68: Das el vaso al tabernero. 
	defb 0bbh,09eh,08ch,0dfh,09ah,093h,0dfh,089h,09eh,08ch,090h,0dfh,09eh,093h,0dfh,08bh	; 2ec7
	defb 09eh,09dh,09ah,08dh,091h,09ah,08dh,090h,0d1h,0dfh,0f5h	; 2ed7
; mensaje 69: El vendedor dice: "
	defb 0bah,093h,0dfh,089h,09ah,091h,09bh,09ah,09bh,090h,08dh,0dfh,09bh,096h,09ch,09ah	; 2ee2
	defb 0c5h,0dfh,0ddh,0f5h	; 2ef2
; mensaje 70: Bien... ¿Qué decides?
	defb 0bdh,096h,09ah,091h,0d1h,0d1h,0d1h,0dfh,0edh,0aeh,08ah,0e9h,0dfh,09bh,09ah,09ch	; 2ef6
	defb 096h,09bh,09ah,08ch,0c0h,0f5h	; 2f06
; mensaje 71: Das los 30 pesos a 
	defb 0bbh,09eh,08ch,0dfh,093h,090h,08ch,0dfh,0cch,0cfh,0dfh,08fh,09ah,08ch,090h,08ch	; 2f0c
	defb 0dfh,09eh,0dfh,0f5h	; 2f1c
; mensaje 72: ¡Mire señor! Mercancía buena, bonita y barata
	defb 0eeh,0b2h,096h,08dh,09ah,0dfh,08ch,09ah,0e5h,090h,08dh,0deh,0dfh,0b2h,09ah,08dh	; 2f20
	defb 09ch,09eh,091h,09ch,0e8h,09eh,0dfh,09dh,08ah,09ah,091h,09eh,0d3h,0dfh,09dh,090h	; 2f30
	defb 091h,096h,08bh,09eh,0dfh,086h,0dfh,09dh,09eh,08dh,09eh,08bh,09eh,0f5h	; 2f40
; mensaje 73: 
	defb 0f5h	; 2f4e
; mensaje 74: Entre las inservibles canoas descubres unos pantalones cortos. Son muy viejos y... ¡Están completamente empapados!
	defb 0bah,091h,08bh,08dh,09ah,0dfh,093h,09eh,08ch,0dfh,096h,091h,08ch,09ah,08dh,089h	; 2f4f
	defb 096h,09dh,093h,09ah,08ch,0dfh,09ch,09eh,091h,090h,09eh,08ch,0dfh,09bh,09ah,08ch	; 2f5f
	defb 09ch,08ah,09dh,08dh,09ah,08ch,0dfh,08ah,091h,090h,08ch,0dfh,08fh,09eh,091h,08bh	; 2f6f
	defb 09eh,093h,090h,091h,09ah,08ch,0dfh,09ch,090h,08dh,08bh,090h,08ch,0d1h,0dfh,0ach	; 2f7f
	defb 090h,091h,0dfh,092h,08ah,086h,0dfh,089h,096h,09ah,095h,090h,08ch,0dfh,086h,0d1h	; 2f8f
	defb 0d1h,0d1h,0dfh,0eeh,0bah,08ch,08bh,0eah,091h,0dfh,09ch,090h,092h,08fh,093h,09ah	; 2f9f
	defb 08bh,09eh,092h,09ah,091h,08bh,09ah,0dfh,09ah,092h,08fh,09eh,08fh,09eh,09bh,090h	; 2faf
	defb 08ch,0deh,0f5h	; 2fbf
; mensaje 75: ¡Brrr! Están calados. Qué desagradable sensación en tus tiernas partes.
	defb 0eeh,0bdh,08dh,08dh,08dh,0deh,0dfh,0bah,08ch,08bh,0eah,091h,0dfh,09ch,09eh,093h	; 2fc2
	defb 09eh,09bh,090h,08ch,0d1h,0dfh,0aeh,08ah,0e9h,0dfh,09bh,09ah,08ch,09eh,098h,08dh	; 2fd2
	defb 09eh,09bh,09eh,09dh,093h,09ah,0dfh,08ch,09ah,091h,08ch,09eh,09ch,096h,0e7h,091h	; 2fe2
	defb 0dfh,09ah,091h,0dfh,08bh,08ah,08ch,0dfh,08bh,096h,09ah,08dh,091h,09eh,08ch,0dfh	; 2ff2
	defb 08fh,09eh,08dh,08bh,09ah,08ch,0d1h,0f5h	; 3002
; mensaje 76: Los pones a secar, pero...
	defb 0b3h,090h,08ch,0dfh,08fh,090h,091h,09ah,08ch,0dfh,09eh,0dfh,08ch,09ah,09ch,09eh	; 300a
	defb 08dh,0d3h,0dfh,08fh,09ah,08dh,090h,0d1h,0d1h,0d1h,0f5h	; 301a
; mensaje 77: Al hacer fuerza para sacarles el agua... ¡los desgarras en mil pequeños trozos!
	defb 0beh,093h,0dfh,097h,09eh,09ch,09ah,08dh,0dfh,099h,08ah,09ah,08dh,085h,09eh,0dfh	; 3025
	defb 08fh,09eh,08dh,09eh,0dfh,08ch,09eh,09ch,09eh,08dh,093h,09ah,08ch,0dfh,09ah,093h	; 3035
	defb 0dfh,09eh,098h,08ah,09eh,0d1h,0d1h,0d1h,0dfh,0eeh,093h,090h,08ch,0dfh,09bh,09ah	; 3045
	defb 08ch,098h,09eh,08dh,08dh,09eh,08ch,0dfh,09ah,091h,0dfh,092h,096h,093h,0dfh,08fh	; 3055
	defb 09ah,08eh,08ah,09ah,0e5h,090h,08ch,0dfh,08bh,08dh,090h,085h,090h,08ch,0deh,0f5h	; 3065
; mensaje 78: Al subir la marea, las olas arrastran un pesado barril hasta la playa.
	defb 0beh,093h,0dfh,08ch,08ah,09dh,096h,08dh,0dfh,093h,09eh,0dfh,092h,09eh,08dh,09ah	; 3075
	defb 09eh,0d3h,0dfh,093h,09eh,08ch,0dfh,090h,093h,09eh,08ch,0dfh,09eh,08dh,08dh,09eh	; 3085
	defb 08ch,08bh,08dh,09eh,091h,0dfh,08ah,091h,0dfh,08fh,09ah,08ch,09eh,09bh,090h,0dfh	; 3095
	defb 09dh,09eh,08dh,08dh,096h,093h,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,093h,09eh,0dfh	; 30a5
	defb 08fh,093h,09eh,086h,09eh,0d1h,0f5h	; 30b5
; mensaje 79: Usas _. Con un fuerte chasquido de madera rota logras abrir 
	defb 0aah,08ch,09eh,08ch,0dfh,0a0h,0d1h,0dfh,0bch,090h,091h,0dfh,08ah,091h,0dfh,099h	; 30bc
	defb 08ah,09ah,08dh,08bh,09ah,0dfh,09ch,097h,09eh,08ch,08eh,08ah,096h,09bh,090h,0dfh	; 30cc
	defb 09bh,09ah,0dfh,092h,09eh,09bh,09ah,08dh,09eh,0dfh,08dh,090h,08bh,09eh,0dfh,093h	; 30dc
	defb 090h,098h,08dh,09eh,08ch,0dfh,09eh,09dh,08dh,096h,08dh,0dfh,0f5h	; 30ec
; mensaje 80: Está hecho de madera de teca, una de las más duras que existen. Tendrás que forzarlo con algo más fuerte.
	defb 0bah,08ch,08bh,0eah,0dfh,097h,09ah,09ch,097h,090h,0dfh,09bh,09ah,0dfh,092h,09eh	; 30f9
	defb 09bh,09ah,08dh,09eh,0dfh,09bh,09ah,0dfh,08bh,09ah,09ch,09eh,0d3h,0dfh,08ah,091h	; 3109
	defb 09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,092h,0eah,08ch,0dfh,09bh,08ah,08dh	; 3119
	defb 09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,09ah,087h,096h,08ch,08bh,09ah,091h,0d1h,0dfh	; 3129
	defb 0abh,09ah,091h,09bh,08dh,0eah,08ch,0dfh,08eh,08ah,09ah,0dfh,099h,090h,08dh,085h	; 3139
	defb 09eh,08dh,093h,090h,0dfh,09ch,090h,091h,0dfh,09eh,093h,098h,090h,0dfh,092h,0eah	; 3149
	defb 08ch,0dfh,099h,08ah,09ah,08dh,08bh,09ah,0d1h,0f5h	; 3159
; mensaje 81: Al manipular el húmedo y salado paquete, te das cuenta de que se trata de... ¡Fajos de billetes! Sin duda, beneficio de algún contrabando.
; Por desgracia, están mojados y se deshacen en tus manos, quedándote tan sólo con los pocos pesos mejicanos que resistieron la humedad.
	defb 0beh,093h,0dfh,092h,09eh,091h,096h,08fh,08ah,093h,09eh,08dh,0dfh,09ah,093h,0dfh	; 3163
	defb 097h,0e6h,092h,09ah,09bh,090h,0dfh,086h,0dfh,08ch,09eh,093h,09eh,09bh,090h,0dfh	; 3173
	defb 08fh,09eh,08eh,08ah,09ah,08bh,09ah,0d3h,0dfh,08bh,09ah,0dfh,09bh,09eh,08ch,0dfh	; 3183
	defb 09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,0dfh,08eh,08ah,09ah,0dfh,08ch,09ah	; 3193
	defb 0dfh,08bh,08dh,09eh,08bh,09eh,0dfh,09bh,09ah,0d1h,0d1h,0d1h,0dfh,0eeh,0b9h,09eh	; 31a3
	defb 095h,090h,08ch,0dfh,09bh,09ah,0dfh,09dh,096h,093h,093h,09ah,08bh,09ah,08ch,0deh	; 31b3
	defb 0dfh,0ach,096h,091h,0dfh,09bh,08ah,09bh,09eh,0d3h,0dfh,09dh,09ah,091h,09ah,099h	; 31c3
	defb 096h,09ch,096h,090h,0dfh,09bh,09ah,0dfh,09eh,093h,098h,0e6h,091h,0dfh,09ch,090h	; 31d3
	defb 091h,08bh,08dh,09eh,09dh,09eh,091h,09bh,090h,0d1h,0dfh,0afh,090h,08dh,0dfh,09bh	; 31e3
	defb 09ah,08ch,098h,08dh,09eh,09ch,096h,09eh,0d3h,0dfh,09ah,08ch,08bh,0eah,091h,0dfh	; 31f3
	defb 092h,090h,095h,09eh,09bh,090h,08ch,0dfh,086h,0dfh,08ch,09ah,0dfh,09bh,09ah,08ch	; 3203
	defb 097h,09eh,09ch,09ah,091h,0dfh,09ah,091h,0dfh,08bh,08ah,08ch,0dfh,092h,09eh,091h	; 3213
	defb 090h,08ch,0d3h,0dfh,08eh,08ah,09ah,09bh,0eah,091h,09bh,090h,08bh,09ah,0dfh,08bh	; 3223
	defb 09eh,091h,0dfh,08ch,0e7h,093h,090h,0dfh,09ch,090h,091h,0dfh,093h,090h,08ch,0dfh	; 3233
	defb 08fh,090h,09ch,090h,08ch,0dfh,08fh,09ah,08ch,090h,08ch,0dfh,092h,09ah,095h,096h	; 3243
	defb 09ch,09eh,091h,090h,08ch,0dfh,08eh,08ah,09ah,0dfh,08dh,09ah,08ch,096h,08ch,08bh	; 3253
	defb 096h,09ah,08dh,090h,091h,0dfh,093h,09eh,0dfh,097h,08ah,092h,09ah,09bh,09eh,09bh	; 3263
	defb 0d1h,0f5h	; 3273
; mensaje 82: ¡Ojalá pudiera salir de ésta miseria!
	defb 0eeh,0b0h,095h,09eh,093h,0eah,0dfh,08fh,08ah,09bh,096h,09ah,08dh,09eh,0dfh,08ch	; 3275
	defb 09eh,093h,096h,08dh,0dfh,09bh,09ah,0dfh,0e9h,08ch,08bh,09eh,0dfh,092h,096h,08ch	; 3285
	defb 09ah,08dh,096h,09eh,0deh,0f5h	; 3295
; mensaje 83: El cura se acerca y, conmovido por tu piedad, te absuelve.
	defb 0bah,093h,0dfh,09ch,08ah,08dh,09eh,0dfh,08ch,09ah,0dfh,09eh,09ch,09ah,08dh,09ch	; 329b
	defb 09eh,0dfh,086h,0d3h,0dfh,09ch,090h,091h,092h,090h,089h,096h,09bh,090h,0dfh,08fh	; 32ab
	defb 090h,08dh,0dfh,08bh,08ah,0dfh,08fh,096h,09ah,09bh,09eh,09bh,0d3h,0dfh,08bh,09ah	; 32bb
	defb 0dfh,09eh,09dh,08ch,08ah,09ah,093h,089h,09ah,0d1h,0f5h	; 32cb
; mensaje 84: Eres muy religioso... ¿Deseas ingresar en la orden?
	defb 0bah,08dh,09ah,08ch,0dfh,092h,08ah,086h,0dfh,08dh,09ah,093h,096h,098h,096h,090h	; 32d6
	defb 08ch,090h,0d1h,0d1h,0d1h,0dfh,0edh,0bbh,09ah,08ch,09ah,09eh,08ch,0dfh,096h,091h	; 32e6
	defb 098h,08dh,09ah,08ch,09eh,08dh,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,090h,08dh,09bh	; 32f6
	defb 09ah,091h,0c0h,0f5h	; 3306
; mensaje 85: ¡Hombre, muchas gracias! Hace mucho tiempo que se me había extraviado
	defb 0eeh,0b7h,090h,092h,09dh,08dh,09ah,0d3h,0dfh,092h,08ah,09ch,097h,09eh,08ch,0dfh	; 330a
	defb 098h,08dh,09eh,09ch,096h,09eh,08ch,0deh,0dfh,0b7h,09eh,09ch,09ah,0dfh,092h,08ah	; 331a
	defb 09ch,097h,090h,0dfh,08bh,096h,09ah,092h,08fh,090h,0dfh,08eh,08ah,09ah,0dfh,08ch	; 332a
	defb 09ah,0dfh,092h,09ah,0dfh,097h,09eh,09dh,0e8h,09eh,0dfh,09ah,087h,08bh,08dh,09eh	; 333a
	defb 089h,096h,09eh,09bh,090h,0f5h	; 334a
; mensaje 86: No gracias, si quieres donar algo a ésta pobre comunidad, pónlo en el cepillo
	defb 0b1h,090h,0dfh,098h,08dh,09eh,09ch,096h,09eh,08ch,0d3h,0dfh,08ch,096h,0dfh,08eh	; 3350
	defb 08ah,096h,09ah,08dh,09ah,08ch,0dfh,09bh,090h,091h,09eh,08dh,0dfh,09eh,093h,098h	; 3360
	defb 090h,0dfh,09eh,0dfh,0e9h,08ch,08bh,09eh,0dfh,08fh,090h,09dh,08dh,09ah,0dfh,09ch	; 3370
	defb 090h,092h,08ah,091h,096h,09bh,09eh,09bh,0d3h,0dfh,08fh,0e7h,091h,093h,090h,0dfh	; 3380
	defb 09ah,091h,0dfh,09ah,093h,0dfh,09ch,09ah,08fh,096h,093h,093h,090h,0f5h	; 3390
; mensaje 87: Gracias, pareces estar cansado y hambriento, sígueme y lo solucionaremos
	defb 0b8h,08dh,09eh,09ch,096h,09eh,08ch,0d3h,0dfh,08fh,09eh,08dh,09ah,09ch,09ah,08ch	; 339e
	defb 0dfh,09ah,08ch,08bh,09eh,08dh,0dfh,09ch,09eh,091h,08ch,09eh,09bh,090h,0dfh,086h	; 33ae
	defb 0dfh,097h,09eh,092h,09dh,08dh,096h,09ah,091h,08bh,090h,0d3h,0dfh,08ch,0e8h,098h	; 33be
	defb 08ah,09ah,092h,09ah,0dfh,086h,0dfh,093h,090h,0dfh,08ch,090h,093h,08ah,09ch,096h	; 33ce
	defb 090h,091h,09eh,08dh,09ah,092h,090h,08ch,0f5h	; 33de
; mensaje 88: El cura dice: "
	defb 0bah,093h,0dfh,09ch,08ah,08dh,09eh,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 33e7
; mensaje 89: ¡Amén!
	defb 0eeh,0beh,092h,0e9h,091h,0deh,0f5h	; 33f7
; mensaje 90: El cura, caminando mucho mejor gracias a su bastón, se va hacia el este y entra en la sacristía.
	defb 0bah,093h,0dfh,09ch,08ah,08dh,09eh,0d3h,0dfh,09ch,09eh,092h,096h,091h,09eh,091h	; 33fe
	defb 09bh,090h,0dfh,092h,08ah,09ch,097h,090h,0dfh,092h,09ah,095h,090h,08dh,0dfh,098h	; 340e
	defb 08dh,09eh,09ch,096h,09eh,08ch,0dfh,09eh,0dfh,08ch,08ah,0dfh,09dh,09eh,08ch,08bh	; 341e
	defb 0e7h,091h,0d3h,0dfh,08ch,09ah,0dfh,089h,09eh,0dfh,097h,09eh,09ch,096h,09eh,0dfh	; 342e
	defb 09ah,093h,0dfh,09ah,08ch,08bh,09ah,0dfh,086h,0dfh,09ah,091h,08bh,08dh,09eh,0dfh	; 343e
	defb 09ah,091h,0dfh,093h,09eh,0dfh,08ch,09eh,09ch,08dh,096h,08ch,08bh,0e8h,09eh,0d1h	; 344e
	defb 0f5h	; 345e
; mensaje 91: Metes un peso en el cepillo.
	defb 0b2h,09ah,08bh,09ah,08ch,0dfh,08ah,091h,0dfh,08fh,09ah,08ch,090h,0dfh,09ah,091h	; 345f
	defb 0dfh,09ah,093h,0dfh,09ch,09ah,08fh,096h,093h,093h,090h,0d1h,0f5h	; 346f
; mensaje 92: el cepillo.
	defb 09ah,093h,0dfh,09ch,09ah,08fh,096h,093h,093h,090h,0d1h,0f5h	; 347c
; mensaje 93: Poco a poco te vas dando cuenta de que terminarás tus dias en ésta maloliente celda. ¡Y aquí no hay carcelero ni ladrillo suelto en la pared!
	defb 0afh,090h,09ch,090h,0dfh,09eh,0dfh,08fh,090h,09ch,090h,0dfh,08bh,09ah,0dfh,089h	; 3488
	defb 09eh,08ch,0dfh,09bh,09eh,091h,09bh,090h,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh	; 3498
	defb 09bh,09ah,0dfh,08eh,08ah,09ah,0dfh,08bh,09ah,08dh,092h,096h,091h,09eh,08dh,0eah	; 34a8
	defb 08ch,0dfh,08bh,08ah,08ch,0dfh,09bh,096h,09eh,08ch,0dfh,09ah,091h,0dfh,0e9h,08ch	; 34b8
	defb 08bh,09eh,0dfh,092h,09eh,093h,090h,093h,096h,09ah,091h,08bh,09ah,0dfh,09ch,09ah	; 34c8
	defb 093h,09bh,09eh,0d1h,0dfh,0eeh,0a6h,0dfh,09eh,08eh,08ah,0e8h,0dfh,091h,090h,0dfh	; 34d8
	defb 097h,09eh,086h,0dfh,09ch,09eh,08dh,09ch,09ah,093h,09ah,08dh,090h,0dfh,091h,096h	; 34e8
	defb 0dfh,093h,09eh,09bh,08dh,096h,093h,093h,090h,0dfh,08ch,08ah,09ah,093h,08bh,090h	; 34f8
	defb 0dfh,09ah,091h,0dfh,093h,09eh,0dfh,08fh,09eh,08dh,09ah,09bh,0deh,0f5h	; 3508
; mensaje 94: Has ofendido a la puritana gente del pueblo. Se reunen acalorados y piensan lincharte. Te salva la intervención del cura y te llevan a la
; cárcel 
	defb 0b7h,09eh,08ch,0dfh,090h,099h,09ah,091h,09bh,096h,09bh,090h,0dfh,09eh,0dfh,093h	; 3516
	defb 09eh,0dfh,08fh,08ah,08dh,096h,08bh,09eh,091h,09eh,0dfh,098h,09ah,091h,08bh,09ah	; 3526
	defb 0dfh,09bh,09ah,093h,0dfh,08fh,08ah,09ah,09dh,093h,090h,0d1h,0dfh,0ach,09ah,0dfh	; 3536
	defb 08dh,09ah,08ah,091h,09ah,091h,0dfh,09eh,09ch,09eh,093h,090h,08dh,09eh,09bh,090h	; 3546
	defb 08ch,0dfh,086h,0dfh,08fh,096h,09ah,091h,08ch,09eh,091h,0dfh,093h,096h,091h,09ch	; 3556
	defb 097h,09eh,08dh,08bh,09ah,0d1h,0dfh,0abh,09ah,0dfh,08ch,09eh,093h,089h,09eh,0dfh	; 3566
	defb 093h,09eh,0dfh,096h,091h,08bh,09ah,08dh,089h,09ah,091h,09ch,096h,0e7h,091h,0dfh	; 3576
	defb 09bh,09ah,093h,0dfh,09ch,08ah,08dh,09eh,0dfh,086h,0dfh,08bh,09ah,0dfh,093h,093h	; 3586
	defb 09ah,089h,09eh,091h,0dfh,09eh,0dfh,093h,09eh,0dfh,09ch,0eah,08dh,09ch,09ah,093h	; 3596
	defb 0dfh,0f5h	; 35a6
; mensaje 95: mientras uno de los habitantes dice: "No queremos pervertidos en nuestro pueblo".
	defb 092h,096h,09ah,091h,08bh,08dh,09eh,08ch,0dfh,08ah,091h,090h,0dfh,09bh,09ah,0dfh	; 35a8
	defb 093h,090h,08ch,0dfh,097h,09eh,09dh,096h,08bh,09eh,091h,08bh,09ah,08ch,0dfh,09bh	; 35b8
	defb 096h,09ch,09ah,0c5h,0dfh,0ddh,0b1h,090h,0dfh,08eh,08ah,09ah,08dh,09ah,092h,090h	; 35c8
	defb 08ch,0dfh,08fh,09ah,08dh,089h,09ah,08dh,08bh,096h,09bh,090h,08ch,0dfh,09ah,091h	; 35d8
	defb 0dfh,091h,08ah,09ah,08ch,08bh,08dh,090h,0dfh,08fh,08ah,09ah,09dh,093h,090h,0ddh	; 35e8
	defb 0d1h,0f5h	; 35f8
; mensaje 96: Es una fuerte caja de madera con una hendidura en la parte superior.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,099h,08ah,09ah,08dh,08bh,09ah,0dfh,09ch,09eh	; 35fa
	defb 095h,09eh,0dfh,09bh,09ah,0dfh,092h,09eh,09bh,09ah,08dh,09eh,0dfh,09ch,090h,091h	; 360a
	defb 0dfh,08ah,091h,09eh,0dfh,097h,09ah,091h,09bh,096h,09bh,08ah,08dh,09eh,0dfh,09ah	; 361a
	defb 091h,0dfh,093h,09eh,0dfh,08fh,09eh,08dh,08bh,09ah,0dfh,08ch,08ah,08fh,09ah,08dh	; 362a
	defb 096h,090h,08dh,0d1h,0f5h	; 363a
; mensaje 97: Prepararé uno de los más famosos platos de la isla... ¡El cocido Cozumelano! A ver si lo tengo todo... ¡Lo siento! Me falta el fruto más
; importante...
	defb 0afh,08dh,09ah,08fh,09eh,08dh,09eh,08dh,0e9h,0dfh,08ah,091h,090h,0dfh,09bh,09ah	; 363f
	defb 0dfh,093h,090h,08ch,0dfh,092h,0eah,08ch,0dfh,099h,09eh,092h,090h,08ch,090h,08ch	; 364f
	defb 0dfh,08fh,093h,09eh,08bh,090h,08ch,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,096h,08ch	; 365f
	defb 093h,09eh,0d1h,0d1h,0d1h,0dfh,0eeh,0bah,093h,0dfh,09ch,090h,09ch,096h,09bh,090h	; 366f
	defb 0dfh,0bch,090h,085h,08ah,092h,09ah,093h,09eh,091h,090h,0deh,0dfh,0beh,0dfh,089h	; 367f
	defb 09ah,08dh,0dfh,08ch,096h,0dfh,093h,090h,0dfh,08bh,09ah,091h,098h,090h,0dfh,08bh	; 368f
	defb 090h,09bh,090h,0d1h,0d1h,0d1h,0dfh,0eeh,0b3h,090h,0dfh,08ch,096h,09ah,091h,08bh	; 369f
	defb 090h,0deh,0dfh,0b2h,09ah,0dfh,099h,09eh,093h,08bh,09eh,0dfh,09ah,093h,0dfh,099h	; 36af
	defb 08dh,08ah,08bh,090h,0dfh,092h,0eah,08ch,0dfh,096h,092h,08fh,090h,08dh,08bh,09eh	; 36bf
	defb 091h,08bh,09ah,0d1h,0d1h,0d1h,0f5h	; 36cf
; mensaje 98: Prepara una especie de guisado de carne de iguana al que añade diversas verduras y el aguacate. Luego te ofrece sonriendo la dudosa mezcla.
	defb 0afh,08dh,09ah,08fh,09eh,08dh,09eh,0dfh,08ah,091h,09eh,0dfh,09ah,08ch,08fh,09ah	; 36d6
	defb 09ch,096h,09ah,0dfh,09bh,09ah,0dfh,098h,08ah,096h,08ch,09eh,09bh,090h,0dfh,09bh	; 36e6
	defb 09ah,0dfh,09ch,09eh,08dh,091h,09ah,0dfh,09bh,09ah,0dfh,096h,098h,08ah,09eh,091h	; 36f6
	defb 09eh,0dfh,09eh,093h,0dfh,08eh,08ah,09ah,0dfh,09eh,0e5h,09eh,09bh,09ah,0dfh,09bh	; 3706
	defb 096h,089h,09ah,08dh,08ch,09eh,08ch,0dfh,089h,09ah,08dh,09bh,08ah,08dh,09eh,08ch	; 3716
	defb 0dfh,086h,0dfh,09ah,093h,0dfh,09eh,098h,08ah,09eh,09ch,09eh,08bh,09ah,0d1h,0dfh	; 3726
	defb 0b3h,08ah,09ah,098h,090h,0dfh,08bh,09ah,0dfh,090h,099h,08dh,09ah,09ch,09ah,0dfh	; 3736
	defb 08ch,090h,091h,08dh,096h,09ah,091h,09bh,090h,0dfh,093h,09eh,0dfh,09bh,08ah,09bh	; 3746
	defb 090h,08ch,09eh,0dfh,092h,09ah,085h,09ch,093h,09eh,0d1h,0f5h	; 3756
; mensaje 99: Con precaución tomas una cucharadita. ¡Está riquísimo! En un santiamén das cuenta del cocido. Saciado tu apetito, le cuentas al párroco tus
; aventuras mientras él escribe una carta.
	defb 0bch,090h,091h,0dfh,08fh,08dh,09ah,09ch,09eh,08ah,09ch,096h,0e7h,091h,0dfh,08bh	; 3762
	defb 090h,092h,09eh,08ch,0dfh,08ah,091h,09eh,0dfh,09ch,08ah,09ch,097h,09eh,08dh,09eh	; 3772
	defb 09bh,096h,08bh,09eh,0d1h,0dfh,0eeh,0bah,08ch,08bh,0eah,0dfh,08dh,096h,08eh,08ah	; 3782
	defb 0e8h,08ch,096h,092h,090h,0deh,0dfh,0bah,091h,0dfh,08ah,091h,0dfh,08ch,09eh,091h	; 3792
	defb 08bh,096h,09eh,092h,0e9h,091h,0dfh,09bh,09eh,08ch,0dfh,09ch,08ah,09ah,091h,08bh	; 37a2
	defb 09eh,0dfh,09bh,09ah,093h,0dfh,09ch,090h,09ch,096h,09bh,090h,0d1h,0dfh,0ach,09eh	; 37b2
	defb 09ch,096h,09eh,09bh,090h,0dfh,08bh,08ah,0dfh,09eh,08fh,09ah,08bh,096h,08bh,090h	; 37c2
	defb 0d3h,0dfh,093h,09ah,0dfh,09ch,08ah,09ah,091h,08bh,09eh,08ch,0dfh,09eh,093h,0dfh	; 37d2
	defb 08fh,0eah,08dh,08dh,090h,09ch,090h,0dfh,08bh,08ah,08ch,0dfh,09eh,089h,09ah,091h	; 37e2
	defb 08bh,08ah,08dh,09eh,08ch,0dfh,092h,096h,09ah,091h,08bh,08dh,09eh,08ch,0dfh,0e9h	; 37f2
	defb 093h,0dfh,09ah,08ch,09ch,08dh,096h,09dh,09ah,0dfh,08ah,091h,09eh,0dfh,09ch,09eh	; 3802
	defb 08dh,08bh,09eh,0d1h,0f5h	; 3812
; mensaje 100: Tras retirar los platos vacíos, el cura dice: "Tengo un sabio amigo que te puede ayudar a salir de aquí, llévale esta interesante carta".
	defb 0abh,08dh,09eh,08ch,0dfh,08dh,09ah,08bh,096h,08dh,09eh,08dh,0dfh,093h,090h,08ch	; 3817
	defb 0dfh,08fh,093h,09eh,08bh,090h,08ch,0dfh,089h,09eh,09ch,0e8h,090h,08ch,0d3h,0dfh	; 3827
	defb 09ah,093h,0dfh,09ch,08ah,08dh,09eh,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0abh	; 3837
	defb 09ah,091h,098h,090h,0dfh,08ah,091h,0dfh,08ch,09eh,09dh,096h,090h,0dfh,09eh,092h	; 3847
	defb 096h,098h,090h,0dfh,08eh,08ah,09ah,0dfh,08bh,09ah,0dfh,08fh,08ah,09ah,09bh,09ah	; 3857
	defb 0dfh,09eh,086h,08ah,09bh,09eh,08dh,0dfh,09eh,0dfh,08ch,09eh,093h,096h,08dh,0dfh	; 3867
	defb 09bh,09ah,0dfh,09eh,08eh,08ah,0e8h,0d3h,0dfh,093h,093h,0e9h,089h,09eh,093h,09ah	; 3877
	defb 0dfh,09ah,08ch,08bh,09eh,0dfh,096h,091h,08bh,09ah,08dh,09ah,08ch,09eh,091h,08bh	; 3887
	defb 09ah,0dfh,09ch,09eh,08dh,08bh,09eh,0ddh,0d1h,0f5h	; 3897
; mensaje 101: Mientras estás con la jóven ves, por el rabillo del ojo, que un cura se acerca paseando distraído, pero al veros, se aleja confuso.
	defb 0b2h,096h,09ah,091h,08bh,08dh,09eh,08ch,0dfh,09ah,08ch,08bh,0eah,08ch,0dfh,09ch	; 38a1
	defb 090h,091h,0dfh,093h,09eh,0dfh,095h,0e7h,089h,09ah,091h,0dfh,089h,09ah,08ch,0d3h	; 38b1
	defb 0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,08dh,09eh,09dh,096h,093h,093h,090h,0dfh	; 38c1
	defb 09bh,09ah,093h,0dfh,090h,095h,090h,0d3h,0dfh,08eh,08ah,09ah,0dfh,08ah,091h,0dfh	; 38d1
	defb 09ch,08ah,08dh,09eh,0dfh,08ch,09ah,0dfh,09eh,09ch,09ah,08dh,09ch,09eh,0dfh,08fh	; 38e1
	defb 09eh,08ch,09ah,09eh,091h,09bh,090h,0dfh,09bh,096h,08ch,08bh,08dh,09eh,0e8h,09bh	; 38f1
	defb 090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,09eh,093h,0dfh,089h,09ah,08dh,090h,08ch	; 3901
	defb 0d3h,0dfh,08ch,09ah,0dfh,09eh,093h,09ah,095h,09eh,0dfh,09ch,090h,091h,099h,08ah	; 3911
	defb 08ch,090h,0d1h,0f5h	; 3921
; mensaje 102: por ladrón y sacrílego.
	defb 08fh,090h,08dh,0dfh,093h,09eh,09bh,08dh,0e7h,091h,0dfh,086h,0dfh,08ch,09eh,09ch	; 3925
	defb 08dh,0e8h,093h,09ah,098h,090h,0d1h,0f5h	; 3935
; mensaje 103: Todo en éste sitio está medio podrido por la acción corrosiva del mar y del tiempo.
	defb 0abh,090h,09bh,090h,0dfh,09ah,091h,0dfh,0e9h,08ch,08bh,09ah,0dfh,08ch,096h,08bh	; 393d
	defb 096h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,092h,09ah,09bh,096h,090h,0dfh,08fh,090h	; 394d
	defb 09bh,08dh,096h,09bh,090h,0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh,09eh,09ch,09ch	; 395d
	defb 096h,0e7h,091h,0dfh,09ch,090h,08dh,08dh,090h,08ch,096h,089h,09eh,0dfh,09bh,09ah	; 396d
	defb 093h,0dfh,092h,09eh,08dh,0dfh,086h,0dfh,09bh,09ah,093h,0dfh,08bh,096h,09ah,092h	; 397d
	defb 08fh,090h,0d1h,0f5h	; 398d
; mensaje 104: El mar Caribe está hoy bastante picado.
	defb 0bah,093h,0dfh,092h,09eh,08dh,0dfh,0bch,09eh,08dh,096h,09dh,09ah,0dfh,09ah,08ch	; 3991
	defb 08bh,0eah,0dfh,097h,090h,086h,0dfh,09dh,09eh,08ch,08bh,09eh,091h,08bh,09ah,0dfh	; 39a1
	defb 08fh,096h,09ch,09eh,09bh,090h,0d1h,0f5h	; 39b1
; mensaje 105: Aunque es bastante pobre, muestra el típico y digno estilo colonial.
	defb 0beh,08ah,091h,08eh,08ah,09ah,0dfh,09ah,08ch,0dfh,09dh,09eh,08ch,08bh,09eh,091h	; 39b9
	defb 08bh,09ah,0dfh,08fh,090h,09dh,08dh,09ah,0d3h,0dfh,092h,08ah,09ah,08ch,08bh,08dh	; 39c9
	defb 09eh,0dfh,09ah,093h,0dfh,08bh,0e8h,08fh,096h,09ch,090h,0dfh,086h,0dfh,09bh,096h	; 39d9
	defb 098h,091h,090h,0dfh,09ah,08ch,08bh,096h,093h,090h,0dfh,09ch,090h,093h,090h,091h	; 39e9
	defb 096h,09eh,093h,0d1h,0f5h	; 39f9
; mensaje 106: Está muy alto, desde éste ángulo sólo ves una solitaria nube.
	defb 0bah,08ch,08bh,0eah,0dfh,092h,08ah,086h,0dfh,09eh,093h,08bh,090h,0d3h,0dfh,09bh	; 39fe
	defb 09ah,08ch,09bh,09ah,0dfh,0e9h,08ch,08bh,09ah,0dfh,0eah,091h,098h,08ah,093h,090h	; 3a0e
	defb 0dfh,08ch,0e7h,093h,090h,0dfh,089h,09ah,08ch,0dfh,08ah,091h,09eh,0dfh,08ch,090h	; 3a1e
	defb 093h,096h,08bh,09eh,08dh,096h,09eh,0dfh,091h,08ah,09dh,09ah,0d1h,0f5h	; 3a2e
; mensaje 107: Es un antiguo mapa que muestra toda la región del Yucatán.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09eh,091h,08bh,096h,098h,08ah,090h,0dfh,092h,09eh	; 3a3c
	defb 08fh,09eh,0dfh,08eh,08ah,09ah,0dfh,092h,08ah,09ah,08ch,08bh,08dh,09eh,0dfh,08bh	; 3a4c
	defb 090h,09bh,09eh,0dfh,093h,09eh,0dfh,08dh,09ah,098h,096h,0e7h,091h,0dfh,09bh,09ah	; 3a5c
	defb 093h,0dfh,0a6h,08ah,09ch,09eh,08bh,0eah,091h,0d1h,0f5h	; 3a6c
; mensaje 108: Tiene un escueto letrero que dice "TOCAR ANTES DE ENTRAR".
	defb 0abh,096h,09ah,091h,09ah,0dfh,08ah,091h,0dfh,09ah,08ch,09ch,08ah,09ah,08bh,090h	; 3a77
	defb 0dfh,093h,09ah,08bh,08dh,09ah,08dh,090h,0dfh,08eh,08ah,09ah,0dfh,09bh,096h,09ch	; 3a87
	defb 09ah,0dfh,0ddh,0abh,0b0h,0bch,0beh,0adh,0dfh,0beh,0b1h,0abh,0bah,0ach,0dfh,0bbh	; 3a97
	defb 0bah,0dfh,0bah,0b1h,0abh,0adh,0beh,0adh,0ddh,0d1h,0f5h	; 3aa7
; mensaje 109: El maestro dice: "
	defb 0bah,093h,0dfh,092h,09eh,09ah,08ch,08bh,08dh,090h,0dfh,09bh,096h,09ch,09ah,0c5h	; 3ab2
	defb 0dfh,0ddh,0f5h	; 3ac2
; mensaje 110: Una seca voz dice: "Entreee".
	defb 0aah,091h,09eh,0dfh,08ch,09ah,09ch,09eh,0dfh,089h,090h,085h,0dfh,09bh,096h,09ch	; 3ac5
	defb 09ah,0c5h,0dfh,0ddh,0bah,091h,08bh,08dh,09ah,09ah,09ah,0ddh,0d1h,0f5h	; 3ad5
; mensaje 111: Siento un especial disgusto por la gente ignorante y maleducada, por favor, abandone éste templo de sabiduría
	defb 0ach,096h,09ah,091h,08bh,090h,0dfh,08ah,091h,0dfh,09ah,08ch,08fh,09ah,09ch,096h	; 3ae3
	defb 09eh,093h,0dfh,09bh,096h,08ch,098h,08ah,08ch,08bh,090h,0dfh,08fh,090h,08dh,0dfh	; 3af3
	defb 093h,09eh,0dfh,098h,09ah,091h,08bh,09ah,0dfh,096h,098h,091h,090h,08dh,09eh,091h	; 3b03
	defb 08bh,09ah,0dfh,086h,0dfh,092h,09eh,093h,09ah,09bh,08ah,09ch,09eh,09bh,09eh,0d3h	; 3b13
	defb 0dfh,08fh,090h,08dh,0dfh,099h,09eh,089h,090h,08dh,0d3h,0dfh,09eh,09dh,09eh,091h	; 3b23
	defb 09bh,090h,091h,09ah,0dfh,0e9h,08ch,08bh,09ah,0dfh,08bh,09ah,092h,08fh,093h,090h	; 3b33
	defb 0dfh,09bh,09ah,0dfh,08ch,09eh,09dh,096h,09bh,08ah,08dh,0e8h,09eh,0f5h	; 3b43
; mensaje 112: Buenos dias, joven forastero, ya me habian hablado de usted
	defb 0bdh,08ah,09ah,091h,090h,08ch,0dfh,09bh,096h,09eh,08ch,0d3h,0dfh,095h,090h,089h	; 3b51
	defb 09ah,091h,0dfh,099h,090h,08dh,09eh,08ch,08bh,09ah,08dh,090h,0d3h,0dfh,086h,09eh	; 3b61
	defb 0dfh,092h,09ah,0dfh,097h,09eh,09dh,096h,09eh,091h,0dfh,097h,09eh,09dh,093h,09eh	; 3b71
	defb 09bh,090h,0dfh,09bh,09ah,0dfh,08ah,08ch,08bh,09ah,09bh,0f5h	; 3b81
; mensaje 113: Hola Zyanya, ¿Cómo estás?
	defb 0b7h,090h,093h,09eh,0dfh,0a5h,086h,09eh,091h,086h,09eh,0d3h,0dfh,0edh,0bch,0e7h	; 3b8d
	defb 092h,090h,0dfh,09ah,08ch,08bh,0eah,08ch,0c0h,0f5h	; 3b9d
; mensaje 114: Parece usted una persona inteligente y capaz de apreciar mis experimentos sobre la excesiva riqueza grasa de algunos frutos tropicales. Es
; esencial huir de ellos para vivir largo y tendido, por ejemplo, yo mismo, pese al hambre que ahora mismo me corroe, nunca los tomaría
	defb 0afh,09eh,08dh,09ah,09ch,09ah,0dfh,08ah,08ch,08bh,09ah,09bh,0dfh,08ah,091h,09eh	; 3ba7
	defb 0dfh,08fh,09ah,08dh,08ch,090h,091h,09eh,0dfh,096h,091h,08bh,09ah,093h,096h,098h	; 3bb7
	defb 09ah,091h,08bh,09ah,0dfh,086h,0dfh,09ch,09eh,08fh,09eh,085h,0dfh,09bh,09ah,0dfh	; 3bc7
	defb 09eh,08fh,08dh,09ah,09ch,096h,09eh,08dh,0dfh,092h,096h,08ch,0dfh,09ah,087h,08fh	; 3bd7
	defb 09ah,08dh,096h,092h,09ah,091h,08bh,090h,08ch,0dfh,08ch,090h,09dh,08dh,09ah,0dfh	; 3be7
	defb 093h,09eh,0dfh,09ah,087h,09ch,09ah,08ch,096h,089h,09eh,0dfh,08dh,096h,08eh,08ah	; 3bf7
	defb 09ah,085h,09eh,0dfh,098h,08dh,09eh,08ch,09eh,0dfh,09bh,09ah,0dfh,09eh,093h,098h	; 3c07
	defb 08ah,091h,090h,08ch,0dfh,099h,08dh,08ah,08bh,090h,08ch,0dfh,08bh,08dh,090h,08fh	; 3c17
	defb 096h,09ch,09eh,093h,09ah,08ch,0d1h,0dfh,0bah,08ch,0dfh,09ah,08ch,09ah,091h,09ch	; 3c27
	defb 096h,09eh,093h,0dfh,097h,08ah,096h,08dh,0dfh,09bh,09ah,0dfh,09ah,093h,093h,090h	; 3c37
	defb 08ch,0dfh,08fh,09eh,08dh,09eh,0dfh,089h,096h,089h,096h,08dh,0dfh,093h,09eh,08dh	; 3c47
	defb 098h,090h,0dfh,086h,0dfh,08bh,09ah,091h,09bh,096h,09bh,090h,0d3h,0dfh,08fh,090h	; 3c57
	defb 08dh,0dfh,09ah,095h,09ah,092h,08fh,093h,090h,0d3h,0dfh,086h,090h,0dfh,092h,096h	; 3c67
	defb 08ch,092h,090h,0d3h,0dfh,08fh,09ah,08ch,09ah,0dfh,09eh,093h,0dfh,097h,09eh,092h	; 3c77
	defb 09dh,08dh,09ah,0dfh,08eh,08ah,09ah,0dfh,09eh,097h,090h,08dh,09eh,0dfh,092h,096h	; 3c87
	defb 08ch,092h,090h,0dfh,092h,09ah,0dfh,09ch,090h,08dh,08dh,090h,09ah,0d3h,0dfh,091h	; 3c97
	defb 08ah,091h,09ch,09eh,0dfh,093h,090h,08ch,0dfh,08bh,090h,092h,09eh,08dh,0e8h,09eh	; 3ca7
	defb 0f5h	; 3cb7
; mensaje 115: A pesar de su apariencia, el maestro es de dura fibra y te saca a empujones de su despacho.
	defb 0beh,0dfh,08fh,09ah,08ch,09eh,08dh,0dfh,09bh,09ah,0dfh,08ch,08ah,0dfh,09eh,08fh	; 3cb8
	defb 09eh,08dh,096h,09ah,091h,09ch,096h,09eh,0d3h,0dfh,09ah,093h,0dfh,092h,09eh,09ah	; 3cc8
	defb 08ch,08bh,08dh,090h,0dfh,09ah,08ch,0dfh,09bh,09ah,0dfh,09bh,08ah,08dh,09eh,0dfh	; 3cd8
	defb 099h,096h,09dh,08dh,09eh,0dfh,086h,0dfh,08bh,09ah,0dfh,08ch,09eh,09ch,09eh,0dfh	; 3ce8
	defb 09eh,0dfh,09ah,092h,08fh,08ah,095h,090h,091h,09ah,08ch,0dfh,09bh,09ah,0dfh,08ch	; 3cf8
	defb 08ah,0dfh,09bh,09ah,08ch,08fh,09eh,09ch,097h,090h,0d1h,0f5h	; 3d08
; mensaje 116: ¡Como siempre! La curiosidad mató al gato. 
	defb 0eeh,0bch,090h,092h,090h,0dfh,08ch,096h,09ah,092h,08fh,08dh,09ah,0deh,0dfh,0b3h	; 3d14
	defb 09eh,0dfh,09ch,08ah,08dh,096h,090h,08ch,096h,09bh,09eh,09bh,0dfh,092h,09eh,08bh	; 3d24
	defb 0e7h,0dfh,09eh,093h,0dfh,098h,09eh,08bh,090h,0d1h,0dfh,0f5h	; 3d34
; mensaje 117: ¡Hombre! Una nota de nuestro buen cura". Abre el sobre y la lee con atención, luego con voz más suave y precavida, continúa: "Mi mejor
; consejo es que busque usted a IX CHELL, la Diosa del Amor. Recuérdelo, pero... ¡Cuidado! El amor puede llegar a ser obsesión
	defb 0eeh,0b7h,090h,092h,09dh,08dh,09ah,0deh,0dfh,0aah,091h,09eh,0dfh,091h,090h,08bh	; 3d40
	defb 09eh,0dfh,09bh,09ah,0dfh,091h,08ah,09ah,08ch,08bh,08dh,090h,0dfh,09dh,08ah,09ah	; 3d50
	defb 091h,0dfh,09ch,08ah,08dh,09eh,0ddh,0d1h,0dfh,0beh,09dh,08dh,09ah,0dfh,09ah,093h	; 3d60
	defb 0dfh,08ch,090h,09dh,08dh,09ah,0dfh,086h,0dfh,093h,09eh,0dfh,093h,09ah,09ah,0dfh	; 3d70
	defb 09ch,090h,091h,0dfh,09eh,08bh,09ah,091h,09ch,096h,0e7h,091h,0d3h,0dfh,093h,08ah	; 3d80
	defb 09ah,098h,090h,0dfh,09ch,090h,091h,0dfh,089h,090h,085h,0dfh,092h,0eah,08ch,0dfh	; 3d90
	defb 08ch,08ah,09eh,089h,09ah,0dfh,086h,0dfh,08fh,08dh,09ah,09ch,09eh,089h,096h,09bh	; 3da0
	defb 09eh,0d3h,0dfh,09ch,090h,091h,08bh,096h,091h,0e6h,09eh,0c5h,0dfh,0ddh,0b2h,096h	; 3db0
	defb 0dfh,092h,09ah,095h,090h,08dh,0dfh,09ch,090h,091h,08ch,09ah,095h,090h,0dfh,09ah	; 3dc0
	defb 08ch,0dfh,08eh,08ah,09ah,0dfh,09dh,08ah,08ch,08eh,08ah,09ah,0dfh,08ah,08ch,08bh	; 3dd0
	defb 09ah,09bh,0dfh,09eh,0dfh,0b6h,0a7h,0dfh,0bch,0b7h,0bah,0b3h,0b3h,0d3h,0dfh,093h	; 3de0
	defb 09eh,0dfh,0bbh,096h,090h,08ch,09eh,0dfh,09bh,09ah,093h,0dfh,0beh,092h,090h,08dh	; 3df0
	defb 0d1h,0dfh,0adh,09ah,09ch,08ah,0e9h,08dh,09bh,09ah,093h,090h,0d3h,0dfh,08fh,09ah	; 3e00
	defb 08dh,090h,0d1h,0d1h,0d1h,0dfh,0eeh,0bch,08ah,096h,09bh,09eh,09bh,090h,0deh,0dfh	; 3e10
	defb 0bah,093h,0dfh,09eh,092h,090h,08dh,0dfh,08fh,08ah,09ah,09bh,09ah,0dfh,093h,093h	; 3e20
	defb 09ah,098h,09eh,08dh,0dfh,09eh,0dfh,08ch,09ah,08dh,0dfh,090h,09dh,08ch,09ah,08ch	; 3e30
	defb 096h,0e7h,091h,0f5h	; 3e40
; mensaje 118: El sabio mira a Zyanya pensativo, rebusca por entre los cajones de su escritorio y deposita en la mano de la joven un pequeño objeto.
; Mientras sales, alcanzas a oír: "... para el mal de amores, querida niña".
	defb 0bah,093h,0dfh,08ch,09eh,09dh,096h,090h,0dfh,092h,096h,08dh,09eh,0dfh,09eh,0dfh	; 3e44
	defb 0a5h,086h,09eh,091h,086h,09eh,0dfh,08fh,09ah,091h,08ch,09eh,08bh,096h,089h,090h	; 3e54
	defb 0d3h,0dfh,08dh,09ah,09dh,08ah,08ch,09ch,09eh,0dfh,08fh,090h,08dh,0dfh,09ah,091h	; 3e64
	defb 08bh,08dh,09ah,0dfh,093h,090h,08ch,0dfh,09ch,09eh,095h,090h,091h,09ah,08ch,0dfh	; 3e74
	defb 09bh,09ah,0dfh,08ch,08ah,0dfh,09ah,08ch,09ch,08dh,096h,08bh,090h,08dh,096h,090h	; 3e84
	defb 0dfh,086h,0dfh,09bh,09ah,08fh,090h,08ch,096h,08bh,09eh,0dfh,09ah,091h,0dfh,093h	; 3e94
	defb 09eh,0dfh,092h,09eh,091h,090h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,095h,090h,089h	; 3ea4
	defb 09ah,091h,0dfh,08ah,091h,0dfh,08fh,09ah,08eh,08ah,09ah,0e5h,090h,0dfh,090h,09dh	; 3eb4
	defb 095h,09ah,08bh,090h,0d1h,0dfh,0b2h,096h,09ah,091h,08bh,08dh,09eh,08ch,0dfh,08ch	; 3ec4
	defb 09eh,093h,09ah,08ch,0d3h,0dfh,09eh,093h,09ch,09eh,091h,085h,09eh,08ch,0dfh,09eh	; 3ed4
	defb 0dfh,090h,0e8h,08dh,0c5h,0dfh,0ddh,0d1h,0d1h,0d1h,0dfh,08fh,09eh,08dh,09eh,0dfh	; 3ee4
	defb 09ah,093h,0dfh,092h,09eh,093h,0dfh,09bh,09ah,0dfh,09eh,092h,090h,08dh,09ah,08ch	; 3ef4
	defb 0d3h,0dfh,08eh,08ah,09ah,08dh,096h,09bh,09eh,0dfh,091h,096h,0e5h,09eh,0ddh,0d1h	; 3f04
	defb 0f5h	; 3f14
; mensaje 119: Fijándose en tus pies descalzos, añade: "¡Por Dios, hombre! No sea imprudente, la isla está infestada de venenosos bichos" E indicándote un
; par de botas que hay en un rincón, añade: "Póngase mis viejas botas, y que le aprovechen".
	defb 0b9h,096h,095h,0eah,091h,09bh,090h,08ch,09ah,0dfh,09ah,091h,0dfh,08bh,08ah,08ch	; 3f15
	defb 0dfh,08fh,096h,09ah,08ch,0dfh,09bh,09ah,08ch,09ch,09eh,093h,085h,090h,08ch,0d3h	; 3f25
	defb 0dfh,09eh,0e5h,09eh,09bh,09ah,0c5h,0dfh,0ddh,0eeh,0afh,090h,08dh,0dfh,0bbh,096h	; 3f35
	defb 090h,08ch,0d3h,0dfh,097h,090h,092h,09dh,08dh,09ah,0deh,0dfh,0b1h,090h,0dfh,08ch	; 3f45
	defb 09ah,09eh,0dfh,096h,092h,08fh,08dh,08ah,09bh,09ah,091h,08bh,09ah,0d3h,0dfh,093h	; 3f55
	defb 09eh,0dfh,096h,08ch,093h,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,096h,091h,099h,09ah	; 3f65
	defb 08ch,08bh,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,089h,09ah,091h,09ah,091h,090h,08ch	; 3f75
	defb 090h,08ch,0dfh,09dh,096h,09ch,097h,090h,08ch,0ddh,0dfh,0bah,0dfh,096h,091h,09bh	; 3f85
	defb 096h,09ch,0eah,091h,09bh,090h,08bh,09ah,0dfh,08ah,091h,0dfh,08fh,09eh,08dh,0dfh	; 3f95
	defb 09bh,09ah,0dfh,09dh,090h,08bh,09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,097h,09eh,086h	; 3fa5
	defb 0dfh,09ah,091h,0dfh,08ah,091h,0dfh,08dh,096h,091h,09ch,0e7h,091h,0d3h,0dfh,09eh	; 3fb5
	defb 0e5h,09eh,09bh,09ah,0c5h,0dfh,0ddh,0afh,0e7h,091h,098h,09eh,08ch,09ah,0dfh,092h	; 3fc5
	defb 096h,08ch,0dfh,089h,096h,09ah,095h,09eh,08ch,0dfh,09dh,090h,08bh,09eh,08ch,0d3h	; 3fd5
	defb 0dfh,086h,0dfh,08eh,08ah,09ah,0dfh,093h,09ah,0dfh,09eh,08fh,08dh,090h,089h,09ah	; 3fe5
	defb 09ch,097h,09ah,091h,0ddh,0d1h,0f5h	; 3ff5
; mensaje 120: Al mover la estera, un pequeño objeto metálico rueda por el sucio suelo.
	defb 0beh,093h,0dfh,092h,090h,089h,09ah,08dh,0dfh,093h,09eh,0dfh,09ah,08ch,08bh,09ah	; 3ffc
	defb 08dh,09eh,0d3h,0dfh,08ah,091h,0dfh,08fh,09ah,08eh,08ah,09ah,0e5h,090h,0dfh,090h	; 400c
	defb 09dh,095h,09ah,08bh,090h,0dfh,092h,09ah,08bh,0eah,093h,096h,09ch,090h,0dfh,08dh	; 401c
	defb 08ah,09ah,09bh,09eh,0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,08ch,08ah,09ch,096h	; 402c
	defb 090h,0dfh,08ch,08ah,09ah,093h,090h,0d1h,0f5h	; 403c
; mensaje 121: Un gran sopor te invade, sólo deseas descansar.
	defb 0aah,091h,0dfh,098h,08dh,09eh,091h,0dfh,08ch,090h,08fh,090h,08dh,0dfh,08bh,09ah	; 4045
	defb 0dfh,096h,091h,089h,09eh,09bh,09ah,0d3h,0dfh,08ch,0e7h,093h,090h,0dfh,09bh,09ah	; 4055
	defb 08ch,09ah,09eh,08ch,0dfh,09bh,09ah,08ch,09ch,09eh,091h,08ch,09eh,08dh,0d1h,0f5h	; 4065
; mensaje 122: No puedes tenerte más en pie. Te acuestas en el suelo y duermes...
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08bh,09ah,091h,09ah,08dh,08bh	; 4075
	defb 09ah,0dfh,092h,0eah,08ch,0dfh,09ah,091h,0dfh,08fh,096h,09ah,0d1h,0dfh,0abh,09ah	; 4085
	defb 0dfh,09eh,09ch,08ah,09ah,08ch,08bh,09eh,08ch,0dfh,09ah,091h,0dfh,09ah,093h,0dfh	; 4095
	defb 08ch,08ah,09ah,093h,090h,0dfh,086h,0dfh,09bh,08ah,09ah,08dh,092h,09ah,08ch,0d1h	; 40a5
	defb 0d1h,0d1h,0f5h	; 40b5
; mensaje 123: Pasado algún tiempo despiertas... sólo recuerdas, entre alcohólica bruma, que te han desplumado. La cabeza te late dolorosamente.
	defb 0afh,09eh,08ch,09eh,09bh,090h,0dfh,09eh,093h,098h,0e6h,091h,0dfh,08bh,096h,09ah	; 40b8
	defb 092h,08fh,090h,0dfh,09bh,09ah,08ch,08fh,096h,09ah,08dh,08bh,09eh,08ch,0d1h,0d1h	; 40c8
	defb 0d1h,0dfh,08ch,0e7h,093h,090h,0dfh,08dh,09ah,09ch,08ah,09ah,08dh,09bh,09eh,08ch	; 40d8
	defb 0d3h,0dfh,09ah,091h,08bh,08dh,09ah,0dfh,09eh,093h,09ch,090h,097h,0e7h,093h,096h	; 40e8
	defb 09ch,09eh,0dfh,09dh,08dh,08ah,092h,09eh,0d3h,0dfh,08eh,08ah,09ah,0dfh,08bh,09ah	; 40f8
	defb 0dfh,097h,09eh,091h,0dfh,09bh,09ah,08ch,08fh,093h,08ah,092h,09eh,09bh,090h,0d1h	; 4108
	defb 0dfh,0b3h,09eh,0dfh,09ch,09eh,09dh,09ah,085h,09eh,0dfh,08bh,09ah,0dfh,093h,09eh	; 4118
	defb 08bh,09ah,0dfh,09bh,090h,093h,090h,08dh,090h,08ch,09eh,092h,09ah,091h,08bh,09ah	; 4128
	defb 0d1h,0f5h	; 4138
; mensaje 124: WHISKY  - 5 pesos / RON     - 4   " / TEQUILA - 3   " / AGUA    - 2   "
	defb 0a8h,0b7h,0b6h,0ach,0b4h,0a6h,0dfh,0dfh,0d2h,0dfh,0cah,0dfh,08fh,09ah,08ch,090h	; 413a
	defb 08ch,0f2h,0adh,0b0h,0b1h,0dfh,0dfh,0dfh,0dfh,0dfh,0d2h,0dfh,0cbh,0dfh,0dfh,0dfh	; 414a
	defb 0ddh,0f2h,0abh,0bah,0aeh,0aah,0b6h,0b3h,0beh,0dfh,0d2h,0dfh,0cch,0dfh,0dfh,0dfh	; 415a
	defb 0ddh,0f2h,0beh,0b8h,0aah,0beh,0dfh,0dfh,0dfh,0dfh,0d2h,0dfh,0cdh,0dfh,0dfh,0dfh	; 416a
	defb 0ddh,0f5h	; 417a
; mensaje 125: El tabernero dirige frecuentes e intimidadoras miradas en dirección a la joven.
	defb 0bah,093h,0dfh,08bh,09eh,09dh,09ah,08dh,091h,09ah,08dh,090h,0dfh,09bh,096h,08dh	; 417c
	defb 096h,098h,09ah,0dfh,099h,08dh,09ah,09ch,08ah,09ah,091h,08bh,09ah,08ch,0dfh,09ah	; 418c
	defb 0dfh,096h,091h,08bh,096h,092h,096h,09bh,09eh,09bh,090h,08dh,09eh,08ch,0dfh,092h	; 419c
	defb 096h,08dh,09eh,09bh,09eh,08ch,0dfh,09ah,091h,0dfh,09bh,096h,08dh,09ah,09ch,09ch	; 41ac
	defb 096h,0e7h,091h,0dfh,09eh,0dfh,093h,09eh,0dfh,095h,090h,089h,09ah,091h,0d1h,0f5h	; 41bc
; mensaje 126: Aburrido, el tabernero se enfrasca en la minuciosa tarea de sacarle brillo a un sucio vaso.
	defb 0beh,09dh,08ah,08dh,08dh,096h,09bh,090h,0d3h,0dfh,09ah,093h,0dfh,08bh,09eh,09dh	; 41cc
	defb 09ah,08dh,091h,09ah,08dh,090h,0dfh,08ch,09ah,0dfh,09ah,091h,099h,08dh,09eh,08ch	; 41dc
	defb 09ch,09eh,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,092h,096h,091h,08ah,09ch,096h,090h	; 41ec
	defb 08ch,09eh,0dfh,08bh,09eh,08dh,09ah,09eh,0dfh,09bh,09ah,0dfh,08ch,09eh,09ch,09eh	; 41fc
	defb 08dh,093h,09ah,0dfh,09dh,08dh,096h,093h,093h,090h,0dfh,09eh,0dfh,08ah,091h,0dfh	; 420c
	defb 08ch,08ah,09ch,096h,090h,0dfh,089h,09eh,08ch,090h,0d1h,0f5h	; 421c
; mensaje 127: Observo, con gran satisfacción, que lleva usted puestas mis botas.
	defb 0b0h,09dh,08ch,09ah,08dh,089h,090h,0d3h,0dfh,09ch,090h,091h,0dfh,098h,08dh,09eh	; 4228
	defb 091h,0dfh,08ch,09eh,08bh,096h,08ch,099h,09eh,09ch,09ch,096h,0e7h,091h,0d3h,0dfh	; 4238
	defb 08eh,08ah,09ah,0dfh,093h,093h,09ah,089h,09eh,0dfh,08ah,08ch,08bh,09ah,09bh,0dfh	; 4248
	defb 08fh,08ah,09ah,08ch,08bh,09eh,08ch,0dfh,092h,096h,08ch,0dfh,09dh,090h,08bh,09eh	; 4258
	defb 08ch,0d1h,0f5h	; 4268
; mensaje 128: Hombre ¿Aún por acá? Lo creía en el templo
	defb 0b7h,090h,092h,09dh,08dh,09ah,0dfh,0edh,0beh,0e6h,091h,0dfh,08fh,090h,08dh,0dfh	; 426b
	defb 09eh,09ch,0eah,0c0h,0dfh,0b3h,090h,0dfh,09ch,08dh,09ah,0e8h,09eh,0dfh,09ah,091h	; 427b
	defb 0dfh,09ah,093h,0dfh,08bh,09ah,092h,08fh,093h,090h,0f5h	; 428b
; mensaje 129: Zyanya, conserva bien lo que te dí
	defb 0a5h,086h,09eh,091h,086h,09eh,0d3h,0dfh,09ch,090h,091h,08ch,09ah,08dh,089h,09eh	; 4296
	defb 0dfh,09dh,096h,09ah,091h,0dfh,093h,090h,0dfh,08eh,08ah,09ah,0dfh,08bh,09ah,0dfh	; 42a6
	defb 09bh,0e8h,0f5h	; 42b6
; mensaje 130: Con un felino salto por encima del mostrador, el tabernero se lanza sobre la indefensa joven rugiendo: "Maldita traidora, pretendías
; abandonarme por... ¡Ese bicho!" mientras te señala a tí.
	defb 0bch,090h,091h,0dfh,08ah,091h,0dfh,099h,09ah,093h,096h,091h,090h,0dfh,08ch,09eh	; 42b9
	defb 093h,08bh,090h,0dfh,08fh,090h,08dh,0dfh,09ah,091h,09ch,096h,092h,09eh,0dfh,09bh	; 42c9
	defb 09ah,093h,0dfh,092h,090h,08ch,08bh,08dh,09eh,09bh,090h,08dh,0d3h,0dfh,09ah,093h	; 42d9
	defb 0dfh,08bh,09eh,09dh,09ah,08dh,091h,09ah,08dh,090h,0dfh,08ch,09ah,0dfh,093h,09eh	; 42e9
	defb 091h,085h,09eh,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,093h,09eh,0dfh,096h,091h,09bh	; 42f9
	defb 09ah,099h,09ah,091h,08ch,09eh,0dfh,095h,090h,089h,09ah,091h,0dfh,08dh,08ah,098h	; 4309
	defb 096h,09ah,091h,09bh,090h,0c5h,0dfh,0ddh,0b2h,09eh,093h,09bh,096h,08bh,09eh,0dfh	; 4319
	defb 08bh,08dh,09eh,096h,09bh,090h,08dh,09eh,0d3h,0dfh,08fh,08dh,09ah,08bh,09ah,091h	; 4329
	defb 09bh,0e8h,09eh,08ch,0dfh,09eh,09dh,09eh,091h,09bh,090h,091h,09eh,08dh,092h,09ah	; 4339
	defb 0dfh,08fh,090h,08dh,0d1h,0d1h,0d1h,0dfh,0eeh,0bah,08ch,09ah,0dfh,09dh,096h,09ch	; 4349
	defb 097h,090h,0deh,0ddh,0dfh,092h,096h,09ah,091h,08bh,08dh,09eh,08ch,0dfh,08bh,09ah	; 4359
	defb 0dfh,08ch,09ah,0e5h,09eh,093h,09eh,0dfh,09eh,0dfh,08bh,0e8h,0d1h,0f5h	; 4369
; mensaje 131: Noblemente, intentas detener al salvaje, quien musita con odio: "Me caiste gordo desde el principio, pero ahora encima intentas robarme la
; chica. 
	defb 0b1h,090h,09dh,093h,09ah,092h,09ah,091h,08bh,09ah,0d3h,0dfh,096h,091h,08bh,09ah	; 4377
	defb 091h,08bh,09eh,08ch,0dfh,09bh,09ah,08bh,09ah,091h,09ah,08dh,0dfh,09eh,093h,0dfh	; 4387
	defb 08ch,09eh,093h,089h,09eh,095h,09ah,0d3h,0dfh,08eh,08ah,096h,09ah,091h,0dfh,092h	; 4397
	defb 08ah,08ch,096h,08bh,09eh,0dfh,09ch,090h,091h,0dfh,090h,09bh,096h,090h,0c5h,0dfh	; 43a7
	defb 0ddh,0b2h,09ah,0dfh,09ch,09eh,096h,08ch,08bh,09ah,0dfh,098h,090h,08dh,09bh,090h	; 43b7
	defb 0dfh,09bh,09ah,08ch,09bh,09ah,0dfh,09ah,093h,0dfh,08fh,08dh,096h,091h,09ch,096h	; 43c7
	defb 08fh,096h,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,09eh,097h,090h,08dh,09eh,0dfh	; 43d7
	defb 09ah,091h,09ch,096h,092h,09eh,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh	; 43e7
	defb 08dh,090h,09dh,09eh,08dh,092h,09ah,0dfh,093h,09eh,0dfh,09ch,097h,096h,09ch,09eh	; 43f7
	defb 0d1h,0dfh,0f5h	; 4407
; mensaje 132: Vas a la cárcel... ¡Por asesino!
	defb 0a9h,09eh,08ch,0dfh,09eh,0dfh,093h,09eh,0dfh,09ch,0eah,08dh,09ch,09ah,093h,0d1h	; 440a
	defb 0d1h,0d1h,0dfh,0eeh,0afh,090h,08dh,0dfh,09eh,08ch,09ah,08ch,096h,091h,090h,0deh	; 441a
	defb 0f5h	; 442a
; mensaje 133: No lo recuerdo en éste momento, pero sé que en el mercado los venden
	defb 0b1h,090h,0dfh,093h,090h,0dfh,08dh,09ah,09ch,08ah,09ah,08dh,09bh,090h,0dfh,09ah	; 442b
	defb 091h,0dfh,0e9h,08ch,08bh,09ah,0dfh,092h,090h,092h,09ah,091h,08bh,090h,0d3h,0dfh	; 443b
	defb 08fh,09ah,08dh,090h,0dfh,08ch,0e9h,0dfh,08eh,08ah,09ah,0dfh,09ah,091h,0dfh,09ah	; 444b
	defb 093h,0dfh,092h,09ah,08dh,09ch,09eh,09bh,090h,0dfh,093h,090h,08ch,0dfh,089h,09ah	; 445b
	defb 091h,09bh,09ah,091h,0f5h	; 446b
; mensaje 134: Pues, entonces ¡Lárgate!
	defb 0afh,08ah,09ah,08ch,0d3h,0dfh,09ah,091h,08bh,090h,091h,09ch,09ah,08ch,0dfh,0eeh	; 4470
	defb 0b3h,0eah,08dh,098h,09eh,08bh,09ah,0deh,0f5h	; 4480
; mensaje 135: Por lo menos dime cuál. Puedes comprar los que ves
	defb 0afh,090h,08dh,0dfh,093h,090h,0dfh,092h,09ah,091h,090h,08ch,0dfh,09bh,096h,092h	; 4489
	defb 09ah,0dfh,09ch,08ah,0eah,093h,0d1h,0dfh,0afh,08ah,09ah,09bh,09ah,08ch,0dfh,09ch	; 4499
	defb 090h,092h,08fh,08dh,09eh,08dh,0dfh,093h,090h,08ch,0dfh,08eh,08ah,09ah,0dfh,089h	; 44a9
	defb 09ah,08ch,0f5h	; 44b9
; mensaje 136: El cura, que será cojo, pero no tonto, no te deja.
	defb 0bah,093h,0dfh,09ch,08ah,08dh,09eh,0d3h,0dfh,08eh,08ah,09ah,0dfh,08ch,09ah,08dh	; 44bc
	defb 0eah,0dfh,09ch,090h,095h,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,091h,090h,0dfh	; 44cc
	defb 08bh,090h,091h,08bh,090h,0d3h,0dfh,091h,090h,0dfh,08bh,09ah,0dfh,09bh,09ah,095h	; 44dc
	defb 09eh,0d1h,0f5h	; 44ec
; mensaje 137: ¡Hombre, mira a quién tenemos aquí", contemplando a la jóven que te acompaña. "Nada menos que a doña Zyanya, mi descarriada hermana", luego
; añade: "Veo que por fin has encontrado a alguien más adecuado
	defb 0eeh,0b7h,090h,092h,09dh,08dh,09ah,0d3h,0dfh,092h,096h,08dh,09eh,0dfh,09eh,0dfh	; 44ef
	defb 08eh,08ah,096h,0e9h,091h,0dfh,08bh,09ah,091h,09ah,092h,090h,08ch,0dfh,09eh,08eh	; 44ff
	defb 08ah,0e8h,0ddh,0d3h,0dfh,09ch,090h,091h,08bh,09ah,092h,08fh,093h,09eh,091h,09bh	; 450f
	defb 090h,0dfh,09eh,0dfh,093h,09eh,0dfh,095h,0e7h,089h,09ah,091h,0dfh,08eh,08ah,09ah	; 451f
	defb 0dfh,08bh,09ah,0dfh,09eh,09ch,090h,092h,08fh,09eh,0e5h,09eh,0d1h,0dfh,0ddh,0b1h	; 452f
	defb 09eh,09bh,09eh,0dfh,092h,09ah,091h,090h,08ch,0dfh,08eh,08ah,09ah,0dfh,09eh,0dfh	; 453f
	defb 09bh,090h,0e5h,09eh,0dfh,0a5h,086h,09eh,091h,086h,09eh,0d3h,0dfh,092h,096h,0dfh	; 454f
	defb 09bh,09ah,08ch,09ch,09eh,08dh,08dh,096h,09eh,09bh,09eh,0dfh,097h,09ah,08dh,092h	; 455f
	defb 09eh,091h,09eh,0ddh,0d3h,0dfh,093h,08ah,09ah,098h,090h,0dfh,09eh,0e5h,09eh,09bh	; 456f
	defb 09ah,0c5h,0dfh,0ddh,0a9h,09ah,090h,0dfh,08eh,08ah,09ah,0dfh,08fh,090h,08dh,0dfh	; 457f
	defb 099h,096h,091h,0dfh,097h,09eh,08ch,0dfh,09ah,091h,09ch,090h,091h,08bh,08dh,09eh	; 458f
	defb 09bh,090h,0dfh,09eh,0dfh,09eh,093h,098h,08ah,096h,09ah,091h,0dfh,092h,0eah,08ch	; 459f
	defb 0dfh,09eh,09bh,09ah,09ch,08ah,09eh,09bh,090h,0f5h	; 45af
; mensaje 138: Tiene un cartel que dice: "TABERNA".
	defb 0abh,096h,09ah,091h,09ah,0dfh,08ah,091h,0dfh,09ch,09eh,08dh,08bh,09ah,093h,0dfh	; 45b9
	defb 08eh,08ah,09ah,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0abh,0beh,0bdh,0bah,0adh	; 45c9
	defb 0b1h,0beh,0ddh,0d1h,0f5h	; 45d9
; mensaje 139: El vendedor llena _ desde la garrafa.
	defb 0bah,093h,0dfh,089h,09ah,091h,09bh,09ah,09bh,090h,08dh,0dfh,093h,093h,09ah,091h	; 45de
	defb 09eh,0dfh,0a0h,0dfh,09bh,09ah,08ch,09bh,09ah,0dfh,093h,09eh,0dfh,098h,09eh,08dh	; 45ee
	defb 08dh,09eh,099h,09eh,0d1h,0f5h	; 45fe
; mensaje 140: @ ya tiene algo
	defb 0bfh,0dfh,086h,09eh,0dfh,08bh,096h,09ah,091h,09ah,0dfh,09eh,093h,098h,090h,0f5h	; 4604
; mensaje 141: El título es: "FRUTOS TROPICALES"
	defb 0bah,093h,0dfh,08bh,0e8h,08bh,08ah,093h,090h,0dfh,09ah,08ch,0c5h,0dfh,0ddh,0b9h	; 4614
	defb 0adh,0aah,0abh,0b0h,0ach,0dfh,0abh,0adh,0b0h,0afh,0b6h,0bch,0beh,0b3h,0bah,0ach	; 4624
	defb 0ddh,0f5h	; 4634
; mensaje 142: Entonces, compralo.
	defb 0bah,091h,08bh,090h,091h,09ch,09ah,08ch,0d3h,0dfh,09ch,090h,092h,08fh,08dh,09eh	; 4636
	defb 093h,090h,0d1h,0f5h	; 4646
; mensaje 143: Gracias, pero yo no bebo
	defb 0b8h,08dh,09eh,09ch,096h,09eh,08ch,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,086h,090h	; 464a
	defb 0dfh,091h,090h,0dfh,09dh,09ah,09dh,090h,0f5h	; 465a
; mensaje 144: Con disgusto, el tabernero le sirve una copa de ron al borracho.
	defb 0bch,090h,091h,0dfh,09bh,096h,08ch,098h,08ah,08ch,08bh,090h,0d3h,0dfh,09ah,093h	; 4663
	defb 0dfh,08bh,09eh,09dh,09ah,08dh,091h,09ah,08dh,090h,0dfh,093h,09ah,0dfh,08ch,096h	; 4673
	defb 08dh,089h,09ah,0dfh,08ah,091h,09eh,0dfh,09ch,090h,08fh,09eh,0dfh,09bh,09ah,0dfh	; 4683
	defb 08dh,090h,091h,0dfh,09eh,093h,0dfh,09dh,090h,08dh,08dh,09eh,09ch,097h,090h,0d1h	; 4693
	defb 0f5h	; 46a3
; mensaje 145: con coquetería te guiña un ojo.
	defb 0dfh,09ch,090h,091h,0dfh,09ch,090h,08eh,08ah,09ah,08bh,09ah,08dh,0e8h,09eh,0dfh	; 46a4
	defb 08bh,09ah,0dfh,098h,08ah,096h,0e5h,09eh,0dfh,08ah,091h,0dfh,090h,095h,090h,0d1h	; 46b4
	defb 0f5h	; 46c4
; mensaje 146: más animada te lanza un beso.
	defb 0dfh,092h,0eah,08ch,0dfh,09eh,091h,096h,092h,09eh,09bh,09eh,0dfh,08bh,09ah,0dfh	; 46c5
	defb 093h,09eh,091h,085h,09eh,0dfh,08ah,091h,0dfh,09dh,09ah,08ch,090h,0d1h,0f5h	; 46d5
; mensaje 147: Es un arco de piedra que dá entrada a otra sala.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09eh,08dh,09ch,090h,0dfh,09bh,09ah,0dfh,08fh,096h	; 46e4
	defb 09ah,09bh,08dh,09eh,0dfh,08eh,08ah,09ah,0dfh,09bh,0eah,0dfh,09ah,091h,08bh,08dh	; 46f4
	defb 09eh,09bh,09eh,0dfh,09eh,0dfh,090h,08bh,08dh,09eh,0dfh,08ch,09eh,093h,09eh,0d1h	; 4704
	defb 0f5h	; 4714
; mensaje 148: ¡Buuuu!
	defb 0eeh,0bdh,08ah,08ah,08ah,08ah,0deh,0f5h	; 4715
; mensaje 149: Multicolores, pero bastante deterioradas.
	defb 0b2h,08ah,093h,08bh,096h,09ch,090h,093h,090h,08dh,09ah,08ch,0d3h,0dfh,08fh,09ah	; 471d
	defb 08dh,090h,0dfh,09dh,09eh,08ch,08bh,09eh,091h,08bh,09ah,0dfh,09bh,09ah,08bh,09ah	; 472d
	defb 08dh,096h,090h,08dh,09eh,09bh,09eh,08ch,0d1h,0f5h	; 473d
; mensaje 150: Son viejos cuadros de motivos religiosos, destaca una mala copia del "Expolio" del Greco.
	defb 0ach,090h,091h,0dfh,089h,096h,09ah,095h,090h,08ch,0dfh,09ch,08ah,09eh,09bh,08dh	; 4747
	defb 090h,08ch,0dfh,09bh,09ah,0dfh,092h,090h,08bh,096h,089h,090h,08ch,0dfh,08dh,09ah	; 4757
	defb 093h,096h,098h,096h,090h,08ch,090h,08ch,0d3h,0dfh,09bh,09ah,08ch,08bh,09eh,09ch	; 4767
	defb 09eh,0dfh,08ah,091h,09eh,0dfh,092h,09eh,093h,09eh,0dfh,09ch,090h,08fh,096h,09eh	; 4777
	defb 0dfh,09bh,09ah,093h,0dfh,0ddh,0bah,087h,08fh,090h,093h,096h,090h,0ddh,0dfh,09bh	; 4787
	defb 09ah,093h,0dfh,0b8h,08dh,09ah,09ch,090h,0d1h,0f5h	; 4797
; mensaje 151: Muy gastados por el uso piadoso de los Cozumelanos.
	defb 0b2h,08ah,086h,0dfh,098h,09eh,08ch,08bh,09eh,09bh,090h,08ch,0dfh,08fh,090h,08dh	; 47a1
	defb 0dfh,09ah,093h,0dfh,08ah,08ch,090h,0dfh,08fh,096h,09eh,09bh,090h,08ch,090h,0dfh	; 47b1
	defb 09bh,09ah,0dfh,093h,090h,08ch,0dfh,0bch,090h,085h,08ah,092h,09ah,093h,09eh,091h	; 47c1
	defb 090h,08ch,0d1h,0f5h	; 47d1
; mensaje 152: Echa una verdosa agua.
	defb 0bah,09ch,097h,09eh,0dfh,08ah,091h,09eh,0dfh,089h,09ah,08dh,09bh,090h,08ch,09eh	; 47d5
	defb 0dfh,09eh,098h,08ah,09eh,0d1h,0f5h	; 47e5
; mensaje 153: Tambien han colaborado bravamente en la aventura los siguientes miembros del Equipo AD: /  / En la atrayente ambientación (léase textos y
; demás) fue imprescindible la ayuda de Juan José Muñoz Falcó, gracias a cuyo esfuerzo y superior inteligencia los textos están como están (Por
; cierto, redactó también este comentario... ¿Se nota, no?). /  / La intrépida Eva Samitier Cáceres, más conocida como Hebilla de Calatayud,
; fue muy sufrida al probar la aventura en busca de errores durante más tiempo que el segundo clasificado (si, yo, JJ). /  / Pero... no debemos
; olvidar a Guisela, quién también fue una gran ayuda a la hora de probar esta magnífica aventura.
	defb 0abh,09eh,092h,09dh,096h,09ah,091h,0dfh,097h,09eh,091h,0dfh,09ch,090h,093h,09eh	; 47ec
	defb 09dh,090h,08dh,09eh,09bh,090h,0dfh,09dh,08dh,09eh,089h,09eh,092h,09ah,091h,08bh	; 47fc
	defb 09ah,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09eh	; 480c
	defb 0dfh,093h,090h,08ch,0dfh,08ch,096h,098h,08ah,096h,09ah,091h,08bh,09ah,08ch,0dfh	; 481c
	defb 092h,096h,09ah,092h,09dh,08dh,090h,08ch,0dfh,09bh,09ah,093h,0dfh,0bah,08eh,08ah	; 482c
	defb 096h,08fh,090h,0dfh,0beh,0bbh,0c5h,0f2h,0f2h,0bah,091h,0dfh,093h,09eh,0dfh,09eh	; 483c
	defb 08bh,08dh,09eh,086h,09ah,091h,08bh,09ah,0dfh,09eh,092h,09dh,096h,09ah,091h,08bh	; 484c
	defb 09eh,09ch,096h,0e7h,091h,0dfh,0d7h,093h,0e9h,09eh,08ch,09ah,0dfh,08bh,09ah,087h	; 485c
	defb 08bh,090h,08ch,0dfh,086h,0dfh,09bh,09ah,092h,0eah,08ch,0d6h,0dfh,099h,08ah,09ah	; 486c
	defb 0dfh,096h,092h,08fh,08dh,09ah,08ch,09ch,096h,091h,09bh,096h,09dh,093h,09ah,0dfh	; 487c
	defb 093h,09eh,0dfh,09eh,086h,08ah,09bh,09eh,0dfh,09bh,09ah,0dfh,0b5h,08ah,09eh,091h	; 488c
	defb 0dfh,0b5h,090h,08ch,0e9h,0dfh,0b2h,08ah,0e5h,090h,085h,0dfh,0b9h,09eh,093h,09ch	; 489c
	defb 0e7h,0d3h,0dfh,098h,08dh,09eh,09ch,096h,09eh,08ch,0dfh,09eh,0dfh,09ch,08ah,086h	; 48ac
	defb 090h,0dfh,09ah,08ch,099h,08ah,09ah,08dh,085h,090h,0dfh,086h,0dfh,08ch,08ah,08fh	; 48bc
	defb 09ah,08dh,096h,090h,08dh,0dfh,096h,091h,08bh,09ah,093h,096h,098h,09ah,091h,09ch	; 48cc
	defb 096h,09eh,0dfh,093h,090h,08ch,0dfh,08bh,09ah,087h,08bh,090h,08ch,0dfh,09ah,08ch	; 48dc
	defb 08bh,0eah,091h,0dfh,09ch,090h,092h,090h,0dfh,09ah,08ch,08bh,0eah,091h,0dfh,0d7h	; 48ec
	defb 0afh,090h,08dh,0dfh,09ch,096h,09ah,08dh,08bh,090h,0d3h,0dfh,08dh,09ah,09bh,09eh	; 48fc
	defb 09ch,08bh,0e7h,0dfh,08bh,09eh,092h,09dh,096h,0e9h,091h,0dfh,09ah,08ch,08bh,09ah	; 490c
	defb 0dfh,09ch,090h,092h,09ah,091h,08bh,09eh,08dh,096h,090h,0d1h,0d1h,0d1h,0dfh,0edh	; 491c
	defb 0ach,09ah,0dfh,091h,090h,08bh,09eh,0d3h,0dfh,091h,090h,0c0h,0d6h,0d1h,0f2h,0f2h	; 492c
	defb 0b3h,09eh,0dfh,096h,091h,08bh,08dh,0e9h,08fh,096h,09bh,09eh,0dfh,0bah,089h,09eh	; 493c
	defb 0dfh,0ach,09eh,092h,096h,08bh,096h,09ah,08dh,0dfh,0bch,0eah,09ch,09ah,08dh,09ah	; 494c
	defb 08ch,0d3h,0dfh,092h,0eah,08ch,0dfh,09ch,090h,091h,090h,09ch,096h,09bh,09eh,0dfh	; 495c
	defb 09ch,090h,092h,090h,0dfh,0b7h,09ah,09dh,096h,093h,093h,09eh,0dfh,09bh,09ah,0dfh	; 496c
	defb 0bch,09eh,093h,09eh,08bh,09eh,086h,08ah,09bh,0d3h,0dfh,099h,08ah,09ah,0dfh,092h	; 497c
	defb 08ah,086h,0dfh,08ch,08ah,099h,08dh,096h,09bh,09eh,0dfh,09eh,093h,0dfh,08fh,08dh	; 498c
	defb 090h,09dh,09eh,08dh,0dfh,093h,09eh,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09eh	; 499c
	defb 0dfh,09ah,091h,0dfh,09dh,08ah,08ch,09ch,09eh,0dfh,09bh,09ah,0dfh,09ah,08dh,08dh	; 49ac
	defb 090h,08dh,09ah,08ch,0dfh,09bh,08ah,08dh,09eh,091h,08bh,09ah,0dfh,092h,0eah,08ch	; 49bc
	defb 0dfh,08bh,096h,09ah,092h,08fh,090h,0dfh,08eh,08ah,09ah,0dfh,09ah,093h,0dfh,08ch	; 49cc
	defb 09ah,098h,08ah,091h,09bh,090h,0dfh,09ch,093h,09eh,08ch,096h,099h,096h,09ch,09eh	; 49dc
	defb 09bh,090h,0dfh,0d7h,08ch,096h,0d3h,0dfh,086h,090h,0d3h,0dfh,0b5h,0b5h,0d6h,0d1h	; 49ec
	defb 0f2h,0f2h,0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,091h,090h,0dfh,09bh,09ah,09dh	; 49fc
	defb 09ah,092h,090h,08ch,0dfh,090h,093h,089h,096h,09bh,09eh,08dh,0dfh,09eh,0dfh,0b8h	; 4a0c
	defb 08ah,096h,08ch,09ah,093h,09eh,0d3h,0dfh,08eh,08ah,096h,0e9h,091h,0dfh,08bh,09eh	; 4a1c
	defb 092h,09dh,096h,0e9h,091h,0dfh,099h,08ah,09ah,0dfh,08ah,091h,09eh,0dfh,098h,08dh	; 4a2c
	defb 09eh,091h,0dfh,09eh,086h,08ah,09bh,09eh,0dfh,09eh,0dfh,093h,09eh,0dfh,097h,090h	; 4a3c
	defb 08dh,09eh,0dfh,09bh,09ah,0dfh,08fh,08dh,090h,09dh,09eh,08dh,0dfh,09ah,08ch,08bh	; 4a4c
	defb 09eh,0dfh,092h,09eh,098h,091h,0e8h,099h,096h,09ch,09eh,0dfh,09eh,089h,09ah,091h	; 4a5c
	defb 08bh,08ah,08dh,09eh,0d1h,0f5h	; 4a6c

; ===== LOS MENSAJES: donde esta cada texto =====
DATA_mensajes:
; donde empieza cada uno
	defw 021a8h,021f6h,0221ch,02258h,022c6h,022edh,02319h,0233fh	; 4a72
	defw 0235dh,02390h,023b8h,023ddh,023f5h,0241ch,0243ah,0244fh	; 4a82
	defw 02460h,02475h,0248ch,024c1h,024dch,02544h,0255ch,02581h	; 4a92
	defw 025f1h,02617h,0265fh,02692h,026b0h,026cbh,026f1h,026f9h	; 4aa2
	defw 02759h,0277ah,0278eh,027b2h,027deh,02803h,02825h,0284dh	; 4ab2
	defw 02876h,02891h,028a7h,028ceh,02910h,029bah,029ffh,02a26h	; 4ac2
	defw 02b5eh,02baeh,02c02h,02cbeh,02ccch,02d21h,02d28h,02d33h	; 4ad2
	defw 02d35h,02d4ch,02d5fh,02d7ah,02da9h,02de5h,02df8h,02e0bh	; 4ae2
	defw 02e1ch,02e2fh,02e3fh,02e8ah,02ec7h,02ee2h,02ef6h,02f0ch	; 4af2
	defw 02f20h,02f4eh,02f4fh,02fc2h,0300ah,03025h,03075h,030bch	; 4b02
	defw 030f9h,03163h,03275h,0329bh,032d6h,0330ah,03350h,0339eh	; 4b12
	defw 033e7h,033f7h,033feh,0345fh,0347ch,03488h,03516h,035a8h	; 4b22
	defw 035fah,0363fh,036d6h,03762h,03817h,038a1h,03925h,0393dh	; 4b32
	defw 03991h,039b9h,039feh,03a3ch,03a77h,03ab2h,03ac5h,03ae3h	; 4b42
	defw 03b51h,03b8dh,03ba7h,03cb8h,03d14h,03d40h,03e44h,03f15h	; 4b52
	defw 03ffch,04045h,04075h,040b8h,0413ah,0417ch,041cch,04228h	; 4b62
	defw 0426bh,04296h,042b9h,04377h,0440ah,0442bh,04470h,04489h	; 4b72
	defw 044bch,044efh,045b9h,045deh,04604h,04614h,04636h,0464ah	; 4b82
	defw 04663h,046a4h,046c5h,046e4h,04715h,0471dh,04747h,047a1h	; 4b92
	defw 047d5h,047ech	; 4ba2

; ===== LOS OBJETOS: los textos, con los bits al reves =====
DATA_nombres_de_objetos_0:
; objeto 0: Un quinqué encendido.
	defb 0aah,091h,0dfh,08eh,08ah,096h,091h,08eh,08ah,0e9h,0dfh,09ah,091h,09ch,09ah,091h	; 4ba6
	defb 09bh,096h,09bh,090h,0d1h,0f5h	; 4bb6
; objeto 1: Un sobre.
	defb 0aah,091h,0dfh,08ch,090h,09dh,08dh,09ah,0d1h,0f5h	; 4bbc
; objeto 2: 
	defb 0f5h	; 4bc6
; objeto 3: Un barril.
	defb 0aah,091h,0dfh,09dh,09eh,08dh,08dh,096h,093h,0d1h,0f5h	; 4bc7
; objeto 4: Un quinqué.
	defb 0aah,091h,0dfh,08eh,08ah,096h,091h,08eh,08ah,0e9h,0d1h,0f5h	; 4bd2
; objeto 5: Una botella.
	defb 0aah,091h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0d1h,0f5h	; 4bde
; objeto 6: Una garrafa.
	defb 0aah,091h,09eh,0dfh,098h,09eh,08dh,08dh,09eh,099h,09eh,0d1h,0f5h	; 4beb
; objeto 7: Un vaso.
	defb 0aah,091h,0dfh,089h,09eh,08ch,090h,0d1h,0f5h	; 4bf8
; objeto 8: Una manta.
	defb 0aah,091h,09eh,0dfh,092h,09eh,091h,08bh,09eh,0d1h,0f5h	; 4c01
; objeto 9: Un machete.
	defb 0aah,091h,0dfh,092h,09eh,09ch,097h,09ah,08bh,09ah,0d1h,0f5h	; 4c0c
; objeto 10: Un rifle.
	defb 0aah,091h,0dfh,08dh,096h,099h,093h,09ah,0d1h,0f5h	; 4c18
; objeto 11: Unos pantalones cortos.
	defb 0aah,091h,090h,08ch,0dfh,08fh,09eh,091h,08bh,09eh,093h,090h,091h,09ah,08ch,0dfh	; 4c22
	defb 09ch,090h,08dh,08bh,090h,08ch,0d1h,0f5h	; 4c32
; objeto 12: Un aguacate.
	defb 0aah,091h,0dfh,09eh,098h,08ah,09eh,09ch,09eh,08bh,09ah,0d1h,0f5h	; 4c3a
; objeto 13: Un zapote.
	defb 0aah,091h,0dfh,085h,09eh,08fh,090h,08bh,09ah,0d1h,0f5h	; 4c47
; objeto 14: Unas municiones.
	defb 0aah,091h,09eh,08ch,0dfh,092h,08ah,091h,096h,09ch,096h,090h,091h,09ah,08ch,0d1h	; 4c52
	defb 0f5h	; 4c62
; objeto 15: Un vestido.
	defb 0aah,091h,0dfh,089h,09ah,08ch,08bh,096h,09bh,090h,0d1h,0f5h	; 4c63
; objeto 16: Un chisquero.
	defb 0aah,091h,0dfh,09ch,097h,096h,08ch,08eh,08ah,09ah,08dh,090h,0d1h,0f5h	; 4c6f
; objeto 17: 
	defb 0f5h	; 4c7d
; objeto 18: Un bastón.
	defb 0aah,091h,0dfh,09dh,09eh,08ch,08bh,0e7h,091h,0d1h,0f5h	; 4c7e
; objeto 19: Una sortija.
	defb 0aah,091h,09eh,0dfh,08ch,090h,08dh,08bh,096h,095h,09eh,0d1h,0f5h	; 4c89
; objeto 20: Una llave
	defb 0aah,091h,09eh,0dfh,093h,093h,09eh,089h,09ah,0f5h	; 4c96
; objeto 21: Unos billetes.
	defb 0aah,091h,090h,08ch,0dfh,09dh,096h,093h,093h,09ah,08bh,09ah,08ch,0d1h,0f5h	; 4ca0
; objeto 22: Un billete.
	defb 0aah,091h,0dfh,09dh,096h,093h,093h,09ah,08bh,09ah,0d1h,0f5h	; 4caf
; objeto 23: Un tapón.
	defb 0aah,091h,0dfh,08bh,09eh,08fh,0e7h,091h,0d1h,0f5h	; 4cbb
; objeto 24: Una camisa.
	defb 0aah,091h,09eh,0dfh,09ch,09eh,092h,096h,08ch,09eh,0d1h,0f5h	; 4cc5
; objeto 25: Unas botas.
	defb 0aah,091h,09eh,08ch,0dfh,09dh,090h,08bh,09eh,08ch,0d1h,0f5h	; 4cd1
; objeto 26: Un papel.
	defb 0aah,091h,0dfh,08fh,09eh,08fh,09ah,093h,0d1h,0f5h	; 4cdd
; objeto 27: Una jaula.
	defb 0aah,091h,09eh,0dfh,095h,09eh,08ah,093h,09eh,0d1h,0f5h	; 4ce7
; objeto 28: 
	defb 0f5h	; 4cf2
; objeto 29: 
	defb 0f5h	; 4cf3
; objeto 30: 
	defb 0f5h	; 4cf4
; objeto 31: 
	defb 0f5h	; 4cf5
; objeto 32: 
	defb 0f5h	; 4cf6
; objeto 33: 
	defb 0f5h	; 4cf7
; objeto 34: Una estatua de piedra.
	defb 0aah,091h,09eh,0dfh,09ah,08ch,08bh,09eh,08bh,08ah,09eh,0dfh,09bh,09ah,0dfh,08fh	; 4cf8
	defb 096h,09ah,09bh,08dh,09eh,0d1h,0f5h	; 4d08
; objeto 35: Una estera.
	defb 0aah,091h,09eh,0dfh,09ah,08ch,08bh,09ah,08dh,09eh,0d1h,0f5h	; 4d0f
; objeto 36: Un cascabel.
	defb 0aah,091h,0dfh,09ch,09eh,08ch,09ch,09eh,09dh,09ah,093h,0d1h,0f5h	; 4d1b
; objeto 37: Un paquete.
	defb 0aah,091h,0dfh,08fh,09eh,08eh,08ah,09ah,08bh,09ah,0d1h,0f5h	; 4d28
; objeto 38: Una barra de hierro.
	defb 0aah,091h,09eh,0dfh,09dh,09eh,08dh,08dh,09eh,0dfh,09bh,09ah,0dfh,097h,096h,09ah	; 4d34
	defb 08dh,08dh,090h,0d1h,0f5h	; 4d44
; objeto 39: Una figurilla de Jade.
	defb 0aah,091h,09eh,0dfh,099h,096h,098h,08ah,08dh,096h,093h,093h,09eh,0dfh,09bh,09ah	; 4d49
	defb 0dfh,0b5h,09eh,09bh,09ah,0d1h,0f5h	; 4d59
; objeto 40: Una serpiente aplastada.
	defb 0aah,091h,09eh,0dfh,08ch,09ah,08dh,08fh,096h,09ah,091h,08bh,09ah,0dfh,09eh,08fh	; 4d60
	defb 093h,09eh,08ch,08bh,09eh,09bh,09eh,0d1h,0f5h	; 4d70
; objeto 41: Un papel.
	defb 0aah,091h,0dfh,08fh,09eh,08fh,09ah,093h,0d1h,0f5h	; 4d79
; objeto 42: Un cadáver.
	defb 0aah,091h,0dfh,09ch,09eh,09bh,0eah,089h,09ah,08dh,0d1h,0f5h	; 4d83
; objeto 43: Un loro.
	defb 0aah,091h,0dfh,093h,090h,08dh,090h,0d1h,0f5h	; 4d8f
; objeto 44: Una puerta
	defb 0aah,091h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0f5h	; 4d98
; objeto 45: agua
	defb 09eh,098h,08ah,09eh,0f5h	; 4da3
; objeto 46: ron
	defb 08dh,090h,091h,0f5h	; 4da8
; objeto 47: tequila
	defb 08bh,09ah,08eh,08ah,096h,093h,09eh,0f5h	; 4dac
; objeto 48: whisky
	defb 088h,097h,096h,08ch,094h,086h,0f5h	; 4db4
; objeto 49: petróleo
	defb 08fh,09ah,08bh,08dh,0e7h,093h,09ah,090h,0f5h	; 4dbb
; objeto 50: elixir
	defb 09ah,093h,096h,087h,096h,08dh,0f5h	; 4dc4

; ===== LOS OBJETOS: donde esta cada texto =====
DATA_nombres_de_objetos:
; donde empieza cada uno
	defw 04ba6h,04bbch,04bc6h,04bc7h,04bd2h,04bdeh,04bebh,04bf8h	; 4dcb
	defw 04c01h,04c0ch,04c18h,04c22h,04c3ah,04c47h,04c52h,04c63h	; 4ddb
	defw 04c6fh,04c7dh,04c7eh,04c89h,04c96h,04ca0h,04cafh,04cbbh	; 4deb
	defw 04cc5h,04cd1h,04cddh,04ce7h,04cf2h,04cf3h,04cf4h,04cf5h	; 4dfb
	defw 04cf6h,04cf7h,04cf8h,04d0fh,04d1bh,04d28h,04d34h,04d49h	; 4e0b
	defw 04d60h,04d79h,04d83h,04d8fh,04d98h,04da3h,04da8h,04dach	; 4e1b
	defw 04db4h,04dbbh,04dc4h	; 4e2b

; ===== LAS LOCALIDADES: los textos, con los bits al reves =====
DATA_localidades_0:
; localidad 0: DIOSA de COZUMEL - Parte I /  /  / En un olvidado arcón de un oscuro desván, entre múltiples cachivaches, ha llamado tu atención un vetusto y
; polvoriento libro titulado: DIARIO. /  / Lo abres con infinito cuidado y sus frágiles páginas amarillentas te sorprenden con una historia
; fascinante, ilustrada por numerosos dibujos y fotografías antiguas, exquisitamente adosadas por soportes metálicos. /  / Se trata de las
; aventuras y desventuras de un osado explorador y arqueólogo en las islas y costas de la península del Yucatán hacia principios de siglo, 
; todo ello sazonado con abundante iconografía. /  / El salvaje y mágico mundo tropical, las alusiones a secretas leyendas y tradiciones Mayas
; y las múltiples peripecias de sus personajes te resultan tan absorbentes que empiezas a desear haber sido tú el protagonista. /  / Y es que,
; a medida que vas leyendo el manuscrito, vas imaginando cómo habrías resuelto tal o cual acción o resuelto esos problemas. /  / Sin
; transición, lenta pero inexorablemente, imaginación y realidad se funden, y empiezas a revivirlo todo. /  / Eres ya el famoso explorador. Te
; sientes lleno de valor y astucia para cumplir cualquier misión, pero de momento... estás con el agua al cuello, tratando de sobrevivir de un
; inesperado naufragio. /  / 
	defb 0bbh,0b6h,0b0h,0ach,0beh,07ch,0bch,0b0h,0a5h,0aah,0b2h,0bah,0b3h,0dfh,0d2h,0dfh	; 4e31
	defb 0afh,06eh,08bh,072h,0b6h,0f2h,0f2h,0f2h,0bah,070h,08ah,070h,04ah,089h,059h,06ch	; 4e41
	defb 073h,06eh,09ch,004h,07ch,08ah,070h,05ch,09ch,054h,073h,09bh,06fh,089h,0eah,091h	; 4e51
	defb 064h,076h,08dh,072h,092h,0e6h,093h,05ah,08fh,093h,06fh,0dfh,09ch,065h,097h,096h	; 4e61
	defb 089h,065h,097h,06fh,064h,097h,074h,057h,05dh,06ch,073h,017h,0dfh,09eh,08bh,06ah	; 4e71
	defb 09ch,04eh,070h,08ah,070h,089h,01ch,08ah,04dh,073h,05fh,055h,093h,089h,06bh,096h	; 4e81
	defb 076h,073h,011h,09dh,08dh,073h,05ah,08bh,01fh,06ch,001h,0dfh,0bbh,0b6h,0beh,0adh	; 4e91
	defb 0b6h,0b0h,0d1h,0f2h,0f2h,0b3h,073h,067h,08dh,06fh,0dfh,068h,070h,063h,099h,063h	; 4ea1
	defb 049h,073h,045h,059h,06ch,073h,05fh,03fh,08ch,0dfh,023h,0eah,098h,096h,093h,06fh	; 4eb1
	defb 009h,0eah,098h,063h,075h,05dh,06eh,096h,057h,076h,075h,08bh,072h,08ch,06bh,08fh	; 4ec1
	defb 08dh,06ah,044h,070h,068h,070h,058h,074h,097h,096h,04dh,06bh,096h,074h,099h,069h	; 4ed1
	defb 09ch,063h,066h,053h,064h,096h,000h,08ch,062h,06ch,074h,08fh,06bh,020h,08ah,092h	; 4ee1
	defb 071h,05ch,077h,02eh,09dh,08ah,095h,077h,05fh,099h,090h,02dh,098h,08dh,09eh,099h	; 4ef1
	defb 0e8h,075h,066h,05ah,028h,069h,064h,00fh,060h,036h,049h,05dh,076h,072h,06ch,05ch	; 4f01
	defb 06ch,075h,08fh,06bh,013h,090h,08fh,06bh,08bh,06fh,031h,01ch,0eah,011h,068h,08ch	; 4f11
	defb 0d1h,0f2h,0f2h,0ach,072h,062h,09eh,08bh,09eh,07ch,093h,075h,022h,076h,054h,075h	; 4f21
	defb 05fh,09bh,06fh,089h,076h,054h,069h,07ch,08ah,070h,05ch,06ch,073h,00fh,08fh,093h	; 4f31
	defb 06bh,06ch,06bh,0dfh,05fh,06eh,060h,09ah,0e7h,093h,090h,098h,073h,09ah,070h,093h	; 4f41
	defb 075h,036h,093h,075h,05fh,068h,04dh,069h,07ch,093h,074h,08fh,06ah,0e8h,091h,03fh	; 4f51
	defb 047h,07fh,0a6h,08ah,09ch,09eh,08bh,0eah,070h,097h,065h,096h,074h,08fh,08dh,063h	; 4f61
	defb 02fh,018h,05ch,07ch,027h,098h,093h,090h,064h,0dfh,02dh,09bh,073h,05eh,093h,073h	; 4f71
	defb 08ch,09eh,085h,05bh,06ch,073h,068h,070h,067h,058h,09bh,066h,08bh,072h,096h,068h	; 4f81
	defb 091h,090h,098h,08dh,09eh,099h,04bh,0d1h,0f2h,0f2h,0bah,04fh,08ch,06dh,089h,030h	; 4f91
	defb 072h,05fh,092h,0eah,098h,050h,073h,092h,058h,09bh,073h,062h,090h,08fh,050h,06dh	; 4fa1
	defb 064h,093h,075h,06dh,08ah,027h,05bh,06fh,0dfh,074h,08ch,008h,051h,08bh,075h,042h	; 4fb1
	defb 086h,06ah,09bh,075h,05fh,062h,06ch,050h,096h,05bh,06fh,0dfh,0b2h,09eh,086h,075h	; 4fc1
	defb 05fh,093h,075h,092h,0e6h,093h,05ah,08fh,093h,06fh,009h,071h,096h,012h,02fh,069h	; 4fd1
	defb 07ch,03fh,08ch,009h,071h,08ch,05bh,030h,06fh,026h,072h,08dh,06fh,01fh,08bh,09eh	; 4fe1
	defb 070h,08bh,09eh,070h,067h,08ch,06bh,09dh,076h,06fh,0dfh,060h,072h,09ah,03ah,096h	; 4ff1
	defb 014h,075h,074h,09bh,06fh,09ah,06eh,01dh,067h,071h,013h,059h,073h,08bh,0e6h,07bh	; 5001
	defb 08fh,03dh,08bh,09eh,098h,05bh,096h,04dh,043h,0f2h,0f2h,0a6h,0dfh,06fh,0dfh,060h	; 5011
	defb 09ah,064h,074h,092h,052h,059h,074h,060h,072h,089h,075h,042h,086h,06ah,005h,07bh	; 5021
	defb 092h,066h,08ah,08ch,09ch,08dh,049h,090h,064h,089h,075h,096h,021h,098h,063h,066h	; 5031
	defb 09bh,073h,09ch,0e7h,092h,073h,097h,067h,08dh,0e8h,075h,08dh,06fh,08ah,05eh,08bh	; 5041
	defb 073h,08bh,06dh,0dfh,073h,045h,06dh,0dfh,065h,09ch,04eh,070h,073h,08dh,06fh,08ah	; 5051
	defb 05eh,08bh,073h,06fh,077h,08fh,03dh,09dh,042h,092h,069h,0d1h,0f2h,0f2h,0ach,096h	; 5061
	defb 070h,062h,066h,08ch,050h,04eh,091h,064h,093h,076h,074h,08fh,071h,073h,063h,00fh	; 5071
	defb 06bh,067h,042h,092h,076h,09ah,064h,096h,021h,098h,063h,065h,04eh,070h,05fh,051h	; 5081
	defb 06dh,059h,06ch,013h,072h,099h,058h,09bh,06ah,064h,05fh,09ah,03ah,096h,014h,075h	; 5091
	defb 074h,051h,033h,089h,03eh,093h,073h,02dh,09bh,048h,0f2h,0f2h,0bah,08dh,06fh,0dfh	; 50a1
	defb 086h,09eh,07bh,099h,05dh,05ch,073h,00fh,08fh,093h,06bh,06ch,06bh,061h,0abh,072h	; 50b1
	defb 027h,076h,06fh,0dfh,057h,06ah,07dh,089h,06dh,06bh,0dfh,05fh,069h,017h,02fh,074h	; 50c1
	defb 08fh,06eh,074h,045h,03ah,093h,03eh,0dfh,045h,06dh,060h,096h,071h,031h,036h,04eh	; 50d1
	defb 091h,064h,08fh,071h,07dh,092h,090h,092h,076h,048h,03bh,078h,015h,0dfh,068h,091h	; 50e1
	defb 07bh,09eh,028h,074h,06dh,0dfh,045h,05eh,093h,090h,064h,062h,09eh,08bh,066h,09bh	; 50f1
	defb 07dh,08ch,00dh,051h,033h,089h,03eh,07ch,08ah,070h,063h,06fh,08fh,071h,06ch,073h	; 5101
	defb 091h,09eh,08ah,023h,09eh,098h,096h,048h,0f2h,0f2h,0f5h	; 5111
; localidad 1: 
	defb 0f5h	; 511c
; localidad 2: 
	defb 0f5h	; 511d
; localidad 3: 
	defb 0f5h	; 511e
; localidad 4: Te encuentras en una situación desesperada, agotado y a merced de las olas del Caribe. Entre la espuma, sólo alcanzas a ver algunas aletas de
; mal presagio y, a lo lejos, la costa de Cozumel. Es para echarse a llorar
	defb 0abh,072h,06ah,045h,076h,08dh,075h,09ah,070h,058h,074h,08ch,049h,08ah,065h,04eh	; 511f
	defb 070h,09bh,06fh,06fh,08fh,071h,06ch,09eh,064h,09eh,098h,090h,08bh,06ch,073h,05fh	; 512f
	defb 074h,092h,071h,09ch,052h,07ch,093h,075h,04ah,069h,07fh,0bch,06eh,096h,09dh,09ah	; 513f
	defb 061h,035h,062h,09ah,079h,06fh,056h,021h,064h,08ch,0e7h,093h,073h,06dh,09ch,066h	; 514f
	defb 085h,075h,074h,089h,071h,0dfh,06dh,098h,058h,075h,06dh,01ch,069h,07ch,092h,06dh	; 515f
	defb 009h,08dh,06fh,09eh,098h,096h,073h,086h,064h,074h,093h,073h,042h,095h,05ch,0d3h	; 516f
	defb 079h,068h,04dh,09eh,07ch,0bch,090h,085h,08ah,092h,05eh,061h,0bah,08ch,009h,06eh	; 517f
	defb 074h,09ah,03ch,06eh,08ch,072h,074h,057h,06bh,06eh,0f5h	; 518f
; localidad 5: San Marcos era el antiguo puerto pesquero de Cozumel. Alrededor de su pequeña plaza se agrupan algunas pobres construcciones. Al norte queda
; la zona de playas, al este hay una puerta y hacia el sur se extiende el poblacho
	defb 01bh,070h,0b2h,06eh,09ch,077h,071h,09eh,07bh,066h,05ah,028h,073h,056h,071h,08bh	; 519a
	defb 073h,08fh,06fh,060h,071h,07dh,0bch,090h,085h,08ah,092h,05eh,061h,0beh,093h,08dh	; 51aa
	defb 052h,052h,06bh,07ch,03fh,0dfh,012h,060h,025h,074h,08fh,047h,085h,074h,08ch,072h	; 51ba
	defb 09eh,098h,01ah,016h,070h,06dh,098h,058h,075h,055h,09dh,08dh,06fh,0dfh,068h,091h	; 51ca
	defb 08ch,062h,08ah,09ch,02fh,05bh,06fh,061h,0beh,04fh,091h,06bh,08bh,072h,060h,052h	; 51da
	defb 09eh,079h,085h,05bh,09eh,07ch,08fh,047h,086h,069h,064h,06dh,078h,072h,097h,09eh	; 51ea
	defb 05fh,058h,074h,056h,071h,08bh,074h,05fh,097h,065h,040h,07bh,08ch,054h,013h,072h	; 51fa
	defb 00fh,05ah,06ah,044h,07bh,055h,034h,065h,02bh,0f5h	; 520a
; localidad 6: En la desierta playa sólo se escucha el ruido de las aves marinas y el batir de las olas
	defb 035h,079h,09bh,06fh,096h,071h,08bh,074h,08fh,047h,086h,074h,08ch,0e7h,093h,073h	; 5214
	defb 08ch,072h,06fh,045h,03ch,09eh,07bh,01ah,059h,07dh,093h,075h,022h,06fh,031h,06eh	; 5224
	defb 063h,075h,086h,07bh,09dh,09eh,05ah,08dh,07ch,093h,075h,04ah,069h,0f5h	; 5234
; localidad 7: Varias canoas, rotas e inservibles, yacen al sol en evidente estado de putrefacción mientras un viejo y carcomido muelle intenta resistir el
; empuje de las olas
	defb 0a9h,06eh,096h,075h,09ch,066h,090h,069h,064h,03dh,08bh,075h,072h,063h,08ch,071h	; 5242
	defb 033h,034h,06fh,064h,086h,065h,09ah,070h,06dh,013h,090h,04fh,09ah,070h,01eh,059h	; 5252
	defb 076h,09ah,078h,06ch,07dh,056h,062h,09ah,099h,065h,09ch,04eh,070h,092h,096h,076h	; 5262
	defb 08dh,075h,08ah,070h,033h,09ah,095h,073h,05fh,09ch,06eh,068h,092h,059h,073h,041h	; 5272
	defb 05eh,093h,072h,063h,08bh,076h,074h,08dh,06fh,036h,05ah,08dh,07bh,002h,056h,095h	; 5282
	defb 09ah,07ch,093h,075h,04ah,069h,0f5h	; 5292
; localidad 8: Esta zona de la playa está bastante abandonada y es raramente visitada. Sólo mar, arena y sol te rodean
	defb 0bah,04dh,074h,085h,05bh,09eh,07ch,093h,074h,08fh,047h,086h,09eh,078h,0eah,0dfh	; 5299
	defb 09dh,069h,08bh,066h,08bh,072h,067h,066h,09bh,05bh,06ch,074h,05fh,06fh,0dfh,08dh	; 52a9
	defb 06eh,05dh,076h,072h,089h,036h,049h,06ch,09eh,061h,0ach,0e7h,093h,073h,092h,06eh	; 52b9
	defb 064h,06eh,06ah,074h,05fh,08ch,090h,04fh,08bh,072h,03dh,044h,066h,0f5h	; 52c9
; localidad 9: Por el completo abandono y suciedad que reina en la minúscula casa es evidente que su dueño pasa casi todo el tiempo en otro sitio
	defb 0afh,06bh,07bh,068h,03ah,042h,08bh,073h,067h,066h,09bh,05bh,073h,05fh,03fh,02fh	; 52d7
	defb 052h,06ch,0dfh,060h,072h,051h,063h,074h,06ah,079h,092h,063h,0e6h,08ch,045h,093h	; 52e7
	defb 074h,09ch,069h,074h,06fh,0dfh,01eh,059h,076h,072h,060h,072h,03fh,0dfh,010h,025h	; 52f7
	defb 073h,08fh,069h,074h,09ch,069h,038h,02dh,005h,07bh,05ah,09ah,03ah,073h,09ah,070h	; 5307
	defb 090h,062h,073h,027h,05ah,090h,0f5h	; 5317
; localidad 10: Estás al inicio de la polvorienta calle única y principal de San Marcos, que se prolonga hacia el sur. Al oeste hay una puerta y la plaza
; queda al norte
	defb 0bah,04dh,015h,0dfh,06dh,0dfh,063h,050h,096h,07dh,093h,074h,055h,093h,089h,06bh	; 531e
	defb 096h,076h,074h,09ch,06dh,093h,072h,0e6h,091h,050h,074h,05fh,08fh,08dh,063h,02fh	; 532e
	defb 08fh,06dh,07ch,01bh,070h,0b2h,06eh,068h,08ch,064h,060h,072h,08ch,072h,08fh,08dh	; 533e
	defb 04ah,05bh,098h,074h,097h,065h,040h,07bh,08ch,054h,061h,0beh,04fh,090h,06fh,08bh	; 534e
	defb 072h,097h,09eh,05fh,058h,074h,056h,071h,08bh,074h,086h,079h,08fh,047h,085h,074h	; 535e
	defb 060h,052h,074h,06dh,020h,06bh,053h,0f5h	; 536e
; localidad 11: Este lugar de San Marcos es el más frecuentado por sus aburridos habitantes. En una de sus paredes hay un cartelón
	defb 0bah,04dh,072h,000h,098h,06eh,07ch,01bh,070h,0b2h,06eh,09ch,077h,06fh,07bh,092h	; 5376
	defb 015h,0dfh,099h,051h,045h,076h,06ch,073h,08fh,06bh,0dfh,03fh,08ch,0dfh,067h,054h	; 5386
	defb 08dh,059h,077h,097h,067h,049h,066h,08bh,06fh,061h,0bah,070h,058h,09eh,07ch,03fh	; 5396
	defb 08ch,009h,06eh,052h,06fh,01dh,09eh,05fh,08ah,070h,09ch,06eh,08bh,05eh,004h,0f5h	; 53a6
; localidad 12: Los rayos que atraviesan las coloreadas vidrieras crean suaves juegos de luz, dando un ambiente de serena paz. Al fondo hay una puerta y
; junto a ella, un cepillo para limosnas
	defb 0b3h,077h,08dh,09eh,086h,077h,060h,072h,09eh,062h,09eh,033h,06fh,09eh,070h,093h	; 53b6
	defb 075h,068h,093h,06bh,09ah,06ch,075h,089h,059h,08dh,096h,071h,075h,09ch,051h,09eh	; 53c6
	defb 070h,03fh,022h,06fh,0dfh,095h,08ah,037h,05ch,07ch,000h,085h,064h,09bh,066h,09bh	; 53d6
	defb 073h,08ah,070h,05dh,032h,076h,09ah,07ch,08ch,071h,06ah,074h,016h,085h,061h,0beh	; 53e6
	defb 04fh,099h,05bh,09bh,073h,097h,09eh,05fh,058h,074h,056h,071h,08bh,074h,05fh,095h	; 53f6
	defb 058h,08bh,073h,074h,05eh,047h,064h,08ah,070h,09ch,09ah,018h,057h,073h,08fh,06eh	; 5406
	defb 074h,011h,092h,05ch,091h,069h,0f5h	; 5416
; localidad 13: La pequeña habitación está adornada con algunos piadosos cuadros y otras cosas propias del culto
	defb 0b3h,074h,012h,060h,025h,074h,097h,067h,049h,065h,04eh,091h,078h,0eah,0dfh,06ch	; 541d
	defb 06bh,091h,06ch,074h,068h,070h,06dh,098h,058h,077h,018h,06ch,05ch,077h,045h,06ch	; 542d
	defb 08dh,077h,05fh,090h,062h,075h,068h,08ch,075h,08fh,03dh,018h,069h,07fh,045h,093h	; 543d
	defb 02dh,0f5h	; 544d
; localidad 14: La calle se extiende de norte a sur, pasando entre la blanqueada iglesita colonial y el desorden del mercado
	defb 0b3h,074h,09ch,06dh,093h,072h,08ch,072h,00fh,05ah,06ah,044h,07ch,091h,06bh,08bh	; 544f
	defb 072h,074h,08ch,054h,064h,08fh,069h,066h,09bh,073h,076h,051h,079h,034h,066h,060h	; 545f
	defb 09ah,06ch,074h,024h,093h,06fh,049h,074h,068h,093h,05bh,096h,06dh,0dfh,086h,07bh	; 546f
	defb 09bh,06fh,06bh,09bh,06ah,07fh,092h,071h,09ch,06ch,090h,0f5h	; 547f
; localidad 15: Te detienes frente a varios puestos en los que se ofrecen todo tipo de cacharros. Son sitios donde se pueden encontrar las cosas más
; insólitas
	defb 0abh,072h,044h,05ah,06ah,06fh,0dfh,023h,076h,072h,074h,089h,06eh,096h,077h,056h	; 548b
	defb 06fh,08bh,077h,09ah,070h,093h,077h,060h,072h,08ch,072h,090h,099h,051h,09ch,09ah	; 549b
	defb 070h,02dh,09bh,073h,05ah,08fh,07dh,09ch,065h,097h,06eh,08dh,05ch,061h,0ach,090h	; 54ab
	defb 070h,027h,05ah,077h,09bh,05bh,09bh,072h,08ch,072h,056h,052h,09ah,070h,06ah,068h	; 54bb
	defb 091h,062h,06eh,00ch,075h,068h,08ch,075h,092h,015h,0dfh,063h,08ch,0e7h,093h,049h	; 54cb
	defb 069h,0f5h	; 54db
; localidad 16: Todo el lugar es una intrincada red de tiendecitas. En estos momentos te encuentras frente una donde se venden frutas y objetos de vidrio
	defb 0abh,090h,005h,07bh,000h,098h,06eh,0dfh,06fh,0dfh,058h,074h,063h,062h,063h,09ch	; 54dd
	defb 06ch,074h,08dh,052h,07ch,05ah,06ah,044h,09ch,049h,069h,061h,035h,078h,077h,092h	; 54ed
	defb 090h,092h,076h,077h,08bh,072h,06ah,045h,076h,08dh,075h,023h,076h,072h,058h,074h	; 54fd
	defb 09bh,05bh,09bh,072h,08ch,072h,089h,06ah,044h,070h,023h,08ah,08bh,075h,05fh,00dh	; 550d
	defb 095h,01ch,05ch,07ch,089h,059h,08dh,096h,090h,0f5h	; 551d
; localidad 17: Estás en otro de los desordenados rincones del mercaducho, frente a un puesto de chatarrería y armas de fuego
	defb 0bah,04dh,015h,0dfh,09ah,070h,090h,062h,07dh,093h,077h,09bh,06fh,06bh,09bh,06ah	; 5527
	defb 06ch,077h,08dh,063h,068h,091h,06fh,07fh,092h,071h,09ch,06ch,08ah,03ch,090h,064h	; 5537
	defb 023h,076h,072h,074h,08ah,070h,056h,06fh,08bh,07dh,03ch,09eh,08bh,06eh,08dh,071h	; 5547
	defb 0e8h,074h,05fh,06eh,092h,069h,07ch,00eh,037h,090h,0f5h	; 5557
; localidad 18: En ésta tenducha se pueden comprar pocas cosas, pero muy variadas
	defb 0bah,070h,0e9h,04dh,074h,08bh,06ah,010h,03ch,074h,08ch,072h,056h,052h,09ah,070h	; 5562
	defb 068h,03ah,08dh,06eh,0dfh,055h,09ch,075h,068h,08ch,069h,064h,08fh,071h,073h,041h	; 5572
	defb 05fh,089h,06eh,096h,06ch,069h,0f5h	; 5582
; localidad 19: Llegas al extremo de la solitaria calle de San Marcos, con el mercado a un lado y la escuela al otro. Hacia el sur comienza el rústico camino
; central de la isla y al norte queda el poblacho
	defb 0b3h,042h,098h,075h,06dh,0dfh,00fh,062h,002h,07dh,093h,074h,08ch,04ah,049h,06eh	; 5589
	defb 096h,074h,09ch,06dh,042h,07ch,01bh,070h,0b2h,06eh,068h,08ch,064h,068h,091h,07bh	; 5599
	defb 092h,071h,09ch,06ch,073h,074h,08ah,070h,093h,06ch,073h,086h,079h,06fh,045h,05eh	; 55a9
	defb 074h,06dh,0dfh,090h,062h,090h,061h,0b7h,065h,040h,07bh,08ch,054h,0dfh,068h,092h	; 55b9
	defb 096h,06ah,085h,09eh,07bh,08dh,0e6h,08ch,05ah,09ch,073h,09ch,05dh,063h,073h,09ch	; 55c9
	defb 076h,08dh,06dh,07ch,093h,074h,036h,093h,074h,05fh,06dh,020h,06bh,08bh,072h,060h	; 55d9
	defb 052h,09eh,07bh,055h,034h,065h,02bh,0f5h	; 55e9
; localidad 20: Estás en un descuidada y lóbrega estancia con una gran arcada que dá al sur y una puerta al este
	defb 0bah,04dh,015h,0dfh,09ah,070h,08ah,070h,09bh,06fh,045h,059h,06ch,074h,05fh,093h	; 55f1
	defb 0e7h,09dh,051h,098h,09eh,078h,066h,02fh,074h,068h,070h,058h,074h,098h,08dh,09eh	; 5601
	defb 070h,06eh,09ch,06ch,074h,060h,072h,09bh,0eah,0dfh,06dh,013h,054h,0dfh,05fh,058h	; 5611
	defb 074h,056h,071h,08bh,074h,06dh,078h,09ah,0f5h	; 5621
; localidad 21: Es un lugar bastante desordenado. En la pared hay una polvorienta pizarra y un mapa de la región
	defb 0bah,08ch,0dfh,08ah,070h,000h,098h,06eh,0dfh,09dh,069h,08bh,066h,08bh,072h,09bh	; 562a
	defb 06fh,06bh,09bh,06ah,06ch,090h,061h,035h,079h,08fh,06eh,052h,01dh,09eh,05fh,058h	; 563a
	defb 074h,055h,093h,089h,06bh,096h,076h,074h,018h,085h,06eh,08dh,074h,05fh,08ah,070h	; 564a
	defb 021h,016h,07ch,093h,074h,051h,098h,04eh,091h,0f5h	; 565a
; localidad 22: Te encuentras en las afueras del pueblo, en el extremo sur. Aunque el terreno está todavía despejado, la frondosa selva empieza a invadirlo
; todo
	defb 0abh,072h,06ah,045h,076h,08dh,075h,09ah,070h,093h,075h,09eh,00eh,071h,069h,07fh	; 5664
	defb 056h,09ah,034h,090h,064h,06ah,07bh,00fh,062h,002h,073h,08ch,054h,061h,0beh,058h	; 5674
	defb 060h,09ah,07bh,08bh,071h,08dh,06ah,090h,078h,0eah,0dfh,02dh,09bh,022h,0e8h,074h	; 5684
	defb 09bh,06fh,012h,095h,06ch,090h,0d3h,079h,023h,05bh,09bh,05ch,074h,08ch,05eh,089h	; 5694
	defb 074h,09ah,03ah,096h,014h,074h,074h,063h,089h,06ch,03eh,093h,073h,02dh,005h,0f5h	; 56a4
; localidad 23: El aula está habitada solamente por el fantasma de chillonas voces infantiles y por unos cuantos pupitres desvencijados
	defb 0bah,04fh,09eh,08ah,047h,078h,0eah,01dh,067h,049h,06ch,074h,08ch,04ah,05dh,076h	; 56b4
	defb 072h,08fh,06bh,07bh,099h,066h,08bh,069h,021h,07ch,03ch,096h,057h,05bh,075h,089h	; 56c4
	defb 019h,06fh,0dfh,063h,099h,066h,05ah,093h,06fh,0dfh,05fh,08fh,06bh,0dfh,058h,077h	; 56d4
	defb 045h,066h,08bh,077h,056h,018h,062h,06fh,0dfh,09bh,06fh,089h,06ah,02fh,095h,06ch	; 56e4
	defb 05ch,0f5h	; 56f4
; localidad 24: Estás en el camino que comunica San Marcos con el sur de la isla
	defb 0bah,04dh,015h,0dfh,06ah,07bh,09ch,05dh,063h,073h,060h,072h,068h,092h,058h,050h	; 56f6
	defb 074h,01bh,070h,0b2h,06eh,09ch,077h,068h,091h,07bh,08ch,054h,07ch,093h,074h,036h	; 5706
	defb 047h,0f5h	; 5716
; localidad 25: 
	defb 0f5h	; 5718
; localidad 26: Si el pueblo es miserable, su cárcel lo es más. El único adorno es un estrecho ventanuco por el que apenas penetra alguna luz
	defb 0ach,096h,07bh,056h,09ah,034h,073h,06fh,031h,036h,071h,067h,042h,064h,03fh,0dfh	; 5719
	defb 09ch,0eah,08dh,09ch,05eh,00ch,073h,06fh,031h,015h,061h,0bah,04fh,0e6h,091h,050h	; 5729
	defb 073h,06ch,06bh,091h,073h,06fh,0dfh,058h,078h,051h,03ch,073h,089h,076h,066h,08ah	; 5739
	defb 09ch,073h,08fh,06bh,07bh,060h,072h,09eh,08fh,06ah,075h,08fh,06ah,09ah,062h,074h	; 5749
	defb 06dh,098h,058h,074h,000h,085h,0f5h	; 5759
; localidad 27: 
	defb 0f5h	; 5760
; localidad 28: 
	defb 0f5h	; 5761
; localidad 29: Estás perdido entre la densa vegetación, hace un calor y una humedad insoportable
	defb 0bah,04dh,015h,009h,071h,09bh,059h,073h,076h,051h,079h,09bh,06ah,08ch,074h,089h	; 5762
	defb 037h,01ch,065h,04eh,091h,064h,097h,065h,072h,08ah,070h,09ch,06dh,06bh,0dfh,05fh	; 5772
	defb 058h,074h,097h,08ah,092h,052h,06ch,0dfh,063h,08ch,090h,08fh,06bh,08bh,067h,042h	; 5782
	defb 0f5h	; 5792
; localidad 30: Náufrago en el mar
	defb 0b1h,0eah,08ah,023h,09eh,098h,073h,06ah,07bh,092h,06eh,0f5h	; 5793
; localidad 31: Plaza norte
	defb 0afh,047h,085h,074h,091h,06bh,053h,0f5h	; 579f
; localidad 32: Playa oeste
	defb 0afh,047h,086h,074h,090h,06fh,053h,0f5h	; 57a7
; localidad 33: Embarcadero
	defb 0bah,02ch,06eh,09ch,06ch,071h,090h,0f5h	; 57af
; localidad 34: Playa este
	defb 0afh,047h,086h,09eh,078h,09ah,0f5h	; 57b7
; localidad 35: Casa Borracho
	defb 0bch,069h,074h,0bdh,06bh,08dh,065h,02bh,0f5h	; 57be
; localidad 36: Calle
	defb 0bch,06dh,042h,0f5h	; 57c7
; localidad 37: Taberna San Marcos
	defb 0abh,067h,071h,091h,074h,01bh,070h,0b2h,06eh,068h,08ch,0f5h	; 57cb
; localidad 38: Iglesia
	defb 0b6h,098h,093h,06fh,040h,0f5h	; 57d7
; localidad 39: Sacristía
	defb 0ach,065h,08dh,096h,04dh,04bh,0f5h	; 57dd
; localidad 40: Calle
	defb 0bch,06dh,042h,0f5h	; 57e4
; localidad 41: Mercado
	defb 0b2h,071h,09ch,06ch,090h,0f5h	; 57e8
; localidad 42: Mercado
	defb 0b2h,071h,09ch,06ch,090h,0f5h	; 57ee
; localidad 43: Mercado
	defb 0b2h,071h,09ch,06ch,090h,0f5h	; 57f4
; localidad 44: Mercado
	defb 0b2h,071h,09ch,06ch,090h,0f5h	; 57fa
; localidad 45: Calle
	defb 0bch,06dh,042h,0f5h	; 5800
; localidad 46: Recibidor de escuela
	defb 0adh,09ah,02fh,09dh,059h,06bh,07ch,06fh,045h,05eh,09eh,0f5h	; 5804
; localidad 47: Despacho del maestro
	defb 0bbh,06fh,08fh,065h,02bh,07fh,021h,06fh,062h,090h,0f5h	; 5810
; localidad 48: Salida del pueblo
	defb 0ach,06dh,059h,09eh,07fh,056h,09ah,034h,090h,0f5h	; 581b
; localidad 49: Aula vacía
	defb 0beh,01fh,074h,089h,065h,04bh,0f5h	; 5825
; localidad 50: Camino del sur
	defb 0bch,05dh,063h,090h,07fh,08ch,054h,0f5h	; 582c
; localidad 51: 
	defb 0f5h	; 5834
; localidad 52: La cárcel
	defb 0b3h,074h,09ch,0eah,08dh,09ch,05eh,0f5h	; 5835
; localidad 53: 
	defb 0f5h	; 583d
; localidad 54: 
	defb 0f5h	; 583e

; ===== LAS LOCALIDADES: donde esta cada texto =====
DATA_localidades:
; donde empieza cada uno
	defw 04e31h,0511ch,0511dh,0511eh,0511fh,0519ah,05214h,05242h	; 583f
	defw 05299h,052d7h,0531eh,05376h,053b6h,0541dh,0544fh,0548bh	; 584f
	defw 054ddh,05527h,05562h,05589h,055f1h,0562ah,05664h,056b4h	; 585f
	defw 056f6h,05718h,05719h,05760h,05761h,05762h,05793h,0579fh	; 586f
	defw 057a7h,057afh,057b7h,057beh,057c7h,057cbh,057d7h,057ddh	; 587f
	defw 057e4h,057e8h,057eeh,057f4h,057fah,05800h,05804h,05810h	; 588f
	defw 0581bh,05825h,0582ch,05834h,05835h,0583dh,0583eh	; 589f
; desde 0: nada
	defb 0ffh	; 58ad
; desde 1: nada
	defb 0ffh	; 58ae
; desde 2: nada
	defb 0ffh	; 58af
; desde 3: nada
	defb 0ffh	; 58b0
; desde 4: N a 4, S a 4, E a 4, O a 4, NO a 4, NE a 4, SE a 4, SO a 4
	defb 001h,004h,002h,004h,003h,004h,004h,004h,006h,004h,005h,004h,007h,004h,008h,004h	; 58b1
	defb 0ffh	; 58c1
; desde 5: N a 7, S a 10, E a 11
	defb 001h,007h,002h,00ah,003h,00bh,0ffh	; 58c2
; desde 6: N a 4, E a 7
	defb 001h,004h,003h,007h,0ffh	; 58c9
; desde 7: N a 4, S a 5, E a 8, O a 6, SUBE a 7
	defb 001h,004h,002h,005h,003h,008h,004h,006h,009h,007h,0ffh	; 58ce
; desde 8: N a 4, O a 7, S a 11
	defb 001h,004h,004h,007h,002h,00bh,0ffh	; 58d9
; desde 9: E a 10
	defb 003h,00ah,0ffh	; 58e0
; desde 10: N a 5, S a 14, O a 9
	defb 001h,005h,002h,00eh,004h,009h,0ffh	; 58e3
; desde 11: N a 8, O a 5
	defb 001h,008h,004h,005h,0ffh	; 58ea
; desde 12: O a 14, E a 13
	defb 004h,00eh,003h,00dh,0ffh	; 58ef
; desde 13: O a 12
	defb 004h,00ch,0ffh	; 58f4
; desde 14: N a 10, S a 19, E a 12, O a 16
	defb 001h,00ah,002h,013h,003h,00ch,004h,010h,0ffh	; 58f7
; desde 15: N a 29, E a 16, S a 17, O a 29
	defb 001h,01dh,003h,010h,002h,011h,004h,01dh,0ffh	; 5900
; desde 16: O a 15, E a 14, S a 18
	defb 004h,00fh,003h,00eh,002h,012h,0ffh	; 5909
; desde 17: N a 15, E a 18, S a 29, O a 29
	defb 001h,00fh,003h,012h,002h,01dh,004h,01dh,0ffh	; 5910
; desde 18: N a 16, E a 19, O a 17, S a 29
	defb 001h,010h,003h,013h,004h,011h,002h,01dh,0ffh	; 5919
; desde 19: N a 14, S a 22, E a 20, O a 18
	defb 001h,00eh,002h,016h,003h,014h,004h,012h,0ffh	; 5922
; desde 20: S a 23, E a 21, O a 19
	defb 002h,017h,003h,015h,004h,013h,0ffh	; 592b
; desde 21: O a 20
	defb 004h,014h,0ffh	; 5932
; desde 22: N a 19, S a 24, O a 29
	defb 001h,013h,002h,018h,004h,01dh,0ffh	; 5935
; desde 23: N a 20
	defb 001h,014h,0ffh	; 593c
; desde 24: N a 22, E a 29, S a 24, O a 29
	defb 001h,016h,003h,01dh,002h,018h,004h,01dh,0ffh	; 593f
; desde 25: nada
	defb 0ffh	; 5948
; desde 26: nada
	defb 0ffh	; 5949
; desde 27: nada
	defb 0ffh	; 594a
; desde 28: nada
	defb 0ffh	; 594b
; desde 29: nada
	defb 0ffh	; 594c
; desde 30: nada
	defb 0ffh	; 594d
; desde 31: nada
	defb 0ffh	; 594e
; desde 32: nada
	defb 0ffh	; 594f
; desde 33: nada
	defb 0ffh	; 5950
; desde 34: nada
	defb 0ffh	; 5951
; desde 35: nada
	defb 0ffh	; 5952
; desde 36: nada
	defb 0ffh	; 5953
; desde 37: nada
	defb 0ffh	; 5954
; desde 38: nada
	defb 0ffh	; 5955
; desde 39: nada
	defb 0ffh	; 5956
; desde 40: nada
	defb 0ffh	; 5957
; desde 41: nada
	defb 0ffh	; 5958
; desde 42: nada
	defb 0ffh	; 5959
; desde 43: nada
	defb 0ffh	; 595a
; desde 44: nada
	defb 0ffh	; 595b
; desde 45: nada
	defb 0ffh	; 595c
; desde 46: nada
	defb 0ffh	; 595d
; desde 47: nada
	defb 0ffh	; 595e
; desde 48: nada
	defb 0ffh	; 595f
; desde 49: nada
	defb 0ffh	; 5960
; desde 50: nada
	defb 0ffh	; 5961
; desde 51: nada
	defb 0ffh	; 5962
; desde 52: nada
	defb 0ffh	; 5963
; desde 53: nada
	defb 0ffh	; 5964
; desde 54: nada
	defb 0ffh	; 5965

; ===== LAS CONEXIONES: palabra y localidad =====
DATA_conexiones:
; donde empieza la de cada localidad
	defw 058adh,058aeh,058afh,058b0h,058b1h,058c2h,058c9h,058ceh	; 5966
	defw 058d9h,058e0h,058e3h,058eah,058efh,058f4h,058f7h,05900h	; 5976
	defw 05909h,05910h,05919h,05922h,0592bh,05932h,05935h,0593ch	; 5986
	defw 0593fh,05948h,05949h,0594ah,0594bh,0594ch,0594dh,0594eh	; 5996
	defw 0594fh,05950h,05951h,05952h,05953h,05954h,05955h,05956h	; 59a6
	defw 05957h,05958h,05959h,0595ah,0595bh,0595ch,0595dh,0595eh	; 59b6
	defw 0595fh,05960h,05961h,05962h,05963h,05964h,05965h	; 59c6

; ===== EL NOMBRE Y EL ADJETIVO DE CADA OBJETO =====
DATA_palabras_de_objetos:
	defb 032h,0ffh	; 59d4
	defb 033h,0ffh	; 59d6
	defb 0ffh,0ffh	; 59d8
	defb 056h,0ffh	; 59da
	defb 032h,0ffh	; 59dc
	defb 034h,0ffh	; 59de
	defb 048h,0ffh	; 59e0
	defb 036h,0ffh	; 59e2
	defb 040h,0ffh	; 59e4
	defb 041h,0ffh	; 59e6
	defb 042h,0ffh	; 59e8
	defb 043h,0ffh	; 59ea
	defb 044h,0ffh	; 59ec
	defb 045h,0ffh	; 59ee
	defb 046h,0ffh	; 59f0
	defb 047h,0ffh	; 59f2
	defb 05ah,0ffh	; 59f4
	defb 05ah,0ffh	; 59f6
	defb 038h,0ffh	; 59f8
	defb 039h,0ffh	; 59fa
	defb 03bh,0ffh	; 59fc
	defb 03ah,0ffh	; 59fe
	defb 03ah,0ffh	; 5a00
	defb 04bh,0ffh	; 5a02
	defb 04eh,0ffh	; 5a04
	defb 04fh,0ffh	; 5a06
	defb 050h,0ffh	; 5a08
	defb 058h,0ffh	; 5a0a
	defb 0ffh,0ffh	; 5a0c
	defb 0ffh,0ffh	; 5a0e
	defb 0ffh,0ffh	; 5a10
	defb 0ffh,0ffh	; 5a12
	defb 0ffh,0ffh	; 5a14
	defb 0ffh,0ffh	; 5a16
	defb 0ffh,0ffh	; 5a18
	defb 054h,0ffh	; 5a1a
	defb 055h,0ffh	; 5a1c
	defb 057h,0ffh	; 5a1e
	defb 051h,0ffh	; 5a20
	defb 053h,0ffh	; 5a22
	defb 059h,0ffh	; 5a24
	defb 050h,0ffh	; 5a26
	defb 06bh,0ffh	; 5a28
	defb 0ffh,0ffh	; 5a2a
	defb 067h,0ffh	; 5a2c
	defb 03fh,0ffh	; 5a2e
	defb 03ch,0ffh	; 5a30
	defb 03dh,0ffh	; 5a32
	defb 03eh,0ffh	; 5a34
	defb 049h,0ffh	; 5a36
	defb 0ffh,0ffh	; 5a38

; ===== LO QUE PESA: bit 6, guarda cosas; bit 7, se puede poner =====
DATA_pesos:
	defb 009h,041h,041h,07fh,009h,006h,001h,001h,086h,006h,006h,081h,001h,001h,001h,081h	; 5a3a
	defb 001h,001h,005h,081h,001h,001h,001h,001h,081h,083h,001h,043h,07fh,081h,081h,081h	; 5a4a
	defb 081h,081h,03fh,003h,001h,001h,00ah,007h,001h,001h,03fh,001h,041h,001h,001h,001h	; 5a5a
	defb 001h,001h,001h	; 5a6a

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
	defb 040h,008h	; 5a6d
	defb 040h,08bh	; 5a6f
	defb 000h,000h	; 5a71
	defb 040h,000h	; 5a73
	defb 054h,008h	; 5a75
	defb 014h,088h	; 5a77
	defb 014h,000h	; 5a79
	defb 044h,080h	; 5a7b
	defb 010h,002h	; 5a7d
	defb 070h,000h	; 5a7f
	defb 070h,000h	; 5a81
	defb 0c0h,082h	; 5a83
	defb 051h,080h	; 5a85
	defb 051h,080h	; 5a87
	defb 090h,080h	; 5a89
	defb 050h,002h	; 5a8b
	defb 050h,081h	; 5a8d
	defb 050h,081h	; 5a8f
	defb 060h,000h	; 5a91
	defb 040h,081h	; 5a93
	defb 000h,081h	; 5a95
	defb 0c0h,002h	; 5a97
	defb 040h,002h	; 5a99
	defb 040h,081h	; 5a9b
	defb 010h,002h	; 5a9d
	defb 080h,002h	; 5a9f
	defb 040h,083h	; 5aa1
	defb 000h,008h	; 5aa3
	defb 050h,000h	; 5aa5
	defb 040h,001h	; 5aa7
	defb 040h,001h	; 5aa9
	defb 040h,001h	; 5aab
	defb 040h,001h	; 5aad
	defb 040h,001h	; 5aaf
	defb 000h,000h	; 5ab1
	defb 000h,002h	; 5ab3
	defb 040h,081h	; 5ab5
	defb 040h,000h	; 5ab7
	defb 020h,000h	; 5ab9
	defb 000h,000h	; 5abb
	defb 009h,002h	; 5abd
	defb 040h,083h	; 5abf
	defb 040h,000h	; 5ac1
	defb 040h,080h	; 5ac3
	defb 000h,000h	; 5ac5
	defb 042h,000h	; 5ac7
	defb 042h,006h	; 5ac9
	defb 002h,006h	; 5acb
	defb 042h,006h	; 5acd
	defb 05ah,002h	; 5acf
	defb 042h,000h	; 5ad1

; ===== DONDE EMPIEZA CADA OBJETO: 252 en ninguna parte, 253 puesto, 254 encima =====
DATA_donde_empiezan:
; 0 Un quinqué encendido.: en ninguna parte
; 1 Un sobre.: en ninguna parte
; 2 : en ninguna parte
; 3 Un barril.: en ninguna parte
; 4 Un quinqué.: 15
; 5 Una botella.: 16
; 6 Una garrafa.: 18
; 7 Un vaso.: en ninguna parte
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
; 28 : 42
; 29 : en ninguna parte
; 30 : en ninguna parte
; 31 : en ninguna parte
; 32 : 54
; 33 : en ninguna parte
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
	defb 0fch,0fch,0fch,0fch,00fh,010h,012h,0fch,00fh,011h,011h,0fch,010h,010h,011h,012h	; 5ad3
	defb 00fh,0fch,008h,0fch,0fch,0fch,0fch,0fch,012h,0fch,001h,0fch,02ah,0fch,0fch,0fch	; 5ae3
	defb 036h,0fch,0fch,009h,031h,003h,017h,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; 5af3
	defb 0fch,0fch,0fch,0ffh	; 5b03
; 0, _ _: AT 0; ZERO 255; ANYKEY; SET 255
	defb 000h,000h,00bh,0ffh,018h,02fh,0ffh,0ffh	; 5b07
; 0, _ _: AT 0; WINDOW 1; WINAT 0,0; WINSIZE 25,127; CLS; TAB 8; DESC 0; ANYKEY; CLS; PROCESS 11; GOTO 4
	defb 000h,000h,04eh,001h,052h,000h,000h,06bh,019h,07fh,01dh,076h,008h,013h,000h,018h	; 5b0f
	defb 01dh,04bh,00bh,025h,004h,0ffh	; 5b1f
; 0, _ _: ATGT 29; MESSAGE 0; ANYKEY; GOTO 0; RESTART
	defb 002h,01dh,026h,000h,018h,025h,000h,075h,0ffh	; 5b25
; 0, _ _: AT 27; ZERO 252; PICTURE 27; PROCESS 45; WINDOW 0; DISPLAY 0; ANYKEY; WINDOW 7; CLS; WINDOW 1; GOTO 28
	defb 000h,01bh,00bh,0fch,054h,01bh,04bh,02dh,04eh,000h,01ch,000h,018h,04eh,007h,01dh	; 5b2e
	defb 04eh,001h,025h,01ch,0ffh	; 5b3e
; 0, _ _: AT 27; DESC 27; ANYKEY; GOTO 28
	defb 000h,01bh,013h,01bh,018h,025h,01ch,0ffh	; 5b43
; 0, _ _: AT 28; ZERO 252; PICTURE 28; CLEAR 85; PROCESS 44; WINDOW 7; CLS; WINDOW 0; PROCESS 42; WINDOW 1; END
	defb 000h,01ch,00bh,0fch,054h,01ch,030h,055h,04bh,02ch,04eh,007h,01dh,04eh,000h,04bh	; 5b4b
	defb 02ah,04eh,001h,015h,0ffh	; 5b5b
; 0, _ _: AT 28; DESC 28; ANYKEY; END
	defb 000h,01ch,013h,01ch,018h,015h,0ffh	; 5b60
; 0, _ _: COPYFF 38,2; AT 11; NOTEQ 155,11; CLEAR 2
	defb 07dh,026h,002h,000h,00bh,04fh,09bh,00bh,030h,002h,0ffh	; 5b67
; 0, _ _: ATGT 14; ATLT 19; LET 2,15
	defb 002h,00eh,003h,013h,033h,002h,00fh,0ffh	; 5b72
; 0, _ _: AT 7; CLEAR 2
	defb 000h,007h,030h,002h,0ffh	; 5b7a
; 0, _ _: ATGT 5; NOTAT 7; ATLT 9; LET 2,7
	defb 002h,005h,001h,007h,003h,009h,033h,002h,007h,0ffh	; 5b7f
; 0, _ _: ZERO 252; NOTZERO 2; NOTSAME 2,85; PICTURE @2; PROCESS 44; WINDOW 0; PROCESS 43; COPYFF 2,85; SKIP 1
	defb 00bh,0fch,00ch,002h,050h,002h,055h,0d4h,002h,04bh,02ch,04eh,000h,04bh,02bh,07dh	; 5b89
	defb 002h,055h,074h,001h,0ffh	; 5b99
; 0, _ _: NOTZERO 85; NOTSAME 2,85; PROCESS 45; PROCESS 47
	defb 00ch,055h,050h,002h,055h,04bh,02dh,04bh,02fh,0ffh	; 5b9e
; 0, _ _: WINDOW 3; PRINTAT 0,0; SYSMESS 115; TAB 0
	defb 04eh,003h,063h,000h,000h,036h,073h,076h,000h,0ffh	; 5ba8
; 0, _ _: ZERO 28; GT 38,3; LT 38,27; COPYFF 38,2; PLUS 2,26; DESC @2
	defb 00bh,01ch,00eh,026h,003h,00fh,026h,01bh,07dh,026h,002h,031h,002h,01ah,093h,002h	; 5bb2
	defb 0ffh	; 5bc2
; 0, _ _: ZERO 28; AT 29; SYSMESS 34
	defb 00bh,01ch,000h,01dh,036h,022h,0ffh	; 5bc3
; 0, _ _: NOTZERO 28; SYSMESS 5
	defb 00ch,01ch,036h,005h,0ffh	; 5bca
; 0, _ _: CLEAR 87; WINDOW 1; NOTZERO 28; SYSMESS 0
	defb 030h,057h,04eh,001h,00ch,01ch,036h,000h,0ffh	; 5bcf
; 0, _ _: ZERO 28; DESC @38
	defb 00bh,01ch,093h,026h,0ffh	; 5bd8
; 0, _ _: PROCESS 3
	defb 04bh,003h,0ffh	; 5bdd
; 0, _ _: PROCESS 1
	defb 04bh,001h,0ffh	; 5be0

; ----- proceso 0: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_0:
; _ _
	defb 0ffh,0ffh,007h,05bh	; 5be3
; _ _
	defb 0ffh,0ffh,00fh,05bh	; 5be7
; _ _
	defb 0ffh,0ffh,025h,05bh	; 5beb
; _ _
	defb 0ffh,0ffh,02eh,05bh	; 5bef
; _ _
	defb 0ffh,0ffh,043h,05bh	; 5bf3
; _ _
	defb 0ffh,0ffh,04bh,05bh	; 5bf7
; _ _
	defb 0ffh,0ffh,060h,05bh	; 5bfb
; _ _
	defb 0ffh,0ffh,067h,05bh	; 5bff
; _ _
	defb 0ffh,0ffh,072h,05bh	; 5c03
; _ _
	defb 0ffh,0ffh,07ah,05bh	; 5c07
; _ _
	defb 0ffh,0ffh,07fh,05bh	; 5c0b
; _ _
	defb 0ffh,0ffh,089h,05bh	; 5c0f
; _ _
	defb 0ffh,0ffh,09eh,05bh	; 5c13
; _ _
	defb 0ffh,0ffh,0a8h,05bh	; 5c17
; _ _
	defb 0ffh,0ffh,0b2h,05bh	; 5c1b
; _ _
	defb 0ffh,0ffh,0c3h,05bh	; 5c1f
; _ _
	defb 0ffh,0ffh,0cah,05bh	; 5c23
; _ _
	defb 0ffh,0ffh,0cfh,05bh	; 5c27
; _ _
	defb 0ffh,0ffh,0d8h,05bh	; 5c2b
; _ _
	defb 0ffh,0ffh,0ddh,05bh	; 5c2f
; _ _
	defb 0ffh,0ffh,0e0h,05bh	; 5c33
; fin del proceso 0
	defb 000h,000h	; 5c37
; 1, _ _: PROCESS 12; MINUS 157,1; EQ 156,6; EQ 157,1; CLEAR 156
	defb 04bh,00ch,032h,09dh,001h,00dh,09ch,006h,00dh,09dh,001h,030h,09ch,0ffh	; 5c39
; 1, _ _: MINUS 162,1; MINUS 172,1; MINUS 152,1; MINUS 70,1; MINUS 77,1
	defb 032h,0a2h,001h,032h,0ach,001h,032h,098h,001h,032h,046h,001h,032h,04dh,001h,0ffh	; 5c47
; 1, _ _: CARRIED 5; NOTZERO 223; NOTZERO 227; CHANCE 15; SETCO @231; SYSMESS 92; MINUS 227,1; ZERO 227; SETCO 5; SYSMESS 75; PROCESS 40; SYSMESS 51
	defb 008h,005h,00ch,0dfh,00ch,0e3h,00ah,00fh,0b8h,0e7h,036h,05ch,032h,0e3h,001h,00bh	; 5c57
	defb 0e3h,038h,005h,036h,04bh,04bh,028h,036h,033h,0ffh	; 5c67
; 1, _ _: MINUS 131,1; EQ 131,1; SYSMESS 107; GOTO 28; SET 87; RESTART
	defb 032h,083h,001h,00dh,083h,001h,036h,06bh,025h,01ch,02fh,057h,075h,0ffh	; 5c71
; 1, _ _: ISNOTAT 0,252; MINUS 226,1; ZERO 226; SWAP 4,0; PRESENT 4; SYSMESS 118; SET 87; RESTART
	defb 058h,000h,0fch,032h,0e2h,001h,00bh,0e2h,02dh,004h,000h,004h,004h,036h,076h,02fh	; 5c7f
	defb 057h,075h,0ffh	; 5c8f
; 1, _ _: PROCESS 4
	defb 04bh,004h,0ffh	; 5c92
; 1, _ _: LET 130,144
	defb 033h,082h,090h,0ffh	; 5c95
; 1, _ _: CLEAR @130; PLUS 130,5; LT 130,205; SKIP 255
	defb 0b0h,082h,031h,082h,005h,00fh,082h,0cdh,074h,0ffh,0ffh	; 5c99
; 1, _ _: PARSE 0; PROCESS 2; REDO
	defb 049h,000h,04bh,002h,06ch,0ffh	; 5ca4
; 1, _ _: EQ 31,255; PLUS 32,1; CLEAR 31; SKIP 1
	defb 00dh,01fh,0ffh,031h,020h,001h,030h,01fh,074h,001h,0ffh	; 5caa
; 1, _ _: PLUS 31,1
	defb 031h,01fh,001h,0ffh	; 5cb5
; 1, DECIR _: EQ 34,255; PROCESS 26; ISNDONE; SYSMESS 66; REDO
	defb 00dh,022h,0ffh,04bh,01ah,073h,036h,042h,06ch,0ffh	; 5cb9
; 1, _ _: WHATO
	defb 064h,0ffh	; 5cc3
; 1, _ _: GT 33,19; LT 33,33; SYNONYM 89,255
	defb 00eh,021h,013h,00fh,021h,021h,024h,059h,0ffh,0ffh	; 5cc5
; 1, CóMO _: SYNONYM 110,255
	defb 024h,06eh,0ffh,0ffh	; 5ccf
; 1, DAR _: HASAT 1; PROCESS 31; COPYFF 210,34; PLUS 34,46
	defb 03ah,001h,04bh,01fh,07dh,0d2h,022h,031h,022h,02eh,0ffh	; 5cd3
; 1, PON _: PREP 2; HASAT 1; SYNONYM 62,255
	defb 044h,002h,03ah,001h,024h,03eh,0ffh,0ffh	; 5cde
; 1, PON _: PREP 2; SYNONYM 83,255
	defb 044h,002h,024h,053h,0ffh,0ffh	; 5ce6
; 1, _ _: PROCESS 5; ISDONE; REDO
	defb 04bh,005h,072h,06ch,0ffh	; 5cec
; 1, _ _: LT 33,14; AT 29; PROCESS 15; RESTART
	defb 00fh,021h,00eh,000h,01dh,04bh,00fh,075h,0ffh	; 5cf1
; 1, _ _: COPYFF 38,2; MOVE 38; COPYFF 2,69; PROCESS 28; RESTART
	defb 07dh,026h,002h,06ah,026h,07dh,002h,045h,04bh,01ch,075h,0ffh	; 5cfa
; 1, _ _: NEWTEXT; GT 33,13; SYSMESS 8; REDO
	defb 05ch,00eh,021h,00dh,036h,008h,06ch,0ffh	; 5d06
; 1, _ _: SYSMESS 7; LT 33,9; SYSMESS 3
	defb 036h,007h,00fh,021h,009h,036h,003h,0ffh	; 5d0e
; 1, _ _: COPYFF 33,2; PLUS 2,161; SYSMESS @2; SYSMESS 4; PROCESS 16; REDO
	defb 07dh,021h,002h,031h,002h,0a1h,0b6h,002h,036h,004h,04bh,010h,06ch,0ffh	; 5d16

; ----- proceso 1: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_1:
; _ _
	defb 0ffh,0ffh,039h,05ch	; 5d24
; _ _
	defb 0ffh,0ffh,047h,05ch	; 5d28
; _ _
	defb 0ffh,0ffh,057h,05ch	; 5d2c
; _ _
	defb 0ffh,0ffh,071h,05ch	; 5d30
; _ _
	defb 0ffh,0ffh,07fh,05ch	; 5d34
; _ _
	defb 0ffh,0ffh,092h,05ch	; 5d38
; _ _
	defb 0ffh,0ffh,095h,05ch	; 5d3c
; _ _
	defb 0ffh,0ffh,099h,05ch	; 5d40
; _ _
	defb 0ffh,0ffh,0a4h,05ch	; 5d44
; _ _
	defb 0ffh,0ffh,0aah,05ch	; 5d48
; _ _
	defb 0ffh,0ffh,0b5h,05ch	; 5d4c
; DECIR _
	defb 059h,0ffh,0b9h,05ch	; 5d50
; _ _
	defb 0ffh,0ffh,0c3h,05ch	; 5d54
; _ _
	defb 0ffh,0ffh,0c5h,05ch	; 5d58
; CóMO _
	defb 027h,0ffh,0cfh,05ch	; 5d5c
; DAR _
	defb 030h,0ffh,0d3h,05ch	; 5d60
; PON _
	defb 040h,0ffh,0deh,05ch	; 5d64
; PON _
	defb 040h,0ffh,0e6h,05ch	; 5d68
; _ _
	defb 0ffh,0ffh,0ech,05ch	; 5d6c
; _ _
	defb 0ffh,0ffh,0f1h,05ch	; 5d70
; _ _
	defb 0ffh,0ffh,0fah,05ch	; 5d74
; _ _
	defb 0ffh,0ffh,006h,05dh	; 5d78
; _ _
	defb 0ffh,0ffh,00eh,05dh	; 5d7c
; _ _
	defb 0ffh,0ffh,016h,05dh	; 5d80
; fin del proceso 1
	defb 000h,000h	; 5d84
; 2, _ _: HASAT 87; NEWLINE; SYSMESS 35; DONE
	defb 03ah,057h,034h,036h,023h,016h,0ffh	; 5d86
; 2, _ _: SYSMESS 6
	defb 036h,006h,0ffh	; 5d8d

; ----- proceso 2: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_2:
; _ _
	defb 0ffh,0ffh,086h,05dh	; 5d90
; _ _
	defb 0ffh,0ffh,08dh,05dh	; 5d94
; fin del proceso 2
	defb 000h,000h	; 5d98
; 3, _ _: ATGT 14; ATLT 19; COPYFF 38,180
	defb 002h,00eh,003h,013h,07dh,026h,0b4h,0ffh	; 5d9a
; 3, _ _: SYSMESS 4
	defb 036h,004h,0ffh	; 5da2
; 3, _ _: AT 12; ISNOTAT 18,252; MES 48; SYSMESS 4; SET 169
	defb 000h,00ch,058h,012h,0fch,04dh,030h,036h,004h,02fh,0a9h,0ffh	; 5da5
; 3, _ _: AT 11; ZERO 90; SET 90; SET 164; SET 159; SET 154; MES 47; SYSMESS 4
	defb 000h,00bh,00bh,05ah,02fh,05ah,02fh,0a4h,02fh,09fh,02fh,09ah,04dh,02fh,036h,004h	; 5db1
	defb 0ffh	; 5dc1
; 3, _ _: AT 21; ZERO 91; SET 91; SET 174; MES 49; SYSMESS 4
	defb 000h,015h,00bh,05bh,02fh,05bh,02fh,0aeh,04dh,031h,036h,004h,0ffh	; 5dc2
; 3, _ _: EQ 156,10; ZERO 158; NOTZERO 155; NOTSAME 38,155; NOTAT 4; NOTAT 26; COPYFF 38,155; CLEAR 2; PROCESS 10; SYSMESS 129; SET 159
	defb 00dh,09ch,00ah,00bh,09eh,00ch,09bh,050h,026h,09bh,001h,004h,001h,01ah,07dh,026h	; 5dcf
	defb 09bh,030h,002h,04bh,00ah,036h,081h,02fh,09fh,0ffh	; 5ddf
; 3, _ _: CHANCE 25; PROCESS 68
	defb 00ah,019h,04bh,044h,0ffh	; 5de9
; 3, _ _: AT 7; SAME 38,155; NOTEQ 156,10; CLEAR 2; PROCESS 10; MES 60; SYSMESS 4; SET 159
	defb 000h,007h,04ch,026h,09bh,04fh,09ch,00ah,030h,002h,04bh,00ah,04dh,03ch,036h,004h	; 5dee
	defb 02fh,09fh,0ffh	; 5dfe
; 3, _ _: LISTOBJ; PROCESS 22
	defb 03ch,04bh,016h,0ffh	; 5e01
; 3, _ _: SAME 38,155; NOTEQ 156,6; NOTEQ 156,10; ZERO 159; CLEAR 2; PROCESS 10; MES 19; AT 8; EQ 156,3; MES 31
	defb 04ch,026h,09bh,04fh,09ch,006h,04fh,09ch,00ah,00bh,09fh,030h,002h,04bh,00ah,04dh	; 5e05
	defb 013h,000h,008h,00dh,09ch,003h,04dh,01fh,0ffh	; 5e15
; 3, _ _: SAME 38,160; ZERO 162; ZERO 164; MES 33; PROCESS 60; SYSMESS 68
	defb 04ch,026h,0a0h,00bh,0a2h,00bh,0a4h,04dh,021h,04bh,03ch,036h,044h,0ffh	; 5e1e
; 3, _ _: AT 21; LT 173,255; SKIP 3
	defb 000h,015h,00fh,0adh,0ffh,074h,003h,0ffh	; 5e2c
; 3, _ _: SAME 38,170; ZERO 172; ZERO 171; MES 109; MES 112; SAME 38,155; SYSMESS 65; SPACE; MES 113; SET 65
	defb 04ch,026h,0aah,00bh,0ach,00bh,0abh,04dh,06dh,04dh,070h,04ch,026h,09bh,036h,041h	; 5e34
	defb 039h,04dh,071h,02fh,041h,0ffh	; 5e44
; 3, _ _: SAME 38,170; ZERO 172; ZERO 171; SET 171; SYSMESS 68; SKIP 1
	defb 04ch,026h,0aah,00bh,0ach,00bh,0abh,02fh,0abh,036h,044h,074h,001h,0ffh	; 5e4a
; 3, _ _: SAME 38,155; SAME 155,170; ZERO 65; MES 109; MES 113; SYSMESS 68; SET 65
	defb 04ch,026h,09bh,04ch,09bh,0aah,00bh,041h,04dh,06dh,04dh,071h,036h,044h,02fh,041h	; 5e58
	defb 0ffh	; 5e68
; 3, _ _: NEWLINE
	defb 034h,0ffh	; 5e69

; ----- proceso 3: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_3:
; _ _
	defb 0ffh,0ffh,09ah,05dh	; 5e6b
; _ _
	defb 0ffh,0ffh,0a2h,05dh	; 5e6f
; _ _
	defb 0ffh,0ffh,0a5h,05dh	; 5e73
; _ _
	defb 0ffh,0ffh,0b1h,05dh	; 5e77
; _ _
	defb 0ffh,0ffh,0c2h,05dh	; 5e7b
; _ _
	defb 0ffh,0ffh,0cfh,05dh	; 5e7f
; _ _
	defb 0ffh,0ffh,0e9h,05dh	; 5e83
; _ _
	defb 0ffh,0ffh,0eeh,05dh	; 5e87
; _ _
	defb 0ffh,0ffh,001h,05eh	; 5e8b
; _ _
	defb 0ffh,0ffh,005h,05eh	; 5e8f
; _ _
	defb 0ffh,0ffh,01eh,05eh	; 5e93
; _ _
	defb 0ffh,0ffh,02ch,05eh	; 5e97
; _ _
	defb 0ffh,0ffh,034h,05eh	; 5e9b
; _ _
	defb 0ffh,0ffh,04ah,05eh	; 5e9f
; _ _
	defb 0ffh,0ffh,058h,05eh	; 5ea3
; _ _
	defb 0ffh,0ffh,069h,05eh	; 5ea7
; fin del proceso 3
	defb 000h,000h	; 5eab
; 4, _ _: AT 4; EQ 74,1; MESSAGE 7; SET 87; GOTO 28; RESTART
	defb 000h,004h,00dh,04ah,001h,026h,007h,02fh,057h,025h,01ch,075h,0ffh	; 5ead
; 4, _ _: AT 4; NOTZERO 74; LT 74,4; MESSAGE 6
	defb 000h,004h,00ch,04ah,00fh,04ah,004h,026h,006h,0ffh	; 5eba
; 4, _ _: AT 4; MINUS 74,1
	defb 000h,004h,032h,04ah,001h,0ffh	; 5ec4
; 4, _ _: NOTEQ 64,6; PLUS 64,1; EQ 64,6; PLACE 3,6; AT 6; MESSAGE 78
	defb 04fh,040h,006h,031h,040h,001h,00dh,040h,006h,02eh,003h,006h,000h,006h,026h,04eh	; 5eca
	defb 0ffh	; 5eda
; 4, _ _: CARRIED 37; SWAP 21,37; PLUS 253,3; MESSAGE 81; DONE
	defb 008h,025h,02dh,015h,025h,031h,0fdh,003h,026h,051h,016h,0ffh	; 5edb
; 4, _ _: ATGT 4; NOTAT 6; NOTAT 7; NOTAT 8; ATLT 24; NOTWORN 15; NOTWORN 11; MES 94; MESSAGE 95; PROCESS 14; GOTO 26; PROCESS 28; NEWTEXT; SET 87; LET
; 84,5; RESTART
	defb 002h,004h,001h,006h,001h,007h,001h,008h,003h,018h,007h,00fh,007h,00bh,04dh,05eh	; 5ee7
	defb 026h,05fh,04bh,00eh,025h,01ah,04bh,01ch,05ch,02fh,057h,033h,054h,005h,075h,0ffh	; 5ef7
; 4, _ _: MINUS 84,1; EQ 84,1; MESSAGE 93; SET 87; GOTO 28; RESTART
	defb 032h,054h,001h,00dh,054h,001h,026h,05dh,02fh,057h,025h,01ch,075h,0ffh	; 5f07
; 4, _ _: AT 11; SAME 38,150; SAME 38,155; EQ 156,10; MESSAGE 130; ANYKEY; MES 131; MES 29; SYSMESS 69; ANYKEY; MESSAGE 50; SET 87; GOTO 28; RESTART
	defb 000h,00bh,04ch,026h,096h,04ch,026h,09bh,00dh,09ch,00ah,026h,082h,018h,04dh,083h	; 5f15
	defb 04dh,01dh,036h,045h,018h,026h,032h,02fh,057h,025h,01ch,075h,0ffh	; 5f25
; 4, _ _: AT 11; SAME 38,150; PROCESS 57
	defb 000h,00bh,04ch,026h,096h,04bh,039h,0ffh	; 5f32
; 4, _ _: SAME 38,160; ZERO 161; ZERO 162; ZERO 164; MES 33; PROCESS 60; SYSMESS 69
	defb 04ch,026h,0a0h,00bh,0a1h,00bh,0a2h,00bh,0a4h,04dh,021h,04bh,03ch,036h,045h,0ffh	; 5f3a
; 4, _ _: GT 86,11; MESSAGE 122; PAUSE 100; CLEAR 79; DESTROY 21; DESTROY 22; MESSAGE 123; CLEAR 86; PROCESS 14; GOTO 8; PROCESS 28; SET 87; RESTART
	defb 00eh,056h,00bh,026h,07ah,023h,064h,030h,04fh,02bh,015h,02bh,016h,026h,07bh,030h	; 5f4a
	defb 056h,04bh,00eh,025h,008h,04bh,01ch,02fh,057h,075h,0ffh	; 5f5a
; 4, _ _: MINUS 86,1
	defb 032h,056h,001h,0ffh	; 5f65
; 4, _ _: EQ 156,2; GT 157,2; NOTEQ 157,4; CLEAR 2; PROCESS 10; SYSMESS 109; MES 21; SYSMESS 69
	defb 00dh,09ch,002h,00eh,09dh,002h,04fh,09dh,004h,030h,002h,04bh,00ah,036h,06dh,04dh	; 5f69
	defb 015h,036h,045h,0ffh	; 5f79
; 4, _ _: EQ 156,1; SAME 155,38; CHANCE 15; CLEAR 2; PROCESS 10; MESSAGE 145; DONE
	defb 00dh,09ch,001h,04ch,09bh,026h,00ah,00fh,030h,002h,04bh,00ah,026h,091h,016h,0ffh	; 5f7d
; 4, _ _: EQ 156,1; SAME 155,38; CHANCE 15; CLEAR 2; PROCESS 10; MESSAGE 146; DONE
	defb 00dh,09ch,001h,04ch,09bh,026h,00ah,00fh,030h,002h,04bh,00ah,026h,092h,016h,0ffh	; 5f8d
; 4, _ _: EQ 156,2; EQ 157,1; LET 156,1; CLEAR 2; PROCESS 10; SYSMESS 109; MES 22; SYSMESS 69
	defb 00dh,09ch,002h,00dh,09dh,001h,033h,09ch,001h,030h,002h,04bh,00ah,036h,06dh,04dh	; 5f9d
	defb 016h,036h,045h,0ffh	; 5fad
; 4, _ _: NOTEQ 156,3; SKIP 2
	defb 04fh,09ch,003h,074h,002h,0ffh	; 5fb1
; 4, _ _: GT 157,1; SAME 38,155; SKIP 1
	defb 00eh,09dh,001h,04ch,026h,09bh,074h,001h,0ffh	; 5fb7
; 4, _ _: LET 155,11; LET 156,6; LET 157,8; PROCESS 55; AT 8; CLEAR 2; PROCESS 10; SYSMESS 109; MES 22; SYSMESS 69; MESSAGE 27
	defb 033h,09bh,00bh,033h,09ch,006h,033h,09dh,008h,04bh,037h,000h,008h,030h,002h,04bh	; 5fc0
	defb 00ah,036h,06dh,04dh,016h,036h,045h,026h,01bh,0ffh	; 5fd0
; 4, _ _: EQ 155,7; EQ 156,5; EQ 157,1; LET 155,11; LET 156,6; LET 157,8; PROCESS 55; AT 7; CLEAR 2; PROCESS 10; SYSMESS 113; SYSMESS 163; SYSMESS 51
	defb 00dh,09bh,007h,00dh,09ch,005h,00dh,09dh,001h,033h,09bh,00bh,033h,09ch,006h,033h	; 5fda
	defb 09dh,008h,04bh,037h,000h,007h,030h,002h,04bh,00ah,036h,071h,036h,0a3h,036h,033h	; 5fea
	defb 0ffh	; 5ffa
; 4, _ _: EQ 155,8; EQ 156,5; EQ 157,1; LET 155,7; LET 157,6; PROCESS 55; AT 8; CLEAR 2; PROCESS 10; SYSMESS 113; SYSMESS 165; SYSMESS 51
	defb 00dh,09bh,008h,00dh,09ch,005h,00dh,09dh,001h,033h,09bh,007h,033h,09dh,006h,04bh	; 5ffb
	defb 037h,000h,008h,030h,002h,04bh,00ah,036h,071h,036h,0a5h,036h,033h,0ffh	; 600b
; 4, _ _: SAME 165,155; SAME 155,38; ZERO 168; MES 88; MES 137; SYSMESS 69; SET 168; SET 65
	defb 04ch,0a5h,09bh,04ch,09bh,026h,00bh,0a8h,04dh,058h,04dh,089h,036h,045h,02fh,0a8h	; 6019
	defb 02fh,041h,0ffh	; 6029
; 4, _ _: AT 12; SAME 38,165; EQ 166,3; MES 88; MES 87; SYSMESS 69; MESSAGE 90; LET 165,13; SET 209; PLUS 253,6
	defb 000h,00ch,04ch,026h,0a5h,00dh,0a6h,003h,04dh,058h,04dh,057h,036h,045h,026h,05ah	; 602c
	defb 033h,0a5h,00dh,02fh,0d1h,031h,0fdh,006h,0ffh	; 603c
; 4, _ _: AT 13; ZERO 93; PLUS 93,1; MES 88; MES 97; SYSMESS 69
	defb 000h,00dh,00bh,05dh,031h,05dh,001h,04dh,058h,04dh,061h,036h,045h,0ffh	; 6045
; 4, _ _: AT 13; EQ 93,255; MINUS 93,1; MESSAGE 98; PAUSE 10; MESSAGE 99; PAUSE 50; MESSAGE 100; CREATE 1; PLUS 253,4; GET 1; DONE
	defb 000h,00dh,00dh,05dh,0ffh,032h,05dh,001h,026h,062h,023h,00ah,026h,063h,023h,032h	; 6053
	defb 026h,064h,02ch,001h,031h,0fdh,004h,028h,001h,016h,0ffh	; 6063
; 4, _ _: AT 21; SAME 38,170; LT 173,128; PLUS 173,1; NOTEQ 173,2; MES 109; MES 111; SYSMESS 69; LET 172,5; EQ 173,3; CLEAR 173; MESSAGE 115; LET
; 172,10; GOTO 20; PROCESS 28; SET 87; RESTART
	defb 000h,015h,04ch,026h,0aah,00fh,0adh,080h,031h,0adh,001h,04fh,0adh,002h,04dh,06dh	; 606e
	defb 04dh,06fh,036h,045h,033h,0ach,005h,00dh,0adh,003h,030h,0adh,026h,073h,033h,0ach	; 607e
	defb 00ah,025h,014h,04bh,01ch,02fh,057h,075h,0ffh	; 608e

; ----- proceso 4: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_4:
; _ _
	defb 0ffh,0ffh,0adh,05eh	; 6097
; _ _
	defb 0ffh,0ffh,0bah,05eh	; 609b
; _ _
	defb 0ffh,0ffh,0c4h,05eh	; 609f
; _ _
	defb 0ffh,0ffh,0cah,05eh	; 60a3
; _ _
	defb 0ffh,0ffh,0dbh,05eh	; 60a7
; _ _
	defb 0ffh,0ffh,0e7h,05eh	; 60ab
; _ _
	defb 0ffh,0ffh,007h,05fh	; 60af
; _ _
	defb 0ffh,0ffh,015h,05fh	; 60b3
; _ _
	defb 0ffh,0ffh,032h,05fh	; 60b7
; _ _
	defb 0ffh,0ffh,03ah,05fh	; 60bb
; _ _
	defb 0ffh,0ffh,04ah,05fh	; 60bf
; _ _
	defb 0ffh,0ffh,065h,05fh	; 60c3
; _ _
	defb 0ffh,0ffh,069h,05fh	; 60c7
; _ _
	defb 0ffh,0ffh,07dh,05fh	; 60cb
; _ _
	defb 0ffh,0ffh,08dh,05fh	; 60cf
; _ _
	defb 0ffh,0ffh,09dh,05fh	; 60d3
; _ _
	defb 0ffh,0ffh,0b1h,05fh	; 60d7
; _ _
	defb 0ffh,0ffh,0b7h,05fh	; 60db
; _ _
	defb 0ffh,0ffh,0c0h,05fh	; 60df
; _ _
	defb 0ffh,0ffh,0dah,05fh	; 60e3
; _ _
	defb 0ffh,0ffh,0fbh,05fh	; 60e7
; _ _
	defb 0ffh,0ffh,019h,060h	; 60eb
; _ _
	defb 0ffh,0ffh,02ch,060h	; 60ef
; _ _
	defb 0ffh,0ffh,045h,060h	; 60f3
; _ _
	defb 0ffh,0ffh,053h,060h	; 60f7
; _ _
	defb 0ffh,0ffh,06eh,060h	; 60fb
; fin del proceso 4
	defb 000h,000h	; 60ff
; 5, S _: AT 24; MES 66; GOTO 53; QUIT; SAVE 0; MES 67; GOTO 24; QUIT; DONE
	defb 000h,018h,04dh,042h,025h,035h,014h,019h,000h,04dh,043h,025h,018h,014h,016h,0ffh	; 6101
; 5, S _: AT 53; GOTO 24; DONE
	defb 000h,035h,025h,018h,016h,0ffh	; 6111
; 5, S _: AT 24; EXIT 0
	defb 000h,018h,06eh,000h,0ffh	; 6117
; 5, SECA CALZó: CARRIED 11; ATGT 5; ATLT 9; MESSAGE 76; PAUSE 50; DESTROY 11; MESSAGE 12; DONE
	defb 008h,00bh,002h,005h,003h,009h,026h,04ch,023h,032h,02bh,00bh,026h,00ch,016h,0ffh	; 611c
; 5, SECA _: SYNONYM 208,255
	defb 024h,0d0h,0ffh,0ffh	; 612c
; 5, ESCUR CALZó: CARRIED 11; MESSAGE 77; DESTROY 11; DONE
	defb 008h,00bh,026h,04dh,02bh,00bh,016h,0ffh	; 6130
; 5, ESCUR CALZó: WORN 11; SYSMESS 24; DONE
	defb 006h,00bh,036h,018h,016h,0ffh	; 6138
; 5, ESCUR CALZó: SYSMESS 28; DONE
	defb 036h,01ch,016h,0ffh	; 613e
; 5, DAR _: NOUN2 28; SAME 38,180; LET 3,62; PROCESS 7; DONE
	defb 045h,01ch,04ch,026h,0b4h,033h,003h,03eh,04bh,007h,016h,0ffh	; 6142
; 5, DECIR VENDE: SAME 38,180; PROCESS 61; DONE
	defb 04ch,026h,0b4h,04bh,03dh,016h,0ffh	; 614e
; 5, COMPR FRUTA: AT 16; MES 69; MES 135; SYSMESS 69; DONE
	defb 000h,010h,04dh,045h,04dh,087h,036h,045h,016h,0ffh	; 6155
; 5, COMPR _: ATGT 14; ATLT 19; PROCESS 69; ISDONE; DONE
	defb 002h,00eh,003h,013h,04bh,045h,072h,016h,0ffh	; 615f
; 5, _ ESCAU: AT 4; NOTDONE
	defb 000h,004h,067h,0ffh	; 6168
; 5, NADA S: SYNONYM 255,100
	defb 024h,0ffh,064h,0ffh	; 616c
; 5, NADA COSTA: AT 4; MESSAGE 2; SET 87; ZERO 253; PLUS 253,1
	defb 000h,004h,026h,002h,02fh,057h,00bh,0fdh,031h,0fdh,001h,0ffh	; 6170
; 5, NADA COSTA: AT 4; GOTO 6; RESTART
	defb 000h,004h,025h,006h,075h,0ffh	; 617c
; 5, NADA _: AT 4; MESSAGE 1; DONE
	defb 000h,004h,026h,001h,016h,0ffh	; 6182
; 5, AHOGA _: AT 4; MESSAGE 4; END
	defb 000h,004h,026h,004h,015h,0ffh	; 6188
; 5, LLORA _: MESSAGE 3; AT 4; END
	defb 026h,003h,000h,004h,015h,0ffh	; 618e
; 5, EX ARCAD: AT 20; MESSAGE 147; DONE
	defb 000h,014h,026h,093h,016h,0ffh	; 6194
; 5, EX FANTA: AT 23; MESSAGE 148; DONE
	defb 000h,017h,026h,094h,016h,0ffh	; 619a
; 5, EX VIDRI: AT 12; MESSAGE 149; DONE
	defb 000h,00ch,026h,095h,016h,0ffh	; 61a0
; 5, EX CUADR: AT 13; MESSAGE 150; DONE
	defb 000h,00dh,026h,096h,016h,0ffh	; 61a6
; 5, EX BANCO: AT 12; MESSAGE 151; DONE
	defb 000h,00ch,026h,097h,016h,0ffh	; 61ac
; 5, EX FUENT: AT 5; MESSAGE 152; DONE
	defb 000h,005h,026h,098h,016h,0ffh	; 61b2
; 5, EX ESCUE: ATGT 18; ATLT 21; MESSAGE 105; DONE
	defb 002h,012h,003h,015h,026h,069h,016h,0ffh	; 61b8
; 5, N _: ATGT 5; ATLT 9; MESSAGE 5; PROCESS 14; SET 87; NOTDONE
	defb 002h,005h,003h,009h,026h,005h,04bh,00eh,02fh,057h,067h,0ffh	; 61c0
; 5, EX MAR: ATGT 3; ATLT 9; NOTAT 5; MESSAGE 104; DONE
	defb 002h,003h,003h,009h,001h,005h,026h,068h,016h,0ffh	; 61cc
; 5, SUBE _: AT 7; MESSAGE 11; COPYFF 38,69; GOTO 4; PROCESS 28; PROCESS 14; SET 87; RESTART
	defb 000h,007h,026h,00bh,07dh,026h,045h,025h,004h,04bh,01ch,04bh,00eh,02fh,057h,075h	; 61d6
	defb 0ffh	; 61e6
; 5, EX CANOA: AT 7; MESSAGE 103; ZERO 81; MESSAGE 74; LET 81,1; CREATE 11; DONE
	defb 000h,007h,026h,067h,00bh,051h,026h,04ah,033h,051h,001h,02ch,00bh,016h,0ffh	; 61e7
; 5, EX CANOA: AT 7; DONE
	defb 000h,007h,016h,0ffh	; 61f6
; 5, EX VENTA: AT 26; MESSAGE 106; DONE
	defb 000h,01ah,026h,06ah,016h,0ffh	; 61fa
; 5, ENTRA _: AT 5; GOTO 11; PROCESS 28; RESTART
	defb 000h,005h,025h,00bh,04bh,01ch,075h,0ffh	; 6200
; 5, EX CARTE: AT 11; MESSAGE 124; DONE
	defb 000h,00bh,026h,07ch,016h,0ffh	; 6208
; 5, EX PORTI: AT 11; MES 138; SPACE
	defb 000h,00bh,04dh,08ah,039h,0ffh	; 620e
; 5, N _: AT 11; PROCESS 70; ISDONE; DONE
	defb 000h,00bh,04bh,046h,072h,016h,0ffh	; 6214
; 5, O _: AT 11; PROCESS 70; ISDONE; DONE
	defb 000h,00bh,04bh,046h,072h,016h,0ffh	; 621b
; 5, INVIT _: NOTAT 11; SKIP 3
	defb 001h,00bh,074h,003h,0ffh	; 6222
; 5, INVIT TABER: SAME 38,150; MES 14; MES 143; SYSMESS 69; DONE
	defb 04ch,026h,096h,04dh,00eh,04dh,08fh,036h,045h,016h,0ffh	; 6227
; 5, INVIT CHICA: SAME 38,155; CLEAR 2; PROCESS 10; SYSMESS 109; MES 143; SYSMESS 69; DONE
	defb 04ch,026h,09bh,030h,002h,04bh,00ah,036h,06dh,04dh,08fh,036h,045h,016h,0ffh	; 6232
; 5, INVIT BORRA: SAME 38,160; MESSAGE 144; PLUS 82,4; SET 163; DONE
	defb 04ch,026h,0a0h,026h,090h,031h,052h,004h,02fh,0a3h,016h,0ffh	; 6241
; 5, ATACA TABER: SAME 38,150; PROCESS 29; ISNDONE; SYNONYM 57,255
	defb 04ch,026h,096h,04bh,01dh,073h,024h,039h,0ffh,0ffh	; 624d
; 5, APART TABER: SAME 38,150; MESSAGE 37; MESSAGE 38; MES 14; MES 39; SYSMESS 69; LET 77,5; DONE
	defb 04ch,026h,096h,026h,025h,026h,026h,04dh,00eh,04dh,027h,036h,045h,033h,04dh,005h	; 6257
	defb 016h,0ffh	; 6267
; 5, DAR COPA: NOUN2 22; SAME 38,150; CARRIED 7; MES 68; MES 14; MES 30; SYSMESS 69; DESTROY 7; DONE
	defb 045h,016h,04ch,026h,096h,008h,007h,04dh,044h,04dh,00eh,04dh,01eh,036h,045h,02bh	; 6269
	defb 007h,016h,0ffh	; 6279
; 5, DAR BILLE: NOUN2 22; SYNONYM 74,22
	defb 045h,016h,024h,04ah,016h,0ffh	; 627c
; 5, DAR _: NOUN2 22; SAME 38,150; LET 2,14; CLEAR 3; PROCESS 7; DONE
	defb 045h,016h,04ch,026h,096h,033h,002h,00eh,030h,003h,04bh,007h,016h,0ffh	; 6282
; 5, DECIR TABER: SAME 38,150; PROCESS 56; DONE
	defb 04ch,026h,096h,04bh,038h,016h,0ffh	; 6290
; 5, COMPR TABER: SAME 38,150; PROCESS 56; DONE
	defb 04ch,026h,096h,04bh,038h,016h,0ffh	; 6297
; 5, SAL _: AT 9; SYNONYM 3,255
	defb 000h,009h,024h,003h,0ffh,0ffh	; 629e
; 5, ENTRA _: AT 10; SYNONYM 4,255
	defb 000h,00ah,024h,004h,0ffh,0ffh	; 62a4
; 5, O _: AT 10; ZERO 95; SYSMESS 98; SYSMESS 102; SYSMESS 51; DONE
	defb 000h,00ah,00bh,05fh,036h,062h,036h,066h,036h,033h,016h,0ffh	; 62aa
; 5, O _: AT 10; NOTDONE
	defb 000h,00ah,067h,0ffh	; 62b6
; 5, E _: AT 9; ZERO 95; SYSMESS 98; SYSMESS 102; SYSMESS 51; DONE
	defb 000h,009h,00bh,05fh,036h,062h,036h,066h,036h,033h,016h,0ffh	; 62ba
; 5, E _: AT 9; NOTDONE
	defb 000h,009h,067h,0ffh	; 62c6
; 5, APART ESTER: SYNONYM 80,255
	defb 024h,050h,0ffh,0ffh	; 62ca
; 5, EX ESTER: AT 9; PRESENT 35; ZERO 99; CREATE 19; PLUS 253,2; MESSAGE 120; SET 99; DONE
	defb 000h,009h,004h,023h,00bh,063h,02ch,013h,031h,0fdh,002h,026h,078h,02fh,063h,016h	; 62ce
	defb 0ffh	; 62de
; 5, ATACA BORRA: SAME 38,160; PROCESS 29; ISNDONE; MESSAGE 37; MESSAGE 38; MES 14; MES 39; SYSMESS 69; PLUS 162,20; LET 77,5; DONE
	defb 04ch,026h,0a0h,04bh,01dh,073h,026h,025h,026h,026h,04dh,00eh,04dh,027h,036h,045h	; 62df
	defb 031h,0a2h,014h,033h,04dh,005h,016h,0ffh	; 62ef
; 5, APART BORRA: SAME 38,160; SYNONYM 45,255; MES 40; PROCESS 58; DONE
	defb 04ch,026h,0a0h,024h,02dh,0ffh,04dh,028h,04bh,03ah,016h,0ffh	; 62f7
; 5, DAR _: NOUN2 24; SAME 38,160; LET 3,59; PROCESS 7; DONE
	defb 045h,018h,04ch,026h,0a0h,033h,003h,03bh,04bh,007h,016h,0ffh	; 6303
; 5, DECIR BORRA: SAME 38,160; PROCESS 58; DONE
	defb 04ch,026h,0a0h,04bh,03ah,016h,0ffh	; 630f
; 5, ENTRA _: ATGT 11; ATLT 15; NOTAT 13; SYNONYM 3,255
	defb 002h,00bh,003h,00fh,001h,00dh,024h,003h,0ffh,0ffh	; 6316
; 5, E _: AT 12; ZERO 209; SYSMESS 98; SYSMESS 102; SYSMESS 51; DONE
	defb 000h,00ch,00bh,0d1h,036h,062h,036h,066h,036h,033h,016h,0ffh	; 6320
; 5, E _: ATGT 11; ATLT 15; NOTDONE
	defb 002h,00bh,003h,00fh,067h,0ffh	; 632c
; 5, SAL _: ATGT 11; ATLT 14; SYNONYM 4,255; NOTDONE
	defb 002h,00bh,003h,00eh,024h,004h,0ffh,067h,0ffh	; 6332
; 5, REZA _: SAME 38,165; EQ 166,1; MESSAGE 83; LET 166,0; DONE
	defb 04ch,026h,0a5h,00dh,0a6h,001h,026h,053h,033h,0a6h,000h,016h,0ffh	; 633b
; 5, REZA _: SAME 38,165; MES 88; MES 84; SYSMESS 69; DONE
	defb 04ch,026h,0a5h,04dh,058h,04dh,054h,036h,045h,016h,0ffh	; 6348
; 5, DAR _: NOUN2 25; SAME 38,165; LET 3,64; PROCESS 7; DONE
	defb 045h,019h,04ch,026h,0a5h,033h,003h,040h,04bh,007h,016h,0ffh	; 6353
; 5, DECIR CURA: SAME 38,165; PROCESS 63; DONE
	defb 04ch,026h,0a5h,04bh,03fh,016h,0ffh	; 635f
; 5, QUITA BASTó: NOUN2 25; SAME 38,165; NOTZERO 167; MESSAGE 136; DONE
	defb 045h,019h,04ch,026h,0a5h,00ch,0a7h,026h,088h,016h,0ffh	; 6366
; 5, EX IGLES: ATGT 11; ATLT 15; MESSAGE 105; DONE
	defb 002h,00bh,003h,00fh,026h,069h,016h,0ffh	; 6371
; 5, DAR BILLE: NOUN2 255; AT 12; PROCESS 65; DONE
	defb 045h,0ffh,000h,00ch,04bh,041h,016h,0ffh	; 6379
; 5, INTRO BILLE: NOUN2 255; AT 12; PROCESS 65; DONE
	defb 045h,0ffh,000h,00ch,04bh,041h,016h,0ffh	; 6381
; 5, DAR BILLE: NOUN2 150; AT 12; PROCESS 65; DONE
	defb 045h,096h,000h,00ch,04bh,041h,016h,0ffh	; 6389
; 5, INTRO BILLE: NOUN2 150; AT 12; PROCESS 65; DONE
	defb 045h,096h,000h,00ch,04bh,041h,016h,0ffh	; 6391
; 5, ROBA CEPIL: AT 12; SYNONYM 90,255
	defb 000h,00ch,024h,05ah,0ffh,0ffh	; 6399
; 5, ABRE CEPIL: AT 12; PROCESS 29; ISNDONE; MESSAGE 80; DONE
	defb 000h,00ch,04bh,01dh,073h,026h,050h,016h,0ffh	; 639f
; 5, ABRE CEPIL: AT 12; MES 79; MESSAGE 92; PAUSE 100; MES 94; MESSAGE 102; PROCESS 14; GOTO 26; NEWTEXT; PROCESS 28; SET 87; LET 84,5; RESTART
	defb 000h,00ch,04dh,04fh,026h,05ch,023h,064h,04dh,05eh,026h,066h,04bh,00eh,025h,01ah	; 63a8
	defb 05ch,04bh,01ch,02fh,057h,033h,054h,005h,075h,0ffh	; 63b8
; 5, EX CEPIL: AT 12; MESSAGE 96; DONE
	defb 000h,00ch,026h,060h,016h,0ffh	; 63c2
; 5, EX PORTI: AT 20; SYSMESS 125; SYSMESS 102; SYSMESS 65; SPACE; MESSAGE 108; DONE
	defb 000h,014h,036h,07dh,036h,066h,036h,041h,039h,026h,06ch,016h,0ffh	; 63c8
; 5, LLAMA PORTI: AT 20; SYNONYM 94,103
	defb 000h,014h,024h,05eh,067h,0ffh	; 63d5
; 5, ABRAZ PORTI: AT 20; MESSAGE 110; SET 173; DONE
	defb 000h,014h,026h,06eh,02fh,0adh,016h,0ffh	; 63db
; 5, ENTRA _: ATGT 18; ATLT 21; SYNONYM 3,255; NOTDONE
	defb 002h,012h,003h,015h,024h,003h,0ffh,067h,0ffh	; 63e3
; 5, SAL _: ATGT 18; ATLT 22; SYNONYM 4,255
	defb 002h,012h,003h,016h,024h,004h,0ffh,0ffh	; 63ec
; 5, EX ENCER: AT 21; MESSAGE 52; DONE
	defb 000h,015h,026h,034h,016h,0ffh	; 63f4
; 5, EX MAPA: AT 21; MESSAGE 107; DONE
	defb 000h,015h,026h,06bh,016h,0ffh	; 63fa
; 5, EX LIBRO: AT 21; MESSAGE 141; DONE
	defb 000h,015h,026h,08dh,016h,0ffh	; 6400
; 5, O _: AT 21; ZERO 98; SAME 38,170; SAME 170,155; EQ 156,10; SET 98; PLUS 253,4; MESSAGE 118; SET 87
	defb 000h,015h,00bh,062h,04ch,026h,0aah,04ch,0aah,09bh,00dh,09ch,00ah,02fh,062h,031h	; 6406
	defb 0fdh,004h,026h,076h,02fh,057h,0ffh	; 6416
; 5, O _: ATGT 19; ATLT 22; CLEAR 173; NOTDONE
	defb 002h,013h,003h,016h,030h,0adh,067h,0ffh	; 641d
; 5, DAR _: NOUN2 26; SAME 38,170; LET 3,67; PROCESS 7; DONE
	defb 045h,01ah,04ch,026h,0aah,033h,003h,043h,04bh,007h,016h,0ffh	; 6425
; 5, DECIR MAEST: SAME 38,170; PROCESS 66; DONE
	defb 04ch,026h,0aah,04bh,042h,016h,0ffh	; 6431
; 5, S _: AT 22; PROCESS 68; NOTDONE
	defb 000h,016h,04bh,044h,067h,0ffh	; 6438
; 5, CARGA RIFLE: COPYFF 34,44; SYNONYM 83,70
	defb 07dh,022h,02ch,024h,053h,046h,0ffh	; 643e
; 5, AD _: MESSAGE 153; DONE
	defb 026h,099h,016h,0ffh	; 6445
; 5, DIBUJ _: CLEAR 252; RESTART
	defb 030h,0fch,075h,0ffh	; 6449
; 5, TEXTO _: SET 252; PROCESS 47; RESTART
	defb 02fh,0fch,04bh,02fh,075h,0ffh	; 644d
; 5, GRABA RAM: RAMSAVE; SYSMESS 15; RESTART
	defb 03eh,036h,00fh,075h,0ffh	; 6453
; 5, GRABA _: SAVE 0; RESTART
	defb 019h,000h,075h,0ffh	; 6458
; 5, CARGA RAM: RAMLOAD 255; PROCESS 47; RESTART
	defb 03fh,0ffh,04bh,02fh,075h,0ffh	; 645c
; 5, CARGA RAM: NOTDONE
	defb 067h,0ffh	; 6462
; 5, CARGA _: PROCESS 46; PROCESS 47; RESTART
	defb 04bh,02eh,04bh,02fh,075h,0ffh	; 6464
; 5, FIN _: SYSMESS 18; QUIT; END
	defb 036h,012h,014h,015h,0ffh	; 646a
; 5, FIN _: DONE
	defb 016h,0ffh	; 646f
; 5, SALID _: AT 29; SYSMESS 134; DONE
	defb 000h,01dh,036h,086h,016h,0ffh	; 6471
; 5, SALID _: PROCESS 16; DONE
	defb 04bh,010h,016h,0ffh	; 6477
; 5, REZA _: OK
	defb 017h,0ffh	; 647b
; 5, DESCA _: SYSMESS 35; DONE
	defb 036h,023h,016h,0ffh	; 647d
; 5, DECIR CHICA: SAME 38,155; PROCESS 52; DONE
	defb 04ch,026h,09bh,04bh,034h,016h,0ffh	; 6481
; 5, COME _: NOTCARR @51; PRESENT @51; SYSMESS 49; DONE
	defb 089h,033h,084h,033h,036h,031h,016h,0ffh	; 6488
; 5, COME _: NOTCARR @51; SYSMESS 26; DONE
	defb 089h,033h,036h,01ah,016h,0ffh	; 6490
; 5, COME _: HASAT 0; DESTROY @51; SYSMESS 130; HASAT 3; SYSMESS 131; LET 131,3
	defb 03ah,000h,0abh,033h,036h,082h,03ah,003h,036h,083h,033h,083h,003h,0ffh	; 6496
; 5, BEBE _: HASNAT 1; NOTDONE
	defb 03bh,001h,067h,0ffh	; 64a4
; 5, BEBE _: PROCESS 31; ISNDONE; SYSMESS 28; DONE
	defb 04bh,01fh,073h,036h,01ch,016h,0ffh	; 64a8
; 5, BEBE _: NOTCARR @210; COPYFF 210,51; SYSMESS 50; DONE
	defb 089h,0d2h,07dh,0d2h,033h,036h,032h,016h,0ffh	; 64af
; 5, BEBE _: SYSMESS 71; CLEAR 2; PROCESS 35; SYSMESS 100; NEWLINE; CLEAR @213; HASAT 3; SYSMESS 131; LET 131,3
	defb 036h,047h,030h,002h,04bh,023h,036h,064h,034h,0b0h,0d5h,03ah,003h,036h,083h,033h	; 64b8
	defb 083h,003h,0ffh	; 64c8
; 5, BEBE _: HASAT 10; PLUS 86,7; GT 86,11; MESSAGE 121
	defb 03ah,00ah,031h,056h,007h,00eh,056h,00bh,026h,079h,0ffh	; 64cb
; 5, ABRE DEPOS: CARRIED 0; SYSMESS 93; NEWLINE; GOTO 27; RESTART
	defb 008h,000h,036h,05dh,034h,025h,01bh,075h,0ffh	; 64d6
; 5, ABRE _: PROCESS 36
	defb 04bh,024h,0ffh	; 64df
; 5, INTRO TAPóN: PREP 2; NOUN2 52; SYNONYM 91,52; WHATO
	defb 044h,002h,045h,034h,024h,05bh,034h,064h,0ffh	; 64e2
; 5, ATACA CARTA: SYNONYM 91,255
	defb 024h,05bh,0ffh,0ffh	; 64eb
; 5, CERRA _: PROCESS 36
	defb 04bh,024h,0ffh	; 64ef
; 5, DEJA TODO: DOALL 254
	defb 055h,0feh,0ffh	; 64f2
; 5, DEJA _: AUTOD; DONE
	defb 020h,016h,0ffh	; 64f5
; 5, QUITA TODO: DOALL 253
	defb 055h,0fdh,0ffh	; 64f8
; 5, QUITA _: AUTOR; DONE
	defb 022h,016h,0ffh	; 64fb
; 5, PON TODO: DOALL 254
	defb 055h,0feh,0ffh	; 64fe
; 5, PON _: AUTOW; EQ 51,11; EQ 81,1; PLUS 81,1; MESSAGE 75
	defb 021h,00dh,033h,00bh,00dh,051h,001h,031h,051h,001h,026h,04bh,0ffh	; 6501
; 5, PON _: DONE
	defb 016h,0ffh	; 650e
; 5, INTRO _: PROCESS 48; ABSENT @25; SYSMESS 26; NEWTEXT; DONE
	defb 04bh,030h,085h,019h,036h,01ah,05ch,016h,0ffh	; 6510
; 5, INTRO _: NOUN2 51; ZERO 73; SETCO 1; PROCESS 38; DONE
	defb 045h,033h,00bh,049h,038h,001h,04bh,026h,016h,0ffh	; 6519
; 5, INTRO _: NOUN2 88; ZERO 97; SETCO 27; PROCESS 38; DONE
	defb 045h,058h,00bh,061h,038h,01bh,04bh,026h,016h,0ffh	; 6523
; 5, INTRO _: NOUN2 86; NOTEQ 67,255; SETCO 3; PROCESS 38; DONE
	defb 045h,056h,04fh,043h,0ffh,038h,003h,04bh,026h,016h,0ffh	; 652d
; 5, INTRO BALA: NOUN2 66; CARRIED 14; SYSMESS 116; DONE
	defb 045h,042h,008h,00eh,036h,074h,016h,0ffh	; 6538
; 5, INTRO _: ZERO 26; NEWTEXT; NOTDONE
	defb 00bh,01ah,05ch,067h,0ffh	; 6540
; 5, INTRO TODO: DOALL 254
	defb 055h,0feh,0ffh	; 6545
; 5, INTRO _: HASAT 160; HASNAT 8; SYSMESS 86; COPYFF 25,51; SYSMESS 87; NEWLINE; DONE
	defb 03ah,0a0h,03bh,008h,036h,056h,07dh,019h,033h,036h,057h,034h,016h,0ffh	; 6548
; 5, INTRO _: NOUN2 88; HASNAT 15; SYSMESS 86; COPYFF 25,51; SYSMESS 87; NEWLINE; DONE
	defb 045h,058h,03bh,00fh,036h,056h,07dh,019h,033h,036h,057h,034h,016h,0ffh	; 6556
; 5, INTRO _: AUTOP @25; DONE
	defb 0e8h,019h,016h,0ffh	; 6564
; 5, SACA _: PROCESS 48; ZERO 26; NEWTEXT; NOTDONE
	defb 04bh,030h,00bh,01ah,05ch,067h,0ffh	; 6568
; 5, SACA _: ABSENT @25; SYSMESS 26; NEWTEXT; DONE
	defb 085h,019h,036h,01ah,05ch,016h,0ffh	; 656f
; 5, SACA _: NOUN2 51; ZERO 73; SETCO 1; PROCESS 38; DONE
	defb 045h,033h,00bh,049h,038h,001h,04bh,026h,016h,0ffh	; 6576
; 5, SACA _: NOUN2 88; ZERO 97; SETCO 27; PROCESS 38; DONE
	defb 045h,058h,00bh,061h,038h,01bh,04bh,026h,016h,0ffh	; 6580
; 5, SACA _: NOUN2 86; ZERO 67; PROCESS 38; DONE
	defb 045h,056h,00bh,043h,04bh,026h,016h,0ffh	; 658a
; 5, SACA TODO: DOALL @25
	defb 0d5h,019h,0ffh	; 6592
; 5, SACA _: AUTOT @25; DONE
	defb 0e9h,019h,016h,0ffh	; 6595
; 5, ENCEN CHISP: CARRIED 16; SYSMESS 91; SYSMESS 81; DONE
	defb 008h,010h,036h,05bh,036h,051h,016h,0ffh	; 6599
; 5, ENCEN _: NOTCARR 16; SYSMESS 19; DONE
	defb 009h,010h,036h,013h,016h,0ffh	; 65a1
; 5, ENCEN BOTEL: PRESENT 5; NOTZERO 223; NOTZERO 227; EQ 231,49; GOTO 27; RESTART
	defb 004h,005h,00ch,0dfh,00ch,0e3h,00dh,0e7h,031h,025h,01bh,075h,0ffh	; 65a7
; 5, ENCEN GARRA: PRESENT 6; GOTO 27; RESTART
	defb 004h,006h,025h,01bh,075h,0ffh	; 65b4
; 5, ENCEN DEPOS: PRESENT 4; NOTZERO 222; NOTZERO 226; SETCO @230; HASAT 9; GOTO 27; RESTART
	defb 004h,004h,00ch,0deh,00ch,0e2h,0b8h,0e6h,03ah,009h,025h,01bh,075h,0ffh	; 65ba
; 5, ENCEN DEPOS: PRESENT 4; NOTZERO 226; SETCO @230; HASAT 9; SWAP 0,4; SYSMESS 91; NEWLINE; DONE
	defb 004h,004h,00ch,0e2h,0b8h,0e6h,03ah,009h,02dh,000h,004h,036h,05bh,034h,016h,0ffh	; 65c8
; 5, APAGA DEPOS: PRESENT 0; SWAP 0,4; SYSMESS 72; NEWLINE; DONE
	defb 004h,000h,02dh,000h,004h,036h,048h,034h,016h,0ffh	; 65d8
; 5, SONRE CHICA: NOTSAME 38,155; SYSMESS 70; DONE
	defb 050h,026h,09bh,036h,046h,016h,0ffh	; 65e2
; 5, SONRE CHICA: SYSMESS 128; SET 2; PROCESS 10; SYSMESS 51; ZERO 156; LET 156,1
	defb 036h,080h,02fh,002h,04bh,00ah,036h,033h,00bh,09ch,033h,09ch,001h,0ffh	; 65e9
; 5, SONRE CHICA: DONE
	defb 016h,0ffh	; 65f7
; 5, GUIÑA CHICA: NOTSAME 38,155; SYSMESS 70; DONE
	defb 050h,026h,09bh,036h,046h,016h,0ffh	; 65f9
; 5, GUIÑA CHICA: SYSMESS 136; SET 2; PROCESS 10; SYSMESS 51; ZERO 156; LET 156,1
	defb 036h,088h,02fh,002h,04bh,00ah,036h,033h,00bh,09ch,033h,09ch,001h,0ffh	; 6600
; 5, GUIÑA CHICA: DONE
	defb 016h,0ffh	; 660e
; 5, BESA CHICA: NOTSAME 38,155; SYSMESS 70; DONE
	defb 050h,026h,09bh,036h,046h,016h,0ffh	; 6610
; 5, BESA CHICA: SYSMESS 121; SET 2; PROCESS 10; SYSMESS 65; SPACE
	defb 036h,079h,02fh,002h,04bh,00ah,036h,041h,039h,0ffh	; 6617
; 5, BESA CHICA: ZERO 156; SYSMESS 114; MES 46; SYSMESS 69; LET 156,6; LET 157,8; DONE
	defb 00bh,09ch,036h,072h,04dh,02eh,036h,045h,033h,09ch,006h,033h,09dh,008h,016h,0ffh	; 6621
; 5, BESA CHICA: EQ 156,1; LET 156,2; LET 157,6
	defb 00dh,09ch,001h,033h,09ch,002h,033h,09dh,006h,0ffh	; 6631
; 5, BESA CHICA: EQ 156,6; SYSMESS 108; DONE
	defb 00dh,09ch,006h,036h,06ch,016h,0ffh	; 663b
; 5, BESA CHICA: SYSMESS 114; SYSMESS 110; SYSMESS 69; DONE
	defb 036h,072h,036h,06eh,036h,045h,016h,0ffh	; 6642
; 5, DAR _: NOUN2 23; SAME 38,155; LET 3,8; PROCESS 7; DONE
	defb 045h,017h,04ch,026h,09bh,033h,003h,008h,04bh,007h,016h,0ffh	; 664a
; 5, ATACA _: LT 34,20; GT 34,32; NOTDONE
	defb 00fh,022h,014h,00eh,022h,020h,067h,0ffh	; 6656
; 5, ATACA _: PROCESS 6; ISNDONE; DONE
	defb 04bh,006h,073h,016h,0ffh	; 665e
; 5, ATACA _: PROCESS 29; ISNDONE; SYSMESS 20; DONE
	defb 04bh,01dh,073h,036h,014h,016h,0ffh	; 6663
; 5, ATACA _: COPYFF 34,2; MINUS 2,20; SYSMESS 89; PLUS 2,179; PROCESS 25; SYSMESS 51
	defb 07dh,022h,002h,032h,002h,014h,036h,059h,031h,002h,0b3h,04bh,019h,036h,033h,0ffh	; 666a
; 5, ATACA _: AT 11; MES 14; MES 29; SYSMESS 68; SPACE; MESSAGE 50; GOTO 28; SET 87; RESTART
	defb 000h,00bh,04dh,00eh,04dh,01dh,036h,044h,039h,026h,032h,025h,01ch,02fh,057h,075h	; 667a
	defb 0ffh	; 668a
; 5, ATACA _: CLEAR @130
	defb 0b0h,082h,0ffh	; 668b
; 5, ATACA _: MESSAGE 132; PROCESS 14; GOTO 26; PROCESS 28; SET 87; LET 84,5; RESTART
	defb 026h,084h,04bh,00eh,025h,01ah,04bh,01ch,02fh,057h,033h,054h,005h,075h,0ffh	; 668e
; 5, LLENA BOTEL: NOUN2 74; ATGT 3; ATLT 9; CARRIED 5; DESTROY 5; MESSAGE 12; DONE
	defb 045h,04ah,002h,003h,003h,009h,008h,005h,02bh,005h,026h,00ch,016h,0ffh	; 669d
; 5, DERRA _: NOUN2 255; PROCESS 31; ISDONE; PRESENT @210; SET 216; PROCESS 34; DONE
	defb 045h,0ffh,04bh,01fh,072h,084h,0d2h,02fh,0d8h,04bh,022h,016h,0ffh	; 66ab
; 5, DERRA _: LT 44,255; PROCESS 49; PROCESS 31; ISDONE; PRESENT @210; PROCESS 33; WHATO; PROCESS 31; ISDONE; PRESENT @210; PROCESS 34; DONE
	defb 00fh,02ch,0ffh,04bh,031h,04bh,01fh,072h,084h,0d2h,04bh,021h,064h,04bh,01fh,072h	; 66b8
	defb 084h,0d2h,04bh,022h,016h,0ffh	; 66c8
; 5, DERRA _: HASAT 1; SYSMESS 26; DONE
	defb 03ah,001h,036h,01ah,016h,0ffh	; 66ce
; 5, DERRA _: HASAT 2; SYSMESS 26; DONE
	defb 03ah,002h,036h,01ah,016h,0ffh	; 66d4
; 5, DERRA _: NOTEQ 51,255; SYSMESS 105; NEWLINE; DONE
	defb 04fh,033h,0ffh,036h,069h,034h,016h,0ffh	; 66da
; 5, DERRA _: NOTDONE
	defb 067h,0ffh	; 66e2
; 5, LLENA _: NOUN2 255; SYSMESS 154; NEWLINE; DONE
	defb 045h,0ffh,036h,09ah,034h,016h,0ffh	; 66e4
; 5, LLENA _: PROCESS 31; ISDONE; PRESENT @210; PROCESS 33; PROCESS 49; PROCESS 31; ISDONE; PRESENT @210; PROCESS 34; DONE
	defb 04bh,01fh,072h,084h,0d2h,04bh,021h,04bh,031h,04bh,01fh,072h,084h,0d2h,04bh,022h	; 66eb
	defb 016h,0ffh	; 66fb
; 5, LLENA _: HASAT 1; SYSMESS 26; DONE
	defb 03ah,001h,036h,01ah,016h,0ffh	; 66fd
; 5, LLENA _: HASAT 2; SYSMESS 26; DONE
	defb 03ah,002h,036h,01ah,016h,0ffh	; 6703
; 5, LLENA _: NOTEQ 51,255; SYSMESS 105; NEWLINE; DONE
	defb 04fh,033h,0ffh,036h,069h,034h,016h,0ffh	; 6709
; 5, LLENA _: NOTDONE
	defb 067h,0ffh	; 6711
; 5, AGARR TODO: DOALL 255
	defb 055h,0ffh,0ffh	; 6713
; 5, AGARR _: WHATO; HASAT 4; PRESENT @51; COPYFF 51,2; PLUS 2,100; NOTZERO @2; MES 62; MES 69; MES 9; SYSMESS 69; DONE
	defb 064h,03ah,004h,084h,033h,07dh,033h,002h,031h,002h,064h,08ch,002h,04dh,03eh,04dh	; 6716
	defb 045h,04dh,009h,036h,045h,016h,0ffh	; 6726
; 5, AGARR ESTER: PRESENT 35; ZERO 99; CREATE 19; PLUS 253,2; MESSAGE 120; SET 99
	defb 004h,023h,00bh,063h,02ch,013h,031h,0fdh,002h,026h,078h,02fh,063h,0ffh	; 672d
; 5, AGARR _: AUTOG; DONE
	defb 01fh,016h,0ffh	; 673b
; 5, DESCR _: PREP 2; SYNONYM 80,255
	defb 044h,002h,024h,050h,0ffh,0ffh	; 673e
; 5, DESCR _: RESTART
	defb 075h,0ffh	; 6744
; 5, EX _: PREP 2; HASAT 31; PROCESS 20; NEWLINE; DONE
	defb 044h,002h,03ah,01fh,04bh,014h,034h,016h,0ffh	; 6746
; 5, EX _: PREP 2; HASAT 2; PROCESS 21; NEWLINE; DONE
	defb 044h,002h,03ah,002h,04bh,015h,034h,016h,0ffh	; 674f
; 5, EX SELVA: AT 29; SYSMESS 134; DONE
	defb 000h,01dh,036h,086h,016h,0ffh	; 6758
; 5, EX _: LT 34,20; SKIP 3
	defb 00fh,022h,014h,074h,003h,0ffh	; 675e
; 5, EX _: GT 34,32; SKIP 2
	defb 00eh,022h,020h,074h,002h,0ffh	; 6764
; 5, EX _: PROCESS 6; ISNDONE; DONE
	defb 04bh,006h,073h,016h,0ffh	; 676a
; 5, EX _: PLUS 2,193; SYSMESS @2; SYSMESS 51; DONE
	defb 031h,002h,0c1h,0b6h,002h,036h,033h,016h,0ffh	; 676f
; 5, EX PORTI: PROCESS 37; ZERO 2; SYSMESS 26; DONE
	defb 04bh,025h,00bh,002h,036h,01ah,016h,0ffh	; 6778
; 5, EX PORTI: ZERO @2; SYSMESS 98; SYSMESS 102; SYSMESS 51; DONE
	defb 08bh,002h,036h,062h,036h,066h,036h,033h,016h,0ffh	; 6780
; 5, EX PORTI: SYSMESS 125; SYSMESS 102; SYSMESS 51; DONE
	defb 036h,07dh,036h,066h,036h,033h,016h,0ffh	; 678a
; 5, CONTA BILLE: PROCESS 19; DONE
	defb 04bh,013h,016h,0ffh	; 6792
; 5, EX _: PROCESS 19
	defb 04bh,013h,0ffh	; 6796
; 5, I _: NOTZERO 0; ABSENT 0; ABSENT 17; SYSMESS 0; NEWLINE; DONE
	defb 00ch,000h,005h,000h,005h,011h,036h,000h,034h,016h,0ffh	; 6799
; 5, I _: ZERO 1; NOTWORN 19; NOTWORN 15; NOTWORN 11; NOTWORN 25; NOTWORN 24; NOTWORN 8; SYSMESS 10; DONE
	defb 00bh,001h,007h,013h,007h,00fh,007h,00bh,007h,019h,007h,018h,007h,008h,036h,00ah	; 67a4
	defb 016h,0ffh	; 67b4
; 5, I _: NOTZERO 1; SYSMESS 9; LISTAT 254
	defb 00ch,001h,036h,009h,04ah,0feh,0ffh	; 67b6
; 5, I _: NOTWORN 19; NOTWORN 15; NOTWORN 11; NOTWORN 25; NOTWORN 24; NOTWORN 8; NEWLINE; DONE
	defb 007h,013h,007h,00fh,007h,00bh,007h,019h,007h,018h,007h,008h,034h,016h,0ffh	; 67bd
; 5, I _: SYSMESS 11; LISTAT 253; NEWLINE; DONE
	defb 036h,00bh,04ah,0fdh,034h,016h,0ffh	; 67cc
; 5, DECIR _: GT 34,19; LT 34,33; SYSMESS 70; DONE
	defb 00eh,022h,013h,00fh,022h,021h,036h,046h,016h,0ffh	; 67d3
; 5, DAR _: GT 44,19; LT 44,33; SYSMESS 70; DONE
	defb 00eh,02ch,013h,00fh,02ch,021h,036h,046h,016h,0ffh	; 67dd

; ----- proceso 5: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_5:
; S _
	defb 002h,0ffh,001h,061h	; 67e7
; S _
	defb 002h,0ffh,011h,061h	; 67eb
; S _
	defb 002h,0ffh,017h,061h	; 67ef
; SECA CALZó
	defb 0cfh,043h,01ch,061h	; 67f3
; SECA _
	defb 0cfh,0ffh,02ch,061h	; 67f7
; ESCUR CALZó
	defb 0d0h,043h,030h,061h	; 67fb
; ESCUR CALZó
	defb 0d0h,043h,038h,061h	; 67ff
; ESCUR CALZó
	defb 0d0h,043h,03eh,061h	; 6803
; DAR _
	defb 030h,0ffh,042h,061h	; 6807
; DECIR VENDE
	defb 059h,01ch,04eh,061h	; 680b
; COMPR FRUTA
	defb 04ah,09bh,055h,061h	; 680f
; COMPR _
	defb 04ah,0ffh,05fh,061h	; 6813
; _ ESCAU
	defb 0ffh,09dh,068h,061h	; 6817
; NADA S
	defb 041h,002h,06ch,061h	; 681b
; NADA COSTA
	defb 041h,064h,070h,061h	; 681f
; NADA COSTA
	defb 041h,064h,07ch,061h	; 6823
; NADA _
	defb 041h,0ffh,082h,061h	; 6827
; AHOGA _
	defb 0ceh,0ffh,088h,061h	; 682b
; LLORA _
	defb 0cdh,0ffh,08eh,061h	; 682f
; EX ARCAD
	defb 050h,09fh,094h,061h	; 6833
; EX FANTA
	defb 050h,0a0h,09ah,061h	; 6837
; EX VIDRI
	defb 050h,0a1h,0a0h,061h	; 683b
; EX CUADR
	defb 050h,0a2h,0a6h,061h	; 683f
; EX BANCO
	defb 050h,0a3h,0ach,061h	; 6843
; EX FUENT
	defb 050h,0a4h,0b2h,061h	; 6847
; EX ESCUE
	defb 050h,0a5h,0b8h,061h	; 684b
; N _
	defb 001h,0ffh,0c0h,061h	; 684f
; EX MAR
	defb 050h,04ah,0cch,061h	; 6853
; SUBE _
	defb 009h,0ffh,0d6h,061h	; 6857
; EX CANOA
	defb 050h,065h,0e7h,061h	; 685b
; EX CANOA
	defb 050h,065h,0f6h,061h	; 685f
; EX VENTA
	defb 050h,068h,0fah,061h	; 6863
; ENTRA _
	defb 00bh,0ffh,000h,062h	; 6867
; EX CARTE
	defb 050h,09ah,008h,062h	; 686b
; EX PORTI
	defb 050h,067h,00eh,062h	; 686f
; N _
	defb 001h,0ffh,014h,062h	; 6873
; O _
	defb 004h,0ffh,01bh,062h	; 6877
; INVIT _
	defb 0d2h,0ffh,022h,062h	; 687b
; INVIT TABER
	defb 0d2h,016h,027h,062h	; 687f
; INVIT CHICA
	defb 0d2h,017h,032h,062h	; 6883
; INVIT BORRA
	defb 0d2h,018h,041h,062h	; 6887
; ATACA TABER
	defb 061h,016h,04dh,062h	; 688b
; APART TABER
	defb 039h,016h,057h,062h	; 688f
; DAR COPA
	defb 030h,036h,069h,062h	; 6893
; DAR BILLE
	defb 030h,03ah,07ch,062h	; 6897
; DAR _
	defb 030h,0ffh,082h,062h	; 689b
; DECIR TABER
	defb 059h,016h,090h,062h	; 689f
; COMPR TABER
	defb 04ah,016h,097h,062h	; 68a3
; SAL _
	defb 00ch,0ffh,09eh,062h	; 68a7
; ENTRA _
	defb 00bh,0ffh,0a4h,062h	; 68ab
; O _
	defb 004h,0ffh,0aah,062h	; 68af
; O _
	defb 004h,0ffh,0b6h,062h	; 68b3
; E _
	defb 003h,0ffh,0bah,062h	; 68b7
; E _
	defb 003h,0ffh,0c6h,062h	; 68bb
; APART ESTER
	defb 039h,054h,0cah,062h	; 68bf
; EX ESTER
	defb 050h,054h,0ceh,062h	; 68c3
; ATACA BORRA
	defb 061h,018h,0dfh,062h	; 68c7
; APART BORRA
	defb 039h,018h,0f7h,062h	; 68cb
; DAR _
	defb 030h,0ffh,003h,063h	; 68cf
; DECIR BORRA
	defb 059h,018h,00fh,063h	; 68d3
; ENTRA _
	defb 00bh,0ffh,016h,063h	; 68d7
; E _
	defb 003h,0ffh,020h,063h	; 68db
; E _
	defb 003h,0ffh,02ch,063h	; 68df
; SAL _
	defb 00ch,0ffh,032h,063h	; 68e3
; REZA _
	defb 068h,0ffh,03bh,063h	; 68e7
; REZA _
	defb 068h,0ffh,048h,063h	; 68eb
; DAR _
	defb 030h,0ffh,053h,063h	; 68ef
; DECIR CURA
	defb 059h,019h,05fh,063h	; 68f3
; QUITA BASTó
	defb 052h,038h,066h,063h	; 68f7
; EX IGLES
	defb 050h,097h,071h,063h	; 68fb
; DAR BILLE
	defb 030h,03ah,079h,063h	; 68ff
; INTRO BILLE
	defb 053h,03ah,081h,063h	; 6903
; DAR BILLE
	defb 030h,03ah,089h,063h	; 6907
; INTRO BILLE
	defb 053h,03ah,091h,063h	; 690b
; ROBA CEPIL
	defb 07ch,096h,099h,063h	; 690f
; ABRE CEPIL
	defb 05ah,096h,09fh,063h	; 6913
; ABRE CEPIL
	defb 05ah,096h,0a8h,063h	; 6917
; EX CEPIL
	defb 050h,096h,0c2h,063h	; 691b
; EX PORTI
	defb 050h,067h,0c8h,063h	; 691f
; LLAMA PORTI
	defb 05ch,067h,0d5h,063h	; 6923
; ABRAZ PORTI
	defb 05eh,067h,0dbh,063h	; 6927
; ENTRA _
	defb 00bh,0ffh,0e3h,063h	; 692b
; SAL _
	defb 00ch,0ffh,0ech,063h	; 692f
; EX ENCER
	defb 050h,098h,0f4h,063h	; 6933
; EX MAPA
	defb 050h,099h,0fah,063h	; 6937
; EX LIBRO
	defb 050h,09eh,000h,064h	; 693b
; O _
	defb 004h,0ffh,006h,064h	; 693f
; O _
	defb 004h,0ffh,01dh,064h	; 6943
; DAR _
	defb 030h,0ffh,025h,064h	; 6947
; DECIR MAEST
	defb 059h,01ah,031h,064h	; 694b
; S _
	defb 002h,0ffh,038h,064h	; 694f
; CARGA RIFLE
	defb 056h,042h,03eh,064h	; 6953
; AD _
	defb 038h,0ffh,045h,064h	; 6957
; DIBUJ _
	defb 02eh,0ffh,049h,064h	; 695b
; TEXTO _
	defb 02fh,0ffh,04dh,064h	; 695f
; GRABA RAM
	defb 055h,04ch,053h,064h	; 6963
; GRABA _
	defb 055h,0ffh,058h,064h	; 6967
; CARGA RAM
	defb 056h,04ch,05ch,064h	; 696b
; CARGA RAM
	defb 056h,04ch,062h,064h	; 696f
; CARGA _
	defb 056h,0ffh,064h,064h	; 6973
; FIN _
	defb 04fh,0ffh,06ah,064h	; 6977
; FIN _
	defb 04fh,0ffh,06fh,064h	; 697b
; SALID _
	defb 032h,0ffh,071h,064h	; 697f
; SALID _
	defb 032h,0ffh,077h,064h	; 6983
; REZA _
	defb 068h,0ffh,07bh,064h	; 6987
; DESCA _
	defb 028h,0ffh,07dh,064h	; 698b
; DECIR CHICA
	defb 059h,017h,081h,064h	; 698f
; COME _
	defb 06eh,0ffh,088h,064h	; 6993
; COME _
	defb 06eh,0ffh,090h,064h	; 6997
; COME _
	defb 06eh,0ffh,096h,064h	; 699b
; BEBE _
	defb 03ah,0ffh,0a4h,064h	; 699f
; BEBE _
	defb 03ah,0ffh,0a8h,064h	; 69a3
; BEBE _
	defb 03ah,0ffh,0afh,064h	; 69a7
; BEBE _
	defb 03ah,0ffh,0b8h,064h	; 69ab
; BEBE _
	defb 03ah,0ffh,0cbh,064h	; 69af
; ABRE DEPOS
	defb 05ah,032h,0d6h,064h	; 69b3
; ABRE _
	defb 05ah,0ffh,0dfh,064h	; 69b7
; INTRO TAPóN
	defb 053h,04bh,0e2h,064h	; 69bb
; ATACA CARTA
	defb 061h,033h,0ebh,064h	; 69bf
; CERRA _
	defb 05bh,0ffh,0efh,064h	; 69c3
; DEJA TODO
	defb 04ch,031h,0f2h,064h	; 69c7
; DEJA _
	defb 04ch,0ffh,0f5h,064h	; 69cb
; QUITA TODO
	defb 052h,031h,0f8h,064h	; 69cf
; QUITA _
	defb 052h,0ffh,0fbh,064h	; 69d3
; PON TODO
	defb 040h,031h,0feh,064h	; 69d7
; PON _
	defb 040h,0ffh,001h,065h	; 69db
; PON _
	defb 040h,0ffh,00eh,065h	; 69df
; INTRO _
	defb 053h,0ffh,010h,065h	; 69e3
; INTRO _
	defb 053h,0ffh,019h,065h	; 69e7
; INTRO _
	defb 053h,0ffh,023h,065h	; 69eb
; INTRO _
	defb 053h,0ffh,02dh,065h	; 69ef
; INTRO BALA
	defb 053h,046h,038h,065h	; 69f3
; INTRO _
	defb 053h,0ffh,040h,065h	; 69f7
; INTRO TODO
	defb 053h,031h,045h,065h	; 69fb
; INTRO _
	defb 053h,0ffh,048h,065h	; 69ff
; INTRO _
	defb 053h,0ffh,056h,065h	; 6a03
; INTRO _
	defb 053h,0ffh,064h,065h	; 6a07
; SACA _
	defb 054h,0ffh,068h,065h	; 6a0b
; SACA _
	defb 054h,0ffh,06fh,065h	; 6a0f
; SACA _
	defb 054h,0ffh,076h,065h	; 6a13
; SACA _
	defb 054h,0ffh,080h,065h	; 6a17
; SACA _
	defb 054h,0ffh,08ah,065h	; 6a1b
; SACA TODO
	defb 054h,031h,092h,065h	; 6a1f
; SACA _
	defb 054h,0ffh,095h,065h	; 6a23
; ENCEN CHISP
	defb 062h,05ah,099h,065h	; 6a27
; ENCEN _
	defb 062h,0ffh,0a1h,065h	; 6a2b
; ENCEN BOTEL
	defb 062h,034h,0a7h,065h	; 6a2f
; ENCEN GARRA
	defb 062h,048h,0b4h,065h	; 6a33
; ENCEN DEPOS
	defb 062h,032h,0bah,065h	; 6a37
; ENCEN DEPOS
	defb 062h,032h,0c8h,065h	; 6a3b
; APAGA DEPOS
	defb 063h,032h,0d8h,065h	; 6a3f
; SONRE CHICA
	defb 07ah,017h,0e2h,065h	; 6a43
; SONRE CHICA
	defb 07ah,017h,0e9h,065h	; 6a47
; SONRE CHICA
	defb 07ah,017h,0f7h,065h	; 6a4b
; GUIÑA CHICA
	defb 064h,017h,0f9h,065h	; 6a4f
; GUIÑA CHICA
	defb 064h,017h,000h,066h	; 6a53
; GUIÑA CHICA
	defb 064h,017h,00eh,066h	; 6a57
; BESA CHICA
	defb 031h,017h,010h,066h	; 6a5b
; BESA CHICA
	defb 031h,017h,017h,066h	; 6a5f
; BESA CHICA
	defb 031h,017h,021h,066h	; 6a63
; BESA CHICA
	defb 031h,017h,031h,066h	; 6a67
; BESA CHICA
	defb 031h,017h,03bh,066h	; 6a6b
; BESA CHICA
	defb 031h,017h,042h,066h	; 6a6f
; DAR _
	defb 030h,0ffh,04ah,066h	; 6a73
; ATACA _
	defb 061h,0ffh,056h,066h	; 6a77
; ATACA _
	defb 061h,0ffh,05eh,066h	; 6a7b
; ATACA _
	defb 061h,0ffh,063h,066h	; 6a7f
; ATACA _
	defb 061h,0ffh,06ah,066h	; 6a83
; ATACA _
	defb 061h,0ffh,07ah,066h	; 6a87
; ATACA _
	defb 061h,0ffh,08bh,066h	; 6a8b
; ATACA _
	defb 061h,0ffh,08eh,066h	; 6a8f
; LLENA BOTEL
	defb 03dh,034h,09dh,066h	; 6a93
; DERRA _
	defb 03eh,0ffh,0abh,066h	; 6a97
; DERRA _
	defb 03eh,0ffh,0b8h,066h	; 6a9b
; DERRA _
	defb 03eh,0ffh,0ceh,066h	; 6a9f
; DERRA _
	defb 03eh,0ffh,0d4h,066h	; 6aa3
; DERRA _
	defb 03eh,0ffh,0dah,066h	; 6aa7
; DERRA _
	defb 03eh,0ffh,0e2h,066h	; 6aab
; LLENA _
	defb 03dh,0ffh,0e4h,066h	; 6aaf
; LLENA _
	defb 03dh,0ffh,0ebh,066h	; 6ab3
; LLENA _
	defb 03dh,0ffh,0fdh,066h	; 6ab7
; LLENA _
	defb 03dh,0ffh,003h,067h	; 6abb
; LLENA _
	defb 03dh,0ffh,009h,067h	; 6abf
; LLENA _
	defb 03dh,0ffh,011h,067h	; 6ac3
; AGARR TODO
	defb 04bh,031h,013h,067h	; 6ac7
; AGARR _
	defb 04bh,0ffh,016h,067h	; 6acb
; AGARR ESTER
	defb 04bh,054h,02dh,067h	; 6acf
; AGARR _
	defb 04bh,0ffh,03bh,067h	; 6ad3
; DESCR _
	defb 04eh,0ffh,03eh,067h	; 6ad7
; DESCR _
	defb 04eh,0ffh,044h,067h	; 6adb
; EX _
	defb 050h,0ffh,046h,067h	; 6adf
; EX _
	defb 050h,0ffh,04fh,067h	; 6ae3
; EX SELVA
	defb 050h,06ah,058h,067h	; 6ae7
; EX _
	defb 050h,0ffh,05eh,067h	; 6aeb
; EX _
	defb 050h,0ffh,064h,067h	; 6aef
; EX _
	defb 050h,0ffh,06ah,067h	; 6af3
; EX _
	defb 050h,0ffh,06fh,067h	; 6af7
; EX PORTI
	defb 050h,067h,078h,067h	; 6afb
; EX PORTI
	defb 050h,067h,080h,067h	; 6aff
; EX PORTI
	defb 050h,067h,08ah,067h	; 6b03
; CONTA BILLE
	defb 046h,03ah,092h,067h	; 6b07
; EX _
	defb 050h,0ffh,096h,067h	; 6b0b
; I _
	defb 04dh,0ffh,099h,067h	; 6b0f
; I _
	defb 04dh,0ffh,0a4h,067h	; 6b13
; I _
	defb 04dh,0ffh,0b6h,067h	; 6b17
; I _
	defb 04dh,0ffh,0bdh,067h	; 6b1b
; I _
	defb 04dh,0ffh,0cch,067h	; 6b1f
; DECIR _
	defb 059h,0ffh,0d3h,067h	; 6b23
; DAR _
	defb 030h,0ffh,0ddh,067h	; 6b27
; fin del proceso 5
	defb 000h,000h	; 6b2b
; 6, _ _: COPYFF 34,2; MINUS 2,20; LET 130,140; ADD 2,130; ADD 2,130; ADD 2,130; ADD 2,130; ADD 2,130; NOTSAME @130,38; SYSMESS 70; NOTDONE
	defb 07dh,022h,002h,032h,002h,014h,033h,082h,08ch,047h,002h,082h,047h,002h,082h,047h	; 6b2d
	defb 002h,082h,047h,002h,082h,047h,002h,082h,0d0h,082h,026h,036h,046h,067h,0ffh	; 6b3d

; ----- proceso 6: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_6:
; _ _
	defb 0ffh,0ffh,02dh,06bh	; 6b4c
; fin del proceso 6
	defb 000h,000h	; 6b50
; 7, DAR _: CARRIED @51; NOTZERO 3; PROCESS @3; ISDONE; DONE
	defb 088h,033h,00ch,003h,0cbh,003h,072h,016h,0ffh	; 6b52
; 7, DAR _: CARRIED @51; MES @2; SYSMESS 111; SYSMESS 69; DONE
	defb 088h,033h,0cdh,002h,036h,06fh,036h,045h,016h,0ffh	; 6b5b
; 7, DAR _: WORN @51; SYSMESS 24; DONE
	defb 086h,033h,036h,018h,016h,0ffh	; 6b65
; 7, DAR _: SYSMESS 28; DONE
	defb 036h,01ch,016h,0ffh	; 6b6b

; ----- proceso 7: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_7:
; DAR _
	defb 030h,0ffh,052h,06bh	; 6b6f
; DAR _
	defb 030h,0ffh,05bh,06bh	; 6b73
; DAR _
	defb 030h,0ffh,065h,06bh	; 6b77
; DAR _
	defb 030h,0ffh,06bh,06bh	; 6b7b
; fin del proceso 7
	defb 000h,000h	; 6b7f
; 8, DAR BILLE: EQ 156,3; MES 71; SET 2; PROCESS 10; SPACE; SYNONYM 19,255; PROCESS 54; DONE
	defb 00dh,09ch,003h,04dh,047h,02fh,002h,04bh,00ah,039h,024h,013h,0ffh,04bh,036h,016h	; 6b81
	defb 0ffh	; 6b91
; 8, DAR BILLE: NOTEQ 156,10; MESSAGE 46; LET 156,6; LET 157,8; LET 155,11; MESSAGE 27; DONE
	defb 04fh,09ch,00ah,026h,02eh,033h,09ch,006h,033h,09dh,008h,033h,09bh,00bh,026h,01bh	; 6b92
	defb 016h,0ffh	; 6ba2
; 8, DAR _: EQ 156,1; LET 156,2; LET 157,6
	defb 00dh,09ch,001h,033h,09ch,002h,033h,09dh,006h,0ffh	; 6ba4
; 8, DAR _: ZERO 156; LET 156,1
	defb 00bh,09ch,033h,09ch,001h,0ffh	; 6bae
; 8, DAR VESTI: NOTEQ 156,6; DESTROY 15; SET 66; CLEAR 2; PROCESS 10; SYSMESS 109; MES 30; SYSMESS 65; SPACE; ZERO 137; MES 82
	defb 04fh,09ch,006h,02bh,00fh,02fh,042h,030h,002h,04bh,00ah,036h,06dh,04dh,01eh,036h	; 6bb4
	defb 041h,039h,00bh,089h,04dh,052h,0ffh	; 6bc4
; 8, DAR VESTI: NOTEQ 156,6; NOTZERO 137; SYSMESS 112; LET 156,10; PLUS 253,7; CLEAR 158
	defb 04fh,09ch,006h,00ch,089h,036h,070h,033h,09ch,00ah,031h,0fdh,007h,030h,09eh,0ffh	; 6bcb
; 8, DAR VESTI: NOTEQ 156,6; MESSAGE 20; DONE
	defb 04fh,09ch,006h,026h,014h,016h,0ffh	; 6bdb
; 8, DAR _: CLEAR 2; PROCESS 10; SYSMESS 109; SYSMESS 111; SYSMESS 69; DONE
	defb 030h,002h,04bh,00ah,036h,06dh,036h,06fh,036h,045h,016h,0ffh	; 6be2

; ----- proceso 8: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_8:
; DAR BILLE
	defb 030h,03ah,081h,06bh	; 6bee
; DAR BILLE
	defb 030h,03ah,092h,06bh	; 6bf2
; DAR _
	defb 030h,0ffh,0a4h,06bh	; 6bf6
; DAR _
	defb 030h,0ffh,0aeh,06bh	; 6bfa
; DAR VESTI
	defb 030h,047h,0b4h,06bh	; 6bfe
; DAR VESTI
	defb 030h,047h,0cbh,06bh	; 6c02
; DAR VESTI
	defb 030h,047h,0dbh,06bh	; 6c06
; DAR _
	defb 030h,0ffh,0e2h,06bh	; 6c0a
; fin del proceso 8
	defb 000h,000h	; 6c0e
; 9, LLAMA CóMO: ZERO 65; EQ 156,1; LET 156,2; LET 157,6
	defb 00bh,041h,00dh,09ch,001h,033h,09ch,002h,033h,09dh,006h,0ffh	; 6c10
; 9, _ _: ZERO 156; LET 156,1
	defb 00bh,09ch,033h,09ch,001h,0ffh	; 6c1c
; 9, DESCA _: EQ 156,5; LET 157,25
	defb 00dh,09ch,005h,033h,09dh,019h,0ffh	; 6c22
; 9, DESCA _: SYSMESS 114; SYSMESS 117; SYSMESS 69; SET 158; DONE
	defb 036h,072h,036h,075h,036h,045h,02fh,09eh,016h,0ffh	; 6c29
; 9, LLAMA CóMO: SYSMESS 114; SYSMESS 124; SYSMESS 123; SYSMESS 69; SET 65; DONE
	defb 036h,072h,036h,07ch,036h,07bh,036h,045h,02fh,041h,016h,0ffh	; 6c33
; 9, I _: SYNONYM 72,255
	defb 024h,048h,0ffh,0ffh	; 6c3f
; 9, HAY _: SYSMESS 114; SYSMESS 132; SYSMESS 69; DONE
	defb 036h,072h,036h,084h,036h,045h,016h,0ffh	; 6c43
; 9, BUENA _: SYSMESS 114; SYSMESS 110; SYSMESS 69; DONE
	defb 036h,072h,036h,06eh,036h,045h,016h,0ffh	; 6c4b
; 9, GRACI _: SYSMESS 114; SYSMESS 135; SYSMESS 69; DONE
	defb 036h,072h,036h,087h,036h,045h,016h,0ffh	; 6c53
; 9, ACOMP _: EQ 156,10; CLEAR 158; SYSMESS 114; SYSMESS 112; SYSMESS 69; DONE
	defb 00dh,09ch,00ah,030h,09eh,036h,072h,036h,070h,036h,045h,016h,0ffh	; 6c5b
; 9, _ _: SYSMESS 74
	defb 036h,04ah,0ffh	; 6c68

; ----- proceso 9: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_9:
; LLAMA CóMO
	defb 05ch,027h,010h,06ch	; 6c6b
; _ _
	defb 0ffh,0ffh,01ch,06ch	; 6c6f
; DESCA _
	defb 028h,0ffh,022h,06ch	; 6c73
; DESCA _
	defb 028h,0ffh,029h,06ch	; 6c77
; LLAMA CóMO
	defb 05ch,027h,033h,06ch	; 6c7b
; I _
	defb 04dh,0ffh,03fh,06ch	; 6c7f
; HAY _
	defb 048h,0ffh,043h,06ch	; 6c83
; BUENA _
	defb 047h,0ffh,04bh,06ch	; 6c87
; GRACI _
	defb 044h,0ffh,053h,06ch	; 6c8b
; ACOMP _
	defb 05fh,0ffh,05bh,06ch	; 6c8f
; _ _
	defb 0ffh,0ffh,068h,06ch	; 6c93
; fin del proceso 9
	defb 000h,000h	; 6c97
; 10, _ _: ZERO 65; ZERO 2; SYSMESS 122; DONE
	defb 00bh,041h,00bh,002h,036h,07ah,016h,0ffh	; 6c99
; 10, _ _: ZERO 65; SYSMESS 182; DONE
	defb 00bh,041h,036h,0b6h,016h,0ffh	; 6ca1
; 10, _ _: SYSMESS 123
	defb 036h,07bh,0ffh	; 6ca7

; ----- proceso 10: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_10:
; _ _
	defb 0ffh,0ffh,099h,06ch	; 6caa
; _ _
	defb 0ffh,0ffh,0a1h,06ch	; 6cae
; _ _
	defb 0ffh,0ffh,0a7h,06ch	; 6cb2
; fin del proceso 10
	defb 000h,000h	; 6cb6
; 11, _ _: WINDOW 2; WINAT 1,0; WINSIZE 14,127; WINDOW 3; WINAT 0,0; WINSIZE 1,127; MODE 2; PROCESS 47
	defb 04eh,002h,052h,001h,000h,06bh,00eh,07fh,04eh,003h,052h,000h,000h,06bh,001h,07fh	; 6cb8
	defb 051h,002h,04bh,02fh,0ffh	; 6cc8
; 11, _ _: CLEAR 254
	defb 030h,0feh,0ffh	; 6ccd
; 11, _ _: NOTEQ 254,29; NOTEQ 254,62; CLEAR @254
	defb 04fh,0feh,01dh,04fh,0feh,03eh,0b0h,0feh,0ffh	; 6cd0
; 11, _ _: PLUS 254,1; LT 254,254; SKIP 254
	defb 031h,0feh,001h,00fh,0feh,0feh,074h,0feh,0ffh	; 6cd9
; 11, _ _: RESET; LET 42,2; LET 48,50; LET 49,38; LET 53,64; HASNAT 246
	defb 07fh,033h,02ah,002h,033h,030h,032h,033h,031h,026h,033h,035h,040h,03bh,0f6h,0ffh	; 6ce2
; 11, _ _: LET 74,5; LET 52,34; LET 37,6; LET 79,88; SET 96; LET 150,11; LET 155,11; LET 160,11; LET 165,12; LET 170,21; LET 180,16; LET 140,45; LET
; 145,45; LET 175,27; LET 185,44; LET 190,40; LET 195,48; LET 200,40; LET 108,20; LET 109,30; LET 110,45; LET 111,10; LET 112,5; LET 113,5; LET
; 114,5; LET 115,25; LET 124,15; LET 104,25; LET 116,4; SET 225; LET 106,255; SET 224; LET 105,10; LET 237,4; LET 236,100; LET 228,100; LET
; 232,49; LET 235,46; LET 234,22
	defb 033h,04ah,005h,033h,034h,022h,033h,025h,006h,033h,04fh,058h,02fh,060h,033h,096h	; 6cf2
	defb 00bh,033h,09bh,00bh,033h,0a0h,00bh,033h,0a5h,00ch,033h,0aah,015h,033h,0b4h,010h	; 6d02
	defb 033h,08ch,02dh,033h,091h,02dh,033h,0afh,01bh,033h,0b9h,02ch,033h,0beh,028h,033h	; 6d12
	defb 0c3h,030h,033h,0c8h,028h,033h,06ch,014h,033h,06dh,01eh,033h,06eh,02dh,033h,06fh	; 6d22
	defb 00ah,033h,070h,005h,033h,071h,005h,033h,072h,005h,033h,073h,019h,033h,07ch,00fh	; 6d32
	defb 033h,068h,019h,033h,074h,004h,02fh,0e1h,033h,06ah,0ffh,02fh,0e0h,033h,069h,00ah	; 6d42
	defb 033h,0edh,004h,033h,0ech,064h,033h,0e4h,064h,033h,0e8h,031h,033h,0ebh,02eh,033h	; 6d52
	defb 0eah,016h,0ffh	; 6d62

; ----- proceso 11: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_11:
; _ _
	defb 0ffh,0ffh,0b8h,06ch	; 6d65
; _ _
	defb 0ffh,0ffh,0cdh,06ch	; 6d69
; _ _
	defb 0ffh,0ffh,0d0h,06ch	; 6d6d
; _ _
	defb 0ffh,0ffh,0d9h,06ch	; 6d71
; _ _
	defb 0ffh,0ffh,0e2h,06ch	; 6d75
; _ _
	defb 0ffh,0ffh,0f2h,06ch	; 6d79
; fin del proceso 11
	defb 000h,000h	; 6d7d
; 12, _ _: WINDOW 3; LET 2,39
	defb 04eh,003h,033h,002h,027h,0ffh	; 6d7f
; 12, _ _: PRINTAT 0,0; ZERO 32; GT 31,9; MINUS 2,1; GT 31,99; MINUS 2,1
	defb 063h,000h,000h,00bh,020h,00eh,01fh,009h,032h,002h,001h,00eh,01fh,063h,032h,002h	; 6d85
	defb 001h,0ffh	; 6d95
; 12, _ _: NOTZERO 32; MINUS 2,2; GT 32,2; MINUS 2,1; EQ 32,3; LT 31,232; PLUS 2,1
	defb 00ch,020h,032h,002h,002h,00eh,020h,002h,032h,002h,001h,00dh,020h,003h,00fh,01fh	; 6d97
	defb 0e8h,031h,002h,001h,0ffh	; 6da7
; 12, _ _: GT 32,38; MINUS 2,1; EQ 32,39; LT 31,16; PLUS 2,1
	defb 00eh,020h,026h,032h,002h,001h,00dh,020h,027h,00fh,01fh,010h,031h,002h,001h,0ffh	; 6dac
; 12, _ _: GT 30,9; MINUS 2,1; GT 30,99; MINUS 2,1
	defb 00eh,01eh,009h,032h,002h,001h,00eh,01eh,063h,032h,002h,001h,0ffh	; 6dbc
; 12, _ _: TAB @2; PRINT 30; SYSMESS 17; DPRINT 31; WINDOW 1; NOTDONE
	defb 0f6h,002h,035h,01eh,036h,011h,01bh,01fh,04eh,001h,067h,0ffh	; 6dc9

; ----- proceso 12: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_12:
; _ _
	defb 0ffh,0ffh,07fh,06dh	; 6dd5
; _ _
	defb 0ffh,0ffh,085h,06dh	; 6dd9
; _ _
	defb 0ffh,0ffh,097h,06dh	; 6ddd
; _ _
	defb 0ffh,0ffh,0ach,06dh	; 6de1
; _ _
	defb 0ffh,0ffh,0bch,06dh	; 6de5
; _ _
	defb 0ffh,0ffh,0c9h,06dh	; 6de9
; fin del proceso 12
	defb 000h,000h	; 6ded
; 13, _ _: ZERO 1; NEWLINE; NOTDONE
	defb 00bh,001h,034h,067h,0ffh	; 6def
; 13, _ _: SPACE; SYSMESS 84; PROCESS 14
	defb 039h,036h,054h,04bh,00eh,0ffh	; 6df4

; ----- proceso 13: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_13:
; _ _
	defb 0ffh,0ffh,0efh,06dh	; 6dfa
; _ _
	defb 0ffh,0ffh,0f4h,06dh	; 6dfe
; fin del proceso 13
	defb 000h,000h	; 6e02
; 14, _ _: CLEAR 2
	defb 030h,002h,0ffh	; 6e04
; 14, _ _: CARRIED @2; CREATE @2; EQ 2,0; SETCO 0; SYSMESS 133; GOTO 27; SET 87; RESTART
	defb 088h,002h,0ach,002h,00dh,002h,000h,038h,000h,036h,085h,025h,01bh,02fh,057h,075h	; 6e07
	defb 0ffh	; 6e17
; 14, _ _: PLUS 2,1; LT 2,50; SKIP 254
	defb 031h,002h,001h,00fh,002h,032h,074h,0feh,0ffh	; 6e18

; ----- proceso 14: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_14:
; _ _
	defb 0ffh,0ffh,004h,06eh	; 6e21
; _ _
	defb 0ffh,0ffh,007h,06eh	; 6e25
; _ _
	defb 0ffh,0ffh,018h,06eh	; 6e29
; fin del proceso 14
	defb 000h,000h	; 6e2d
; 15, _ _: NOTZERO 70; CHANCE 80; SKIP 2
	defb 00ch,046h,00ah,050h,074h,002h,0ffh	; 6e2f
; 15, _ _: CLEAR 70; CHANCE 50; GOTO @69; DONE
	defb 030h,046h,00ah,032h,0a5h,045h,016h,0ffh	; 6e36
; 15, _ _: GOTO 22; DONE
	defb 025h,016h,016h,0ffh	; 6e3e
; 15, _ _: CLEAR 2; CHANCE 50; SKIP 3
	defb 030h,002h,00ah,032h,074h,003h,0ffh	; 6e42
; 15, _ _: EQ 2,51; DONE
	defb 00dh,002h,033h,016h,0ffh	; 6e49
; 15, _ _: COPYOF @2,3; EQ 3,29; PLACE @2,24
	defb 0f7h,002h,003h,00dh,003h,01dh,0aeh,002h,018h,0ffh	; 6e4e
; 15, _ _: PLUS 2,1; SKIP 253
	defb 031h,002h,001h,074h,0fdh,0ffh	; 6e58

; ----- proceso 15: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_15:
; _ _
	defb 0ffh,0ffh,02fh,06eh	; 6e5e
; _ _
	defb 0ffh,0ffh,036h,06eh	; 6e62
; _ _
	defb 0ffh,0ffh,03eh,06eh	; 6e66
; _ _
	defb 0ffh,0ffh,042h,06eh	; 6e6a
; _ _
	defb 0ffh,0ffh,049h,06eh	; 6e6e
; _ _
	defb 0ffh,0ffh,04eh,06eh	; 6e72
; _ _
	defb 0ffh,0ffh,058h,06eh	; 6e76
; fin del proceso 15
	defb 000h,000h	; 6e7a
; 16, _ _: CLEAR 3; LET 2,156; LET 33,1; PROCESS 17; GT 3,1; SYSMESS 160
	defb 030h,003h,033h,002h,09ch,033h,021h,001h,04bh,011h,00eh,003h,001h,036h,0a0h,0ffh	; 6e7c
; 16, _ _: EQ 3,1; SYSMESS 161
	defb 00dh,003h,001h,036h,0a1h,0ffh	; 6e8c
; 16, _ _: SYSMESS @2; SYSMESS 158
	defb 0b6h,002h,036h,09eh,0ffh	; 6e92

; ----- proceso 16: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_16:
; _ _
	defb 0ffh,0ffh,07ch,06eh	; 6e97
; _ _
	defb 0ffh,0ffh,08ch,06eh	; 6e9b
; _ _
	defb 0ffh,0ffh,092h,06eh	; 6e9f
; fin del proceso 16
	defb 000h,000h	; 6ea3
; 17, _ _: COPYFF 38,80; MOVE 80; PROCESS 18
	defb 07dh,026h,050h,06ah,050h,04bh,012h,0ffh	; 6ea5
; 17, _ _: PLUS 33,1; LT 33,13; REDO
	defb 031h,021h,001h,00fh,021h,00dh,06ch,0ffh	; 6ead

; ----- proceso 17: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_17:
; _ _
	defb 0ffh,0ffh,0a5h,06eh	; 6eb5
; _ _
	defb 0ffh,0ffh,0adh,06eh	; 6eb9
; fin del proceso 17
	defb 000h,000h	; 6ebd
; 18, _ _: EQ 3,1; SYSMESS 157
	defb 00dh,003h,001h,036h,09dh,0ffh	; 6ebf
; 18, _ _: GT 3,1; SYSMESS 159
	defb 00eh,003h,001h,036h,09fh,0ffh	; 6ec5
; 18, _ _: NOTZERO 3; SYSMESS @2
	defb 00ch,003h,0b6h,002h,0ffh	; 6ecb
; 18, _ _: COPYFF 33,2; PLUS 2,161; PLUS 3,1
	defb 07dh,021h,002h,031h,002h,0a1h,031h,003h,001h,0ffh	; 6ed0

; ----- proceso 18: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_18:
; _ _
	defb 0ffh,0ffh,0bfh,06eh	; 6eda
; _ _
	defb 0ffh,0ffh,0c5h,06eh	; 6ede
; _ _
	defb 0ffh,0ffh,0cbh,06eh	; 6ee2
; _ _
	defb 0ffh,0ffh,0d0h,06eh	; 6ee6
; fin del proceso 18
	defb 000h,000h	; 6eea
; 19, _ _: EQ 51,255; NOTDONE
	defb 00dh,033h,0ffh,067h,0ffh	; 6eec
; 19, _ _: ABSENT @51; SYSMESS 26; DONE
	defb 085h,033h,036h,01ah,016h,0ffh	; 6ef1
; 19, _ _: COPYFF 51,2; PLUS 2,206; SYSMESS @2
	defb 07dh,033h,002h,031h,002h,0ceh,0b6h,002h,0ffh	; 6ef7
; 19, _ BILLE: PRESENT 21; SPACE; SYSMESS 76; PRINT 79; SYSMESS 77; DONE
	defb 004h,015h,039h,036h,04ch,035h,04fh,036h,04dh,016h,0ffh	; 6f00
; 19, _ _: HASAT 31; SPACE; PROCESS 20
	defb 03ah,01fh,039h,04bh,014h,0ffh	; 6f0b
; 19, _ _: HASAT 2; PROCESS 21
	defb 03ah,002h,04bh,015h,0ffh	; 6f11
; 19, _ _: WHATO; HASNAT 4; NEWLINE; DONE
	defb 064h,03bh,004h,034h,016h,0ffh	; 6f16
; 19, _ GARRA: NEWLINE; DONE
	defb 034h,016h,0ffh	; 6f1c
; 19, _ _: COPYFF 51,2; PLUS 2,100; ZERO @2; NEWLINE; DONE
	defb 07dh,033h,002h,031h,002h,064h,08bh,002h,034h,016h,0ffh	; 6f1f
; 19, _ _: SPACE; MES 51; PRINT @2; MES 53; SYSMESS 65
	defb 039h,04dh,033h,0b5h,002h,04dh,035h,036h,041h,0ffh	; 6f2a
; 19, _ _: NEWLINE
	defb 034h,0ffh	; 6f34

; ----- proceso 19: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_19:
; _ _
	defb 0ffh,0ffh,0ech,06eh	; 6f36
; _ _
	defb 0ffh,0ffh,0f1h,06eh	; 6f3a
; _ _
	defb 0ffh,0ffh,0f7h,06eh	; 6f3e
; _ BILLE
	defb 0ffh,03ah,000h,06fh	; 6f42
; _ _
	defb 0ffh,0ffh,00bh,06fh	; 6f46
; _ _
	defb 0ffh,0ffh,011h,06fh	; 6f4a
; _ _
	defb 0ffh,0ffh,016h,06fh	; 6f4e
; _ GARRA
	defb 0ffh,048h,01ch,06fh	; 6f52
; _ _
	defb 0ffh,0ffh,01fh,06fh	; 6f56
; _ _
	defb 0ffh,0ffh,02ah,06fh	; 6f5a
; _ _
	defb 0ffh,0ffh,034h,06fh	; 6f5e
; fin del proceso 19
	defb 000h,000h	; 6f62
; 20, _ CARTA: ZERO 73; SYSMESS 98; PROCESS 40; SYSMESS 65; DONE
	defb 00bh,049h,036h,062h,04bh,028h,036h,041h,016h,0ffh	; 6f64
; 20, _ CARTA: EQ 55,1; SYSMESS 78; PROCESS 40; SYSMESS 65; DONE
	defb 00dh,037h,001h,036h,04eh,04bh,028h,036h,041h,016h,0ffh	; 6f6e
; 20, _ JAULA: ZERO 97; SYSMESS 98; PROCESS 40; SYSMESS 65; SPACE
	defb 00bh,061h,036h,062h,04bh,028h,036h,041h,039h,0ffh	; 6f79
; 20, _ JAULA: EQ 55,3; SYSMESS 78; PROCESS 40; SYSMESS 65; DONE
	defb 00dh,037h,003h,036h,04eh,04bh,028h,036h,041h,016h,0ffh	; 6f83
; 20, _ BARRI: NOTEQ 67,255; SYSMESS 98; PROCESS 40; SYSMESS 65; DONE
	defb 04fh,043h,0ffh,036h,062h,04bh,028h,036h,041h,016h,0ffh	; 6f8e
; 20, _ BARRI: EQ 55,63; SYSMESS 78; PROCESS 40; SYSMESS 65; DONE
	defb 00dh,037h,03fh,036h,04eh,04bh,028h,036h,041h,016h,0ffh	; 6f99
; 20, _ _: SYSMESS 79
	defb 036h,04fh,0ffh	; 6fa4
; 20, _ _: LISTAT @51
	defb 0cah,033h,0ffh	; 6fa7

; ----- proceso 20: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_20:
; _ CARTA
	defb 0ffh,033h,064h,06fh	; 6faa
; _ CARTA
	defb 0ffh,033h,06eh,06fh	; 6fae
; _ JAULA
	defb 0ffh,058h,079h,06fh	; 6fb2
; _ JAULA
	defb 0ffh,058h,083h,06fh	; 6fb6
; _ BARRI
	defb 0ffh,056h,08eh,06fh	; 6fba
; _ BARRI
	defb 0ffh,056h,099h,06fh	; 6fbe
; _ _
	defb 0ffh,0ffh,0a4h,06fh	; 6fc2
; _ _
	defb 0ffh,0ffh,0a7h,06fh	; 6fc6
; fin del proceso 20
	defb 000h,000h	; 6fca
; 21, _ _: PROCESS 32; ZERO @212; SPACE; SYSMESS 98; PROCESS 40; SYSMESS 65; DONE
	defb 04bh,020h,08bh,0d4h,039h,036h,062h,04bh,028h,036h,041h,016h,0ffh	; 6fcc
; 21, _ _: NOTZERO @212; ZERO @213; SPACE; SYSMESS 75; PROCESS 40; SYSMESS 65; DONE
	defb 08ch,0d4h,08bh,0d5h,039h,036h,04bh,04bh,028h,036h,041h,016h,0ffh	; 6fd9
; 21, _ _: SPACE; SYSMESS 79; PLUS 51,226; COPYFF @51,51; SYSMESS 100
	defb 039h,036h,04fh,031h,033h,0e2h,0fdh,033h,033h,036h,064h,0ffh	; 6fe6

; ----- proceso 21: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_21:
; _ _
	defb 0ffh,0ffh,0cch,06fh	; 6ff2
; _ _
	defb 0ffh,0ffh,0d9h,06fh	; 6ff6
; _ _
	defb 0ffh,0ffh,0e6h,06fh	; 6ffa
; fin del proceso 21
	defb 000h,000h	; 6ffe
; 22, _ _: CLEAR 3; CLEAR 2; LET 80,179; LET 75,140; PROCESS 23; GT 3,1; SYSMESS 178
	defb 030h,003h,030h,002h,033h,050h,0b3h,033h,04bh,08ch,04bh,017h,00eh,003h,001h,036h	; 7000
	defb 0b2h,0ffh	; 7010
; 22, _ _: EQ 3,1; SYSMESS 174
	defb 00dh,003h,001h,036h,0aeh,0ffh	; 7012
; 22, _ _: NOTZERO 2; PROCESS 25; SYSMESS 176
	defb 00ch,002h,04bh,019h,036h,0b0h,0ffh	; 7018

; ----- proceso 22: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_22:
; _ _
	defb 0ffh,0ffh,000h,070h	; 701f
; _ _
	defb 0ffh,0ffh,012h,070h	; 7023
; _ _
	defb 0ffh,0ffh,018h,070h	; 7027
; fin del proceso 22
	defb 000h,000h	; 702b
; 23, _ _: SAME @75,38; COPYFF 75,92; PLUS 92,4; ZERO @92; PROCESS 24
	defb 0cch,04bh,026h,07dh,04bh,05ch,031h,05ch,004h,08bh,05ch,04bh,018h,0ffh	; 702d
; 23, _ _: PLUS 80,1; PLUS 75,5; LT 75,205; REDO
	defb 031h,050h,001h,031h,04bh,005h,00fh,04bh,0cdh,06ch,0ffh	; 703b

; ----- proceso 23: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_23:
; _ _
	defb 0ffh,0ffh,02dh,070h	; 7046
; _ _
	defb 0ffh,0ffh,03bh,070h	; 704a
; fin del proceso 23
	defb 000h,000h	; 704e
; 24, _ _: EQ 3,1; SYSMESS 175
	defb 00dh,003h,001h,036h,0afh,0ffh	; 7050
; 24, _ _: GT 3,1; SYSMESS 177
	defb 00eh,003h,001h,036h,0b1h,0ffh	; 7056
; 24, _ _: NOTZERO 3; PROCESS 25
	defb 00ch,003h,04bh,019h,0ffh	; 705c
; 24, _ _: PLUS 3,1; COPYFF 80,2
	defb 031h,003h,001h,07dh,050h,002h,0ffh	; 7061

; ----- proceso 24: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_24:
; _ _
	defb 0ffh,0ffh,050h,070h	; 7068
; _ _
	defb 0ffh,0ffh,056h,070h	; 706c
; _ _
	defb 0ffh,0ffh,05ch,070h	; 7070
; _ _
	defb 0ffh,0ffh,061h,070h	; 7074
; fin del proceso 24
	defb 000h,000h	; 7078
; 25, _ _: EQ 2,182; NOTZERO 65; SYSMESS 123; DONE
	defb 00dh,002h,0b6h,00ch,041h,036h,07bh,016h,0ffh	; 707a
; 25, _ _: SYSMESS @2
	defb 0b6h,002h,0ffh	; 7083

; ----- proceso 25: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_25:
; _ _
	defb 0ffh,0ffh,07ah,070h	; 7086
; _ _
	defb 0ffh,0ffh,083h,070h	; 708a
; fin del proceso 25
	defb 000h,000h	; 708e
; 26, _ _: LET 2,20; LET 130,140
	defb 033h,002h,014h,033h,082h,08ch,0ffh	; 7090
; 26, _ _: LT 34,255; SAME @130,38; SET 34; NOTDONE
	defb 00fh,022h,0ffh,0cch,082h,026h,02fh,022h,067h,0ffh	; 7097
; 26, _ _: SAME @130,38; COPYFF 2,34
	defb 0cch,082h,026h,07dh,002h,022h,0ffh	; 70a1
; 26, _ _: PLUS 2,1; PLUS 130,5; LT 130,205; SKIP 253
	defb 031h,002h,001h,031h,082h,005h,00fh,082h,0cdh,074h,0fdh,0ffh	; 70a8
; 26, _ _: LT 34,33; EQ 34,29; SYNONYM 255,24
	defb 00fh,022h,021h,00dh,022h,01dh,024h,0ffh,018h,0ffh	; 70b4

; ----- proceso 26: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_26:
; _ _
	defb 0ffh,0ffh,090h,070h	; 70be
; _ _
	defb 0ffh,0ffh,097h,070h	; 70c2
; _ _
	defb 0ffh,0ffh,0a1h,070h	; 70c6
; _ _
	defb 0ffh,0ffh,0a8h,070h	; 70ca
; _ _
	defb 0ffh,0ffh,0b4h,070h	; 70ce
; fin del proceso 26
	defb 000h,000h	; 70d2
; 27, _ _: NOTDONE
	defb 067h,0ffh	; 70d4

; ----- proceso 27: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_27:
; _ _
	defb 0ffh,0ffh,0d4h,070h	; 70d6
; fin del proceso 27
	defb 000h,000h	; 70da
; 28, _ _: AT 26; CREATE 35; SET 99
	defb 000h,01ah,02ch,023h,02fh,063h,0ffh	; 70dc
; 28, _ _: AT 29; ZERO 70; LET 70,5
	defb 000h,01dh,00bh,046h,033h,046h,005h,0ffh	; 70e3
; 28, _ _: NOTCARR 21; DESTROY 21
	defb 009h,015h,02bh,015h,0ffh	; 70eb
; 28, _ _: NOTCARR 22; DESTROY 22
	defb 009h,016h,02bh,016h,0ffh	; 70f0
; 28, _ _: NOTDONE
	defb 067h,0ffh	; 70f5

; ----- proceso 28: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_28:
; _ _
	defb 0ffh,0ffh,0dch,070h	; 70f7
; _ _
	defb 0ffh,0ffh,0e3h,070h	; 70fb
; _ _
	defb 0ffh,0ffh,0ebh,070h	; 70ff
; _ _
	defb 0ffh,0ffh,0f0h,070h	; 7103
; _ _
	defb 0ffh,0ffh,0f5h,070h	; 7107
; fin del proceso 28
	defb 000h,000h	; 710b
; 29, _ _: CLEAR 80; PROCESS 49; LT 51,255; CARRIED @51; HASAT 5; DONE
	defb 030h,050h,04bh,031h,00fh,033h,0ffh,088h,033h,03ah,005h,016h,0ffh	; 710d
; 29, _ _: CARRIED @80; SETCO @80; HASAT 5; DONE
	defb 088h,050h,0b8h,050h,03ah,005h,016h,0ffh	; 711a
; 29, _ _: PLUS 80,1; LT 80,50; SKIP 254
	defb 031h,050h,001h,00fh,050h,032h,074h,0feh,0ffh	; 7122
; 29, _ _: NOTDONE
	defb 067h,0ffh	; 712b

; ----- proceso 29: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_29:
; _ _
	defb 0ffh,0ffh,00dh,071h	; 712d
; _ _
	defb 0ffh,0ffh,01ah,071h	; 7131
; _ _
	defb 0ffh,0ffh,022h,071h	; 7135
; _ _
	defb 0ffh,0ffh,02bh,071h	; 7139
; fin del proceso 29
	defb 000h,000h	; 713d
; 30, _ _: SYSMESS 192; COPYFF 34,2; LET 3,179; PLUS 2,159; PROCESS 25; SYSMESS 176
	defb 036h,0c0h,07dh,022h,002h,033h,003h,0b3h,031h,002h,09fh,04bh,019h,036h,0b0h,0ffh	; 713f

; ----- proceso 30: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_30:
; _ _
	defb 0ffh,0ffh,03fh,071h	; 714f
; fin del proceso 30
	defb 000h,000h	; 7153
; 31, _ _: HASAT 2; PROCESS 32; DONE
	defb 03ah,002h,04bh,020h,016h,0ffh	; 7155
; 31, _ _: HASNAT 1; SET 210; NOTDONE
	defb 03bh,001h,02fh,0d2h,067h,0ffh	; 715b
; 31, _ _: CLEAR 2; COPYFF 51,3
	defb 030h,002h,07dh,033h,003h,0ffh	; 7161
; 31, _ _: SETCO @2; HASAT 2; PROCESS 32; NOTZERO @212; NOTZERO @213; SAME @214,3; WHATO; DONE
	defb 0b8h,002h,03ah,002h,04bh,020h,08ch,0d4h,08ch,0d5h,0cch,0d6h,003h,064h,016h,0ffh	; 7167
; 31, _ _: PLUS 2,1; LT 2,8; SKIP 254
	defb 031h,002h,001h,00fh,002h,008h,074h,0feh,0ffh	; 7177
; 31, _ _: NOTDONE
	defb 067h,0ffh	; 7180

; ----- proceso 31: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_31:
; _ _
	defb 0ffh,0ffh,055h,071h	; 7182
; _ _
	defb 0ffh,0ffh,05bh,071h	; 7186
; _ _
	defb 0ffh,0ffh,061h,071h	; 718a
; _ _
	defb 0ffh,0ffh,067h,071h	; 718e
; _ _
	defb 0ffh,0ffh,077h,071h	; 7192
; _ _
	defb 0ffh,0ffh,080h,071h	; 7196
; fin del proceso 31
	defb 000h,000h	; 719a
; 32, _ _: HASNAT 2; NOTDONE
	defb 03bh,002h,067h,0ffh	; 719c
; 32, _ _: COPYFF 51,210; COPYFF 54,211; COPYFF 51,212; PLUS 212,218; COPYFF 51,214; PLUS 214,226; COPYFF 51,213; PLUS 213,222; COPYFF 51,215; PLUS
; 215,230
	defb 07dh,033h,0d2h,07dh,036h,0d3h,07dh,033h,0d4h,031h,0d4h,0dah,07dh,033h,0d6h,031h	; 71a0
	defb 0d6h,0e2h,07dh,033h,0d5h,031h,0d5h,0deh,07dh,033h,0d7h,031h,0d7h,0e6h,0ffh	; 71b0

; ----- proceso 32: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_32:
; _ _
	defb 0ffh,0ffh,09ch,071h	; 71bf
; _ _
	defb 0ffh,0ffh,0a0h,071h	; 71c3
; fin del proceso 32
	defb 000h,000h	; 71c7
; 33, _ _: COPYFF 210,216; COPYFF 211,217; COPYFF 212,218; COPYFF 214,220; COPYFF 213,219; COPYFF 215,221
	defb 07dh,0d2h,0d8h,07dh,0d3h,0d9h,07dh,0d4h,0dah,07dh,0d6h,0dch,07dh,0d5h,0dbh,07dh	; 71c9
	defb 0d7h,0ddh,0ffh	; 71d9

; ----- proceso 33: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_33:
; _ _
	defb 0ffh,0ffh,0c9h,071h	; 71dc
; fin del proceso 33
	defb 000h,000h	; 71e0
; 34, _ _: SETCO @210; NOTSAME 210,216; SKIP 3
	defb 0b8h,0d2h,050h,0d2h,0d8h,074h,003h,0ffh	; 71e2
; 34, _ _: SYSMESS 150; HASAT 6; SYSMESS 151; SKIP 1
	defb 036h,096h,03ah,006h,036h,097h,074h,001h,0ffh	; 71ea
; 34, _ _: SYSMESS 152
	defb 036h,098h,0ffh	; 71f3
; 34, _ _: SYSMESS 153; PROCESS 40; SYSMESS 51; DONE
	defb 036h,099h,04bh,028h,036h,033h,016h,0ffh	; 71f6
; 34, _ _: EQ 210,6; ZERO 76; MES 69; MESSAGE 9; DONE
	defb 00dh,0d2h,006h,00bh,04ch,04dh,045h,026h,009h,016h,0ffh	; 71fe
; 34, _ _: ZERO @212; PROCESS 38; DONE
	defb 08bh,0d4h,04bh,026h,016h,0ffh	; 7209
; 34, _ _: ZERO @213; SYSMESS 149; PROCESS 40; SYSMESS 51; DONE
	defb 08bh,0d5h,036h,095h,04bh,028h,036h,033h,016h,0ffh	; 720f
; 34, _ _: EQ 216,255; CLEAR @213; SYSMESS 148; SYSMESS 155; NEWLINE; EQ 51,6; MESSAGE 8; SET 87; GOTO 28; RESTART
	defb 00dh,0d8h,0ffh,0b0h,0d5h,036h,094h,036h,09bh,034h,00dh,033h,006h,026h,008h,02fh	; 7219
	defb 057h,025h,01ch,075h,0ffh	; 7229
; 34, _ _: EQ 216,255; DONE
	defb 00dh,0d8h,0ffh,016h,0ffh	; 722e
; 34, _ _: SETCO @216; ZERO @218; PROCESS 38; DONE
	defb 0b8h,0d8h,08bh,0dah,04bh,026h,016h,0ffh	; 7233
; 34, _ _: NOTZERO @219; COPYFF @220,2; SYSMESS 145; SETCO @2; SYSMESS 101; DONE
	defb 08ch,0dbh,0fdh,0dch,002h,036h,091h,0b8h,002h,036h,065h,016h,0ffh	; 723b
; 34, _ _: COPYFF @221,2; SAME @219,2; SYSMESS 146; PROCESS 40; SYSMESS 51; DONE
	defb 0fdh,0ddh,002h,0cch,0dbh,002h,036h,092h,04bh,028h,036h,033h,016h,0ffh	; 7248
; 34, _ _: EQ 210,6; CLEAR 76
	defb 00dh,0d2h,006h,030h,04ch,0ffh	; 7256
; 34, _ _: COPYFF @214,2; COPYBF @220,2; COPYFF @213,3; COPYFF @221,80; SUB @219,80; SMALLER 80,3; COPYBF @219,80; SUB 80,3; COPYBF @213,3; COPYFF
; 216,51; SYSMESS 147; COPYFF 210,51; SYSMESS 101; DONE
	defb 0fdh,0d6h,002h,0feh,0dch,002h,0fdh,0d5h,003h,0fdh,0ddh,050h,0c8h,0dbh,050h,071h	; 725c
	defb 050h,003h,0feh,0dbh,050h,048h,050h,003h,0feh,0d5h,003h,07dh,0d8h,033h,036h,093h	; 726c
	defb 07dh,0d2h,033h,036h,065h,016h,0ffh	; 727c
; 34, _ _: COPYBF @219,3; CLEAR @213; COPYFF 210,51; SYSMESS 148; COPYFF 216,51; SYSMESS 101
	defb 0feh,0dbh,003h,0b0h,0d5h,07dh,0d2h,033h,036h,094h,07dh,0d8h,033h,036h,065h,0ffh	; 7283

; ----- proceso 34: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_34:
; _ _
	defb 0ffh,0ffh,0e2h,071h	; 7293
; _ _
	defb 0ffh,0ffh,0eah,071h	; 7297
; _ _
	defb 0ffh,0ffh,0f3h,071h	; 729b
; _ _
	defb 0ffh,0ffh,0f6h,071h	; 729f
; _ _
	defb 0ffh,0ffh,0feh,071h	; 72a3
; _ _
	defb 0ffh,0ffh,009h,072h	; 72a7
; _ _
	defb 0ffh,0ffh,00fh,072h	; 72ab
; _ _
	defb 0ffh,0ffh,019h,072h	; 72af
; _ _
	defb 0ffh,0ffh,02eh,072h	; 72b3
; _ _
	defb 0ffh,0ffh,033h,072h	; 72b7
; _ _
	defb 0ffh,0ffh,03bh,072h	; 72bb
; _ _
	defb 0ffh,0ffh,048h,072h	; 72bf
; _ _
	defb 0ffh,0ffh,056h,072h	; 72c3
; _ _
	defb 0ffh,0ffh,05ch,072h	; 72c7
; _ _
	defb 0ffh,0ffh,083h,072h	; 72cb
; fin del proceso 34
	defb 000h,000h	; 72cf
; 35, _ _: PLUS 2,137; HASAT 6; PLUS 2,1
	defb 031h,002h,089h,03ah,006h,031h,002h,001h,0ffh	; 72d1
; 35, _ _: HASAT 7; PLUS 2,2
	defb 03ah,007h,031h,002h,002h,0ffh	; 72da
; 35, _ _: SYSMESS @2; SPACE
	defb 0b6h,002h,039h,0ffh	; 72e0

; ----- proceso 35: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_35:
; _ _
	defb 0ffh,0ffh,0d1h,072h	; 72e4
; _ _
	defb 0ffh,0ffh,0dah,072h	; 72e8
; _ _
	defb 0ffh,0ffh,0e0h,072h	; 72ec
; fin del proceso 35
	defb 000h,000h	; 72f0
; 36, _ _: PROCESS 37
	defb 04bh,025h,0ffh	; 72f2
; 36, _ CARTA: LET 2,73
	defb 033h,002h,049h,0ffh	; 72f5
; 36, _ JAULA: LET 2,97
	defb 033h,002h,061h,0ffh	; 72f9
; 36, _ DEPOS: LET 2,222
	defb 033h,002h,0deh,0ffh	; 72fd
; 36, _ BOTEL: LET 2,223
	defb 033h,002h,0dfh,0ffh	; 7301
; 36, _ BARRI: LET 2,67
	defb 033h,002h,043h,0ffh	; 7305
; 36, _ _: NOTEQ 51,44; ABSENT @51; SYSMESS 26; DONE
	defb 04fh,033h,02ch,085h,033h,036h,01ah,016h,0ffh	; 7309
; 36, _ _: ZERO 2; NOTDONE
	defb 00bh,002h,067h,0ffh	; 7312
; 36, _ _: HASAT 11; NOTCARR @51; SYSMESS 28; DONE
	defb 03ah,00bh,089h,033h,036h,01ch,016h,0ffh	; 7316
; 36, ABRE _: NOTZERO @2; SYSMESS 119; PROCESS 40; SYSMESS 51; DONE
	defb 08ch,002h,036h,077h,04bh,028h,036h,033h,016h,0ffh	; 731e
; 36, CERRA _: ZERO @2; SYSMESS 73; PROCESS 40; SYSMESS 51; DONE
	defb 08bh,002h,036h,049h,04bh,028h,036h,033h,016h,0ffh	; 7328
; 36, _ PORTI: EQ 2,95; NOTCARR 20; SYSMESS 126; DONE
	defb 00dh,002h,05fh,009h,014h,036h,07eh,016h,0ffh	; 7332
; 36, _ PORTI: NOTEQ 2,95; SYSMESS 126; DONE
	defb 04fh,002h,05fh,036h,07eh,016h,0ffh	; 733b
; 36, ABRE BARRI: CARRIED 38; SET @2; SETCO 38; MES 79; SETCO 3; SYSMESS 101; DONE
	defb 008h,026h,0afh,002h,038h,026h,04dh,04fh,038h,003h,036h,065h,016h,0ffh	; 7342
; 36, ABRE BARRI: MESSAGE 80; DONE
	defb 026h,050h,016h,0ffh	; 7350
; 36, ABRE _: SET @2; SYSMESS 93
	defb 0afh,002h,036h,05dh,0ffh	; 7354
; 36, ABRE BOTEL: CREATE 23; SYSMESS 97; NEWLINE; DONE
	defb 02ch,017h,036h,061h,034h,016h,0ffh	; 7359
; 36, ABRE CARTA: SYSMESS 94
	defb 036h,05eh,0ffh	; 7360
; 36, ABRE _: NEWLINE; DONE
	defb 034h,016h,0ffh	; 7363
; 36, CERRA CARTA: SYSMESS 96; DONE
	defb 036h,060h,016h,0ffh	; 7366
; 36, CERRA BARRI: SYSMESS 96; DONE
	defb 036h,060h,016h,0ffh	; 736a
; 36, CERRA BOTEL: NOTCARR 23; SYSMESS 106; DONE
	defb 009h,017h,036h,06ah,016h,0ffh	; 736e
; 36, CERRA _: CLEAR @2; SYSMESS 95
	defb 0b0h,002h,036h,05fh,0ffh	; 7374
; 36, CERRA BOTEL: DESTROY 23
	defb 02bh,017h,0ffh	; 7379

; ----- proceso 36: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_36:
; _ _
	defb 0ffh,0ffh,0f2h,072h	; 737c
; _ CARTA
	defb 0ffh,033h,0f5h,072h	; 7380
; _ JAULA
	defb 0ffh,058h,0f9h,072h	; 7384
; _ DEPOS
	defb 0ffh,032h,0fdh,072h	; 7388
; _ BOTEL
	defb 0ffh,034h,001h,073h	; 738c
; _ BARRI
	defb 0ffh,056h,005h,073h	; 7390
; _ _
	defb 0ffh,0ffh,009h,073h	; 7394
; _ _
	defb 0ffh,0ffh,012h,073h	; 7398
; _ _
	defb 0ffh,0ffh,016h,073h	; 739c
; ABRE _
	defb 05ah,0ffh,01eh,073h	; 73a0
; CERRA _
	defb 05bh,0ffh,028h,073h	; 73a4
; _ PORTI
	defb 0ffh,067h,032h,073h	; 73a8
; _ PORTI
	defb 0ffh,067h,03bh,073h	; 73ac
; ABRE BARRI
	defb 05ah,056h,042h,073h	; 73b0
; ABRE BARRI
	defb 05ah,056h,050h,073h	; 73b4
; ABRE _
	defb 05ah,0ffh,054h,073h	; 73b8
; ABRE BOTEL
	defb 05ah,034h,059h,073h	; 73bc
; ABRE CARTA
	defb 05ah,033h,060h,073h	; 73c0
; ABRE _
	defb 05ah,0ffh,063h,073h	; 73c4
; CERRA CARTA
	defb 05bh,033h,066h,073h	; 73c8
; CERRA BARRI
	defb 05bh,056h,06ah,073h	; 73cc
; CERRA BOTEL
	defb 05bh,034h,06eh,073h	; 73d0
; CERRA _
	defb 05bh,0ffh,074h,073h	; 73d4
; CERRA BOTEL
	defb 05bh,034h,079h,073h	; 73d8
; fin del proceso 36
	defb 000h,000h	; 73dc
; 37, _ _: CLEAR 2
	defb 030h,002h,0ffh	; 73de
; 37, _ _: ATGT 8; ATLT 11; LET 2,95; DONE
	defb 002h,008h,003h,00bh,033h,002h,05fh,016h,0ffh	; 73e1
; 37, _ _: ATGT 11; ATLT 14; LET 2,209
	defb 002h,00bh,003h,00eh,033h,002h,0d1h,0ffh	; 73ea
; 37, _ _: ATGT 19; ATLT 22; LET 2,96
	defb 002h,013h,003h,016h,033h,002h,060h,0ffh	; 73f2
; 37, _ _: ATGT 4; ATLT 12; NOTAT 6; NOTAT 7; LET 2,96
	defb 002h,004h,003h,00ch,001h,006h,001h,007h,033h,002h,060h,0ffh	; 73fa

; ----- proceso 37: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_37:
; _ _
	defb 0ffh,0ffh,0deh,073h	; 7406
; _ _
	defb 0ffh,0ffh,0e1h,073h	; 740a
; _ _
	defb 0ffh,0ffh,0eah,073h	; 740e
; _ _
	defb 0ffh,0ffh,0f2h,073h	; 7412
; _ _
	defb 0ffh,0ffh,0fah,073h	; 7416
; fin del proceso 37
	defb 000h,000h	; 741a
; 38, _ _: SYSMESS 104; PROCESS 40; SYSMESS 51
	defb 036h,068h,04bh,028h,036h,033h,0ffh	; 741c

; ----- proceso 38: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_38:
; _ _
	defb 0ffh,0ffh,01ch,074h	; 7423
; fin del proceso 38
	defb 000h,000h	; 7427
; 39, _ _: SYSMESS 119; PROCESS 40; SYSMESS 51
	defb 036h,077h,04bh,028h,036h,033h,0ffh	; 7429

; ----- proceso 39: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_39:
; _ _
	defb 0ffh,0ffh,029h,074h	; 7430
; fin del proceso 39
	defb 000h,000h	; 7434
; 40, _ _: HASAT 6; SYSMESS 103; DONE
	defb 03ah,006h,036h,067h,016h,0ffh	; 7436
; 40, _ _: SYSMESS 102
	defb 036h,066h,0ffh	; 743c

; ----- proceso 40: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_40:
; _ _
	defb 0ffh,0ffh,036h,074h	; 743f
; _ _
	defb 0ffh,0ffh,03ch,074h	; 7443
; fin del proceso 40
	defb 000h,000h	; 7447
; 41, _ _: HASAT 7; SYSMESS 90
	defb 03ah,007h,036h,05ah,0ffh	; 7449

; ----- proceso 41: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_41:
; _ _
	defb 0ffh,0ffh,049h,074h	; 744e
; fin del proceso 41
	defb 000h,000h	; 7452
; 42, _ _: DISPLAY 0
	defb 01ch,000h,0ffh	; 7454

; ----- proceso 42: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_42:
; _ _
	defb 0ffh,0ffh,054h,074h	; 7457
; fin del proceso 42
	defb 000h,000h	; 745b
; 43, _ _: DISPLAY @28
	defb 09ch,01ch,0ffh	; 745d

; ----- proceso 43: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_43:
; _ _
	defb 0ffh,0ffh,05dh,074h	; 7460
; fin del proceso 43
	defb 000h,000h	; 7464
; 44, _ _: ZERO 85; PROCESS 45; WINDOW 1; CLS; WINAT 15,0; WINSIZE 10,127
	defb 00bh,055h,04bh,02dh,04eh,001h,01dh,052h,00fh,000h,06bh,00ah,07fh,0ffh	; 7466

; ----- proceso 44: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_44:
; _ _
	defb 0ffh,0ffh,066h,074h	; 7474
; fin del proceso 44
	defb 000h,000h	; 7478
; 45, _ _: NOTZERO 87; ANYKEY; CLEAR 87
	defb 00ch,057h,018h,030h,057h,0ffh	; 747a

; ----- proceso 45: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_45:
; _ _
	defb 0ffh,0ffh,07ah,074h	; 7480
; fin del proceso 45
	defb 000h,000h	; 7484
; 46, _ _: LOAD 0
	defb 01ah,000h,0ffh	; 7486

; ----- proceso 46: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_46:
; _ _
	defb 0ffh,0ffh,086h,074h	; 7489
; fin del proceso 46
	defb 000h,000h	; 748d
; 47, _ _: WINDOW 2; CLS; WINDOW 3; CLS; WINDOW 1; WINAT 2,0; WINSIZE 23,127; CLS; CLEAR 85
	defb 04eh,002h,01dh,04eh,003h,01dh,04eh,001h,052h,002h,000h,06bh,017h,07fh,01dh,030h	; 748f
	defb 055h,0ffh	; 749f

; ----- proceso 47: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_47:
; _ _
	defb 0ffh,0ffh,08fh,074h	; 74a1
; fin del proceso 47
	defb 000h,000h	; 74a5
; 48, _ _: PROCESS 49; COPYFF 51,25; COPYFF 54,27; COPYFF 56,26; COPYFF 58,39; COPYFF 59,40; WHATO; NOTDONE
	defb 04bh,031h,07dh,033h,019h,07dh,036h,01bh,07dh,038h,01ah,07dh,03ah,027h,07dh,03bh	; 74a7
	defb 028h,064h,067h,0ffh	; 74b7

; ----- proceso 48: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_48:
; _ _
	defb 0ffh,0ffh,0a7h,074h	; 74bb
; fin del proceso 48
	defb 000h,000h	; 74bf
; 49, _ _: COPYFF 34,2; COPYFF 35,3; COPYFF 44,34; COPYFF 45,35; WHATO; COPYFF 2,34; COPYFF 3,35
	defb 07dh,022h,002h,07dh,023h,003h,07dh,02ch,022h,07dh,02dh,023h,064h,07dh,002h,022h	; 74c1
	defb 07dh,003h,023h,0ffh	; 74d1

; ----- proceso 49: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_49:
; _ _
	defb 0ffh,0ffh,0c1h,074h	; 74d5
; fin del proceso 49
	defb 000h,000h	; 74d9
; 50, _ _: CARRIED 21; DONE
	defb 008h,015h,016h,0ffh	; 74db
; 50, _ _: NOTCARR 22; NOTDONE
	defb 009h,016h,067h,0ffh	; 74df

; ----- proceso 50: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_50:
; _ _
	defb 0ffh,0ffh,0dbh,074h	; 74e3
; _ _
	defb 0ffh,0ffh,0dfh,074h	; 74e7
; fin del proceso 50
	defb 000h,000h	; 74eb
; 51, _ _: ZERO 79; DESTROY 22; DESTROY 21; DONE
	defb 00bh,04fh,02bh,016h,02bh,015h,016h,0ffh	; 74ed
; 51, _ _: EQ 79,1; SETCO 21; SWAP 21,22; CARRIED 22
	defb 00dh,04fh,001h,038h,015h,02dh,015h,016h,008h,016h,0ffh	; 74f5

; ----- proceso 51: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_51:
; _ _
	defb 0ffh,0ffh,0edh,074h	; 7500
; _ _
	defb 0ffh,0ffh,0f5h,074h	; 7504
; fin del proceso 51
	defb 000h,000h	; 7508
; 52, _ _: PROCESS 30; PARSE 1; SYSMESS 127; DONE
	defb 04bh,01eh,049h,001h,036h,07fh,016h,0ffh	; 750a
; 52, _ _: EQ 156,6; SYSMESS 108; DONE
	defb 00dh,09ch,006h,036h,06ch,016h,0ffh	; 7512
; 52, _ _: EQ 156,3; PROCESS 54; DONE
	defb 00dh,09ch,003h,04bh,036h,016h,0ffh	; 7519
; 52, _ _: EQ 156,2; PROCESS 53; ISDONE; DONE
	defb 00dh,09ch,002h,04bh,035h,072h,016h,0ffh	; 7520
; 52, AYUDA _: EQ 156,5; SYNONYM 95,255
	defb 00dh,09ch,005h,024h,05fh,0ffh,0ffh	; 7528
; 52, ACOMP _: EQ 156,5; SET 137; ZERO 66; SYSMESS 114; MES 24; SYSMESS 69; DONE
	defb 00dh,09ch,005h,02fh,089h,00bh,042h,036h,072h,04dh,018h,036h,045h,016h,0ffh	; 752f
; 52, ACOMP _: EQ 156,5; LET 156,10; CLEAR 158; PLUS 253,7; SYSMESS 114; SYSMESS 112; SYSMESS 69; DONE
	defb 00dh,09ch,005h,033h,09ch,00ah,030h,09eh,031h,0fdh,007h,036h,072h,036h,070h,036h	; 753e
	defb 045h,016h,0ffh	; 754e
; 52, _ _: PROCESS 9
	defb 04bh,009h,0ffh	; 7551

; ----- proceso 52: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_52:
; _ _
	defb 0ffh,0ffh,00ah,075h	; 7554
; _ _
	defb 0ffh,0ffh,012h,075h	; 7558
; _ _
	defb 0ffh,0ffh,019h,075h	; 755c
; _ _
	defb 0ffh,0ffh,020h,075h	; 7560
; AYUDA _
	defb 029h,0ffh,028h,075h	; 7564
; ACOMP _
	defb 05fh,0ffh,02fh,075h	; 7568
; ACOMP _
	defb 05fh,0ffh,03eh,075h	; 756c
; _ _
	defb 0ffh,0ffh,051h,075h	; 7570
; fin del proceso 52
	defb 000h,000h	; 7574
; 53, TENGO NO: SYNONYM 6,255
	defb 024h,006h,0ffh,0ffh	; 7576
; 53, NO _: LET 156,1; SYSMESS 114; MES 22; SYSMESS 69; DONE
	defb 033h,09ch,001h,036h,072h,04dh,016h,036h,045h,016h,0ffh	; 757a
; 53, VALE _: SYNONYM 95,255
	defb 024h,05fh,0ffh,0ffh	; 7585
; 53, ACOMP _: MES 25; PROCESS 70; ISDONE; DONE
	defb 04dh,019h,04bh,046h,072h,016h,0ffh	; 7589
; 53, ACOMP _: MESSAGE 32; LET 155,8; LET 156,3; LET 157,5; COPYFF 38,69; GOTO 8; PROCESS 28; SET 87; RESTART
	defb 026h,020h,033h,09bh,008h,033h,09ch,003h,033h,09dh,005h,07dh,026h,045h,025h,008h	; 7590
	defb 04bh,01ch,02fh,057h,075h,0ffh	; 75a0
; 53, _ _: NOTDONE
	defb 067h,0ffh	; 75a6

; ----- proceso 53: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_53:
; TENGO NO
	defb 049h,006h,076h,075h	; 75a8
; NO _
	defb 006h,0ffh,07ah,075h	; 75ac
; VALE _
	defb 013h,0ffh,085h,075h	; 75b0
; ACOMP _
	defb 05fh,0ffh,089h,075h	; 75b4
; ACOMP _
	defb 05fh,0ffh,090h,075h	; 75b8
; _ _
	defb 0ffh,0ffh,0a6h,075h	; 75bc
; fin del proceso 53
	defb 000h,000h	; 75c0
; 54, ACOMP _: SYNONYM 19,255
	defb 024h,013h,0ffh,0ffh	; 75c2
; 54, VALE _: PROCESS 50; ISDONE; GT 79,29; NEWLINE; MESSAGE 26; PAUSE 150; MESSAGE 101; MINUS 79,30; PROCESS 51; PAUSE 100; MESSAGE 27; LET 155,11; LET
; 156,4; LET 166,1; DONE
	defb 04bh,032h,072h,00eh,04fh,01dh,034h,026h,01ah,023h,096h,026h,065h,032h,04fh,01eh	; 75c6
	defb 04bh,033h,023h,064h,026h,01bh,033h,09bh,00bh,033h,09ch,004h,033h,0a6h,001h,016h	; 75d6
	defb 0ffh	; 75e6
; 54, VALE _: MES 28; SYSMESS 51; SYSMESS 114; MES 22; SYSMESS 69; MESSAGE 27; LET 155,11; LET 156,6; LET 157,8; DONE
	defb 04dh,01ch,036h,033h,036h,072h,04dh,016h,036h,045h,026h,01bh,033h,09bh,00bh,033h	; 75e7
	defb 09ch,006h,033h,09dh,008h,016h,0ffh	; 75f7
; 54, NO _: LET 156,5; LET 157,4; SYSMESS 114; MES 23; SPACE; MES 82; SYSMESS 69; DONE
	defb 033h,09ch,005h,033h,09dh,004h,036h,072h,04dh,017h,039h,04dh,052h,036h,045h,016h	; 75fe
	defb 0ffh	; 760e
; 54, _ _: SYSMESS 114; MES 70; SYSMESS 69
	defb 036h,072h,04dh,046h,036h,045h,0ffh	; 760f

; ----- proceso 54: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_54:
; ACOMP _
	defb 05fh,0ffh,0c2h,075h	; 7616
; VALE _
	defb 013h,0ffh,0c6h,075h	; 761a
; VALE _
	defb 013h,0ffh,0e7h,075h	; 761e
; NO _
	defb 006h,0ffh,0feh,075h	; 7622
; _ _
	defb 0ffh,0ffh,00fh,076h	; 7626
; fin del proceso 54
	defb 000h,000h	; 762a
; 55, _ _: SAME 38,155; CLEAR 2; PROCESS 10; SYSMESS 129; NEWLINE
	defb 04ch,026h,09bh,030h,002h,04bh,00ah,036h,081h,034h,0ffh	; 762c

; ----- proceso 55: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_55:
; _ _
	defb 0ffh,0ffh,02ch,076h	; 7637
; fin del proceso 55
	defb 000h,000h	; 763b
; 56, DECIR _: PROCESS 30; PARSE 1; SYSMESS 127; DONE
	defb 04bh,01eh,049h,001h,036h,07fh,016h,0ffh	; 763d
; 56, _ _: NOTZERO 77; SYSMESS 114; MES 39; SYSMESS 69; DONE
	defb 00ch,04dh,036h,072h,04dh,027h,036h,045h,016h,0ffh	; 7645
; 56, DAME _: SYNONYM 64,255
	defb 024h,040h,0ffh,0ffh	; 764f
; 56, DECIR _: SYNONYM 64,255
	defb 024h,040h,0ffh,0ffh	; 7653
; 56, _ _: PROCESS 27
	defb 04bh,01bh,0ffh	; 7657
; 56, PON _: CARRIED 7; NOTZERO 229; SYSMESS 114; MES 13; SKIP 7
	defb 008h,007h,00ch,0e5h,036h,072h,04dh,00dh,074h,007h,0ffh	; 765a
; 56, PON _: CLEAR 233; PROCESS 27
	defb 030h,0e9h,04bh,01bh,0ffh	; 7665
; 56, PON WHISK: LET 233,48; LET 88,5
	defb 033h,0e9h,030h,033h,058h,005h,0ffh	; 766a
; 56, PON RON: LET 233,46; LET 88,4
	defb 033h,0e9h,02eh,033h,058h,004h,0ffh	; 7671
; 56, PON TEQUI: LET 233,47; LET 88,3
	defb 033h,0e9h,02fh,033h,058h,003h,0ffh	; 7678
; 56, PON AGUA: LET 233,45; LET 88,2
	defb 033h,0e9h,02dh,033h,058h,002h,0ffh	; 767f
; 56, PON _: NOTZERO 233; CARRIED 7; MES 68; DESTROY 7
	defb 00ch,0e9h,008h,007h,04dh,044h,02bh,007h,0ffh	; 7686
; 56, PON _: NOTZERO 233; CREATE 7; LET 229,4; SYSMESS 114; MES 16; SYSMESS 69; ADD 88,82; GET 7; DONE
	defb 00ch,0e9h,02ch,007h,033h,0e5h,004h,036h,072h,04dh,010h,036h,045h,047h,058h,052h	; 768f
	defb 028h,007h,016h,0ffh	; 769f
; 56, CUANT _: ZERO 82; SYSMESS 114; MES 61
	defb 00bh,052h,036h,072h,04dh,03dh,0ffh	; 76a3
; 56, CUANT _: NOTZERO 82; SYSMESS 114; MES 17; PRINT 82; MES 53
	defb 00ch,052h,036h,072h,04dh,011h,035h,052h,04dh,035h,0ffh	; 76aa
; 56, DAME NO: SYNONYM 65,255
	defb 024h,041h,0ffh,0ffh	; 76b5
; 56, NO _: NOTZERO 153; SYNONYM 65,255
	defb 00ch,099h,024h,041h,0ffh,0ffh	; 76b9
; 56, NADA _: NOTZERO 153; SYSMESS 114; MES 134; LET 152,5
	defb 00ch,099h,036h,072h,04dh,086h,033h,098h,005h,0ffh	; 76bf
; 56, HAY _: SYSMESS 114; MESSAGE 18; DONE
	defb 036h,072h,026h,012h,016h,0ffh	; 76c9
; 56, COMPR NO: SKIP 3
	defb 074h,003h,0ffh	; 76cf
; 56, COMPR _: NOTZERO 82; PROCESS 50; ISDONE; COPYFF 82,2; MINUS 2,1; BIGGER 79,2; SUB 82,79; PROCESS 51; MES 14; MES 30; SYSMESS 69; CLEAR 82; DONE
	defb 00ch,052h,04bh,032h,072h,07dh,052h,002h,032h,002h,001h,070h,04fh,002h,048h,052h	; 76d2
	defb 04fh,04bh,033h,04dh,00eh,04dh,01eh,036h,045h,030h,052h,016h,0ffh	; 76e2
; 56, COMPR _: NOTZERO 82; MES 28; SYSMESS 4
	defb 00ch,052h,04dh,01ch,036h,004h,0ffh	; 76ef
; 56, TENGO NO: SYNONYM 74,255; LET 152,5
	defb 024h,04ah,0ffh,033h,098h,005h,0ffh	; 76f6
; 56, COMPR _: NOTZERO 82; MES 14; MES 29; SYSMESS 69; MESSAGE 50; GOTO 28; SET 87; RESTART
	defb 00ch,052h,04dh,00eh,04dh,01dh,036h,045h,026h,032h,025h,01ch,02fh,057h,075h,0ffh	; 76fd
; 56, COMPR _: MES 14; MES 61
	defb 04dh,00eh,04dh,03dh,0ffh	; 770d
; 56, ADIOS _: SYSMESS 114; SYSMESS 14; SYSMESS 69; DONE
	defb 036h,072h,036h,00eh,036h,045h,016h,0ffh	; 7712
; 56, GRACI _: SYSMESS 114; SYSMESS 135; SYSMESS 69; DONE
	defb 036h,072h,036h,087h,036h,045h,016h,0ffh	; 771a
; 56, _ _: ISNDONE; SYSMESS 114; MES 15; SET 153
	defb 073h,036h,072h,04dh,00fh,02fh,099h,0ffh	; 7722
; 56, _ _: SYSMESS 69; DONE
	defb 036h,045h,016h,0ffh	; 772a

; ----- proceso 56: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_56:
; DECIR _
	defb 059h,0ffh,03dh,076h	; 772e
; _ _
	defb 0ffh,0ffh,045h,076h	; 7732
; DAME _
	defb 02bh,0ffh,04fh,076h	; 7736
; DECIR _
	defb 059h,0ffh,053h,076h	; 773a
; _ _
	defb 0ffh,0ffh,057h,076h	; 773e
; PON _
	defb 040h,0ffh,05ah,076h	; 7742
; PON _
	defb 040h,0ffh,065h,076h	; 7746
; PON WHISK
	defb 040h,03eh,06ah,076h	; 774a
; PON RON
	defb 040h,03ch,071h,076h	; 774e
; PON TEQUI
	defb 040h,03dh,078h,076h	; 7752
; PON AGUA
	defb 040h,03fh,07fh,076h	; 7756
; PON _
	defb 040h,0ffh,086h,076h	; 775a
; PON _
	defb 040h,0ffh,08fh,076h	; 775e
; CUANT _
	defb 033h,0ffh,0a3h,076h	; 7762
; CUANT _
	defb 033h,0ffh,0aah,076h	; 7766
; DAME NO
	defb 02bh,006h,0b5h,076h	; 776a
; NO _
	defb 006h,0ffh,0b9h,076h	; 776e
; NADA _
	defb 041h,0ffh,0bfh,076h	; 7772
; HAY _
	defb 048h,0ffh,0c9h,076h	; 7776
; COMPR NO
	defb 04ah,006h,0cfh,076h	; 777a
; COMPR _
	defb 04ah,0ffh,0d2h,076h	; 777e
; COMPR _
	defb 04ah,0ffh,0efh,076h	; 7782
; TENGO NO
	defb 049h,006h,0f6h,076h	; 7786
; COMPR _
	defb 04ah,0ffh,0fdh,076h	; 778a
; COMPR _
	defb 04ah,0ffh,00dh,077h	; 778e
; ADIOS _
	defb 045h,0ffh,012h,077h	; 7792
; GRACI _
	defb 044h,0ffh,01ah,077h	; 7796
; _ _
	defb 0ffh,0ffh,022h,077h	; 779a
; _ _
	defb 0ffh,0ffh,02ah,077h	; 779e
; fin del proceso 56
	defb 000h,000h	; 77a2
; 57, _ _: EQ 77,1; MESSAGE 50; SET 87; GOTO 28; RESTART
	defb 00dh,04dh,001h,026h,032h,02fh,057h,025h,01ch,075h,0ffh	; 77a4
; 57, _ _: NOTZERO 154; DONE
	defb 00ch,09ah,016h,0ffh	; 77af
; 57, _ _: ABSENT 7; ZERO 152; CHANCE 25; MES 14; MES 15; SYSMESS 69; SET 153; DONE
	defb 005h,007h,00bh,098h,00ah,019h,04dh,00eh,04dh,00fh,036h,045h,02fh,099h,016h,0ffh	; 77b3
; 57, _ _: CHANCE 10; SAME 155,150; MESSAGE 125; DONE
	defb 00ah,00ah,04ch,09bh,096h,026h,07dh,016h,0ffh	; 77c3
; 57, _ _: CHANCE 10; MESSAGE 126
	defb 00ah,00ah,026h,07eh,0ffh	; 77cc

; ----- proceso 57: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_57:
; _ _
	defb 0ffh,0ffh,0a4h,077h	; 77d1
; _ _
	defb 0ffh,0ffh,0afh,077h	; 77d5
; _ _
	defb 0ffh,0ffh,0b3h,077h	; 77d9
; _ _
	defb 0ffh,0ffh,0c3h,077h	; 77dd
; _ _
	defb 0ffh,0ffh,0cch,077h	; 77e1
; fin del proceso 57
	defb 000h,000h	; 77e5
; 58, DECIR _: PROCESS 30; PARSE 1; SYSMESS 127; DONE
	defb 04bh,01eh,049h,001h,036h,07fh,016h,0ffh	; 77e7
; 58, CALLA _: SYSMESS 114; MES 41; SYSMESS 69; PLUS 162,10; DONE
	defb 036h,072h,04dh,029h,036h,045h,031h,0a2h,00ah,016h,0ffh	; 77ef
; 58, _ _: NOTZERO 162; SYSMESS 108; DONE
	defb 00ch,0a2h,036h,06ch,016h,0ffh	; 77fa
; 58, BUENA _: SYSMESS 114; MES 34; SYSMESS 69; DONE
	defb 036h,072h,04dh,022h,036h,045h,016h,0ffh	; 7800
; 58, ADIOS _: SYSMESS 114; SYSMESS 14; SYSMESS 69; DONE
	defb 036h,072h,036h,00eh,036h,045h,016h,0ffh	; 7808
; 58, GRACI _: SYSMESS 114; SYSMESS 135; SYSMESS 69; DONE
	defb 036h,072h,036h,087h,036h,045h,016h,0ffh	; 7810
; 58, _ _: SYSMESS 114; PROCESS 60; SYSMESS 69
	defb 036h,072h,04bh,03ch,036h,045h,0ffh	; 7818

; ----- proceso 58: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_58:
; DECIR _
	defb 059h,0ffh,0e7h,077h	; 781f
; CALLA _
	defb 02dh,0ffh,0efh,077h	; 7823
; _ _
	defb 0ffh,0ffh,0fah,077h	; 7827
; BUENA _
	defb 047h,0ffh,000h,078h	; 782b
; ADIOS _
	defb 045h,0ffh,008h,078h	; 782f
; GRACI _
	defb 044h,0ffh,010h,078h	; 7833
; _ _
	defb 0ffh,0ffh,018h,078h	; 7837
; fin del proceso 58
	defb 000h,000h	; 783b
; 59, DAR BILLE: MINUS 79,1; PROCESS 51; SETCO 22; MES 57; NOTZERO 163; SET 123; CREATE 20; PLUS 253,4; SPACE; MES 33; MES 45; SYSMESS 68; SPACE; GET 20; LET
; 161,1; SET 164; DONE
	defb 032h,04fh,001h,04bh,033h,038h,016h,04dh,039h,00ch,0a3h,02fh,07bh,02ch,014h,031h	; 783d
	defb 0fdh,004h,039h,04dh,021h,04dh,02dh,036h,044h,039h,028h,014h,033h,0a1h,001h,02fh	; 784d
	defb 0a4h,016h,0ffh	; 785d
; 59, DAR BILLE: NEWLINE; DONE
	defb 034h,016h,0ffh	; 7860
; 59, DAR COPA: NOTZERO 229; EQ 233,46; SET 163
	defb 00ch,0e5h,00dh,0e9h,02eh,02fh,0a3h,0ffh	; 7863
; 59, DAR COPA: NOTZERO 229; SETCO @233; HASAT 10; DESTROY 7; MES 57; SPACE; MESSAGE 58; DONE
	defb 00ch,0e5h,0b8h,0e9h,03ah,00ah,02bh,007h,04dh,039h,039h,026h,03ah,016h,0ffh	; 786b
; 59, DAR LLAVE: MES 33; MES 30; SYSMESS 69; DESTROY 20; DONE
	defb 04dh,021h,04dh,01eh,036h,045h,02bh,014h,016h,0ffh	; 787a
; 59, DAR _: MES 33; SYSMESS 111; SYSMESS 69; DONE
	defb 04dh,021h,036h,06fh,036h,045h,016h,0ffh	; 7884

; ----- proceso 59: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_59:
; DAR BILLE
	defb 030h,03ah,03dh,078h	; 788c
; DAR BILLE
	defb 030h,03ah,060h,078h	; 7890
; DAR COPA
	defb 030h,036h,063h,078h	; 7894
; DAR COPA
	defb 030h,036h,06bh,078h	; 7898
; DAR LLAVE
	defb 030h,03bh,07ah,078h	; 789c
; DAR _
	defb 030h,0ffh,084h,078h	; 78a0
; fin del proceso 59
	defb 000h,000h	; 78a4
; 60, _ _: SET 164; RANDOM 83; GT 83,66; MES 36; DONE
	defb 02fh,0a4h,05fh,053h,00eh,053h,042h,04dh,024h,016h,0ffh	; 78a6
; 60, _ _: GT 83,33; MES 35; DONE
	defb 00eh,053h,021h,04dh,023h,016h,0ffh	; 78b1
; 60, _ _: ZERO 163; MES 42; DONE
	defb 00bh,0a3h,04dh,02ah,016h,0ffh	; 78b8
; 60, _ _: ZERO 123; MES 43; DONE
	defb 00bh,07bh,04dh,02bh,016h,0ffh	; 78be
; 60, _ _: MES 34
	defb 04dh,022h,0ffh	; 78c4

; ----- proceso 60: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_60:
; _ _
	defb 0ffh,0ffh,0a6h,078h	; 78c7
; _ _
	defb 0ffh,0ffh,0b1h,078h	; 78cb
; _ _
	defb 0ffh,0ffh,0b8h,078h	; 78cf
; _ _
	defb 0ffh,0ffh,0beh,078h	; 78d3
; _ _
	defb 0ffh,0ffh,0c4h,078h	; 78d7
; fin del proceso 60
	defb 000h,000h	; 78db
; 61, _ _: PROCESS 30; PARSE 1; SYSMESS 127; DONE
	defb 04bh,01eh,049h,001h,036h,07fh,016h,0ffh	; 78dd
; 61, DAME FRUTA: AT 16; SYSMESS 114; MES 135; SYSMESS 69; DONE
	defb 000h,010h,036h,072h,04dh,087h,036h,045h,016h,0ffh	; 78e5
; 61, DAME _: SYNONYM 74,255; WHATO; PROCESS 69; DONE
	defb 024h,04ah,0ffh,064h,04bh,045h,016h,0ffh	; 78ef
; 61, BUENA _: SYSMESS 114; SYSMESS 120; SYSMESS 69; DONE
	defb 036h,072h,036h,078h,036h,045h,016h,0ffh	; 78f7
; 61, ADIOS _: SYSMESS 114; SYSMESS 14; SYSMESS 69; DONE
	defb 036h,072h,036h,00eh,036h,045h,016h,0ffh	; 78ff
; 61, GRACI _: SYSMESS 114; SYSMESS 135; SYSMESS 69; DONE
	defb 036h,072h,036h,087h,036h,045h,016h,0ffh	; 7907
; 61, VALE _: PRESENT 6; SYSMESS 114; MES 142; SYSMESS 69; DONE
	defb 004h,006h,036h,072h,04dh,08eh,036h,045h,016h,0ffh	; 790f
; 61, _ _: CHANCE 50; SYSMESS 114; MES 72; SYSMESS 69; DONE
	defb 00ah,032h,036h,072h,04dh,048h,036h,045h,016h,0ffh	; 7919
; 61, _ _: SYSMESS 74
	defb 036h,04ah,0ffh	; 7923

; ----- proceso 61: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_61:
; _ _
	defb 0ffh,0ffh,0ddh,078h	; 7926
; DAME FRUTA
	defb 02bh,09bh,0e5h,078h	; 792a
; DAME _
	defb 02bh,0ffh,0efh,078h	; 792e
; BUENA _
	defb 047h,0ffh,0f7h,078h	; 7932
; ADIOS _
	defb 045h,0ffh,0ffh,078h	; 7936
; GRACI _
	defb 044h,0ffh,007h,079h	; 793a
; VALE _
	defb 013h,0ffh,00fh,079h	; 793e
; _ _
	defb 0ffh,0ffh,019h,079h	; 7942
; _ _
	defb 0ffh,0ffh,023h,079h	; 7946
; fin del proceso 61
	defb 000h,000h	; 794a
; 62, _ _: ZERO 76; SKIP 4
	defb 00bh,04ch,074h,004h,0ffh	; 794c
; 62, DAR BOTEL: ZERO 227; LET 227,46; LET 231,49; MESSAGE 139; DONE
	defb 00bh,0e3h,033h,0e3h,02eh,033h,0e7h,031h,026h,08bh,016h,0ffh	; 7951
; 62, DAR BOTEL: MES 69; MES 140; SYSMESS 69; DONE
	defb 04dh,045h,04dh,08ch,036h,045h,016h,0ffh	; 795d
; 62, DAR DEPOS: ZERO 226; LET 226,22; LET 230,49; MESSAGE 139; DONE
	defb 00bh,0e2h,033h,0e2h,016h,033h,0e6h,031h,026h,08bh,016h,0ffh	; 7965
; 62, DAR DEPOS: MES 69; MES 140; SYSMESS 69; DONE
	defb 04dh,045h,04dh,08ch,036h,045h,016h,0ffh	; 7971
; 62, DAR _: MES 69; SYSMESS 111; SYSMESS 69; DONE
	defb 04dh,045h,036h,06fh,036h,045h,016h,0ffh	; 7979

; ----- proceso 62: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_62:
; _ _
	defb 0ffh,0ffh,04ch,079h	; 7981
; DAR BOTEL
	defb 030h,034h,051h,079h	; 7985
; DAR BOTEL
	defb 030h,034h,05dh,079h	; 7989
; DAR DEPOS
	defb 030h,032h,065h,079h	; 798d
; DAR DEPOS
	defb 030h,032h,071h,079h	; 7991
; DAR _
	defb 030h,0ffh,079h,079h	; 7995
; fin del proceso 62
	defb 000h,000h	; 7999
; 63, _ _: PROCESS 30; PARSE 1; SYSMESS 127; DONE
	defb 04bh,01eh,049h,001h,036h,07fh,016h,0ffh	; 799b
; 63, _ FRUTA: AT 13; SYNONYM 38,255
	defb 000h,00dh,024h,026h,0ffh,0ffh	; 79a3
; 63, CUáL _: AT 13; SYSMESS 114; MES 133; SYSMESS 69; DONE
	defb 000h,00dh,036h,072h,04dh,085h,036h,045h,016h,0ffh	; 79a9
; 63, BUENA _: SYSMESS 114; SYSMESS 120; SYSMESS 69; DONE
	defb 036h,072h,036h,078h,036h,045h,016h,0ffh	; 79b3
; 63, ADIOS _: SYSMESS 114; SYSMESS 14; SYSMESS 69; DONE
	defb 036h,072h,036h,00eh,036h,045h,016h,0ffh	; 79bb
; 63, GRACI _: SYSMESS 114; SYSMESS 135; SYSMESS 69; DONE
	defb 036h,072h,036h,087h,036h,045h,016h,0ffh	; 79c3
; 63, AMEN _: SYSMESS 114; MES 89; SYSMESS 69
	defb 036h,072h,04dh,059h,036h,045h,0ffh	; 79cb
; 63, _ _: SYSMESS 74
	defb 036h,04ah,0ffh	; 79d2

; ----- proceso 63: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_63:
; _ _
	defb 0ffh,0ffh,09bh,079h	; 79d5
; _ FRUTA
	defb 0ffh,09bh,0a3h,079h	; 79d9
; CUáL _
	defb 026h,0ffh,0a9h,079h	; 79dd
; BUENA _
	defb 047h,0ffh,0b3h,079h	; 79e1
; ADIOS _
	defb 045h,0ffh,0bbh,079h	; 79e5
; GRACI _
	defb 044h,0ffh,0c3h,079h	; 79e9
; AMEN _
	defb 0d1h,0ffh,0cbh,079h	; 79ed
; _ _
	defb 0ffh,0ffh,0d2h,079h	; 79f1
; fin del proceso 63
	defb 000h,000h	; 79f5
; 64, DAR BILLE: MES 88; MES 86; SYSMESS 69; DONE
	defb 04dh,058h,04dh,056h,036h,045h,016h,0ffh	; 79f7
; 64, DAR BASTó: EQ 166,2; LET 166,3
	defb 00dh,0a6h,002h,033h,0a6h,003h,0ffh	; 79ff
; 64, DAR BASTó: EQ 166,0; LET 166,2
	defb 00dh,0a6h,000h,033h,0a6h,002h,0ffh	; 7a06
; 64, DAR BASTó: MES 88; MES 85; SYSMESS 69; DESTROY 18; SET 167; DONE
	defb 04dh,058h,04dh,055h,036h,045h,02bh,012h,02fh,0a7h,016h,0ffh	; 7a0d
; 64, DAR AGUAC: MES 88; MES 30; SYSMESS 69; DESTROY 12; SET 93; DONE
	defb 04dh,058h,04dh,01eh,036h,045h,02bh,00ch,02fh,05dh,016h,0ffh	; 7a19
; 64, DAR _: MES 88; SYSMESS 111; SYSMESS 69; DONE
	defb 04dh,058h,036h,06fh,036h,045h,016h,0ffh	; 7a25

; ----- proceso 64: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_64:
; DAR BILLE
	defb 030h,03ah,0f7h,079h	; 7a2d
; DAR BASTó
	defb 030h,038h,0ffh,079h	; 7a31
; DAR BASTó
	defb 030h,038h,006h,07ah	; 7a35
; DAR BASTó
	defb 030h,038h,00dh,07ah	; 7a39
; DAR AGUAC
	defb 030h,044h,019h,07ah	; 7a3d
; DAR _
	defb 030h,0ffh,025h,07ah	; 7a41
; fin del proceso 64
	defb 000h,000h	; 7a45
; 65, _ _: PROCESS 50; ISNDONE; SYSMESS 28; DONE
	defb 04bh,032h,073h,036h,01ch,016h,0ffh	; 7a47
; 65, _ _: EQ 166,2; ISAT 18,252; LET 166,3
	defb 00dh,0a6h,002h,037h,012h,0fch,033h,0a6h,003h,0ffh	; 7a4e
; 65, _ _: EQ 166,0; LET 166,2
	defb 00dh,0a6h,000h,033h,0a6h,002h,0ffh	; 7a58
; 65, _ _: MESSAGE 91; MINUS 79,1; PROCESS 51
	defb 026h,05bh,032h,04fh,001h,04bh,033h,0ffh	; 7a5f

; ----- proceso 65: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_65:
; _ _
	defb 0ffh,0ffh,047h,07ah	; 7a67
; _ _
	defb 0ffh,0ffh,04eh,07ah	; 7a6b
; _ _
	defb 0ffh,0ffh,058h,07ah	; 7a6f
; _ _
	defb 0ffh,0ffh,05fh,07ah	; 7a73
; fin del proceso 65
	defb 000h,000h	; 7a77
; 66, _ _: PROCESS 30; PARSE 1; SYSMESS 127; DONE
	defb 04bh,01eh,049h,001h,036h,07fh,016h,0ffh	; 7a79
; 66, _ _: NOTZERO 172; SYSMESS 108; DONE
	defb 00ch,0ach,036h,06ch,016h,0ffh	; 7a81
; 66, BUENA _: SYSMESS 114; SYSMESS 120; SYSMESS 69; DONE
	defb 036h,072h,036h,078h,036h,045h,016h,0ffh	; 7a87
; 66, ADIOS _: SYSMESS 114; SYSMESS 14; SYSMESS 69; DONE
	defb 036h,072h,036h,00eh,036h,045h,016h,0ffh	; 7a8f
; 66, GRACI _: SYSMESS 114; SYSMESS 135; SYSMESS 69; DONE
	defb 036h,072h,036h,087h,036h,045h,016h,0ffh	; 7a97
; 66, _ _: ZERO 94; SYSMESS 114; MES 114; SYSMESS 69; DONE
	defb 00bh,05eh,036h,072h,04dh,072h,036h,045h,016h,0ffh	; 7a9f
; 66, _ _: RANDOM 2; GT 2,74; WORN 25; SYSMESS 114; MES 127; SYSMESS 69; DONE
	defb 05fh,002h,00eh,002h,04ah,006h,019h,036h,072h,04dh,07fh,036h,045h,016h,0ffh	; 7aa9
; 66, _ _: GT 2,49; NOTZERO 121; SYSMESS 114; MES 128; SYSMESS 69; DONE
	defb 00eh,002h,031h,00ch,079h,036h,072h,04dh,080h,036h,045h,016h,0ffh	; 7ab8
; 66, _ _: GT 2,24; SAME 155,170; NOTZERO 98; SYSMESS 114; MES 129; SYSMESS 69; DONE
	defb 00eh,002h,018h,04ch,09bh,0aah,00ch,062h,036h,072h,04dh,081h,036h,045h,016h,0ffh	; 7ac5
; 66, _ _: SYSMESS 74
	defb 036h,04ah,0ffh	; 7ad5

; ----- proceso 66: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_66:
; _ _
	defb 0ffh,0ffh,079h,07ah	; 7ad8
; _ _
	defb 0ffh,0ffh,081h,07ah	; 7adc
; BUENA _
	defb 047h,0ffh,087h,07ah	; 7ae0
; ADIOS _
	defb 045h,0ffh,08fh,07ah	; 7ae4
; GRACI _
	defb 044h,0ffh,097h,07ah	; 7ae8
; _ _
	defb 0ffh,0ffh,09fh,07ah	; 7aec
; _ _
	defb 0ffh,0ffh,0a9h,07ah	; 7af0
; _ _
	defb 0ffh,0ffh,0b8h,07ah	; 7af4
; _ _
	defb 0ffh,0ffh,0c5h,07ah	; 7af8
; _ _
	defb 0ffh,0ffh,0d5h,07ah	; 7afc
; fin del proceso 66
	defb 000h,000h	; 7b00
; 67, DAR _: NOTZERO 172; SYSMESS 108; DONE
	defb 00ch,0ach,036h,06ch,016h,0ffh	; 7b02
; 67, DAR PAPEL: MES 109; MES 116; MES 111; SYSMESS 69; DESTROY 26; DONE
	defb 04dh,06dh,04dh,074h,04dh,06fh,036h,045h,02bh,01ah,016h,0ffh	; 7b08
; 67, DAR CARTA: MES 109; NOTZERO 73; ISAT 26,1; MES 116; MES 111; SYSMESS 69; DESTROY 1; DONE
	defb 04dh,06dh,00ch,049h,037h,01ah,001h,04dh,074h,04dh,06fh,036h,045h,02bh,001h,016h	; 7b14
	defb 0ffh	; 7b24
; 67, DAR CARTA: ZERO 73; MES 117; SYSMESS 69; PLUS 253,6; SET 121; DESTROY 1; DONE
	defb 00bh,049h,04dh,075h,036h,045h,031h,0fdh,006h,02fh,079h,02bh,001h,016h,0ffh	; 7b25
; 67, DAR AGUAC: LET 172,5; LET 173,2; DONE
	defb 033h,0ach,005h,033h,0adh,002h,016h,0ffh	; 7b34
; 67, DAR ZAPOT: MES 109; MES 30; SYSMESS 68; SPACE; MES 119; DESTROY 13; CREATE 25; SET 94; PLUS 253,3; SPACE; GET 25; DONE
	defb 04dh,06dh,04dh,01eh,036h,044h,039h,04dh,077h,02bh,00dh,02ch,019h,02fh,05eh,031h	; 7b3c
	defb 0fdh,003h,039h,028h,019h,016h,0ffh	; 7b4c
; 67, DAR _: MES 109; SYSMESS 111; SYSMESS 69; DONE
	defb 04dh,06dh,036h,06fh,036h,045h,016h,0ffh	; 7b53

; ----- proceso 67: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_67:
; DAR _
	defb 030h,0ffh,002h,07bh	; 7b5b
; DAR PAPEL
	defb 030h,050h,008h,07bh	; 7b5f
; DAR CARTA
	defb 030h,033h,014h,07bh	; 7b63
; DAR CARTA
	defb 030h,033h,025h,07bh	; 7b67
; DAR AGUAC
	defb 030h,044h,034h,07bh	; 7b6b
; DAR ZAPOT
	defb 030h,045h,03ch,07bh	; 7b6f
; DAR _
	defb 030h,0ffh,053h,07bh	; 7b73
; fin del proceso 67
	defb 000h,000h	; 7b77
; 68, _ _: COPYFF 253,30; CARRIED 0; CARRIED 16; PLUS 30,3
	defb 07dh,0fdh,01eh,008h,000h,008h,010h,031h,01eh,003h,0ffh	; 7b79
; 68, _ _: CARRIED 4; CARRIED 16; PLUS 30,3
	defb 008h,004h,008h,010h,031h,01eh,003h,0ffh	; 7b84
; 68, _ _: CARRIED 38; PLUS 30,1
	defb 008h,026h,031h,01eh,001h,0ffh	; 7b8c
; 68, _ _: PRESENT 19; PLUS 30,1
	defb 004h,013h,031h,01eh,001h,0ffh	; 7b92
; 68, _ _: WORN 25; PLUS 30,1
	defb 006h,019h,031h,01eh,001h,0ffh	; 7b98
; 68, _ _: SAME 155,38; EQ 156,10; PLUS 30,2
	defb 04ch,09bh,026h,00dh,09ch,00ah,031h,01eh,002h,0ffh	; 7b9e
; 68, _ _: CLEAR 2; CARRIED 5; EQ 231,49; ADD 227,2
	defb 030h,002h,008h,005h,00dh,0e7h,031h,047h,0e3h,002h,0ffh	; 7ba8
; 68, _ _: CARRIED 4; EQ 230,49; ADD 226,2
	defb 008h,004h,00dh,0e6h,031h,047h,0e2h,002h,0ffh	; 7bb3
; 68, _ _: GT 2,45; PLUS 30,2
	defb 00eh,002h,02dh,031h,01eh,002h,0ffh	; 7bbc

; ----- proceso 68: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_68:
; _ _
	defb 0ffh,0ffh,079h,07bh	; 7bc3
; _ _
	defb 0ffh,0ffh,084h,07bh	; 7bc7
; _ _
	defb 0ffh,0ffh,08ch,07bh	; 7bcb
; _ _
	defb 0ffh,0ffh,092h,07bh	; 7bcf
; _ _
	defb 0ffh,0ffh,098h,07bh	; 7bd3
; _ _
	defb 0ffh,0ffh,09eh,07bh	; 7bd7
; _ _
	defb 0ffh,0ffh,0a8h,07bh	; 7bdb
; _ _
	defb 0ffh,0ffh,0b3h,07bh	; 7bdf
; _ _
	defb 0ffh,0ffh,0bch,07bh	; 7be3
; fin del proceso 68
	defb 000h,000h	; 7be7
; 69, COMPR TODO: NOTDONE
	defb 067h,0ffh	; 7be9
; 69, COMPR _: HASNAT 4; MESSAGE 64; DONE
	defb 03bh,004h,026h,040h,016h,0ffh	; 7beb
; 69, COMPR _: PROCESS 50; ISNDONE; MES 28; SYSMESS 51; NEWTEXT; DONE
	defb 04bh,032h,073h,04dh,01ch,036h,033h,05ch,016h,0ffh	; 7bf1
; 69, COMPR PETRO: GT 79,5; LET 88,6; SUB 88,79; MES 65; PRINT 88; MES 53; SYSMESS 65; PROCESS 51; SPACE; MES 69; MESSAGE 10; SET 76; DONE
	defb 00eh,04fh,005h,033h,058h,006h,048h,058h,04fh,04dh,041h,035h,058h,04dh,035h,036h	; 7bfb
	defb 041h,04bh,033h,039h,04dh,045h,026h,00ah,02fh,04ch,016h,0ffh	; 7c0b
; 69, COMPR _: WHATO; ABSENT @51; SYSMESS 26; DONE
	defb 064h,085h,033h,036h,01ah,016h,0ffh	; 7c17
; 69, COMPR GARRA: MES 69; MES 59; SYSMESS 69; DONE
	defb 04dh,045h,04dh,03bh,036h,045h,016h,0ffh	; 7c1e
; 69, COMPR _: COPYFF 51,2; PLUS 2,100; COPYFF @2,88; ZERO 88; MESSAGE 64; DONE
	defb 07dh,033h,002h,031h,002h,064h,0fdh,002h,058h,00bh,058h,026h,040h,016h,0ffh	; 7c26
; 69, COMPR _: SMALLER 79,88; MES 28; MESSAGE 63; DONE
	defb 071h,04fh,058h,04dh,01ch,026h,03fh,016h,0ffh	; 7c35
; 69, COMPR _: SUB 88,79; PROCESS 51; CLEAR @2; MES 65; PRINT 88; MES 53; SYSMESS 65; SPACE; AUTOG; DONE
	defb 048h,058h,04fh,04bh,033h,0b0h,002h,04dh,041h,035h,058h,04dh,035h,036h,041h,039h	; 7c3e
	defb 01fh,016h,0ffh	; 7c4e

; ----- proceso 69: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_69:
; COMPR TODO
	defb 04ah,031h,0e9h,07bh	; 7c51
; COMPR _
	defb 04ah,0ffh,0ebh,07bh	; 7c55
; COMPR _
	defb 04ah,0ffh,0f1h,07bh	; 7c59
; COMPR PETRO
	defb 04ah,049h,0fbh,07bh	; 7c5d
; COMPR _
	defb 04ah,0ffh,017h,07ch	; 7c61
; COMPR GARRA
	defb 04ah,048h,01eh,07ch	; 7c65
; COMPR _
	defb 04ah,0ffh,026h,07ch	; 7c69
; COMPR _
	defb 04ah,0ffh,035h,07ch	; 7c6d
; COMPR _
	defb 04ah,0ffh,03eh,07ch	; 7c71
; fin del proceso 69
	defb 000h,000h	; 7c75
; 70, _ _: ZERO 82; NOTCARR 7; NOTDONE
	defb 00bh,052h,009h,007h,067h,0ffh	; 7c77
; 70, _ _: MES 14; NOTZERO 82; MES 17; PRINT 82; MES 53; CARRIED 7; MES 54; SKIP 1
	defb 04dh,00eh,00ch,052h,04dh,011h,035h,052h,04dh,035h,008h,007h,04dh,036h,074h,001h	; 7c7d
	defb 0ffh	; 7c8d
; 70, _ _: CARRIED 7; MES 55
	defb 008h,007h,04dh,037h,0ffh	; 7c8e
; 70, _ _: CARRIED 7; MES 56
	defb 008h,007h,04dh,038h,0ffh	; 7c93
; 70, _ _: SYSMESS 69
	defb 036h,045h,0ffh	; 7c98

; ----- proceso 70: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_70:
; _ _
	defb 0ffh,0ffh,077h,07ch	; 7c9b
; _ _
	defb 0ffh,0ffh,07dh,07ch	; 7c9f
; _ _
	defb 0ffh,0ffh,08eh,07ch	; 7ca3
; _ _
	defb 0ffh,0ffh,093h,07ch	; 7ca7
; _ _
	defb 0ffh,0ffh,098h,07ch	; 7cab
; fin del proceso 70
	defb 000h,000h	; 7caf

; ===== LOS PROCESOS =====
DATA_procesos:
; donde empieza cada uno
	defw 05be3h,05d24h,05d90h,05e6bh,06097h,067e7h,06b4ch,06b6fh	; 7cb1
	defw 06beeh,06c6bh,06caah,06d65h,06dd5h,06dfah,06e21h,06e5eh	; 7cc1
	defw 06e97h,06eb5h,06edah,06f36h,06faah,06ff2h,0701fh,07046h	; 7cd1
	defw 07068h,07086h,070beh,070d6h,070f7h,0712dh,0714fh,07182h	; 7ce1
	defw 071bfh,071dch,07293h,072e4h,0737ch,07406h,07423h,07430h	; 7cf1
	defw 0743fh,0744eh,07457h,07460h,07474h,07480h,07489h,074a1h	; 7d01
	defw 074bbh,074d5h,074e3h,07500h,07554h,075a8h,07616h,07637h	; 7d11
	defw 0772eh,077d1h,0781fh,0788ch,078c7h,07926h,07981h,079d5h	; 7d21
	defw 07a2dh,07a67h,07ad8h,07b5bh,07bc3h,07c51h,07c9bh	; 7d31
DATA_detras_del_final:
; detras del final: no cuenta
	defb 0d4h	; 7d3f
