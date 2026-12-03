import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.AddCircleMulti
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Henselian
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
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Integral.Pi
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_hasSum_fourierCoeff_pi_mul_cexp_of_continuous_of_periodic_of_summable

set_option autoImplicit false

open MeasureTheory Complex

namespace K4Aux44

theorem periodic_intCast {c : ℕ} (F : (Fin c → ℝ) → ℂ)
    (hper : ∀ (θ : Fin c → ℝ) (j : Fin c), F (θ + Pi.single j 1) = F θ)
    (θ : Fin c → ℝ) (k : Fin c → ℤ) : F (θ + fun i => (k i : ℝ)) = F θ := by
  classical
  let P : AddSubgroup (Fin c → ℝ) :=
    { carrier := {v | ∀ θ, F (θ + v) = F θ}
      add_mem' := fun {a b} ha hb θ => by
        show F (θ + (a + b)) = F θ
        rw [← add_assoc, hb, ha]
      zero_mem' := fun θ => by show F (θ + 0) = F θ; rw [add_zero]
      neg_mem' := fun {a} ha θ => by
        show F (θ + -a) = F θ
        have h := ha (θ + -a)
        rw [neg_add_cancel_right] at h
        exact h.symm }
  have hsingle : ∀ (j : Fin c) (n : ℤ), (Pi.single j ((n : ℝ)) : Fin c → ℝ) ∈ P := by
    intro j n
    have h1 : (Pi.single j (1 : ℝ) : Fin c → ℝ) ∈ P := fun θ => hper θ j
    have : (Pi.single j ((n : ℝ)) : Fin c → ℝ) = n • (Pi.single j (1 : ℝ) : Fin c → ℝ) := by
      ext i
      by_cases h : i = j
      · subst h; simp
      · simp [h]
    rw [this]
    exact P.zsmul_mem h1 n
  have hk : (fun i => (k i : ℝ)) ∈ P := by
    have : (fun i => (k i : ℝ)) = ∑ j : Fin c, (Pi.single j ((k j : ℝ)) : Fin c → ℝ) :=
      (Finset.univ_sum_single (fun i => (k i : ℝ))).symm
    rw [this]
    exact P.sum_mem fun j _ => hsingle j (k j)
  exact hk θ

theorem mFourier_coe_apply {c : ℕ} (m : Fin c → ℤ) (x : Fin c → ℝ) :
    UnitAddTorus.mFourier m (fun i => (x i : UnitAddCircle)) =
      cexp (2 * Real.pi * I * ((∑ j, (m j : ℝ) * x j : ℝ) : ℂ)) := by
  simp only [UnitAddTorus.mFourier, ContinuousMap.coe_mk, fourier_coe_apply]
  rw [← Complex.exp_sum]
  congr 1
  push_cast
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  ring

end K4Aux44

