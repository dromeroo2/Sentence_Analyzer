:-encoding(utf8).
:- discontiguous oracion_t/4.
:- discontiguous oracion_simple_t/4.
:- discontiguous g_nominal_t/4.
:- discontiguous g_verbal_t/4.

oracion_t(Lang, o(O)) --> oracion_simple_t(Lang, O).
oracion_t(Lang, o(O,Conj,O2)) --> oracion_simple_t(Lang, O), conjuncion_t(Lang, Conj), oracion_t(Lang, O2).
oracion_t(Lang, o(O,O2,O3)) --> oracion_simple_t(Lang, O), oracion_sub_t(Lang, O2), oracion_t(Lang, O3).

oracion_simple_t(Lang, o(GN)) --> g_nominal_t(Lang, GN).
oracion_simple_t(Lang, o(GV)) --> g_verbal_t(Lang, GV).
oracion_simple_t(Lang, o(GN,GV)) --> g_nominal_t(Lang, GN), g_verbal_t(Lang, GV).
oracion_simple_t(Lang, o(GP)) --> g_preposicional_t(Lang, GP).
oracion_simple_t(Lang, o(GN,GP)) --> g_nominal_t(Lang, GN), g_preposicional_t(Lang, GP).
oracion_simple_t(Lang, o(GV,GP)) --> g_verbal_t(Lang, GV), g_preposicional_t(Lang, GP).

oracion_sub_t(Lang, os(C,GV)) --> conjuncion_t(Lang,C), g_verbal_t(Lang,GV).


g_nominal_t(Lang, gn(GN)) --> g_nominal_t_simple(Lang, GN).
g_nominal_t(Lang, gn(GN,Adj)) --> g_nominal_t_simple(Lang, GN), adjetivo_t(Lang, Adj).
g_nominal_t(Lang, gn(Adj,GN)) --> adjetivo_t(Lang, Adj), g_nominal_t_simple(Lang, GN).
g_nominal_t(Lang, gn(GN,Adv,Adj)) --> g_nominal_t_simple(Lang, GN), adverbio_t(Lang, Adv), adjetivo_t(Lang, Adj).
g_nominal_t(Lang, gn(GN,Conj,GN2)) --> g_nominal_t_simple(Lang, GN), conjuncion_t(Lang, Conj), g_nominal_t(Lang, GN2).
g_nominal_t(Lang, gn(GN,GP)) --> g_nominal_t_simple(Lang, GN), g_preposicional_t(Lang, GP).

g_nominal_t_simple(Lang, gn(N)) --> nombre_t(Lang, N).
g_nominal_t_simple(Lang, gn(D,N)) --> determinante_t(Lang, D), nombre_t(Lang, N).
g_nominal_t_simple(Lang, gn(P)) --> pronombre_t(Lang, P).


g_verbal_t(Lang, gv(GV)) --> g_verbal_simple_t(Lang, GV).
g_verbal_t(Lang, gv(GV,Conj,GV2)) --> g_verbal_simple_t(Lang, GV), conjuncion_t(Lang, Conj), g_verbal_t(Lang, GV2).

g_verbal_simple_t(Lang, gv(V)) --> verbo_t(Lang, V).
g_verbal_simple_t(Lang, gv(V, ADV)) --> verbo_t(Lang, V), adverbio_t(Lang, ADV).
g_verbal_simple_t(Lang, gv(Conj, V)) --> conjuncion_t(Lang, Conj), verbo_t(Lang, V).
g_verbal_simple_t(Lang, gv(V, Adj)) --> verbo_t(Lang, V), adjetivo_t(Lang, Adj).
g_verbal_simple_t(Lang, gv(V, GN)) --> verbo_t(Lang, V), g_nominal_t(Lang, GN).
g_verbal_simple_t(Lang, gv(V, ADV, GN)) --> verbo_t(Lang, V), adverbio_t(Lang, ADV), g_nominal_t(Lang, GN).
g_verbal_simple_t(Lang, gv(V, ADV, Adj)) --> verbo_t(Lang, V), adverbio_t(Lang, ADV), adjetivo_t(Lang, Adj).


g_preposicional_t(Lang, gv(GP)) --> g_preposicional_simple_t(Lang, GP).
g_preposicional_t(Lang, gv(GP,GP2)) --> g_preposicional_simple_t(Lang, GP), g_preposicional_t(Lang, GP2).

g_preposicional_simple_t(Lang, gp(P,GN)) --> preposicion_t(Lang, P), g_nominal_t(Lang, GN).
g_preposicional_simple_t(Lang, gp(P,GV)) --> preposicion_t(Lang, P), g_verbal_t(Lang, GV).


