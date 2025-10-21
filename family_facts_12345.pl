% База фактов о семье (Family facts base in Prolog)

% Мужчины (Men)
male(иван).
male(пётр).
male(андрей).
male(сергей).
male(михаил).

% Женщины (Women)
female(мария).
female(анна).
female(екатерина).
female(ольга).
female(татьяна).

% Родители (Parents)
% Format: parent(родитель, ребёнок) - parent(parent, child)
parent(иван, анна).
parent(иван, алексей).
parent(мария, анна).
parent(мария, алексей).
parent(пётр, иван).
parent(пётр, ольга).
parent(екатерина, иван).
parent(екатерина, ольга).
parent(сергей, татьяна).
parent(анна, татьяна).
parent(михаил, сергей).

% Браки (Marriages)
married(иван, мария).
married(пётр, екатерина).
married(сергей, анна).
married(михаил, ольга).

% Правила (Rules)
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
son(Child, Parent) :- male(Child), parent(Parent, Child).
daughter(Child, Parent) :- female(Child), parent(Parent, Child).
grandfather(Grandfather, Grandchild) :- male(Grandfather), parent(Grandfather, X), parent(X, Grandchild).
grandmother(Grandmother, Grandchild) :- female(Grandmother), parent(Grandmother, X), parent(X, Grandchild).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).