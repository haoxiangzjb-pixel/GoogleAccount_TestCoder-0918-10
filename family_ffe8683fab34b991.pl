% База фактов о семье (Family facts database in Russian)

% Мужчины (Males)
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).

% Женщины (Females)
female(anna).
female(beth).
female(clara).
female(diana).
female(elena).

% Родители (Parents)
% parent(X, Y) означает X - родитель Y (X is parent of Y)
parent(alex, bob).
parent(alex, clara).
parent(anna, bob).
parent(anna, clara).
parent(bob, david).
parent(bob, elena).
parent(beth, david).
parent(beth, elena).
parent(charlie, diana).
parent(diana, edward).

% Супруги (Spouses)
spouse(alex, anna).
spouse(anna, alex).
spouse(bob, beth).
spouse(beth, bob).
spouse(charlie, diana).
spouse(diana, charlie).

% Правила (Rules)

% Мать - это родитель, который является женщиной
mother(X, Y) :- parent(X, Y), female(X).

% Отец - это родитель, который является мужчиной
father(X, Y) :- parent(X, Y), male(X).

% Ребенок - это тот, у кого есть родитель
child(X, Y) :- parent(Y, X).

% Сын - это ребенок, который является мужчиной
son(X, Y) :- child(X, Y), male(X).

% Дочь - это ребенок, который является женщиной
daughter(X, Y) :- child(X, Y), female(X).

% Брат - это мужчина с тем же родителем
brother(X, Y) :- male(X), parent(Z, X), parent(Z, Y), X \= Y.

% Сестра - это женщина с тем же родителем
sister(X, Y) :- female(X), parent(Z, X), parent(Z, Y), X \= Y.

% Дедушка - это отец родителя
grandfather(X, Y) :- father(X, Z), parent(Z, Y).

% Бабушка - это мать родителя
grandmother(X, Y) :- mother(X, Z), parent(Z, Y).

% Дедушка/бабушка - это родитель родителя
grandparent(X, Y) :- parent(X, Z), parent(Z, Y).

% Двоюродный брат/сестра - это дети братьев или сестер
cousin(X, Y) :- parent(Z, X), parent(W, Y), (brother(Z, W); sister(Z, W)), X \= Y.