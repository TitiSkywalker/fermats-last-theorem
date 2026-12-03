import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.ChartedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.StructureGroupoid
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Completion
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.IsLocalHomeomorph
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Complex_exists_trivialization_add_pow

set_option autoImplicit false

namespace PowTrivialization

open Complex

theorem mem_slitPlane_of_ray_avoid {b z : ℂ} {θ : ℝ}
    (hray : ∀ t : ℝ, 0 ≤ t → b + t * Complex.exp (θ * I) ≠ z) :
    (z - b) * Complex.exp ((Real.pi - θ) * I) ∈ slitPlane := by
  set w := (z - b) * Complex.exp ((Real.pi - θ) * I) with hw
  by_contra hcon
  rw [mem_slitPlane_iff] at hcon
  push Not at hcon
  obtain ⟨hre, him⟩ := hcon
  have hwre : w = (w.re : ℂ) := by
    apply Complex.ext
    · rfl
    · simpa using him
  have hw0 : (z - b) * Complex.exp ((↑Real.pi - ↑θ) * I) = (w.re : ℂ) := by
    rw [← hw]
    exact hwre
  have h4 : Complex.exp ((↑Real.pi - ↑θ) * I) * Complex.exp ((↑θ - ↑Real.pi) * I) = 1 := by
    rw [← Complex.exp_add,
      show ((↑Real.pi - ↑θ) * I + (↑θ - ↑Real.pi) * I : ℂ) = 0 by ring,
      Complex.exp_zero]
  have hkey : z - b = (w.re : ℂ) * Complex.exp ((↑θ - ↑Real.pi) * I) := by
    calc z - b
        = (z - b) * (Complex.exp ((↑Real.pi - ↑θ) * I)
            * Complex.exp ((↑θ - ↑Real.pi) * I)) := by rw [h4, mul_one]
    _ = (w.re : ℂ) * Complex.exp ((↑θ - ↑Real.pi) * I) := by rw [← mul_assoc, hw0]
  have hexp2 : Complex.exp ((↑θ - ↑Real.pi) * I) = -Complex.exp (↑θ * I) := by
    rw [show ((↑θ - ↑Real.pi) * I : ℂ) = ↑θ * I + -(↑Real.pi * I) by ring,
      Complex.exp_add, Complex.exp_neg, Complex.exp_pi_mul_I]
    field_simp
  refine hray (-w.re) (by linarith) ?_
  have hz : z = b + (w.re : ℂ) * -Complex.exp (↑θ * I) := by
    rw [← hexp2]
    linear_combination hkey
  rw [hz]
  push_cast
  ring

noncomputable def rootBranch (b : ℂ) (θ : ℝ) (e : ℕ) (z : ℂ) : ℂ :=
  Complex.exp (Complex.log ((z - b) * Complex.exp ((Real.pi - θ) * I)) / e)
    * Complex.exp (((θ - Real.pi : ℝ)) * I / e)

theorem rootBranch_ne_zero (b : ℂ) (θ : ℝ) (e : ℕ) (z : ℂ) :
    rootBranch b θ e z ≠ 0 :=
  mul_ne_zero (Complex.exp_ne_zero _) (Complex.exp_ne_zero _)

