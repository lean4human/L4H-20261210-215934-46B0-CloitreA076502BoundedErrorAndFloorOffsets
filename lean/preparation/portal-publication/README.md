# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cloitre’s bounded-error and floor-offset conjecture for OEIS A076502

## Original statement

    For the sequence and constant in the assumptions, do both parts of Cloitre’s conjecture hold?
    
    1. The error is bounded in absolute value.
       $$\exists M\in\mathbb R\;\forall n\in\mathbb Z_{\ge 1},\quad |a(n)-cn|\le M.$$
    
    2. The floor offset always belongs to the specified three-element set.
       $$\forall n\in\mathbb Z_{\ge 1},\quad a(n)-\lfloor cn\rfloor\in\{0,1,2\}.$$

## Source or original work

    Benoit Cloitre, OEIS A076502, 8 November 2002. See the sequence name, the first comment in COMMENTS and the positive-root specification in FORMULA.

## Definitions and assumptions

    Let $a$ be the OEIS A076502 sequence indexed by the positive integers, given by
    
    $$a(1)=1,\qquad a(n)=n-a\bigl(n-a(n-a(n-1))\bigr)\quad(n\ge 2).$$
    
    Let $c$ be the unique positive real root of $x^3-x^2+2x-1=0$.
