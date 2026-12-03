import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Representation_forall_apply_eq_one_of_normal_isPGroup_of_isSimple

set_option autoImplicit false
universe u
open Module
open scoped IntermediateField Pointwise

set_option maxHeartbeats 1600000 in
theorem solution
    {p : ℕ} [Fact p.Prime] {k : Type*} [Field k] [Finite k] [CharP k p]
    {Δ : Type*} [Group Δ] [Finite Δ] {V : Type*} [AddCommGroup V] [Module k V] [FiniteDimensional k V]
    (ρ : Representation k Δ V) (hV : Module.finrank k V ≠ 0)
    (hsimple : ∀ W : Submodule k V, (∀ (d : Δ) (v : V), v ∈ W → ρ d v ∈ W) → W = ⊥ ∨ W = ⊤)
    (P : Subgroup Δ) [P.Normal] (hP : IsPGroup p P) :
    ∀ x ∈ P, ρ x = 1 := by
  classical

  let W : Submodule k V :=
    { carrier := {v | ∀ x : P, ρ x v = v}
      zero_mem' := fun x => map_zero _
      add_mem' := fun {a b} ha hb x => by rw [map_add, ha x, hb x]
      smul_mem' := fun c {a} ha x => by rw [map_smul, ha x] }
  have hWmem : ∀ v, v ∈ W ↔ ∀ x : P, ρ x v = v := fun _ => Iff.rfl
  have hWstab : ∀ (d : Δ) (v : V), v ∈ W → ρ d v ∈ W := by
    intro d v hv
    rw [hWmem] at hv ⊢
    intro x

    have hmem : d⁻¹ * (x : Δ) * d ∈ P := by
      have := ‹P.Normal›.conj_mem (x : Δ) x.2 d⁻¹
      simpa using this
    have := hv ⟨_, hmem⟩

    calc ρ x (ρ d v) = ρ d (ρ (d⁻¹ * x * d) v) := by
            rw [← Module.End.mul_apply, ← map_mul, ← Module.End.mul_apply, ← map_mul]
            congr 2; group
      _ = ρ d v := by rw [this]

  haveI : Finite V := Module.finite_of_finite k
  letI : MulAction P V := MulAction.compHom V ((ρ : Δ →* Module.End k V).comp P.subtype)
  have hsmul : ∀ (x : P) (v : V), x • v = ρ x v := fun _ _ => rfl
  have hmod := hP.card_modEq_card_fixedPoints V

  have hcardV : Nat.card V ≡ 0 [MOD p] := by
    classical
    haveI : Fintype k := Fintype.ofFinite k
    haveI : Fintype V := Fintype.ofFinite V
    obtain ⟨n, hp, hk⟩ := FiniteField.card k p
    rw [Nat.card_eq_fintype_card, Module.card_eq_pow_finrank (K := k), hk, ← pow_mul, Nat.modEq_zero_iff_dvd]
    exact dvd_pow_self p (Nat.mul_ne_zero n.ne_zero hV)
  have hfix : Nat.card (MulAction.fixedPoints P V) ≡ 0 [MOD p] := hmod.symm.trans hcardV

  have hex : ∃ v : V, v ≠ 0 ∧ ∀ x : P, ρ x v = v := by
    by_contra hne
    push_neg at hne
    have hsub : ∀ v : MulAction.fixedPoints P V, v = ⟨0, fun x => by rw [hsmul, map_zero]⟩ := by
      rintro ⟨v, hv⟩
      by_contra h
      have hv0 : v ≠ 0 := fun h0 => h (Subtype.ext h0)
      obtain ⟨x, hx⟩ := hne v hv0
      exact hx (hv x)
    haveI : Subsingleton (MulAction.fixedPoints P V) := ⟨fun a b => by rw [hsub a, hsub b]⟩
    have h1 : Nat.card (MulAction.fixedPoints P V) = 1 := by
      rw [Nat.card_eq_one_iff_unique]
      exact ⟨inferInstance, ⟨⟨0, fun x => by rw [hsmul, map_zero]⟩⟩⟩
    rw [h1, Nat.modEq_zero_iff_dvd] at hfix
    exact (Fact.out : p.Prime).one_lt.ne' (Nat.dvd_one.mp hfix)
  obtain ⟨v, hv0, hv⟩ := hex
  have hWtop : W = ⊤ := by
    rcases hsimple W hWstab with h | h
    · exfalso
      have : v ∈ W := hv
      rw [h] at this
      exact hv0 ((Submodule.mem_bot k).mp this)
    · exact h
  intro x hx
  apply LinearMap.ext
  intro w
  have hw : w ∈ W := by rw [hWtop]; trivial
  exact hw ⟨x, hx⟩

end S_Representation_forall_apply_eq_one_of_normal_isPGroup_of_isSimple
end P2MW

-- merged from Theorems/Thm_Representation_forall_apply_eq_one_of_normal_isPGroup_of_isSimple.lean
section
set_option autoImplicit false
universe u
open Module
theorem Representation.forall_apply_eq_one_of_normal_isPGroup_of_isSimple
    {p : ℕ} [Fact p.Prime] {k : Type*} [Field k] [Finite k] [CharP k p]
    {Δ : Type*} [Group Δ] [Finite Δ] {V : Type*} [AddCommGroup V] [Module k V] [FiniteDimensional k V]
    (ρ : Representation k Δ V) (hV : Module.finrank k V ≠ 0)
    (hsimple : ∀ W : Submodule k V, (∀ (d : Δ) (v : V), v ∈ W → ρ d v ∈ W) → W = ⊥ ∨ W = ⊤)
    (P : Subgroup Δ) [P.Normal] (hP : IsPGroup p P) :
    ∀ x ∈ P, ρ x = 1 := by p2m_exact_reverting @_root_.P2MW.S_Representation_forall_apply_eq_one_of_normal_isPGroup_of_isSimple.solution

end
