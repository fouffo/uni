// Hello friend! If you are reading this with the intent to edit this file, here are some considerations I want to make:
// - part of the math blocks is wrongly defined with #align, it works visually but it's inconsistent in the code;
// - paragraphs are also inconsistent;
// - some images should be replaced with cetz canvases.
// If you have any spare time and feel like it, fixing these would be of help, no pressure of course.

#import "@preview/cetz:0.5.3" // graphing library

#set page(paper: "a5" /* not rich enough to use full pages for ts*/, margin: (outside: 1.5cm, inside: 1.5cm, y: 1.5cm)) // set outside and inside to the same value for a digital release

#set text(font: "New Computer Modern") // LaTeX looking font
#set par(
  justify: true,
  leading: 0.5em
)
#let cs(it) = math.class("normal", box({ // function for cursive letters in math blocks
  show math.equation: set text(stylistic-set: 2)
  $cal(it)$
}))

#set align(center + horizon)
#title(
  "Linëar Algëbra"
) \ \ \ \ \
// No clanker got to touch this at any point in the process. \ \ \ \ \
by Fede Toluzzo

#pagebreak() // This straight up skips to the next page

#set heading(numbering: "1.")
#set page(numbering: "1")
#set align(top + left)

= Set theory
== The symbols
\
There's a bunch of them, but they're important: \ 
#table(
  columns: (auto, 1fr, auto, 1fr),
  inset: 10pt,
  align: horizon + center,
  table.header([Symbol], [Meaning], [Symbol], [Meaning]),
  $exists$,
  "\"there exists\"",
  $exists!$,
  "\"there exists a unique\"",
  $forall$,
  "\"for every\"",
  $bar.v$,
  "\"such that\"",
  $arrow.r.double$,
  "implication\n(left implies right)",
  $arrow.l.r.double$,
  "coimplication\n(both imply the other side)",
  $in$,
  "\"is part of the set\"",
  $subset$,
  "\"is a subset of\"",
  $inter$,
  "set intersection",
  $union$,
  "set union",
  $without$,
  "set difference",
  $times$,
  "cartesian product"
)
\
These symbols can be used to create statements such as the following:
$
  forall x gt.eq 0, exists space y bar.v y^2 = x,
$
which is read as "For every $x$ greater than or equal to zero there exists a $y$ such that $y^2$ is equal to $x$." and
$
  forall x gt.eq 0 arrow.l.r.double exists space y bar.v y^2 = x,
$
which is read as "$x$ greater than or equal to zero if and only if there exists a $y$ such that $y^2 = x$.".

== Definition
At it's core, *a set is a collection of elements*.
In mathematics, we use uppercase letters to indicate sets and lowercase letters to indicate their elements. \
Example:
$
  A = {x bar.v x "is a word with only one vowel"}
$

Every set is defined within a "universe" U. The *universe* is the *set of everything* we consider adding to our set based on the chosen property. In the previous example it would be the set of all words, from which we select only those with one vowel. \
\
Sets can be defined in two ways:
+ by providing the entire list of elements \
  example: $B = {0, 1, 2, 3, 4, 5, 6, 7, 8};$
+ by defining a rule that it's elements should conform to \
  example: $C = {x bar.v x in NN and x lt.eq 8}$

== Operations between sets
This had to be said at some point but a *tuple* is an *ordered collection of items* which we indicate with parentheses. For example the tuple (1, 2) would be different from the tuple (2, 1), unlike the sets {1, 2} and {2, 1}, which are the same.

For the following examples, take into consideration these sets: \
$
  A = {1, 2}, space B = {2, 3}
$

- Set union ($union$) yields a set which contains all elements contained in either of the sets (or both).
  $
    A union B = {1, 2, 3}
  $
- Set intersection ($inter$) yields a set which contains the elements which are contained within both sets. \
  $
    A inter B = {2}
  $
- Set difference ($without$) yields the first set with all elements of the second set removed. \
  $
    A without B = {1}
  $
- The cartesian product ($times$) yields a set of all tuples that can be made by pairing elements of the first set with elements of the second set. \
  $
    A times B = {(1, 2), (1, 3), (2, 2), (2, 3)}
  $

== Numeric sets
- $NN = {0, 1, 2, 3, ...}$ \
  The set of natural numbers, such as those which we use when counting things.
- $ZZ = {..., -1, 0, 1, 2, ...}$ \
  The set of integer numbers, which contain all natural numbers and their negative correspondants.
- $QQ = {..., 0, ..., 3/2, ..., 2, ..., 7/3, ...}$ \
  The set of all numbers which can be represented by a fraction between two integers (which includes all integers).
- $RR = {..., -sqrt(2), ..., pi, ...}$ \
  The set of all rational AND irrational numbers.

Observations:
- $NN subset ZZ subset QQ subset RR$
- In $NN$, $0$ is not the successor of any number and every couple of numbers has different successors.
- In $ZZ$ every number has a unique successor and it is the unique successor of one number.
- In $QQ$ there is no such thing as a successor: between every couple of numbers there's infinitely many numbers.
- Elements in $QQ$ can always be divided by eachother.
- Elements in $QQ$ can be written as decimals, occasionally as infinite yet periodic.
- $RR$ contains every possible decimal, including those that are infinite and not periodic such as $pi$, $tau$, $e$ or $sqrt(2)$.

== The induction principle
Let $P$ be a property that makes sense $forall n in NN$. \
If $P$ is valid for $0$ and for every $n$ it is valid for $n + 1$ then it is valid $forall n in NN$.

A more general form of the induction principle is the following: \
Let $A subset NN, n_0 in NN$.
If $n_0 in A$ and $n in A arrow.r.double n + 1 in A$, then $A = {x in NN bar.v x gt.eq n_0}$.

== Functions
=== Definition of functions
Given two sets $A$ and $B$, a *function* from $A$ to $B$ is a rule that pairs one and only one element of set $B$ to each element of set $A$. \
By convention functions are represented by lowercase letters, therefore what we described would be written as follows:
$
  f : A arrow.r B.
$
Furthermore, if $a in A$, we will write that $f(a) = b$, which is read as "f of a is equal to b", to indicate that the function f pairs the element $b in B$ to the element $a in A$.

=== Compositions of functions
If we have two functions $f : A arrow.r B, space g : B arrow.r C$, we can define the function $g compose f : A arrow.r C$, called "composition" of $g$ and $f$, defined $forall a in A$ as:
$
  (g compose f)(a) = g(f(a))
$

=== Injectivity, surjectivity and bijectivity 
- A function is *injective* if applying it to different elements will always yield different results:
  $
    forall a_1, a_2 in A, space a_1 != a_2 arrow.r.double f(a_1) != f(a_2)
  $
- A function is *surjective* if every element of $B$ is reached by an element of $A$ through the function:
  $
    forall b in B, space exists a in A bar.v f(a) = b
  $
- A function is *bijective* if it is both injective and surjective. (Therefore every element of A goes into every element of B.)

