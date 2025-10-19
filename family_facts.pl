% База фактов о семье на языке Prolog

% Семейные отношения
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, elena).
parent(maria, alexei).
parent(ivan, oksana).
parent(ivan, dmitri).
parent(ivan, svetlana).
parent(elena, ksenia).
parent(alexei, andrei).
parent(alexei, tatiana).

% Пол
male(ivan).
male(petr).
male(alexei).
male(dmitri).
male(andrei).

female(anna).
female(maria).
female(elena).
female(oksana).
female(svetlana).
female(ksenia).
female(tatiana).

% Браки
married(anna, petr).
married(maria, sergei).
married(elena, viktor).
married(oksana, andrei).

% Правила
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).