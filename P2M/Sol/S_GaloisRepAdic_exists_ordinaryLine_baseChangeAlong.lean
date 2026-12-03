import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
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
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.Algebra.Category.ModuleCat.Limits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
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
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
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
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ModCases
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
import Definitions.Def_GaloisRep_Adic
import P2M.Util
namespace P2MW.S_GaloisRepAdic_exists_ordinaryLine_baseChangeAlong

set_option autoImplicit false

namespace GaloisRepAdic
p2m_export "GaloisRepAdic" "baseChangeAlong ρ V"
namespace K7OrdinaryLineAux
p2m_open "GaloisRepAdic"

open TensorProduct

theorem mem_span_iff_repr_one_eq_zero {R V : Type} [CommRing R] [AddCommGroup V] [Module R V]
    (b : Module.Basis (Fin 2) R V) (v : V) : v ∈ R ∙ b 0 ↔ b.repr v 1 = 0 := by
  constructor
  · intro hv
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hv
    simp
  · intro hv
    have := b.sum_repr v
    rw [Fin.sum_univ_two, hv, zero_smul, add_zero] at this
    rw [← this]
    exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)

theorem forall_sub_smul_mem_span_iff {R V : Type} [CommRing R] [AddCommGroup V] [Module R V]
    (b : Module.Basis (Fin 2) R V) (M : Module.End R V) (z : R) :
    (∀ v, M v - z • v ∈ R ∙ b 0) ↔ b.repr (M (b 0)) 1 = 0 ∧ b.repr (M (b 1)) 1 = z := by
  simp_rw [mem_span_iff_repr_one_eq_zero b]
  constructor
  · intro h
    have h0 := h (b 0)
    have h1 := h (b 1)
    simp at h0 h1
    exact ⟨h0, sub_eq_zero.mp h1⟩
  · rintro ⟨h0, h1⟩ v
    have key : (Finsupp.lapply (1 : Fin 2) ∘ₗ b.repr.toLinearMap) ∘ₗ (M - z • LinearMap.id) = 0 := by
      apply b.ext
      refine Fin.forall_fin_two.mpr ⟨?_, ?_⟩
      · simp [h0]
      · simp [h1]
    have := LinearMap.congr_fun key v
    simpa using this

theorem basis_repr_baseChange_apply {A B V : Type} [CommRing A] [CommRing B] [Algebra A B]
    [AddCommGroup V] [Module A V] (b : Module.Basis (Fin 2) A V) (M : Module.End A V)
    (i j : Fin 2) :
    (Algebra.TensorProduct.basis B b).repr
        (M.baseChange B (Algebra.TensorProduct.basis B b j)) i =
      algebraMap A B (b.repr (M (b j)) i) := by
  rw [Algebra.TensorProduct.basis_apply, LinearMap.baseChange_tmul,
    Algebra.TensorProduct.basis_repr_tmul]
  simp

theorem baseChange_mem_span_of_mem_span {A B V : Type} [CommRing A] [CommRing B] [Algebra A B]
    [AddCommGroup V] [Module A V] (b : Module.Basis (Fin 2) A V) (M : Module.End A V)
    (hL : ∀ v ∈ A ∙ b 0, M v ∈ A ∙ b 0) :
    ∀ v ∈ B ∙ Algebra.TensorProduct.basis B b 0,
      M.baseChange B v ∈ B ∙ Algebra.TensorProduct.basis B b 0 := by
  intro v hv
  obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hv
  rw [map_smul]
  refine Submodule.smul_mem _ _ ?_
  rw [mem_span_iff_repr_one_eq_zero, basis_repr_baseChange_apply,
    (mem_span_iff_repr_one_eq_zero b _).mp (hL _ (Submodule.mem_span_singleton_self _)), map_zero]

theorem forall_baseChange_sub_smul_mem_span {A B V : Type} [CommRing A] [CommRing B] [Algebra A B]
    [AddCommGroup V] [Module A V] (b : Module.Basis (Fin 2) A V) (M : Module.End A V) (z : A)
    (h : ∀ v, M v - z • v ∈ A ∙ b 0) :
    ∀ v, M.baseChange B v - algebraMap A B z • v ∈ B ∙ Algebra.TensorProduct.basis B b 0 := by
  rw [forall_sub_smul_mem_span_iff] at h ⊢
  rw [basis_repr_baseChange_apply, basis_repr_baseChange_apply, h.1, h.2, map_zero]
  exact ⟨rfl, rfl⟩

