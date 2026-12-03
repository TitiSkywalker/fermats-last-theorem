import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.List
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.MvPolynomial
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MvPolynomial_measure_setOf_eval_eq_zero_of_ne_zero

set_option autoImplicit false

open MeasureTheory
open Filter Topology
open scoped ENNReal

namespace E8A
namespace NS

theorem nhdsNE_zero_neBot (F : Type) [AddGroup F] [TopologicalSpace F] [IsTopologicalAddGroup F]
    (hF : ¬ DiscreteTopology F) : (𝓝[≠] (0 : F)).NeBot := by
  rw [discreteTopology_iff_nhds_ne] at hF
  push_neg at hF
  obtain ⟨x, hx⟩ := hF
  have hx' : (𝓝[≠] x).NeBot := hx
  have h := (Homeomorph.addRight (-x)).isEmbedding.map_nhdsWithin_eq ({x}ᶜ) x
  rw [Set.image_compl_eq (Homeomorph.addRight (-x)).bijective, Set.image_singleton] at h
  simp only [Homeomorph.coe_addRight, add_neg_cancel] at h
  rw [← h]
  exact hx'.map _

theorem pi_fin (F : Type) [Field F] [TopologicalSpace F] [IsTopologicalRing F] [LocallyCompactSpace F]
    [T2Space F] [SecondCountableTopology F] [MeasurableSpace F] [BorelSpace F] (hF : ¬ DiscreteTopology F)
    (μF : Measure F) [μF.IsAddHaarMeasure] :
    ∀ (n : ℕ) (p : MvPolynomial (Fin n) F), p ≠ 0 →
      (Measure.pi fun _ : Fin n => μF) {x | MvPolynomial.eval x p = 0} = 0 := by
  haveI : (𝓝[≠] (0 : F)).NeBot := nhdsNE_zero_neBot F hF
  intro n
  induction n with
  | zero =>
    intro p hp
    have h : {x : Fin 0 → F | MvPolynomial.eval x p = 0} = ∅ := by
      ext x
      simp only [Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false]
      rw [MvPolynomial.eq_C_of_isEmpty p, MvPolynomial.eval_C]
      intro h0
      apply hp
      rw [MvPolynomial.eq_C_of_isEmpty p, h0, MvPolynomial.C_0]
    rw [h, measure_empty]
  | succ n ih =>
    intro p hp
    classical
    set P : Polynomial (MvPolynomial (Fin n) F) := MvPolynomial.finSuccEquiv F n p with hP
    have hP0 : P ≠ 0 := by
      intro h; apply hp
      apply (MvPolynomial.finSuccEquiv F n).injective
      rw [← hP, h, map_zero]
    have hlc : P.leadingCoeff ≠ 0 := Polynomial.leadingCoeff_ne_zero.mpr hP0
    set e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (n + 1) => F) 0 with he
    have hmp : MeasurePreserving e (Measure.pi fun _ : Fin (n + 1) => μF)
        (μF.prod (Measure.pi fun _ : Fin n => μF)) :=
      measurePreserving_piFinSuccAbove (fun _ : Fin (n + 1) => μF) 0
    have hsymm : ∀ q : F × (Fin n → F), e.symm q = (Fin.cons q.1 q.2 : Fin (n + 1) → F) := by
      intro q
      rw [← Fin.insertNth_zero']
      rfl
    have hZm : MeasurableSet {x : Fin (n + 1) → F | MvPolynomial.eval x p = 0} :=
      (isClosed_singleton.preimage (MvPolynomial.continuous_eval p)).measurableSet
    set S : Set (F × (Fin n → F)) := e.symm ⁻¹' {x : Fin (n + 1) → F | MvPolynomial.eval x p = 0} with hSdef
    have hS : MeasurableSet S := hZm.preimage e.symm.measurable
    have hZ : {x : Fin (n + 1) → F | MvPolynomial.eval x p = 0} = e ⁻¹' S := by
      rw [hSdef, ← Set.preimage_comp, MeasurableEquiv.symm_comp_self, Set.preimage_id]
    rw [hZ, hmp.measure_preimage hS.nullMeasurableSet, Measure.prod_apply_symm hS]
    refine (lintegral_congr_ae ?_).trans lintegral_zero
    have hN : (Measure.pi fun _ : Fin n => μF) {y | MvPolynomial.eval y P.leadingCoeff = 0} = 0 :=
      ih _ hlc
    filter_upwards [measure_eq_zero_iff_ae_notMem.mp hN] with y hy
    change ¬ (MvPolynomial.eval y P.leadingCoeff = 0) at hy
    have hQ : P.map (MvPolynomial.eval y) ≠ 0 := by
      intro h
      apply hy
      have := congrArg (fun q => q.coeff P.natDegree) h
      simpa only [Polynomial.coeff_map, Polynomial.coeff_natDegree, Polynomial.coeff_zero] using this
    refine Set.Finite.measure_zero ?_ μF
    refine ((P.map (MvPolynomial.eval y)).roots.toFinset.finite_toSet).subset ?_
    intro x hx
    simp only [Set.mem_preimage, hSdef, Set.mem_setOf_eq, hsymm] at hx
    rw [MvPolynomial.eval_eq_eval_mv_eval', ← hP] at hx
    simp only [Finset.mem_coe, Multiset.mem_toFinset, Polynomial.mem_roots hQ, Polynomial.IsRoot]
    exact hx

theorem nullset (F : Type) [Field F] [TopologicalSpace F] [IsTopologicalRing F] [LocallyCompactSpace F]
    [T2Space F] [SecondCountableTopology F] [MeasurableSpace F] [BorelSpace F] (hF : ¬ DiscreteTopology F)
    (ι : Type) [Fintype ι] (p : MvPolynomial ι F) (hp : p ≠ 0)
    (μ : Measure (ι → F)) [μ.IsAddHaarMeasure] : μ {x | MvPolynomial.eval x p = 0} = 0 := by
  classical
  set μF : Measure F := Measure.addHaar with hμF
  set π : Measure (ι → F) := Measure.pi fun _ : ι => μF with hπ
  have hac : μ ≪ π := Measure.absolutelyContinuous_isAddHaarMeasure μ π
  refine hac ?_
  set σ : ι ≃ Fin (Fintype.card ι) := Fintype.equivFin ι
  have hmp : MeasurePreserving (MeasurableEquiv.piCongrLeft (fun _ : ι => F) σ.symm)
      (Measure.pi fun _ : Fin (Fintype.card ι) => μF) π :=
    measurePreserving_piCongrLeft (fun _ : ι => μF) σ.symm
  have hZm : MeasurableSet {x : ι → F | MvPolynomial.eval x p = 0} :=
    (isClosed_singleton.preimage (MvPolynomial.continuous_eval p)).measurableSet
  rw [← hmp.measure_preimage hZm.nullMeasurableSet]
  have hcoe : ∀ g : Fin (Fintype.card ι) → F,
      ((MeasurableEquiv.piCongrLeft (fun _ : ι => F) σ.symm) g : ι → F) = g ∘ σ := by
    intro g
    funext i
    simp [MeasurableEquiv.piCongrLeft, Equiv.piCongrLeft, Equiv.piCongrLeft']
  have hpre : (MeasurableEquiv.piCongrLeft (fun _ : ι => F) σ.symm) ⁻¹' {x : ι → F | MvPolynomial.eval x p = 0} =
      {g : Fin (Fintype.card ι) → F | MvPolynomial.eval g (MvPolynomial.rename σ p) = 0} := by
    ext g
    simp only [Set.mem_preimage, Set.mem_setOf_eq, MvPolynomial.eval_rename, hcoe]
  rw [hpre]
  exact pi_fin F hF μF _ _ (fun h => hp (MvPolynomial.rename_injective _ σ.injective (h.trans (map_zero _).symm)))

end E8A.NS

theorem solution
    (F : Type) [Field F] [TopologicalSpace F] [IsTopologicalRing F] [LocallyCompactSpace F] [T2Space F]
    [SecondCountableTopology F] [MeasurableSpace F] [BorelSpace F] (hF : ¬ DiscreteTopology F)
    (ι : Type) [Fintype ι] (p : MvPolynomial ι F) (hp : p ≠ 0)
    (μ : Measure (ι → F)) [μ.IsAddHaarMeasure] :
    μ {x : ι → F | MvPolynomial.eval x p = 0} = 0 :=
  E8A.NS.nullset F hF ι p hp μ

end S_MvPolynomial_measure_setOf_eval_eq_zero_of_ne_zero
end P2MW

-- merged from Theorems/Thm_MvPolynomial_measure_setOf_eval_eq_zero_of_ne_zero.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MvPolynomial.measure_setOf_eval_eq_zero_of_ne_zero
    (F : Type) [Field F] [TopologicalSpace F] [IsTopologicalRing F] [LocallyCompactSpace F] [T2Space F]
    [SecondCountableTopology F] [MeasurableSpace F] [BorelSpace F] (hF : ¬ DiscreteTopology F)
    (ι : Type) [Fintype ι] (p : MvPolynomial ι F) (hp : p ≠ 0)
    (μ : Measure (ι → F)) [μ.IsAddHaarMeasure] :
    μ {x : ι → F | MvPolynomial.eval x p = 0} = 0 := by p2m_exact_reverting @_root_.P2MW.S_MvPolynomial_measure_setOf_eval_eq_zero_of_ne_zero.solution

end
