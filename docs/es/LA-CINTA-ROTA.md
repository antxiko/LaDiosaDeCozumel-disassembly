# La cinta rota

**La segunda parte de La Diosa de Cozumel, en la edición de Dinamic para MSX, no se puede acabar.** Una dirección lleva dos cifras cambiadas de sitio.

## Qué pasa

Muchas escenas acaban con "pulsa una tecla". En la segunda parte, cuando toca eso, sale **Error 103** y el juego vuelve al principio.

La primera vez es al **encender el quinqué dentro del templo**. Se puede pasar de ahí quitando los dibujos con TEXTO, pero vuelve a ocurrir con el collar de Palenque, y sin ese collar no se sigue.

## Por qué

El último fichero de cada cara lleva siete bytes que se copian a 0xF975. Es un arreglo: para esperar la tecla, el juego pasa por ahí.

| | Lo que dice | |
|---|---|---|
| Primera parte | `call 0C83Bh` | la rutina que espera la tecla |
| Segunda parte | `call 0C38Bh` | en medio de la que dibuja líneas |

Es fácil verlo: **C83B** y **C38B**. Alguien escribió mal una dirección al hacer la segunda cara. La rutina de las líneas toma las marcas del juego por un dibujo, se sale de la pantalla y de ahí el error.

## Cómo arreglarlo

En un emulador, con la segunda parte ya cargada, basta con escribir en la memoria:

| Dirección | Valores |
|---|---|
| 0xF976 | 3B C8 |

Las pantallas, los GIF y la solución de la segunda parte están hechos así. Con esos dos bytes se juega hasta el final.

## Es así de origen

Hemos mirado otra copia de la misma edición, en .cas, y un disco hecho a partir de ella: traen los mismos siete bytes. La reedición de IBSA lleva otro intérprete, que no necesita ese arreglo y espera la tecla por su cuenta. Eso lo hemos leído; no lo hemos jugado.

Tampoco lo hemos probado en un MSX de verdad.
