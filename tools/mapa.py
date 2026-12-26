#!/usr/bin/env python3
"""Los datos del mapa de cada parte: los textos y las salidas salen de la cinta (tools/aventura.py); los nombres cortos, la traduccion, el sitio en el plano
y lo que hay que hacer para pasar, de aqui. Uso: mapa.py a|b"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import aventura as A  # noqa: E402
import modulos  # noqa: E402

POR = {"N": ("norte", "north"), "S": ("sur", "south"), "E": ("este", "east"), "O": ("oeste", "west"), "NE": ("noreste", "northeast"), "NO": ("noroeste", "northwest"),
       "SE": ("sureste", "southeast"), "SO": ("suroeste", "southwest"), "SUBE": ("subir", "up"), "BAJA": ("bajar", "down")}
# localidad: (x, y, nombre, name, traduccion)
A_ = {
    4: (1, 0, "Náufrago en el mar", "Shipwrecked at sea", "You are in a desperate situation, exhausted and at the mercy of the waves of the Caribbean. Amid the foam you can only make out a few ill-omened fins and, in the distance, the coast of Cozumel. It is enough to make you cry."),
    5: (1, 2, "Plaza norte", "North square", "San Marcos was Cozumel's old fishing port. A few poor buildings huddle around its small square. To the north lies the beach area, to the east there is a door and the village stretches south."),
    6: (0, 1, "Playa oeste", "West beach", "On the deserted beach you hear only the sea birds and the beating of the waves."),
    7: (1, 1, "Embarcadero", "Jetty", "Several canoes, broken and useless, lie in the sun, plainly rotting away, while an old worm-eaten jetty tries to stand up to the push of the waves."),
    8: (2, 1, "Playa este", "East beach", "This part of the beach is rather neglected and rarely visited. There is only sea, sand and sun around you."),
    9: (0, 3, "Casa del borracho", "The drunkard's house", "From the utter neglect and dirt of this tiny house it is clear that its owner spends nearly all his time somewhere else."),
    10: (1, 3, "Calle, al norte", "Street, north end", "You are at the start of the one and only dusty main street of San Marcos, which goes on to the south. To the west there is a door, and the square lies to the north."),
    11: (2, 2, "Taberna San Marcos", "San Marcos tavern", "This is the place in San Marcos where its bored inhabitants spend most of their time. There is a poster on one of its walls."),
    12: (2, 4, "Iglesia", "Church", "The rays coming through the stained glass make soft plays of light, giving an air of serene peace. At the back there is a door and, next to it, an alms box."),
    13: (3, 4, "Sacristía", "Sacristy", "The small room is adorned with a few pious paintings and other things used in worship."),
    14: (1, 4, "Calle, en medio", "Street, middle", "The street runs from north to south, between the whitewashed little colonial church and the muddle of the market."),
    15: (-1, 4, "Mercado: cacharros", "Market: pots and pans", "You stop in front of several stalls offering all kinds of odds and ends. They are places where you can find the most unusual things."),
    16: (0, 4, "Mercado: frutas", "Market: fruit", "The whole place is a tangled web of little shops. Right now you are in front of one that sells fruit and glass objects."),
    17: (-1, 5, "Mercado: armas", "Market: weapons", "You are in another messy corner of the shabby market, in front of a stall of scrap metal and firearms."),
    18: (0, 5, "Mercado: ropa", "Market: clothes", "In this poky shop there are few things to buy, but they are very varied."),
    19: (1, 5, "Calle, al sur", "Street, south end", "You reach the end of the lonely street of San Marcos, with the market on one side and the school on the other. To the south begins the rough central road of the island, and the village lies to the north."),
    20: (2, 5, "Recibidor de la escuela", "School hall", "You are in a neglected, gloomy room with a large archway leading south and a door to the east."),
    21: (3, 5, "Despacho del maestro", "The teacher's office", "It is a rather untidy place. On the wall there is a dusty blackboard and a map of the region."),
    22: (1, 6, "Salida del pueblo", "Way out of the village", "You are on the outskirts of the village, at its southern end. Although the land is still clear, the lush jungle is starting to take over everything."),
    23: (2, 6, "Aula vacía", "Empty classroom", "The classroom is inhabited only by the ghost of shrill children's voices and by a few rickety desks."),
    24: (1, 7, "Camino del sur", "South road", "You are on the road that links San Marcos with the south of the island."),
    26: (3, 7, "La cárcel", "The jail", "If the village is wretched, its jail is even more so. Its only ornament is a narrow little window that barely lets in any light."),
    29: (-1, 7, "En la selva", "In the jungle", "You are lost among the dense vegetation, in unbearable heat and humidity."),
}
B_ = {
    53: (3, 0, "Camino del sur", "South road", "You are on the road that links San Marcos with the south of the island."),
    55: (3, 1, "Al lado de la roca", "By the rock", "This stretch of the road has a dismal, gloomy air, because of the big rock that dominates the landscape."),
    30: (3, 2, "Bifurcación", "Fork", "You reach a fork in the middle of the luxuriant jungle. To the north lies San Marcos, the road to El Cedral leaves to the southwest, and to the southeast a small path goes into the undergrowth."),
    31: (4, 3, "Senda tortuosa", "Winding path", "The path, narrow and twisting, is almost overrun by the jungle. A smell of damp, rotting wood fills the air. It is very hot."),
    32: (5, 4, "Senda: los charcos", "Path: the puddles", "You are still on the very narrow path of the tropical jungle, with only the song of unknown birds for company. The ground is covered with sticky puddles of mud."),
    33: (6, 5, "Senda: el calor", "Path: the heat", "The heat is stifling and the vegetation almost blocks the way. It is very hard to move forward. Noises of every kind of creature fill the air."),
    34: (6, 6, "Frente al templo", "Facing the temple", "The narrow path ends in a wide clearing surrounded by the jungle. In front of you, blending perfectly with its surroundings, stands a small Mayan temple."),
    35: (6, 7, "Pórtico interior", "Inner portico", "In the inner portico there is a soft half-light; the ceiling is rather low and badly damaged. On both sides, dark entrances hint at mystery."),
    36: (5, 7, "Ala oeste", "West wing", "The dying light makes ghostly shadows on the damp walls of the chamber. There is a central altar and some rubble."),
    37: (7, 7, "Ala este", "East wing", "The flickering light shows you a room presided over by a tomb."),
    38: (7, 8, "El sepulcro", "The sepulchre", "The burial chamber holds the uncorrupted body of the Goddess of Love."),
    39: (4, 5, "La Diosa", "The Goddess", "You stare at the beautiful face of the goddess. With a sweet smile, she asks you: \"Do you want to come back, or are you leaving me?\""),
    52: (2, 3, "Camino al Cedral", "Road to El Cedral", "You are on the road to El Cedral, surrounded by tall trees and a dry mass of bushes and weeds."),
    54: (2, 2, "Encima del árbol", "Up the tree", "From the top of the tree you can see the village of El Cedral to the south."),
    41: (1, 4, "Cerca del Cedral", "Near El Cedral", "The main road of the island is deserted. But among the rustling leaves of the leafy trees and the song of the many birds, noises from an inhabited place reach you."),
    43: (1, 5, "Entrada al Cedral", "Entrance to El Cedral", "You are in the street that leads into El Cedral, which goes on to the south. To the north lies the jungle road. To the east is the porch of a house."),
    44: (2, 5, "El porche", "The porch", "You are on the porch of the most outlying house in the village. Windows and door are firmly closed."),
    47: (1, 6, "Calle del Cedral", "Street of El Cedral", "El Cedral is a village with an air of bustle, adventure and illegal trade. From this part of the street a road leads west."),
    48: (2, 6, "Casa del dueño del barco", "The boat owner's house", "You go into the house of the owner of the boat. The decorated walls speak of a life devoted to the sea."),
    46: (0, 6, "Camino a la hacienda", "Road to the estate", "The country road links the village with the estate of one of the richest men in Cozumel."),
    45: (-1, 6, "Patio de la hacienda", "Courtyard of the estate", "In fact, the courtyard of the estate is the meeting place of the thugs who protect the owner and his shady business."),
    42: (-1, 5, "Salón", "Living room", "You are in the big living room of the house, near a large sideboard. The door to the office lies to the north."),
    40: (-1, 4, "Despacho de Big Turk", "Big Turk's office", "You are in the office of the smuggler Big Turk. He has it nicely decorated thanks to his unlawful earnings."),
    49: (1, 7, "Final de la calle", "End of the street", "You are at the end of the main street; very close by you hear the noise of the sea."),
    50: (1, 8, "Embarcadero del Cedral", "El Cedral jetty", "The jetty of El Cedral is clean and well kept. The sea is calm and fishing boats can be seen in the distance."),
    51: (2, 8, "La Yucatana", "La Yucatana", "At last you are on the boat Yucatana, with Kuill the parrot. Weary, you doze off as you head for new adventures..."),
    29: (5, 1, "En la selva", "In the jungle", "You are lost in the jungle."),
}
VISTE = ("vestido: desnudo te encarcelan", "dressed: if naked, you are jailed")
SI = {"a": {(7, 5): VISTE, (8, 11): VISTE, (10, 9): ("con la llave del borracho: ABRIR PUERTA", "with the drunkard's key: ABRIR PUERTA"), (12, 13): ("cuando el cura te invita a pasar", "once the priest asks you in"),
            (20, 21): ("llama antes a la puerta, o te echa", "knock on the door first, or he throws you out"), (11, 5): ("sin deber nada al tabernero ni llevarte su vaso", "owing nothing to the innkeeper and without his glass"),
            (11, 8): ("sin deber nada al tabernero ni llevarte su vaso", "owing nothing to the innkeeper and without his glass")},
      "b": {(34, 35): ('después de DECIR "IX CHELL"', 'after DECIR "IX CHELL"'), (35, 34): ('con el campo de fuerza quitado', "with the force field off"), (38, 37): ("con los ojos de la diosa cerrados", "with the goddess's eyes closed"),
            (45, 42): ('si el matón se va: 20 pesos, o "TEMPLO" y "DIGO IX CHELL"', 'if the thug leaves: 20 pesos, or "TEMPLO" and "DIGO IX CHELL"'), (42, 40): ("cuando Ratso te abre", "once Ratso lets you in"),
            (41, 43): ("con el recuerdo de la diosa roto, si has salido del templo", "with the memory of the goddess broken, if you have been in the temple")}}
# las que no estan en la tabla de conexiones: las hacen las ordenes GOTO de los procesos
MAS = {"a": [(4, "nadar a la costa", "swim to the coast", 6, "", ""), (7, "subir al muelle", "climb onto the jetty", 4, "se rompe y caes al mar", "it breaks and you fall into the sea"),
             (12, "abrir el cepillo", "break open the alms box", 26, "con algo de hierro: te encarcelan", "with something made of iron: you are jailed"),
             (11, "con Zyanya", "with Zyanya", 8, 'si le dices "VAMOS"', 'if you tell her "VAMOS"'),
             (29, "en cualquier dirección", "in any direction", 22, "tras unos turnos: ahí o a donde estabas, al azar", "after a few turns: there or back where you were, at random")],
       "b": [(37, "bajar a la tumba", "go down into the tomb", 38, "con la losa rota y la piedra del altar apretada", "with the slab broken and the altar stone pressed"),
             (52, "subir al árbol", "climb the tree", 54, "después del templo", "after the temple"), (52, "suroeste", "southwest", 39, "después del templo, sin el collar de Palenque puesto", "after the temple, without the Palenque necklace on"),
             (30, "norte", "north", 39, "después del templo, sin el collar de Palenque puesto", "after the temple, without the Palenque necklace on"), (39, "decir que no", "say no", 55, "si ibas al norte", "if you were heading north"),
             (39, "decir que no", "say no", 41, "si ibas al sur", "if you were heading south"), (50, "subir al barco", "board the boat", 51, "si es La Yucatana y llevas el contrato", "if it is La Yucatana and you carry the contract"),
             (29, "en cualquier dirección", "in any direction", 55, "tras unos turnos: ahí o a donde estabas, al azar", "after a few turns: there or back where you were, at random")]}
QUITA = {"a": set(), "b": set()}
OBJ_EN = ["a lit oil lamp", "an envelope", "", "a barrel", "an oil lamp", "a bottle", "a demijohn", "a glass", "a blanket", "a machete", "a rifle", "a pair of shorts", "an avocado", "a sapodilla", "some ammunition", "a dress", "a tinderbox", "",
          "a walking stick", "a ring", "a key", "some banknotes", "a banknote", "a cork", "a shirt", "a pair of boots", "a piece of paper", "a cage", "a drawer", "a Yaxchilán necklace", "an Uxmal necklace", "a Bonampak necklace",
          "a Palenque necklace", "a Uaxactun necklace", "a stone statue", "a mat", "a rattle", "a package", "an iron bar", "a jade figurine", "a squashed snake", "a piece of paper", "a corpse", "a parrot"]
# lo que no esta desde el principio: sitio, objeto y como sale
ESCONDIDO = {"a": {6: [(3, "llega con la marea, al sexto turno", "washed in by the tide on the sixth turn"), (37, "dentro del barril", "inside the barrel")], 7: [(11, "entre las canoas", "among the canoes")],
                   9: [(19, "bajo la estera", "under the mat")], 11: [(20, "te la da el borracho", "the drunkard gives it to you")], 13: [(1, "te lo da el cura", "the priest gives it to you")],
                   21: [(25, "te las da el maestro", "the teacher gives them to you")]},
             "b": {31: [(29, "cavando, después del templo", "by digging, after the temple")], 32: [(31, "en un charco, después del templo", "in a puddle, after the temple")], 30: [(33, "bajo las hojas, después del templo", "under the leaves, after the temple")],
                   41: [(30, "bajo las piedras, después del templo", "under the stones, after the temple")], 38: [(7, "te lo da Zyanya", "Zyanya gives it to you"), (39, "a los pies de la momia", "at the feet of the mummy")],
                   44: [(27, "te la da el borracho", "the drunkard gives it to you"), (43, "dentro de la jaula", "inside the cage")], 48: [(41, "el contrato: 250 pesos", "the contract: 250 pesos")]}}
NOTA = {"a": {24: ("Al sur está la segunda parte: el juego graba la posición, y la otra cara de la cinta la carga.", "To the south lies part two: the game saves your position, and the other side of the tape loads it."),
              26: ("De aquí no se sale: a los cinco turnos se acaba la partida.", "There is no way out of here: the game ends after five turns.")},
        "b": {53: ("Al norte está la primera parte: el juego graba la posición.", "To the north lies part one: the game saves your position.")}}


def baja(t):
    return t[0].lower() + t[1:].rstrip(".")


def sitios(cara):
    d = A.Daad(A.memoria([(modulos.crudo("aventura_" + cara), 0x100)]), {})
    tab, con, ob, r = d.tabla("t_localidades", d.n_loc), d.conexiones(), d.objetos(), []
    for n, (x, y, es, en, tr) in (A_ if cara == "a" else B_).items():
        s = {"n": n, "nombre_es": es, "nombre_en": en, "texto_es": " ".join((tab[n].strip() or "Estás perdido entre la densa vegetación, hace un calor y una humedad insoportable").split()), "texto_en": tr, "x": x, "y": y, "salidas": []}
        for v, a, _c in con[n]:
            if a == n or (n, a) in QUITA[cara]:
                continue
            si = SI[cara].get((n, a), ("", ""))
            s["salidas"].append({"por_es": POR[v][0], "por_en": POR[v][1], "a": a, "si_es": si[0], "si_en": si[1]})
        for de, pes, pen, a, ses, sen in MAS[cara]:
            if de == n:
                s["salidas"].append({"por_es": pes, "por_en": pen, "a": a, "si_es": ses, "si_en": sen})
        o = [(baja(q["nombre"]), OBJ_EN[q["n"]]) for q in ob if q["donde"] == n and q["nombre"]]
        for k, e1, e2 in ESCONDIDO[cara].get(n, []):
            o.append(("%s (%s)" % (baja(ob[k]["nombre"]), e1), "%s (%s)" % (OBJ_EN[k], e2)))
        s["objetos_es"], s["objetos_en"] = [q[0] for q in o], [q[1] for q in o]
        s["nota_es"], s["nota_en"] = NOTA[cara].get(n, ("", ""))
        r.append(s)
    return sorted(r, key=lambda s: s["n"])


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    print(json.dumps(sitios(sys.argv[1]), indent=1, ensure_ascii=False))
