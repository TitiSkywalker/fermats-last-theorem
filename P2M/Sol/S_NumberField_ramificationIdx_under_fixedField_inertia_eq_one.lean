import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.Invariant.Galois
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_ramificationIdx_under_fixedField_inertia_eq_one

set_option autoImplicit false

open NumberField

namespace IIA_node13

p2m_open "Ideal NumberField.Ideal IntermediateField"

attribute [local instance] Ideal.Quotient.field

variable (F : Type) [Field F] [NumberField F]
    (M : Type) [Field M] [NumberField M] [Algebra F M] [IsGalois F M]
    (Q : Ideal (𝓞 M)) [Q.IsMaximal]

theorem inertia_eq_top (I : Subgroup (M ≃ₐ[F] M)) (hI : I ≤ Q.inertia (M ≃ₐ[F] M)) :
    Q.inertia (M ≃ₐ[fixedField I] M) = ⊤ := by
  rw [eq_top_iff]
  intro σ _
  rw [AddSubgroup.mem_inertia]
  intro x
  have hσ : σ.restrictScalars F ∈ fixingSubgroup (fixedField I) := by
    rw [IntermediateField.mem_fixingSubgroup_iff]
    intro y hy
    rw [AlgEquiv.restrictScalars_apply]
    exact σ.commutes ⟨y, hy⟩
  rw [fixingSubgroup_fixedField] at hσ
  have hx := (AddSubgroup.mem_inertia.mp (hI hσ)) x
  have heq : σ • x = σ.restrictScalars F • x := by
    apply FaithfulSMul.algebraMap_injective (𝓞 M) M
    rw [algebraMap.smul', algebraMap.smul', AlgEquiv.smul_def, AlgEquiv.smul_def,
      AlgEquiv.restrictScalars_apply]
  rw [heq]
  exact hx

