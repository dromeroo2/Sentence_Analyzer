- encoding(utf8).
:- consult(draw).
:- discontiguous g_nominal/5.
:- discontiguous g_nominal/6.
:- style_check(-singleton).

%%%%%%%%%% ORACIONES %%%%%%%%%%

oracion(1,['José',es,moreno,y,'María',es,alta]).
oracion(2,['José', estudia, 'Filosofía', pero, 'Marïa', estudia, 'Derecho']).
oracion(3,['Marïa', toma, un, 'café', mientras, 'Josë', recoge, la, mesa]).
oracion(4,['José', toma, 'café', y, lee, el, 'periódico']).
oracion(5,['José', y, 'Hector', comen, patatas, fritas, y, beben, cerveza]).
oracion(6,['José', come, patatas, fritas, pero, 'María', prefiere, paella, aunque, 'Hector', toma, 'café', 'e', 'Irene', lee, una, novela]).
oracion(7,['Irene', canta, y, salta, mientras, 'José', estudia]).
oracion(8,['Hector', come, patatas, fritas, y, bebe, zumo, mientras, 'José', canta, y, salta, aunque, 'María', lee, una, novela]).
oracion(9,['José', que, es, 'ágil', escala, en, el, rocodromo, por, las, tardes]).
oracion(10,['José', que, es, muy, delicado, come, solamente, manzanas, rojas]).
oracion(11,['El', procesador, de, textos, que, es, una, herramienta, bastante, potente, sirve, para, escribir, documentos]).
oracion(12,['El', procesador, de, textos, es, una, herramienta, muy, potente, que, sirve, para, escribir, documentos, pero, es, bastante, lento]).
oracion(13,['El', 'ratón', que, 'cazó', el, gato, era, gris]).
oracion(14,['El', hombre, que, vimos, ayer, era, mi, vecino]).



% Función principal
analisis(Oracion):- lista_verbos(Verbos), tipo(Oracion,Verbos,[],[]).

% Comprobamos de que tipo es la oracion
tipo([Palabra|Resto],Verbos,Cont,OracionAux):-
member(Palabra,Verbos),tipo(Resto,Verbos,[Palabra|Cont],[Palabra|OracionAux]); %si está en la lista de verbos se añade al contador
not(member(Palabra,Verbos)),tipo(Resto,Verbos,Cont,[Palabra|OracionAux]).   %si no está en la lista de verbos no se añade

% Contamos los verbos y decidimos que tipo de oracion es
tipo([],_,Cont,OracionAux):-
length(Cont,N),N==1,reverse(OracionAux,OracionAux2),oracion(X,OracionAux2,[]),draw(X);   %si el numero de verbos es 1, se llama a oracion simple
length(Cont,N),N>1,reverse(OracionAux,OracionAux2),oracion_compuesta(X,OracionAux2,[]),draw(X).       %si el numero de verbos es mayor que 1, se llama a oracion compuesta

% Comprueba los verbos que hay en la oracion y los mete en una lista
lista_verbos(ListaVerbos):-lista_verbos([],ListaVerbos).
lista_verbos(L_Aux,ListaVerbos):-
                                 v(Verbo,_,_),  %comprobamos si es un verbo
                                not(member(Verbo,L_Aux)),!,       %vemos si ya está en la lista
                                lista_verbos([Verbo|L_Aux], ListaVerbos).   %si no está, lo metemos
lista_verbos(L_Aux,L). %si las dos listas son iguales


%Oraciones simples
oracion(o(GN,GV)) --> g_nominal(GN,_,NUM), g_verbal(GV,NUM,_).
oracion(o(GN,GV)) --> g_nominal(GN,_,NUM,PER), g_verbal(GV,NUM,PER).
oracion(o(GN,GV)) --> g_nominal(GN,_,NUM), g_verbal(GV,NUM,_), g_nominal(GN,_,_).
oracion(o(GV)) --> g_verbal(GV,_,_).

% Oraciones subordinadas
oracion_subordinada(os(GN,GV)) -->  g_nominal(GN,_,NUM), g_verbal(GV,_,Num).
oracion_subordinada(os(GV)) -->  g_verbal(GV,_,_).
oracion_sub(os(P,GV)) --> conjuncionSubordinante(P), g_verbal(GV,_,_).


