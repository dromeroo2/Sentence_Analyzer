:- consult(draw).
:- discontiguous adjective_g/4.
:- discontiguous nominal_g/5.
:- discontiguous nominal_g/4.
:- style_check(-singleton).

%%%%%%%%%% ORACIONES %%%%%%%%%%

sentence(1,['Jose', is, brunette, and, 'Maria', is, tall]).
sentence(2,['Jose', studies, 'Philosophy', but, 'Maria', studies, 'Law']).
sentence(3,['Maria', drinks, a, coffee, while, 'Jose', clears, the, table]).
sentence(4,['Jose', drinks, a, coffee, and, reads, the, newspaper]).
sentence(5,['Jose', and, 'Hector', eat, fried, potatoes, and, drink, beer]).
sentence(6,['Jose', eats, fried, potatoes, but, 'Maria', prefers, paella, although, 'Hector', drinks, coffee, and, 'Irene', reads, a, novel]).
sentence(7,['Irene', sings, and, jumps, while, 'Jose', 'studies']).
sentence(8,['Hector', eats, fried, potatoes, and, drinks, juice, while, 'Jose', sings, and, jumps, although, 'Maria', reads, a, novel]).
sentence(9,['Jose',that, is, agile, climbs, in, the, 'climbing gym', by, the, afternoons]).
sentence(10,['Jose',that, is, very, delicate, eats, only, red, apples]).
sentence(11,['The', processor, of, texts, that, is, a, tool, very, powerful, serves, to, write, documents]).
sentence(12,['The', processor, of, texts, is, a, tool, very, powerful, that, serves, to, write, documents, but, is, quite, slow]).
sentence(13,['The', mouse, that, hunted, the, cat, was, grey]).
sentence(14,['The', man, that, saw, yesterday, was, my, neighbor]).


% Función principal
analysis(Sentence):-list_verbs(Verbs), type(Sentence,Verbs,[],[]).

% Comprobamos de que type es la sentence
type([Palabra|Resto],Verbs,Cont,OracionAux):-
member(Palabra,Verbs),type(Resto,Verbs,[Palabra|Cont],[Palabra|OracionAux]); %si está en la lista de verbos se añade al contador
not(member(Palabra,Verbs)),type(Resto,Verbs,Cont,[Palabra|OracionAux]).   %si no está en la lista de verbos no se añade

% Contamos los verbos y decidimos que type de sentence es
type([],_,Cont,OracionAux):-
length(Cont,N),N==1,reverse(OracionAux,OracionAux2),sentence(X,OracionAux2,[]),draw(X);   %si el numero de verbos es 1, se llama a sentence simple
length(Cont,N),N>1,reverse(OracionAux,OracionAux2),complex_sentence(X,OracionAux2,[]),draw(X).       %si el numero de verbos es mayor que 1, se llama a sentence compuesta

% Comprueba los verbos que hay en la sentence y los mete en una lista
list_verbs(ListaVerbos):-list_verbs([],ListaVerbos).
list_verbs(L_Aux,ListaVerbos):-
                                 vb(Verbo,_,_),  %comprobamos si es un verb
                                not(member(Verbo,L_Aux)),!,       %vemos si ya está en la lista
                                list_verbs([Verbo|L_Aux], ListaVerbos).   %si no está, lo metemos
list_verbs(L_Aux,L). %si las dos listas son iguales

%%%%%%%%%%%%%%%%%%%%%%%% REGLAS DE LA GRAMÁTICA %%%%%%%%%%%%%%%%%%%%%%%%%

%Oraciones simples
sentence(o(GN,GV)) --> nominal_g(GN,NUM), verbal_g(GV,NUM,_).


% Oraciones compuestas
complex_sentence(X,Sentence,[]):- subordinated_sentence(X,Sentence,[]).
complex_sentence(oc(O1,C,O2)) --> sentence(O1), coordinating_conjunction(C), sentence(O2).
complex_sentence(oc(S1,C1,S2,C2,O1)) --> subordinated_sentence(S1), coordinating_conjunction(C1), subordinated_sentence(S2), coordinating_conjunction(C2), sentence(O1).
complex_sentence(oc(O1,C,O2)) --> sentence(O1), coordinating_conjunction(C), sentence(O2).
complex_sentence(oc(O1,C1,O2,C2,O3,C3,O4)) --> sentence(O1), coordinating_conjunction(C1), sentence(O2), coordinating_conjunction(C2), sentence(O3), coordinating_conjunction(C3), sentence(O4).

