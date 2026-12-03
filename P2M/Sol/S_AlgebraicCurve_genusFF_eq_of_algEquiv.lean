import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicTopology.ModelCategory.Basic
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.Basic
import Mathlib.CategoryTheory.Galois.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Preorder.HasIterationOfShape
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Presentable.LocallyPresentable
import Mathlib.CategoryTheory.Triangulated.Pretriangulated
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.ModelCategory.Instances
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Basic
import Mathlib.CategoryTheory.Abelian.Subobject
import Mathlib.CategoryTheory.Adjunction.AdjointFunctorTheorems
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.Preorder.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Presentable.CardinalFilteredPresentation
import Mathlib.CategoryTheory.Triangulated.TriangleShift
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Interval.Set.InitialSeg
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_Repartitions
import P2M.Util
namespace P2MW.S_AlgebraicCurve_genusFF_eq_of_algEquiv

set_option autoImplicit false
set_option maxHeartbeats 9600000

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "repartitions repartitionsOf principalRepartitions mem_principalRepartitions_iff genusFF Place Place.ext Divisor"
p2m_open "AlgebraicCurve"

open WithZero

variable {K : Type*} [Field K]

section Helpers
variable {F : Type*} [Field F] [Algebra K F]

namespace Place p2m_export "AlgebraicCurve.Place" "adicValuation_le_one_of_mem ext heightOneSpectrum heightOneSpectrum_asIdeal adicValuation ne_top' algebraMap_mem' toValuationSubring isPrincipalIdealRing'" end Place
p2m_open_scoped "AlgebraicCurve.Place" in

theorem Place.adicValuation_le_one_iff_mem (v : Place K F) (x : F) :
    v.adicValuation x ≤ 1 ↔ x ∈ v.toValuationSubring := by
  refine ⟨fun h => ?_, v.adicValuation_le_one_of_mem⟩
  have hx : x ∈ (algebraMap v.toValuationSubring F).range := by
    refine IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one
      (R := v.toValuationSubring) (K := F) x (fun w => ?_)
    have hw : w = v.heightOneSpectrum := by
      have hmax : w.asIdeal.IsMaximal := w.isPrime.isMaximal w.ne_bot
      have heqI : w.asIdeal = v.heightOneSpectrum.asIdeal := by
        rw [v.heightOneSpectrum_asIdeal]; exact IsLocalRing.eq_maximalIdeal hmax
      cases w; cases heqI; rfl
    rw [hw]; exact h
  obtain ⟨a, rfl⟩ := hx
  exact a.2

end Helpers

section Congr
variable {F₁ F₂ : Type*} [Field F₁] [Field F₂] [Algebra K F₁] [Algebra K F₂]
variable (e : F₁ ≃ₐ[K] F₂)

namespace Place
p2m_open_scoped "AlgebraicCurve.Place" in

