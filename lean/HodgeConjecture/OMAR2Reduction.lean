module

public import Lean
public import Lean.Elab.Tactic.Omega

public section

/-!
The generic support-descent core of the OMA R2 reduction. A state packages
one variety and one cycle; `support` records support bounded by a dimension
that is independent of the cycle dimension. An OMA instantiation must still
provide the geometric H1/H2/H3 and boundary-case results.
-/
namespace HodgeConjecture.OMAR2

/-- Data needed to run the R2 support-lowering argument for one fixed target. -/
structure R2System where
  State : Nat → Nat → Nat → Type
  HodgeCycle : ∀ n d k, State n d k → Prop
  Cycle : ∀ n d k, State n d k → Prop
  hodgeCycle_is_cycle : ∀ n d k (x : State n d k),
    HodgeCycle n d k x → Cycle n d k x
  Supports : ∀ n d k, State n d k → Nat → Prop
  zero_case : ∀ n d (x : State n d 0), HodgeCycle n d 0 x → Supports n d 0 x 0
  top_case : ∀ n d k (x : State n d k), HodgeCycle n d k x → Supports n d k x d
  H1 : ∀ n d k (x : State n d k), k + 1 ≤ d →
    HodgeCycle n d k x → Supports n d k x (k + 1) → Supports n d k x k
  H2 : ∀ n d k (x : State n d k), 1 ≤ k → 2 * k < d →
    Cycle n d k x → Supports n d k x (2 * k)
  H3 : ∀ n d k j (x : State n d k), k + 1 ≤ j → j + 1 ≤ d →
    j + 1 ≤ 2 * k → HodgeCycle n d k x →
      Supports n d k x (j + 1) → Supports n d k x j

/--
The case split and finite dimension descent from the R2 obligations to the
target support bound `k`. This proves no geometric H1/H2/H3 obligations.
-/
theorem target_of_R2 (S : R2System) :
    ∀ n d k (x : S.State n d k), k ≤ d →
      S.HodgeCycle n d k x → S.Supports n d k x k := by
  intro n d k x hkd hx
  by_cases hk0 : k = 0
  · subst k
    exact S.zero_case n d x hx
  by_cases hkd_eq : k = d
  · subst k
    exact S.top_case n d d x hx
  have hk_lt_d : k < d := Nat.lt_of_le_of_ne hkd hkd_eq
  have step :
      ∀ i j : Nat, j = k + 1 + i → j ≤ d → j ≤ 2 * k →
        S.Supports n d k x j → S.Supports n d k x (k + 1) := by
    intro i
    induction i with
    | zero =>
        intro j hj _ _ hs
        have hj' : j = k + 1 := by omega
        simpa [hj'] using hs
    | succ i ih =>
        intro j hj hjd hj2 hs
        have hj' : j = (k + 1 + i) + 1 := by omega
        subst j
        apply ih (k + 1 + i) rfl (by omega) (by omega)
        exact S.H3 n d k (k + 1 + i) x (by omega) hjd hj2 hx hs
  have hs_k1 : S.Supports n d k x (k + 1) := by
    by_cases hlow : 2 * k < d
    · apply step (k - 1) (2 * k) (by omega) (by omega) (by omega)
      exact S.H2 n d k x (by omega) hlow (S.hodgeCycle_is_cycle n d k x hx)
    · apply step (d - (k + 1)) d (by omega) (by omega) (by omega)
      exact S.top_case n d k x hx
  exact S.H1 n d k x (by omega) hx hs_k1

end HodgeConjecture.OMAR2
