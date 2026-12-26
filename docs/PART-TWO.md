# Part two: the map

**Click on a place to go there**, then on its ways out to move around the game. In orange, the steps that ask for something; dotted, the ones with no way back. The original text comes first, then the translation.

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
<a href="#b29" style="left:1022px;top:130px"><img src="imagenes/loc_b_29.png" alt="In the jungle">29. In the jungle</a>
<a href="#b30" style="left:686px;top:246px"><img src="imagenes/loc_b_30.png" alt="Fork">30. Fork</a>
<a href="#b31" style="left:854px;top:362px"><img src="imagenes/loc_b_31.png" alt="Winding path">31. Winding path</a>
<a href="#b32" style="left:1022px;top:478px"><img src="imagenes/loc_b_32.png" alt="Path: the puddles">32. Path: the puddles</a>
<a href="#b33" style="left:1190px;top:594px"><img src="imagenes/loc_b_33.png" alt="Path: the heat">33. Path: the heat</a>
<a href="#b34" style="left:1190px;top:710px"><img src="imagenes/loc_b_34.png" alt="Facing the temple">34. Facing the temple</a>
<a href="#b35" style="left:1190px;top:826px"><img src="imagenes/loc_b_35.png" alt="Inner portico">35. Inner portico</a>
<a href="#b36" style="left:1022px;top:826px"><img src="imagenes/loc_b_36.png" alt="West wing">36. West wing</a>
<a href="#b37" style="left:1358px;top:826px"><img src="imagenes/loc_b_37.png" alt="East wing">37. East wing</a>
<a href="#b38" style="left:1358px;top:942px"><img src="imagenes/loc_b_38.png" alt="The sepulchre">38. The sepulchre</a>
<a href="#b39" style="left:854px;top:594px"><img src="imagenes/loc_b_39.png" alt="The Goddess">39. The Goddess</a>
<a href="#b40" style="left:14px;top:478px"><img src="imagenes/loc_b_40.png" alt="Big Turk&#x27;s office">40. Big Turk&#x27;s office</a>
<a href="#b41" style="left:350px;top:478px"><img src="imagenes/loc_b_41.png" alt="Near El Cedral">41. Near El Cedral</a>
<a href="#b42" style="left:14px;top:594px"><img src="imagenes/loc_b_42.png" alt="Living room">42. Living room</a>
<a href="#b43" style="left:350px;top:594px"><img src="imagenes/loc_b_43.png" alt="Entrance to El Cedral">43. Entrance to El Cedral</a>
<a href="#b44" style="left:518px;top:594px"><img src="imagenes/loc_b_44.png" alt="The porch">44. The porch</a>
<a href="#b45" style="left:14px;top:710px"><img src="imagenes/loc_b_45.png" alt="Courtyard of the estate">45. Courtyard of the estate</a>
<a href="#b46" style="left:182px;top:710px"><img src="imagenes/loc_b_46.png" alt="Road to the estate">46. Road to the estate</a>
<a href="#b47" style="left:350px;top:710px"><img src="imagenes/loc_b_47.png" alt="Street of El Cedral">47. Street of El Cedral</a>
<a href="#b48" style="left:518px;top:710px"><img src="imagenes/loc_b_48.png" alt="The boat owner&#x27;s house">48. The boat owner&#x27;s house</a>
<a href="#b49" style="left:350px;top:826px"><img src="imagenes/loc_b_49.png" alt="End of the street">49. End of the street</a>
<a href="#b50" style="left:350px;top:942px"><img src="imagenes/loc_b_50.png" alt="El Cedral jetty">50. El Cedral jetty</a>
<a href="#b51" style="left:518px;top:942px"><img src="imagenes/loc_b_51.png" alt="La Yucatana">51. La Yucatana</a>
<a href="#b52" style="left:518px;top:362px"><img src="imagenes/loc_b_52.png" alt="Road to El Cedral">52. Road to El Cedral</a>
<a href="#b53" style="left:686px;top:14px"><img src="imagenes/loc_b_53.png" alt="South road">53. South road</a>
<a href="#b54" style="left:518px;top:246px"><img src="imagenes/loc_b_54.png" alt="Up the tree">54. Up the tree</a>
<a href="#b55" style="left:686px;top:130px"><img src="imagenes/loc_b_55.png" alt="By the rock">55. By the rock</a>
</div></div>
<p><button id="todas-b" hidden data-una="See a single screen" data-todas="See all the screens">See all the screens</button></p>
<div id="sitios-b">
<div class="sitio" id="b29"><p><strong>29. In the jungle</strong></p>
<p><img src="imagenes/loc_b_29.png" alt="In the jungle"></p>
<p>Estás perdido en la selva</p>
<p class="trad">You are lost in the jungle.</p>
<p class="salidas"><a href="#b55">In any direction: By the rock</a> <em>(after a few turns: there or back where you were, at random)</em></p>
</div>
<div class="sitio" id="b30"><p><strong>30. Fork</strong></p>
<p><img src="imagenes/loc_b_30.png" alt="Fork"></p>
<p>Llegas a una bifurcación en medio de la lujuriosa selva. Al norte queda San Marcos, hacia el suroeste parte el camino a El Cedral y al sureste se interna en la maleza un pequeño sendero</p>
<p class="trad">You reach a fork in the middle of the luxuriant jungle. To the north lies San Marcos, the road to El Cedral leaves to the southwest, and to the southeast a small path goes into the undergrowth.</p>
<p>Here you find: a Uaxactun necklace (under the leaves, after the temple).</p>
<p class="salidas"><a href="#b55">North: By the rock</a><br><a href="#b31">Southeast: Winding path</a><br><a href="#b52">Southwest: Road to El Cedral</a><br><a href="#b29">East: In the jungle</a><br><a href="#b29">West: In the jungle</a><br><a href="#b29">South: In the jungle</a><br><a href="#b39">North: The Goddess</a> <em>(after the temple, without the Palenque necklace on)</em></p>
</div>
<div class="sitio" id="b31"><p><strong>31. Winding path</strong></p>
<p><img src="imagenes/loc_b_31.png" alt="Winding path"></p>
<p>El sendero, estrecho y retorcido, está casi invadido por la selva. Un olor a madera húmeda y en descomposición impregna el ambiente. Hace mucho calor</p>
<p class="trad">The path, narrow and twisting, is almost overrun by the jungle. A smell of damp, rotting wood fills the air. It is very hot.</p>
<p>Here you find: a Yaxchilán necklace (by digging, after the temple).</p>
<p class="salidas"><a href="#b30">Northwest: Fork</a><br><a href="#b32">Southeast: Path: the puddles</a><br><a href="#b29">South: In the jungle</a><br><a href="#b29">North: In the jungle</a><br><a href="#b29">East: In the jungle</a><br><a href="#b29">West: In the jungle</a></p>
</div>
<div class="sitio" id="b32"><p><strong>32. Path: the puddles</strong></p>
<p><img src="imagenes/loc_b_32.png" alt="Path: the puddles"></p>
<p>Continúas en el estrechísimo sendero de la selva tropical, sólo acompañado por el canto de desconocidos pájaros. El suelo está cubierto de pegajosos charcos de lodo</p>
<p class="trad">You are still on the very narrow path of the tropical jungle, with only the song of unknown birds for company. The ground is covered with sticky puddles of mud.</p>
<p>Here you find: a Bonampak necklace (in a puddle, after the temple).</p>
<p class="salidas"><a href="#b33">Southeast: Path: the heat</a><br><a href="#b31">Northwest: Winding path</a><br><a href="#b29">South: In the jungle</a><br><a href="#b29">North: In the jungle</a><br><a href="#b29">East: In the jungle</a><br><a href="#b29">West: In the jungle</a></p>
</div>
<div class="sitio" id="b33"><p><strong>33. Path: the heat</strong></p>
<p><img src="imagenes/loc_b_33.png" alt="Path: the heat"></p>
<p>El calor es sofocante y la vegetación casi obstruye el camino. Es muy difícil avanzar. Ruidos de todas clases de bichos llenan el ambiente</p>
<p class="trad">The heat is stifling and the vegetation almost blocks the way. It is very hard to move forward. Noises of every kind of creature fill the air.</p>
<p class="salidas"><a href="#b34">South: Facing the temple</a><br><a href="#b32">Northwest: Path: the puddles</a><br><a href="#b29">North: In the jungle</a><br><a href="#b29">East: In the jungle</a><br><a href="#b29">West: In the jungle</a></p>
</div>
<div class="sitio" id="b34"><p><strong>34. Facing the temple</strong></p>
<p><img src="imagenes/loc_b_34.png" alt="Facing the temple"></p>
<p>El estrecho sendero termina en un amplio claro rodeado por la selva. Frente a ti, y armonizando perfectamente con su entorno, se encuentra un templete Maya</p>
<p class="trad">The narrow path ends in a wide clearing surrounded by the jungle. In front of you, blending perfectly with its surroundings, stands a small Mayan temple.</p>
<p class="salidas"><a href="#b33">North: Path: the heat</a><br><a href="#b35">South: Inner portico</a> <em>(after DECIR &quot;IX CHELL&quot;)</em></p>
</div>
<div class="sitio" id="b35"><p><strong>35. Inner portico</strong></p>
<p><img src="imagenes/loc_b_35.png" alt="Inner portico"></p>
<p>En el pórtico interior hay una suave penumbra, el techo es bastante bajo y muy deteriorado. A ambos lados, oscuras entradas presagian misterio</p>
<p class="trad">In the inner portico there is a soft half-light; the ceiling is rather low and badly damaged. On both sides, dark entrances hint at mystery.</p>
<p class="salidas"><a href="#b34">North: Facing the temple</a> <em>(with the force field off)</em><br><a href="#b37">East: East wing</a><br><a href="#b36">West: West wing</a></p>
</div>
<div class="sitio" id="b36"><p><strong>36. West wing</strong></p>
<p><img src="imagenes/loc_b_36.png" alt="West wing"></p>
<p>La mortecina luz crea sombras fantasmagóricas en las húmedas paredes de la cámara. Hay un altar central y varios cascotes</p>
<p class="trad">The dying light makes ghostly shadows on the damp walls of the chamber. There is a central altar and some rubble.</p>
<p class="salidas"><a href="#b35">East: Inner portico</a></p>
</div>
<div class="sitio" id="b37"><p><strong>37. East wing</strong></p>
<p><img src="imagenes/loc_b_37.png" alt="East wing"></p>
<p>La parpadeante luz te deja ver una estancia presidida por una tumba</p>
<p class="trad">The flickering light shows you a room presided over by a tomb.</p>
<p class="salidas"><a href="#b35">West: Inner portico</a><br><a href="#b38">Go down into the tomb: The sepulchre</a> <em>(with the slab broken and the altar stone pressed)</em></p>
</div>
<div class="sitio" id="b38"><p><strong>38. The sepulchre</strong></p>
<p><img src="imagenes/loc_b_38.png" alt="The sepulchre"></p>
<p>La cámara sepulcral alberga el cuerpo incorrupto de la Diosa del Amor</p>
<p class="trad">The burial chamber holds the uncorrupted body of the Goddess of Love.</p>
<p>Here you find: a glass (Zyanya gives it to you), a jade figurine (at the feet of the mummy).</p>
<p class="salidas"><a href="#b37">Up: East wing</a> <em>(with the goddess&#x27;s eyes closed)</em></p>
</div>
<div class="sitio" id="b39"><p><strong>39. The Goddess</strong></p>
<p><img src="imagenes/loc_b_39.png" alt="The Goddess"></p>
<p>Miras fijamente a la hermosa cara de la diosa. Con una dulce sonrisa, ella te pregunta: &quot;¿Quieres volver o te alejas de mi?&quot;</p>
<p class="trad">You stare at the beautiful face of the goddess. With a sweet smile, she asks you: &quot;Do you want to come back, or are you leaving me?&quot;</p>
<p class="salidas"><a href="#b55">Say no: By the rock</a> <em>(if you were heading north)</em><br><a href="#b41">Say no: Near El Cedral</a> <em>(if you were heading south)</em></p>
</div>
<div class="sitio" id="b40"><p><strong>40. Big Turk&#x27;s office</strong></p>
<p><img src="imagenes/loc_b_40.png" alt="Big Turk&#x27;s office"></p>
<p>Te encuentras en el despacho del contrabandista Big Turk. Lo tiene bien decorado gracias a sus ilícitas ganancias</p>
<p class="trad">You are in the office of the smuggler Big Turk. He has it nicely decorated thanks to his unlawful earnings.</p>
<p class="salidas"><a href="#b42">South: Living room</a></p>
</div>
<div class="sitio" id="b41"><p><strong>41. Near El Cedral</strong></p>
<p><img src="imagenes/loc_b_41.png" alt="Near El Cedral"></p>
<p>El camino principal de la isla está solitario. Pero entre el murmullo de las hojas de los frondosos árboles y el canto de las abundantes aves te llegan ruidos de un lugar habitado</p>
<p class="trad">The main road of the island is deserted. But among the rustling leaves of the leafy trees and the song of the many birds, noises from an inhabited place reach you.</p>
<p>Here you find: an Uxmal necklace (under the stones, after the temple).</p>
<p class="salidas"><a href="#b29">North: In the jungle</a><br><a href="#b52">Northeast: Road to El Cedral</a><br><a href="#b29">East: In the jungle</a><br><a href="#b43">South: Entrance to El Cedral</a> <em>(with the memory of the goddess broken, if you have been in the temple)</em><br><a href="#b29">West: In the jungle</a></p>
</div>
<div class="sitio" id="b42"><p><strong>42. Living room</strong></p>
<p><img src="imagenes/loc_b_42.png" alt="Living room"></p>
<p>Estás en el gran salón de la casa, cerca a un gran aparador. La puerta que conduce al despacho queda al norte</p>
<p class="trad">You are in the big living room of the house, near a large sideboard. The door to the office lies to the north.</p>
<p>Here you find: a drawer.</p>
<p class="salidas"><a href="#b40">North: Big Turk&#x27;s office</a> <em>(once Ratso lets you in)</em><br><a href="#b45">South: Courtyard of the estate</a></p>
</div>
<div class="sitio" id="b43"><p><strong>43. Entrance to El Cedral</strong></p>
<p><img src="imagenes/loc_b_43.png" alt="Entrance to El Cedral"></p>
<p>Estás en la calle de entrada a El Cedral, que se prolonga hacia el sur. Al norte queda el camino de la selva. Al este queda el porche de una casa</p>
<p class="trad">You are in the street that leads into El Cedral, which goes on to the south. To the north lies the jungle road. To the east is the porch of a house.</p>
<p class="salidas"><a href="#b41">North: Near El Cedral</a><br><a href="#b44">East: The porch</a><br><a href="#b47">South: Street of El Cedral</a><br><a href="#b29">West: In the jungle</a></p>
</div>
<div class="sitio" id="b44"><p><strong>44. The porch</strong></p>
<p><img src="imagenes/loc_b_44.png" alt="The porch"></p>
<p>Estás en el porche de la más alejada casa del pueblo. Ventanas y puerta están firmemente cerradas</p>
<p class="trad">You are on the porch of the most outlying house in the village. Windows and door are firmly closed.</p>
<p>Here you find: a cage (the drunkard gives it to you), a parrot (inside the cage).</p>
<p class="salidas"><a href="#b43">West: Entrance to El Cedral</a></p>
</div>
<div class="sitio" id="b45"><p><strong>45. Courtyard of the estate</strong></p>
<p><img src="imagenes/loc_b_45.png" alt="Courtyard of the estate"></p>
<p>En realidad, el patio de la hacienda sirve de lugar de reunión para los matones que protegen al propietario y a sus turbios negocios</p>
<p class="trad">In fact, the courtyard of the estate is the meeting place of the thugs who protect the owner and his shady business.</p>
<p class="salidas"><a href="#b42">North: Living room</a> <em>(if the thug leaves: 20 pesos, or &quot;TEMPLO&quot; and &quot;DIGO IX CHELL&quot;)</em><br><a href="#b46">East: Road to the estate</a></p>
</div>
<div class="sitio" id="b46"><p><strong>46. Road to the estate</strong></p>
<p><img src="imagenes/loc_b_46.png" alt="Road to the estate"></p>
<p>El camino vecinal comunica el pueblo con la hacienda de uno de los hombres más ricos de Cozumel</p>
<p class="trad">The country road links the village with the estate of one of the richest men in Cozumel.</p>
<p class="salidas"><a href="#b29">North: In the jungle</a><br><a href="#b47">East: Street of El Cedral</a><br><a href="#b29">South: In the jungle</a><br><a href="#b45">West: Courtyard of the estate</a></p>
</div>
<div class="sitio" id="b47"><p><strong>47. Street of El Cedral</strong></p>
<p><img src="imagenes/loc_b_47.png" alt="Street of El Cedral"></p>
<p>El Cedral es un pueblo donde se respira un aire de actividad, aventura y comercio ilegal. Desde ésta parte de la calle sale un camino hacia el Oeste</p>
<p class="trad">El Cedral is a village with an air of bustle, adventure and illegal trade. From this part of the street a road leads west.</p>
<p class="salidas"><a href="#b43">North: Entrance to El Cedral</a><br><a href="#b48">East: The boat owner&#x27;s house</a><br><a href="#b49">South: End of the street</a><br><a href="#b46">West: Road to the estate</a></p>
</div>
<div class="sitio" id="b48"><p><strong>48. The boat owner&#x27;s house</strong></p>
<p><img src="imagenes/loc_b_48.png" alt="The boat owner&#x27;s house"></p>
<p>Entras en la casa del dueño del barco. Las decoradas paredes hablan de una vida dedicada al mar</p>
<p class="trad">You go into the house of the owner of the boat. The decorated walls speak of a life devoted to the sea.</p>
<p>Here you find: a piece of paper (the contract: 250 pesos).</p>
<p class="salidas"><a href="#b47">West: Street of El Cedral</a></p>
</div>
<div class="sitio" id="b49"><p><strong>49. End of the street</strong></p>
<p><img src="imagenes/loc_b_49.png" alt="End of the street"></p>
<p>Estás al final de la calle central, muy cerca oyes el ruido del mar</p>
<p class="trad">You are at the end of the main street; very close by you hear the noise of the sea.</p>
<p>Here you find: a rattle.</p>
<p class="salidas"><a href="#b47">North: Street of El Cedral</a><br><a href="#b29">East: In the jungle</a><br><a href="#b50">South: El Cedral jetty</a><br><a href="#b29">West: In the jungle</a></p>
</div>
<div class="sitio" id="b50"><p><strong>50. El Cedral jetty</strong></p>
<p><img src="imagenes/loc_b_50.png" alt="El Cedral jetty"></p>
<p>El embarcadero del Cedral está limpio y bien cuidado. El mar está tranquilo y a lo lejos se ven barcas de pesca</p>
<p class="trad">The jetty of El Cedral is clean and well kept. The sea is calm and fishing boats can be seen in the distance.</p>
<p class="salidas"><a href="#b49">North: End of the street</a><br><a href="#b51">Board the boat: La Yucatana</a> <em>(if it is La Yucatana and you carry the contract)</em></p>
</div>
<div class="sitio" id="b51"><p><strong>51. La Yucatana</strong></p>
<p><img src="imagenes/loc_b_51.png" alt="La Yucatana"></p>
<p>Estás, por fin, en la barca Yucatana, con el loro Kuill. Fatigado te adormeces mientras te diriges hacia nuevas aventuras...</p>
<p class="trad">At last you are on the boat Yucatana, with Kuill the parrot. Weary, you doze off as you head for new adventures...</p>
</div>
<div class="sitio" id="b52"><p><strong>52. Road to El Cedral</strong></p>
<p><img src="imagenes/loc_b_52.png" alt="Road to El Cedral"></p>
<p>Estás en el camino del Cedral, rodeado de altos árboles y una seca masa de arbustos y malezas</p>
<p class="trad">You are on the road to El Cedral, surrounded by tall trees and a dry mass of bushes and weeds.</p>
<p class="salidas"><a href="#b30">Northeast: Fork</a><br><a href="#b29">South: In the jungle</a><br><a href="#b29">North: In the jungle</a><br><a href="#b29">East: In the jungle</a><br><a href="#b29">West: In the jungle</a><br><a href="#b41">Southwest: Near El Cedral</a><br><a href="#b54">Climb the tree: Up the tree</a> <em>(after the temple)</em><br><a href="#b39">Southwest: The Goddess</a> <em>(after the temple, without the Palenque necklace on)</em></p>
</div>
<div class="sitio" id="b53"><p><strong>53. South road</strong></p>
<p><img src="imagenes/loc_b_53.png" alt="South road"></p>
<p>Estás en el camino que comunica San Marcos con el sur de la isla</p>
<p class="trad">You are on the road that links San Marcos with the south of the island.</p>
<p><em>To the north lies part one: the game saves your position.</em></p>
<p class="salidas"><a href="#b55">South: By the rock</a><br><a href="#b29">West: In the jungle</a><br><a href="#b29">East: In the jungle</a></p>
</div>
<div class="sitio" id="b54"><p><strong>54. Up the tree</strong></p>
<p><img src="imagenes/loc_b_54.png" alt="Up the tree"></p>
<p>Desde lo alto del árbol puedes ver el pueblo de El Cedral al sur</p>
<p class="trad">From the top of the tree you can see the village of El Cedral to the south.</p>
<p>Here you find: a Palenque necklace.</p>
<p class="salidas"><a href="#b52">Down: Road to El Cedral</a></p>
</div>
<div class="sitio" id="b55"><p><strong>55. By the rock</strong></p>
<p><img src="imagenes/loc_b_55.png" alt="By the rock"></p>
<p>Esta zona del camino tiene un aire tétrico y sombrío, debido a la gran roca que domina el paisaje</p>
<p class="trad">This stretch of the road has a dismal, gloomy air, because of the big rock that dominates the landscape.</p>
<p class="salidas"><a href="#b30">South: Fork</a><br><a href="#b29">West: In the jungle</a><br><a href="#b53">North: South road</a><br><a href="#b29">East: In the jungle</a></p>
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

The screens were made with the tape [mended](THE-BROKEN-TAPE.html).

## The sepulchre

![from the tomb to the goddess](imagenes/la_diosa.gif)