theorem ramificationIdx_under_fixedField_inertia (I : Subgroup (M ≃ₐ[F] M))
    (hI : I = Q.inertia (M ≃ₐ[F] M)) :
    (Q.under (𝓞 (fixedField I))).ramificationIdx' Q = (Q.under (𝓞 F)).ramificationIdx' Q := by
  haveI : (Q.under (𝓞 (fixedField I))).IsMaximal := Ideal.IsMaximal.under (𝓞 (fixedField I)) Q
  haveI : (Q.under (𝓞 F)).IsMaximal := Ideal.IsMaximal.under (𝓞 F) Q
  have hpE : Q.under (𝓞 (fixedField I)) ≠ ⊥ :=
    Ring.ne_bot_of_isMaximal_of_not_isField ‹_› (RingOfIntegers.not_isField (fixedField I))
  have hpF : Q.under (𝓞 F) ≠ ⊥ :=
    Ring.ne_bot_of_isMaximal_of_not_isField ‹_› (RingOfIntegers.not_isField F)
  have h1 : Nat.card (Q.inertia (M ≃ₐ[fixedField I] M)) =
      (Q.under (𝓞 (fixedField I))).ramificationIdxIn (𝓞 M) :=
    Ideal.card_inertia_eq_ramificationIdxIn (G := M ≃ₐ[fixedField I] M) (Q.under (𝓞 (fixedField I))) Q
  have h2 : (Q.under (𝓞 (fixedField I))).ramificationIdxIn (𝓞 M) =
      (Q.under (𝓞 (fixedField I))).ramificationIdx' Q :=
    (Ideal.ramificationIdxIn_eq_ramificationIdx (Q.under (𝓞 (fixedField I))) Q (M ≃ₐ[fixedField I] M)).trans
      (Ideal.ramificationIdx'_eq_ramificationIdx _ Q hpE).symm
  have h3 : Q.inertia (M ≃ₐ[fixedField I] M) = ⊤ := inertia_eq_top F M Q I hI.le
  have h4 : Nat.card (Q.inertia (M ≃ₐ[fixedField I] M)) = Nat.card (M ≃ₐ[fixedField I] M) := by
    rw [h3]; exact Subgroup.card_top
  have h5 : Nat.card I = Nat.card (M ≃ₐ[fixedField I] M) :=
    Nat.card_congr (IntermediateField.subgroupEquivAlgEquiv I).toEquiv
  have h6 : Nat.card I = (Q.under (𝓞 F)).ramificationIdxIn (𝓞 M) := by
    rw [hI]
    exact Ideal.card_inertia_eq_ramificationIdxIn (G := M ≃ₐ[F] M) (Q.under (𝓞 F)) Q
  have h7 : (Q.under (𝓞 F)).ramificationIdxIn (𝓞 M) = (Q.under (𝓞 F)).ramificationIdx' Q :=
    (Ideal.ramificationIdxIn_eq_ramificationIdx (Q.under (𝓞 F)) Q (M ≃ₐ[F] M)).trans
      (Ideal.ramificationIdx'_eq_ramificationIdx _ Q hpF).symm
  omega

theorem main (E : IntermediateField F M)
    (hE : E = IntermediateField.fixedField (Q.inertia (M ≃ₐ[F] M))) :
    (Q.under (𝓞 F)).ramificationIdx' (Q.under (𝓞 ↥E)) = 1 ∧
      (Q.under (𝓞 ↥E)).ramificationIdx' Q = (Q.under (𝓞 F)).ramificationIdx' Q := by
  subst hE
  have key := ramificationIdx_under_fixedField_inertia F M Q (Q.inertia (M ≃ₐ[F] M)) rfl
  refine ⟨?_, key⟩
  haveI : (Q.under (𝓞 F)).IsMaximal := Ideal.IsMaximal.under (𝓞 F) Q
  have hpF : Q.under (𝓞 F) ≠ ⊥ :=
    Ring.ne_bot_of_isMaximal_of_not_isField ‹_› (RingOfIntegers.not_isField F)
  have hne : (Q.under (𝓞 F)).ramificationIdx' Q ≠ 0 :=
    IsDedekindDomain.ramificationIdx_ne_zero_of_liesOver Q hpF
  have tower := Ideal.ramificationIdx_algebra_tower' (Q.under (𝓞 F))
    (Q.under (𝓞 ↥(IntermediateField.fixedField (Q.inertia (M ≃ₐ[F] M))))) Q
  rw [key] at tower
  exact (mul_eq_right₀ hne).mp tower.symm

end IIA_node13

theorem solution
    (F : Type) [Field F] [NumberField F]
    (M : Type) [Field M] [NumberField M] [Algebra F M] [IsGalois F M]
    (Q : Ideal (𝓞 M)) [Q.IsMaximal]
    (E : IntermediateField F M) (hE : E = IntermediateField.fixedField (Q.inertia (M ≃ₐ[F] M))) :
    (Q.under (𝓞 F)).ramificationIdx' (Q.under (𝓞 ↥E)) = 1 ∧
      (Q.under (𝓞 ↥E)).ramificationIdx' Q = (Q.under (𝓞 F)).ramificationIdx' Q :=
  IIA_node13.main F M Q E hE

end S_NumberField_ramificationIdx_under_fixedField_inertia_eq_one
end P2MW

-- merged from Theorems/Thm_NumberField_ramificationIdx_under_fixedField_inertia_eq_one.lean
section
set_option autoImplicit false

open NumberField

theorem NumberField.ramificationIdx_under_fixedField_inertia_eq_one
    (F : Type) [Field F] [NumberField F]
    (M : Type) [Field M] [NumberField M] [Algebra F M] [IsGalois F M]
    (Q : Ideal (𝓞 M)) [Q.IsMaximal]
    (E : IntermediateField F M) (hE : E = IntermediateField.fixedField (Q.inertia (M ≃ₐ[F] M))) :
    (Q.under (𝓞 F)).ramificationIdx' (Q.under (𝓞 ↥E)) = 1 ∧
      (Q.under (𝓞 ↥E)).ramificationIdx' Q = (Q.under (𝓞 F)).ramificationIdx' Q := by p2m_exact_reverting @_root_.P2MW.S_NumberField_ramificationIdx_under_fixedField_inertia_eq_one.solution

end
