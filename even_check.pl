% Prolog predicate to check if a number is even
is_even(X) :-
    X mod 2 =:= 0.

% Example usage:
% ?- is_even(8).
% true.
%
% ?- is_even(7).
% false.