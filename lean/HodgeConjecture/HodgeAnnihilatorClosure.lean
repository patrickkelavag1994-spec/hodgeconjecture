module

public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Subgroup.Basic
public import HodgeConjecture.HodgeAnnihilatorArithmetic

public section

/-!
The abstract additive-group closure step for the sextic arithmetic.

This theorem has no geometric content: it says that a subgroup containing the
images of multiplication by the two determinant factors and by 20,155,392 is
the whole group, provided the explicit Bezout hypotheses hold.
-/
namespace HodgeConjecture.Arithmetic

theorem closeFromBezout {A : Type*} [AddCommGroup A]
    (L : AddSubgroup A) (D2 D3 t2 t3 : Int)
    (hD2 : ∀ x : A, D2 • x ∈ L)
    (hD3 : ∀ x : A, D3 • x ∈ L)
    (hResidue2 : D2 = 1 - 2 * t2)
    (hResidue3 : D3 = 1 - 3 * t3 ∨ D3 = 2 - 3 * t3)
    (hAnnihilator : ∀ x : A, (20155392 : Int) • x ∈ L) :
    L = ⊤ := by
  obtain ⟨u, v, w, hBezout⟩ :=
    determinantBezout D2 D3 t2 t3 hResidue2 hResidue3
  apply top_unique
  intro x _
  have hsum :
      u • (D2 • x) + v • (D3 • x) +
        w • ((20155392 : Int) • x) ∈ L :=
    L.add_mem
      (L.add_mem (L.zsmul_mem (hD2 x) u) (L.zsmul_mem (hD3 x) v))
      (L.zsmul_mem (hAnnihilator x) w)
  have hcoeff : u * D2 + v * D3 + w * 20155392 = 1 := by
    calc
      u * D2 + v * D3 + w * 20155392 =
          D2 * u + D3 * v + 20155392 * w := by ac_rfl
      _ = 1 := hBezout
  have hsmul :
      u • (D2 • x) + v • (D3 • x) +
        w • ((20155392 : Int) • x) = x := by
    rw [← mul_zsmul x u D2, ← mul_zsmul x v D3,
      ← mul_zsmul x w 20155392,
      ← add_zsmul x (u * D2) (v * D3),
      ← add_zsmul x (u * D2 + v * D3) (w * 20155392),
      hcoeff, one_zsmul]
  rwa [hsmul] at hsum

#print axioms closeFromBezout

end HodgeConjecture.Arithmetic
