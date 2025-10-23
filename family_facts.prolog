% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(иван).
male(пётр).
male(андрей).
male(олег).
male(михаил).
male(сергей).

% Женщины
female(мария).
female(анна).
female(екатерина).
female(ольга).
female(татьяна).
female(юлия).

% Родители
parent(иван, пётр).
parent(иван, екатерина).
parent(мария, пётр).
parent(мария, екатерина).
parent(пётр, ольга).
parent(пётр, юлия).
parent(анна, ольга).
parent(анна, юлия).
parent(андрей, михаил).
parent(екатерина, михаил).
parent(олег, татьяна).
parent(ольга, татьяна).

% Браки
married(иван, мария).
married(пётр, анна).
married(андрей, екатерина).
married(олег, ольга).

% Правила
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
son(Child, Parent) :- male(Child), parent(Parent, Child).
daughter(Child, Parent) :- female(Child), parent(Parent, Child).
grandfather(Grandfather, Grandchild) :- male(Grandfather), parent(Grandfather, X), parent(X, Grandchild).
grandmother(Grandmother, Grandchild) :- female(Grandmother), parent(Grandmother, X), parent(X, Grandchild).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).