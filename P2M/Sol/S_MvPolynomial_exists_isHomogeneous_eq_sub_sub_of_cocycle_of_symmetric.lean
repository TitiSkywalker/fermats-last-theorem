import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial.EulerIdentity
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MvPolynomial_exists_isHomogeneous_eq_sub_sub_of_cocycle_of_symmetric

set_option autoImplicit false

namespace S17CB

open MvPolynomial

variable {R : Type*} [CommRing R] {σ : Type*}

theorem pderiv_aeval [Fintype σ] {τ : Type*} (w : τ) (φ : σ → MvPolynomial τ R) (g : MvPolynomial σ R) :
    pderiv w (aeval φ g) = ∑ u : σ, pderiv w (φ u) * aeval φ (pderiv u g) := by
  classical
  induction g using MvPolynomial.induction_on with
  | C a => simp
  | add p q hp hq =>
    simp only [map_add, hp, hq, mul_add, Finset.sum_add_distrib]
  | mul_X q u₀ h =>
    have hX : ∀ u, aeval φ (pderiv u (q * X u₀)) =
        aeval φ q * (if u = u₀ then 1 else 0) + φ u₀ * aeval φ (pderiv u q) := by
      intro u
      rw [Derivation.leibniz, smul_eq_mul, smul_eq_mul, map_add, map_mul, map_mul, aeval_X, pderiv_X]
      by_cases hu : u = u₀
      · subst hu; simp
      · simp [Ne.symm hu, hu]
    simp_rw [hX, mul_add, Finset.sum_add_distrib, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ,
      if_true]
    rw [map_mul, aeval_X, Derivation.leibniz, smul_eq_mul, smul_eq_mul, h, Finset.mul_sum, mul_comm (aeval φ q)]
    congr 1
    exact Finset.sum_congr rfl fun u _ => by ring

variable [Fintype σ]

local notation "P1" => MvPolynomial σ R
local notation "P2" => MvPolynomial (σ ⊕ σ) R
local notation "P3" => MvPolynomial (σ ⊕ (σ ⊕ σ)) R

noncomputable def plus (q : MvPolynomial σ R) : MvPolynomial (σ ⊕ σ) R :=
  aeval (fun s => (X (Sum.inl s) + X (Sum.inr s) : MvPolynomial (σ ⊕ σ) R)) q

noncomputable def delta (q : MvPolynomial σ R) : MvPolynomial (σ ⊕ σ) R :=
  plus q - rename Sum.inl q - rename Sum.inr q

omit [Fintype σ] in
theorem delta_smul (c : R) (q : MvPolynomial σ R) : delta (c • q) = c • delta q := by
  simp only [delta, plus, map_smul, smul_sub]

omit [Fintype σ] in
theorem delta_sum {ι : Type*} (s : Finset ι) (q : ι → MvPolynomial σ R) :
    delta (∑ i ∈ s, q i) = ∑ i ∈ s, delta (q i) := by
  simp only [delta, plus, map_sum, Finset.sum_sub_distrib]

variable (R σ) in

noncomputable def φYZ : σ ⊕ σ → P3 :=
  Sum.elim (fun s => X (Sum.inr (Sum.inl s))) (fun s => X (Sum.inr (Sum.inr s)))
variable (R σ) in
noncomputable def φXYZ : σ ⊕ σ → P3 :=
  Sum.elim (fun s => X (Sum.inl s) + X (Sum.inr (Sum.inl s))) (fun s => X (Sum.inr (Sum.inr s)))
variable (R σ) in
noncomputable def φXYZ' : σ ⊕ σ → P3 :=
  Sum.elim (fun s => X (Sum.inl s)) (fun s => X (Sum.inr (Sum.inl s)) + X (Sum.inr (Sum.inr s)))
variable (R σ) in
noncomputable def φXY : σ ⊕ σ → P3 :=
  Sum.elim (fun s => X (Sum.inl s)) (fun s => X (Sum.inr (Sum.inl s)))

noncomputable def ev0 : P3 →ₐ[R] P2 :=
  aeval (Sum.elim (fun s => X (Sum.inl s)) (Sum.elim (fun s => X (Sum.inr s)) (fun _ => 0)))