theorem rootBranch_pow {b z : ℂ} {θ : ℝ} {e : ℕ} (he : e ≠ 0)
    (hray : ∀ t : ℝ, 0 ≤ t → b + t * Complex.exp (θ * I) ≠ z) :
    rootBranch b θ e z ^ e = z - b := by
  have hsp := mem_slitPlane_of_ray_avoid hray
  have hne : (z - b) * Complex.exp ((Real.pi - θ) * I) ≠ 0 :=
    slitPlane_ne_zero hsp
  have heC : (e : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr he
  rw [rootBranch, mul_pow, ← Complex.exp_nat_mul, ← Complex.exp_nat_mul,
    mul_div_cancel₀ _ heC, Complex.exp_log hne]
  have h2 : (e : ℂ) * (((θ - Real.pi : ℝ)) * I / e) = ((θ - Real.pi : ℝ)) * I := by
    field_simp
  rw [h2, mul_assoc, ← Complex.exp_add,
    show ((↑Real.pi - ↑θ) * I + ((θ - Real.pi : ℝ) : ℂ) * I : ℂ) = 0 by push_cast; ring,
    Complex.exp_zero, mul_one]

theorem continuousOn_rootBranch (b : ℂ) (θ : ℝ) (e : ℕ) {U : Set ℂ}
    (hray : ∀ z ∈ U, ∀ t : ℝ, 0 ≤ t → b + t * Complex.exp (θ * I) ≠ z) :
    ContinuousOn (rootBranch b θ e) U := by
  refine ContinuousOn.mul ?_ continuousOn_const
  refine ContinuousOn.cexp ?_
  refine ContinuousOn.div_const ?_ _
  refine ContinuousOn.clog ?_ ?_
  · fun_prop
  · intro z hz
    exact mem_slitPlane_of_ray_avoid (hray z hz)

section Assembly

theorem exists_evenlyCovered_data {b : ℂ} {θ : ℝ} {e : ℕ} (he : e ≠ 0)
    {U : Set ℂ}
    (hray : ∀ z ∈ U, ∀ t : ℝ, 0 ≤ t → b + t * Complex.exp (θ * I) ≠ z) :
    ∃ H : ((fun ζ : ℂ => b + ζ ^ e) ⁻¹' U) ≃ₜ U × Fin e,
      ∀ ζ, ((H ζ).1 : ℂ) = b + (ζ : ℂ) ^ e := by
  classical
  haveI : NeZero e := ⟨he⟩
  set g : ℂ → ℂ := fun ζ => b + ζ ^ e with hg
  set σ : ℂ → ℂ := rootBranch b θ e with hσdef
  set ω : ℂ := Complex.exp (2 * Real.pi * I / e) with hω
  have hprim : IsPrimitiveRoot ω e := Complex.isPrimitiveRoot_exp e he
  have hωe : ω ^ e = 1 := hprim.pow_eq_one
  have hgU : ∀ ζ : g ⁻¹' U, g (ζ : ℂ) ∈ U := fun ζ => ζ.2
  have hσ_pow : ∀ z ∈ U, σ z ^ e = z - b := fun z hz => rootBranch_pow he (hray z hz)
  have hσ_ne : ∀ z : ℂ, σ z ≠ 0 := fun z => rootBranch_ne_zero b θ e z
  have hbU : b ∉ U := fun hbU => hray b hbU 0 le_rfl (by simp)
  have hgcont : Continuous g := by fun_prop
  have hσU : ContinuousOn σ U := continuousOn_rootBranch b θ e hray

  have hΦg : ∀ (z : U) (j : Fin e), g (ω ^ (j : ℕ) * σ (z : ℂ)) = (z : ℂ) := by
    intro z j
    show b + (ω ^ (j : ℕ) * σ (z : ℂ)) ^ e = (z : ℂ)
    rw [mul_pow, ← pow_mul, mul_comm (j : ℕ) e, pow_mul, hωe, one_pow, one_mul,
      hσ_pow _ z.2]
    ring
  have hΦmem : ∀ (z : U) (j : Fin e), ω ^ (j : ℕ) * σ (z : ℂ) ∈ g ⁻¹' U := by
    intro z j
    rw [Set.mem_preimage, hΦg z j]
    exact z.2

  have hroot : ∀ ζ : g ⁻¹' U, ((ζ : ℂ) / σ (g (ζ : ℂ))) ^ e = 1 := by
    intro ζ
    have hζ_pow : (ζ : ℂ) ^ e = g (ζ : ℂ) - b := by
      show (ζ : ℂ) ^ e = (b + (ζ : ℂ) ^ e) - b
      ring
    rw [div_pow, hσ_pow _ (hgU ζ), hζ_pow]
    refine div_self ?_
    intro h0
    exact hbU (sub_eq_zero.mp h0 ▸ hgU ζ)
  have hidx : ∀ ζ : g ⁻¹' U, ∃ i < e, ω ^ i = (ζ : ℂ) / σ (g (ζ : ℂ)) := fun ζ =>
    hprim.eq_pow_of_pow_eq_one (hroot ζ)
  set idx : g ⁻¹' U → Fin e := fun ζ =>
    ⟨(hidx ζ).choose, (hidx ζ).choose_spec.1⟩ with hidx_def
  have hidx_spec : ∀ ζ : g ⁻¹' U, (ζ : ℂ) = ω ^ ((idx ζ : Fin e) : ℕ) * σ (g (ζ : ℂ)) :=
    fun ζ => (div_eq_iff (hσ_ne _)).mp (hidx ζ).choose_spec.2.symm
  have hidx_unique : ∀ (ζ : g ⁻¹' U) (j : Fin e),
      (ζ : ℂ) = ω ^ (j : ℕ) * σ (g (ζ : ℂ)) → idx ζ = j := by
    intro ζ j hj
    have h1 : ω ^ (j : ℕ) * σ (g (ζ : ℂ)) = ω ^ ((idx ζ : Fin e) : ℕ) * σ (g (ζ : ℂ)) :=
      hj.symm.trans (hidx_spec ζ)
    have h2 : ω ^ (j : ℕ) = ω ^ ((idx ζ : Fin e) : ℕ) :=
      mul_right_cancel₀ (hσ_ne _) h1
    exact Fin.ext (hprim.pow_inj (idx ζ).2 j.2 h2.symm)

  let E : g ⁻¹' U ≃ U × Fin e :=
    { toFun := fun ζ => (⟨g (ζ : ℂ), hgU ζ⟩, idx ζ)
      invFun := fun p => ⟨ω ^ (p.2 : ℕ) * σ (p.1 : ℂ), hΦmem p.1 p.2⟩
      left_inv := fun ζ => Subtype.ext (hidx_spec ζ).symm
      right_inv := fun p => by
        have hfst : g (ω ^ (p.2 : ℕ) * σ (p.1 : ℂ)) = (p.1 : ℂ) := hΦg p.1 p.2
        refine Prod.ext (Subtype.ext hfst) ?_
        refine hidx_unique _ p.2 ?_
        show (ω ^ (p.2 : ℕ) * σ (p.1 : ℂ) : ℂ)
          = ω ^ (p.2 : ℕ) * σ (g (ω ^ (p.2 : ℕ) * σ (p.1 : ℂ)))
        rw [hfst] }

  set q : g ⁻¹' U → ℂ := fun ζ => (ζ : ℂ) / σ (g (ζ : ℂ)) with hq
  have hσg : Continuous fun ζ : g ⁻¹' U => σ (g (ζ : ℂ)) :=
    hσU.comp_continuous (hgcont.comp continuous_subtype_val) (fun ζ => hgU ζ)
  have hqcont : Continuous q :=
    continuous_subtype_val.div hσg (fun ζ => hσ_ne _)
  have hq_eq : ∀ ζ, q ζ = ω ^ ((idx ζ : Fin e) : ℕ) := by
    intro ζ
    show (ζ : ℂ) / σ (g (ζ : ℂ)) = ω ^ ((idx ζ : Fin e) : ℕ)
    rw [div_eq_iff (hσ_ne _)]
    exact hidx_spec ζ
  have hfib : ∀ j : Fin e,
      idx ⁻¹' {j} = q ⁻¹' ((Set.range fun k : Fin e => ω ^ (k : ℕ)) \ {ω ^ (j : ℕ)})ᶜ := by
    intro j
    ext ζ
    simp only [Set.mem_preimage, Set.mem_singleton_iff, Set.mem_compl_iff, Set.mem_diff,
      Set.mem_range, not_and, not_not]
    constructor
    · intro hj hrange
      rw [hq_eq ζ, show idx ζ = j from hj]
    · intro himp
      have h1 : q ζ = ω ^ (j : ℕ) := himp ⟨idx ζ, (hq_eq ζ).symm⟩
      refine hidx_unique ζ j ?_
      rw [← h1]
      show (ζ : ℂ) = (ζ : ℂ) / σ (g (ζ : ℂ)) * σ (g (ζ : ℂ))
      rw [div_mul_cancel₀ _ (hσ_ne _)]
  have hidx_cont : Continuous idx := by
    rw [continuous_def]
    intro s _
    have hdecomp : idx ⁻¹' s = ⋃ j ∈ s, idx ⁻¹' {j} := by
      ext ζ
      simp
    rw [hdecomp]
    refine isOpen_biUnion fun j _ => ?_
    rw [hfib j]
    refine (IsClosed.preimage hqcont ?_).isOpen_compl
    exact ((Set.finite_range fun k : Fin e => ω ^ (k : ℕ)).subset Set.diff_subset).isClosed

  refine ⟨{ toEquiv := E
            continuous_toFun := ?_
            continuous_invFun := ?_ }, ?_⟩
  · refine Continuous.prodMk ?_ hidx_cont
    exact (hgcont.comp continuous_subtype_val).subtype_mk _
  · refine Continuous.subtype_mk ?_ _
    refine Continuous.mul ?_ ?_
    · exact (continuous_of_discreteTopology (α := Fin e)
        (f := fun j : Fin e => ω ^ (j : ℕ))).comp continuous_snd
    · exact hσU.comp_continuous (continuous_subtype_val.comp continuous_fst)
        (fun p => p.1.2)
  · intro ζ
    rfl

end Assembly

end PowTrivialization

theorem solution {b : ℂ} {θ : ℝ} {e : ℕ} (he : e ≠ 0) {U : Set ℂ}
    (hray : ∀ z ∈ U, ∀ t : ℝ, 0 ≤ t → b + t * Complex.exp (θ * Complex.I) ≠ z) :
    ∃ H : ((fun ζ : ℂ => b + ζ ^ e) ⁻¹' U) ≃ₜ U × Fin e,
      ∀ ζ, ((H ζ).1 : ℂ) = b + (ζ : ℂ) ^ e := by
  exact PowTrivialization.exists_evenlyCovered_data (he := he) (hray := hray)

end S_Complex_exists_trivialization_add_pow
end P2MW

-- merged from Theorems/Thm_Complex_exists_trivialization_add_pow.lean
section
theorem Complex.exists_trivialization_add_pow {b : ℂ} {θ : ℝ} {e : ℕ} (he : e ≠ 0) {U : Set ℂ}
    (hray : ∀ z ∈ U, ∀ t : ℝ, 0 ≤ t → b + t * Complex.exp (θ * Complex.I) ≠ z) :
    ∃ H : ((fun ζ : ℂ => b + ζ ^ e) ⁻¹' U) ≃ₜ U × Fin e,
      ∀ ζ, ((H ζ).1 : ℂ) = b + (ζ : ℂ) ^ e := by p2m_exact_reverting @_root_.P2MW.S_Complex_exists_trivialization_add_pow.solution

end