== Operations and algebraic structures
One example of functions are the operations defined within a set. \ 
We call an *inner operation* on a set $A$ any function "\*" which is defined from $A times A$ to $A$. \
The pair $(A,*)$ would then be referred to as an *algebraic structure*. \
These are algebraic structures: $(NN, +)$; $(ZZ, +)$; $(QQ, +)$; $(RR, +)$; $(ZZ, -)$; $(NN, times)$; $(QQ, times)$; $(RR, times)$. \
The following are not:
- $(NN, -)$ (if the second number is greater than the first one, the result would not be in $NN$)
- $(ZZ, div)$ (division yieds a rational number whenever the division would have remainder, almost always)
- $(QQ, div)$ (division by zero does not yield a number, let alone within $QQ$)
=== Commutative groups 
An algebraic structure $(A, *)$ (where $*$ is any inner operation in $A$) is called a *commutative group* if it satisfies the following properties:
- It is associative:
  $
    forall a,b,c in A, a * (b * c) = (a * b) * c
  $
- It has a neutral element:
  $
    forall a in A space exists space u_A in A bar.v u_A * a = a * u_A = a
  $ 
- There is an inverse with respect to "$*$":
  $
    forall a in A, space exists space a' in A bar.v a' * a = a * a' = u_A
  $ 
- It is commutative:
  $
    forall a,b in A, a * b = b * a
  $ 
For example, while $(ZZ,+)$ is a group, $(NN, +)$ isn't, because it doesn't have an inverse to the sum.
=== Rings 
A structure $(A, plus.o, times.o)$ is a *ring* if the following are true:
- $(A, plus.o)$ is a commutative group.
- $A$ has a neutral element with respect to $times.o$:
  $
    forall a in A, a times.o u - u times.o a = a
  $
- The operation $times.o $ is associative:
  $
    forall a,b,c in A, a times.o (b times.o c) = (a times.o b) times.o c
  $
- The operation $times.o$ is distributive with respect to $plus.o$:
  $
    forall a,b,c in A, a times.o(b plus.o c) = (a times.o b) plus.o (a times.o c)
  $
=== Commutative Rings
If within a ring, $times.o$ is also commutative, it is called a *commutative ring*.
=== Field 
If within a commutative ring, there exists an inverse with respect to $times.o$:
$
  forall a in A bar.v a != 0_A exists a^(-1) in A bar.v a times.o a^(-1) = u
$
Then $(A, plus.o, times.o)$ is a *field*.

= Vector spaces
== Geometric vectors 
A *vector* $accent(v, arrow)$ is an *oriented segment*. It is identified by it's *direction* (the line it lays on), it's *modulus* (the length) and it's *versus* (which way it points). \
The *modulus* of a vector is a *real number* $gt.eq 0$. A vector with a *modulus of zero* is referred to as "null" or *"zero" vector* and it is indicated with $0$. Zero vectors don't have a defined direction or modulus. \ \

Let's consider actual vectors: let $cs(V)^1_O, cs(V)^2_O$ and $cs(V)^3_O$ be the sets of vectors applied in a point O on, respectively, a line, a plane and a space.

=== Vector sum
We can define a sum operation between vectors as follows:
- $forall accent(v, arrow), accent(w, arrow) in cs(V)^1_O$ as the vector that has the *same versus as the longest* between $accent(v, arrow)$ and $accent(w, arrow)$ and as *module* the *sum of their module* $| accent(v, arrow) | + | accent(w, arrow) |$ if they share the same verse *or it's difference* $| | accent(v, arrow) | - | accent(w, arrow) | |$ if their verse is opposite;
- In $cs(V)^2_O$ and $cs(V)^3_O$ in the *same manner if* the two vectors have the *same direction*, *otherwise* through the *parallelogram rule* you can see in @parallelogram.

// TODO: replace with cetz
#figure(
  image("assets/parallelogram.jpg", width: 50%),
  caption: [The rule],
) <parallelogram>
You may notice that this makes $(cs(V)^i_O,+)$ a *commutative group* where the neutral element is the *zero vector* and the inverse of a vector is the same vector with the opposite verse (shocking, I know).

=== Multiplication by scalar
We can define an external operation between vectors of $cs(V)^i_O$ and *scalars* (real numbers) called *multiplication by scalars*.

$forall accent(v, arrow) in cs(V)^i_O, forall a in RR$ we define $a accent(v, arrow)$ as the vector with the following properties:
- same direction as $accent(v, arrow)$;
- modulus equal to the product of the moduli $| a | | accent(v, arrow) |$;
- versus identical to that of $accent(v, arrow)$ if $a gt 0$, opposite otherwise.

=== Tuples 
Let's now consider a very similar algebraic structure; sets which are defined as follows:
$
  RR^n = { ( a_1, a_2, ..., a_n ) bar.v a_i in RR and i = 1, ..., n }
$

We can define sum and scalar multiplication in a similar manner to how we did for vectors, which is as follows: \
#align(center, $forall ( a_1, ..., a_n), (b_1, ..., b_n) in RR^n, forall lambda in RR$)
#align(center, $( a_1, ..., a_n ) + ( b_1, ..., b_n ) = ( a_1 + b_1, ..., a_n + b_n )$)
#align(center, $lambda ( a_1, ..., a_n ) = ( lambda a_1, ..., lambda a_n )$)

Without going into detail, this means that the algebraic structure $(RR^n, +)$ is a commutative group and it's scalar product is similar to that in $V^i_O$. \
For this reason, from now on we will be referring to the elements of $RR^n$ as *vectors*, and to the algebraic structure $( RR^n, +, dot )$ as $RR^n$, but only using the arrow notation ($accent(v, arrow)$) with actual vectors in $V^i_O$.

== Vector spaces
Let $( V, + )$ be a commutative group that has a multiplication operation with elements of $RR$ that satisfies the following properties: \ \
$forall v, w in V, forall alpha, beta in RR:$ \
- $alpha ( v + w ) = alpha v + alpha w$
- $( alpha + beta ) v = alpha v + beta v$
- $( alpha beta ) v = alpha ( beta v )$
- $1 v = v$
V is said to be a *vector space* (on $RR$). \

In every vector space, multiplying any vector by the scalar zero yields the neutral element of $( V, + )$. \
#align(center, $forall v in V, 0 dot v = 0_V$)

=== Linear combinations 
Let $V$ be a vector space. Let $v_1, ..., v_s in V, a_1, ..., a_s in RR$. \
Every expression of the type $a_1 v_1 + ... + a_s v_s$ is referred to as a *linear combination*.

=== Generators 
A set $G subset V$ is referred to as a *set of generators* (for the vector space $V$) if every $v in V$ can be written as a linear combination of elements of $G$. \
Formally, if:
#align(center, $forall v in V space exists space v_1, ..., v_s in G, a_1, ..., a_s in RR bar.v v = a_1 v_1 + ... + a_s v_s$)

== Bases 
=== Linear independence
Some vectors $v_1, ..., v_s$ in a vector space $V$ are said to be linearly independent if the only linear combination which yields the zero vector is the one where each of their coefficients is null. \
Formally if:
#align(center, $a_1 v_1 + ... + a_s v_s = 0_V arrow.l.r.double a_1 = ... = a_s = 0$)

