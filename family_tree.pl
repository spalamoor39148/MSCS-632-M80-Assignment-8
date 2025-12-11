% Basic facts: parent relationships
parent(john, mary).
parent(john, david).
parent(susan, mary).
parent(susan, david).

parent(mary, alice).
parent(mary, bob).
parent(mark, alice).
parent(mark, bob).

parent(david, carol).
parent(linda, carol).

% Gender facts
male(john).
male(david).
male(mark).
male(bob).

female(susan).
female(mary).
female(linda).
female(alice).
female(carol).

% Derived Relationships

% Grandparent: X is grandparent of Y if X is parent of Z and Z is parent of Y
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% Sibling: X and Y share at least one parent
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

% Cousin: X and Y are cousins if their parents are siblings
cousin(X, Y) :-
    parent(PX, X),
    parent(PY, Y),
    sibling(PX, PY),
    PX \= PY.

% Descendant: Y is descendant of X
descendant(X, Y) :-
    parent(X, Y).
descendant(X, Y) :-
    parent(X, Z),
    descendant(Z, Y).
