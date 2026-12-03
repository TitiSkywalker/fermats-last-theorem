import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.EisensteinSeries.Defs
import Mathlib.NumberTheory.ModularForms.EisensteinSeries.Summable
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.WithTop
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Complex.TaylorSeries
import Mathlib.Analysis.Complex.UpperHalfPlane.Exp
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.PSeries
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
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.ModularForms.Identities
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Interval.Finset.Box
import Mathlib.Order.Quotient
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.MvPowerSeries.NoZeroDivisors
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_EisensteinSeries_qExpansion_coeff_zero_of_apply_eq_tsum_eisSummand

set_option autoImplicit false

open scoped MatrixGroups ModularForm Real
open Complex

section QXProof

open Filter
open scoped Topology
open UpperHalfPlane hiding I

noncomputable section

namespace EisensteinSeries
p2m_export "EisensteinSeries" "summable_one_div_norm_rpow summand_bound_of_mem_verticalStrip eisSummand r"
namespace FullLatticeQExp
p2m_open "EisensteinSeries"

theorem natCast_mem_strictPeriods_Gamma (N : ℕ) :
    (N : ℝ) ∈ ((CongruenceSubgroup.Gamma N : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)).strictPeriods := by
  rw [CongruenceSubgroup.strictPeriods_Gamma]
  exact AddSubgroup.mem_zmultiples _

theorem qExpansion_coeff_zero_eq_valueAtInfty (N : ℕ) [NeZero N] (k : ℤ)
    (G : ModularForm (CongruenceSubgroup.Gamma N : Subgroup (GL (Fin 2) ℝ)) k) :
    (qExpansion (N : ℝ) (⇑G)).coeff 0 = valueAtInfty (⇑G) :=
  have hh : (0 : ℝ) < N := by exact_mod_cast NeZero.pos N
  qExpansion_coeff_zero hh
    (ModularFormClass.analyticAt_cuspFunction_zero G hh (natCast_mem_strictPeriods_Gamma N))
    (SlashInvariantFormClass.periodic_comp_ofComplex G (natCast_mem_strictPeriods_Gamma N))

theorem tendsto_valueAtInfty (N : ℕ) [NeZero N] (k : ℤ)
    (G : ModularForm (CongruenceSubgroup.Gamma N : Subgroup (GL (Fin 2) ℝ)) k) :
    Tendsto (⇑G) atImInfty (𝓝 (valueAtInfty (⇑G))) := by
  have hh : (0 : ℝ) < N := by exact_mod_cast NeZero.pos N
  have hΓ := natCast_mem_strictPeriods_Gamma N
  have hanal := ModularFormClass.analyticAt_cuspFunction_zero G hh hΓ
  have hper := SlashInvariantFormClass.periodic_comp_ofComplex G hΓ
  rw [← cuspFunction_apply_zero hh hanal hper]
  exact (hanal.continuousAt.tendsto.comp (qParam_tendsto_atImInfty hh)).congr
    (fun τ ↦ SlashInvariantFormClass.eq_cuspFunction G τ hΓ hh.ne')

def vert (n : ℕ) : ℍ := ⟨(((n : ℝ) + 1 : ℝ) : ℂ) * I, by
  have h : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  simpa using h⟩

theorem coe_vert (n : ℕ) : ((vert n : ℍ) : ℂ) = (((n : ℝ) + 1 : ℝ) : ℂ) * I := rfl

theorem vert_im (n : ℕ) : (vert n).im = (n : ℝ) + 1 := by
  simp [UpperHalfPlane.im, coe_vert]

theorem vert_re (n : ℕ) : (vert n).re = 0 := by
  simp [UpperHalfPlane.re, coe_vert]

theorem tendsto_vert_atImInfty : Tendsto vert atTop atImInfty := by
  simp only [atImInfty, tendsto_comap_iff, Function.comp_def, vert_im]
  exact tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop

theorem vert_mem_verticalStrip (n : ℕ) : vert n ∈ verticalStrip 0 1 := by
  rw [mem_verticalStrip_iff, vert_re, vert_im, abs_zero]
  exact ⟨le_rfl, by simp⟩

theorem norm_eisSummand_le_of_mem_verticalStrip {k : ℤ} (hk : 0 ≤ k) (x : Fin 2 → ℤ)
    {A B : ℝ} (hB : 0 < B) {z : ℍ} (hz : z ∈ verticalStrip A B) :
    ‖eisSummand k x z‖ ≤ r ⟨⟨A, B⟩, hB⟩ ^ (-k : ℝ) * ‖x‖ ^ (-k) := by
  have hk' : (0 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
  simpa only [eisSummand, one_div, ← zpow_neg, norm_zpow, ← Real.rpow_intCast, Int.cast_neg] using
    summand_bound_of_mem_verticalStrip hk' x hB hz

theorem eisSummand_of_apply_zero_eq_zero (k : ℤ) {x : Fin 2 → ℤ} (hx : x 0 = 0) (z : ℍ) :
    eisSummand k x z = ((x 1 : ℤ) : ℂ) ^ (-k) := by
  simp [eisSummand, hx]

theorem tendsto_eisSummand_vert {k : ℤ} (hk : 0 < k) {x : Fin 2 → ℤ} (hx : x 0 ≠ 0) :
    Tendsto (fun n ↦ eisSummand k x (vert n)) atTop (𝓝 0) := by
  rw [tendsto_zero_iff_norm_tendsto_zero]
  simp only [eisSummand, norm_zpow]
  refine (tendsto_zpow_atTop_zero (by omega : -k < 0)).comp ?_

  have him : ∀ n : ℕ, (((x 0 : ℤ) : ℂ) * (vert n : ℂ) + ((x 1 : ℤ) : ℂ)).im = (x 0 : ℝ) * ((n : ℝ) + 1) := by
    intro n
    simp [coe_vert]
  have hx1 : (1 : ℝ) ≤ |((x 0 : ℤ) : ℝ)| := by
    rw [← Int.cast_abs]
    exact_mod_cast Int.one_le_abs hx
  refine tendsto_atTop_mono (fun n ↦ ?_)
    (tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ ↦ (n : ℝ) + 1) atTop atTop)
  calc (n : ℝ) + 1 ≤ |((x 0 : ℤ) : ℝ)| * ((n : ℝ) + 1) := le_mul_of_one_le_left (by positivity) hx1
    _ = |(((x 0 : ℤ) : ℂ) * (vert n : ℂ) + ((x 1 : ℤ) : ℂ)).im| := by
        rw [him, abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (n : ℝ) + 1)]
    _ ≤ ‖((x 0 : ℤ) : ℂ) * (vert n : ℂ) + ((x 1 : ℤ) : ℂ)‖ := abs_im_le_norm _

