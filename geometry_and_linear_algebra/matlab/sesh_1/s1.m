% Part A – First Steps


% A.1 Add “MATLAB: Session 1” as a comment, using %.

% MATLAB: Session 1 


% A.2 Use MATLAB as a calculator: compute 23 + 31, 5.75 × 7 / 2 , and √27.

23 + 31
5.75 * 7 / 2
sqrt(27)


% A.3 Define two variables a = 12 and b = −7 + 2 / 31 .

a = 12
b = -7 + 2 / 31;

% Adding a semicolon stops them from being printed to the shell


% A.4 Compute their sum and store it in a new variable c.

c = a + b 


% A.5 Type who in the Command Window to inspect active variables in memory.

who


% A.6 Clear the Command Window using clc, then clear all workspace variables using clear all. Verify with who.

clc 
clear all 
who


% Part B – Vectors

% B.1 

v = [1; 2; 3; 4]
w = [3 3 3 3]


% B.2

t = v + w'
% It doesn't make sense to sum v and w as they are because they exist in different dimensions


% B.3 

v2 = v(2)
v(3) = 10


% B.4 

i = 1:10


%  B.5

x = (-4:2) / 2 % not sure whether this was intended
length(x)


% B.6 
v == [1; 2; 3; 4]


% B.7
v == [1; 2; 10; 4]


% Part C – Element-Wise Operations

% C.1
u = [1 2 3]
w = [4 5 6]


% C.2
% u * w
% error: operator *: nonconformant arguments (op1 is 1x3, op2 is 1x3)
% because we can't multiply them like matrices 


% C.3 
u .* w


% Part D – Matrices

% D.1 
A = [1 2 0 0;
    3 1 2 0;
    0 3 1 2;
    0 0 3 1]


% D.2 
a23 = A(2, 3)


% D.3 
row1 = A(1,:)
 

% D.4 
col2 = A(:, 2)


% D.5 
I3 = eye(3)


% D.6 
Z24 = zeros(2, 4)


% D.7 
B = A + 2 * eye(4)


% D.8 
C = [A; [2 4 7 7]]


% D.9 
D = [A [10; 9; 2; 2]]


% D.10 
E = A([1 3 4], :)


% D.11 
size(A)
size(B)
size(C)
size(D)
size(E)


% Part E – Span and Membership

% E.1 
r = [1; -2; 3]
s = [-2; 4; -6]


% E.2 
orth(r) == orth(s)


% E.3 
p = [1; 2]
q = [-2; 1]
x = [7; 4]
y = [1; 1]

% E.4 
A = [p q]
B = x 
X = linsolve(A, B)
A * X == B 

% E.5
orth(y) == orth(p)
orth(y) == orth(q)


% Part F – Introduction to Control Flow and Scripts

% F.1 

n = 5 % could be anything
if mod(n, 2) == 0 
  "even"
else 
  "odd"
end

% F.2 
v = [1 2 3 4 5]

sum = 0
for scalar = v 
  sum += scalar;
end
sum

% F.3 
sum = 0
count = 0
while sum <=3 
  sum += rand(1);
  count++
end
count