% Oraciones subordinates
subordinated_sentence(os(GN,GV)) -->  nominal_g(GN,NUM), verbal_g(GV,_,Num).
subordinated_sentence(os(GN,GV)) -->  nominal_g(GN,NUM,PER), verbal_g(GV,_,Num).
subordinated_sentence(os(GN)) -->  nominal_g(GN,NUM,PER).
subordinated_sentence(os(GV)) -->  verbal_g(GV,_,_).
sub_sentence(os(P,GV)) --> subordinating_conjunction(P), verbal_g(GV,_,_).


% Grupos nominales
nominal_g(gn(N),NUM,PER) --> noun(N,NUM,PER).
nominal_g(gn(N),s) --> proper_noun(N,_).
nominal_g(gn(N,CONJ,O),s) --> proper_noun(N,_), subordinating_conjunction(CONJ), proper_noun(O,_).
nominal_g(gn(GN,GP),NUM,PER) --> nom_g(GN,NUM,PER), prepositional_g(GP).
nominal_g(gn(GN,GA),NUM,PER) --> nom_g_conc(GN,NUM), adjective_g(GA,NUM,PER).
nominal_g(gn(D,N,GA),NUM,PER) --> determinant(D,NUM), noun(N,NUM,PER), adjective_g(GA,NUM).
nominal_g(gn(GN,GP,OR),NUM,PER) --> nom_g(GN,NUM,PER), prepositional_g(GP), sub_sentence(OR).
nominal_g(gn(NP,OR),NUM) --> proper_noun(NP,NUM), sub_sentence(OR).
nominal_g(gn(D,N),NUM,PER) --> determinant(D,NUM), noun(N,NUM,PER).
nominal_g(gn(D,N,OR),NUM,PER) --> determinant(D,NUM), noun(N,NUM,PER), sub_sentence(OR).

nom_g_conc(gn(GN1,C,GN2),p) --> nom_g(GN1,_,_), coordinating_conjunction(C), nom_g(GN2,_,_).
nom_g_conc(gn(GN1,C,GN2),m,p) --> nom_g(GN1,_,_), coordinating_conjunction(C), nom_g(GN2,_,_).
nom_g(gn(D,N),NUM,PER) --> determinant(D,NUM), noun(N,NUM,PER).


% Grupos verbales
verbal_g(gv(V),NUM,PER) --> verb(V,NUM,PER).
verbal_g(gv(V,GN),NUM,PER) --> verb(V,NUM,PER), nominal_g(GN,_,_).
verbal_g(gv(V,GA),NUM,PER) --> verb(V,NUM,PER), adjective_g(GA,_).
verbal_g(gv(V,GA),NUM,PER) --> verb(V,NUM,PER), adjective_g(GA,_,_).
verbal_g(gv(V,Adv),NUM,PER) --> verb(V,NUM,PER), adverbial_g(Adv).
verbal_g(gv(V,Adv,GN),NUM,PER) --> verb(V,NUM,PER), adverbial_g(Adv), nominal_g(GN,_,_).
verbal_g(gv(V,Adv,GA),NUM,PER) --> verb(V,NUM,PER), adverbial_g(Adv), adjective_g(GA,_,_).
verbal_g(gv(V,GP),NUM,PER) --> verb(V,NUM,PER), prepositional_g(GP).
verbal_g(gv(V,OR),NUM,PER) --> verb(V,NUM,PER), sub_sentence(OR).
verbal_g(gv(V,GN,OR),NUM,PER) --> verb(V,NUM,PER), nominal_g(GN,_,_), sub_sentence(OR).
verbal_g(gv(V,GA,OR),NUM,PER) --> verb(V,NUM,PER), adjective_g(GA,_,_), sub_sentence(OR).

% Grupos Adjetivales
adjective_g(ga(A),NUM) --> adjetive(A,NUM).
adjective_g(ga(A,N),NUM,PER) --> adjetive(A,NUM), noun(N,NUM,PER).
adjective_g(ga(Adv,A),NUM) --> adverbial_g(Adv), adjetive(A,NUM).

%Grupos Adverbiales
adverbial_g(gadv(Adv)) --> adverb(Adv).

% Grupos Preposicionales
prepositional_g(gp(P,GN)) --> preposition(P), nominal_g(GN,_,_).
prepositional_g(gp(P,GV)) --> preposition(P), verbal_g(GV,_,_).


%%%%%%%%%%%%%%%%%%%%%%%%% SIMPLIFICACIÓN DE ORACIONES %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Sirve para las oraciones 1, 2 y 3 ya que su estructura es similar.
composite_simplified1(o(GN1,V1)) --> complex1(o_comp(GN1,V1,_,_,_),NUM,PER).
composite_simplified1(o(GN2,V2)) --> complex1(o_comp(_,_,_,GN2,V2),NUM,PER).

%Sirve para las oraciones 4 y 5 que tienen una estructura similar.
subordinate_simplified1(o(GN1,V1)) --> subordinate1(o_sub(GN1,V1,_,_),NUM,PER).
subordinate_simplified1(o(GN2,V2)) --> subordinate1(o_sub(GN2,_,_,V2),NUM,PER).

