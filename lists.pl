
% 1. Довжина списку
my_length([], 0).
my_length([_|T], N) :-
    my_length(T, N1),
    N is N1 + 1.
% 2. Сума елементів
sum_list([], 0).
sum_list([H|T], Sum) :-
    sum_list(T, Sum1),
    Sum is Sum1 + H.
% 3. Максимальний елемент
max_list([X], X).
max_list([H|T], Max) :-
    max_list(T, MaxT),
    (H > MaxT -> Max = H ; Max = MaxT).
% 4. map_square квадрат кожного елемента
map_square([], []).
map_square([H|T], [H2|T2]) :-
    H2 is H * H,
    map_square(T, T2).