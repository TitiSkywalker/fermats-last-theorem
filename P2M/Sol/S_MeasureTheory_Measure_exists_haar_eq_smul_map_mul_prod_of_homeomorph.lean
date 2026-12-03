import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Profinite
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_Measure_exists_haar_eq_smul_map_mul_prod_of_homeomorph

set_option autoImplicit false

open MeasureTheory Filter Topology
open scoped NNReal ENNReal

noncomputable section

namespace P2mHaarProduct

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [LocallyCompactSpace G]
  [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
  (T S : Subgroup G) [MeasurableSpace T] [BorelSpace T] [MeasurableSpace S] [BorelSpace S]
  (e : T × S ≃ₜ G)

theorem isClosed_left (he : ∀ p : T × S, e p = (p.1 : G) * (p.2 : G)) : IsClosed (T : Set G) := by
  have h : (T : Set G) = e '' ((Set.univ : Set T) ×ˢ ({1} : Set S)) := by
    ext g
    simp only [SetLike.mem_coe, Set.mem_image, Set.mem_prod, Set.mem_univ, true_and, Set.mem_singleton_iff,
      Prod.exists]
    constructor
    · intro hg; exact ⟨⟨g, hg⟩, 1, rfl, by rw [he]; simp⟩
    · rintro ⟨t, s, rfl, rfl⟩; rw [he]; simpa using t.2
  rw [h]
  exact (e.isClosedMap _ (isClosed_univ.prod isClosed_singleton))

theorem isClosed_right (he : ∀ p : T × S, e p = (p.1 : G) * (p.2 : G)) : IsClosed (S : Set G) := by
  have h : (S : Set G) = e '' (({1} : Set T) ×ˢ (Set.univ : Set S)) := by
    ext g
    simp only [SetLike.mem_coe, Set.mem_image, Set.mem_prod, Set.mem_univ, and_true, Set.mem_singleton_iff,
      Prod.exists]
    constructor
    · intro hg; exact ⟨1, ⟨g, hg⟩, rfl, by rw [he]; simp⟩
    · rintro ⟨t, s, rfl, rfl⟩; rw [he]; simpa using s.2
  rw [h]
  exact (e.isClosedMap _ (isClosed_singleton.prod isClosed_univ))

theorem exists_haar_eq_smul_map (he : ∀ p : T × S, e p = (p.1 : G) * (p.2 : G))
    (μ : Measure G) [μ.IsHaarMeasure] [μ.IsMulRightInvariant]
    (τ : Measure T) [τ.IsHaarMeasure]
    (ν : Measure S) [IsFiniteMeasureOnCompacts ν] [ν.IsMulRightInvariant] [ν.IsOpenPosMeasure] :
    ∃ c : ℝ≥0∞, c ≠ 0 ∧ c ≠ ⊤ ∧ μ = c • Measure.map e (τ.prod ν) := by

  haveI : LocallyCompactSpace T := (isClosed_left T S e he).isClosedEmbedding_subtypeVal.locallyCompactSpace
  haveI : LocallyCompactSpace S := (isClosed_right T S e he).isClosedEmbedding_subtypeVal.locallyCompactSpace
  haveI : SecondCountableTopology T := TopologicalSpace.Subtype.secondCountableTopology _
  haveI : SecondCountableTopology S := TopologicalSpace.Subtype.secondCountableTopology _

  set e' : T × S ≃ₜ G := ((Homeomorph.refl T).prodCongr (Homeomorph.inv S)).trans e with he'def
  haveI : BorelSpace (T × S) := Prod.borelSpace
  have he' : ∀ p : T × S, e' p = (p.1 : G) * ((p.2 : S) : G)⁻¹ := by
    rintro ⟨t, s⟩
    change e (t, s⁻¹) = _
    rw [he, Subgroup.coe_inv]
  set em : T × S ≃ᵐ G := e'.toMeasurableEquiv with hemdef
  have hem : (em : T × S → G) = e' := e'.toMeasurableEquiv_coe
  have hems : (em.symm : G → T × S) = e'.symm := e'.toMeasurableEquiv_symm_coe

  set ρ : Measure (T × S) := Measure.map em.symm μ with hρdef
  have hρapply : ∀ A : Set (T × S), ρ A = μ (e' '' A) := by
    intro A
    rw [hρdef, MeasurableEquiv.map_apply, hems, ← e'.image_eq_preimage_symm]

  haveI : ρ.IsMulLeftInvariant := by
    refine ⟨fun g => ?_⟩
    obtain ⟨t₀, s₀⟩ := g
    set L : G → G := fun x => (t₀ : G) * x * ((s₀ : S) : G)⁻¹ with hL
    have hLm : Measurable L := ((continuous_const.mul continuous_id).mul continuous_const).measurable
    have hcomp : (fun p : T × S => (t₀, s₀) * p) ∘ (em.symm : G → T × S) = (em.symm : G → T × S) ∘ L := by
      funext x
      obtain ⟨q, rfl⟩ := e'.surjective x
      simp only [Function.comp_apply, hems, e'.symm_apply_apply]
      apply e'.injective
      rw [e'.apply_symm_apply, Prod.mk_mul_mk, he', he']
      simp only [Subgroup.coe_mul, mul_inv_rev, hL]
      group
    have hLμ : Measure.map L μ = μ := by
      have : L = (fun x => x * ((s₀ : S) : G)⁻¹) ∘ (fun x => (t₀ : G) * x) := by funext x; rfl
      rw [this, ← Measure.map_map (measurable_mul_const _) (measurable_const_mul _), map_mul_left_eq_self,
        map_mul_right_eq_self]
    rw [hρdef, Measure.map_map (measurable_const_mul _) em.symm.measurable, hcomp,
      ← Measure.map_map em.symm.measurable hLm, hLμ]

  haveI : IsFiniteMeasureOnCompacts ρ := ⟨fun K hK => by
    rw [hρapply]; exact (hK.image e'.continuous).measure_lt_top⟩
  haveI : ρ.IsOpenPosMeasure := ⟨fun U hU hne => by
    rw [hρapply]; exact ((e'.isOpenMap U hU).measure_pos μ (hne.image _)).ne'⟩
  haveI : ρ.IsHaarMeasure := {}

  haveI : ν.inv.IsHaarMeasure := {}
  haveI : (τ.prod ν.inv).IsHaarMeasure := Measure.prod.instIsHaarMeasure τ ν.inv

  set c : ℝ≥0 := ρ.haarScalarFactor (τ.prod ν.inv) with hcdef
  have hρc : ρ = c • (τ.prod ν.inv) := Measure.isMulLeftInvariant_eq_smul ρ (τ.prod ν.inv)
  have hcpos : 0 < c := Measure.haarScalarFactor_pos_of_isHaarMeasure ρ (τ.prod ν.inv)
  refine ⟨(c : ℝ≥0∞), by exact_mod_cast hcpos.ne', ENNReal.coe_ne_top, ?_⟩

  have hμ : μ = Measure.map em ρ := by rw [hρdef, MeasurableEquiv.map_map_symm]
  have hprod : Measure.map em (τ.prod ν.inv) = Measure.map e (τ.prod ν) := by
    have hfun : (em : T × S → G) = e ∘ Prod.map id Inv.inv := by
      rw [hem]; funext p; obtain ⟨t, s⟩ := p; rw [he', Function.comp_apply, Prod.map_apply, he]; simp
    rw [hfun, ← Measure.map_map e.continuous.measurable (measurable_id.prodMap measurable_inv),
      ← Measure.map_prod_map τ ν.inv measurable_id measurable_inv, Measure.map_id, ← Measure.inv_def,
      Measure.inv_inv]
  rw [hμ, hρc, Measure.map_smul, hprod, ENNReal.smul_def]

end P2mHaarProduct

open MeasureTheory in
open scoped ENNReal in
theorem solution
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [LocallyCompactSpace G]
    [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
    (T S : Subgroup G) [MeasurableSpace T] [BorelSpace T] [MeasurableSpace S] [BorelSpace S]
    (e : T × S ≃ₜ G) (he : ∀ p : T × S, e p = (p.1 : G) * (p.2 : G))
    (μ : Measure G) [μ.IsHaarMeasure] [μ.IsMulRightInvariant]
    (τ : Measure T) [τ.IsHaarMeasure]
    (ν : Measure S) [IsFiniteMeasureOnCompacts ν] [ν.IsMulRightInvariant] [ν.IsOpenPosMeasure] :
    ∃ c : ℝ≥0∞, c ≠ 0 ∧ c ≠ ⊤ ∧ μ = c • Measure.map e (τ.prod ν) :=
  P2mHaarProduct.exists_haar_eq_smul_map T S e he μ τ ν

end
end S_MeasureTheory_Measure_exists_haar_eq_smul_map_mul_prod_of_homeomorph
end P2MW

-- merged from Theorems/Thm_MeasureTheory_Measure_exists_haar_eq_smul_map_mul_prod_of_homeomorph.lean
section
set_option autoImplicit false

open MeasureTheory
open scoped ENNReal

theorem MeasureTheory.Measure.exists_haar_eq_smul_map_mul_prod_of_homeomorph
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [LocallyCompactSpace G]
    [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
    (T S : Subgroup G) [MeasurableSpace T] [BorelSpace T] [MeasurableSpace S] [BorelSpace S]
    (e : T × S ≃ₜ G) (he : ∀ p : T × S, e p = (p.1 : G) * (p.2 : G))
    (μ : Measure G) [μ.IsHaarMeasure] [μ.IsMulRightInvariant]
    (τ : Measure T) [τ.IsHaarMeasure]
    (ν : Measure S) [IsFiniteMeasureOnCompacts ν] [ν.IsMulRightInvariant] [ν.IsOpenPosMeasure] :
    ∃ c : ℝ≥0∞, c ≠ 0 ∧ c ≠ ⊤ ∧ μ = c • Measure.map e (τ.prod ν) := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_Measure_exists_haar_eq_smul_map_mul_prod_of_homeomorph.solution

end
