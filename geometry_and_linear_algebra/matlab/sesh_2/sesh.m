% A.1 
v1 = [1; 1; 1];
v2 = [2; 2; 3];

are_independent(v1, v2)

% A.2 nah

% A.3 
u1 = [2; 0; 2];
u2 = [0; 1; 1];
u3 = [3; 1; 4];

% A.4 
u3 == 3 / 2 * u1 + u2;
are_independent(u1, u2)

% A.5
s1 = [1; 0; 1; 0];
s2 = [0; 1; 0; 1];
s3 = [1; 1; 1; 1];
s4 = [2; 1; 2; 1];

% A.6
rref([s1'; s2'; s3'; s4']) % only take the nonzero rows

% B.1
% a) Not a subspace because for every x = -y, the zero vector can be obtained with non-null coefficients
% b) Subspace, basis could be {(1, 0, 0), (0, 1, 1)}
% c) Not a subspace because linear combinations yield external vectors 
% d) Not a subspace because the zero vector can be found with non-null coefficients
% e) Not a subspace for the same reason 

% B.2 
% Nah 

% B.3 
b1 = [1; 0; 1];
b2 = [0; 3/2; 3/2];
b3 = [2; 2; 4];

% C.2 
A = [1 2 3 0;
    0 1 2 5;
    0 2 0 2;
    0 0 0 1];
B = [1 2 1 1;
    0 1 2 0;
    0 7 0 2;
    1 0 0 0];

% C.3 
AB = prod(A, B)
BA = prod(B, A)

% C.4
E = [1 1; 1 0];
F = [1 1 2; 0 1 0];
G = [0 1; -1 0; 1 -2];

% C.5 
E * F
F * G
E' * F