noncomputable def gk (Γ : P2) (k : σ) : P1 := aeval (Sum.elim X (fun _ => (0 : P1))) (pderiv (Sum.inr k) Γ)

omit [Fintype σ] in
open Classical in

theorem pderiv_Z_φ (k : σ) :
    (∀ u, pderiv (Sum.inr (Sum.inr k)) (φYZ R σ u) = if u = Sum.inr k then 1 else 0) ∧
    (∀ u, pderiv (Sum.inr (Sum.inr k)) (φXYZ R σ u) = if u = Sum.inr k then 1 else 0) ∧
    (∀ u, pderiv (Sum.inr (Sum.inr k)) (φXYZ' R σ u) = if u = Sum.inr k then 1 else 0) ∧
    (∀ u, pderiv (Sum.inr (Sum.inr k)) (φXY R σ u) = 0) := by
  classical
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rintro (s | s) <;>
    simp [φYZ, φXYZ, φXYZ', φXY, pderiv_X, Pi.single_apply, eq_comm]

theorem pderiv_inr_eq (Γ : P2)
    (hcoc : aeval (φYZ R σ) Γ - aeval (φXYZ R σ) Γ + aeval (φXYZ' R σ) Γ - aeval (φXY R σ) Γ = 0) (k : σ) :
    pderiv (Sum.inr k) Γ = plus (gk Γ k) - rename Sum.inr (gk Γ k) := by
  classical
  obtain ⟨h1, h2, h3, h4⟩ := pderiv_Z_φ (R := R) (σ := σ) k
  have key := congrArg (fun P => ev0 (pderiv (Sum.inr (Sum.inr k)) P)) hcoc
  simp only [map_sub, map_add, map_zero, pderiv_aeval, h1, h2, h3, h4, zero_mul, Finset.sum_const_zero,
    ite_mul, one_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true] at key
  have f1 : (fun u => ev0 (φYZ R σ u)) = fun u => rename Sum.inr (Sum.elim X (fun _ => (0 : P1)) u) := by
    funext u; rcases u with s | s <;> simp [ev0, φYZ]
  have f2 : (fun u => ev0 (φXYZ R σ u)) =
      fun u => aeval (fun s => (X (Sum.inl s) + X (Sum.inr s) : P2)) (Sum.elim X (fun _ => (0 : P1)) u) := by
    funext u; rcases u with s | s <;> simp [ev0, φXYZ]
  have f3 : (fun u => ev0 (φXYZ' R σ u)) = fun u => (X u : P2) := by
    funext u; rcases u with s | s <;> simp [ev0, φXYZ']
  have e1 : ev0 (aeval (φYZ R σ) (pderiv (Sum.inr k) Γ)) = rename Sum.inr (gk Γ k) := by
    rw [comp_aeval_apply, f1, gk]
    exact (comp_aeval_apply _ (rename Sum.inr) _).symm
  have e2 : ev0 (aeval (φXYZ R σ) (pderiv (Sum.inr k) Γ)) = plus (gk Γ k) := by
    rw [comp_aeval_apply, f2, gk, plus]
    exact (comp_aeval_apply _ (aeval _) _).symm
  have e3 : ev0 (aeval (φXYZ' R σ) (pderiv (Sum.inr k) Γ)) = pderiv (Sum.inr k) Γ := by
    rw [comp_aeval_apply, f3, aeval_X_left_apply]
  rw [e1, e2, e3, sub_zero] at key
  linear_combination key

theorem pderiv_inl_eq (Γ : P2) (hsymm : rename Sum.swap Γ = Γ)
    (hcoc : aeval (φYZ R σ) Γ - aeval (φXYZ R σ) Γ + aeval (φXYZ' R σ) Γ - aeval (φXY R σ) Γ = 0) (k : σ) :
    pderiv (Sum.inl k) Γ = plus (gk Γ k) - rename Sum.inl (gk Γ k) := by
  have h := pderiv_inr_eq Γ hcoc k
  have hsw : pderiv (Sum.inl k) Γ = rename Sum.swap (pderiv (Sum.inr k) Γ) := by
    conv_lhs => rw [← hsymm]
    exact pderiv_rename Sum.swap_leftInverse.injective (Sum.inr k) Γ
  have e1 : (fun s => rename Sum.swap (X (Sum.inl s) + X (Sum.inr s) : P2)) =
      fun s => (X (Sum.inl s) + X (Sum.inr s) : P2) := by
    funext s; simp [add_comm]
  rw [hsw, h, map_sub, rename_rename, plus, comp_aeval_apply, e1]
  rfl

theorem nsmul_eq_delta (n : ℕ) (Γ : P2) (hhom : Γ.IsHomogeneous n) (hsymm : rename Sum.swap Γ = Γ)
    (hcoc : aeval (φYZ R σ) Γ - aeval (φXYZ R σ) Γ + aeval (φXYZ' R σ) Γ - aeval (φXY R σ) Γ = 0) :
    n • Γ = delta (∑ s, X s * gk Γ s) := by
  have heuler := hhom.sum_X_mul_pderiv
  rw [Fintype.sum_sum_type] at heuler
  simp only [pderiv_inl_eq Γ hsymm hcoc, pderiv_inr_eq Γ hcoc] at heuler
  rw [← heuler, delta_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun s _ => ?_
  simp only [delta, plus, map_mul, aeval_X, rename_X]
  ring

theorem isHomogeneous_H (n : ℕ) (hn : n ≠ 0) (Γ : P2) (hhom : Γ.IsHomogeneous n) :
    (∑ s, X s * gk Γ s : P1).IsHomogeneous n := by
  refine IsHomogeneous.sum _ _ _ fun s _ => ?_
  have hg : (gk Γ s).IsHomogeneous (n - 1) := by
    have := (hhom.pderiv (i := Sum.inr s)).aeval (Sum.elim X (fun _ => (0 : P1))) (n := 1)
      (fun u => by
        rcases u with t | t
        · exact isHomogeneous_X R t
        · exact isHomogeneous_zero _ _ _)
    simpa [gk] using this
  have := (isHomogeneous_X R s).mul hg
  rwa [show 1 + (n - 1) = n by omega] at this

theorem main (n : ℕ) (hn : IsUnit (n : R)) (Γ : P2) (hhom : Γ.IsHomogeneous n)
    (hsymm : rename Sum.swap Γ = Γ)
    (hcoc : aeval (φYZ R σ) Γ - aeval (φXYZ R σ) Γ + aeval (φXYZ' R σ) Γ - aeval (φXY R σ) Γ = 0) :
    ∃ h : P1, h.IsHomogeneous n ∧ Γ = delta h := by
  classical
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact ⟨0, isHomogeneous_zero _ _ _, Subsingleton.elim _ _⟩
  have hn0 : n ≠ 0 := by
    rintro rfl
    have h0 : ¬ IsUnit (0 : R) := not_isUnit_zero
    exact h0 (by simpa using hn)
  refine ⟨((hn.unit⁻¹ : Rˣ) : R) • ∑ s, X s * gk Γ s, ?_, ?_⟩
  · exact (homogeneousSubmodule σ R n).smul_mem _ (isHomogeneous_H n hn0 Γ hhom)
  · rw [delta_smul, ← nsmul_eq_delta n Γ hhom hsymm hcoc, ← Nat.cast_smul_eq_nsmul R, smul_smul,
      IsUnit.val_inv_mul, one_smul]

end S17CB

universe u v

theorem solution
    {R : Type u} [CommRing R] {σ : Type v} [Finite σ] (n : ℕ) (hn : IsUnit (n : R))
    (Γ : MvPolynomial (σ ⊕ σ) R) (hhom : Γ.IsHomogeneous n)
    (hsymm : MvPolynomial.rename Sum.swap Γ = Γ)
    (hcoc :
      MvPolynomial.aeval (Sum.elim (fun s => (MvPolynomial.X (Sum.inr (Sum.inl s)) : MvPolynomial (σ ⊕ (σ ⊕ σ)) R))
          (fun s => MvPolynomial.X (Sum.inr (Sum.inr s)))) Γ
        - MvPolynomial.aeval (Sum.elim (fun s => (MvPolynomial.X (Sum.inl s) + MvPolynomial.X (Sum.inr (Sum.inl s)) :
            MvPolynomial (σ ⊕ (σ ⊕ σ)) R)) (fun s => MvPolynomial.X (Sum.inr (Sum.inr s)))) Γ
        + MvPolynomial.aeval (Sum.elim (fun s => (MvPolynomial.X (Sum.inl s) : MvPolynomial (σ ⊕ (σ ⊕ σ)) R))
            (fun s => MvPolynomial.X (Sum.inr (Sum.inl s)) + MvPolynomial.X (Sum.inr (Sum.inr s)))) Γ
        - MvPolynomial.aeval (Sum.elim (fun s => (MvPolynomial.X (Sum.inl s) : MvPolynomial (σ ⊕ (σ ⊕ σ)) R))
            (fun s => MvPolynomial.X (Sum.inr (Sum.inl s)))) Γ = 0) :
    ∃ h : MvPolynomial σ R, h.IsHomogeneous n ∧
      Γ = MvPolynomial.aeval (fun s => (MvPolynomial.X (Sum.inl s) + MvPolynomial.X (Sum.inr s) : MvPolynomial (σ ⊕ σ) R)) h
        - MvPolynomial.rename Sum.inl h - MvPolynomial.rename Sum.inr h := by
  cases nonempty_fintype σ
  exact S17CB.main n hn Γ hhom hsymm hcoc

end S_MvPolynomial_exists_isHomogeneous_eq_sub_sub_of_cocycle_of_symmetric
end P2MW

-- merged from Theorems/Thm_MvPolynomial_exists_isHomogeneous_eq_sub_sub_of_cocycle_of_symmetric.lean
section
set_option autoImplicit false

universe u v

theorem MvPolynomial.exists_isHomogeneous_eq_sub_sub_of_cocycle_of_symmetric
    {R : Type u} [CommRing R] {σ : Type v} [Finite σ] (n : ℕ) (hn : IsUnit (n : R))
    (Γ : MvPolynomial (σ ⊕ σ) R) (hhom : Γ.IsHomogeneous n)
    (hsymm : MvPolynomial.rename Sum.swap Γ = Γ)
    (hcoc :
      MvPolynomial.aeval (Sum.elim (fun s => (MvPolynomial.X (Sum.inr (Sum.inl s)) : MvPolynomial (σ ⊕ (σ ⊕ σ)) R))
          (fun s => MvPolynomial.X (Sum.inr (Sum.inr s)))) Γ
        - MvPolynomial.aeval (Sum.elim (fun s => (MvPolynomial.X (Sum.inl s) + MvPolynomial.X (Sum.inr (Sum.inl s)) :
            MvPolynomial (σ ⊕ (σ ⊕ σ)) R)) (fun s => MvPolynomial.X (Sum.inr (Sum.inr s)))) Γ
        + MvPolynomial.aeval (Sum.elim (fun s => (MvPolynomial.X (Sum.inl s) : MvPolynomial (σ ⊕ (σ ⊕ σ)) R))
            (fun s => MvPolynomial.X (Sum.inr (Sum.inl s)) + MvPolynomial.X (Sum.inr (Sum.inr s)))) Γ
        - MvPolynomial.aeval (Sum.elim (fun s => (MvPolynomial.X (Sum.inl s) : MvPolynomial (σ ⊕ (σ ⊕ σ)) R))
            (fun s => MvPolynomial.X (Sum.inr (Sum.inl s)))) Γ = 0) :
    ∃ h : MvPolynomial σ R, h.IsHomogeneous n ∧
      Γ = MvPolynomial.aeval (fun s => (MvPolynomial.X (Sum.inl s) + MvPolynomial.X (Sum.inr s) : MvPolynomial (σ ⊕ σ) R)) h
        - MvPolynomial.rename Sum.inl h - MvPolynomial.rename Sum.inr h := by p2m_exact_reverting @_root_.P2MW.S_MvPolynomial_exists_isHomogeneous_eq_sub_sub_of_cocycle_of_symmetric.solution

end
