% 1) Calculate the length of a list
list_length([], 0).
list_length([_|T], N) :-
    list_length(T, N1),
    N is N1 + 1.

% Example:
% ?- list_length([1,2,3,4], L).

% 2) Display the last element of a list
last_element([X], X).
last_element([_|T], X) :-
    last_element(T, X).

% Example:
% ?- last_element([1,2,3,4], X).

% 3) Reverse a list of integers
reverse_list([], []).
reverse_list([H|T], R) :-
    reverse_list(T, RevTail),
    append(RevTail, [H], R).

% Example:
% ?- reverse_list([1,2,3,4], R).

% 4) Display the nth element of a list
nth_element(1, [H|_], H).
nth_element(N, [_|T], X) :-
    N > 1,
    N1 is N - 1,
    nth_element(N1, T, X).

% Example:
% ?- nth_element(3, [10,20,30,40], X).
% X = 30.

% 5) Delete the last element of a list
delete_last([_], []).
delete_last([H|T], [H|R]) :-
    delete_last(T, R).

% Example:
% ?- delete_last([1,2,3,4], R).
% R = [1,2,3].

% 6) Delete the nth element of a list
delete_nth(1, [_|T], T).
delete_nth(N, [H|T], [H|R]) :-
    N > 1,
    N1 is N - 1,
    delete_nth(N1, T, R).

% Example:
% ?- delete_nth(2, [10,20,30,40], R).
% R = [10,30,40].

% 7) Concatenate two lists of integers
concat_lists([], L, L).
concat_lists([H|T], L2, [H|R]) :-
    concat_lists(T, L2, R).

% Example:
% ?- concat_lists([1,2,3], [4,5,6], R).
% R = [1,2,3,4,5,6].
