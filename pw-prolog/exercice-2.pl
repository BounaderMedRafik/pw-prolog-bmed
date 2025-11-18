% --- Facts ---
male(ali).
male(omar).

father(said, ali).
father(said, omar).

mother(nassima, ali).
mother(nassima, omar).

% --- Rules ---
brothers(X, Y) :-
    male(X),
    male(Y),
    father(F, X), father(F, Y),
    mother(M, X), mother(M, Y),
    X \= Y.

% --- Example Queries ---
% ?- mother(X, ali).
% ?- brothers(X, Y).
