pkg load symbolic
% A.1 
syms x
exp = x^4 + 2*x^3 - 15*x^2 + 6*x^3 + 12*x^2 - 90*x - 7*x^2 - 14*x + 105;
exp2 = subs(exp, x, 2);

% A.2 
fatt = factor(exp);
simpl = simplify(exp);

% A.3 
eq = x^4 + 8*x^3 - 10*x^2 + 105 == 0;
solx = solve(eq, x)

% A.4 
syms a b c
eqn1 = 5*a + b + 2*c;
eqn2 = 7*b - 3*c;

% A.5 
eqn3 = eqn2 == eqn1;

% A.6 
sol1 = solve(eqn3, a);
eqn3 = subs(eqn3, a, 4*a + 2);
sol2 = solve(eqn3, a);

% B.1 
A = [1 2 -1; 2 4 -2; -1 -2 1];
B = [1 -1 1; 2 1 1; 3 2 2];
C = [1 1 1; 2 -1 3; 1 2 4; 3 1 6];
D = [1 1 1; 1 2 3; 2 3 4];

b1 = [1; 2; -1];
b2 = [3; 1; 4];
b3 = [2; 5; 7; 11];
b4 = [1; 2; 2];

rank(A)
rank([A b1]) % infty^2 solutions
rank(B)
rank([B b2]) % unique
rank(C)
rank([C b3]) % incompatible
rank(D)
rank([D b4]) % incompatible

% C.1 
refA = rref([A b1]) % uhhhhhh

% C.2
refB = rref([B b2]) % x = -2; y = 0; z = 5

% C.3 
A = [3 2 -1; 0 7 2; 6 2 0];
B = [1; 1; 0];

rank(A)
rank([A B])

rref([A B]) % x = -1/9; y = 1/3; z = -2/3

