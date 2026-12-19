appartient(X, [X|_]):-!.
appartient(X, [_,Y|L]):-appartient(X,[Y|L]).
premier(X,[X|_]).
dernier(X,[X]).
dernier(X,[_,Y|L]):-dernier(X,[Y|L]).
avantdernier(X,[X,_]).
avantdernier(X,[_,Y,Z|L]):-avantdernier(X,[Y,Z|L]).
supprimerK(1,[_|L],L):-!.
supprimerK(K,[X,Y|L1],[X|L2]):-K2 is K-1,
    supprimerK(K2,[Y|L1],L2).
%
substitue(_,_,[],[]). %important a  rajouter sinon on aura false
substitue(X,Y,[X|L1],[Y|L2]):-!,
    substitue(X,Y,L1,L2).
substitue(X,Y,[Z|L1],[Z|L2]):-substitue(X,Y,L1,L2).
longueur([],0).
longueur([_|L],K):-longueur(L,K2),
    K is K2+1.
somme([X],X).
somme([X,Y|L1],S):-somme([Y|L1],S2),
    S is S2+X.
affiche1([]).

affiche1([X|L]):-write(X),
    nl,
    affiche1(L).
affiche2([]).
affiche2([X|L]):-affiche2(L),
    write(X),
    nl.
npElts([]).
npElts([_,_|L]):-npElts(L).
aumoins2occ(X,[X|L]):-!,
    appartient(X,L).
aumoins2occ(X,[_|L]):-aumoins2occ(X,L).
concat([],L,L).
concat([X|L1],L2,[X|L3]):-concat(L1,L2,L3).
palindrome([]).
palindrome([_]).
palindrome([X,Y|L]):-dernier(X,[Y|L]),
    longueur([Y|L],K),
    supprimerK(K,[Y|L],L2),
    palindrome(L2).

%EXO2
homme(ali) .
homme(hacene).
homme(hakim).
homme(mohamed).
homme(said).
homme(samir).
femme(djamila).
femme(fatma).
femme(houria).
femme(lilia).
femme(linda).
pere(mohamed, samir).
pere(samir, lilia).
pere(samir, said).
pere(said, hacene).
pere(said, linda).
pere(hakim, ali).
mere(fatma, samir).
mere(houria, lilia).
mere(houria, said).
mere(lilia, ali).
mere(djamila, hacene).
mere(djamila, linda).
parent(X, Y):-pere(X, Y).
parent(X,Y):-mere(X,Y).
fils(X,Y):-homme(X),
    parent(Y,X).
fille(X,Y):-femme(X),
    parent(Y,X).
enfant(X,Y):-parent(Y,X).
grandpere(X,Y):-pere(X,Y),
    parent(Z,Y).
frere(X,Y):-fils(X,Z),
    enfant(Y,Z).
frere2(X,Y):-fils(X,Pere),
    fils(X,Mere),
    enfant(Y,Pere),
    enfant(Y,Mere).
soeur(X,Y):-fille(X,Z),
    enfant(Y,Z).
frere2(X,Y):-fille(X,Pere),
    fils(X,Mere),
    enfant(Y,Pere),
    enfant(Y,Mere).

fusion([],L,L):-!.
fusion(L,[],L):-!.
fusion([X|L1],[Y|L2],[X|L3]):-X<Y,
    !,
    fusion(L1,[Y|L2],L3).
fusion(L1,[X|L2],[X|L3]):-fusion(L1,L2,L3).
suppRep([],[]).
suppRep([X],[X]).
suppRep([X,Y|L1],[X|L2]):-suppToutes(X,[Y|L1],L3),
    suppRep(L3,L2).
suppToutes(_,[],[]).
suppToutes(X,[X|L1],L2):-!,
    suppToutes(X,L1,L2).
suppToutes(X,[X|L1],[Y|L2]):-suppToutes(X,L1,L2).
triSel([X],[X]).
triSel([X,Y|L1],[Z|L2]):-min(Z,[X,Y|L1],Z),
    suppOcc1(Z,[X,Y|L1],L3),
    triSel(L3,L2).
min(Z,[Z]).
min(Z,[Y,T|L1]):-min(Z,[T|L1]),
    Z<Y,
    -!.
min(Z,[Z,_|_]).
suppOcc1(X,[X|L],L):-!.
suppOcc1(X,[Y|L1],[Y|L2]):-suppOcc1(X,L1,L2).

trisIns([X],[X]).
triIns([X|L1],L2):-triIns([L1|L3]),
    inserer(X,L3,L2).
inserer(X,[],[X]).
inserer(X,[Y|L1],[X,Y|L1]):-X=<Y,
        !.
inserer(X,[Y|L1],[Y|L2]):-inserer(X,L1,L2).


%TP2


%clp: constraint logic programming

:-use_module(library('clp/bounds')).
nReines(Vars,N):-length(Vars,N),
    Vars in 1..N,
    all_different(Vars),
    count_diag(Vars,1),
    label(Vars).
count_diag([XI|L1],I):-Iplus1 is I+1,
    distribuer(XI,L1,Iplus1),
    cont_diag(L1,Iplus1).
distribuer(_,[],_).
distribuer(XI,[XJ|L1],J):-XI-XJ#\=I-J,
    XI-XJ#\=J-I,
    Jplus1 is J+1,
    distribuer(XI,L1,Jplus1).


%TP3 SUDOKU
:-use_module(library('clp/bounds')).
sudoku(Vars):-cont_lignes(Vars,81),
    Vars in 1..9,
    cont_colonnes(Vars),
    cont_carre(Vars),
    label(Vars).
cont_lignes([]).
cont_lignes(Vars):-length(Vars1,9),
    append(Vars1,Vars2,Vars),
    all_different(Vars1),
    cont_ligne(Vars2).
cont_colonnes(_,10):-!.
cont_colonnes(Vars,I):-ext_colonne(Vars,I,Colonne),
    all_different(Colonne),
    Iplus1 is I+1,
    cont_colonnes(Vars,Iplus1).
ext_colonne([],_,[]):-!.
ext_colonne(Vars,I,[X|Colonne]):-length(Vars1,9),
    append(Vars1,Vars2,Vars),
     length(Vars3,I-1),
     append(Vars3,[X|_],Vars1),
     ext_colonne(Vars2,I,Colonne).
cont_carres(_,10):-!.
cont_carres(Vars,I): -ext_carre(Vars,I,Carre),
    all_different(Carre),
    Iplus1 is I+1,
    cont_carré(Vars,Iplus1).

ext_colonne([],_,[]).
ext_carre(Vars,I,[X1,X2,X3,X4,X5,X6,X7,X8,X9]):-
    Debut0 is ((I-1) div 3) * 27 + ((I-1) mod 3)*3,
    length(Vars1,Debut0),
    append(Vars1,[X1,X2,X3|_],Vars),
    Debut1 is Debut0+9,
    length(Vars2,Debut1),
    append(Vars2,[X4,X5,X6|_],Vars),
    Debut2 is Debut1+9,
    length(Vars3,Debut2),
    append(Vars3,[X7,X8,X9|_],Vars).

afficher([]):-!.
afficher(Vars):-length(Vars1,9),
    append(Vars1,Vars2,Vars),
    write(Vars1),
    nl,
    afficher(Vars2).