%Sirve para la oración 6.
composite_simplified2(o(GN1,V1)) --> complex2(o_comp(GN1,V1,_,_,_,_,_,_,_,_,_),NUM,PER).
composite_simplified2(o(GN2,V2)) --> complex2(o_comp(_,_,_,GN2,V2,_,_,_,_,_,_),NUM,PER).
composite_simplified2(o(GN3,V3)) --> complex2(o_comp(_,_,_,_,_,_,GN3,V3,_,_,_),NUM,PER).
composite_simplified2(o(GN4,V4)) --> complex2(o_comp(_,_,_,_,_,_,_,_,_,GN4,V4),NUM,PER).

%Sirve para la oración 7.
composite_simplified3(o(GN1,V1)) --> complex3(o_comp(GN1,V1,_,_,_,_,_),NUM,PER).
composite_simplified3(o(GN2,V2)) --> complex3(o_comp(GN2,_,_,V2,_,_,_),NUM,PER).
composite_simplified3(o(GN3,V3)) --> complex3(o_comp(_,_,_,_,_,GN3,V3),NUM,PER).

%Sirve para la oración 8.
composite_simplified4(o(GN1,V1)) --> complex4(o_comp(GN1,V1,_,_,_,_,_,_,_,_,_,_),NUM,PER).
composite_simplified4(o(GN1,V2)) --> complex4(o_comp(GN1,_,_,V2,_,_,_,_,_,_,_,_),NUM,PER).
composite_simplified4(o(GN2,V3)) --> complex4(o_comp(_,_,_,_,_,GN2,V3,_,_,_,_,_),NUM,PER).
composite_simplified4(o(GN2,V4)) --> complex4(o_comp(_,_,_,_,_,GN2,_,_,V4,_,_,_),NUM,PER).
composite_simplified4(o(GN3,V5)) --> complex4(o_comp(_,_,_,_,_,_,_,_,_,_,GN3,V5),NUM,PER).

%Sirve para la oración 9 y 10 ya que tienen estructura similar.
subordinate_simplified2(o(GN1,V1)) --> subordinate2(o_sub(GN1,_,V1,_),NUM,PER).
subordinate_simplified2(o(GN1,V2)) --> subordinate2(o_sub(GN1,_,_,V2),NUM,PER).

%Sirve para la sentence 11, 13 Y 14 que tienen una estructura similar
subordinate_simplified3(o(GN1,V1)) --> subordinate3(o_sub(GN1,_,V1,_),NUM,PER).
subordinate_simplified3(o(GN1,V2)) --> subordinate3(o_sub(GN1,_,_,V2),NUM,PER).

%Sirve para la sentence 12.
subordinate_simplified4(o(GN1,V1)) --> subordinate4(o_sub(GN1,V1,_,_,_,_),NUM,PER).
subordinate_simplified4(o(GN1,V2)) --> subordinate4(o_sub(GN1,_,_,V2,_,_),NUM,PER).
subordinate_simplified4(o(GN1,V3)) --> subordinate4(o_sub(GN1,_,_,_,_,V3),NUM,PER).


complex1(o_comp(GN1,V1,C,GN2,V2),NUM,PER) --> nominal_g(GN1,s), verbal_g(V1,NUM,PER), coordinating_conjunction(C), nominal_g(GN2,s), verbal_g(V2,NUM,PER).
subordinate1(o_sub(GN1,V1,C,V2),NUM,PER) --> nominal_g(GN1,s), verbal_g(V1,NUM,PER), subordinating_conjunction(C), verbal_g(V2,NUM,PER).
complex2(o_comp(GN1,V1,C1,GN2,V2,C2,GN3,V3,C3,GN4,V4),NUM,PER) --> nominal_g(GN1,s), verbal_g(V1,NUM,PER), coordinating_conjunction(C1), nominal_g(GN2,s), verbal_g(V2,NUM,PER), coordinating_conjunction(C2), nominal_g(GN3,s), verbal_g(V3,NUM,PER), coordinating_conjunction(C3), nominal_g(GN4,s), verbal_g(V4,NUM,PER).
complex3(o_comp(GN1,V1,C1,V2,C2,GN2,V3),NUM,PER) --> nominal_g(GN1,s), verbal_g(V1,NUM,PER), subordinating_conjunction(C1), verbal_g(V2,NUM,PER), coordinating_conjunction(C2), nominal_g(GN2,s), verbal_g(V3,NUM,PER).
complex4(o_comp(GN1,V1,C1,V2,C2,GN2,V3,C3,V4,C4,GN3,V5),NUM,PER) --> nominal_g(GN1,s), verbal_g(V1,NUM,PER), subordinating_conjunction(C1), verbal_g(V2,NUM,PER), coordinating_conjunction(C2), nominal_g(GN2,s), verbal_g(V3,NUM,PER), subordinating_conjunction(C3), verbal_g(V4,NUM,PER), coordinating_conjunction(C4), nominal_g(GN3,s), verbal_g(V5,NUM,PER).   
subordinate2(o_sub(GN1,C,V1,V2),NUM,PER) -->  nominal_g(GN1,s), subordinating_conjunction(C), verbal_g(V1,NUM,PER), verbal_g(V2,NUM,PER).
subordinate3(o_sub(GN1,C,V1,V2),_,_) --> nominal_g(GN1,NUM,PER), subordinating_conjunction(C), verbal_g(V1,_,_), verbal_g(V2,_,_).
subordinate4(o_sub(GN1,V1,C1,V2,C2,V3),NUM,PER) --> nominal_g(GN1,NUM,PER), verbal_g(V1,NUM,PER), subordinating_conjunction(C1), verbal_g(V2,NUM,PER), subordinating_conjunction(C2), verbal_g(V3,NUM,PER).