% Oraciones compuestas
oracion_compuesta(X,Oracion,[]):- oracion_subordinada(X,Oracion,[]).
oracion_compuesta(oc(O1,C,O2)) --> oracion(O1), conjuncionCoordinante(C), oracion(O2).
oracion_compuesta(oc(O1,C,O2)) --> oracion_subordinada(O1), conjuncionCoordinante(C), oracion(O2).
oracion_compuesta(oc(S1,C1,S2,C2,O1)) --> oracion_subordinada(S1), conjuncionCoordinante(C1), oracion_subordinada(S2), conjuncionCoordinante(C2), oracion(O1).
oracion_compuesta(oc(O1,C1,O2,C2,O3,C3,O4)) --> oracion(O1), conjuncionCoordinante(C1), oracion(O2), conjuncionCoordinante(C2), oracion(O3), conjuncionCoordinante(C3), oracion(O4).


% Grupos Nominales
g_nominal(gn(N),GEN,NUM) --> nombre(N,GEN,NUM).
g_nominal(gn(N),GEN,s) --> nombrep(N,GEN,_).
g_nominal(gn(N,CONJ,O),GEN,s) --> nombrep(N,GEN,_), conjuncionSubordinante(CONJ), nombrep(O,GEN,_).
g_nominal(gn(GN,GP),GEN,NUM) --> g_nom(GN,GEN,NUM), g_preposicional(GP).
g_nominal(gn(GN,GA),GEN,NUM) --> g_nom_conc(GN,GEN,NUM), g_adjetival(GA,GEN,NUM).
g_nominal(gn(N,GA),GEN,NUM) --> nombre(N,GEN,NUM), g_adjetival(GA,GEN,NUM).
g_nominal(gn(N,GA,OR),GEN,NUM) --> nombre(N,GEN,NUM), g_adjetival(GA,GEN,NUM), oracion_sub(OR).
g_nominal(gn(N,GP),GEN,NUM) --> nombre(N,GEN,NUM), g_preposicional(GP).
g_nominal(gn(D,N),GEN,NUM) --> determinante(D,GEN,NUM), nombre(N,GEN,NUM).
g_nominal(gn(D,GN),GEN,NUM) --> determinante(D,GEN,NUM),g_nom(GN,GEN,NUM).
g_nominal(gn(D,N,GA),GEN,NUM) --> determinante(D,GEN,NUM), nombre(N,GEN,NUM), g_adjetival(GA,GEN,NUM).
g_nominal(gn(D,A,N),GEN,NUM) --> determinante(D,GEN,NUM), adjetivo(A,GEN,NUM), nombre(N,GEN,NUM).
g_nominal(gn(N1,C,N2),GEN,p,tercera) --> nombrep(N1,GEN,_), conjuncionCoordinante(C), nombrep(N2,GEN,_).
g_nominal(gn(N1,C,N2),m,p,tercera) --> nombrep(N1,_,_), conjuncionCoordinante(C), nombrep(N2,_,_).
g_nominal(gn(D1,N1,C,D2,N2),m,p) --> determinante(D1,GEN1,NUM1), nombre(N1,GEN1,NUM1), conjuncionCoordinante(C), determinante(D2,GEN2,NUM2), nombre(N2,GEN2,NUM2).
g_nominal(gn(PronP),GEN,NUM,PER) --> pronombre(PronP,GEN,NUM,PER).
g_nominal(gn(GN,GP,OR),GEN,NUM) --> g_nom(GN,GEN,NUM), g_preposicional(GP), oracion_sub(OR).
g_nominal(gn(NP,OR),GEN,NUM) --> nombrep(NP,GEN,NUM), oracion_sub(OR).
g_nominal(gn(D,N,OR),GEN,NUM) --> determinante(D,GEN,NUM), nombre(N,GEN,NUM), oracion_sub(OR).

g_nom_conc(gn(GN1,C,GN2),GEN,p) --> g_nom(GN1,GEN,_), conjuncionCoordinante(C), g_nom(GN2,GEN,_).
g_nom_conc(gn(GN1,C,GN2),m,p) --> g_nom(GN1,_,_), conjuncionCoordinante(C), g_nom(GN2,_,_).
g_nom(gn(D,N),GEN,NUM) --> determinante(D,GEN,NUM), nombre(N,GEN,NUM).