determinante_t(esp, det(X)) --> [X],{det(X,_)}.
determinante_t(eng, det(X)) --> [Y],{det(X,Y)}.
det(el, the).
det(la, the).
det(un, a).
det(una, a).
det(los, the).
det(las, the).
det(mi, my).
det('El', 'The').

nombre_t(esp, n(X)) --> [X],{n(X,_)}.
nombre_t(eng, n(X)) --> [Y],{n(X,Y)}.
n(hombre, man).
n(mujer, woman).
n(perro, dog).
n(gato, cat).
n(casa, house).
n('niño', child).
n('niña', girl).
n(amigo, friend).
n(ciudad, city).
n('José', 'Jose').
n('Josë', 'Jose').
n('María', 'Maria').
n('Marïa', 'Maria').
n('Hector', 'Hector').
n('Irene', 'Irene').
n('Filosofía', 'Philosophy').
n('Derecho', 'Law').
n(procesador, processor).
n('ratón', mouse).
n(derecho, law).
n(mesa, table).
n('café', coffee).
n('periódico', newspaper).
n(patatas, potatoes).
n(cerveza, beer).
n(paella, paella).
n(manzana, apple).
n(manzanas, apples).
n(rocodromo, 'climbing gym').
n(textos, texts).
n(herramienta, tool).
n(lento, slow).
n('ratón', mouse).
n(gato, cat).
n(vecino, neighbor).
n(novela, novel).
n(zumo, juice).
n(ayer, yesterday).
n(tardes, afternoons).
n(documentos, documents).

verbo_t(esp, v(X)) --> [X],{v(X,_)}.
verbo_t(eng, v(X)) --> [Y],{v(X,Y)}.
v(come, eats).
v(salta, jumps).
v(corre, runs).
v(nada, swims).
v(duerme, sleeps).
v(bebe, drinks).
v(lee, reads).
v(canta, sings).
v(estudia, studies).
v(toma, takes).
v(recoge, clears).
v(comen, eat).
v(beben, drink).
v(escala, climbs).
v('cazó', hunted).
v(es, is).
v(sirve, serves).
v(era, was).
v(prefiere, prefers).
v(vimos, saw).
v(escribir, write).

pronombre_t(esp, pro(X)) --> [X], {pro(X, _)}.
pronombre_t(eng, pro(X)) --> [Y], {pro(X, Y)}.
pro('él', he).
pro(ella, she).
pro(usted, you).
pro(nosotros, we).
pro(nosotras, we).
pro(vosotros, you).
pro(vosotras, you).
pro(ellos, they).
pro(ellas, they).

adjetivo_t(esp, adj(X)) --> [X], {adj(X, _)}.
adjetivo_t(eng, adj(X)) --> [Y], {adj(X, Y)}.
adj(grande, big).
adj(pequeno, small).
adj(feliz, happy).
adj(triste, sad).
adj('rápido', fast).
adj(lento, slow).
adj(bonito, beautiful).
adj(feo, ugly).
adj(bajo, short).
adj(moreno, brunette).
adj(alta, tall).
adj(delicado, delicate).
adj(fritas, fried).
adj(delicado, delicate).
adj(rojas, red).
adj('ágil', agile).
adj(potente, powerful).
adj(gris, grey).


adverbio_t(esp, adv(X)) --> [X], {adv(X, _)}.
adverbio_t(eng, adv(X)) --> [Y], {adv(X, Y)}.
adv(muy, very).
adv(bastante, quite).
adv('rápidamente', quickly).
adv(lentamente, slowly).
adv(siempre, always).
adv(nunca, never).
adv('aquí', here).
adv('allí', there).
adv(tarde, late).
adv(pronto, soon).
adv(mientras, while).
adv(solamente, only).

conjuncion_t(esp, conj(X)) --> [X], {conj(X, _)}.
conjuncion_t(eng, conj(X)) --> [Y], {conj(X, Y)}.
conj(y, and).
conj(e, and).
conj(o, or).
conj(u, or).
conj(pero, but).
conj(porque, because).
conj(aunque, although).
conj(que, that).
conj(cuando, when).
conj(mientras, while).
conj(sino, but).
conj(',', ',').

preposicion_t(esp, pre(X)) --> [X],{pre(X,_)}.
preposicion_t(eng, pre(X)) --> [Y],{pre(X,Y)}.
pre(en, in).
pre(por, by).
pre(de, of).
pre(para, to).
    
traduccion(EngSentence):-oracion_t(eng,X,EngSentence,[]), oracion_t(esp,X,OracionEsp,[]), write(OracionEsp).
translation(OracionEsp):-oracion_t(esp,X,OracionEsp,[]), oracion_t(eng,X,EngSentence,[]), write(EngSentence).
