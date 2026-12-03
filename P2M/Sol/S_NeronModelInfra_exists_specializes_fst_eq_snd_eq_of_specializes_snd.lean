import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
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
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NeronModelInfra_exists_specializes_fst_eq_snd_eq_of_specializes_snd

set_option autoImplicit false

noncomputable section

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry Topology

universe u

namespace P2mSliceGoingDown

theorem flat_SpecMap_of_field {k L : Type u} [Field k] [Field L] (φ : CommRingCat.of k ⟶ CommRingCat.of L) :
    Flat (Spec.map φ) := by
  rw [Flat.SpecMap_iff]
  letI := φ.hom.toAlgebra
  change Module.Flat k L
  infer_instance

theorem main
    {R : Type u} [CommRing R] [IsLocalRing R]
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R))
    (θ : ↑(pullback f f)) (hθ : f.base ((pullback.fst f f).base θ) = IsLocalRing.closedPoint R)
    (y : X) (hy : y ⤳ (pullback.snd f f).base θ) (hys : f.base y = IsLocalRing.closedPoint R) :
    ∃ θ' : ↑(pullback f f), θ' ⤳ θ ∧ (pullback.fst f f).base θ' = (pullback.fst f f).base θ ∧
      (pullback.snd f f).base θ' = y := by
  set a : X := (pullback.fst f f).base θ with ha
  set s : ↑(Spec (CommRingCat.of R)) := f.base a with hs

  let ιa : Spec (X.residueField a) ⟶ X := X.fromSpecResidueField a
  let ιs : Spec ((Spec (CommRingCat.of R)).residueField s) ⟶ Spec (CommRingCat.of R) :=
    (Spec (CommRingCat.of R)).fromSpecResidueField s
  let r := f.residueFieldMap a
  have hr : Spec.map r ≫ ιs = ιa ≫ f := f.SpecMap_residueFieldMap_fromSpecResidueField a
  haveI : Flat (Spec.map r) := flat_SpecMap_of_field r

  let jXs : pullback ιs f ⟶ X := pullback.snd ιs f
  let E := pullback (Spec.map r) (pullback.fst ιs f)
  let g₂ : E ⟶ pullback ιs f := pullback.snd (Spec.map r) (pullback.fst ιs f)
  haveI : Flat g₂ := inferInstance
  let iso : E ≅ pullback (Spec.map r ≫ ιs) f := pullbackRightPullbackFstIso ιs f (Spec.map r)
  let ψ₀ : pullback (Spec.map r ≫ ιs) f ⟶ pullback f f :=
    pullback.map (Spec.map r ≫ ιs) f f f ιa (𝟙 X) (𝟙 _) (by rw [hr, Category.comp_id])
      (by rw [Category.comp_id, Category.id_comp])
  let ψ : E ⟶ pullback f f := iso.hom ≫ ψ₀
  have hψsnd : ψ ≫ pullback.snd f f = g₂ ≫ jXs := by
    simp only [ψ, ψ₀, Category.assoc, pullback.lift_snd, Category.comp_id]
    exact pullbackRightPullbackFstIso_hom_snd ιs f (Spec.map r)
  have hψfst : ψ ≫ pullback.fst f f = (iso.hom ≫ pullback.fst _ _) ≫ ιa := by
    simp only [ψ, ψ₀, Category.assoc, pullback.lift_fst]
  have hrangeψ₀ : Set.range ψ₀.base = {q | (pullback.fst f f).base q = a} := by
    have h := Scheme.Pullback.range_map (Spec.map r ≫ ιs) f f f ιa (𝟙 X) (𝟙 _)
      (by rw [hr, Category.comp_id]) (by rw [Category.comp_id, Category.id_comp])
    rw [h]
    ext q
    simp only [Set.mem_inter_iff, Set.mem_preimage, Set.mem_setOf_eq, ιa, Scheme.range_fromSpecResidueField,
      Set.mem_singleton_iff]
    constructor
    · exact fun h => h.1
    · intro hq; exact ⟨hq, ⟨(pullback.snd f f).base q, by simp⟩⟩
  have hrangeψ : Set.range ψ.base = {q | (pullback.fst f f).base q = a} := by
    rw [← hrangeψ₀]
    change Set.range ((iso.hom ≫ ψ₀).base) = _
    have : Set.range ((iso.hom ≫ ψ₀).base) = ψ₀.base '' Set.range iso.hom.base := by
      rw [← Set.range_comp]; rfl
    rw [this, (show Function.Surjective iso.hom.base from (Scheme.homeoOfIso iso).surjective).range_eq,
      Set.image_univ]

  obtain ⟨θ₁, hθ₁⟩ : θ ∈ Set.range ψ.base := by rw [hrangeψ]; exact ha.symm

  have hrange_jXs : Set.range jXs.base = {x | f.base x = s} := by
    change Set.range (pullback.snd ιs f).base = _
    rw [Scheme.Pullback.range_snd]
    ext x
    simp only [ιs, Set.mem_preimage, Scheme.range_fromSpecResidueField, Set.mem_singleton_iff, Set.mem_setOf_eq]
  have hys' : f.base y = s := by rw [hys]; exact hθ.symm
  obtain ⟨y₁, rfl⟩ : y ∈ Set.range jXs.base := by rw [hrange_jXs]; exact hys'

  have hsndθ : (pullback.snd f f).base θ = jXs.base (g₂.base θ₁) := by
    rw [← hθ₁, ← Scheme.Hom.comp_apply, hψsnd, Scheme.Hom.comp_apply]
  have hy₁ : y₁ ⤳ g₂.base θ₁ := by
    rw [← jXs.isEmbedding.isInducing.specializes_iff, ← hsndθ]
    exact hy

  obtain ⟨ε, hεθ₁, hεy⟩ := Flat.generalizingMap g₂ hy₁
  refine ⟨ψ.base ε, ?_, ?_, ?_⟩
  · rw [← hθ₁]; exact hεθ₁.map ψ.continuous
  · have h1 : ψ.base ε ∈ Set.range ψ.base := ⟨ε, rfl⟩
    rw [hrangeψ] at h1
    exact h1
  · rw [← Scheme.Hom.comp_apply, hψsnd, Scheme.Hom.comp_apply, hεy]

