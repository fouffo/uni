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
= Vector spaces

= Matrices

= Linear systems

= Linear applications

= The determinant

= Eigenvectors and eigenvalues 

= Euclidean vector spaces

