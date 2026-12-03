import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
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
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Submodule_natCard_quotient_eq_natCard_quotient_span_det

set_option autoImplicit false

namespace P2mIndexDetPID

open Module Submodule

variable {R : Type} [CommRing R] [IsDomain R]

theorem natCard_quotient_span_mul (a : R) {b : R} (hb : b ≠ 0) :
    Nat.card (R ⧸ Ideal.span ({a * b} : Set R)) =
      Nat.card (R ⧸ Ideal.span ({a} : Set R)) * Nat.card (R ⧸ Ideal.span ({b} : Set R)) := by
  classical

  set T : Ideal R := Ideal.span ({a * b} : Set R) with hT
  set S : Ideal R := Ideal.span ({b} : Set R) with hS
  have hTS : T ≤ S := by
    rw [hT, hS, Ideal.span_singleton_le_span_singleton]
    exact Dvd.intro_left a rfl
  have key := Submodule.card_quotient_mul_card_quotient (S.restrictScalars R) (T.restrictScalars R)
    (by simpa using hTS)

  let φ : R →ₗ[R] (R ⧸ T.restrictScalars R) :=
    LinearMap.toSpanSingleton R (R ⧸ T.restrictScalars R) (Submodule.Quotient.mk b)
  have hφ : ∀ x, φ x = (Submodule.Quotient.mk (x * b) : R ⧸ T.restrictScalars R) := by
    intro x
    change x • (Submodule.Quotient.mk b : R ⧸ T.restrictScalars R) = _
    rw [← Submodule.Quotient.mk_smul, smul_eq_mul]
  have hrange : LinearMap.range φ = (S.restrictScalars R).map (T.restrictScalars R).mkQ := by
    apply le_antisymm
    · rintro _ ⟨x, rfl⟩
      refine ⟨x * b, ?_, ?_⟩
      · change x * b ∈ S
        exact Ideal.mul_mem_left _ _ (Ideal.subset_span (Set.mem_singleton b))
      · rw [hφ]; rfl
    · rintro _ ⟨y, hy, rfl⟩
      change y ∈ S at hy
      rw [hS, Ideal.mem_span_singleton'] at hy
      obtain ⟨x, rfl⟩ := hy
      exact ⟨x, by rw [hφ]; rfl⟩
  have hker : LinearMap.ker φ = (Ideal.span ({a} : Set R)).restrictScalars R := by
    ext x
    rw [LinearMap.mem_ker, hφ, Submodule.Quotient.mk_eq_zero, Submodule.restrictScalars_mem,
      Submodule.restrictScalars_mem, hT, Ideal.mem_span_singleton', Ideal.mem_span_singleton']
    constructor
    · rintro ⟨y, hy⟩
      refine ⟨y, ?_⟩
      have : (y * a) * b = x * b := by rw [mul_assoc]; exact hy
      exact mul_right_cancel₀ hb this
    · rintro ⟨y, rfl⟩
      exact ⟨y, by ring⟩
  have e1 := φ.quotKerEquivRange
  have hcardS : Nat.card ((S.restrictScalars R).map (T.restrictScalars R).mkQ) =
      Nat.card (R ⧸ Ideal.span ({a} : Set R)) := by
    rw [← hrange, ← Nat.card_congr e1.toEquiv, hker]
    rfl
  rw [hcardS] at key

  have h1 : Nat.card (R ⧸ T.restrictScalars R) = Nat.card (R ⧸ T) := rfl
  have h2 : Nat.card (R ⧸ S.restrictScalars R) = Nat.card (R ⧸ S) := rfl
  rw [h1, h2] at key
  exact key.symm

theorem natCard_quotient_span_prod {ι : Type} (s : Finset ι) (a : ι → R)
    (ha : ∀ i ∈ s, a i ≠ 0) :
    Nat.card (R ⧸ Ideal.span ({∏ i ∈ s, a i} : Set R)) =
      ∏ i ∈ s, Nat.card (R ⧸ Ideal.span ({a i} : Set R)) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.prod_empty]
    rw [Ideal.span_singleton_one]
    haveI : Subsingleton (R ⧸ (⊤ : Ideal R)) := Ideal.Quotient.subsingleton_iff.mpr rfl
    exact Nat.card_of_subsingleton (0 : R ⧸ (⊤ : Ideal R))
  | insert i s hi ih =>
    rw [Finset.prod_insert hi, Finset.prod_insert hi]
    have hs : ∀ j ∈ s, a j ≠ 0 := fun j hj => ha j (Finset.mem_insert_of_mem hj)
    have hprod : ∏ j ∈ s, a j ≠ 0 := Finset.prod_ne_zero_iff.mpr hs
    rw [natCard_quotient_span_mul (a i) hprod, ih hs]

