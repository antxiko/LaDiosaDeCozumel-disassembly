; ==========================================================================
; LA DIOSA DE COZUMEL - MSX (Dinamic) - un trozo que sobra en el quinto fichero de la primera cinta
; ==========================================================================

	org 084d0h


; ===== UN TROZO REPETIDO DE LA BASE DE DATOS =====
DATA_repetido:
; Los mismos bytes, uno a uno, que hay en 0x3F20 de src/aventura_a.asm: quedaron en la memoria al grabar. No se copia a ninguna parte.
	defb 091h,0dfh,08bh,08ah,08ch,0dfh,08fh,096h,09ah,08ch,0dfh,09bh,09ah,08ch,09ch,09eh	; 84d0
	defb 093h,085h,090h,08ch,0d3h,0dfh,09eh,0e5h,09eh,09bh,09ah,0c5h,0dfh,0ddh,0eeh,0afh	; 84e0
	defb 090h,08dh,0dfh,0bbh,096h,090h,08ch,0d3h,0dfh,097h,090h,092h,09dh,08dh,09ah,0deh	; 84f0
	defb 0dfh,0b1h,090h,0dfh,08ch,09ah,09eh,0dfh,096h,092h,08fh,08dh,08ah,09bh,09ah,091h	; 8500
	defb 08bh,09ah,0d3h,0dfh,093h,09eh,0dfh,096h,08ch,093h,09eh,0dfh,09ah,08ch,08bh,0eah	; 8510
	defb 0dfh,096h,091h,099h,09ah,08ch,08bh,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,089h,09ah	; 8520
	defb 091h,09ah,091h,090h,08ch,090h,08ch,0dfh,09dh,096h,09ch,097h,090h,08ch,0ddh,0dfh	; 8530
	defb 0bah,0dfh,096h,091h,09bh,096h,09ch,0eah,091h,09bh,090h,08bh,09ah,0dfh,08ah,091h	; 8540
	defb 0dfh,08fh,09eh,08dh,0dfh,09bh,09ah,0dfh,09dh,090h,08bh,09eh,08ch,0dfh,08eh,08ah	; 8550
	defb 09ah,0dfh,097h,09eh,086h,0dfh,09ah,091h,0dfh,08ah,091h,0dfh,08dh,096h,091h,09ch	; 8560
	defb 0e7h,091h,0d3h,0dfh,09eh,0e5h,09eh,09bh,09ah,0c5h,0dfh,0ddh,0afh,0e7h,091h,098h	; 8570
	defb 09eh,08ch,09ah,0dfh,092h,096h,08ch,0dfh,089h,096h,09ah,095h,09eh,08ch,0dfh,09dh	; 8580
	defb 090h,08bh,09eh,08ch,0d3h,0dfh,086h,0dfh,08eh,08ah,09ah,0dfh,093h,09ah,0dfh,09eh	; 8590
	defb 08fh,08dh,090h,089h,09ah,09ch,097h,09ah,091h,0ddh,0d1h,0f5h,0beh,093h,0dfh,092h	; 85a0
	defb 090h,089h,09ah,08dh,0dfh,093h,09eh,0dfh,09ah,08ch,08bh,09ah,08dh,09eh,0d3h,0dfh	; 85b0
	defb 08ah,091h,0dfh,08fh,09ah,08eh,08ah,09ah,0e5h,090h,0dfh,090h,09dh,095h,09ah,08bh	; 85c0
	defb 090h,0dfh,092h,09ah,08bh,0eah,093h,096h,09ch,090h,0dfh,08dh,08ah,09ah,09bh,09eh	; 85d0
	defb 0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,08ch,08ah,09ch,096h,090h,0dfh,08ch,08ah	; 85e0
	defb 09ah,093h,090h,0d1h,0f5h,0aah,091h,0dfh,098h,08dh,09eh,091h,0dfh,08ch,090h,08fh	; 85f0
	defb 090h,08dh,0dfh,08bh,09ah,0dfh,096h,091h,089h,09eh,09bh,09ah,0d3h,0dfh,08ch,0e7h	; 8600
	defb 093h,090h,0dfh,09bh,09ah,08ch,09ah,09eh,08ch,0dfh,09bh,09ah,08ch,09ch,09eh,091h	; 8610
	defb 08ch,09eh,08dh,0d1h,0f5h,0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08bh	; 8620
	defb 09ah,091h,09ah,08dh,08bh,09ah,0dfh,092h,0eah,08ch,0dfh,09ah,091h,0dfh,08fh,096h	; 8630
	defb 09ah,0d1h,0dfh,0abh,09ah,0dfh,09eh,09ch,08ah,09ah,08ch,08bh,09eh,08ch,0dfh,09ah	; 8640
	defb 091h,0dfh,09ah,093h,0dfh,08ch,08ah,09ah,093h,090h,0dfh,086h,0dfh,09bh,08ah,09ah	; 8650
	defb 08dh,092h,09ah,08ch,0d1h,0d1h,0d1h,0f5h,0afh,09eh,08ch,09eh,09bh,090h,0dfh,09eh	; 8660
	defb 093h,098h,0e6h,091h,0dfh,08bh,096h,09ah,092h,08fh,090h,0dfh,09bh,09ah,08ch,08fh	; 8670
	defb 096h,09ah,08dh,08bh,09eh,08ch,0d1h,0d1h,0d1h,0dfh,08ch,0e7h,093h,090h,0dfh,08dh	; 8680
	defb 09ah,09ch,08ah,09ah,08dh,09bh,09eh,08ch,0d3h,0dfh,09ah,091h,08bh,08dh,09ah,0dfh	; 8690
	defb 09eh,093h,09ch,090h,097h,0e7h,093h,096h,09ch,09eh,0dfh,09dh,08dh,08ah,092h,09eh	; 86a0
	defb 0d3h,0dfh,08eh,08ah,09ah,0dfh,08bh,09ah,0dfh,097h,09eh,091h,0dfh,09bh,09ah,08ch	; 86b0
	defb 08fh,093h,08ah,092h,09eh,09bh,090h,0d1h,0dfh,0b3h,09eh,0dfh,09ch,09eh,09dh,09ah	; 86c0
	defb 085h,09eh,0dfh,08bh,09ah,0dfh,093h,09eh,08bh,09ah,0dfh,09bh,090h,093h,090h,08dh	; 86d0
	defb 090h,08ch,09eh,092h,09ah,091h,08bh,09ah,0d1h,0f5h,0a8h,0b7h,0b6h,0ach,0b4h,0a6h	; 86e0
	defb 0dfh,0dfh,0d2h,0dfh,0cah,0dfh,08fh,09ah,08ch,090h,08ch,0f2h,0adh,0b0h,0b1h,0dfh	; 86f0
	defb 0dfh,0dfh,0dfh,0dfh,0d2h,0dfh,0cbh,0dfh,0dfh,0dfh,0ddh,0f2h,0abh,0bah,0aeh,0aah	; 8700
	defb 0b6h,0b3h,0beh,0dfh,0d2h,0dfh,0cch,0dfh,0dfh,0dfh,0ddh,0f2h,0beh,0b8h,0aah,0beh	; 8710
	defb 0dfh,0dfh,0dfh,0dfh,0d2h,0dfh,0cdh,0dfh,0dfh,0dfh,0ddh,0f5h,0bah,093h,0dfh,08bh	; 8720
	defb 09eh,09dh,09ah,08dh,091h,09ah,08dh,090h,0dfh,09bh,096h,08dh,096h,098h,09ah,0dfh	; 8730
	defb 099h,08dh,09ah,09ch,08ah,09ah,091h,08bh,09ah,08ch,0dfh,09ah,0dfh,096h,091h,08bh	; 8740
	defb 096h,092h,096h,09bh,09eh,09bh,090h,08dh,09eh,08ch,0dfh,092h,096h,08dh,09eh,09bh	; 8750
	defb 09eh,08ch,0dfh,09ah,091h,0dfh,09bh,096h,08dh,09ah,09ch,09ch,096h,0e7h,091h,0dfh	; 8760
	defb 09eh,0dfh,093h,09eh,0dfh,095h,090h,089h,09ah,091h,0d1h,0f5h,0beh,09dh,08ah,08dh	; 8770
	defb 08dh,096h,09bh,090h,0d3h,0dfh,09ah,093h,0dfh,08bh,09eh,09dh,09ah,08dh,091h,09ah	; 8780
	defb 08dh,090h,0dfh,08ch,09ah,0dfh,09ah,091h,099h,08dh,09eh,08ch,09ch,09eh,0dfh,09ah	; 8790
	defb 091h,0dfh,093h,09eh,0dfh,092h,096h,091h,08ah,09ch,096h,090h,08ch,09eh,0dfh,08bh	; 87a0
	defb 09eh,08dh,09ah,09eh,0dfh,09bh,09ah,0dfh,08ch,09eh,09ch,09eh,08dh,093h,09ah,0dfh	; 87b0
	defb 09dh,08dh,096h,093h,093h,090h,0dfh,09eh,0dfh,08ah,091h,0dfh,08ch,08ah,09ch,096h	; 87c0
	defb 090h,0dfh,089h,09eh,08ch,090h,0d1h,0f5h,0b0h,09dh,08ch,09ah,08dh,089h,090h,0d3h	; 87d0
	defb 0dfh,09ch,090h,091h,0dfh,098h,08dh,09eh,091h,0dfh,08ch,09eh,08bh,096h,08ch,099h	; 87e0
	defb 09eh,09ch,09ch,096h,0e7h,091h,0d3h,0dfh,08eh,08ah,09ah,0dfh,093h,093h,09ah,089h	; 87f0
	defb 09eh,0dfh,08ah,08ch,08bh,09ah,09bh,0dfh,08fh,08ah,09ah,08ch,08bh,09eh,08ch,0dfh	; 8800
	defb 092h,096h,08ch,0dfh,09dh,090h,08bh,09eh,08ch,0d1h,0f5h,0b7h,090h,092h,09dh,08dh	; 8810
	defb 09ah,0dfh,0edh,0beh,0e6h,091h,0dfh,08fh,090h,08dh,0dfh,09eh,09ch,0eah,0c0h,0dfh	; 8820
	defb 0b3h,090h,0dfh,09ch,08dh,09ah,0e8h,09eh,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,08bh	; 8830
	defb 09ah,092h,08fh,093h,090h,0f5h,0a5h,086h,09eh,091h,086h,09eh,0d3h,0dfh,09ch,090h	; 8840
	defb 091h,08ch,09ah,08dh,089h,09eh,0dfh,09dh,096h,09ah,091h,0dfh,093h,090h,0dfh,08eh	; 8850
	defb 08ah,09ah,0dfh,08bh,09ah,0dfh,09bh,0e8h,0f5h,0bch,090h,091h,0dfh,08ah,091h,0dfh	; 8860
	defb 099h,09ah,093h,096h,091h,090h,0dfh,08ch,09eh,093h,08bh,090h,0dfh,08fh,090h,08dh	; 8870
	defb 0dfh,09ah,091h,09ch,096h,092h,09eh,0dfh,09bh,09ah,093h,0dfh,092h,090h,08ch,08bh	; 8880
	defb 08dh,09eh,09bh,090h,08dh,0d3h,0dfh,09ah,093h,0dfh,08bh,09eh,09dh,09ah,08dh,091h	; 8890
	defb 09ah,08dh,090h,0dfh,08ch,09ah,0dfh,093h,09eh,091h,085h,09eh,0dfh,08ch,090h,09dh	; 88a0
	defb 08dh,09ah,0dfh,093h,09eh,0dfh,096h,091h,09bh,09ah,099h,09ah,091h,08ch,09eh,0dfh	; 88b0
	defb 095h,090h,089h,09ah,091h,0dfh,08dh,08ah,098h,096h,09ah,091h,09bh,090h,0c5h,0dfh	; 88c0
	defb 0ddh,0b2h,09eh,093h,09bh,096h,08bh,09eh,0dfh,08bh,08dh,09eh,096h,09bh,090h,08dh	; 88d0
	defb 09eh,0d3h,0dfh,08fh,08dh,09ah,08bh,09ah,091h,09bh,0e8h,09eh,08ch,0dfh,09eh,09dh	; 88e0
	defb 09eh,091h,09bh,090h,091h,09eh,08dh,092h,09ah,0dfh,08fh,090h,08dh,0d1h,0d1h,0d1h	; 88f0
	defb 0dfh,0eeh,0bah,08ch,09ah,0dfh,09dh,096h,09ch,097h,090h,0deh,0ddh,0dfh,092h,096h	; 8900
	defb 09ah,091h,08bh,08dh,09eh,08ch,0dfh,08bh,09ah,0dfh,08ch,09ah,0e5h,09eh,093h,09eh	; 8910
	defb 0dfh,09eh,0dfh,08bh,0e8h,0d1h,0f5h,0b1h,090h,09dh,093h,09ah,092h,09ah,091h,08bh	; 8920
	defb 09ah,0d3h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,09bh,09ah,08bh,09ah	; 8930
	defb 091h,09ah,08dh,0dfh,09eh,093h,0dfh,08ch,09eh,093h,089h,09eh,095h,09ah,0d3h,0dfh	; 8940
	defb 08eh,08ah,096h,09ah,091h,0dfh,092h,08ah,08ch,096h,08bh,09eh,0dfh,09ch,090h,091h	; 8950
	defb 0dfh,090h,09bh,096h,090h,0c5h,0dfh,0ddh,0b2h,09ah,0dfh,09ch,09eh,096h,08ch,08bh	; 8960
	defb 09ah,0dfh,098h,090h,08dh,09bh,090h,0dfh,09bh,09ah,08ch,09bh,09ah,0dfh,09ah,093h	; 8970
	defb 0dfh,08fh,08dh,096h,091h,09ch,096h,08fh,096h,090h,0d3h,0dfh,08fh,09ah,08dh,090h	; 8980
	defb 0dfh,09eh,097h,090h,08dh,09eh,0dfh,09ah,091h,09ch,096h,092h,09eh,0dfh,096h,091h	; 8990
