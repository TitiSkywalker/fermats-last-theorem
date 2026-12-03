import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_groupCohomology_isZero_H1_res_units_of_smul_eq

set_option autoImplicit false
open CategoryTheory groupCohomology

namespace M4aHerbrand
namespace H90Res

variable {E M : Type} [Field E] [Field M] [Algebra E M] [FiniteDimensional E M]
  [MulDistribMulAction (M ≃ₐ[E] M) Mˣ]

theorem exists_smul_div_eq
    (hact : ∀ (g : M ≃ₐ[E] M) (a : Mˣ), ((g • a : Mˣ) : M) = g (a : M))
    (S : Subgroup (M ≃ₐ[E] M)) (f : S → Mˣ)
    (hf : ∀ s t : S, f (s * t) = (s : M ≃ₐ[E] M) • f t * f s) :
    ∃ β : Mˣ, ∀ s : S, (s : M ≃ₐ[E] M) • β / β = f s := by
  classical
  haveI : Fintype S := Fintype.ofFinite S

  have hli : LinearIndependent M (fun s : S => ((s : M ≃ₐ[E] M) : M → M)) := by
    refine LinearIndependent.comp (ι' := S) (linearIndependent_monoidHom M M)
      (fun s => ((s : M ≃ₐ[E] M) : M →* M)) ?_
    intro s t h
    apply Subtype.ext
    apply AlgEquiv.ext
    intro x
    exact DFunLike.congr_fun h x

  obtain ⟨z, hz⟩ : ∃ z : M, ∑ s : S, (f s : M) * (s : M ≃ₐ[E] M) z ≠ 0 := by
    by_contra h
    push Not at h
    have h0 := linearIndependent_iff'.1 hli Finset.univ (fun s => (f s : M)) (by
      funext x
      rw [Finset.sum_apply]
      simpa [Pi.smul_apply, smul_eq_mul] using h x) 1 (Finset.mem_univ _)
    exact (f 1).ne_zero h0
  refine ⟨(Units.mk0 _ hz)⁻¹, fun s => ?_⟩

  have hkey : (f s : M) * (s : M ≃ₐ[E] M) (∑ t : S, (f t : M) * (t : M ≃ₐ[E] M) z)
      = ∑ t : S, (f t : M) * (t : M ≃ₐ[E] M) z := by
    have h1 : ∀ t : S, (f s : M) * (s : M ≃ₐ[E] M) ((f t : M) * (t : M ≃ₐ[E] M) z)
        = (f (s * t) : M) * ((s * t : S) : M ≃ₐ[E] M) z := by
      intro t
      rw [hf s t, Units.val_mul, hact, map_mul, Subgroup.coe_mul, AlgEquiv.mul_apply]
      ring
    rw [map_sum, Finset.mul_sum]
    simp_rw [h1]
    exact Fintype.sum_bijective (fun t => s * t) (Group.mulLeft_bijective s) _ _ (fun t => rfl)
  have hsA : (s : M ≃ₐ[E] M) (∑ t : S, (f t : M) * (t : M ≃ₐ[E] M) z) ≠ 0 :=
    (map_ne_zero_iff _ (s : M ≃ₐ[E] M).injective).2 hz
  rw [div_eq_iff_eq_mul, Units.ext_iff, hact, Units.val_mul]
  simp only [Units.val_inv_eq_inv_val, Units.val_mk0, map_inv₀]
  rw [eq_mul_inv_iff_mul_eq₀ hz, inv_mul_eq_iff_eq_mul₀ hsA, mul_comm, hkey]

theorem isZero_H1_res (hact : ∀ (g : M ≃ₐ[E] M) (a : Mˣ), ((g • a : Mˣ) : M) = g (a : M))
    (S : Subgroup (M ≃ₐ[E] M)) :
    Limits.IsZero (groupCohomology (Rep.res S.subtype (Rep.ofMulDistribMulAction (M ≃ₐ[E] M) Mˣ)) 1) := by
  haveI : Subsingleton (groupCohomology (Rep.res S.subtype (Rep.ofMulDistribMulAction (M ≃ₐ[E] M) Mˣ)) 1) := by
    refine ⟨fun a b => ?_⟩
    suffices h : ∀ c : groupCohomology (Rep.res S.subtype (Rep.ofMulDistribMulAction (M ≃ₐ[E] M) Mˣ)) 1, c = 0 by
      rw [h a, h b]
    intro c
    induction c using H1_induction_on with
    | h x =>
      refine (H1π_eq_zero_iff x).2 ?_

      let f : S → Mˣ := fun s => Additive.toMul (show Additive Mˣ from x s)
      have hf : ∀ s t : S, f (s * t) = (s : M ≃ₐ[E] M) • f t * f s := by
        intro s t
        have := (mem_cocycles₁_iff (A := Rep.res S.subtype (Rep.ofMulDistribMulAction (M ≃ₐ[E] M) Mˣ)) x).1 x.2 s t
        change Additive.toMul (show Additive Mˣ from x (s * t)) = _
        rw [this]
        rfl
      obtain ⟨β, hβ⟩ := exists_smul_div_eq hact S f hf
      refine ⟨Additive.ofMul β, funext fun s => ?_⟩
      change Additive.ofMul ((s : M ≃ₐ[E] M) • β) - Additive.ofMul β = x s
      rw [← ofMul_div, hβ s]
      rfl
  exact ModuleCat.isZero_of_subsingleton _

end M4aHerbrand.H90Res

theorem solution
    (E M : Type) [Field E] [Field M] [Algebra E M] [FiniteDimensional E M]
    [MulDistribMulAction (M ≃ₐ[E] M) Mˣ]
    (hactM : ∀ (g : M ≃ₐ[E] M) (a : Mˣ), ((g • a : Mˣ) : M) = g (a : M)) :
    ∀ S : Subgroup (M ≃ₐ[E] M),
      CategoryTheory.Limits.IsZero
        (groupCohomology (Rep.res S.subtype (Rep.ofMulDistribMulAction (M ≃ₐ[E] M) Mˣ)) 1) :=
  fun S => M4aHerbrand.H90Res.isZero_H1_res hactM S

end S_groupCohomology_isZero_H1_res_units_of_smul_eq
end P2MW

-- merged from Theorems/Thm_groupCohomology_isZero_H1_res_units_of_smul_eq.lean
section
set_option autoImplicit false
open CategoryTheory groupCohomology

theorem groupCohomology.isZero_H1_res_units_of_smul_eq
    (E M : Type) [Field E] [Field M] [Algebra E M] [FiniteDimensional E M]
    [MulDistribMulAction (M ≃ₐ[E] M) Mˣ]
    (hactM : ∀ (g : M ≃ₐ[E] M) (a : Mˣ), ((g • a : Mˣ) : M) = g (a : M)) :
    ∀ S : Subgroup (M ≃ₐ[E] M),
      CategoryTheory.Limits.IsZero
        (groupCohomology (Rep.res S.subtype (Rep.ofMulDistribMulAction (M ≃ₐ[E] M) Mˣ)) 1) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_isZero_H1_res_units_of_smul_eq.solution

end