section RowZero

variable (N : ℕ) [NeZero N] (v : Fin 2 → ZMod N)

def rowZero (hv : v 0 = 0) (n : ℤ) : {x : Fin 2 → ℤ // ((↑) : ℤ → ZMod N) ∘ x = v} :=
  ⟨![0, ((v 1).val : ℤ) + N * n], by
    funext i
    fin_cases i
    · simp [hv]
    · simp⟩

theorem rowZero_apply_zero (hv : v 0 = 0) (n : ℤ) : (rowZero N v hv n).1 0 = 0 := rfl

theorem rowZero_apply_one (hv : v 0 = 0) (n : ℤ) :
    (rowZero N v hv n).1 1 = ((v 1).val : ℤ) + N * n := rfl

theorem rowZero_injective (hv : v 0 = 0) : Function.Injective (rowZero N v hv) := by
  intro a b h
  have h1 := congr_arg (fun x : {x : Fin 2 → ℤ // ((↑) : ℤ → ZMod N) ∘ x = v} ↦ x.1 1) h
  simp only [rowZero_apply_one, add_right_inj] at h1
  exact Int.eq_of_mul_eq_mul_left (by exact_mod_cast NeZero.ne N) h1

theorem exists_rowZero_eq {x : {x : Fin 2 → ℤ // ((↑) : ℤ → ZMod N) ∘ x = v}} (hx : x.1 0 = 0) :
    ∃ (hv : v 0 = 0) (n : ℤ), rowZero N v hv n = x := by
  have h0 : v 0 = 0 := by
    have := congr_fun x.2 0
    simp only [Function.comp_apply, hx, Int.cast_zero] at this
    exact this.symm
  have h1 : ((x.1 1 : ℤ) : ZMod N) = (((v 1).val : ℤ) : ZMod N) := by
    have := congr_fun x.2 1
    simp only [Function.comp_apply] at this
    rw [this, Int.cast_natCast, ZMod.natCast_zmod_val]
  obtain ⟨m, hm⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mp h1
  refine ⟨h0, -m, Subtype.ext ?_⟩
  funext i
  fin_cases i
  · simp [rowZero, hx]
  · have h2 : (x.1 1 : ℤ) = ((v 1).val : ℤ) + N * -m := by linarith
    simp [rowZero, h2]

end RowZero

theorem qExpansion_coeff_zero_of_apply_eq_tsum_eisSummand
    (N : ℕ) [NeZero N] (k : ℕ) (hk : 3 ≤ k) (v : Fin 2 → ZMod N)
    (G : ModularForm (CongruenceSubgroup.Gamma N : Subgroup (GL (Fin 2) ℝ)) (k : ℤ))
    (hG : ∀ τ : UpperHalfPlane,
      G τ = ∑' x : {x : Fin 2 → ℤ // ((↑) : ℤ → ZMod N) ∘ x = v}, EisensteinSeries.eisSummand (k : ℤ) x.1 τ) :
    (UpperHalfPlane.qExpansion (N : ℝ) (⇑G)).coeff 0 =
      if v 0 = 0 then ∑' n : ℤ, 1 / ((((v 1).val : ℕ) : ℂ) + (N : ℂ) * (n : ℂ)) ^ k else 0 := by

  let g : {x : Fin 2 → ℤ // ((↑) : ℤ → ZMod N) ∘ x = v} → ℂ :=
    fun x ↦ if x.1 0 = 0 then ((x.1 1 : ℤ) : ℂ) ^ (-(k : ℤ)) else 0
  have hk' : (2 : ℝ) < ((k : ℤ) : ℝ) := by
    have : (3 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
    push_cast
    linarith
  have p_sum : Summable fun x : {x : Fin 2 → ℤ // ((↑) : ℤ → ZMod N) ∘ x = v} ↦ ‖x.val‖ ^ (-(k : ℤ)) :=
    mod_cast (summable_one_div_norm_rpow hk').subtype _
  have hlim : Tendsto (fun n ↦ G (vert n)) atTop (𝓝 (∑' x, g x)) := by
    simp only [hG]
    refine tendsto_tsum_of_dominated_convergence
      (p_sum.mul_left (r ⟨⟨0, 1⟩, one_pos⟩ ^ (-(k : ℤ) : ℝ))) (fun x ↦ ?_) ?_
    · by_cases hx : x.1 0 = 0
      · simp only [g, if_pos hx, eisSummand_of_apply_zero_eq_zero _ hx]
        exact tendsto_const_nhds
      · simp only [g, if_neg hx]
        exact tendsto_eisSummand_vert (by exact_mod_cast (by omega : 0 < k)) hx
    · exact Eventually.of_forall fun n x ↦
        norm_eisSummand_le_of_mem_verticalStrip (by exact_mod_cast (Nat.zero_le k)) x.1 one_pos
          (vert_mem_verticalStrip n)
  have hval : valueAtInfty (⇑G) = ∑' x, g x :=
    tendsto_nhds_unique ((tendsto_valueAtInfty N k G).comp tendsto_vert_atImInfty) hlim
  rw [qExpansion_coeff_zero_eq_valueAtInfty, hval]
  split_ifs with hv
  ·
    have hsupp : Function.support g ⊆ Set.range (rowZero N v hv) := by
      intro x hx
      have hx0 : x.1 0 = 0 := by
        by_contra h
        exact hx (if_neg h)
      obtain ⟨_, n, hn⟩ := exists_rowZero_eq N v hx0
      exact ⟨n, hn⟩
    rw [← (rowZero_injective N v hv).tsum_eq hsupp]
    refine tsum_congr fun n ↦ ?_
    simp only [g, rowZero_apply_zero, if_true, rowZero_apply_one, zpow_neg, zpow_natCast, one_div]
    push_cast
    rfl
  · have hg : ∀ x : {x : Fin 2 → ℤ // ((↑) : ℤ → ZMod N) ∘ x = v}, g x = 0 := by
      intro x
      refine if_neg fun hx0 ↦ hv ?_
      obtain ⟨hv', -, -⟩ := exists_rowZero_eq N v hx0
      exact hv'
    simp [hg]

end EisensteinSeries.FullLatticeQExp

end

end QXProof

theorem solution
    (N : ℕ) [NeZero N] (k : ℕ) (hk : 3 ≤ k) (v : Fin 2 → ZMod N)
    (G : ModularForm (CongruenceSubgroup.Gamma N : Subgroup (GL (Fin 2) ℝ)) (k : ℤ))
    (hG : ∀ τ : UpperHalfPlane,
      G τ = ∑' x : {x : Fin 2 → ℤ // ((↑) : ℤ → ZMod N) ∘ x = v}, EisensteinSeries.eisSummand (k : ℤ) x.1 τ) :
    (UpperHalfPlane.qExpansion (N : ℝ) (⇑G)).coeff 0 =
      if v 0 = 0 then ∑' n : ℤ, 1 / ((((v 1).val : ℕ) : ℂ) + (N : ℂ) * (n : ℂ)) ^ k else 0 :=
  EisensteinSeries.FullLatticeQExp.qExpansion_coeff_zero_of_apply_eq_tsum_eisSummand N k hk v G hG

end S_EisensteinSeries_qExpansion_coeff_zero_of_apply_eq_tsum_eisSummand
end P2MW

-- merged from Theorems/Thm_EisensteinSeries_qExpansion_coeff_zero_of_apply_eq_tsum_eisSummand.lean
section
set_option autoImplicit false

open scoped MatrixGroups ModularForm Real
open Complex

theorem EisensteinSeries.qExpansion_coeff_zero_of_apply_eq_tsum_eisSummand
    (N : ℕ) [NeZero N] (k : ℕ) (hk : 3 ≤ k) (v : Fin 2 → ZMod N)
    (G : ModularForm (CongruenceSubgroup.Gamma N : Subgroup (GL (Fin 2) ℝ)) (k : ℤ))
    (hG : ∀ τ : UpperHalfPlane,
      G τ = ∑' x : {x : Fin 2 → ℤ // ((↑) : ℤ → ZMod N) ∘ x = v}, EisensteinSeries.eisSummand (k : ℤ) x.1 τ) :
    (UpperHalfPlane.qExpansion (N : ℝ) (⇑G)).coeff 0 =
      if v 0 = 0 then ∑' n : ℤ, 1 / ((((v 1).val : ℕ) : ℂ) + (N : ℂ) * (n : ℂ)) ^ k else 0 := by p2m_exact_reverting @_root_.P2MW.S_EisensteinSeries_qExpansion_coeff_zero_of_apply_eq_tsum_eisSummand.solution

end