% Grupos Verbales
g_verbal(gv(V),NUM,PER) --> verbo(V,NUM,PER).
g_verbal(gv(V,GN),NUM,PER) --> verbo(V,NUM,PER), g_nominal(GN,_,_).
g_verbal(gv(V,GN,GP),NUM,PER) --> verbo(V,NUM,PER), g_nominal(GN,_,_), g_preposicional(GP).
g_verbal(gv(V,GA),NUM,PER) --> verbo(V,NUM,PER), g_adjetival(GA,_,_).
g_verbal(gv(V,GP),NUM,PER) --> verbo(V,NUM,PER), g_preposicional(GP).
g_verbal(gv(V,Adv),NUM,PER) --> verbo(V,NUM,PER), g_adverbial(Adv).
g_verbal(gv(V,Adv,GN),NUM,PER) --> verbo(V,NUM,PER), g_adverbial(Adv), g_nominal(GN,_,_).
g_verbal(gv(Adv,V,GP),NUM,PER) --> g_adverbial(Adv), verbo(V,NUM,PER), g_preposicional(GP).
g_verbal(gv(V,OR),NUM,PER) --> verbo(V,NUM,PER), oracion_sub(OR).
g_verbal(gv(V,GN,OR),NUM,PER) --> verbo(V,NUM,PER), g_nominal(GN,_,_), oracion_sub(OR).

% Grupos Preposicionales
g_preposicional(gp(P,GN)) --> preposicion(P), g_nominal(GN,_,_).
g_preposicional(gp(P,GN)) --> preposicion(P), g_nominal(GN,_,_,_).
g_preposicional(gp(P,GV)) --> preposicion(P), g_verbal(GV,_,_).

% Grupos Adjetivales
g_adjetival(ga(A),GEN,NUM) --> adjetivo(A,GEN,NUM).
g_adjetival(ga(A,GP),GEN,NUM) --> adjetivo(A,GEN,NUM), g_preposicional(GP).
g_adjetival(ga(Adv,A),GEN,NUM) --> g_adverbial(Adv), adjetivo(A,GEN,NUM).

% Grupos Adverbiales
g_adverbial(gadv(Adv)) --> adverbio(Adv).
g_adverbial(gadv(Adv1,Adv2)) --> adverbio(Adv1), adverbio(Adv2).
g_adverbial(gadv(Adv1,Adv2,GP)) --> adverbio(Adv1), adverbio(Adv2), g_preposicional(GP).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% SIMPLIFICACIÓN DE ORACIONES %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Sirve para las oraciones 1, 2 y 3 ya que su estructura es similar.
compuesta_simplifica1(o(GN1,V1)) --> compuesta1(o_comp(GN1,V1,_,_,_),GEN,NUM,PER).
compuesta_simplifica1(o(GN2,V2)) --> compuesta1(o_comp(_,_,_,GN2,V2),GEN,NUM,PER).

%Sirve para las oraciones 4 y 5 que tienen una estructura similar.
subordinada_simplifica1(o(GN1,V1)) --> subordinada1(o_sub(GN1,V1,_,_),GEN,NUM,PER).
subordinada_simplifica1(o(GN2,V2)) --> subordinada1(o_sub(GN2,_,_,V2),GEN,NUM,PER).

%Sirve para la oración 6.
compuesta_simplifica2(o(GN1,V1)) --> compuesta2(o_comp(GN1,V1,_,_,_,_,_,_,_,_,_),GEN,NUM,PER).
compuesta_simplifica2(o(GN2,V2)) --> compuesta2(o_comp(_,_,_,GN2,V2,_,_,_,_,_,_),GEN,NUM,PER).
compuesta_simplifica2(o(GN3,V3)) --> compuesta2(o_comp(_,_,_,_,_,_,GN3,V3,_,_,_),GEN,NUM,PER).
compuesta_simplifica2(o(GN4,V4)) --> compuesta2(o_comp(_,_,_,_,_,_,_,_,_,GN4,V4),GEN,NUM,PER).

%Sirve para la oración 7.
compuesta_simplifica3(o(GN1,V1)) --> compuesta3(o_comp(GN1,V1,_,_,_,_,_),GEN,NUM,PER).
compuesta_simplifica3(o(GN2,V2)) --> compuesta3(o_comp(GN2,_,_,V2,_,_,_),GEN,NUM,PER).
compuesta_simplifica3(o(GN3,V3)) --> compuesta3(o_comp(_,_,_,_,_,GN3,V3),GEN,NUM,PER).

%Sirve para la oración 8.
compuesta_simplifica4(o(GN1,V1)) --> compuesta4(o_comp(GN1,V1,_,_,_,_,_,_,_,_,_,_),GEN,NUM,PER).
compuesta_simplifica4(o(GN1,V2)) --> compuesta4(o_comp(GN1,_,_,V2,_,_,_,_,_,_,_,_),GEN,NUM,PER).
compuesta_simplifica4(o(GN2,V3)) --> compuesta4(o_comp(_,_,_,_,_,GN2,V3,_,_,_,_,_),GEN,NUM,PER).
compuesta_simplifica4(o(GN2,V4)) --> compuesta4(o_comp(_,_,_,_,_,GN2,_,_,V4,_,_,_),GEN,NUM,PER).
compuesta_simplifica4(o(GN3,V5)) --> compuesta4(o_comp(_,_,_,_,_,_,_,_,_,_,GN3,V5),GEN,NUM,PER).