=== Basis 
A basis is a set of generators for a vector space that is made up entirely of linearly independent vectors. \
If a vector space has one basis, then it has infinitely many, because that same basis with any of the vectors multiplied by a scalar is also a basis. \
Any given vector can be created with a basis in a unique way. \
Every vector space that contains more than just the zero vector has bases. \
A basis is always larger or equal to in size to any set of linearly independent vectors within a vector space. \
A set of linearly independent vectors can always be completed to be a basis. \
All bases within a vector space have the same size. \

=== The canonical basis 
In the space $RR^n$, the vectors $e_1 = (1, ..., 0); ...; e_n = (0, ..., 1)$ make up a basis which we call *canonical basis* of $RR^n$ and indicate with $epsilon_n$.

=== Dimensions
If a vector space $V$ has a basis made up of $n$ elements, we say that $V$ has dimension $n$ and indicate that with $"dim" V = n$. \
If $"dim" V = n$, $n$ will be the maximum number of linearly independent vectors that $V$ can have and every set of $n$ linearly independent vectors in $V$ will be a base for $V$.

== Subspaces
Let $V$ be a vector space; it's subset $W subset V$ is called a vector subspace if $W$ is a vector space with respect to the operations in $V$, which means that it must have a zero vector and every linear combination of elements within it must be part of the subset. \
Formally, if: \
#align(center, $0_V in W and forall w_1, w_2 in W, forall alpha, beta in RR, alpha w_1 + beta w_2 in W.$)

If $V_1$ and $V_2$ are subspaces of $V$, their intersection $V_1 inter V_2$ is also a subspace of $V$.

=== Generated subspaces
Let $V$ be a vector space and $v_1, ..., v_s in V$. We call the following a generated subspace: \
#align(center, $chevron.l v_1, ..., v_s chevron.r = { v in V bar.v exists space a_1, ..., a_s in RR bar.v v = a_1 v_1 + ... + a_s v_s }$)
Obviously this makes ${v_1, ..., v_s}$ a set of generators for $chevron.l v_1, ..., v_s chevron.r$, but not necessarily a base, because it's not guaranteed that they are linearly independent. \

=== Sum space
Let $V_1, ..., V_s$ be subspaces of the vector space $V$. We call the following *sum space* of $V_1, ..., V_s$:
#align(center, $V_1 + ... + V_s = { v in V bar.v exists space v_i in V_i, i = 1, ..., s bar.v v = v_1 + ... + v_s }.$)

=== Grassman's formula 
Let $V_1, V_2$ be subspaces of the vector space $V$. Then: \
#align(center, $"dim" ( V_1 + V_2 ) = "dim" V_1 + "dim" V_2 - "dim" ( V_1 inter V_2 )$)

=== Direct sum
Let $V_1, V_2$ be suvspaces of a vector space $V$; if their intersection $V_1 inter V_2$ only contains the zero vector $0_V$, the sum space $V_1 + V_2$ is called *direct sum* of $V_1$ and $V_2$ and it is written as such: $V_1 plus.o V_2$. \
As per Grassman's formula, the dimension of the direct sum is:
#align(center, $"dim" V_1 plus.o V_2 = "dim" V_1 + "dim" V_2.$)

= Matrices
A *matrix* is a rectangular table of numbers. We generally identify them with capital letters such as $A$,$B$, and so on. \
A matrix with $m$ rows and $n$ columns is referred to as an $m times n$ matrix. If it's elements are part of $RR$, we will say that it is part of $RR^(m,n)$ \
Generic matrices are generally indicated as follows: \
#align(center, [
$A =
  mat(
    a_(1 1), dots, a_(1 n);
    dots.v, dots.down, dots.v;
    a_(m 1), dots, a_(m n)
  )
$])

In $RR^(m, n)$, a summing operation is defined term by term as follows: \
#align(center, $
  mat(
    a_(1 1), dots, a_(1 n);
    dots.v, dots.down, dots.v;
    a_(m 1), dots, a_(m n);
  )
  +
  mat(
    b_(1 1), dots, b_(1 n);
    dots.v, dots.down, dots.v;
    b_(m 1), dots, b_(m n);
  )
  =
  mat(
    a_(1 1) + b_(1 1), dots, a_(1 n) + b_(1 n);
    dots.v, dots.down, dots.v;
    a_(m 1) + b_(m 1), dots, a_(m n) + b_(m n);
  )
$)

Scalar product between real numbers and $RR^(m, n)$ matrices satisfies all properties one would expect. \

This makes $(RR^(m, n), +)$ an algebraic structure, a commutative group and $(RR^(m, n), +, dot)$ a vector space. \
== Matrix transpose
For each matrix $A = (a_(i j) in RR^(m, n))$ we define #super[t]$A = (a_(j i)) in RR^(n, m)$. Just think of symmetrically flipping the matrix around it's diagonal. \
For simplicity, from now on I will be indicating$space ^t A$ as $A'$.

== Matrix shapes
- Null matrix: a matrix with all $a_(i j) = 0$, indicated with $O_(m, n) in RR^(m, n)$.;
- Square matrix: a matrix with $n = m$;
- Triangular matrix: knowing that the main diagonal of a matrix is made up of the elements in indices $(i, i)$, any matrix that has all zeroes above or below the main diagonal;
  - Upper triangular when the zeroes are below the diagonal;
  - Lower triangular when the zeroes are above the diagonal;
- Diagonal matrix: when a matrix is simultaneously square, upper triangular and lower triangular;
- Symmetrical matrix: when a matrix is identical to it's transpose. $A = A'$ (therefore must be a square matrix obv.)
  - Antisymmetrical matrix: when a matrix is identical to the opposite of it's transpose. $A = -A'$

== Rows and columns
Every row of an $m times n$ matrix can be considered to be a $RR^n$ vector, same with columns and $RR^m$. \
Let $A in RR^(m, n)$, let $cs(R)_1, ..., cs(R)_m in RR^n$ be the vectors made from it's rows and $cs(C)_1, ..., cs(C)_n in RR^m$ be those made from it's columns. \
- The *space of the rows* of $A$ is said to be he vector subspace $cs(R)(A) = chevron.l cs(R)_1, ..., cs(R)_m chevron.r subset.eq RR^n$
- The *space of the columns* of $A$ is said to be he vector subspace $cs(C)(A) = chevron.l cs(C)_1, ..., cs(C)_n chevron.r subset.eq RR^m$

== Matrix product
Given two matrices, say, $A$ and $B$, we can multiply them to get a matrix $C$ if the number of columns of the first one is the same as the number of rows of the second one.
Each element $c_(i j)$ of such matrix $C$ should be found as follows:
#align(center, $
  c_(i j) = (a_(i 1), ..., a_(i n)) dot mat(b_(1 j); dots.v; b_(n j)) = (a_(i 1) b_(1 j) + ... + a_(i n) b_(n j)) = sum_(k = 1)^n a_(i k) b_(k j).
$)
Matrix product is associative and distributive.\

