% Prolog rules generated from decision tree
% Predicate usage: success(Sex,Age,Time,Number,Type,Area) or failure(...)

% NOTE: The one-hot style checks like Sex('1') or Type('3') in rule bodies expect that
% the Prolog predicates sex_check/2 and type_check/2 will be used to compare against
% the actual patient arguments. Example: sex_check('1', SexArg) succeeds when SexArg == '1'.

% helper predicates
sex_check(V, Sex) :- V == Sex.
type_check(V, Type) :- V == Type.

% samples: 39, leaf distribution: [0.0, 39.0]
success(Sex,Age,Time,Number,Type,Area) :- Time =< 8.125, age =< 45.5.

% samples: 4, leaf distribution: [4.0, 0.0]
failure(Sex,Age,Time,Number,Type,Area) :- Time =< 8.125, age > 45.5.

% samples: 4, leaf distribution: [0.0, 4.0]
success(Sex,Age,Time,Number,Type,Area) :- Time > 8.125, age =< 16.5.

% samples: 19, leaf distribution: [17.0, 2.0]
failure(Sex,Age,Time,Number,Type,Area) :- Time > 8.125, age > 16.5, Type =< 2.5, \+Number('of_Warts').

% samples: 5, leaf distribution: [2.0, 3.0]
success(Sex,Age,Time,Number,Type,Area) :- Time > 8.125, age > 16.5, Type =< 2.5, Number('of_Warts').

% samples: 19, leaf distribution: [19.0, 0.0]
failure(Sex,Age,Time,Number,Type,Area) :- Time > 8.125, age > 16.5, Type > 2.5.

