% 定义父子关系的基本事实
parent(john, mary).
parent(john, tom).
parent(mary, lisa).
parent(mary, paul).
parent(tom, ann).
parent(tom, sam).
parent(lisa, ben).
parent(paul, eve).
parent(ann, rob).

% 定义祖父关系：如果X是Y的父亲，且Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系：如果X是Y的母亲，且Y是Z的母亲，则X是Z的祖母
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义男性和女性的基本事实
male(john).
male(tom).
male(paul).
male(sam).
male(ben).
male(rob).

female(mary).
female(lisa).
female(ann).
female(eve).

% 定义祖孙关系（不区分性别）：如果X是Y的祖父或祖母，则X是Y的祖孙
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义孙子/孙女关系：如果Y是X的祖父母，那么X是Y的孙子或孙女
grandchild(X, Z) :-
    grandparent(Z, X).

% 定义曾祖父关系
greatgrandfather(X, Z) :-
    parent(X, Y),
    parent(Y, W),
    parent(W, Z),
    male(X).

% 定义曾祖母关系
greatgrandmother(X, Z) :-
    parent(X, Y),
    parent(Y, W),
    parent(W, Z),
    female(X).

% 定义更通用的祖先关系
ancestor(X, Z) :-
    parent(X, Z).

ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).