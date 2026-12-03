import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.Module.Submodule.Lattice
import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.Algebra.Module.Submodule.LinearMap
import Mathlib.LinearAlgebra.Quotient.Card
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Abel
import P2M.Util
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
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
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Dimension
import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplices
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.GroupAction.CardCommute
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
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
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected

namespace P2MW.S_Submodule_not_exists_cofixed_line_of_inertia_and_branch_swap

namespace Submodule p2m_export "Submodule" "mem_bot subtype_injective smul_mem_iff one card_eq_card_quotient_mul_card module eq_bot_of_subsingleton" end Submodule
p2m_open_scoped "Submodule" in

private theorem Submodule.eq_top_of_card_eq' {R : Type*} [Semiring R] {V : Type*}
    [AddCommGroup V] [Module R V] [Finite V] {N : Submodule R V}
    (h : Nat.card ↥N = Nat.card V) : N = ⊤ := by
  rw [eq_top_iff]; intro x _
  have hbij := N.subtype_injective.bijective_of_nat_card_le (by rw [h])
  obtain ⟨⟨y, hy⟩, hy'⟩ := hbij.2 x
  exact hy' ▸ hy

p2m_open_scoped "Submodule" in

private theorem Submodule.eq_of_le_of_card_eq' {R : Type*} [Semiring R] {V : Type*}
    [AddCommGroup V] [Module R V] [Finite V] {K L : Submodule R V}
    (hle : K ≤ L) (hc : Nat.card ↥K = Nat.card ↥L) : K = L := by
  apply SetLike.coe_injective
  refine Set.eq_of_subset_of_ncard_le hle ?_ (Set.toFinite _)
  rw [← Nat.card_coe_set_eq, ← Nat.card_coe_set_eq,
    SetLike.coe_sort_coe, SetLike.coe_sort_coe]
  exact hc.ge

theorem solution
    {p : ℕ} (hp : p.Prime) (hodd : p ≠ 2)
    {V : Type*} [AddCommGroup V] [Module (ZMod p) V] (hcard : Nat.card V = p ^ 2)
    {G : Type*} [SMul G V] {I : Set G} {M : Submodule (ZMod p) V}
    (hMtop : M ≠ ⊤)
    (hIquo : ∀ τ ∈ I, ∀ y : V, τ • y - y ∈ M)
    (hIram : ∃ τ ∈ I, ∃ y : V, τ • y ≠ y)
    (hswap : ∃ σ : G, ∀ y : V, y ∉ M → σ • y + y ∈ M) :
    ¬ ∃ N : Submodule (ZMod p) V,
        (∀ g : G, ∀ x ∈ N, g • x ∈ N) ∧ N ≠ ⊥ ∧ N ≠ ⊤ ∧
          ∀ g : G, ∀ y : V, g • y - y ∈ N := by
  have hfin : Finite V :=
    Nat.finite_of_card_ne_zero (hcard ▸ pow_ne_zero 2 hp.pos.ne')

  have hcardp : ∀ L : Submodule (ZMod p) V, L ≠ ⊥ → L ≠ ⊤ → Nat.card ↥L = p := by
    intro L hLbot hLtop
    have hdvd : Nat.card ↥L ∣ p ^ 2 := by
      rw [← hcard, L.card_eq_card_quotient_mul_card]; exact dvd_mul_right _ _
    obtain ⟨k, hk, hkN⟩ := (Nat.dvd_prime_pow hp).mp hdvd
    interval_cases k
    · exact absurd
        (have := (Nat.card_eq_one_iff_unique.mp (by simpa using hkN)).1
         Submodule.eq_bot_of_subsingleton) hLbot
    · simpa using hkN
    · exact absurd (Submodule.eq_top_of_card_eq' (hkN.trans hcard.symm)) hLtop
  rintro ⟨N, _hNstab, hNbot, hNtop, hNcof⟩
  rcases eq_or_ne N M with hNM | hNM
  ·

    subst hNM
    obtain ⟨y, hy⟩ : ∃ y : V, y ∉ N := by
      by_contra h
      exact hNtop (eq_top_iff.mpr fun x _ => not_not.mp (fun hx => h ⟨x, hx⟩))
    obtain ⟨σ, hσ⟩ := hswap
    have h3 : (σ • y + y) - (σ • y - y) ∈ N := N.sub_mem (hσ y hy) (hNcof σ y)
    have h4 : (2 : ZMod p) • y ∈ N := by
      rwa [show (σ • y + y) - (σ • y - y) = (2 : ZMod p) • y by
        rw [two_smul]; abel] at h3
    have hp' : Fact p.Prime := ⟨hp⟩
    have h2ne : (2 : ZMod p) ≠ 0 := by
      have h2' : ((2 : ℕ) : ZMod p) ≠ 0 :=
        fun h => hodd ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp
          ((ZMod.natCast_eq_zero_iff 2 p).mp h))
      exact_mod_cast h2'
    exact hy ((N.smul_mem_iff h2ne).mp h4)
  ·

    have hinf : M ⊓ N = ⊥ := by
      rcases eq_or_ne M ⊥ with hM | hM
      · simp [hM]
      by_contra hMN'
      have hcI : Nat.card ↥(M ⊓ N) = p := hcardp (M ⊓ N) hMN'
        (fun h => hNtop (top_le_iff.mp (h ▸ inf_le_right)))
      exact hNM ((Submodule.eq_of_le_of_card_eq' inf_le_right
          (hcI.trans (hcardp N hNbot hNtop).symm)).symm.trans
        (Submodule.eq_of_le_of_card_eq' inf_le_left
          (hcI.trans (hcardp M hM hMtop).symm)))
    obtain ⟨τ, hτI, y, hτy⟩ := hIram
    have : τ • y - y ∈ M ⊓ N := ⟨hIquo τ hτI y, hNcof τ y⟩
    rw [hinf, Submodule.mem_bot] at this
    exact hτy (sub_eq_zero.mp this)

end S_Submodule_not_exists_cofixed_line_of_inertia_and_branch_swap
end P2MW

-- merged from Theorems/Thm_Submodule_not_exists_cofixed_line_of_inertia_and_branch_swap.lean
section
theorem Submodule.not_exists_cofixed_line_of_inertia_and_branch_swap
    {p : ℕ} (hp : p.Prime) (hodd : p ≠ 2)
    {V : Type*} [AddCommGroup V] [Module (ZMod p) V] (hcard : Nat.card V = p ^ 2)
    {G : Type*} [SMul G V] {I : Set G} {M : Submodule (ZMod p) V}
    (hMtop : M ≠ ⊤)
    (hIquo : ∀ τ ∈ I, ∀ y : V, τ • y - y ∈ M)
    (hIram : ∃ τ ∈ I, ∃ y : V, τ • y ≠ y)
    (hswap : ∃ σ : G, ∀ y : V, y ∉ M → σ • y + y ∈ M) :
    ¬ ∃ N : Submodule (ZMod p) V,
        (∀ g : G, ∀ x ∈ N, g • x ∈ N) ∧ N ≠ ⊥ ∧ N ≠ ⊤ ∧
          ∀ g : G, ∀ y : V, g • y - y ∈ N := by p2m_exact_reverting @_root_.P2MW.S_Submodule_not_exists_cofixed_line_of_inertia_and_branch_swap.solution

end
