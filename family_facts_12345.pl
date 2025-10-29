% База фактов о семье (Family facts database)

% Родители и дети (Parents and children)
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, dmitriy).
parent(maria, ekaterina).
parent(ivan, alexei).
parent(ivan, olga).
parent(dmitriy, svetlana).
parent(ekaterina, andrey).
parent(alexei, natalia).

% Муж и жена (Husband and wife)
spouse(anna, petr).
spouse(petr, anna).
spouse(maria, sergey).
spouse(sergey, maria).
spouse(ivan, elena).
spouse(elena, ivan).

% Мужчина (Male)
male(petr).
male(ivan).
male(dmitriy).
male(alexei).
male(andrey).
male(sergey).
male(pavel).

% Женщина (Female)
female(anna).
female(maria).
female(ekaterina).
female(olga).
female(svetlana).
female(elena).
female(natalia).

% Правила (Rules)
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
son(X, Y) :- parent(Y, X), male(X).
daughter(X, Y) :- parent(Y, X), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).