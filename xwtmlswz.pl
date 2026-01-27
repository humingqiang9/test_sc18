% 定义父母亲关系
parent(john, bob).      % john是bob的父亲
parent(john, mary).     % john是mary的父亲
parent(bob, alice).     % bob是alice的父亲
parent(bob, charlie).   % bob是charlie的父亲
parent(mary, david).    % mary是david的母亲

% 定义祖孙关系规则
grandparent(X, Z) :- 
    parent(X, Y),
    parent(Y, Z).

% 查询示例:
% ?- grandparent(john, alice).
% true.
%
% ?- grandparent(john, david).
% true.
%
% ?- grandparent(X, alice).
% X = john.
