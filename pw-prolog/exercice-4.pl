% ------------------ Facts --------------------

equipment(ali,   [boots, hat, sweater]).
equipment(ahmed, [umbrella, sandals, raincoat, shorts, gloves]).
equipment(samir, [sun_hat, mittens]).

weather(north, [cold, rain]).
weather(south, [sunshine]).
weather(east,  [snow, cold]).
weather(west,  [rain, hot]).

equip(cold,  [sweater, hat, gloves, scarf]).
equip(rain,  [umbrella, raincoat]).
equip(sunshine, [sandals, sun_hat, shorts, sunglasses]).
equip(snow,  [sweater, mittens, gloves]).
equip(hot,   [sandals, shorts]).

% ---------- Helper: count matches ----------
count_matches(_, [], 0).
count_matches(PersonList, [Requirement|Rest], Count) :-
    member(Requirement, PersonList),
    count_matches(PersonList, Rest, CountRest),
    Count is CountRest + 1.

count_matches(PersonList, [_|Rest], Count) :-
    count_matches(PersonList, Rest, Count).

% ---------- Compute suitability score ----------
score(Person, Region, Score) :-
    equipment(Person, PersonEquip),
    weather(Region, Conditions),
    findall(Item, (member(C, Conditions), equip(C, Items), member(Item, Items)), RequiredListDup),
    sort(RequiredListDup, Required), % remove duplicates
    count_matches(PersonEquip, Required, Score).

% ---------- Find best suited person ----------
better_suited(Region, BestPerson) :-
    findall(Person-Score, score(Person, Region, Score), Pairs),
    sort(2, @>=, Pairs, Sorted),   % sort by score descending
    Sorted = [BestPerson-_|_].
