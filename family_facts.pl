% База фактов Prolog о семье

% Предикаты для родительских отношений
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Предикаты для пола
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% Правила для определения потомков
child(X, Y) :- parent(Y, X).

% Правило для определения братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Правило для определения дедушек и бабушек
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Правило для определения бабушки или дедушки
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% Правило для определения дяди или тети
uncle(X, Z) :- parent(Y, Z), sibling(Y, X), male(X).
aunt(X, Z) :- parent(Y, Z), sibling(Y, X), female(X).

% Правило для определения отца и матери
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).