open K4Aux44 in
theorem solution
    {c : ℕ} (F : (Fin c → ℝ) → ℂ) (hF : Continuous F)
    (hper : ∀ (θ : Fin c → ℝ) (j : Fin c), F (θ + Pi.single j 1) = F θ)
    (hsum : Summable fun m : Fin c → ℤ =>
      ‖∫ θ in Set.pi Set.univ (fun _ : Fin c => Set.Ico (0 : ℝ) 1),
          F θ * Complex.exp (-(2 * Real.pi * Complex.I * ((∑ j, (m j : ℝ) * θ j : ℝ) : ℂ)))‖)
    (θ : Fin c → ℝ) :
    HasSum (fun m : Fin c → ℤ =>
      (∫ θ' in Set.pi Set.univ (fun _ : Fin c => Set.Ico (0 : ℝ) 1),
          F θ' * Complex.exp (-(2 * Real.pi * Complex.I * ((∑ j, (m j : ℝ) * θ' j : ℝ) : ℂ)))) *
        Complex.exp (2 * Real.pi * Complex.I * ((∑ j, (m j : ℝ) * θ j : ℝ) : ℂ))) (F θ) := by
  classical

  let q : (Fin c → ℝ) → UnitAddTorus (Fin c) := fun θ i => (θ i : UnitAddCircle)
  have hqo : IsOpenQuotientMap q :=
    IsOpenQuotientMap.piMap (f := fun (_ : Fin c) (t : ℝ) => (t : UnitAddCircle))
      fun _ => QuotientAddGroup.isOpenQuotientMap_mk

  let sec : UnitAddTorus (Fin c) → (Fin c → ℝ) := fun x i => ((AddCircle.equivIco (1 : ℝ) 0 (x i) : ℝ))
  have hsec : ∀ θ' : Fin c → ℝ, ∃ k : Fin c → ℤ, sec (q θ') = θ' + fun i => (k i : ℝ) := by
    intro θ'
    refine ⟨fun i => -⌊θ' i⌋, funext fun i => ?_⟩
    show ((AddCircle.equivIco (1 : ℝ) 0 ((θ' i : ℝ) : UnitAddCircle) : ℝ)) = θ' i + ((-⌊θ' i⌋ : ℤ) : ℝ)
    rw [AddCircle.coe_equivIco_mk_apply, div_one, mul_one, Int.fract, Int.cast_neg, sub_eq_add_neg]
  let fF : UnitAddTorus (Fin c) → ℂ := fun x => F (sec x)
  have hfq : ∀ θ', fF (q θ') = F θ' := by
    intro θ'
    obtain ⟨k, hk⟩ := hsec θ'
    show F (sec (q θ')) = F θ'
    rw [hk]
    exact periodic_intCast F hper θ' k
  have hfc : Continuous fF := by
    rw [← hqo.continuous_comp_iff]
    have : fF ∘ q = F := funext hfq
    rw [this]
    exact hF
  let f : C(UnitAddTorus (Fin c), ℂ) := ⟨fF, hfc⟩
  have hfq' : ∀ θ', f (q θ') = F θ' := hfq

  have hcoef : ∀ m : Fin c → ℤ, UnitAddTorus.mFourierCoeff f m =
      ∫ θ' in Set.pi Set.univ (fun _ : Fin c => Set.Ico (0 : ℝ) 1),
        F θ' * cexp (-(2 * Real.pi * I * ((∑ j, (m j : ℝ) * θ' j : ℝ) : ℂ))) := by
    intro m
    rw [UnitAddTorus.mFourierCoeff_eq_integral _ _ (0 : Fin c → ℝ)]
    have hset : {x : Fin c → ℝ | ∀ i, x i ∈ Set.Ioc ((0 : Fin c → ℝ) i) ((0 : Fin c → ℝ) i + 1)}
        =ᵐ[volume] Set.pi Set.univ (fun _ : Fin c => Set.Ico (0 : ℝ) 1) := by
      have h1 : {x : Fin c → ℝ | ∀ i, x i ∈ Set.Ioc ((0 : Fin c → ℝ) i) ((0 : Fin c → ℝ) i + 1)}
          = Set.pi Set.univ (fun i => Set.Ioc ((0 : Fin c → ℝ) i) ((1 : Fin c → ℝ) i)) := by
        ext x; simp
      have h2 : Set.pi Set.univ (fun _ : Fin c => Set.Ico (0 : ℝ) 1)
          = Set.pi Set.univ (fun i => Set.Ico ((0 : Fin c → ℝ) i) ((1 : Fin c → ℝ) i)) := by
        ext x; simp
      rw [h1, h2, volume_pi]
      exact Measure.univ_pi_Ioc_ae_eq_Icc.trans Measure.univ_pi_Ico_ae_eq_Icc.symm
    rw [setIntegral_congr_set hset]
    refine integral_congr_ae (ae_of_all _ fun x => ?_)
    show (UnitAddTorus.mFourier (-m)) (q x) • f (q x) = _
    rw [hfq' x, smul_eq_mul, mul_comm, mFourier_coe_apply]
    congr 2
    push_cast
    simp only [Pi.neg_apply, Int.cast_neg, neg_mul, Finset.sum_neg_distrib, mul_neg]

  have hs : Summable (UnitAddTorus.mFourierCoeff f) := by
    refine Summable.of_norm ?_
    have : (fun m => ‖UnitAddTorus.mFourierCoeff f m‖) = fun m : Fin c → ℤ =>
        ‖∫ θ' in Set.pi Set.univ (fun _ : Fin c => Set.Ico (0 : ℝ) 1),
            F θ' * cexp (-(2 * Real.pi * I * ((∑ j, (m j : ℝ) * θ' j : ℝ) : ℂ)))‖ := funext fun m => by rw [hcoef]
    rw [this]
    exact hsum

  have H := UnitAddTorus.hasSum_mFourier_series_apply_of_summable hs (q θ)
  rw [hfq' θ] at H
  convert H using 2 with m
  rw [hcoef m, smul_eq_mul, mFourier_coe_apply]

end S_MeasureTheory_hasSum_fourierCoeff_pi_mul_cexp_of_continuous_of_periodic_of_summable
end P2MW

-- merged from Theorems/Thm_MeasureTheory_hasSum_fourierCoeff_pi_mul_cexp_of_continuous_of_periodic_of_summable.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.hasSum_fourierCoeff_pi_mul_cexp_of_continuous_of_periodic_of_summable
    {c : ℕ} (F : (Fin c → ℝ) → ℂ) (hF : Continuous F)
    (hper : ∀ (θ : Fin c → ℝ) (j : Fin c), F (θ + Pi.single j 1) = F θ)
    (hsum : Summable fun m : Fin c → ℤ =>
      ‖∫ θ in Set.pi Set.univ (fun _ : Fin c => Set.Ico (0 : ℝ) 1),
          F θ * Complex.exp (-(2 * Real.pi * Complex.I * ((∑ j, (m j : ℝ) * θ j : ℝ) : ℂ)))‖)
    (θ : Fin c → ℝ) :
    HasSum (fun m : Fin c → ℤ =>
      (∫ θ' in Set.pi Set.univ (fun _ : Fin c => Set.Ico (0 : ℝ) 1),
          F θ' * Complex.exp (-(2 * Real.pi * Complex.I * ((∑ j, (m j : ℝ) * θ' j : ℝ) : ℂ)))) *
        Complex.exp (2 * Real.pi * Complex.I * ((∑ j, (m j : ℝ) * θ j : ℝ) : ℂ))) (F θ) := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_hasSum_fourierCoeff_pi_mul_cexp_of_continuous_of_periodic_of_summable.solution

end
