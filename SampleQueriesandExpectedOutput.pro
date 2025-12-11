% Who are the children of John?
?- parent(john, Child).
% Expected output:
Child = mary ;
Child = david.

% Who are the siblings of Mary?
?- sibling(mary, Sibling).
% Expected output:
Sibling = david.

% Is Alice a cousin of Carol?
?- cousin(alice, carol).
% Expected output:
true.

% Who are the grandchildren of John?
?- grandparent(john, Grandchild).
% Expected output:
Grandchild = alice ;
Grandchild = bob ;
Grandchild = carol.

% All descendants of Susan
?- descendant(susan, Descendant).
% Expected output:
Descendant = mary ;
Descendant = david ;
Descendant = alice ;
Descendant = bob ;
Descendant = carol.
