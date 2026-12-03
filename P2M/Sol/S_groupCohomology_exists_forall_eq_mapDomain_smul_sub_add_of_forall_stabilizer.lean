import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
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
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_groupCohomology_exists_forall_eq_mapDomain_smul_sub_add_of_forall_stabilizer

set_option autoImplicit false

theorem solution
    {G : Type} [Group G] [Finite G] {X : Type} [MulAction G X]
    (ν : G → G → X →₀ ℤ)
    (hν : ∀ g h k : G, Finsupp.mapDomain (g • ·) (ν h k) - ν (g * h) k + ν g (h * k) - ν g h = 0)
    (hloc : ∀ x₀ : X, ∃ β : ↥(MulAction.stabilizer G x₀) → ℤ,
      ∀ s t : ↥(MulAction.stabilizer G x₀), ν s t x₀ = β s + β t - β (s * t)) :
    ∃ μ : G → X →₀ ℤ, ∀ g h : G, ν g h = Finsupp.mapDomain (g • ·) (μ h) - μ (g * h) + μ g := by
  classical
  haveI : Fintype G := Fintype.ofFinite G

  have hmd : ∀ (g : G) (φ : X →₀ ℤ) (x : X), Finsupp.mapDomain (g • ·) φ x = φ (g⁻¹ • x) := fun g φ x => by
    conv_lhs => rw [← smul_inv_smul g x]
    exact Finsupp.mapDomain_apply (MulAction.injective g) φ (g⁻¹ • x)

  have hcoc : ∀ (g h j : G) (x : X),
      ν h j (g⁻¹ • x) - ν (g * h) j x + ν g (h * j) x - ν g h x = 0 := by
    intro g h j x
    have e := DFunLike.congr_fun (hν g h j) x
    simp only [Finsupp.sub_apply, Finsupp.add_apply, hmd, Finsupp.coe_zero, Pi.zero_apply] at e
    linarith

  have hst' : ∀ x₀ : X, ∃ β : G → ℤ, ∀ s t : G, s • x₀ = x₀ → t • x₀ = x₀ →
      ν s t x₀ = β s + β t - β (s * t) := by
    intro x₀
    obtain ⟨β, hβ⟩ := hloc x₀
    refine ⟨fun g => if hg : g ∈ MulAction.stabilizer G x₀ then β ⟨g, hg⟩ else 0, fun s t hs ht => ?_⟩
    have hs' : s ∈ MulAction.stabilizer G x₀ := MulAction.mem_stabilizer_iff.mpr hs
    have ht' : t ∈ MulAction.stabilizer G x₀ := MulAction.mem_stabilizer_iff.mpr ht
    have hst'' : s * t ∈ MulAction.stabilizer G x₀ := mul_mem hs' ht'
    simp only [dif_pos hs', dif_pos ht', dif_pos hst'']
    exact hβ ⟨s, hs'⟩ ⟨t, ht'⟩
  choose β hβ using hst'

  let rep : X → X := fun x => (Quotient.mk (MulAction.orbitRel G X) x).out
  have hrep : ∀ x, ∃ t : G, t • rep x = x := fun x => by
    have : rep x ∈ MulAction.orbit G x := Quotient.mk_out (s := MulAction.orbitRel G X) x
    obtain ⟨g, hg⟩ := this
    exact ⟨g⁻¹, by rw [← hg]; simp⟩
  have hrep_smul : ∀ (g : G) (x : X), rep (g • x) = rep x := fun g x => by
    show (Quotient.mk (MulAction.orbitRel G X) (g • x)).out = (Quotient.mk (MulAction.orbitRel G X) x).out
    congr 1
    exact Quotient.sound ⟨g, rfl⟩
  choose t ht using hrep
  have htinv : ∀ x, (t x)⁻¹ • x = rep x := fun x => by rw [inv_smul_eq_iff, ht x]

  have hu : ∀ (g : G) (x : X), ((t x)⁻¹ * g * t (g⁻¹ • x)) • rep x = rep x := by
    intro g x
    calc ((t x)⁻¹ * g * t (g⁻¹ • x)) • rep x
        = (t x)⁻¹ • g • t (g⁻¹ • x) • rep (g⁻¹ • x) := by rw [hrep_smul, mul_smul, mul_smul]
      _ = rep x := by rw [ht, smul_inv_smul, htinv]

  let Y : Finset X := Finset.univ.biUnion fun p : G × G × G =>
    (ν p.2.1 p.2.2).support.image fun x => p.1 • x
  have hY : ∀ x, x ∉ Y → ∀ (k a c : G), ν a c (k • x) = 0 := by
    intro x hx k a c
    by_contra h
    exact hx (Finset.mem_biUnion.mpr ⟨(k⁻¹, a, c), Finset.mem_univ _,
      Finset.mem_image.mpr ⟨k • x, Finsupp.mem_support_iff.mpr h, inv_smul_smul k x⟩⟩)
  have hYsmul : ∀ (g : G) (x : X), x ∉ Y → g • x ∉ Y := by
    intro g x hx hgx
    obtain ⟨p, -, hp⟩ := Finset.mem_biUnion.mp hgx
    obtain ⟨z, hz, hzx⟩ := Finset.mem_image.mp hp
    have hz' : z = (p.1⁻¹ * g) • x := by rw [mul_smul, ← hzx, inv_smul_smul]
    exact (Finsupp.mem_support_iff.mp hz) (hz' ▸ hY x hx (p.1⁻¹ * g) p.2.1 p.2.2)

  let M : G → X → ℤ := fun g x => if x ∈ Y then
      ν g (t (g⁻¹ • x)) x - ν (t x) ((t x)⁻¹ * g * t (g⁻¹ • x)) x
        + β (rep x) ((t x)⁻¹ * g * t (g⁻¹ • x)) else 0
  have hMsupp : ∀ (g : G) (x : X), M g x ≠ 0 → x ∈ Y := fun g x h => by
    by_contra hx
    exact h (if_neg hx)
  let μ : G → X →₀ ℤ := fun g => Finsupp.onFinset Y (M g) (hMsupp g)
  have hμ : ∀ (g : G) (x : X), μ g x = M g x := fun g x => rfl
  refine ⟨μ, fun g h => Finsupp.ext fun x => ?_⟩
  rw [Finsupp.add_apply, Finsupp.sub_apply, hmd, hμ, hμ, hμ]
  by_cases hx : x ∈ Y
  · have hy : g⁻¹ • x ∈ Y := by
      by_contra hy
      exact hYsmul g _ hy (by rwa [smul_inv_smul])
    simp only [M, if_pos hx, if_pos hy]
    have hz' : (g * h)⁻¹ • x = h⁻¹ • g⁻¹ • x := by rw [mul_inv_rev, mul_smul]
    rw [hz', hrep_smul]

    set y : X := g⁻¹ • x with hy_def
    set z : X := h⁻¹ • y with hz_def
    set u : G := (t x)⁻¹ * g * t y with hu_def
    set w : G := (t y)⁻¹ * h * t z with hw_def
    have huw : (t x)⁻¹ * (g * h) * t z = u * w := by
      simp only [hu_def, hw_def]; group
    rw [huw]
    have e1 : g * t y = t x * u := by simp only [hu_def]; group
    have e2 : h * t z = t y * w := by simp only [hw_def]; group
    have hux : u • rep x = rep x := hu g x
    have hwx : w • rep x = rep x := by
      have := hu h y
      rwa [hrep_smul] at this
    have hA := hcoc g h (t z) x
    have hB := hcoc g (t y) w x
    have hC := hcoc (t x) u w x
    rw [e1, ← e2, ← hy_def] at hB
    rw [← hy_def] at hA
    rw [htinv, hβ (rep x) u w hux hwx] at hC
    linarith
  · have hy : g⁻¹ • x ∉ Y := hYsmul _ _ hx
    simp only [M, if_neg hx, if_neg hy]
    have h0 := hY x hx 1 g h
    rw [one_smul] at h0
    rw [h0]; ring

end S_groupCohomology_exists_forall_eq_mapDomain_smul_sub_add_of_forall_stabilizer
end P2MW

-- merged from Theorems/Thm_groupCohomology_exists_forall_eq_mapDomain_smul_sub_add_of_forall_stabilizer.lean
section
set_option autoImplicit false

theorem groupCohomology.exists_forall_eq_mapDomain_smul_sub_add_of_forall_stabilizer
    {G : Type} [Group G] [Finite G] {X : Type} [MulAction G X]
    (ν : G → G → X →₀ ℤ)
    (hν : ∀ g h k : G, Finsupp.mapDomain (g • ·) (ν h k) - ν (g * h) k + ν g (h * k) - ν g h = 0)
    (hloc : ∀ x₀ : X, ∃ β : ↥(MulAction.stabilizer G x₀) → ℤ,
      ∀ s t : ↥(MulAction.stabilizer G x₀), ν s t x₀ = β s + β t - β (s * t)) :
    ∃ μ : G → X →₀ ℤ, ∀ g h : G, ν g h = Finsupp.mapDomain (g • ·) (μ h) - μ (g * h) + μ g := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_exists_forall_eq_mapDomain_smul_sub_add_of_forall_stabilizer.solution

end
