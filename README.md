# Fermat Sextic Hodge Proof Program

This repository is a proof-development workspace, not a claim that the
Hodge conjecture has been proved. The general Hodge conjecture remains
open. The initial target is the integral Hodge conjecture in codimension
two for the smooth Fermat sextic fourfold

```text
X = {x_0^6 + x_1^6 + x_2^6 + x_3^6 + x_4^6 + x_5^6 = 0} in CP^5.
```

In this finite case the target is surjectivity of the integral cycle-class
map from codimension-two algebraic cycles modulo rational equivalence onto
the integral Hodge lattice in `H^4(X, Z)`. This is stronger than the
rational Hodge statement and must not be inferred from it.

## Proof gates

The proof must connect actual geometry to the finite arithmetic. Abstract
linear-algebra endpoints and compiling Lean files do not discharge these
gates.

1. **Actual Betti lattice and Pham comparison.** Construct the actual
   integral singular homology/cohomology of `X`; prove the Pham generators
   and plane class give the claimed integral basis; establish the needed
   UCT comparison (including the `H_3(X, Z) = 0` input); and identify the
   rational Hodge subspace and its dimension bound.
2. **Actual cycles and cycle classes.** Define the relevant codimension-two
   subschemes, prove their geometric properties and multiplicities, build
   their oriented fundamental classes, and show rational-equivalence
   relations map to zero. This includes the global scheme/gluing, purity,
   and Thom/fundamental-class comparisons.
3. **Entrywise geometric binding.** For every arithmetic matrix entry used
   by the rank certificates, prove it equals evaluation of the named
   algebraic cycle on the named actual homology class. Hashes, regenerated
   matrices, and agreement of finite computations are provenance/evidence,
   not this geometric proof.
4. **Complete rank certificate.** Finish and assemble both prime
   certificates, with source- and dependency-bound Lean receipts, then
   prove the assembled results apply to the geometrically bound matrices.
   The WST status snapshot reports 39/220 distinct rank chunks,
   32/220 combined-namespace rank chunks, and 25/220 signed-input chunks;
   those are partial counts, and the rank counts overlap.
5. **Actual Fourier/Hodge-lattice connection.** Prove the diagonal action
   and integral orbit-profile identity for the actual cycles and every
   integral Hodge class, including the hyperplane-square/plane-coordinate
   correction. Only then may the conditional arithmetic endpoint imply
   cycle-class surjectivity.
6. **End-to-end theorem and audit.** Assemble the preceding results into
   the stated finite-case theorem. Audit the theorem's complete imported
   dependency closure and theorem parameters; a successful Lean compile
   alone is not evidence that the geometric hypotheses were proved.

## Lean development order

Keep each bridge separate so assumptions cannot be mistaken for results:

- `lean/HodgeConjecture/HodgeAnnihilatorArithmetic.lean`: standalone,
  Mathlib-free exact Bezout arithmetic for the sextic multiplier. The
  repository pins Lean 4.35.0; from its root run
  `lake env lean lean/HodgeConjecture/HodgeAnnihilatorArithmetic.lean`.
  The current axiom audit reports only Lean's standard `propext` and
  `Quot.sound`. This is an arithmetic milestone, not a geometric theorem or
  an actual-cycle instantiation.
- `lean/HodgeConjecture/HodgeAnnihilatorClosure.lean`: the next, abstract group-theoretic
  step, proving that the determinant and annihilator images force an
  additive subgroup to be all of the group. It imports Mathlib 4.35.0.
  From the repository root, run `lake exe cache get` for precompiled
  Mathlib artifacts, then `lake build`. If the Mathlib cache is unavailable,
  `lake build` can compile the required imports from source. Its current
  axiom audit reports only `propext`, `Classical.choice`, and `Quot.sound`.
  This still assumes the determinant-residue and annihilator hypotheses; it
  does not prove that they hold for actual geometric cycles.
- `HodgeFermatBetti`: actual space, singular groups, integral presentation,
  Pham basis, and UCT comparison.
- `HodgeFermatCycles`: actual cycle objects, cycle classes, orientations,
  and rational-equivalence invariance.
- `HodgeEvaluationBinding`: exact source descriptors and proofs that each
  certified matrix entry is the corresponding geometric evaluation.
- `HodgeMinorAssembly`: complete two-prime replay, joined from individually
  audited shards.
- `HodgeFourierGeometry`: actual automorphism action, Hodge-lattice profile,
  integer annihilator, and plane-coordinate correction.
- `HodgeSexticSurjectivity`: the final theorem, importing only proved
  bridges and the completed certificate.

Do not use `axiom`, `sorry`, or unqualified computational shortcuts to fill
these gates. For every proposed endpoint, inspect its assumptions and run
`#print axioms EndpointName`; retain the exact Lean/Mathlib versions,
source hashes, dependency hashes, compiler output, and per-declaration
axiom audit with the result.

## Evidence and scope

The public [WST Hodge lab status](https://github.com/theblobinc/Witness-State-Theory/blob/main/labs/wst-hodge-lab/docs/RESEARCH_STATUS.md)
and [proof-obligations map](https://github.com/theblobinc/Witness-State-Theory/blob/main/labs/wst-hodge-lab/docs/proof-obligations.md)
report substantial qualified topology and conditional arithmetic, while
explicitly leaving the actual geometric identification and full theorem
outstanding. Treat their counts as dated, source-bound snapshots, not as a
proof of this repository's target.

The standalone arithmetic module re-derives a small part of the strategy
documented in the WST lab's
[`HodgePrimeAnnihilatorArithmetic.lean`](https://github.com/theblobinc/Witness-State-Theory/blob/main/labs/wst-hodge-lab/lean/HodgePrimeAnnihilatorArithmetic.lean).
It is intentionally independent of that repository and has no Mathlib
dependency.

The LeftToSolve agent brief and the two `rationalhodge` links could not be
retrieved in the current session. Reconcile those sources before claiming
that this roadmap covers their entire proof plan.
