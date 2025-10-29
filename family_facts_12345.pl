% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).

% Женщины
female(anna).
female(beth).
female(catherine).
female(diana).
female(elena).

% Родители
parent(alex, bob).      % alex - родитель bob
parent(anna, bob).      % anna - родитель bob
parent(alex, catherine). % alex - родитель catherine
parent(anna, catherine). % anna - родитель catherine
parent(bob, david).     % bob - родитель david
parent(beth, david).    % beth - родитель david
parent(bob, elena).     % bob - родитель elena
parent(beth, elena).    % beth - родитель elena

% Браки
married(alex, anna).
married(bob, beth).

% Правила
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Person, Sibling) :- male(Person), sibling(Person, Sibling).
sister(Person, Sibling) :- female(Person), sibling(Person, Sibling).
grandfather(Grandpa, Grandchild) :- male(Grandpa), parent(Grandpa, Parent), parent(Parent, Grandchild).
grandmother(Grandma, Grandchild) :- female(Grandma), parent(Grandma, Parent), parent(Parent, Grandchild).