% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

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

% 定义祖孙关系规则（不区分性别）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义性别
male(tom).
male(bob).
male(jim).
female(ann).
female(liz).
female(pat).

% 查询示例:
% ?- grandparent(tom, liz).  % 应该返回 true
% ?- grandparent(tom, jim).  % 应该返回 true
% ?- grandfather(tom, liz).  % 应该返回 true
% ?- grandmother(ann, jim).  % 应该返回 true