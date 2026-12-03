import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Irreducible
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ModCases
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_GaloisRep_Residual
import Theorems.Thm_ResidualGaloisRep_isAbsolutelyIrreducible_iff_span_eq_top
import Theorems.Thm_ResidualGaloisRep_IsAbsolutelyIrreducible_baseChangeAlong
namespace P2MW.S_ResidualGaloisRep_isAbsolutelyIrreducible_of_isAbsolutelyIrreducible_of_trace_eq

set_option autoImplicit false

namespace TrIrrAsm

open Module LinearMap

section Core

variable {K : Type} [Field K] {G : Type} [Group G]

noncomputable def comb {V : Type} [AddCommGroup V] [Module K V] (ρ : G →* Module.End K V)
    (c : G →₀ K) : Module.End K V :=
  c.sum fun g a => a • ρ g

theorem comb_eq_sum {V : Type} [AddCommGroup V] [Module K V] (ρ : G →* Module.End K V)
    (c : G →₀ K) : comb ρ c = ∑ g ∈ c.support, c g • ρ g := rfl

theorem trace_comb_mul_comb {V : Type} [AddCommGroup V] [Module K V]
    (ρ : G →* Module.End K V) (c d : G →₀ K) :
    trace K V (comb ρ c * comb ρ d) =
      ∑ g ∈ c.support, ∑ h ∈ d.support, (c g * d h) * trace K V (ρ (g * h)) := by
  rw [comb_eq_sum, comb_eq_sum, Finset.sum_mul_sum, map_sum]
  refine Finset.sum_congr rfl fun g _ => ?_
  rw [map_sum]
  refine Finset.sum_congr rfl fun h _ => ?_
  rw [smul_mul_smul_comm, ← map_mul, map_smul, smul_eq_mul]

theorem trace_comb {V : Type} [AddCommGroup V] [Module K V]
    (ρ : G →* Module.End K V) (c : G →₀ K) :
    trace K V (comb ρ c) = ∑ g ∈ c.support, c g * trace K V (ρ g) := by
  rw [comb_eq_sum, map_sum]
  refine Finset.sum_congr rfl fun g _ => ?_
  rw [map_smul, smul_eq_mul]

variable {V₁ V₂ : Type} [AddCommGroup V₁] [Module K V₁] [AddCommGroup V₂] [Module K V₂]

theorem trace_two (M : Matrix (Fin 2) (Fin 2) K) : M.trace = M 0 0 + M 1 1 :=
  Matrix.trace_fin_two M

theorem mul_diag_of_lowerLeft_eq_zero (M N : Matrix (Fin 2) (Fin 2) K) (hM : M 1 0 = 0)
    (hN : N 1 0 = 0) : (M * N) 0 0 = M 0 0 * N 0 0 ∧ (M * N) 1 1 = M 1 1 * N 1 1 := by
  constructor
  · rw [Matrix.mul_apply, Fin.sum_univ_two, hN, mul_zero, add_zero]
  · rw [Matrix.mul_apply, Fin.sum_univ_two, hM, zero_mul, zero_add]