private def _root_.AlgebraicCurve.Place.congr (v : Place K F₁) : Place K F₂ where
  toValuationSubring := v.toValuationSubring.comap e.symm
  algebraMap_mem' a := by
    show (e.symm : F₂ →+* F₁) (algebraMap K F₂ a) ∈ v.toValuationSubring
    simp only [RingHom.coe_coe, AlgEquiv.commutes]
    exact v.algebraMap_mem' a
  ne_top' := by
    intro htop
    apply v.ne_top'
    refine SetLike.ext fun x => ⟨fun _ => ValuationSubring.mem_top x, fun _ => ?_⟩
    have : e x ∈ v.toValuationSubring.comap (e.symm : F₂ →+* F₁) :=
      htop ▸ ValuationSubring.mem_top _
    rw [ValuationSubring.mem_comap] at this
    simpa using this
  isPrincipalIdealRing' := by
    haveI := v.isPrincipalIdealRing'
    let σ : ↥v.toValuationSubring →+* ↥(v.toValuationSubring.comap (e.symm : F₂ →+* F₁)) :=
      { toFun := fun x => ⟨e x.1, by
          show (e.symm : F₂ →+* F₁) (e x.1) ∈ v.toValuationSubring; simpa using x.2⟩
        map_one' := Subtype.ext (map_one _)
        map_mul' := fun _ _ => Subtype.ext (map_mul _ _ _)
        map_zero' := Subtype.ext (map_zero _)
        map_add' := fun _ _ => Subtype.ext (map_add _ _ _) }
    refine IsPrincipalIdealRing.of_surjective σ (fun y => ?_)
    have hy₁ : e.symm (y : F₂) ∈ v.toValuationSubring := by
      have h := y.2; rwa [ValuationSubring.mem_comap] at h
    exact ⟨⟨e.symm y.1, hy₁⟩, Subtype.ext (e.apply_symm_apply y.1)⟩

end Place
p2m_export "AlgebraicCurve" "Place.congr"
namespace Place
p2m_open_scoped "AlgebraicCurve.Place" in
private theorem _root_.AlgebraicCurve.Place.mem_congr_iff (v : Place K F₁) (x : F₁) :
    e x ∈ (v.congr e).toValuationSubring ↔ x ∈ v.toValuationSubring := by
  show (e.symm : F₂ →+* F₁) (e x) ∈ v.toValuationSubring ↔ _
  simp

end Place
p2m_export "AlgebraicCurve" "Place.mem_congr_iff"
p2m_open_scoped "AlgebraicCurve.Place" in
theorem Place.congr_symm_congr (v : Place K F₁) :
    (v.congr e).congr e.symm = v := by
  refine Place.ext (SetLike.ext fun x => ?_)
  show (e.symm.symm : F₁ →+* F₂) x ∈ (v.congr e).toValuationSubring ↔ x ∈ v.toValuationSubring
  simp only [AlgEquiv.symm_symm]
  exact v.mem_congr_iff e x

p2m_open_scoped "AlgebraicCurve.Place" in
theorem Place.congr_congr_symm (w : Place K F₂) :
    (w.congr e.symm).congr e = w := by
  have h := Place.congr_symm_congr e.symm w
  simpa using h

p2m_open_scoped "AlgebraicCurve.Place" in

theorem Place.congr_adicValuation_le_one_iff (v : Place K F₁) (x : F₁) :
    (v.congr e).adicValuation (e x) ≤ 1 ↔ v.adicValuation x ≤ 1 := by
  rw [Place.adicValuation_le_one_iff_mem, Place.adicValuation_le_one_iff_mem,
    Place.mem_congr_iff]

def piMap : (Place K F₁ → F₁) →+* (Place K F₂ → F₂) :=
  RingHom.pi fun w => (e : F₁ →+* F₂).comp (Pi.evalRingHom _ (w.congr e.symm))

theorem piMap_apply (α : Place K F₁ → F₁) (w : Place K F₂) :
    piMap e α w = e (α (w.congr e.symm)) := rfl

theorem piMap_symm_piMap (α : Place K F₁ → F₁) :
    piMap e.symm (piMap e α) = α :=
  funext fun v => by
    simp only [piMap_apply, AlgEquiv.symm_symm, Place.congr_symm_congr]
    exact e.symm_apply_apply _

theorem piMap_algebraMap (c : F₁) :
    piMap e (algebraMap F₁ (Place K F₁ → F₁) c) = algebraMap F₂ _ (e c) :=
  funext fun _ => rfl

theorem piMap_mem_repartitions :
    ∀ α ∈ (repartitions K F₁ : Set _), piMap e α ∈ repartitions K F₂ := by
  intro α hα
  change α ∈ (repartitions K F₁ : Subalgebra F₁ _) at hα
  induction hα using Algebra.adjoin_induction with
  | mem β hβ =>
    refine Algebra.subset_adjoin ?_
    have hsub : {w : Place K F₂ | ¬w.adicValuation (piMap e β w) ≤ 1}
        ⊆ (Place.congr e) '' {v | ¬v.adicValuation (β v) ≤ 1} := by
      intro w hw
      refine ⟨w.congr e.symm, fun hle => hw ?_, Place.congr_congr_symm e w⟩
      show w.adicValuation (piMap e β w) ≤ 1
      rw [piMap_apply]
      have key := Place.congr_adicValuation_le_one_iff e (w.congr e.symm)
        (β (w.congr e.symm))
      rw [Place.congr_congr_symm e w] at key
      exact key.mpr hle
    exact (hβ.image _).subset hsub
  | algebraMap c => rw [piMap_algebraMap]; exact (repartitions K F₂).algebraMap_mem _
  | add x y _ _ hx' hy' => rw [map_add]; exact add_mem hx' hy'
  | mul x y _ _ hx' hy' => rw [map_mul]; exact mul_mem hx' hy'

def repLinMap : ↥(repartitions K F₁) →ₗ[K] ↥(repartitions K F₂) where
  toFun α := ⟨piMap e α, piMap_mem_repartitions e α α.2⟩
  map_add' α β := Subtype.ext (map_add _ _ _)
  map_smul' c α := by
    apply Subtype.ext
    ext w
    simp only [RingHom.id_apply, Subalgebra.coe_smul, piMap_apply, Pi.smul_apply,
      _root_.map_smul]

theorem repLinMap_apply_coe (α : ↥(repartitions K F₁)) :
    ((repLinMap e α : repartitions K F₂) : Place K F₂ → F₂) = piMap e ↑α := rfl

theorem repLinMap_symm_repLinMap (α : ↥(repartitions K F₁)) :
    repLinMap e.symm (repLinMap e α) = α :=
  Subtype.ext (piMap_symm_piMap e _)

theorem repLinMap_mem_repartitionsOf_zero (α : ↥(repartitions K F₁))
    (hα : α ∈ repartitionsOf (0 : Divisor K F₁)) :
    repLinMap e α ∈ repartitionsOf (0 : Divisor K F₂) := by
  intro w
  simp only [Finsupp.coe_zero, Pi.zero_apply, exp_zero, repLinMap_apply_coe, piMap_apply]
  have key := Place.congr_adicValuation_le_one_iff e (w.congr e.symm)
    ((α : Place K F₁ → F₁) (w.congr e.symm))
  rw [Place.congr_congr_symm e w] at key
  rw [key]
  simpa using hα (w.congr e.symm)

theorem repLinMap_mem_principal (α : ↥(repartitions K F₁))
    (hα : α ∈ principalRepartitions K F₁) :
    repLinMap e α ∈ principalRepartitions K F₂ := by
  rw [mem_principalRepartitions_iff] at hα ⊢
  obtain ⟨f, hf⟩ := hα
  refine ⟨e f, funext fun w => ?_⟩
  rw [repLinMap_apply_coe, piMap_apply, hf]

end Congr

end AlgebraicCurve

p2m_open "AlgebraicCurve P2MW.S_AlgebraicCurve_genusFF_eq_of_algEquiv.AlgebraicCurve"

theorem solution
    {K F₁ F₂ : Type*} [Field K] [Field F₁] [Field F₂] [Algebra K F₁] [Algebra K F₂]
    (e : F₁ ≃ₐ[K] F₂) :
    genusFF K F₁ = genusFF K F₂ := by
  let eRep : ↥(repartitions K F₁) ≃ₗ[K] ↥(repartitions K F₂) :=
    { repLinMap e with
      invFun := repLinMap e.symm
      left_inv := repLinMap_symm_repLinMap e
      right_inv := fun β => by simpa using repLinMap_symm_repLinMap e.symm β }
  have hmap :
      (repartitionsOf (0 : Divisor K F₁) ⊔ principalRepartitions K F₁).map
        (eRep : ↥(repartitions K F₁) →ₗ[K] ↥(repartitions K F₂))
      = repartitionsOf (0 : Divisor K F₂) ⊔ principalRepartitions K F₂ := by
    refine le_antisymm ?_ ?_
    · rw [Submodule.map_sup, sup_le_iff]
      constructor
      · rw [Submodule.map_le_iff_le_comap]
        exact fun α hα => Submodule.mem_sup_left
          (repLinMap_mem_repartitionsOf_zero e α hα)
      · rw [Submodule.map_le_iff_le_comap]
        exact fun α hα => Submodule.mem_sup_right
          (repLinMap_mem_principal e α hα)
    · intro β hβ
      rw [Submodule.mem_map]
      refine ⟨eRep.symm β, ?_, eRep.apply_symm_apply β⟩
      show repLinMap e.symm β ∈ _
      rcases Submodule.mem_sup.mp hβ with ⟨β₀, hβ₀, βp, hβp, rfl⟩
      rw [map_add]
      exact Submodule.add_mem_sup
        (repLinMap_mem_repartitionsOf_zero e.symm β₀ hβ₀)
        (repLinMap_mem_principal e.symm βp hβp)
  exact (Submodule.Quotient.equiv _ _ eRep hmap).finrank_eq
