
% --- Facts ---
reads(melissa, logic_programming_book).
author(logic_programming_book, peter_lucas).

girl(messk).
girl(barbie).
girl(melissa).

city(algiers).
city(paris).
big(algiers).
big(paris).
crowdy(algiers).

% --- Rules ---
likes(X, shopping) :- girl(X).
hates(nabil, City) :- city(City), big(City), crowdy(City).

% --- Example Queries ---
% ?- reads(melissa, Book), author(Book, Author).
% ?- likes(X, shopping).
% ?- hates(nabil, City).