variable [IsPrincipalIdealRing R]
variable {M : Type} [AddCommGroup M] [Module R M]
variable {ι : Type} [Fintype ι] [DecidableEq ι]

theorem natCard_quotient_eq_natCard_quotient_span_det
    (b : Basis ι R M) (N : Submodule R M) (bN : Basis ι R N) :
    Nat.card (M ⧸ N) = Nat.card (R ⧸ Ideal.span ({b.det ((↑) ∘ bN)} : Set R)) := by
  classical
  haveI : Module.Free R M := Module.Free.of_basis b
  haveI : Module.Finite R M := Module.Finite.of_basis b
  have h : Module.finrank R N = Module.finrank R M := by
    rw [Module.finrank_eq_card_basis bN, Module.finrank_eq_card_basis b]
  let a := smithNormalFormCoeffs b h
  let b' := smithNormalFormTopBasis b h
  let ab := smithNormalFormBotBasis b h
  have ab_eq := smithNormalFormBotBasis_def b h

  have hMN : Nat.card (M ⧸ N) = ∏ i, Nat.card (R ⧸ Ideal.span ({a i} : Set R)) := by
    rw [Nat.card_congr (N.quotientEquivPiSpan b h).toEquiv, Nat.card_pi]

  let e : M ≃ₗ[R] N := b.equiv bN (Equiv.refl _)
  let e' : M ≃ₗ[R] N := b'.equiv ab (Equiv.refl _)
  let f : M →ₗ[R] M := N.subtype.comp (e' : M →ₗ[R] N)
  have hf : ∀ i, f (b' i) = a i • b' i := by
    intro i
    change ((b'.equiv ab (Equiv.refl _)) (b' i) : M) = _
    rw [b'.equiv_apply, Equiv.refl_apply]
    exact ab_eq i
  have hdetf : LinearMap.det f = ∏ i, a i := by
    rw [← LinearMap.det_toMatrix b']
    have : LinearMap.toMatrix b' b' f = Matrix.diagonal a := by
      ext i j
      rw [LinearMap.toMatrix_apply, hf, map_smul, b'.repr_self, Finsupp.smul_single, smul_eq_mul,
        mul_one]
      by_cases hij : i = j
      · subst hij; rw [Matrix.diagonal_apply_eq, Finsupp.single_eq_same]
      · rw [Matrix.diagonal_apply_ne _ hij, Finsupp.single_eq_of_ne hij]
    rw [this, Matrix.det_diagonal]
  have hdet1 : b.det ((↑) ∘ bN) = LinearMap.det (N.subtype ∘ₗ (e : M →ₗ[R] N)) := by
    have := Basis.det_comp_basis bN b N.subtype
    simpa [e] using this
  have hassoc : Associated (b.det ((↑) ∘ bN)) (∏ i, a i) := by
    rw [hdet1, ← hdetf]
    exact LinearMap.associated_det_comp_equiv N.subtype e e'
  have hspan : Ideal.span ({b.det ((↑) ∘ bN)} : Set R) = Ideal.span ({∏ i, a i} : Set R) :=
    Ideal.span_singleton_eq_span_singleton.mpr hassoc
  rw [hMN, hspan, natCard_quotient_span_prod Finset.univ a
    (fun i _ => smithNormalFormCoeffs_ne_zero b h i)]

end P2mIndexDetPID

theorem solution
    {R : Type} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
    {M : Type} [AddCommGroup M] [Module R M]
    {ι : Type} [Fintype ι] [DecidableEq ι]
    (b : Module.Basis ι R M) (N : Submodule R M) (bN : Module.Basis ι R N) :
    Nat.card (M ⧸ N) = Nat.card (R ⧸ Ideal.span ({b.det (fun i => (bN i : M))} : Set R)) :=
  P2mIndexDetPID.natCard_quotient_eq_natCard_quotient_span_det b N bN

end S_Submodule_natCard_quotient_eq_natCard_quotient_span_det
end P2MW

-- merged from Theorems/Thm_Submodule_natCard_quotient_eq_natCard_quotient_span_det.lean
section
set_option autoImplicit false

theorem Submodule.natCard_quotient_eq_natCard_quotient_span_det
    {R : Type} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
    {M : Type} [AddCommGroup M] [Module R M]
    {ι : Type} [Fintype ι] [DecidableEq ι]
    (b : Module.Basis ι R M) (N : Submodule R M) (bN : Module.Basis ι R N) :
    Nat.card (M ⧸ N) = Nat.card (R ⧸ Ideal.span ({b.det (fun i => (bN i : M))} : Set R)) := by p2m_exact_reverting @_root_.P2MW.S_Submodule_natCard_quotient_eq_natCard_quotient_span_det.solution

end
