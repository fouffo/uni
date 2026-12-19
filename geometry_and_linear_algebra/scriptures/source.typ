#set page(paper: "a5" /* not rich enough to use full pages for ts*/, margin: (x: 1cm, y: 1.5cm))
#set text(font: "New Computer Modern") // LaTeX looking font
#set par(
  justify: true,
  leading: 0.5em
)

#set align(center + horizon)
#text(
  size: 3em,
  weight: "bold",
  "The GLA handbook"
) \ \ \ \ \
A condensed collection of information that would be useful in a Linear Algebra exam. \ \
No clanker got to touch this at any point in the process. \ \ \ \ \
by Fede Toluzzo

#pagebreak() // This straight up skips to the next page

#set align(left + top)
#set heading(numbering: "1.")
#set page(numbering: "1")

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
\
#align(
  center,
  $forall x gt.eq 0, exists space y bar.v y^2 = x$
)
, which is read as 
#set align(center)
"For every $x$ greater than or equal to zero,\ there exists a $y$ such that $y^2$ is equal to $x$."
#set align(left)
and
#align(
  center,
  $forall x gt.eq 0 arrow.l.r.double exists space y bar.v y^2 = x$
)
, which is read as 
#set align(center)
"$x$ greater than or equal to zero \ if and only if there exists a $y$ such that $y^2 = x$."
#set align(left)

== Definition
At it's core, *a set is a collection of elements*.
In mathematics, we use uppercase letters to indicate sets and lowercase letters to indicate their elements. \
Example:
#align(
  center,
  $A = {x bar.v x "is a word with only one vowel"}$
)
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
#align(center, $A = {1, 2}, space B = {2, 3}$)

- Set union ($union$) yields a set which contains all elements contained in either of the sets (or both).
  #align(center, $A union B = {1, 2, 3}$) \
- Set intersection ($inter$) yields a set which contains the elements which are contained within both sets. \
  #align(center, $A inter B = {2}$) \
- Set difference ($without$) yields the first set with all elements of the second set removed. \
  #align(center, $A without B = {1}$) \
- The cartesian product ($times$) yields a set of all tuples that can be made by pairing elements of the first set with elements of the second set. \
  #align(center, $A times B = {(1, 2), (1, 3), (2, 2), (2, 3)}$) \

== Numeric sets
- $NN = {0, 1, 2, 3, ...}$ \
  The set of natural numbers, such as those which we use when counting things.
- $ZZ = {..., -1, 0, 1, 2, ...}$ \
  The set of integer numbers, which contain all natural numbers and their negative correspondants.
- $QQ = {..., 0, ..., 3/2, ..., 2, ..., 7/3, ...}$ \
  The set of all numbers which can be represented by a fraction between two integers (which includes all integers).
- $RR = {..., -sqrt(2), ..., pi, ...}$
  The set of all rational AND irrational numbers.

Observations:
- $NN subset ZZ subset QQ subset RR$
- In $NN$, $0$ is not the successor of any number and every couple of numbers has different successors.
- In $ZZ$ every number has a unique successor and it is the unique successor of one number.
- In $QQ$ there is no such thing as a successor: between every couple of numbers there's infinitely many numbers.
- Elements in $QQ$ can always be divided by eachother.
- Elements in $QQ$ can be written as decimals, occasionally as infinite yet periodic.
- $RR$ contains every possible decimal, including those that are infinite and not periodic suci as $pi$, $tau$, $e$ or $sqrt(2)$.

== The induction principle
Let $P$ be a property that makes sense $forall n in NN$. \
If $P$ is valid for $0$ and for every $n$ it is valid for $n + 1$ then it is valid $forall n in NN$. \

A more general form of the induction principle is the following: \
Let $A subset NN, n_0 in NN$.
If $n_0 in A$ and $n in A arrow.r.double n + 1 in A$, then $A = {x in NN bar.v x gt.eq n_0}$. \ 

== Functions
=== Definition of functions
Given two sets $A$ and $B$, a *function* from $A$ to $B$ is a rule that pairs one and only one element of set $B$ to each element of set $A$. \
By convention functions are represented by lowercase letters, therefore what we described would be written as follows: \
#align(center,
  $f : A arrow.r B.$
)
Furthermore, if $a in A$, we will write that $f(a) = b$, which is read as "f of a is equal to b", to indicate that the function f pairs the element $b in B$ to the element $a in A$.

=== Compositions of functions
If we have two functions $f : A arrow.r B, space g : B arrow.r C$, we can define the function $g compose f : A arrow.r C$, called "composition" of $g$ and $f$, defined $forall a in A$ as:
#align(center,
  $(g compose f)(a) = g(f(a))$
)

=== Injectivity, surjectivity and bijectivity 
- A function is *injective* if applying it to different elements will always yield different results:
  #align(center, $forall a_1, a_2 in A, space a_1 != a_2 arrow.r.double f(a_1) != f(a_2)$) \
- A function is *surjective* if every element of $B$ is reached by an element of $A$ through the function:
  #align(center, $forall b in B, space exists a in A bar.v f(a) = b$) \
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
  #align(center, $forall a,b,c in A, a * (b * c) = (a * b) * c$)
- It has a neutral element:
  #align(center, $forall a in A space exists space u_A in A bar.v u_A * a = a * u_A = a$) 
- There is an inverse with respect to "$*$":
  #align(center, $forall a in A, space exists space a' in A bar.v a' * a = a * a' = u_A$) 
- It is commutative:
  #align(center, $forall a,b in A, a * b = b * a$) 
For example, while $(ZZ,+)$ is a group, $(NN, +)$ isn't, because it doesn't have an inverse to the sum.
=== Rings 
A structure $(A, plus.o, times.o)$ is a *ring* if the following are true:
- $(A, plus.o)$ is a commutative group.
- $A$ has a neutral element with respect to $times.o$:
  #align(center, $forall a in A, a times.o u - u times.o a = a$)
- The operation $times.o $ is associative:
  #align(center, $forall a,b,c in A, a times.o (b times.o c) = (a times.o b) times.o c$)
- The operation $times.o$ is distributive with respect to $plus.o$:
  #align(center, $forall a,b,c in A, a times.o(b plus.o c) = (a times.o b) plus.o (a times.o c)$)
=== Commutative Rings
If within a ring, $times.o$ is also commutative, it is called a *commutative ring*.
=== Field 
If within a commutative ring, there exists an inverse with respect to $times.o$:
#align(center, $forall a in A bar.v a != 0_A exists a^(-1) in A bar.v a times.o a^(-1) = u$)
Then $(A, plus.o, times.o)$ is a *field*.


= Vector spaces

= Matrices

= Linear systems

= Linear applications

= The determinant

= Eigenvectors and eigenvalues 

= Euclidean vector spaces

