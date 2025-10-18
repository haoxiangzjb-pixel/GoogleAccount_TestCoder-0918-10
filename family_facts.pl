% База фактов о семье

% Мужчины
male(иван).
male(пётр).
male(семён).
male(борис).
male(фёдор).

% Женщины
female(мария).
female(анна).
female(екатерина).
female(ольга).
female(татьяна).

% Родительские отношения (родитель, ребенок)
parent(иван, пётр).
parent(иван, екатерина).
parent(мария, пётр).
parent(мария, екатерина).
parent(пётр, анна).
parent(пётр, борис).
parent(екатерина, татьяна).
parent(екатерина, фёдор).
parent(ольга, татьяна).
parent(ольга, фёдор).

% Определяем отношения отца и матери
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).

% Определяем отношения ребенка
child(Child, Parent) :- parent(Parent, Child).

% Определяем отношения братьев и сестёр
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

brother(Person, Sibling) :- male(Person), sibling(Person, Sibling).
sister(Person, Sibling) :- female(Person), sibling(Person, Sibling).

% Определяем отношения дедушки и бабушки
grandparent(Grandparent, Grandchild) :- parent(Grandparent, X), parent(X, Grandchild).
grandfather(Grandfather, Grandchild) :- male(Grandfather), grandparent(Grandfather, Grandchild).
grandmother(Grandmother, Grandchild) :- female(Grandmother), grandparent(Grandmother, Grandchild).

% Определяем отношения дяди и тёти
uncle(Uncle, NieceNephew) :- male(Uncle), parent(X, NieceNephew), sibling(Uncle, X).
aunt(Aunt, NieceNephew) :- female(Aunt), parent(X, NieceNephew), sibling(Aunt, X).