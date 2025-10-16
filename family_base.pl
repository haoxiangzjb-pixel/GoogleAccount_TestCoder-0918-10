% База фактов о семье
% Предикаты: родитель/2 (parent/2), мужчина/1 (man/1), женщина/1 (woman/1)

% Определение полов
man(alex).
man(bob).
man(charlie).
man(david).
woman(eve).
woman(fiona).
woman(grace).
woman(helen).

% Отношения родитель-ребенок
parent(alex, bob).     % alex - родитель bob
parent(alex, fiona).   % alex - родитель fiona
parent(eve, bob).      % eve - родитель bob
parent(eve, fiona).    % eve - родитель fiona
parent(bob, david).    % bob - родитель david
parent(bob, grace).    % bob - родитель grace
parent(fiona, helen).  % fiona - родитель helen