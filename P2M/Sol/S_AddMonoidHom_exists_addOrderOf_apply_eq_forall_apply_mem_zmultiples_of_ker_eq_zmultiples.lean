import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AddMonoidHom_exists_addOrderOf_apply_eq_forall_apply_mem_zmultiples_of_ker_eq_zmultiples

set_option autoImplicit false

namespace DualGen

theorem exists_compl {N : ℕ} [NeZero N] (v : ZMod N × ZMod N) (hv : addOrderOf v = N) :
    ∃ w : ZMod N × ZMod N, (∀ x : ZMod N × ZMod N, ∃ m n : ℤ, x = m • v + n • w) ∧
      ∀ k m : ℤ, k • v = m • w → (m : ZMod N) = 0 := by

  set a₀ : ℤ := (v.1.val : ℤ) with ha₀
  set b₀ : ℤ := (v.2.val : ℤ) + N with hb₀
  have hb₀ne : b₀ ≠ 0 := by
    have : (0 : ℤ) < N := by exact_mod_cast NeZero.pos N
    positivity
  have hg : 0 < Int.gcd a₀ b₀ := Int.gcd_pos_iff.2 (Or.inr hb₀ne)
  set g : ℕ := Int.gcd a₀ b₀ with hgdef
  set a' : ℤ := a₀ / g with ha'def
  set b' : ℤ := b₀ / g with hb'def
  have ha' : a' * g = a₀ := Int.ediv_mul_cancel (Int.gcd_dvd_left _ _)
  have hb' : b' * g = b₀ := Int.ediv_mul_cancel (Int.gcd_dvd_right _ _)
  have hcop : Int.gcd a' b' = 1 := Int.gcd_div_gcd_div_gcd hg
  set s : ℤ := Int.gcdA a' b'
  set t : ℤ := Int.gcdB a' b'
  have hbez : a' * s + b' * t = 1 := by
    have h := Int.gcd_eq_gcd_ab a' b'
    rw [hcop] at h
    exact_mod_cast h.symm
  have hbezR : (a' : ZMod N) * s + (b' : ZMod N) * t = 1 := by
    exact_mod_cast congrArg (Int.cast : ℤ → ZMod N) hbez
  have hv1 : v.1 = (g : ZMod N) * (a' : ZMod N) := by
    have h1 : ((a₀ : ℤ) : ZMod N) = v.1 := by simp [ha₀]
    rw [← h1, ← ha']; push_cast; ring
  have hv2 : v.2 = (g : ZMod N) * (b' : ZMod N) := by
    have h2 : ((b₀ : ℤ) : ZMod N) = v.2 := by simp [hb₀]
    rw [← h2, ← hb']; push_cast; ring
  set u : ZMod N × ZMod N := ((a' : ZMod N), (b' : ZMod N)) with hu
  set w : ZMod N × ZMod N := (((-t : ℤ) : ZMod N), ((s : ℤ) : ZMod N)) with hw
  have hvu : v = (g : ℤ) • u := by
    ext <;> simp [hu, hv1, hv2, zsmul_eq_mul]

  have hNu : N • u = 0 := by
    ext <;> simp [hu, nsmul_eq_mul]
  have hle : AddSubgroup.zmultiples v ≤ AddSubgroup.zmultiples u :=
    AddSubgroup.zmultiples_le_of_mem (hvu ▸ AddSubgroup.zsmul_mem _ (AddSubgroup.mem_zmultiples u) _)
  have hcard : Nat.card (AddSubgroup.zmultiples u) ≤ Nat.card (AddSubgroup.zmultiples v) := by
    rw [Nat.card_zmultiples, Nat.card_zmultiples, hv]
    exact Nat.le_of_dvd (NeZero.pos N) (addOrderOf_dvd_of_nsmul_eq_zero hNu)
  have heq : AddSubgroup.zmultiples v = AddSubgroup.zmultiples u :=
    AddSubgroup.eq_of_le_of_card_ge hle hcard
  have humem : u ∈ AddSubgroup.zmultiples v := heq ▸ AddSubgroup.mem_zmultiples u
  obtain ⟨k₀, hk₀⟩ := AddSubgroup.mem_zmultiples_iff.1 humem
  refine ⟨w, fun x => ?_, fun k m hkm => ?_⟩
  ·
    obtain ⟨α, hα⟩ := ZMod.intCast_surjective (s * x.1 + t * x.2 : ZMod N)
    obtain ⟨β, hβ⟩ := ZMod.intCast_surjective (-b' * x.1 + a' * x.2 : ZMod N)
    refine ⟨α * k₀, β, ?_⟩
    rw [← smul_smul, hk₀, hu, hw, Prod.smul_mk, Prod.smul_mk, Prod.mk_add_mk]
    refine Prod.ext ?_ ?_
    · simp only [zsmul_eq_mul, hα, hβ]
      push_cast
      linear_combination (-x.1) * hbezR
    · simp only [zsmul_eq_mul, hα, hβ]
      linear_combination (-x.2) * hbezR
  ·
    rw [hvu, smul_smul, hu, hw, Prod.smul_mk, Prod.smul_mk, Prod.mk.injEq] at hkm
    obtain ⟨h1, h2⟩ := hkm
    simp only [zsmul_eq_mul] at h1 h2
    push_cast at h1 h2
    linear_combination (-(m : ZMod N)) * hbezR + (b' : ZMod N) * h1 - (a' : ZMod N) * h2

end DualGen

open DualGen in
theorem solution
    {A B : Type*} [AddCommGroup A] [AddCommGroup B] {N : ℕ} [NeZero N]
    (e : ZMod N × ZMod N ≃+ Submodule.torsionBy ℤ A N)
    (Q : A) (hQ : addOrderOf Q = N) (φ : A →+ B) (hφ : φ.ker = AddSubgroup.zmultiples Q) :
    ∃ R : A, N • R = 0 ∧ addOrderOf (φ R) = N ∧
      ∀ P : A, N • P = 0 → φ P ∈ AddSubgroup.zmultiples (φ R) := by
  classical
  have hQN : N • Q = 0 := hQ ▸ addOrderOf_nsmul_eq_zero Q
  have memT : ∀ P : A, P ∈ Submodule.torsionBy ℤ A N ↔ N • P = 0 := fun P => by
    rw [Submodule.mem_torsionBy_iff, natCast_zsmul]
  let ι : ZMod N × ZMod N →+ A :=
    (Submodule.torsionBy ℤ A N).subtype.toAddMonoidHom.comp e.toAddMonoidHom
  have hιapply : ∀ x, ι x = (e x : A) := fun _ => rfl
  have hι : Function.Injective ι := fun x y h => e.injective (Subtype.val_injective h)
  have hιN : ∀ x, N • ι x = 0 := fun x => (memT _).1 (e x).2
  have hιsurj : ∀ P : A, N • P = 0 → ∃ x, ι x = P := fun P hP =>
    ⟨e.symm ⟨P, (memT P).2 hP⟩, by rw [hιapply, AddEquiv.apply_symm_apply]⟩
  obtain ⟨v, hvQ⟩ := hιsurj Q hQN
  have hvord : addOrderOf v = N := by rw [← addOrderOf_injective ι hι v, hvQ, hQ]
  obtain ⟨w, hspan, hindep⟩ := exists_compl v hvord
  have hφQ : φ Q = 0 := by
    rw [← AddMonoidHom.mem_ker, hφ]; exact AddSubgroup.mem_zmultiples Q
  refine ⟨ι w, hιN w, ?_, ?_⟩
  · refine Nat.dvd_antisymm (addOrderOf_dvd_of_nsmul_eq_zero ?_) ?_
    · rw [← map_nsmul, hιN, map_zero]
    · set m := addOrderOf (φ (ι w)) with hm
      have h1 : φ (m • ι w) = 0 := by rw [map_nsmul]; exact addOrderOf_nsmul_eq_zero _
      rw [← AddMonoidHom.mem_ker, hφ, AddSubgroup.mem_zmultiples_iff] at h1
      obtain ⟨k, hk⟩ := h1
      have h2 : ι (k • v) = ι ((m : ℤ) • w) := by
        rw [map_zsmul, map_zsmul, hvQ, hk, natCast_zsmul]
      have h3 := hindep k m (hι h2)
      rw [Int.cast_natCast] at h3
      exact (CharP.cast_eq_zero_iff (ZMod N) N m).1 h3
  · intro P hP
    obtain ⟨x, rfl⟩ := hιsurj P hP
    obtain ⟨m, n, rfl⟩ := hspan x
    rw [map_add, map_zsmul, map_zsmul, hvQ, map_add, map_zsmul, map_zsmul, hφQ, smul_zero, zero_add]
    exact AddSubgroup.zsmul_mem _ (AddSubgroup.mem_zmultiples _) n

end S_AddMonoidHom_exists_addOrderOf_apply_eq_forall_apply_mem_zmultiples_of_ker_eq_zmultiples
end P2MW

-- merged from Theorems/Thm_AddMonoidHom_exists_addOrderOf_apply_eq_forall_apply_mem_zmultiples_of_ker_eq_zmultiples.lean
section
theorem AddMonoidHom.exists_addOrderOf_apply_eq_forall_apply_mem_zmultiples_of_ker_eq_zmultiples
    {A B : Type*} [AddCommGroup A] [AddCommGroup B] {N : ℕ} [NeZero N]
    (e : ZMod N × ZMod N ≃+ Submodule.torsionBy ℤ A N)
    (Q : A) (hQ : addOrderOf Q = N) (φ : A →+ B) (hφ : φ.ker = AddSubgroup.zmultiples Q) :
    ∃ R : A, N • R = 0 ∧ addOrderOf (φ R) = N ∧
      ∀ P : A, N • P = 0 → φ P ∈ AddSubgroup.zmultiples (φ R) := by p2m_exact_reverting @_root_.P2MW.S_AddMonoidHom_exists_addOrderOf_apply_eq_forall_apply_mem_zmultiples_of_ker_eq_zmultiples.solution

end