%Sirve para la oración 9 y 10 ya que tienen estructura similar.
subordinada_simplifica2(o(GN1,V1)) --> subordinada2(o_sub(GN1,_,V1,_),GEN,NUM,PER).
subordinada_simplifica2(o(GN1,V2)) --> subordinada2(o_sub(GN1,_,_,V2),GEN,NUM,PER).

%Sirve para la oracion 11, 13 Y 14 que tienen una estructura similar
subordinada_simplifica3(o(GN1,V1)) --> subordinada3(o_sub(GN1,_,V1,_),NUM,PER).
subordinada_simplifica3(o(GN1,V2)) --> subordinada3(o_sub(GN1,_,_,V2),NUM,PER).

%Sirve para la oracion 12.
subordinada_simplifica4(o(GN1,V1)) --> subordinada4(o_sub(GN1,V1,_,_,_,_),GEN,NUM,PER).
subordinada_simplifica4(o(GN1,V2)) --> subordinada4(o_sub(GN1,_,_,V2,_,_),GEN,NUM,PER).
subordinada_simplifica4(o(GN1,V3)) --> subordinada4(o_sub(GN1,_,_,_,_,V3),GEN,NUM,PER).

compuesta1(o_comp(GN1,V1,C,GN2,V2),GEN,NUM,PER) --> g_nominal(GN1,_,s), g_verbal(V1,NUM,PER), conjuncionCoordinante(C), g_nominal(GN2,_,s), g_verbal(V2,NUM,PER).
subordinada1(o_sub(GN1,V1,C,V2),GEN,NUM,PER) --> g_nominal(GN1,GEN,s), g_verbal(V1,NUM,PER), conjuncionSubordinante(C), g_verbal(V2,NUM,PER).
compuesta2(o_comp(GN1,V1,C1,GN2,V2,C2,GN3,V3,C3,GN4,V4),GEN,NUM,PER) --> g_nominal(GN1,_,s), g_verbal(V1,NUM,PER), conjuncionCoordinante(C1), g_nominal(GN2,_,s), g_verbal(V2,NUM,PER), conjuncionCoordinante(C2), g_nominal(GN3,_,s), g_verbal(V3,NUM,PER), conjuncionCoordinante(C3), g_nominal(GN4,_,s), g_verbal(V4,NUM,PER).
compuesta3(o_comp(GN1,V1,C1,V2,C2,GN2,V3),GEN,NUM,PER) --> g_nominal(GN1,_,s), g_verbal(V1,NUM,PER), conjuncionSubordinante(C1), g_verbal(V2,NUM,PER), conjuncionCoordinante(C2), g_nominal(GN2,_,s), g_verbal(V3,NUM,PER).
compuesta4(o_comp(GN1,V1,C1,V2,C2,GN2,V3,C3,V4,C4,GN3,V5),GEN,NUM,PER) --> g_nominal(GN1,_,s), g_verbal(V1,NUM,PER), conjuncionSubordinante(C1), g_verbal(V2,NUM,PER), conjuncionCoordinante(C2), g_nominal(GN2,_,s), g_verbal(V3,NUM,PER), conjuncionSubordinante(C3), g_verbal(V4,NUM,PER), conjuncionCoordinante(C4), g_nominal(GN3,_,s), g_verbal(V5,NUM,PER).   
subordinada2(o_sub(GN1,C,V1,V2),GEN,NUM,PER) -->  g_nominal(GN1,GEN,s), conjuncionSubordinante(C), g_verbal(V1,NUM,PER), g_verbal(V2,NUM,PER).
subordinada3(o_sub(GN1,C,V1,V2),_,_) --> g_nominal(GN1,GEN,NUM), conjuncionSubordinante(C), g_verbal(V1,_,_), g_verbal(V2,_,_).
subordinada4(o_sub(GN1,V1,C1,V2,C2,V3),GEN,NUM,PER) --> g_nominal(GN1,GEN,NUM), g_verbal(V1,NUM,PER), conjuncionSubordinante(C1), g_verbal(V2,NUM,PER), conjuncionSubordinante(C2), g_verbal(V3,NUM,PER).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% DICCIONARIO %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%Determinantes (det). Complementados con género y número
determinante(det(X), G, N) --> [X], {det(X,G,N)}.
det(el, m, s).
det('El', m, s).
det(la, f, s).
det(los, m, p).
det(las, f, p).
det(un, m, s).
det(una, f, s).
det(unos, m, p).
det(unas, f, p).
det(toda, f, s).
det(mi, m, s).
det(mi, f, s).
det(su,f,s).
det(su,m,s).
det(esos,m,p).

