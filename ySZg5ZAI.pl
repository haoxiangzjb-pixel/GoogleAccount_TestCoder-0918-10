% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(pam, bob).
parent(pam, pat).
parent(pat, jim).
parent(jim, ann).

% 定义祖孙关系规则
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖父关系（男性祖父母）
grandfather(X, Z) :- grandparent(X, Z), male(X).

% 定义祖母关系（女性祖父母）
grandmother(X, Z) :- grandparent(X, Z), female(X).

% 定义性别
male(tom).
male(bob).
male(pat).
male(jim).

female(pam).
female(liz).
female(ann).

% 辅助规则：判断是否为祖先
ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).