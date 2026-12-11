# Tests

'k' and its subscripts denote captured continuations.

## callcc_1

Shows a single function being used both as a standard function and as a handler to callcc.

1. f(lam) = 5 + lam(5) = 5 + (5 + 5) = 15
2. callcc(f) = 5 + k(5) -> 5

## callcc_gen1

Computes the Fibonacci Sequence using 3 generators:

1. gen_a: takes in an integer limit at creation and yields True while decrementing the limit
2. gen_b: takes the limit generator(gen_a) and yields the Fibonacci Sequence while under the limit
3. gen_c: created within gen_b, takes F(n-1) and F(n-2) as a tuple and yields the sum

## callcc_gen2

Tests modifying the same tuple from different references, one in a generator and the other outside the generator.

## callcc_shiftreset

Simulates shift/reset using callcc.
Combines reset within a reset and using a continuation captured in the outer reset inside the inner reset.

$$
\begin{aligned}
&\mathsf{reset}\left(
5+\mathsf{shift}\left(\lambda k_1.\;
    k_1(10)
    + k_1(k_1(5))
    + \mathsf{reset}\left(
        k_1(5)
        +\mathsf{shift}\left(\lambda k_2.\;
            k_1(5)+k_2(20)
        \right)
        -28
    \right)
\right)
\right)
\\[0.5em]
&\qquad k_1 = \lambda x.\;5+x
\\[0.5em]
&=
k_1(10)
+k_1(k_1(5))
+\mathsf{reset}\left(
    k_1(5)
    +\mathsf{shift}\left(\lambda k_2.\;
        k_1(5)+k_2(20)
    \right)
    -28
\right)
\\[0.5em]
&=
(5+10)
+(5+(5+5))
+\mathsf{reset}\left(
    5+5
    +\mathsf{shift}\left(\lambda k_2.\;
        k_1(5)+k_2(20)
    \right)
    -28
\right)
\\[0.5em]
&=
30
+\mathsf{reset}\left(
    10
    +\mathsf{shift}\left(\lambda k_2.\;
        k_1(5)+k_2(20)
    \right)
    -28
\right)
\\[0.5em]
&\qquad k_2=\lambda y.\;10+y-28
\\[0.5em]
&=
30 + k_1(5) + k_2(20)
\\[0.5em]
&=
30+
10+(10 + 20 - 28)
\\[0.5em]
&=
70 - 28
\\[0.5em]
&=
42
\end{aligned}
$$

## choice_pythagorean
Tests where 3 numbers are pythagorean

## choice_triples
Generates all possible triples where `n` is the max a number can get to, and `s` the sum the triples have to add up to.

## list_append
Creates a function that takes a list and appends another predefined list to it.

## list_monad
Implements the list monad.

## list_reverse
Implements reversing and making a palindrome of a list.
## list_times
Implements multiplying elements of a list
## list_take
Moves a given element to the head of a list

## shift_reset1 & shift_reset2
Comments in respective files

## shift_reset3
Tests storing and invoking a large call-chain: computation of a factorial