%Pronombres (pr). Complementados con género, número y persona del mismo.
pronombre(pr(X),G,N,P) --> [X], {pr(X,G,N,P)}.
pr(yo, m, s, p).
pr('tú', m, s, s).
pr('tí', f, s, s).
pr('él', m, s, t).
pr(ella, f, s, t).
pr(nosotros, m, p, p).
pr(vosotros, m, p, s).
pr(ellos, m, p, t).
pr(nosotras, f, p, p).
pr(vosotras, f, p, s).
pr(ellas, f, p, t).

%Nombres (n). Complementados con género y número del mismo.
nombre(n(X),G,N) --> [X], {n(X,G,N)}.
n(gato, m, s).
n(casa, f, s).
n(hombre, m, s).
n(mujer, f, s).
n(manzana, f, s).
n(manzanas, f, p).
n('ratón', m, s).
n(alumno, m, s).
n(lugar, m, s).
n('Filosofía', f, s).
n('Derecho', m, s).
n('café', m, s).
n(mesa, f, s).
n('periódico', m, s).
n(patatas, f, p).
n(cerveza, f, s).
n(paella, f, s).
n(novela, f, s).
n(zumo, m, s).
n(rocodromo, m, s).
n(tardes, f, p).
n(procesador, m, s).
n(textos, m, p).
n(herramienta, f, s).
n(documentos, m, p).
n(vecino, m, s).

%Nombres propios (np). Complementados con género, número y persona del mismo.
nombrep(np(X),G,N) --> [X], {np(X,G,N)}.
np('Juan',m,s).
np('José',m,s).
np('Josë',m,s).
np('Irene',f,s).
np('María',f,s).
np('Marïa',f,s).
np('Madrid',m,s).
np('Hector',m,s).
np('Universidad',f,s).

%Verbos (v). Complementados con número y persona del mismo.
verbo(v(X),N,P) --> [X], {v(X,N,P)}.
v(ama,s,t).
v(come, s,t).
v(comen, p,t).
v(canta, s,t).
v(vimos, p,p).
v(era, s,t).
v(estudia, s,t).
v(es, s,t).
v(recoge, s,t).
v(toma, s, t).
v(lee, s, t).
v(beben, p, t).
v(bebe, s, t).
v(prefiere, s, t).
v(salta, s, t).
v(escala, s, t).
v(sirve, s, t).
v(escribir, s, _).
v('cazó', s, t).

%Adjetivos (adj). Complementados con género y número del mismo.
adjetivo(adj(X),G,N) --> [X], {adj(X,G,N)}.
adj(roja, f, s).
adj(rojas, f, p).
adj(gris, m, s).
adj(moreno, m, s).
adj(alta, f, s).
adj(fritas, f, p).
adj(potente, f, s).
adj(potente, m, s).
adj(delicado, m, s).
adj(lento, m, s).
adj('ágil', m, s).

%Preposiciones (prep).
preposicion(prep(X)) --> [X], {prep(X)}.
prep(a).
prep(ante).
prep(bajo).
prep(cabe).
prep(con).
prep(contra).
prep(de).
prep(desde).
prep(en).
prep(durante).
prep(entre).
prep(hacia).
prep(hasta).
prep(mediante).
prep(para).
prep(por).
prep('según').
prep(sin).
prep(so).
prep(sobre).
prep(tras).
prep(versus).
prep('vía').
prep(del).

%Conjunciones coordinantes (conjC).
conjuncionCoordinante(conjC(X)) --> [X], {conjC(X)}.
conjC(y).
conjC('e').
conjC(mientras).
conjC(pero).
conjC(aunque).

%Conjunciones subordinantes (conjS).
conjuncionSubordinante(conjS(X)) --> [X], {conjS(X)}.
conjS(que).
conjS(pero).
conjS(mientras).
conjS(si).
conjS(y).

%Adverbios (adv).
adverbio(adv(X)) --> [X], {adv(X)}.
adv(muy).
adv(solamente).
adv(bastante).
adv(ayer).