== The ring of square matrices
While generally matrix multiplication is an outer operation, with square matrices it is a function of type $RR^(n,n) times RR^(n,n) arrow RR^(n,n)$, therefore $(RR^(n,n), dot)$ is an algebraic structure. \
In $(RR^(n,n), dot)$ we have a neutral element, and that element is called the *identity matrix*. The identity matrix is filled with zeroes, except for the diagonal which is made up of ones. It's formal definition is the following:
#align(center, $I_n = D_(1, ..., 1) = mat(1, dots, 0; dots.v, dots.down, dots.v; 0, dots, 1) = (delta_(i j))_(i,j = 1,...,n)$)
#align(center, [where $delta_(i j) = cases(0 "if" i != j, 1 "if" i = j)$.])

- There commutative property does not apply.
- Not every matrix has an inverse with respect to the product.
- Some non-null matrices yield null matrices when multiplied.

These properties make $(RR^(n,n), dot)$ a *ring*, but *not a group*.

- If a matrix $A$ has an inverse, it is indicated as $A^(-1)$ and called *invertible*, otherwise it is called *singular*.
- The product of two invertible matrices is an invertible matrix.

=== The power matrix
Given an $A in RR^(n,n)$ we can define a *power matrix* $A^k in RR^(n,n)$ for every value of $k >= 2$ as the product of $k$ consecutive factors equal to $A$.
#align(center, $A^k = A A ... A space (k "times")$)
Similarly to numerical powers, $A^0 = I$ and $A^1 = A$.

= Linear systems
A linear system of equations is a system where every equation is a first degree polynomial. \
A solution to a linear system is a n-uple of numbers that, if placed instead of the unknown variables, make every condition true. \
Linear systems allow the following solutions:
- infinite solutions (indetermined system);
- one solution (determined system);
- no solutions (impossible system).
Generally, a linear system comprised of $m$ equations and $n$ unknown variables is indicated as follows:
#align(center, $
  cases(
    a_(1 1) x_1 &+ ... &+ &a_(1 n) x_n &= &b_1,
    space space space dots.v & & &space space space dots.v & &space dots.v,
    a_(m 1) x_1 &+ ... &+ &a_(m n) x_n &= &b_m
  )
$)
Where $x_1, ..., x_n$ are the unknown variables, the $a_(i j)$ are their coefficients and $b_1, ..., b_m$ are the known values. \

== Solving linear systems through Gaussian Elimination
=== Linear systems as matrix multiplication
Every linear system can be described with a matrix multiplication. The one that we just went over would be the following:
#align(center, $A dot X = B$)
#align(center, $"where"$)
#align(center, $
  A =
  mat(
    a_(1 1), dots, a_(1 n);
    dots.v, dots.down, dots.v;
    a_(m 1), dots, a_(m n)
  )
  , space
  X = mat(x_1; dots.v; x_n) , space
  B = mat(b_1; dots.v; b_m)
$)
We can join $A$ and $B$ into what is called an *augmented matrix* $A | B$ to easily perform operations on it.
=== Gaussian Elimination
When dealing with linear systems, there are two operations we can rely on:
- swapping rows (equations);
- replacing rows with their difference between itself and another row multiplied by any scalar.
Neither of these operations changes the meaning of the system, therefore the result remains the same, but they can bring the system to a state where it's much easier to interpret, to make it trivial for us to extract the solution (if it exists, that is). \

== Rank
Count the number of elements in the matrix that only have zeroes to their left, they're called *pivots*, and their count is called *rank*. \
The rank of a matrix $A$ is indicated as $r = r(A)$. \
Since we are treating it as a matrix, the rank is also equal to the number of linearly independent rows or columns, therefore
#align(center, $"dim" R(A) = "dim" C(A) = r(A)$)
Sweet! Now what do we do with this information?

=== Rouché-Capelli's theorem 
A linear system $A dot X = B$ has solutions if and only if $r(A) = r(A | B)$. \
If the rank is equal to the number of rows of the matrix, then the solution is unique.

== Homogenous systems
Given $A in RR^(m, n), B in RR^(m, 1), X in RR^(n, 1)$, a linear system $A dot X = B$ is said to be *homogenous* if $B = O$. (a null matrix) \

The solutions of a homogenous linear system are a vector subspace of $RR^n$ and it's dimension is equal to the number of free variables in the system (which is $n - r(A)$).

= Linear applications
A function $f$ between two vector spaces $V, W$ is called a *linear application* if "the operations are conserved". This means that sum and product should have the same effect if applied before and after the function. Formally:
#align(center, $"let" V, W "be vector spaces and" f : V arrow W "be a function"$)
#align(center, $f "is said to be a linear application if and only if"$)
#align(center, [$forall v, w in V, f(v + w) = f(v) + f(w)$])
#align(center, [$forall v in V, forall lambda in RR, f(lambda v) = lambda f(v)$])
A linear application that goes from a vector space to that same space is called an *endomorphism*. \
Linear applications can be represented with matrices, which multiplied by the variables from the initial vector space yield the results in the result vector space.

== Kernel, image, injectivity and surjectivity
Given a linear application $f : V arrow W$, the following two sets are special: \
#[
- The *image* of $f$: $"Im" f = {w in W bar.v exists v in V bar.v f(v) = w}$;
- The *kernel* of $f$: $"ker" f = {v in V bar.v f(v) = 0_W}$.
]
To put it simply, the image is made up of all vectors in $W$ that can be obtained by applying the linear application to vectors of $V$, while the kernel is the set of all vectors in $V$ that end up as a zero vector after the application. Both are subspaces of $W$ and $V$ respectively. \
Applying the linear application to the vectors that make up a basis of $V$ yields a system of generators for the image.

=== What do we do with image and kernel?
Given a linear application $f : V arrow W$:
- f is *surjective* $arrow.l.r.double "Im" f = W$;
- f is *injective* $arrow.l.r.double "ker" f = {0_V}$.
- $"dim"("Im" f) + "dim"("ker" f) = dim V$
- $"dim" V = "dim" W arrow.r.double "Im" f = W arrow.l.r.double "ker" = {0_V}$
  - $"dim" V < "dim" W arrow.r.double "ker" f != {0_V}$
  - $"dim" V > "dim" W arrow.r.double "Im" f != W$

== Isomorphisms 
A function $f : V arrow W$ is said to be an *isomorphism* if it's bijective. $V, W$ are then called isomorphs and indicated as $V tilde.equiv W$. \
The inverse of that isomorphism, $f^(-1) : W arrow V$, is also bijective, and therefore an isomorphism.  

== Linear applications as matrices
Every linear transformation can be expressed with a matrix, but how? \
Let $V, W$ be vector spaces of dimension $n,m$ respectively, and $f : V arrow W$. Let $B = {v_1, ..., v_n}$ and $B' = {w_1, ..., w_m}$ be bases of $V$ and $W$ respectively. \
Consider the vectors $f(v_1), ..., f(v_n) in W$ and express them as linear combinations of the $w_i$:
#align(center, $f(v_1) = a_(1 1) w_1 + ... + a_(m 1) w_m;$)
#align(center, $dots.v$)
#align(center, $f(v_n) = a_(1 n) w_1 + ... + a_(m n) w_m;$)
The matrix $A = (a_(i j))$ is exactly what we're after. \
This matrix, however, depends on the choice of the bases. We indicate this in the following way: $A = M_(B B')(f)$, to say that A is the matrix that represents $f$ relative to the bases $B$ and $B'$.

