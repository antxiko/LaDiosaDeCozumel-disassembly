# Segunda parte: el mapa

**Pulsa en una localidad para ir a ella**, y luego en sus salidas para moverte por el juego. En naranja, los pasos que piden algo; de puntos, los que no tienen vuelta.

<style>
.mapa{overflow:auto;border:1px solid #333;background:#07070c;max-height:560px}
.mapa .plano{position:relative}
.mapa svg{position:absolute;left:0;top:0}
.mapa a{position:absolute;width:128px;font-size:11px;line-height:1.25;text-align:center;text-decoration:none;color:#cfcfe6;background:#07070c}
.mapa img{display:block;width:128px;height:60px;border:2px solid #444;margin:0;image-rendering:pixelated}
.mapa a:hover img,.mapa a.aqui img{border-color:#ffd75f}
.mapa a.aqui{color:#ffd75f}
.sitio{border-top:1px solid #333;padding:14px 0}
.sitio img{width:512px;max-width:100%;image-rendering:pixelated}
.sitio .trad{color:#9a9ab4;font-style:italic}
.sitio .salidas a{display:inline-block;border:1px solid #555;padding:4px 10px;margin:3px 6px 3px 0;text-decoration:none}
.uno .sitio{display:none}
.uno .sitio.ver{display:block}
</style>
<div class="mapa" id="mapa-b"><div class="plano" style="width:1504px;height:1048px">
<svg width="1504" height="1048"><line x1="1086" y1="160" x2="750" y2="160" stroke="#b8862f" stroke-width="3"/><line x1="750" y1="276" x2="750" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="276" x2="918" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="276" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="276" x2="1086" y2="160" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="276" x2="918" y2="624" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="918" y1="392" x2="1086" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="392" x2="1086" y2="160" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="1086" y1="508" x2="1254" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="508" x2="1086" y2="160" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="1254" y1="624" x2="1254" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="624" x2="1086" y2="160" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="1254" y1="740" x2="1254" y2="856" stroke="#b8862f" stroke-width="3"/><line x1="1254" y1="856" x2="1422" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="856" x2="1086" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="856" x2="1422" y2="972" stroke="#b8862f" stroke-width="3"/><line x1="918" y1="624" x2="750" y2="160" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="918" y1="624" x2="414" y2="508" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="78" y1="508" x2="78" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="508" x2="1086" y2="160" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="508" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="508" x2="414" y2="624" stroke="#b8862f" stroke-width="3"/><line x1="78" y1="624" x2="78" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="624" x2="582" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="624" x2="414" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="624" x2="1086" y2="160" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="78" y1="740" x2="246" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="740" x2="1086" y2="160" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="246" y1="740" x2="414" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="582" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="414" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="856" x2="1086" y2="160" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="856" x2="414" y2="972" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="972" x2="582" y2="972" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="392" x2="1086" y2="160" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="392" x2="582" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="392" x2="918" y2="624" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="44" x2="750" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="44" x2="1086" y2="160" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/></svg>
<a href="#b29" style="left:1022px;top:130px"><img src="../imagenes/loc_b_29.png" alt="En la selva">29. En la selva</a>
<a href="#b30" style="left:686px;top:246px"><img src="../imagenes/loc_b_30.png" alt="Bifurcación">30. Bifurcación</a>
<a href="#b31" style="left:854px;top:362px"><img src="../imagenes/loc_b_31.png" alt="Senda tortuosa">31. Senda tortuosa</a>
<a href="#b32" style="left:1022px;top:478px"><img src="../imagenes/loc_b_32.png" alt="Senda: los charcos">32. Senda: los charcos</a>
<a href="#b33" style="left:1190px;top:594px"><img src="../imagenes/loc_b_33.png" alt="Senda: el calor">33. Senda: el calor</a>
<a href="#b34" style="left:1190px;top:710px"><img src="../imagenes/loc_b_34.png" alt="Frente al templo">34. Frente al templo</a>
<a href="#b35" style="left:1190px;top:826px"><img src="../imagenes/loc_b_35.png" alt="Pórtico interior">35. Pórtico interior</a>
<a href="#b36" style="left:1022px;top:826px"><img src="../imagenes/loc_b_36.png" alt="Ala oeste">36. Ala oeste</a>
<a href="#b37" style="left:1358px;top:826px"><img src="../imagenes/loc_b_37.png" alt="Ala este">37. Ala este</a>
<a href="#b38" style="left:1358px;top:942px"><img src="../imagenes/loc_b_38.png" alt="El sepulcro">38. El sepulcro</a>
<a href="#b39" style="left:854px;top:594px"><img src="../imagenes/loc_b_39.png" alt="La Diosa">39. La Diosa</a>
<a href="#b40" style="left:14px;top:478px"><img src="../imagenes/loc_b_40.png" alt="Despacho de Big Turk">40. Despacho de Big Turk</a>
<a href="#b41" style="left:350px;top:478px"><img src="../imagenes/loc_b_41.png" alt="Cerca del Cedral">41. Cerca del Cedral</a>
<a href="#b42" style="left:14px;top:594px"><img src="../imagenes/loc_b_42.png" alt="Salón">42. Salón</a>
<a href="#b43" style="left:350px;top:594px"><img src="../imagenes/loc_b_43.png" alt="Entrada al Cedral">43. Entrada al Cedral</a>
<a href="#b44" style="left:518px;top:594px"><img src="../imagenes/loc_b_44.png" alt="El porche">44. El porche</a>
<a href="#b45" style="left:14px;top:710px"><img src="../imagenes/loc_b_45.png" alt="Patio de la hacienda">45. Patio de la hacienda</a>
<a href="#b46" style="left:182px;top:710px"><img src="../imagenes/loc_b_46.png" alt="Camino a la hacienda">46. Camino a la hacienda</a>
<a href="#b47" style="left:350px;top:710px"><img src="../imagenes/loc_b_47.png" alt="Calle del Cedral">47. Calle del Cedral</a>
<a href="#b48" style="left:518px;top:710px"><img src="../imagenes/loc_b_48.png" alt="Casa del dueño del barco">48. Casa del dueño del barco</a>
<a href="#b49" style="left:350px;top:826px"><img src="../imagenes/loc_b_49.png" alt="Final de la calle">49. Final de la calle</a>
<a href="#b50" style="left:350px;top:942px"><img src="../imagenes/loc_b_50.png" alt="Embarcadero del Cedral">50. Embarcadero del Cedral</a>
<a href="#b51" style="left:518px;top:942px"><img src="../imagenes/loc_b_51.png" alt="La Yucatana">51. La Yucatana</a>
<a href="#b52" style="left:518px;top:362px"><img src="../imagenes/loc_b_52.png" alt="Camino al Cedral">52. Camino al Cedral</a>
<a href="#b53" style="left:686px;top:14px"><img src="../imagenes/loc_b_53.png" alt="Camino del sur">53. Camino del sur</a>
<a href="#b54" style="left:518px;top:246px"><img src="../imagenes/loc_b_54.png" alt="Encima del árbol">54. Encima del árbol</a>
<a href="#b55" style="left:686px;top:130px"><img src="../imagenes/loc_b_55.png" alt="Al lado de la roca">55. Al lado de la roca</a>
</div></div>
<p><button id="todas-b" hidden data-una="Ver una sola pantalla" data-todas="Ver todas las pantallas">Ver todas las pantallas</button></p>
<div id="sitios-b">
<div class="sitio" id="b29"><p><strong>29. En la selva</strong></p>
<p><img src="../imagenes/loc_b_29.png" alt="En la selva"></p>
<p>Estás perdido en la selva</p>
<p class="salidas"><a href="#b55">En cualquier dirección: Al lado de la roca</a> <em>(tras unos turnos: ahí o a donde estabas, al azar)</em></p>
</div>
<div class="sitio" id="b30"><p><strong>30. Bifurcación</strong></p>
<p><img src="../imagenes/loc_b_30.png" alt="Bifurcación"></p>
<p>Llegas a una bifurcación en medio de la lujuriosa selva. Al norte queda San Marcos, hacia el suroeste parte el camino a El Cedral y al sureste se interna en la maleza un pequeño sendero</p>
<p>Aquí hay: un collar de Uaxactun (bajo las hojas, después del templo).</p>
<p class="salidas"><a href="#b55">Norte: Al lado de la roca</a><br><a href="#b31">Sureste: Senda tortuosa</a><br><a href="#b52">Suroeste: Camino al Cedral</a><br><a href="#b29">Este: En la selva</a><br><a href="#b29">Oeste: En la selva</a><br><a href="#b29">Sur: En la selva</a><br><a href="#b39">Norte: La Diosa</a> <em>(después del templo, sin el collar de Palenque puesto)</em></p>
</div>
<div class="sitio" id="b31"><p><strong>31. Senda tortuosa</strong></p>
<p><img src="../imagenes/loc_b_31.png" alt="Senda tortuosa"></p>
<p>El sendero, estrecho y retorcido, está casi invadido por la selva. Un olor a madera húmeda y en descomposición impregna el ambiente. Hace mucho calor</p>
<p>Aquí hay: un collar de Yaxchilán (cavando, después del templo).</p>
<p class="salidas"><a href="#b30">Noroeste: Bifurcación</a><br><a href="#b32">Sureste: Senda: los charcos</a><br><a href="#b29">Sur: En la selva</a><br><a href="#b29">Norte: En la selva</a><br><a href="#b29">Este: En la selva</a><br><a href="#b29">Oeste: En la selva</a></p>
</div>
<div class="sitio" id="b32"><p><strong>32. Senda: los charcos</strong></p>
<p><img src="../imagenes/loc_b_32.png" alt="Senda: los charcos"></p>
<p>Continúas en el estrechísimo sendero de la selva tropical, sólo acompañado por el canto de desconocidos pájaros. El suelo está cubierto de pegajosos charcos de lodo</p>
<p>Aquí hay: un collar de Bonampak (en un charco, después del templo).</p>
<p class="salidas"><a href="#b33">Sureste: Senda: el calor</a><br><a href="#b31">Noroeste: Senda tortuosa</a><br><a href="#b29">Sur: En la selva</a><br><a href="#b29">Norte: En la selva</a><br><a href="#b29">Este: En la selva</a><br><a href="#b29">Oeste: En la selva</a></p>
</div>
<div class="sitio" id="b33"><p><strong>33. Senda: el calor</strong></p>
<p><img src="../imagenes/loc_b_33.png" alt="Senda: el calor"></p>
<p>El calor es sofocante y la vegetación casi obstruye el camino. Es muy difícil avanzar. Ruidos de todas clases de bichos llenan el ambiente</p>
<p class="salidas"><a href="#b34">Sur: Frente al templo</a><br><a href="#b32">Noroeste: Senda: los charcos</a><br><a href="#b29">Norte: En la selva</a><br><a href="#b29">Este: En la selva</a><br><a href="#b29">Oeste: En la selva</a></p>
</div>
<div class="sitio" id="b34"><p><strong>34. Frente al templo</strong></p>
<p><img src="../imagenes/loc_b_34.png" alt="Frente al templo"></p>
<p>El estrecho sendero termina en un amplio claro rodeado por la selva. Frente a ti, y armonizando perfectamente con su entorno, se encuentra un templete Maya</p>
<p class="salidas"><a href="#b33">Norte: Senda: el calor</a><br><a href="#b35">Sur: Pórtico interior</a> <em>(después de DECIR &quot;IX CHELL&quot;)</em></p>
</div>
<div class="sitio" id="b35"><p><strong>35. Pórtico interior</strong></p>
<p><img src="../imagenes/loc_b_35.png" alt="Pórtico interior"></p>
<p>En el pórtico interior hay una suave penumbra, el techo es bastante bajo y muy deteriorado. A ambos lados, oscuras entradas presagian misterio</p>
<p class="salidas"><a href="#b34">Norte: Frente al templo</a> <em>(con el campo de fuerza quitado)</em><br><a href="#b37">Este: Ala este</a><br><a href="#b36">Oeste: Ala oeste</a></p>
</div>
<div class="sitio" id="b36"><p><strong>36. Ala oeste</strong></p>
<p><img src="../imagenes/loc_b_36.png" alt="Ala oeste"></p>
<p>La mortecina luz crea sombras fantasmagóricas en las húmedas paredes de la cámara. Hay un altar central y varios cascotes</p>
<p class="salidas"><a href="#b35">Este: Pórtico interior</a></p>
</div>
<div class="sitio" id="b37"><p><strong>37. Ala este</strong></p>
<p><img src="../imagenes/loc_b_37.png" alt="Ala este"></p>
<p>La parpadeante luz te deja ver una estancia presidida por una tumba</p>
<p class="salidas"><a href="#b35">Oeste: Pórtico interior</a><br><a href="#b38">Bajar a la tumba: El sepulcro</a> <em>(con la losa rota y la piedra del altar apretada)</em></p>
</div>
<div class="sitio" id="b38"><p><strong>38. El sepulcro</strong></p>
<p><img src="../imagenes/loc_b_38.png" alt="El sepulcro"></p>
<p>La cámara sepulcral alberga el cuerpo incorrupto de la Diosa del Amor</p>
<p>Aquí hay: un frasco (te lo da Zyanya), una figurilla de Jade (a los pies de la momia).</p>
<p class="salidas"><a href="#b37">Subir: Ala este</a> <em>(con los ojos de la diosa cerrados)</em></p>
</div>
<div class="sitio" id="b39"><p><strong>39. La Diosa</strong></p>
<p><img src="../imagenes/loc_b_39.png" alt="La Diosa"></p>
<p>Miras fijamente a la hermosa cara de la diosa. Con una dulce sonrisa, ella te pregunta: &quot;¿Quieres volver o te alejas de mi?&quot;</p>
<p class="salidas"><a href="#b55">Decir que no: Al lado de la roca</a> <em>(si ibas al norte)</em><br><a href="#b41">Decir que no: Cerca del Cedral</a> <em>(si ibas al sur)</em></p>
</div>
<div class="sitio" id="b40"><p><strong>40. Despacho de Big Turk</strong></p>
<p><img src="../imagenes/loc_b_40.png" alt="Despacho de Big Turk"></p>
<p>Te encuentras en el despacho del contrabandista Big Turk. Lo tiene bien decorado gracias a sus ilícitas ganancias</p>
<p class="salidas"><a href="#b42">Sur: Salón</a></p>
</div>
<div class="sitio" id="b41"><p><strong>41. Cerca del Cedral</strong></p>
<p><img src="../imagenes/loc_b_41.png" alt="Cerca del Cedral"></p>
<p>El camino principal de la isla está solitario. Pero entre el murmullo de las hojas de los frondosos árboles y el canto de las abundantes aves te llegan ruidos de un lugar habitado</p>
<p>Aquí hay: un collar de Uxmal (bajo las piedras, después del templo).</p>
<p class="salidas"><a href="#b29">Norte: En la selva</a><br><a href="#b52">Noreste: Camino al Cedral</a><br><a href="#b29">Este: En la selva</a><br><a href="#b43">Sur: Entrada al Cedral</a> <em>(con el recuerdo de la diosa roto, si has salido del templo)</em><br><a href="#b29">Oeste: En la selva</a></p>
</div>
<div class="sitio" id="b42"><p><strong>42. Salón</strong></p>
<p><img src="../imagenes/loc_b_42.png" alt="Salón"></p>
<p>Estás en el gran salón de la casa, cerca a un gran aparador. La puerta que conduce al despacho queda al norte</p>
<p>Aquí hay: un cajón.</p>
<p class="salidas"><a href="#b40">Norte: Despacho de Big Turk</a> <em>(cuando Ratso te abre)</em><br><a href="#b45">Sur: Patio de la hacienda</a></p>
</div>
<div class="sitio" id="b43"><p><strong>43. Entrada al Cedral</strong></p>
<p><img src="../imagenes/loc_b_43.png" alt="Entrada al Cedral"></p>
<p>Estás en la calle de entrada a El Cedral, que se prolonga hacia el sur. Al norte queda el camino de la selva. Al este queda el porche de una casa</p>
<p class="salidas"><a href="#b41">Norte: Cerca del Cedral</a><br><a href="#b44">Este: El porche</a><br><a href="#b47">Sur: Calle del Cedral</a><br><a href="#b29">Oeste: En la selva</a></p>
</div>
<div class="sitio" id="b44"><p><strong>44. El porche</strong></p>
<p><img src="../imagenes/loc_b_44.png" alt="El porche"></p>
<p>Estás en el porche de la más alejada casa del pueblo. Ventanas y puerta están firmemente cerradas</p>
<p>Aquí hay: una jaula (te la da el borracho), un loro (dentro de la jaula).</p>
<p class="salidas"><a href="#b43">Oeste: Entrada al Cedral</a></p>
</div>
<div class="sitio" id="b45"><p><strong>45. Patio de la hacienda</strong></p>
<p><img src="../imagenes/loc_b_45.png" alt="Patio de la hacienda"></p>
<p>En realidad, el patio de la hacienda sirve de lugar de reunión para los matones que protegen al propietario y a sus turbios negocios</p>
<p class="salidas"><a href="#b42">Norte: Salón</a> <em>(si el matón se va: 20 pesos, o &quot;TEMPLO&quot; y &quot;DIGO IX CHELL&quot;)</em><br><a href="#b46">Este: Camino a la hacienda</a></p>
</div>
<div class="sitio" id="b46"><p><strong>46. Camino a la hacienda</strong></p>
<p><img src="../imagenes/loc_b_46.png" alt="Camino a la hacienda"></p>
<p>El camino vecinal comunica el pueblo con la hacienda de uno de los hombres más ricos de Cozumel</p>
<p class="salidas"><a href="#b29">Norte: En la selva</a><br><a href="#b47">Este: Calle del Cedral</a><br><a href="#b29">Sur: En la selva</a><br><a href="#b45">Oeste: Patio de la hacienda</a></p>
</div>
<div class="sitio" id="b47"><p><strong>47. Calle del Cedral</strong></p>
<p><img src="../imagenes/loc_b_47.png" alt="Calle del Cedral"></p>
<p>El Cedral es un pueblo donde se respira un aire de actividad, aventura y comercio ilegal. Desde ésta parte de la calle sale un camino hacia el Oeste</p>
<p class="salidas"><a href="#b43">Norte: Entrada al Cedral</a><br><a href="#b48">Este: Casa del dueño del barco</a><br><a href="#b49">Sur: Final de la calle</a><br><a href="#b46">Oeste: Camino a la hacienda</a></p>
</div>
<div class="sitio" id="b48"><p><strong>48. Casa del dueño del barco</strong></p>
<p><img src="../imagenes/loc_b_48.png" alt="Casa del dueño del barco"></p>
<p>Entras en la casa del dueño del barco. Las decoradas paredes hablan de una vida dedicada al mar</p>
<p>Aquí hay: un papel (el contrato: 250 pesos).</p>
<p class="salidas"><a href="#b47">Oeste: Calle del Cedral</a></p>
</div>
<div class="sitio" id="b49"><p><strong>49. Final de la calle</strong></p>
<p><img src="../imagenes/loc_b_49.png" alt="Final de la calle"></p>
<p>Estás al final de la calle central, muy cerca oyes el ruido del mar</p>
<p>Aquí hay: un cascabel.</p>
<p class="salidas"><a href="#b47">Norte: Calle del Cedral</a><br><a href="#b29">Este: En la selva</a><br><a href="#b50">Sur: Embarcadero del Cedral</a><br><a href="#b29">Oeste: En la selva</a></p>
</div>
<div class="sitio" id="b50"><p><strong>50. Embarcadero del Cedral</strong></p>
<p><img src="../imagenes/loc_b_50.png" alt="Embarcadero del Cedral"></p>
<p>El embarcadero del Cedral está limpio y bien cuidado. El mar está tranquilo y a lo lejos se ven barcas de pesca</p>
<p class="salidas"><a href="#b49">Norte: Final de la calle</a><br><a href="#b51">Subir al barco: La Yucatana</a> <em>(si es La Yucatana y llevas el contrato)</em></p>
</div>
<div class="sitio" id="b51"><p><strong>51. La Yucatana</strong></p>
<p><img src="../imagenes/loc_b_51.png" alt="La Yucatana"></p>
<p>Estás, por fin, en la barca Yucatana, con el loro Kuill. Fatigado te adormeces mientras te diriges hacia nuevas aventuras...</p>
</div>
<div class="sitio" id="b52"><p><strong>52. Camino al Cedral</strong></p>
<p><img src="../imagenes/loc_b_52.png" alt="Camino al Cedral"></p>
<p>Estás en el camino del Cedral, rodeado de altos árboles y una seca masa de arbustos y malezas</p>
<p class="salidas"><a href="#b30">Noreste: Bifurcación</a><br><a href="#b29">Sur: En la selva</a><br><a href="#b29">Norte: En la selva</a><br><a href="#b29">Este: En la selva</a><br><a href="#b29">Oeste: En la selva</a><br><a href="#b41">Suroeste: Cerca del Cedral</a><br><a href="#b54">Subir al árbol: Encima del árbol</a> <em>(después del templo)</em><br><a href="#b39">Suroeste: La Diosa</a> <em>(después del templo, sin el collar de Palenque puesto)</em></p>
</div>
<div class="sitio" id="b53"><p><strong>53. Camino del sur</strong></p>
<p><img src="../imagenes/loc_b_53.png" alt="Camino del sur"></p>
<p>Estás en el camino que comunica San Marcos con el sur de la isla</p>
<p><em>Al norte está la primera parte: el juego graba la posición.</em></p>
<p class="salidas"><a href="#b55">Sur: Al lado de la roca</a><br><a href="#b29">Oeste: En la selva</a><br><a href="#b29">Este: En la selva</a></p>
</div>
<div class="sitio" id="b54"><p><strong>54. Encima del árbol</strong></p>
<p><img src="../imagenes/loc_b_54.png" alt="Encima del árbol"></p>
<p>Desde lo alto del árbol puedes ver el pueblo de El Cedral al sur</p>
<p>Aquí hay: un collar de Palenque.</p>
<p class="salidas"><a href="#b52">Bajar: Camino al Cedral</a></p>
</div>
<div class="sitio" id="b55"><p><strong>55. Al lado de la roca</strong></p>
<p><img src="../imagenes/loc_b_55.png" alt="Al lado de la roca"></p>
<p>Esta zona del camino tiene un aire tétrico y sombrío, debido a la gran roca que domina el paisaje</p>
<p class="salidas"><a href="#b30">Sur: Bifurcación</a><br><a href="#b29">Oeste: En la selva</a><br><a href="#b53">Norte: Camino del sur</a><br><a href="#b29">Este: En la selva</a></p>
</div>
</div>
<script>
(function(){
var c=document.getElementById('sitios-b'),m=document.getElementById('mapa-b'),b=document.getElementById('todas-b');
function ver(id,mueve){
var s=document.getElementById(id);if(!s||s.parentNode!==c)return false;
c.querySelectorAll('.sitio').forEach(function(x){x.classList.toggle('ver',x===s)});
m.querySelectorAll('a').forEach(function(a){var k=a.getAttribute('href')==='#'+id;a.classList.toggle('aqui',k);
if(k){m.scrollTo({left:a.offsetLeft-m.clientWidth/2+64,top:a.offsetTop-m.clientHeight/2+40,behavior:'smooth'})}});
if(mueve)history.replaceState(null,'','#'+id);
return true}
c.classList.add('uno');b.hidden=false;
b.addEventListener('click',function(){c.classList.toggle('uno');b.textContent=c.classList.contains('uno')?b.dataset.todas:b.dataset.una});
document.addEventListener('click',function(e){var a=e.target.closest('a[href^="#b"]');if(a&&c.classList.contains('uno')&&ver(a.getAttribute('href').slice(1),true))e.preventDefault()});
if(!ver(location.hash.slice(1),false))ver('b53',false);
})();
</script>

Las pantallas están sacadas con la cinta [arreglada](LA-CINTA-ROTA.html).

## El sepulcro

![de la tumba a la diosa](../imagenes/la_diosa.gif)
