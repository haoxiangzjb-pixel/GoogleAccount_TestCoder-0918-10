% 定义父子关系的基本事实
parent(john, mary).
parent(john, bob).
parent(mary, lisa).
parent(mary, tom).
parent(bob, ann).
parent(bob, sam).
parent(lisa, kate).
parent(tom, jack).
parent(ann, rose).
parent(sam, alex).

% 定义祖父关系：X是Y的祖父，如果X是Z的父亲，且Z是Y的父亲
grandfather(X, Y) :-
    parent(X, Z),
    parent(Z, Y),
    male(X).

% 定义祖母关系：X是Y的祖母，如果X是Z的母亲，且Z是Y的父亲
grandmother(X, Y) :-
    parent(X, Z),
    parent(Z, Y),
    female(X).

% 定义男性和女性的基本事实
male(john).
male(bob).
male(tom).
male(sam).
male(jack).
male(alex).

female(mary).
female(lisa).
female(ann).
female(kate).
female(rose).

% 定义祖父/祖母关系（不区分性别）：X是Y的祖父母，如果X是Z的父母，且Z是Y的父母
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% 定义孙子/孙女关系：X是Y的孙子/孙女，如果Y是X的祖父母
grandchild(X, Y) :-
    grandparent(Y, X).

% 定义曾祖父/曾祖母关系（如果需要更远的关系）
greatgrandparent(X, Y) :-
    parent(X, Z),
    grandparent(Z, Y).