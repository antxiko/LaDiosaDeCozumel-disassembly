# Part one: the map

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
<div class="mapa" id="mapa-a"><div class="plano" style="width:832px;height:932px">
<svg width="832" height="932"><line x1="414" y1="44" x2="246" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="276" x2="414" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="276" x2="414" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="276" x2="582" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="160" x2="414" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="160" x2="414" y2="44" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="160" x2="582" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="160" x2="414" y2="44" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="160" x2="582" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="392" x2="414" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="392" x2="414" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="508" x2="414" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="508" x2="750" y2="508" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="508" x2="750" y2="856" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="508" x2="414" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="508" x2="246" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="508" x2="78" y2="856" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="78" y1="508" x2="246" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="508" x2="78" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="508" x2="246" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="624" x2="246" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="624" x2="78" y2="856" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="246" y1="624" x2="414" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="624" x2="78" y2="856" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="624" x2="414" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="624" x2="582" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="624" x2="582" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="624" x2="750" y2="624" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="740" x2="414" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="78" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="856" x2="78" y2="856" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/></svg>
<a href="#a4" style="left:350px;top:14px"><img src="imagenes/loc_a_04.png" alt="Shipwrecked at sea">4. Shipwrecked at sea</a>
<a href="#a5" style="left:350px;top:246px"><img src="imagenes/loc_a_05.png" alt="North square">5. North square</a>
<a href="#a6" style="left:182px;top:130px"><img src="imagenes/loc_a_06.png" alt="West beach">6. West beach</a>
<a href="#a7" style="left:350px;top:130px"><img src="imagenes/loc_a_07.png" alt="Jetty">7. Jetty</a>
<a href="#a8" style="left:518px;top:130px"><img src="imagenes/loc_a_08.png" alt="East beach">8. East beach</a>
<a href="#a9" style="left:182px;top:362px"><img src="imagenes/loc_a_09.png" alt="The drunkard&#x27;s house">9. The drunkard&#x27;s house</a>
<a href="#a10" style="left:350px;top:362px"><img src="imagenes/loc_a_10.png" alt="Street, north end">10. Street, north end</a>
<a href="#a11" style="left:518px;top:246px"><img src="imagenes/loc_a_11.png" alt="San Marcos tavern">11. San Marcos tavern</a>
<a href="#a12" style="left:518px;top:478px"><img src="imagenes/loc_a_12.png" alt="Church">12. Church</a>
<a href="#a13" style="left:686px;top:478px"><img src="imagenes/loc_a_13.png" alt="Sacristy">13. Sacristy</a>
<a href="#a14" style="left:350px;top:478px"><img src="imagenes/loc_a_14.png" alt="Street, middle">14. Street, middle</a>
<a href="#a15" style="left:14px;top:478px"><img src="imagenes/loc_a_15.png" alt="Market: pots and pans">15. Market: pots and pans</a>
<a href="#a16" style="left:182px;top:478px"><img src="imagenes/loc_a_16.png" alt="Market: fruit">16. Market: fruit</a>
<a href="#a17" style="left:14px;top:594px"><img src="imagenes/loc_a_17.png" alt="Market: weapons">17. Market: weapons</a>
<a href="#a18" style="left:182px;top:594px"><img src="imagenes/loc_a_18.png" alt="Market: clothes">18. Market: clothes</a>
<a href="#a19" style="left:350px;top:594px"><img src="imagenes/loc_a_19.png" alt="Street, south end">19. Street, south end</a>
<a href="#a20" style="left:518px;top:594px"><img src="imagenes/loc_a_20.png" alt="School hall">20. School hall</a>
<a href="#a21" style="left:686px;top:594px"><img src="imagenes/loc_a_21.png" alt="The teacher&#x27;s office">21. The teacher&#x27;s office</a>
<a href="#a22" style="left:350px;top:710px"><img src="imagenes/loc_a_22.png" alt="Way out of the village">22. Way out of the village</a>
<a href="#a23" style="left:518px;top:710px"><img src="imagenes/loc_a_23.png" alt="Empty classroom">23. Empty classroom</a>
<a href="#a24" style="left:350px;top:826px"><img src="imagenes/loc_a_24.png" alt="South road">24. South road</a>
<a href="#a26" style="left:686px;top:826px"><img src="imagenes/loc_a_26.png" alt="The jail">26. The jail</a>
<a href="#a29" style="left:14px;top:826px"><img src="imagenes/loc_a_29.png" alt="In the jungle">29. In the jungle</a>
</div></div>
<p><button id="todas-a" hidden data-una="See a single screen" data-todas="See all the screens">See all the screens</button></p>
<div id="sitios-a">
<div class="sitio" id="a4"><p><strong>4. Shipwrecked at sea</strong></p>
<p><img src="imagenes/loc_a_04.png" alt="Shipwrecked at sea"></p>
<p>Te encuentras en una situación desesperada, agotado y a merced de las olas del Caribe. Entre la espuma, sólo alcanzas a ver algunas aletas de mal presagio y, a lo lejos, la costa de Cozumel. Es para echarse a llorar</p>
<p class="trad">You are in a desperate situation, exhausted and at the mercy of the waves of the Caribbean. Amid the foam you can only make out a few ill-omened fins and, in the distance, the coast of Cozumel. It is enough to make you cry.</p>
<p class="salidas"><a href="#a6">Swim to the coast: West beach</a></p>
</div>
<div class="sitio" id="a5"><p><strong>5. North square</strong></p>
<p><img src="imagenes/loc_a_05.png" alt="North square"></p>
<p>San Marcos era el antiguo puerto pesquero de Cozumel. Alrededor de su pequeña plaza se agrupan algunas pobres construcciones. Al norte queda la zona de playas, al este hay una puerta y hacia el sur se extiende el poblacho</p>
<p class="trad">San Marcos was Cozumel&#x27;s old fishing port. A few poor buildings huddle around its small square. To the north lies the beach area, to the east there is a door and the village stretches south.</p>
<p class="salidas"><a href="#a7">North: Jetty</a><br><a href="#a10">South: Street, north end</a><br><a href="#a11">East: San Marcos tavern</a></p>
</div>
<div class="sitio" id="a6"><p><strong>6. West beach</strong></p>
<p><img src="imagenes/loc_a_06.png" alt="West beach"></p>
<p>En la desierta playa sólo se escucha el ruido de las aves marinas y el batir de las olas</p>
<p class="trad">On the deserted beach you hear only the sea birds and the beating of the waves.</p>
<p>Here you find: a barrel (washed in by the tide on the sixth turn), a package (inside the barrel).</p>
<p class="salidas"><a href="#a4">North: Shipwrecked at sea</a><br><a href="#a7">East: Jetty</a></p>
</div>
<div class="sitio" id="a7"><p><strong>7. Jetty</strong></p>
<p><img src="imagenes/loc_a_07.png" alt="Jetty"></p>
<p>Varias canoas, rotas e inservibles, yacen al sol en evidente estado de putrefacción mientras un viejo y carcomido muelle intenta resistir el empuje de las olas</p>
<p class="trad">Several canoes, broken and useless, lie in the sun, plainly rotting away, while an old worm-eaten jetty tries to stand up to the push of the waves.</p>
<p>Here you find: a pair of shorts (among the canoes).</p>
<p class="salidas"><a href="#a4">North: Shipwrecked at sea</a><br><a href="#a5">South: North square</a> <em>(dressed: if naked, you are jailed)</em><br><a href="#a8">East: East beach</a><br><a href="#a6">West: West beach</a><br><a href="#a4">Climb onto the jetty: Shipwrecked at sea</a> <em>(it breaks and you fall into the sea)</em></p>
</div>
<div class="sitio" id="a8"><p><strong>8. East beach</strong></p>
<p><img src="imagenes/loc_a_08.png" alt="East beach"></p>
<p>Esta zona de la playa está bastante abandonada y es raramente visitada. Sólo mar, arena y sol te rodean</p>
<p class="trad">This part of the beach is rather neglected and rarely visited. There is only sea, sand and sun around you.</p>
<p>Here you find: a walking stick.</p>
<p class="salidas"><a href="#a4">North: Shipwrecked at sea</a><br><a href="#a7">West: Jetty</a><br><a href="#a11">South: San Marcos tavern</a> <em>(dressed: if naked, you are jailed)</em></p>
</div>
<div class="sitio" id="a9"><p><strong>9. The drunkard&#x27;s house</strong></p>
<p><img src="imagenes/loc_a_09.png" alt="The drunkard&#x27;s house"></p>
<p>Por el completo abandono y suciedad que reina en la minúscula casa es evidente que su dueño pasa casi todo el tiempo en otro sitio</p>
<p class="trad">From the utter neglect and dirt of this tiny house it is clear that its owner spends nearly all his time somewhere else.</p>
<p>Here you find: a mat, a ring (under the mat).</p>
<p class="salidas"><a href="#a10">East: Street, north end</a></p>
</div>
<div class="sitio" id="a10"><p><strong>10. Street, north end</strong></p>
<p><img src="imagenes/loc_a_10.png" alt="Street, north end"></p>
<p>Estás al inicio de la polvorienta calle única y principal de San Marcos, que se prolonga hacia el sur. Al oeste hay una puerta y la plaza queda al norte</p>
<p class="trad">You are at the start of the one and only dusty main street of San Marcos, which goes on to the south. To the west there is a door, and the square lies to the north.</p>
<p class="salidas"><a href="#a5">North: North square</a><br><a href="#a14">South: Street, middle</a><br><a href="#a9">West: The drunkard&#x27;s house</a> <em>(with the drunkard&#x27;s key: ABRIR PUERTA)</em></p>
</div>
<div class="sitio" id="a11"><p><strong>11. San Marcos tavern</strong></p>
<p><img src="imagenes/loc_a_11.png" alt="San Marcos tavern"></p>
<p>Este lugar de San Marcos es el más frecuentado por sus aburridos habitantes. En una de sus paredes hay un cartelón</p>
<p class="trad">This is the place in San Marcos where its bored inhabitants spend most of their time. There is a poster on one of its walls.</p>
<p>Here you find: a key (the drunkard gives it to you).</p>
<p class="salidas"><a href="#a8">North: East beach</a> <em>(owing nothing to the innkeeper and without his glass)</em><br><a href="#a5">West: North square</a> <em>(owing nothing to the innkeeper and without his glass)</em><br><a href="#a8">With zyanya: East beach</a> <em>(if you tell her &quot;VAMOS&quot;)</em></p>
</div>
<div class="sitio" id="a12"><p><strong>12. Church</strong></p>
<p><img src="imagenes/loc_a_12.png" alt="Church"></p>
<p>Los rayos que atraviesan las coloreadas vidrieras crean suaves juegos de luz, dando un ambiente de serena paz. Al fondo hay una puerta y junto a ella, un cepillo para limosnas</p>
<p class="trad">The rays coming through the stained glass make soft plays of light, giving an air of serene peace. At the back there is a door and, next to it, an alms box.</p>
<p class="salidas"><a href="#a14">West: Street, middle</a><br><a href="#a13">East: Sacristy</a> <em>(once the priest asks you in)</em><br><a href="#a26">Break open the alms box: The jail</a> <em>(with something made of iron: you are jailed)</em></p>
</div>
<div class="sitio" id="a13"><p><strong>13. Sacristy</strong></p>
<p><img src="imagenes/loc_a_13.png" alt="Sacristy"></p>
<p>La pequeña habitación está adornada con algunos piadosos cuadros y otras cosas propias del culto</p>
<p class="trad">The small room is adorned with a few pious paintings and other things used in worship.</p>
<p>Here you find: an envelope (the priest gives it to you).</p>
<p class="salidas"><a href="#a12">West: Church</a></p>
</div>
<div class="sitio" id="a14"><p><strong>14. Street, middle</strong></p>
<p><img src="imagenes/loc_a_14.png" alt="Street, middle"></p>
<p>La calle se extiende de norte a sur, pasando entre la blanqueada iglesita colonial y el desorden del mercado</p>
<p class="trad">The street runs from north to south, between the whitewashed little colonial church and the muddle of the market.</p>
<p class="salidas"><a href="#a10">North: Street, north end</a><br><a href="#a19">South: Street, south end</a><br><a href="#a12">East: Church</a><br><a href="#a16">West: Market: fruit</a></p>
</div>
<div class="sitio" id="a15"><p><strong>15. Market: pots and pans</strong></p>
<p><img src="imagenes/loc_a_15.png" alt="Market: pots and pans"></p>
<p>Te detienes frente a varios puestos en los que se ofrecen todo tipo de cacharros. Son sitios donde se pueden encontrar las cosas más insólitas</p>
<p class="trad">You stop in front of several stalls offering all kinds of odds and ends. They are places where you can find the most unusual things.</p>
<p>Here you find: an oil lamp, a blanket, a tinderbox.</p>
<p class="salidas"><a href="#a29">North: In the jungle</a><br><a href="#a16">East: Market: fruit</a><br><a href="#a17">South: Market: weapons</a><br><a href="#a29">West: In the jungle</a></p>
</div>
<div class="sitio" id="a16"><p><strong>16. Market: fruit</strong></p>
<p><img src="imagenes/loc_a_16.png" alt="Market: fruit"></p>
<p>Todo el lugar es una intrincada red de tiendecitas. En estos momentos te encuentras frente una donde se venden frutas y objetos de vidrio</p>
<p class="trad">The whole place is a tangled web of little shops. Right now you are in front of one that sells fruit and glass objects.</p>
<p>Here you find: a bottle, an avocado, a sapodilla.</p>
<p class="salidas"><a href="#a15">West: Market: pots and pans</a><br><a href="#a14">East: Street, middle</a><br><a href="#a18">South: Market: clothes</a></p>
</div>
<div class="sitio" id="a17"><p><strong>17. Market: weapons</strong></p>
<p><img src="imagenes/loc_a_17.png" alt="Market: weapons"></p>
<p>Estás en otro de los desordenados rincones del mercaducho, frente a un puesto de chatarrería y armas de fuego</p>
<p class="trad">You are in another messy corner of the shabby market, in front of a stall of scrap metal and firearms.</p>
<p>Here you find: a machete, a rifle, some ammunition.</p>
<p class="salidas"><a href="#a15">North: Market: pots and pans</a><br><a href="#a18">East: Market: clothes</a><br><a href="#a29">South: In the jungle</a><br><a href="#a29">West: In the jungle</a></p>
</div>
<div class="sitio" id="a18"><p><strong>18. Market: clothes</strong></p>
<p><img src="imagenes/loc_a_18.png" alt="Market: clothes"></p>
<p>En ésta tenducha se pueden comprar pocas cosas, pero muy variadas</p>
<p class="trad">In this poky shop there are few things to buy, but they are very varied.</p>
<p>Here you find: a demijohn, a dress, a shirt.</p>
<p class="salidas"><a href="#a16">North: Market: fruit</a><br><a href="#a19">East: Street, south end</a><br><a href="#a17">West: Market: weapons</a><br><a href="#a29">South: In the jungle</a></p>
</div>
<div class="sitio" id="a19"><p><strong>19. Street, south end</strong></p>
<p><img src="imagenes/loc_a_19.png" alt="Street, south end"></p>
<p>Llegas al extremo de la solitaria calle de San Marcos, con el mercado a un lado y la escuela al otro. Hacia el sur comienza el rústico camino central de la isla y al norte queda el poblacho</p>
<p class="trad">You reach the end of the lonely street of San Marcos, with the market on one side and the school on the other. To the south begins the rough central road of the island, and the village lies to the north.</p>
<p class="salidas"><a href="#a14">North: Street, middle</a><br><a href="#a22">South: Way out of the village</a><br><a href="#a20">East: School hall</a><br><a href="#a18">West: Market: clothes</a></p>
</div>
<div class="sitio" id="a20"><p><strong>20. School hall</strong></p>
<p><img src="imagenes/loc_a_20.png" alt="School hall"></p>
<p>Estás en un descuidada y lóbrega estancia con una gran arcada que dá al sur y una puerta al este</p>
<p class="trad">You are in a neglected, gloomy room with a large archway leading south and a door to the east.</p>
<p class="salidas"><a href="#a23">South: Empty classroom</a><br><a href="#a21">East: The teacher&#x27;s office</a> <em>(knock on the door first, or he throws you out)</em><br><a href="#a19">West: Street, south end</a></p>
</div>
<div class="sitio" id="a21"><p><strong>21. The teacher&#x27;s office</strong></p>
<p><img src="imagenes/loc_a_21.png" alt="The teacher&#x27;s office"></p>
<p>Es un lugar bastante desordenado. En la pared hay una polvorienta pizarra y un mapa de la región</p>
<p class="trad">It is a rather untidy place. On the wall there is a dusty blackboard and a map of the region.</p>
<p>Here you find: a pair of boots (the teacher gives them to you).</p>
<p class="salidas"><a href="#a20">West: School hall</a></p>
</div>
<div class="sitio" id="a22"><p><strong>22. Way out of the village</strong></p>
<p><img src="imagenes/loc_a_22.png" alt="Way out of the village"></p>
<p>Te encuentras en las afueras del pueblo, en el extremo sur. Aunque el terreno está todavía despejado, la frondosa selva empieza a invadirlo todo</p>
<p class="trad">You are on the outskirts of the village, at its southern end. Although the land is still clear, the lush jungle is starting to take over everything.</p>
<p class="salidas"><a href="#a19">North: Street, south end</a><br><a href="#a24">South: South road</a><br><a href="#a29">West: In the jungle</a></p>
</div>
<div class="sitio" id="a23"><p><strong>23. Empty classroom</strong></p>
<p><img src="imagenes/loc_a_23.png" alt="Empty classroom"></p>
<p>El aula está habitada solamente por el fantasma de chillonas voces infantiles y por unos cuantos pupitres desvencijados</p>
<p class="trad">The classroom is inhabited only by the ghost of shrill children&#x27;s voices and by a few rickety desks.</p>
<p>Here you find: an iron bar.</p>
<p class="salidas"><a href="#a20">North: School hall</a></p>
</div>
<div class="sitio" id="a24"><p><strong>24. South road</strong></p>
<p><img src="imagenes/loc_a_24.png" alt="South road"></p>
<p>Estás en el camino que comunica San Marcos con el sur de la isla</p>
<p class="trad">You are on the road that links San Marcos with the south of the island.</p>
<p><em>To the south lies part two: the game saves your position, and the other side of the tape loads it.</em></p>
<p class="salidas"><a href="#a22">North: Way out of the village</a><br><a href="#a29">East: In the jungle</a><br><a href="#a29">West: In the jungle</a></p>
</div>
<div class="sitio" id="a26"><p><strong>26. The jail</strong></p>
<p><img src="imagenes/loc_a_26.png" alt="The jail"></p>
<p>Si el pueblo es miserable, su cárcel lo es más. El único adorno es un estrecho ventanuco por el que apenas penetra alguna luz</p>
<p class="trad">If the village is wretched, its jail is even more so. Its only ornament is a narrow little window that barely lets in any light.</p>
<p><em>There is no way out of here: the game ends after five turns.</em></p>
</div>
<div class="sitio" id="a29"><p><strong>29. In the jungle</strong></p>
<p><img src="imagenes/loc_a_29.png" alt="In the jungle"></p>
<p>Estás perdido entre la densa vegetación, hace un calor y una humedad insoportable</p>
<p class="trad">You are lost among the dense vegetation, in unbearable heat and humidity.</p>
<p class="salidas"><a href="#a22">In any direction: Way out of the village</a> <em>(after a few turns: there or back where you were, at random)</em></p>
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

Nearly half the places in the game have no picture: there the whole screen goes to the text.

## One more

![the explosion](imagenes/explosion.png)

You get it by opening the lamp while it is lit, or by setting fire to oil that is in sight. It is the last screen you see.
