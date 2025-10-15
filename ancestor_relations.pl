% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(sue, bob).
parent(may, joe).
parent(joe, kim).

% 定义祖父关系规则
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父或祖母（祖辈）关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义孙子/孙女关系规则
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义男性
male(tom).
male(bob).
male(joe).

% 定义女性
female(sue).
female(liz).
female(may).
female(kim).