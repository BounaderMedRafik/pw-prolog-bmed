beats(adem, brahim).
beats(adem, karim).
beats(brahim, racim).
beats(karim, racim).

player(X) :- beats(X, _).
player(X) :- beats(_, X).

wins(P) :- beats(P, _).
loses(P) :- beats(_, P).

% -------- VERSION WITH CUT --------

category_cut(P, 1) :-
    wins(P),
    \+ loses(P), !.

category_cut(P, 3) :-
    loses(P),
    \+ wins(P), !.

category_cut(P, 2) :-
    wins(P),
    loses(P), !.

category_cut(_, unknown).

% -------- VERSION WITH NOT --------

category_not(P, 1) :-
    wins(P),
    \+ loses(P).

category_not(P, 3) :-
    loses(P),
    \+ wins(P).

category_not(P, 2) :-
    wins(P),
    loses(P).

category_not(_, unknown).
