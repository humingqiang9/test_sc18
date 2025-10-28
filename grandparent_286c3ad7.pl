% Prolog rules for grandparent-grandchild relationships

% Define parent relationships (example facts)
parent(tom, bob).
parent(bob, liz).
parent(pam, bob).
parent(pam, ann).
parent(bob, pat).
parent(pat, jim).

% Define grandparent rule: X is grandparent of Z if X is parent of Y and Y is parent of Z
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Optional: Define grandchild rule as well
grandchild(Z, X) :- grandparent(X, Z).

% Optional: Define grandfather and grandmother rules
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).

% Example gender facts
male(tom).
male(bob).
male(jim).
female(pam).
female(ann).
female(liz).
female(pat).