theorem exists_quotientScalar_of_baseChange {A B V : Type} [CommRing A] [CommRing B] [Algebra A B]
    [AddCommGroup V] [Module A V] (b : Module.Basis (Fin 2) A V) (M : Module.End A V)
    (hL : ∀ v ∈ A ∙ b 0, M v ∈ A ∙ b 0) (z' : B)
    (h' : ∀ v, M.baseChange B v - z' • v ∈ B ∙ Algebra.TensorProduct.basis B b 0) :
    ∃ z : A, (∀ v, M v - z • v ∈ A ∙ b 0) ∧ algebraMap A B z = z' := by
  refine ⟨b.repr (M (b 1)) 1, (forall_sub_smul_mem_span_iff b M _).mpr
    ⟨(mem_span_iff_repr_one_eq_zero b _).mp (hL _ (Submodule.mem_span_singleton_self _)), rfl⟩, ?_⟩
  rw [← basis_repr_baseChange_apply]
  exact ((forall_sub_smul_mem_span_iff _ _ _).mp h').2

end GaloisRepAdic.K7OrdinaryLineAux

theorem solution
    {A B : Type} [CommRing A] [IsLocalRing A] [CommRing B] [IsLocalRing B]
    (φ : A →+* B) (hφ : IsLocalHom φ) (ρ : GaloisRepAdic A)
    (P : ValuationSubring (AlgebraicClosure ℚ))
    (L : Submodule A ρ.V) (hLb : ∃ b : Module.Basis (Fin 2) A ρ.V, L = A ∙ b 0)
    (hLD : ∀ σ ∈ P.decompositionSubgroup ℚ, ∀ v ∈ L, ρ.ρ σ v ∈ L)
    (hLI : ∀ σ ∈ P.inertiaSubgroupIn ℚ, ∀ v : ρ.V, ρ.ρ σ v - v ∈ L) :
    ∃ L' : Submodule B (ρ.baseChangeAlong φ hφ).V,
      (∃ b' : Module.Basis (Fin 2) B (ρ.baseChangeAlong φ hφ).V, L' = B ∙ b' 0) ∧
      (∀ σ ∈ P.decompositionSubgroup ℚ, ∀ v ∈ L', (ρ.baseChangeAlong φ hφ).ρ σ v ∈ L') ∧
      (∀ σ ∈ P.inertiaSubgroupIn ℚ, ∀ v : (ρ.baseChangeAlong φ hφ).V,
        (ρ.baseChangeAlong φ hφ).ρ σ v - v ∈ L') ∧
      (∀ σ ∈ P.decompositionSubgroup ℚ, ∀ z : A, (∀ v : ρ.V, ρ.ρ σ v - z • v ∈ L) →
        ∀ v : (ρ.baseChangeAlong φ hφ).V, (ρ.baseChangeAlong φ hφ).ρ σ v - φ z • v ∈ L') ∧
      (∀ σ ∈ P.decompositionSubgroup ℚ, ∀ z' : B,
        (∀ v : (ρ.baseChangeAlong φ hφ).V, (ρ.baseChangeAlong φ hφ).ρ σ v - z' • v ∈ L') →
        ∃ z : A, (∀ v : ρ.V, ρ.ρ σ v - z • v ∈ L) ∧ φ z = z') := by
  letI : Algebra A B := φ.toAlgebra
  obtain ⟨b, rfl⟩ := hLb
  refine ⟨B ∙ Algebra.TensorProduct.basis B b 0, ⟨Algebra.TensorProduct.basis B b, rfl⟩,
    fun σ hσ => ?_, fun σ hσ v => ?_, fun σ hσ z hz v => ?_, fun σ hσ z' hz' => ?_⟩
  · exact GaloisRepAdic.K7OrdinaryLineAux.baseChange_mem_span_of_mem_span b (ρ.ρ σ) (hLD σ hσ)
  · have h1 : ∀ w : ρ.V, ρ.ρ σ w - (1 : A) • w ∈ A ∙ b 0 := fun w => by
      rw [one_smul]; exact hLI σ hσ w
    have := GaloisRepAdic.K7OrdinaryLineAux.forall_baseChange_sub_smul_mem_span
      (B := B) b (ρ.ρ σ) 1 h1 v
    rwa [map_one, one_smul] at this
  · exact GaloisRepAdic.K7OrdinaryLineAux.forall_baseChange_sub_smul_mem_span
      (B := B) b (ρ.ρ σ) z hz v
  · exact GaloisRepAdic.K7OrdinaryLineAux.exists_quotientScalar_of_baseChange
      b (ρ.ρ σ) (hLD σ hσ) z' hz'
