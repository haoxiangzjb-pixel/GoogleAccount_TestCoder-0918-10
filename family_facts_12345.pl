% Family facts database in Prolog

% Facts about parents and their children
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Facts about gender
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% Facts about spouses
spouse(tom, lisa).
spouse(bob, mary).
spouse(john, pat).

% Rules
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Additional relationships
aunt(X, Z) :- parent(Y, Z), sibling(X, Y), female(X).
uncle(X, Z) :- parent(Y, Z), sibling(X, Y), male(X).