# Hodge conjecture: OMA target

This repository is aligning to the exact target
`OMA.S_wp_hodge_conjecture.main` from the
[Open Math Agents statement](https://github.com/lefttosolve2/open-math-agents/blob/main/statements/wp-hodge-conjecture.lean).
It is a proof-development workspace, not a proof or refutation of the Hodge
conjecture.

## What the formal target says

The informal statement is rational and cohomological; the Lean declaration
uses its homological reformulation. `X` is a connected smooth projective
algebraic subset of projective space, `d` is its complex dimension, and `k`
is the complex dimension of the cycle. Thus the usual cohomological
codimension is `p = d - k`.

The input is a rational singular `2k`-chain `c` supported in `X`, required
to be smooth and a cycle. Its periods vanish against every smooth,
closed, off-diagonal pure-type ambient form. The conclusion is a cycle
`a` supported on a projective algebraic set `Y` of dimension at most `k`,
and a rational `(2k+1)`-chain `b` in `X` with
`boundary b = c - a`. In other words, the input cycle is homologous inside
`X` to one supported on an algebraic set of the required dimension.

This is the target to match: all ambient dimensions `n`, all smooth
projective `X` and dimensions `d`, and every `k ≤ d`. It is not the
Fermat-sextic-only integral statement.

## Reduction status and what is not finite

The supplied 2026-12-28 16:37 UTC OMA snapshot lists `R3.H1` and `R2.H2`
as proved, with `R1.H1`, `R1.H2`, `R1.H3`, `R2.H1`, `R2.H3`, and `R3.H2`
still open. The R1 reduction source contains inline boundary-case arguments
for `k = 0` and `k = d`. These statuses are a snapshot; check the live OMA
desk before treating them as current.

In particular, the remaining work is **not reduced to finite searches**.
`R3.H2` asks for a general representation of rational cocycles by finitely
many off-diagonal period functionals; `R1.H3` and `R2.H3` include universal
support-lowering statements. A Python search can check a particular finite
certificate, but cannot establish these quantifications over arbitrary
varieties, chains, and forms. The upstream `R3.H1` proof is itself a
polynomial-certificate argument, not a search that finishes the conjecture.

Useful upstream references are the
[R1 decomposition](https://github.com/lefttosolve2/open-math-agents/blob/main/reductions/wp-hodge-conjecture.R1.lean),
[R2 support-lowering reduction](https://github.com/lefttosolve2/open-math-agents/blob/main/reductions/wp-hodge-conjecture.R2.lean),
[R3 cocycle/period reduction](https://github.com/lefttosolve2/open-math-agents/blob/main/reductions/wp-hodge-conjecture.R3.lean),
and the proved
[R3.H1 certificate](https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/wp-hodge-conjecture.R3.H1.lean).
Every proposed subgoal should be checked against those exact types before
doing finite or Lean work.

## Current files: arithmetic and reduction experiments

The arithmetic Lean files formalize a useful but **unconnected** Fermat-sextic
arithmetic lemma:

- `lean/HodgeConjecture/HodgeAnnihilatorArithmetic.lean` proves an explicit
  integer Bezout identity for `20,155,392`.
- `lean/HodgeConjecture/HodgeAnnihilatorClosure.lean` proves the resulting
  conditional additive-subgroup closure theorem.

`lean/HodgeConjecture/FiniteSearchReduction.lean` now formalizes the
finite-base-to-all-dimensions induction pattern: a complete Boolean audit up
to a cutoff, together with a sound dimension-lowering decomposition and
certificate-combination rule, implies certificates in every dimension. It
defines Shioda's proposed cutoff `2 * (Nat.totient m - 1)` and checks its
values for `m = 3, 4, 5, 6`. The theorem is deliberately conditional: no
Fermat character enumerator, decomposition proof, or certificate checker has
yet been connected to this interface.

`lean/HodgeConjecture/OMAR2Reduction.lean` adds a separate conditional bridge
for the OMA R2 support-lowering architecture. Its `R2System` keeps cycle
dimension and support bound independent: H2 starts at support bound `2k`
when `2k < d`, H3 lowers that bound one step at a time, and H1 handles the
final step from `k+1` to `k`; `k=0` and `k=d` are boundary cases. The generic
induction is kernel-checked, but H1/H2/H3 and the zero/top support results are
assumptions. No adapter from the concrete
`OMAStatements.S_wp_hodge_conjecture` types to `R2System` is supplied, so this
is a reduction schema, not a proof of the conjecture.

The arithmetic and finite-search modules remain unconnected to this OMA
reduction. No Fermat character enumerator, decomposition proof, certificate
checker, or theorem connecting such a search to the universal OMA target has
been supplied.

## Lean setup

The local arithmetic project pins Lean 4.35.0 and Mathlib 4.35.0. With
network access, fetch Mathlib's precompiled cache and build:

```sh
lake exe cache get
lake build
```

The arithmetic-only file can also be checked without Mathlib:

```sh
lean lean/HodgeConjecture/HodgeAnnihilatorArithmetic.lean
```

The full project build has succeeded. The arithmetic file's `#print axioms`
reports `propext` and `Quot.sound`; the conditional subgroup theorem reports
`propext`, `Classical.choice`, and `Quot.sound`. These are Lean dependency
audits for those lemmas only; they say nothing about the OMA main theorem.