=== Properties of linear application matrices
Let $f : V arrow W$ be a linear application:
- $"dim"("Im" f) = R(M_(B B' (f)))$;
- $"dim"("ker" f) = "dim" V - r(M_(B B')(f))$.

Let $V, W, U$ be vector spaces, $B, C, D$ be their bases and $f: V arrow W, g: W arrow U$ be linear applications.
$
  &V ->^f &W ->^g &U \
  &B &C space space space space space &D // idiotic way to do this but it wouldn't work otherwise
$
then
$
  M_(B D) (g compose f) = M_(C D) (g) dot M_(B C) (f).
$

// highkey did not understand 5.4.3 from the original book, human made contributions are appreciated <3 

== Base changes
Given a vector space $V$ and two of it's bases, $B, B'$, we call $M_(B B')(id_V)$ the base change matrix (from $B$ to $B'$) \
Let $A in RR^(n,n)$, then $A$ is invertible $arrow.l.r.double r(A) = n$. \
Two matrices, $A, B in RR^(n,n)$, are called *similar* if there is an invertible matrix $P in RR^(n,n) bar.v B = P A P^-1$, which means that they express the same endomorphism through different bases.

= The determinant
The determinant is a linear application $"det" : RR^(n,n) -> RR$ which yields zero only if it's applied to a matrix of which the rank is not maximum. (which means that it has linearly dependent or null rows) \
$
  forall a in RR^(n,n): "det" A = 0 arrow.l.r.double r(A) != n.
$
The following are the fundamental properties of the determinant function:
+ If $A$ has two equal or null rows then $"det" A = 0$.
+ The determinant is linear with respect to the sum of rows, which means that for a matrix like the following 
  $
    A = mat(
      a_(1 1), dots, a_(1 n); 
      dots.v, space, dots.v; 
      b_(i 1) + c_(i 1), dots, b_(i n) + c_(i n); 
      dots.v, space, dots.v; 
      a_(n 1), dots, a_(n n)
    ) => "det" A = "det" A_1 + "det" A_2 "where"
  $
  $
    A_1 = mat(
      a_(1 1), dots, a_(1 n); 
      dots.v, space, dots.v; 
      b_(i 1), dots, b_(i n); 
      dots.v, space, dots.v; 
      a_(n 1), dots, a_(n n)
    )
    A_2 = mat(
      a_(1 1), dots, a_(1 n); 
      dots.v, space, dots.v; 
      c_(i 1), dots, c_(i n); 
      dots.v, space, dots.v; 
      a_(n 1), dots, a_(n n)
    )
  $

+ The determinant is linear with respect to the product between a row and a scalar. 
  $
    "det" mat(
      a_(1 1), dots, a_(1 n);
      dots.v, space, dots.v;
      lambda a_(i 1), dots, lambda a_(i n);
      dots.v, space, dots.v;
      a_(n 1), dots, a_(n n)
    )
    =
    lambda "det" mat(
      a_(1 1), dots, a_(1 n);
      dots.v, space, dots.v;
      a_(i 1), dots, a_(i n);
      dots.v, space, dots.v;
      a_(n 1), dots, a_(n n)
    )
  $
+ The determinant of a matrix created by swapping two rows of a matrix has a determinant equal in module and opposite in sign.
+ The determinant of an upper triangular matrix is equal to the product of the elements on the diagonal. This makes the determinant of every identity matrix 1.
+ The determinant of a matrix is equal to the determinant of it's transpose, which means that every property we went through is valid for the columns just as much as it is for rows.
+ The determinant of the product of two matrices is the product of the determinants of each matrix. This is called *Binet's theorem*.

== Computing the determinant of small matrices
When $n = 1$, the determinant of the matrix IS the only value in the matrix. It satisfies all the properties, so we don't even have to do any math. \
When $n = 2$, the determinant is equal to the difference between the product of the elements in the diagonal and the antidiagonal.
$
  "det" mat(a, b; c, d) = a d - b c;
$
=== Rule of Sarrus
When and only when $n = 3$, we can use the Rule of Sarrus, which tells us to multiply the elements as per @sarrus, sum the ones with the red arrows and detract those with the blue arrows.
#figure(
  image("assets/sarrus.png", width: 50%),
  caption: [ Rule of Sarrus ],
) <sarrus>
Formally:
$
  "det" mat(a_(1 1), a_(1 2), a_(1 3); a_(2 1), a_(2 2), a_(2 3); a_(3 1), a_(3 2), a_(3 3)) = 
$
$
  &a_(1 1) a_(2 2) a_(3 3) + a_(1 2) a_(2 3) a_(3 1) + a_(1 3) a_(2 1) a_(3 2) \ 
  - &a_(3 1) a_(2 2) a_(1 3) - a_(3 2) a_(2 3) a_(1 1) - a_(3 3) a_(2 1) a_(1 2)
$

== Generic algorithms to compute the determinant
=== Laplace expansion 
Given a square matrix $A in RR^(n,n)$, we call $A_(i j)$ the matrix obtained by removing row $i$ and column $j$ from $A$.
Example:
$
  A = mat(a, b, c; d, e, f; g, h, i) => A_(1 1) = mat(e, f; h, i)
$
We call $cs(A)_(i j)$ the *algebraic complement* of $a_(i j)$ of $A$ the number defined as follows:
$
  cs(A)_(i j) = (-1)^(i + j) "det" (A_(i j))
$
Given any square matrix of size $n >= 2$, it's determinant can then be computed as the sum of the products between the element in a spot and it's algebraic component, along any given column or row. For example, say $i$ is any column of $A$ and $j$ is any row:
$
  "det" A = a_(i 1) cs(A)_(i 1) + ... + a_(i n) cs(A)_(i n) = a_(1 j) cs(A)_(1 j) + ... + a_(n j) cs(A)_(n j)
$
Usually though, by convention, we go through the top row:
$
  "det" A = a_(1 1) cs(A)_(1 1) + ... + a_(1 n) cs(A)_(1 n)
$
=== Following Gaussian Elimination
Let $A in RR^(n,n)$ be a square matrix, let ${p_1, ..., p_m}$ be the pivots found after Gaussian Elimination and $s$ the number of row swaps performed:
$
  "det" A = (-1)^s dot product_(k=1)^m p_k
$
To put it simply, the determinant can be computed as the product of the pivots of a matrix following GE, with it's sign flipped if there was an odd number of row swaps. \
This is generally how computers do it.

== The determinant and permutations 
The following is a different way to define the determinant which is based on permutations. A permutation is any bijective function (that operates on $n$ objects) that brings elements from a set ${1, ..., n}$ into itself. \
Think of a permutation $sigma : {1, ..., n} -> {1, ..., n}$ as a reordering of the ordered n-uple $(1, ..., n)$, written as $(sigma (1), ..., sigma (n))$, with $sigma (i)$ meaning the element at index $i$ in the tuple after the permutation. \
Generally the set $S_n$ of possible permutations on a set ${1, ..., n}$ has $n!$ elements, because there's $n$ choices for the first elements, $n - 1$ for the second and so on so forth. \
A permutation that only changes the position of two elements is called a *swap*, and with every permutation being obtainable with a certain number of swaps, we can say that makes the permutation *even* if the number of swaps needed is even, and *odd* otherwise. Then:
$
  (-1)^sigma = 
  cases(
    &1 "if" sigma "is even",
    -&1 "if" sigma "is odd"
  )
$
You may be wondering: how do we take into account the infinite ways that a permutation can be created through swaps? The fact of the matter is that each one of those ways still has the same parity, which is the only thing that matters to us. Proving this right now is not a priority, let's just take it as a fact. \

Let $A = (a_(i j)) in RR^(n, n)$, then:
$
  "det" A = sum_(sigma in S_n) (-1)^sigma a_(1 sigma (1)) a_(2 sigma (2)) ... a_(n sigma (n))
$

== Uses for the determinant
Sweet! We've deeply covered what the determinant is and how to compute it, but what do we do with it?

=== Parameter dependent matrices
Sometimes, for example in certain situations when we want to apply Rouché-Capelli's theorem, Gaussian Elimination may not be convenient. The determinant gives us an alternative that gives a hint on the rank of the matrix.

=== Non-square matrices
Despite the determinant being defined only for square matrices, we can use it to compute the rank of a non-square matrix by applying it to a minor of that matrix. \
Let $A in RR^(m, n), A != 0$, then $r(A) = r <=> r$ is the rank of the largest minor in $A$ with a non-null rank.


// I should explain this better probably because I don't understand it fully either

=== Computing the inverse
As we've seen, square matrices may have an inverse, such that multiplied by the original matrix they yield an identity matrix. This is only if the matrix is full rank, which means that it's determinant is different from zero.

Given a matrix $A in RR^(n,n)$ with $n >= 2$ such that $"det" A != 0$, it's inverse will be the matrix $B = (b_(i j)) in RR^(n,n)$, where $forall i, j in {1, ..., n}, b_(i j) = (cs(A)_(j i)) / (det A)$

=== Cramer's rule
Consider linear systems of type $A dot X = B$ where $A in RR^(n, n)$, which means that there's $n$ equations and $n$ unknowns. As per Rouché-Capelli's theorem we know that it has a solution $<=> r(A) = r(A | B) = n$, which implies that $"det" A != 0$. \
In this case there exists an inverse matrix to $A$, $A^(-1)$, therefore:
$
  A^(-1) dot A dot X = A^(-1) dot B => I dot X = A^(-1) dot B => X = A^(-1) dot B.
$
Therefore the solution $X$ can be obtained by multiplying $A^(-1)$ and $B$, which gives us a formula that allows us to directly write the solution to the system: The values of the unknowns $x_j (j = 1, ..., n)$ are $x_j = ("det" B_j) / ("det" A)$, where the matrix $B_j$ is obtained by replacing column $j$ of $A$ with the known values.
$
  B_j = mat(
    a_(1 1), dots, b_1, dots, a_(1 n);
    dots.v, space, dots.v, space, dots.v;
    a_(n 1), dots, b_n, dots, a_(n n)
  )
$

// At this point the original book has dot product but it's barely explained so I'll skip it

= Eigenvectors and eigenvalues 
Let's make an example: let $f: cs(V)_O^2 ->cs(V)_O^2$ be an endomorphism, are there any vectors $accent(v, ->) in cs(V)_O^2, accent(v, ->) != 0$ such that $f$ doesn't change their direction? Formally we can write it as follows:
$
  f(accent(v, ->)) = lambda accent(v, ->)
$
Naturally we don't care about zero vectors because it's obvious that they become a multiple of themselves. \
We call the vectors that satisfy this property *eigenvectors*, and the value $lambda$ that they get scaled by *eigenvalues*.

If a vector $v$ is an eigenvector, then every multiple of that vector (except the zero vector) is also an eigenvector.

== Eigenspaces 
Let $lambda in RR$ be an eigenvalue for an endomorphism $f: V -> V$; then the set $V_lambda = {v in V bar.v f(v) = lambda v} subset V$ is said to be the eigenspace relative to $lambda$, and it's made up of all eigenvectors relative to $lambda$ along with the zero vector.

Eigenspaces are subspaces of the vector spaces they exist within.

An endomorphism $f$ has $0$ as an eigenvalue if and only if it's not an isomorphism. (duh, stuff that was not zero is becoming zero)

== Relation to square matrices 
We also use the term eigenvalue with square matrices. We say that $lambda in RR$ is an eigenvalue for $A in RR^(n, n)$ when:
$
  exists X in RR^(n, 1) bar.v X != 0 and A dot X = lambda X
$
Let $lambda$ be an eigenvalue for the matrix $A in RR^(n, n)$:
- $lambda = 0$ is an eigenvalue for $A <=> r(a) < n$;
- $forall k in NN bar.v k >= 2$, $lambda^k$ is an eigenvalue for $A^k$;
- if $A$ is invertible, $lambda^(-1)$ is an eigenvalue for $A^(-1)$.

== Finding eigenvalues
Let $f: V -> V$ with $"dim" V = n$, let $cs(B)$ be a base of $V$ and let $A = M_(cs(B), cs(B)) (f)$. Then $lambda in RR$ will be an eigenvalue for $f$ if and only if:
$
  "det" (A - lambda I) = 0.
$
Therefore, given a matrix $A in RR^(n, n)$, it's eigenvalues are the solutions of the equation
$
  p_A(t) = "det"(A - t I) = 0
$
where $p_A (t) = "det"(A- t I )$ is called characteristic polynomial of $A$, and it's roots are the eigenvalues of $A$.

If $A in RR^(n, n)$, since $p_A (t)$ is of degree $n$, the maximum number of eigenvalues is $n$, and if $n$ is odd, then the minimum is $1$.

Generally, the characteristic polynomial can be decomposed as follows:
$
  p_A (t) = (t - lambda_1)^(n_1) ... (t - lambda_s)^(n_s) q(t)
$
// Gosh I didn't really understand jack about that, ugh...
// This should probably have a way better explanation, it's definition 7.3.2 on the original book.

== Simple endomorphisms and diagonalization
Given a linear application $f: V -> V$, it's useful to find a basis $cs(B)$ made out of eigenvectors, as that allows us to make a matrix $A = M_(cs(B), cs(B))$ that is a diagonal matrix which has the eigenvalues as the elements in the diagonal.

An endomorphism $f: V -> V$ is called *simple* if $V$ has a basis made out of eigenvectors.
// More in depth in definition 7.4.1 

Let $f: V -> V$ with $"dim" V = n$: $f$ is simple if and only if for each base $cs(B)$ of $f$, the matrix $M_(cs(B), cs(B))(f)$ is diagonalizable.

// Skipping definition 7.4.2 because it's a bit too obvious

Let $f: V -> V$, $"dim" V = n$ and let $lambda_1, ..., lambda_s$ the unique eigenvalues of $f$. Then the dimension of the sum space of the eigenspaces will be equal to the sum of the dimensions of the individual eigenspaces:
$
  "dim"(V_(lambda_1) + ... + V_(lambda_s)) = "dim" V_(lambda_1) + ... + V_(lambda_s)
$

// What the hell even is Proposition 7.4.3 

If $f: V-> V, "dim" V = n$ has $n$ unique eigenvalues $lambda_1, ..., lambda_n$, then $f$ is simple, but this is not a necessary condition! 

= Euclidean vector spaces
=== What is dot product 
Given two vectors $accent(v, ->), accent(w, ->) in cs(V)^2_O$, let $theta$ be the convex angle between them. We call *dot product* the following number:
$
  accent(v, ->) dot accent(w, ->) = |accent(v, ->)||accent(w, ->)|cos theta
$
Since it yields a scalar value, it's also often called *scalar product*, and as a matter of fact that's the name that the original book uses. I prefer dot product because it makes it easier to distinguish from multiplication by scalar.

== Definition of dot product
Let $V$ be a vector space in $RR$. A function "$dot$" $: V times V -> RR$ is said to be dot product if it satisfies the following properties:
// TODO: write the properties that must be satisfied.

Given two vectors $accent(z, ->), accent(u, ->) in cs(V)^2_O$, $accent(z, ->)_accent(u, ->)$ will be the vector obtained by projecting $accent(z, ->)$ in the direction of $accent(u, ->)$. \
Which means that:
$
  |accent(v, ->) dot accent(w, ->)| = |accent(v, ->)||accent(w, ->)_accent(v, ->)| = |accent(v, ->)_accent(w, ->)||accent(w, ->)|.
$

#figure(
  // The names in here are messed up so if you try to edit them and find out they don't make sense then don't worry, you're probably right.
  // The image looks as it should though and that's where I stopped caring
  // TODO: add perpendicularity signs to make it more understandable
  cetz.canvas({
    import cetz.draw: *

    set-style(mark: (end: ">"))

    line((0, 0), (angle: 0deg, radius: 6), name: "w")
    line((0, 0), (angle: 0deg, radius: calc.cos(30 * 3.14 / 180) * 4), name: "w_proj")
    line((rel: (0, 0)), (rel: (angle: 90deg, radius: 2)), name: "w_conn", mark: (end: none), stroke: (dash: "dashed"))

    line((0, 0), (angle: 30deg, radius: 4), name: "v")
    line((0, 0), (angle: 30deg, radius: calc.cos(30 * 3.14 / 180) * 6), name: "v_proj")
    line((rel: (0, 0)), (rel: (angle: -60deg, radius: 3)), name: "v_conn", mark: (end: none), stroke: (dash: "dashed"))

    content((name: "v",  anchor: 80%), box(fill:white, $accent(v, ->)$))
    content((name: "w", anchor: 90%), box(fill:white, $accent(w, ->)$))
    content((name: "v_proj", anchor: 90%), box(fill:white, $accent(w, ->)_accent(v, ->)$))
    content((name: "w_proj", anchor: 80%), box(fill:white, $accent(v, ->)_accent(w, ->)$))
  }),
  caption: "Examples of projection"
) <projection>

The dot product between two vectors is zero if and only if they are perpendicular:
$
  accent(v, ->) dot accent(w, ->) = 0 <=> accent(v, ->) perp accent(w, ->),
$
this makes the zero vector perpendicular to every other vector.

=== Properties of dot product
- $forall accent(v, ->), accent(w, ->) in cs(V)^2_O, accent(v, ->) dot accent(w, ->) = accent(w, ->) dot accent(v, ->)$;
- $forall accent(v, ->) in cs(V)^2_O, sqrt(accent(v, ->) dot accent(v, ->)) = |accent(v, ->)| >= 0 => accent(v, ->) dot accent(v, ->) = 0 <=> accent(v, ->) = 0$;
- Associativity // TODO: add the actual math formula
- $forall accent(v, ->), accent(w, ->) in cs(V)^2_O, alpha in RR, (alpha accent(v, ->)) dot accent(w, ->) = accent(v, ->) dot (alpha accent(w, ->)) = alpha (accent(v, ->) dot accent(w, ->))$.

If a vector space $V$ has an operation of dot product, $(V, dot)$ is called an Euclidean vector space.

=== Standard dot product
Let $v, w in RR^n$, with $v = (a_1, ..., a_n)$ and $w = (b_1, ..., b_n)$, let
$
  v dot w = a_1 b_1 + ... + a_n b_n = mat(a_1, dots, a_n) dot mat(b_1; dots.v; b_n).
$
We call this operation standard scalar product in $RR^n$.

The euclidean vector space $(RR^n, dot)$, with "$dot$" being the standard dot product, is called standard euclidean space ande indicated with $EE^n$.

== Norm, ortogonality
In a euclidean vector space $(V, dot)$, the *norm* of a vector is defined as follows:
$
  ||v|| = sqrt(v dot v)
$
// TODO: Consider adding the math version to what is below this
It's analogous to the definition of module that we have in $cs(V)^2_O$ and $cs(V)^3_O$ and it satisfies the following properties $forall v, w in V$:
- it's zero only for the zero vector and otherwise always positive;
- $forall alpha in RR, ||alpha v|| = |alpha|||v||$;
- $||v + w||^2 = ||v||^2 + 2 v dot w + ||w||^2$;
- $||v|| ||w|| >= |v dot w|$ (Cauchy-Schwartz inequality); // TODO: understand this :sob:
- $|(||v|| - ||w||)| <= || v + w || <= ||v|| + ||w||$

The distance $d(v, w)$ and angle $theta$ between any two vectors $v, w in V$ such that $(V, dot)$ is an euclidean vector space are computed as follows:
$
  d(v, w) = ||v - w||;
$
$
  theta = arccos (v dot w) / (||v|| ||w||).
$

Those two vectors are said to be *orthonormal* or *perpendicular* if and only if their dot product is zero, and we indicate that with $v perp w$. Orthonormal non-null vectors are always *linearly independent*.

== Orthogonal spaces
Bear with me for this one because it's not explained in the best way in the original book.

Given an euclidean vector space $(V, dot)$ and a vector $v in V$, we define it's orthogonal as follows:
$
  v^perp = {w in V bar.v v dot w = 0}
$
Notice that this makes $v^perp$ a subset of $V$, and more precisely a subspace.
Then, for $W subset V$, we can say that $v in V$ is orthogonal to $W$ if and only if the product between each of the vectors of $W$ and $v$ is zero. The orthogonal $W^perp$ of $W$ is then defined as the subspace of $V$ where every vector is orthogonal to $W$. Formally:
$
  v perp W <=> forall w in W, v dot w = 0,
$
$
  W^perp = {v in V bar.v v perp W}.
$

Let $(V, dot)$ be an Euclidean vector space of finite size $"dim" V = n$ and let $W$ be it's subspace. Then:
+ $"dim" W^perp = "dim" V - "dim" W$;
+ $(W^perp)^perp = W$. 

== Orthonormal bases
Given an Euclidean vector subspace $(V, dot)$, the vectors making up a subspace ${v_1, ..., v_n}$ are said to be orthonormal if each vector is orthogonal to every other vector and it's norm is one. Formally if:
$
  v_i dot v_j = cases(
    1 "if" i = j,
    0 "if" i != j
  )
$
A basis $cs(B) = {v_1, ..., v_n}$ is then said to be an orthonormal basis if the vectors that it includes are orthonormal.

Let $(V, dot)$ be an Euclidean vector subspace, consider one of it's orthonormal bases $cs(B) = {v_1, ..., v_n}$. Then if $forall v, w in V, v = a_1 v_1 + ... + a_n v_n, w = b_1 v_1 + ... + b_n v_n$:
$
  v dot w = a_1 b_1 + ... + a_n b_n
$

Let $(V, dot)$ be a non null Euclidean vector space, then:
- $(V, dot)$ has an orthonormal basis;
- every set of orthonormal vectors in $V$ can be completed to be an orthonormal basis of V.

== Gram-Schmidt's orthogonalization 
Let $(V, dot)$ be an Euclidean vector space. The existence of linearly independent vectors $v_1, ..., v_s in V$ implies the existence of other vectors $w_1, ..., w_s in V$ such that:
- $w_1, ..., w_s$ are orthonormal,
- $forall k = 1, ..., s, chevron.l v_1, ..., v_k chevron.r = chevron.l w_1, ..., w_k chevron.r$

== Isometries 
Generally linear applications between Euclidean vector spaces *DO NOT* conserve dot product. This means that after the transformation, distances usually change.

Let $(V, dot)$ be an Euclidean vector space and $f: V -> V$ an endomorphism in $V$. We say that $f$ is an *isometry* if it conserves dot product. Formally:
$
  forall v, w in V, v dot w = f(v) dot f(w)
$
An endomorphism is an isometry if and only if it brings orthonormal bases into orthonormal bases.

Matrices $A in RR^(n,n)$ that multiplied by their transpose yield an identity matrix $space^t A dot A = I$ are called *orthogonal matrices*.

Given an endomorphism $f$ in an Euclidean vector space $V$ of $"dim" V = n$, the necessary and sufficient condition for $f$ to be an isometry is that for any orthonormal basis $cs(B)$ chosen, the matrix $A = M_(cs(B) cs(B)) (f)$ which represents $f$ with respect to $cs(B)$ should be orthogonal.

== The spectral theorem
In $EE^n$, /* estradiol enanthate mmmngh */ an interesting scenario is whether a matrix $A$ can be diagonalized with an orthonormal matrix $Q$ such that $A = Q dot A dot space^t Q$ (since$space^t Q = Q^(-1)$). In this case the change of basis defined by $Q$ will conserve dot product in $RR^n$ and with it the distances, angles and so on.

Symmetric matrices in $RR^(n,n)$ only have real eigenvalues. // Yeah I'm not elaborating on this

A matrix $A in RR^(n,n)$ is said to be orthogonally diagonalizable if there exist a diagonal matrix $D$ and an orthogonal matrix $Q$ in $RR^(n, n)$ such that $A = Q dot D dot space^t Q$

In a symmetrical matrix in $RR^(n,n)$ eigenvectors with different eigenvalues are always orthogonal to eachother.

A matrix is orthogonally diagonalizable if and only if it is symmetrical.

= Singular value decomposition
Singular value decomposition allows us to turn any, yes, ANY matrix $A in RR^(m, n)$ into the product of three different matrices $U dot Sigma dot zws^t V$ :
- $U in RR^(m, m)$ is an orthogonal matrix;
- $Sigma in RR^(m. n)$ is a matrix with zeroes in all spots except the diagonal, with the values ${sigma_1, ...}$ on it being called *singular values*;
- $V in RR^(n, n)$ is another orthogonal matrix.

As you can see in @svd, this is equal to a rotation, a scaling in each direction a factor of $sigma_i$ and another rotation.

#figure(
  image("assets/svd.png", width: 50%),
  caption: [ Visualization of SVD ]
) <svd>

== How to compute $U$, $Sigma$ and $V$
First off, you may wonder how we can make square matrices, orthogonal at that, out of any rectangular matrix. Now take a look at what happens if we multiply it by it's transpose:
$
  A = mat(
    1, 2, 3;
    4, 5, 6
  ),
  A zws^t A = mat(
    14, 32;
    32, 77
  ),
  zws^t A A = mat(
    17, 22, 27;
    22, 29, 36;
    27, 36, 45
  )
$

Notice how both products are symmetrical matrices, cool! We'll call $A zws^t A$ "$S_L$" and $zws^t A A$ "$S_R$".

Since they're symmetrical matrices, the columns (and therefore the rows aswell) that make up $S_L$ and $S_R$ are orthogonal eigenvectors. We call those that make up $S_L$ the *left singular vectors* and those that make up $S_R$ the *right singular vectors*. 

Without going into detail, the eigenvalues of the singular vectors are non-negative, and if we order them from greatest to smallest we'll find that those are equal, and those that are only in one of the two matrices are zero.

Take the (again, decreasingly ordered) eigenvalues, and find the square root of each one. That gives you the singular values $sigma_1, sigma_2, ...$ that make up the diagonal of the matrix $Sigma$!

That's one of three, what about the rest? Well, the columns $U$ are just the left singular vectors in $S_L$ descendingly sorted by their eigenvalues, and for $V$ it's pretty much the same but with right singular vectors. (Remember to use the transpose of V though where instead the eigenvectors are it's rows.)

== Compact SVD
Remember what was said about null eigenvalues? We can get rid of every singular value of zero and every singular vector with eigenvalue zero and still be able to get back A, this allows us to save on storage and computational cost.

== What do we actually need all of this for?
The three matrices $U, Sigma$ and $V$, because of the process we go through in obtaining them, have their columns sorted by the singular values, which means that the first ones are where most of the transformation happens. For this reason, SVD is used when we want or need to 
isolate the most important features of a matrix, such as in low rank approximation, image compression or principal component analysis.

#figure(
  image("assets/svd_img.png", width: 50%),
  caption: [ SVD being used in image compression :3 ]
) <compression>

= Skipped topics:
The following is a list of points from the original book that I did not mention here, be it because I didn't understand them or for whatever other reason. Either way you can look them up and see for yourself.
- 5.4.3
- 7.3.2
- Part of 7.4.1
- 7.4.2
- 7.4.3

= Credits 
- Alessandra Bernardi, Alessandro Gimignano, for writing "Algebra lineare e geometria analitica" from which pretty much the entirety of this is plagiarized;
- Grant Sanderson of \@3Blue1Brown, for creating "Essence of linear algebra", a playlist which contains great visualizations of the topics discussed;
- Dave Farina, for his videos as \@ProfessorDaveExplains
- \@visualkernel for the visualization and explanation of SVD
