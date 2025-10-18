% 定义父子关系示例数据
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 祖父关系：如果X是Y的父亲，且Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 祖母关系：如果X是Y的母亲，且Y是Z的父亲或母亲，则X是Z的祖母
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 性别定义
male(tom).
male(bob).
male(jim).
female(ann).
female(liz).
female(pat).

% 祖孙关系（不区分性别）：如果X是Y的父母，且Y是Z的父母，则X是Z的祖父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 孙子关系：如果Z是X的祖父母，且Y是男性，则Y是Z的孙子
grandson(Y, Z) :-
    grandparent(Z, Y),
    male(Y).

% 孙女关系：如果Z是X的祖父母，且Y是女性，则Y是Z的孙女
granddaughter(Y, Z) :-
    grandparent(Z, Y),
    female(Y).

% 曾祖父关系
greatgrandfather(X, Z) :-
    parent(X, Y),
    parent(Y, W),
    parent(W, Z),
    male(X).

% 曾祖母关系
greatgrandmother(X, Z) :-
    parent(X, Y),
    parent(Y, W),
    parent(W, Z),
    female(X).

% 曾祖父母关系
greatgrandparent(X, Z) :-
    parent(X, Y),
    parent(Y, W),
    parent(W, Z).