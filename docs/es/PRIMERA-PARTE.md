# Primera parte: el mapa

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
<div class="mapa" id="mapa-a"><div class="plano" style="width:832px;height:932px">
<svg width="832" height="932"><line x1="414" y1="44" x2="246" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="276" x2="414" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="276" x2="414" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="276" x2="582" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="160" x2="414" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="160" x2="414" y2="44" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="160" x2="582" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="160" x2="414" y2="44" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="160" x2="582" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="392" x2="414" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="392" x2="414" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="508" x2="414" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="508" x2="750" y2="508" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="508" x2="750" y2="856" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="508" x2="414" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="508" x2="246" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="508" x2="78" y2="856" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="78" y1="508" x2="246" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="508" x2="78" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="508" x2="246" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="624" x2="246" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="624" x2="78" y2="856" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="246" y1="624" x2="414" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="624" x2="78" y2="856" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="624" x2="414" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="624" x2="582" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="624" x2="582" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="624" x2="750" y2="624" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="740" x2="414" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="78" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="856" x2="78" y2="856" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/></svg>
<a href="#a4" style="left:350px;top:14px"><img src="../imagenes/loc_a_04.png" alt="Náufrago en el mar">4. Náufrago en el mar</a>
<a href="#a5" style="left:350px;top:246px"><img src="../imagenes/loc_a_05.png" alt="Plaza norte">5. Plaza norte</a>
<a href="#a6" style="left:182px;top:130px"><img src="../imagenes/loc_a_06.png" alt="Playa oeste">6. Playa oeste</a>
<a href="#a7" style="left:350px;top:130px"><img src="../imagenes/loc_a_07.png" alt="Embarcadero">7. Embarcadero</a>
<a href="#a8" style="left:518px;top:130px"><img src="../imagenes/loc_a_08.png" alt="Playa este">8. Playa este</a>
<a href="#a9" style="left:182px;top:362px"><img src="../imagenes/loc_a_09.png" alt="Casa del borracho">9. Casa del borracho</a>
<a href="#a10" style="left:350px;top:362px"><img src="../imagenes/loc_a_10.png" alt="Calle, al norte">10. Calle, al norte</a>
<a href="#a11" style="left:518px;top:246px"><img src="../imagenes/loc_a_11.png" alt="Taberna San Marcos">11. Taberna San Marcos</a>
<a href="#a12" style="left:518px;top:478px"><img src="../imagenes/loc_a_12.png" alt="Iglesia">12. Iglesia</a>
<a href="#a13" style="left:686px;top:478px"><img src="../imagenes/loc_a_13.png" alt="Sacristía">13. Sacristía</a>
<a href="#a14" style="left:350px;top:478px"><img src="../imagenes/loc_a_14.png" alt="Calle, en medio">14. Calle, en medio</a>
<a href="#a15" style="left:14px;top:478px"><img src="../imagenes/loc_a_15.png" alt="Mercado: cacharros">15. Mercado: cacharros</a>
<a href="#a16" style="left:182px;top:478px"><img src="../imagenes/loc_a_16.png" alt="Mercado: frutas">16. Mercado: frutas</a>
<a href="#a17" style="left:14px;top:594px"><img src="../imagenes/loc_a_17.png" alt="Mercado: armas">17. Mercado: armas</a>
<a href="#a18" style="left:182px;top:594px"><img src="../imagenes/loc_a_18.png" alt="Mercado: ropa">18. Mercado: ropa</a>
<a href="#a19" style="left:350px;top:594px"><img src="../imagenes/loc_a_19.png" alt="Calle, al sur">19. Calle, al sur</a>
<a href="#a20" style="left:518px;top:594px"><img src="../imagenes/loc_a_20.png" alt="Recibidor de la escuela">20. Recibidor de la escuela</a>
<a href="#a21" style="left:686px;top:594px"><img src="../imagenes/loc_a_21.png" alt="Despacho del maestro">21. Despacho del maestro</a>
<a href="#a22" style="left:350px;top:710px"><img src="../imagenes/loc_a_22.png" alt="Salida del pueblo">22. Salida del pueblo</a>
<a href="#a23" style="left:518px;top:710px"><img src="../imagenes/loc_a_23.png" alt="Aula vacía">23. Aula vacía</a>
<a href="#a24" style="left:350px;top:826px"><img src="../imagenes/loc_a_24.png" alt="Camino del sur">24. Camino del sur</a>
<a href="#a26" style="left:686px;top:826px"><img src="../imagenes/loc_a_26.png" alt="La cárcel">26. La cárcel</a>
<a href="#a29" style="left:14px;top:826px"><img src="../imagenes/loc_a_29.png" alt="En la selva">29. En la selva</a>
</div></div>
<p><button id="todas-a" hidden data-una="Ver una sola pantalla" data-todas="Ver todas las pantallas">Ver todas las pantallas</button></p>
<div id="sitios-a">
<div class="sitio" id="a4"><p><strong>4. Náufrago en el mar</strong></p>
<p><img src="../imagenes/loc_a_04.png" alt="Náufrago en el mar"></p>
<p>Te encuentras en una situación desesperada, agotado y a merced de las olas del Caribe. Entre la espuma, sólo alcanzas a ver algunas aletas de mal presagio y, a lo lejos, la costa de Cozumel. Es para echarse a llorar</p>
<p class="salidas"><a href="#a6">Nadar a la costa: Playa oeste</a></p>
</div>
<div class="sitio" id="a5"><p><strong>5. Plaza norte</strong></p>
<p><img src="../imagenes/loc_a_05.png" alt="Plaza norte"></p>
<p>San Marcos era el antiguo puerto pesquero de Cozumel. Alrededor de su pequeña plaza se agrupan algunas pobres construcciones. Al norte queda la zona de playas, al este hay una puerta y hacia el sur se extiende el poblacho</p>
<p class="salidas"><a href="#a7">Norte: Embarcadero</a><br><a href="#a10">Sur: Calle, al norte</a><br><a href="#a11">Este: Taberna San Marcos</a></p>
</div>
<div class="sitio" id="a6"><p><strong>6. Playa oeste</strong></p>
<p><img src="../imagenes/loc_a_06.png" alt="Playa oeste"></p>
<p>En la desierta playa sólo se escucha el ruido de las aves marinas y el batir de las olas</p>
<p>Aquí hay: un barril (llega con la marea, al sexto turno), un paquete (dentro del barril).</p>
<p class="salidas"><a href="#a4">Norte: Náufrago en el mar</a><br><a href="#a7">Este: Embarcadero</a></p>
</div>
<div class="sitio" id="a7"><p><strong>7. Embarcadero</strong></p>
<p><img src="../imagenes/loc_a_07.png" alt="Embarcadero"></p>
<p>Varias canoas, rotas e inservibles, yacen al sol en evidente estado de putrefacción mientras un viejo y carcomido muelle intenta resistir el empuje de las olas</p>
<p>Aquí hay: unos pantalones cortos (entre las canoas).</p>
<p class="salidas"><a href="#a4">Norte: Náufrago en el mar</a><br><a href="#a5">Sur: Plaza norte</a> <em>(vestido: desnudo te encarcelan)</em><br><a href="#a8">Este: Playa este</a><br><a href="#a6">Oeste: Playa oeste</a><br><a href="#a4">Subir al muelle: Náufrago en el mar</a> <em>(se rompe y caes al mar)</em></p>
</div>
<div class="sitio" id="a8"><p><strong>8. Playa este</strong></p>
<p><img src="../imagenes/loc_a_08.png" alt="Playa este"></p>
<p>Esta zona de la playa está bastante abandonada y es raramente visitada. Sólo mar, arena y sol te rodean</p>
<p>Aquí hay: un bastón.</p>
<p class="salidas"><a href="#a4">Norte: Náufrago en el mar</a><br><a href="#a7">Oeste: Embarcadero</a><br><a href="#a11">Sur: Taberna San Marcos</a> <em>(vestido: desnudo te encarcelan)</em></p>
</div>
<div class="sitio" id="a9"><p><strong>9. Casa del borracho</strong></p>
<p><img src="../imagenes/loc_a_09.png" alt="Casa del borracho"></p>
<p>Por el completo abandono y suciedad que reina en la minúscula casa es evidente que su dueño pasa casi todo el tiempo en otro sitio</p>
<p>Aquí hay: una estera, una sortija (bajo la estera).</p>
<p class="salidas"><a href="#a10">Este: Calle, al norte</a></p>
</div>
<div class="sitio" id="a10"><p><strong>10. Calle, al norte</strong></p>
<p><img src="../imagenes/loc_a_10.png" alt="Calle, al norte"></p>
<p>Estás al inicio de la polvorienta calle única y principal de San Marcos, que se prolonga hacia el sur. Al oeste hay una puerta y la plaza queda al norte</p>
<p class="salidas"><a href="#a5">Norte: Plaza norte</a><br><a href="#a14">Sur: Calle, en medio</a><br><a href="#a9">Oeste: Casa del borracho</a> <em>(con la llave del borracho: ABRIR PUERTA)</em></p>
</div>
<div class="sitio" id="a11"><p><strong>11. Taberna San Marcos</strong></p>
<p><img src="../imagenes/loc_a_11.png" alt="Taberna San Marcos"></p>
<p>Este lugar de San Marcos es el más frecuentado por sus aburridos habitantes. En una de sus paredes hay un cartelón</p>
<p>Aquí hay: una llave (te la da el borracho).</p>
<p class="salidas"><a href="#a8">Norte: Playa este</a> <em>(sin deber nada al tabernero ni llevarte su vaso)</em><br><a href="#a5">Oeste: Plaza norte</a> <em>(sin deber nada al tabernero ni llevarte su vaso)</em><br><a href="#a8">Con zyanya: Playa este</a> <em>(si le dices &quot;VAMOS&quot;)</em></p>
</div>
<div class="sitio" id="a12"><p><strong>12. Iglesia</strong></p>
<p><img src="../imagenes/loc_a_12.png" alt="Iglesia"></p>
<p>Los rayos que atraviesan las coloreadas vidrieras crean suaves juegos de luz, dando un ambiente de serena paz. Al fondo hay una puerta y junto a ella, un cepillo para limosnas</p>
<p class="salidas"><a href="#a14">Oeste: Calle, en medio</a><br><a href="#a13">Este: Sacristía</a> <em>(cuando el cura te invita a pasar)</em><br><a href="#a26">Abrir el cepillo: La cárcel</a> <em>(con algo de hierro: te encarcelan)</em></p>
</div>
<div class="sitio" id="a13"><p><strong>13. Sacristía</strong></p>
<p><img src="../imagenes/loc_a_13.png" alt="Sacristía"></p>
<p>La pequeña habitación está adornada con algunos piadosos cuadros y otras cosas propias del culto</p>
<p>Aquí hay: un sobre (te lo da el cura).</p>
<p class="salidas"><a href="#a12">Oeste: Iglesia</a></p>
</div>
<div class="sitio" id="a14"><p><strong>14. Calle, en medio</strong></p>
<p><img src="../imagenes/loc_a_14.png" alt="Calle, en medio"></p>
<p>La calle se extiende de norte a sur, pasando entre la blanqueada iglesita colonial y el desorden del mercado</p>
<p class="salidas"><a href="#a10">Norte: Calle, al norte</a><br><a href="#a19">Sur: Calle, al sur</a><br><a href="#a12">Este: Iglesia</a><br><a href="#a16">Oeste: Mercado: frutas</a></p>
</div>
<div class="sitio" id="a15"><p><strong>15. Mercado: cacharros</strong></p>
<p><img src="../imagenes/loc_a_15.png" alt="Mercado: cacharros"></p>
<p>Te detienes frente a varios puestos en los que se ofrecen todo tipo de cacharros. Son sitios donde se pueden encontrar las cosas más insólitas</p>
<p>Aquí hay: un quinqué, una manta, un chisquero.</p>
<p class="salidas"><a href="#a29">Norte: En la selva</a><br><a href="#a16">Este: Mercado: frutas</a><br><a href="#a17">Sur: Mercado: armas</a><br><a href="#a29">Oeste: En la selva</a></p>
</div>
<div class="sitio" id="a16"><p><strong>16. Mercado: frutas</strong></p>
<p><img src="../imagenes/loc_a_16.png" alt="Mercado: frutas"></p>
<p>Todo el lugar es una intrincada red de tiendecitas. En estos momentos te encuentras frente una donde se venden frutas y objetos de vidrio</p>
<p>Aquí hay: una botella, un aguacate, un zapote.</p>
<p class="salidas"><a href="#a15">Oeste: Mercado: cacharros</a><br><a href="#a14">Este: Calle, en medio</a><br><a href="#a18">Sur: Mercado: ropa</a></p>
</div>
<div class="sitio" id="a17"><p><strong>17. Mercado: armas</strong></p>
<p><img src="../imagenes/loc_a_17.png" alt="Mercado: armas"></p>
<p>Estás en otro de los desordenados rincones del mercaducho, frente a un puesto de chatarrería y armas de fuego</p>
<p>Aquí hay: un machete, un rifle, unas municiones.</p>
<p class="salidas"><a href="#a15">Norte: Mercado: cacharros</a><br><a href="#a18">Este: Mercado: ropa</a><br><a href="#a29">Sur: En la selva</a><br><a href="#a29">Oeste: En la selva</a></p>
</div>
<div class="sitio" id="a18"><p><strong>18. Mercado: ropa</strong></p>
<p><img src="../imagenes/loc_a_18.png" alt="Mercado: ropa"></p>
<p>En ésta tenducha se pueden comprar pocas cosas, pero muy variadas</p>
<p>Aquí hay: una garrafa, un vestido, una camisa.</p>
<p class="salidas"><a href="#a16">Norte: Mercado: frutas</a><br><a href="#a19">Este: Calle, al sur</a><br><a href="#a17">Oeste: Mercado: armas</a><br><a href="#a29">Sur: En la selva</a></p>
</div>
<div class="sitio" id="a19"><p><strong>19. Calle, al sur</strong></p>
<p><img src="../imagenes/loc_a_19.png" alt="Calle, al sur"></p>
<p>Llegas al extremo de la solitaria calle de San Marcos, con el mercado a un lado y la escuela al otro. Hacia el sur comienza el rústico camino central de la isla y al norte queda el poblacho</p>
<p class="salidas"><a href="#a14">Norte: Calle, en medio</a><br><a href="#a22">Sur: Salida del pueblo</a><br><a href="#a20">Este: Recibidor de la escuela</a><br><a href="#a18">Oeste: Mercado: ropa</a></p>
</div>
<div class="sitio" id="a20"><p><strong>20. Recibidor de la escuela</strong></p>
<p><img src="../imagenes/loc_a_20.png" alt="Recibidor de la escuela"></p>
<p>Estás en un descuidada y lóbrega estancia con una gran arcada que dá al sur y una puerta al este</p>
<p class="salidas"><a href="#a23">Sur: Aula vacía</a><br><a href="#a21">Este: Despacho del maestro</a> <em>(llama antes a la puerta, o te echa)</em><br><a href="#a19">Oeste: Calle, al sur</a></p>
</div>
<div class="sitio" id="a21"><p><strong>21. Despacho del maestro</strong></p>
<p><img src="../imagenes/loc_a_21.png" alt="Despacho del maestro"></p>
<p>Es un lugar bastante desordenado. En la pared hay una polvorienta pizarra y un mapa de la región</p>
<p>Aquí hay: unas botas (te las da el maestro).</p>
<p class="salidas"><a href="#a20">Oeste: Recibidor de la escuela</a></p>
</div>
<div class="sitio" id="a22"><p><strong>22. Salida del pueblo</strong></p>
<p><img src="../imagenes/loc_a_22.png" alt="Salida del pueblo"></p>
<p>Te encuentras en las afueras del pueblo, en el extremo sur. Aunque el terreno está todavía despejado, la frondosa selva empieza a invadirlo todo</p>
<p class="salidas"><a href="#a19">Norte: Calle, al sur</a><br><a href="#a24">Sur: Camino del sur</a><br><a href="#a29">Oeste: En la selva</a></p>
</div>
<div class="sitio" id="a23"><p><strong>23. Aula vacía</strong></p>
<p><img src="../imagenes/loc_a_23.png" alt="Aula vacía"></p>
<p>El aula está habitada solamente por el fantasma de chillonas voces infantiles y por unos cuantos pupitres desvencijados</p>
<p>Aquí hay: una barra de hierro.</p>
<p class="salidas"><a href="#a20">Norte: Recibidor de la escuela</a></p>
</div>
<div class="sitio" id="a24"><p><strong>24. Camino del sur</strong></p>
<p><img src="../imagenes/loc_a_24.png" alt="Camino del sur"></p>
<p>Estás en el camino que comunica San Marcos con el sur de la isla</p>
<p><em>Al sur está la segunda parte: el juego graba la posición, y la otra cara de la cinta la carga.</em></p>
<p class="salidas"><a href="#a22">Norte: Salida del pueblo</a><br><a href="#a29">Este: En la selva</a><br><a href="#a29">Oeste: En la selva</a></p>
</div>
<div class="sitio" id="a26"><p><strong>26. La cárcel</strong></p>
<p><img src="../imagenes/loc_a_26.png" alt="La cárcel"></p>
<p>Si el pueblo es miserable, su cárcel lo es más. El único adorno es un estrecho ventanuco por el que apenas penetra alguna luz</p>
<p><em>De aquí no se sale: a los cinco turnos se acaba la partida.</em></p>
</div>
<div class="sitio" id="a29"><p><strong>29. En la selva</strong></p>
<p><img src="../imagenes/loc_a_29.png" alt="En la selva"></p>
<p>Estás perdido entre la densa vegetación, hace un calor y una humedad insoportable</p>
<p class="salidas"><a href="#a22">En cualquier dirección: Salida del pueblo</a> <em>(tras unos turnos: ahí o a donde estabas, al azar)</em></p>
</div>
</div>
<script>
(function(){
var c=document.getElementById('sitios-a'),m=document.getElementById('mapa-a'),b=document.getElementById('todas-a');
function ver(id,mueve){
var s=document.getElementById(id);if(!s||s.parentNode!==c)return false;
c.querySelectorAll('.sitio').forEach(function(x){x.classList.toggle('ver',x===s)});
m.querySelectorAll('a').forEach(function(a){var k=a.getAttribute('href')==='#'+id;a.classList.toggle('aqui',k);
if(k){m.scrollTo({left:a.offsetLeft-m.clientWidth/2+64,top:a.offsetTop-m.clientHeight/2+40,behavior:'smooth'})}});
if(mueve)history.replaceState(null,'','#'+id);
return true}
c.classList.add('uno');b.hidden=false;
b.addEventListener('click',function(){c.classList.toggle('uno');b.textContent=c.classList.contains('uno')?b.dataset.todas:b.dataset.una});
document.addEventListener('click',function(e){var a=e.target.closest('a[href^="#a"]');if(a&&c.classList.contains('uno')&&ver(a.getAttribute('href').slice(1),true))e.preventDefault()});
if(!ver(location.hash.slice(1),false))ver('a4',false);
})();
</script>

Casi la mitad de los sitios del juego no tienen dibujo: ahí toda la pantalla es para el texto.

## Una más

![la explosión](../imagenes/explosion.png)

Sale al abrir el quinqué encendido, o al encender petróleo que esté a la vista. Es la última pantalla que ves.