end P2mSliceGoingDown

theorem solution
    {R : Type u} [CommRing R] [IsLocalRing R]
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R))
    (θ : ↑(pullback f f)) (hθ : f.base ((pullback.fst f f).base θ) = IsLocalRing.closedPoint R)
    (y : X) (hy : y ⤳ (pullback.snd f f).base θ) (hys : f.base y = IsLocalRing.closedPoint R) :
    ∃ θ' : ↑(pullback f f), θ' ⤳ θ ∧ (pullback.fst f f).base θ' = (pullback.fst f f).base θ ∧
      (pullback.snd f f).base θ' = y :=
  P2mSliceGoingDown.main f θ hθ y hy hys

end
end S_NeronModelInfra_exists_specializes_fst_eq_snd_eq_of_specializes_snd
end P2MW

-- merged from Theorems/Thm_NeronModelInfra_exists_specializes_fst_eq_snd_eq_of_specializes_snd.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem NeronModelInfra.exists_specializes_fst_eq_snd_eq_of_specializes_snd
    {R : Type u} [CommRing R] [IsLocalRing R]
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R))
    (θ : ↑(pullback f f)) (hθ : f.base ((pullback.fst f f).base θ) = IsLocalRing.closedPoint R)
    (y : X) (hy : y ⤳ (pullback.snd f f).base θ) (hys : f.base y = IsLocalRing.closedPoint R) :
    ∃ θ' : ↑(pullback f f), θ' ⤳ θ ∧ (pullback.fst f f).base θ' = (pullback.fst f f).base θ ∧
      (pullback.snd f f).base θ' = y := by p2m_exact_reverting @_root_.P2MW.S_NeronModelInfra_exists_specializes_fst_eq_snd_eq_of_specializes_snd.solution

end