theorem false_of_stable [FiniteDimensional K V₁] [FiniteDimensional K V₂]
    (h₁ : finrank K V₁ = 2) (h₂ : finrank K V₂ = 2)
    (ρ₁ : G →* Module.End K V₁) (ρ₂ : G →* Module.End K V₂)
    (hspan : Submodule.span K (Set.range ρ₁) = ⊤)
    (htr : ∀ g : G, trace K V₁ (ρ₁ g) = trace K V₂ (ρ₂ g))
    (W : Submodule K V₂) (hW : ∀ g : G, ∀ x ∈ W, ρ₂ g x ∈ W) (hbot : W ≠ ⊥) (htop : W ≠ ⊤) :
    False := by
  classical

  obtain ⟨w, hwW, hw0⟩ := (Submodule.ne_bot_iff W).mp hbot
  have hspanle : (K ∙ w) ≤ W := (Submodule.span_singleton_le_iff_mem w W).mpr hwW
  have hWlt : finrank K W < 2 := h₂ ▸ Submodule.finrank_lt htop
  have hline1 : finrank K (K ∙ w) = 1 := finrank_span_singleton hw0
  have hWeq : (K ∙ w) = W :=
    Submodule.eq_of_le_of_finrank_le hspanle (by omega)
  have hline : ∀ g : G, ∃ a : K, a • w = ρ₂ g w := fun g =>
    Submodule.mem_span_singleton.mp (hWeq ▸ hW g w hwW)

  have hex : ∃ v : V₂, v ∉ (K ∙ w) := by
    by_contra hcon
    push Not at hcon
    apply htop
    rw [← hWeq]
    exact Submodule.eq_top_iff'.mpr hcon
  obtain ⟨v, hv⟩ := hex
  have hli : LinearIndependent K ![w, v] := by
    rw [LinearIndependent.pair_iff]
    intro s t hst
    by_cases ht : t = 0
    · subst ht
      rw [zero_smul, add_zero] at hst
      exact ⟨(smul_eq_zero.mp hst).resolve_right hw0, rfl⟩
    · exfalso
      apply hv
      have hv' : v = (-(t⁻¹ * s)) • w := by
        have : t • v = -(s • w) := eq_neg_of_add_eq_zero_right hst
        calc v = t⁻¹ • (t • v) := by rw [smul_smul, inv_mul_cancel₀ ht, one_smul]
          _ = (-(t⁻¹ * s)) • w := by rw [this, smul_neg, smul_smul, neg_smul]
      rw [hv']
      exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self w)
  have hcard : Fintype.card (Fin 2) = finrank K V₂ := by rw [Fintype.card_fin, h₂]
  let b₂ : Basis (Fin 2) K V₂ := basisOfLinearIndependentOfCardEqFinrank hli hcard
  have hb₂0 : b₂ 0 = w := by
    simp [b₂, coe_basisOfLinearIndependentOfCardEqFinrank]

  have hll : ∀ g : G, LinearMap.toMatrix b₂ b₂ (ρ₂ g) 1 0 = 0 := by
    intro g
    obtain ⟨a, ha⟩ := hline g
    rw [LinearMap.toMatrix_apply, hb₂0, ← ha, map_smul, Finsupp.smul_apply, ← hb₂0,
      b₂.repr_self, Finsupp.single_eq_of_ne (by decide), smul_zero]
  have hllc : ∀ c : G →₀ K, LinearMap.toMatrix b₂ b₂ (comb ρ₂ c) 1 0 = 0 := by
    intro c
    rw [comb_eq_sum, map_sum, Matrix.sum_apply]
    refine Finset.sum_eq_zero fun g _ => ?_
    rw [map_smul, Matrix.smul_apply, hll g, smul_zero]

  have htrM : ∀ f : Module.End K V₂, trace K V₂ f =
      LinearMap.toMatrix b₂ b₂ f 0 0 + LinearMap.toMatrix b₂ b₂ f 1 1 := by
    intro f
    rw [LinearMap.trace_eq_matrix_trace K b₂, trace_two]

  let b₁ : Basis (Fin 2) K V₁ := Module.finBasisOfFinrankEq K V₁ h₁
  let E12 : Matrix (Fin 2) (Fin 2) K := !![0, 1; 0, 0]
  let E21 : Matrix (Fin 2) (Fin 2) K := !![0, 0; 1, 0]
  let P : Module.End K V₁ := Matrix.toLin b₁ b₁ E12
  let Q : Module.End K V₁ := Matrix.toLin b₁ b₁ E21
  have hPmem : P ∈ Submodule.span K (Set.range ρ₁) := by rw [hspan]; exact Submodule.mem_top
  have hQmem : Q ∈ Submodule.span K (Set.range ρ₁) := by rw [hspan]; exact Submodule.mem_top
  obtain ⟨c, hc⟩ := Finsupp.mem_span_range_iff_exists_finsupp.mp hPmem
  obtain ⟨d, hd⟩ := Finsupp.mem_span_range_iff_exists_finsupp.mp hQmem
  have hcP : comb ρ₁ c = P := hc
  have hdQ : comb ρ₁ d = Q := hd
  have htrP : trace K V₁ P = 0 := by
    rw [LinearMap.trace_eq_matrix_trace K b₁, LinearMap.toMatrix_toLin, trace_two]
    simp [E12]
  have htrQ : trace K V₁ Q = 0 := by
    rw [LinearMap.trace_eq_matrix_trace K b₁, LinearMap.toMatrix_toLin, trace_two]
    simp [E21]
  have htrPP : trace K V₁ (P * P) = 0 := by
    have : P * P = Matrix.toLin b₁ b₁ (E12 * E12) := (Matrix.toLin_mul b₁ b₁ b₁ E12 E12).symm
    rw [this, LinearMap.trace_eq_matrix_trace K b₁, LinearMap.toMatrix_toLin, trace_two]
    simp [E12, Matrix.mul_apply, Fin.sum_univ_two]
  have htrPQ : trace K V₁ (P * Q) = 1 := by
    have : P * Q = Matrix.toLin b₁ b₁ (E12 * E21) := (Matrix.toLin_mul b₁ b₁ b₁ E12 E21).symm
    rw [this, LinearMap.trace_eq_matrix_trace K b₁, LinearMap.toMatrix_toLin, trace_two]
    simp [E12, E21, Matrix.mul_apply, Fin.sum_univ_two]

  have htr1 : ∀ e : G →₀ K, trace K V₁ (comb ρ₁ e) = trace K V₂ (comb ρ₂ e) := by
    intro e
    rw [trace_comb, trace_comb]
    exact Finset.sum_congr rfl fun g _ => by rw [htr]
  have htr2 : ∀ e f : G →₀ K,
      trace K V₁ (comb ρ₁ e * comb ρ₁ f) = trace K V₂ (comb ρ₂ e * comb ρ₂ f) := by
    intro e f
    rw [trace_comb_mul_comb, trace_comb_mul_comb]
    exact Finset.sum_congr rfl fun g _ => Finset.sum_congr rfl fun h _ => by rw [htr]
  set M := LinearMap.toMatrix b₂ b₂ (comb ρ₂ c) with hM
  set N := LinearMap.toMatrix b₂ b₂ (comb ρ₂ d) with hN
  have hM10 : M 1 0 = 0 := hllc c
  have hN10 : N 1 0 = 0 := hllc d
  have e1 : M 0 0 + M 1 1 = 0 := by rw [hM, ← htrM, ← htr1, hcP, htrP]
  have e2 : N 0 0 + N 1 1 = 0 := by rw [hN, ← htrM, ← htr1, hdQ, htrQ]
  have e3 : M 0 0 * M 0 0 + M 1 1 * M 1 1 = 0 := by
    have h := htr2 c c
    rw [hcP, htrPP, htrM, LinearMap.toMatrix_mul] at h
    obtain ⟨h00, h11⟩ := mul_diag_of_lowerLeft_eq_zero M M hM10 hM10
    rw [← hM, h00, h11] at h
    exact h.symm
  have e4 : M 0 0 * N 0 0 + M 1 1 * N 1 1 = 1 := by
    have h := htr2 c d
    rw [hcP, hdQ, htrPQ, htrM, LinearMap.toMatrix_mul] at h
    obtain ⟨h00, h11⟩ := mul_diag_of_lowerLeft_eq_zero M N hM10 hN10
    rw [← hM, ← hN, h00, h11] at h
    exact h.symm

  set x := M 0 0
  set y := M 1 1
  set x' := N 0 0
  set y' := N 1 1
  have hy : y = -x := by linear_combination e1
  have hy' : y' = -x' := by linear_combination e2
  have h3 : 2 * x ^ 2 = 0 := by rw [hy] at e3; linear_combination e3
  have h4 : 2 * (x * x') = 1 := by rw [hy, hy'] at e4; linear_combination e4
  have h10 : (1 : K) = 0 := by
    calc (1 : K) = (2 * (x * x')) ^ 2 := by rw [h4]; ring
      _ = (2 * x ^ 2) * (2 * x' ^ 2) := by ring
      _ = 0 := by rw [h3]; ring
  exact one_ne_zero h10

end Core

end TrIrrAsm

open Module LinearMap TrIrrAsm in
theorem solution
    {k : Type} [Field k] (ρ₁ ρ₂ : ResidualGaloisRep k) (h₁ : ρ₁.IsAbsolutelyIrreducible)
    (htr : ∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ,
      trace k ρ₁.V (ρ₁.ρ σ) = trace k ρ₂.V (ρ₂.ρ σ)) :
    ρ₂.IsAbsolutelyIrreducible := by
  classical
  set K := AlgebraicClosure k

  set ρ₁' : ResidualGaloisRep K := ρ₁.baseChangeAlong (algebraMap k K) with hρ₁'
  have habs₁' : ρ₁'.IsAbsolutelyIrreducible := h₁.baseChangeAlong _
  have hspan : Submodule.span K (Set.range ⇑ρ₁'.ρ) = ⊤ :=
    (ResidualGaloisRep.isAbsolutelyIrreducible_iff_span_eq_top ρ₁').mp habs₁'
  have htr₁' : ∀ σ, trace K ρ₁'.V (ρ₁'.ρ σ) = algebraMap k K (trace k ρ₁.V (ρ₁.ρ σ)) := by
    intro σ
    letI : Algebra k K := (algebraMap k K).toAlgebra
    exact LinearMap.trace_baseChange (ρ₁.ρ σ) K

  set ρ₂' : ResidualGaloisRep K := ρ₂.baseChange K with hρ₂'
  have htr₂' : ∀ σ, trace K ρ₂'.V (ρ₂'.ρ σ) = algebraMap k K (trace k ρ₂.V (ρ₂.ρ σ)) := by
    intro σ
    exact LinearMap.trace_baseChange (ρ₂.ρ σ) K
  have htr' : ∀ σ, trace K ρ₁'.V (ρ₁'.ρ σ) = trace K ρ₂'.V (ρ₂'.ρ σ) := fun σ => by
    rw [htr₁', htr₂', htr]

  show ρ₂'.IsIrreducible
  intro W hW
  by_contra hcon
  push Not at hcon
  exact false_of_stable ρ₁'.finrank_eq ρ₂'.finrank_eq ρ₁'.ρ ρ₂'.ρ hspan htr' W hW hcon.1 hcon.2
