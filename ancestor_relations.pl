% 定义基本的家庭关系事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖孙关系规则
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖父关系规则（如果需要区分性别）
grandfather(X, Z) :- grandparent(X, Z), male(X).

% 定义祖母关系规则（如果需要区分性别）
grandmother(X, Z) :- grandparent(X, Z), female(X).

% 可选：定义性别事实
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).