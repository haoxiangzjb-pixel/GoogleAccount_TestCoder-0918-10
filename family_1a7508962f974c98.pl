% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(иван).
male(пётр).
male(андрей).
male(олег).
male(виктор).
male(дмитрий).

% Женщины
female(мария).
female(анна).
female(ольга).
female(екатерина).
female(татьяна).
female(светлана).

% Родители (parent/2: parent(родитель, ребёнок))
parent(иван, пётр).
parent(иван, ольга).
parent(мария, пётр).
parent(мария, ольга).
parent(пётр, дмитрий).
parent(пётр, татьяна).
parent(анна, дмитрий).
parent(анна, татьяна).
parent(олег, виктор).
parent(екатерина, виктор).
parent(андрей, олег).
parent(андрей, светлана).
parent(ольга, олег).
parent(ольга, светлана).

% Браки (married/2: married(супруг1, супруг2))
married(иван, мария).
married(пётр, анна).
married(олег, екатерина).
married(андрей, ольга).

% Правила

% Ребёнок (child/2: child(ребёнок, родитель))
child(X, Y) :- parent(Y, X).

% Отношения (father/2, mother/2)
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).

% Бабушка и дедушка (grandparent/2)
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).

% Братья и сёстры (sibling/2)
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Дядя и тётя (uncle/2, aunt/2)
uncle(X, Y) :- sibling(X, Z), parent(Z, Y), male(X).
aunt(X, Y) :- sibling(X, Z), parent(Z, Y), female(X).

% Двоюродные братья и сёстры (cousin/2)
cousin(X, Y) :- parent(P1, X), parent(P2, Y), sibling(P1, P2).