%%%%%%%%%%%%%%%%%%%%%%%% DICCIONARIO %%%%%%%%%%%%%%%%%%%%%%%%%

%Determinantes (deter). Complementeados con número.
determinant(deter(X),N) --> [X], {deter(X,N)}.
deter(the, s).
deter(the, p).
deter('The',s).
deter('The',p).
deter(my,s).
deter(a,s).

%Pronombres (pron). Complementados con número y persona.
pronombre(pron(X),N,P) --> [X], {pron(X,N,P)}.
pron('I',s,p).
pron('You',s,s).
pron('He',s,t).
pron('She',s,t).
pron('It',s,t).
pron('We',p,p).
pron('You',p,s).
pron('They',p,t).

%Nombres (no). Complementados con número y persona.
noun(no(X),N,P) --> [X], {no(X,N,P)}.
no(cat,s,t).
no(house,s,t).
no(man,s,t).
no(women,s,t).
no(apple,s,t).
no(apples,p,t).
no(mouse,s,t).
no(mice,p,t).
no(student,s,t).
no(place,s,t).
no('Philosophy',s,t).
no('Law',s,t).
no(coffee,s,t).
no(table,s,t).
no(newspaper,s,t).
no(potatoes,p,t).
no(beer,s,t).
no(paella,s,t).
no(novel,s,t).
no(juice,s,t).
no('climbing gym',s,t).
no(afternoons,p,t).
no(processor,s,t).
no(texts,p,t).
no(tool,s,t).
no(documents,p,t).
no(neighbor,s,t).

%Nombres propios (pn). Complementados con número.
proper_noun(pn(X),N) --> [X],{pn(X,N)}.
pn('Juan',s).
pn('Jose',s).
pn('Irene',s).
pn('Maria',s).
pn('Madrid',s).
pn('Hector',s).
pn('University',s).

%Verbs (vb). Complementados con número y persona.
verb(vb(X),N,P) --> [X], {vb(X,N,P)}.
vb(loves,s,t).
vb(eats,s,t).
vb(eat,p,t).
vb(sings,s,t).
vb(saw,p,p).
vb(was,s,t).
vb(studies,s,t).
vb(is,s,t).
vb(clears,s,t).
vb(drinks,s,t).
vb(reads,s,t).
vb(drink,p,t).
vb(prefers,s,t).
vb(jumps,s,t).
vb(climbs,s,t).
vb(serves,s,t).
vb('write',s,t).
vb(hunted,s,t).

%Adjetivos (adjv). Complementados con número.
adjetive(adjv(X),N) --> [X], {adjv(X,N)}.
adjv(red,s).
adjv(red,p).
adjv(grey,s).
adjv(brunette,s).
adjv(tall,s).
adjv(fried,p).
adjv(powerful,s).
adjv(delicate,s).
adjv(slow,s).
adjv(agile,s).

%Preposiciones (prepo).
preposition(prepo(X)) --> [X], {prepo(X)}.
prepo(in).
prepo(of).
prepo(to).
prepo(by).

%Conjunciones coordinantes (corConj).
coordinating_conjunction(corConj(X)) --> [X], {corConj(X)}.
corConj(and).
corConj(while).
corConj(but).
corConj(although).

%Conjunciones subordinantes (subConj).
subordinating_conjunction(subConj(X)) --> [X], {subConj(X)}.
subConj(that).
subConj(but).
subConj(while).
subConj(if).
subConj(and).

%Adverbios (advb).
adverb(advb(X)) --> [X], {advb(X)}.
advb(very).
advb(only).
advb(quite).
advb(yesterday).
