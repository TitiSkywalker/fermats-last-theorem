import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.Data.FinEnum
import Mathlib.Data.Finset.Functor
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.Galois.Profinite
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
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
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Data.Multiset.Functor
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.Invariant.Galois
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Sol.S_ValuationSubring_exists_algEquiv_forall_mem_iff_of_isGalois
namespace P2MW.S_ValuationSubring_exists_algEquiv_forall_mem_iff_of_isGalois_infinite

set_option autoImplicit false

namespace ValuationSubring
p2m_export "ValuationSubring" "comap mem_comap algebraMap_apply one_mem valuation exists_algEquiv_forall_mem_iff_of_isGalois"
namespace InfiniteConjugacy
p2m_open "ValuationSubring"

open scoped Topology Pointwise

variable {E F : Type*} [Field E] [Field F] [Algebra E F]

theorem isClosed_of_mul_mem_iff (H : Subgroup (F ≃ₐ[E] F)) (hH : IsOpen (H : Set (F ≃ₐ[E] F)))
    (D : Set (F ≃ₐ[E] F)) (hD : ∀ σ : F ≃ₐ[E] F, ∀ h ∈ H, σ * h ∈ D ↔ σ ∈ D) : IsClosed D := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro σ hσ
  refine ⟨(fun h => σ * h) '' (H : Set (F ≃ₐ[E] F)), ?_, isOpenMap_mul_left σ _ hH,
    ⟨1, H.one_mem, mul_one σ⟩⟩
  rintro _ ⟨h, hh, rfl⟩ hmem
  exact hσ ((hD σ h hh).mp hmem)

variable (O' O'' : ValuationSubring F)

def transportAt (x : F) : Set (F ≃ₐ[E] F) := {σ | σ x ∈ O'' ↔ x ∈ O'}

theorem isClosed_transportAt [Algebra.IsAlgebraic E F] (x : F) :
    IsClosed (transportAt (E := E) O' O'' x) := by
  haveI : FiniteDimensional E (IntermediateField.adjoin E {x}) :=
    IntermediateField.adjoin.finiteDimensional (Algebra.IsIntegral.isIntegral x)
  refine isClosed_of_mul_mem_iff (IntermediateField.adjoin E {x}).fixingSubgroup
    (IntermediateField.fixingSubgroup_isOpen _) _ fun σ h hh => ?_
  have hx : h x = x :=
    (IntermediateField.mem_fixingSubgroup_iff _ _).mp hh x (IntermediateField.mem_adjoin_simple_self E x)
  simp only [transportAt, Set.mem_setOf_eq, AlgEquiv.mul_apply, hx]

theorem nonempty_iInter_transportAt [IsGalois E F] (O : ValuationSubring E)
    (hO : ∀ x : E, algebraMap E F x ∈ O' ↔ x ∈ O)
    (hO'' : ∀ x : E, algebraMap E F x ∈ O'' ↔ x ∈ O) (s : Finset F) :
    (⋂ x ∈ s, transportAt (E := E) O' O'' x).Nonempty := by
  classical

  let L := (FiniteGaloisIntermediateField.adjoin E (↑s : Set F)).toIntermediateField
  have hsL : (↑s : Set F) ⊆ L := FiniteGaloisIntermediateField.subset_adjoin E (↑s : Set F)

  obtain ⟨τ, hτ⟩ := ValuationSubring.exists_algEquiv_forall_mem_iff_of_isGalois (E := E) (F := L) O
    (O'.comap (algebraMap L F)) (O''.comap (algebraMap L F))
    (fun x => by rw [ValuationSubring.mem_comap, ← IsScalarTower.algebraMap_apply]; exact hO x)
    (fun x => by rw [ValuationSubring.mem_comap, ← IsScalarTower.algebraMap_apply]; exact hO'' x)
  refine ⟨τ.liftNormal F, Set.mem_iInter₂.mpr fun x hx => ?_⟩
  have hxL : x ∈ L := hsL (Finset.mem_coe.mpr hx)
  have h1 : τ.liftNormal F x = algebraMap L F (τ ⟨x, hxL⟩) := by
    simpa using AlgEquiv.liftNormal_commutes τ F ⟨x, hxL⟩
  show τ.liftNormal F x ∈ O'' ↔ x ∈ O'
  rw [h1]
  simpa [ValuationSubring.mem_comap] using hτ ⟨x, hxL⟩

end ValuationSubring.InfiniteConjugacy

open ValuationSubring.InfiniteConjugacy in

theorem solution
    {E F : Type*} [Field E] [Field F] [Algebra E F] [IsGalois E F]
    (O : ValuationSubring E)
    (O' O'' : ValuationSubring F)
    (hO : ∀ x : E, algebraMap E F x ∈ O' ↔ x ∈ O)
    (hO'' : ∀ x : E, algebraMap E F x ∈ O'' ↔ x ∈ O) :
    ∃ σ : F ≃ₐ[E] F, ∀ x : F, σ x ∈ O'' ↔ x ∈ O' := by
  classical
  let t : Finset F → Set (F ≃ₐ[E] F) := fun s => ⋂ x ∈ s, transportAt (E := E) O' O'' x
  have hdir : Directed (fun a b => a ⊇ b) t := by
    intro s s'
    refine ⟨s ∪ s', ?_, ?_⟩ <;>
      exact Set.biInter_subset_biInter_left (by intro x hx; simp_all)
  have hne : ∀ s, (t s).Nonempty := nonempty_iInter_transportAt O' O'' O hO hO''
  have hclosed : ∀ s, IsClosed (t s) := fun s =>
    isClosed_biInter fun x _ => isClosed_transportAt O' O'' x
  have hcompact : ∀ s, IsCompact (t s) := fun s => (hclosed s).isCompact
  obtain ⟨σ, hσ⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed t hdir hne
    hcompact hclosed
  refine ⟨σ, fun x => ?_⟩
  have := Set.mem_iInter.mp hσ {x}
  simpa [t, transportAt] using this
