import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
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
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RingTheory.Bialgebra.Hom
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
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
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_groupCohomology_exists_cocycles1_restrict_eq_add_of_isUnit_index

set_option autoImplicit false

universe u

p2m_open "CategoryTheory groupCohomology P2MW.S_groupCohomology_exists_cocycles1_restrict_eq_add_of_isUnit_index.groupCohomology"

namespace groupCohomology
p2m_export "groupCohomology" "congr mem_cocycles₁_iff map cocycles cocycles₁"
p2m_open "groupCohomology"

section CosetFactor

variable {G : Type u} [Group G] (H : Subgroup G)

private noncomputable def cosetFactor (g : G) (q : G ⧸ H) : H :=
  ⟨((g • q).out)⁻¹ * (g * q.out), by
    rw [← QuotientGroup.eq, QuotientGroup.out_eq', ← smul_eq_mul g q.out,
      MulAction.Quotient.mk_smul_out]⟩

@[scoped simp] private lemma cosetFactor_coe (g : G) (q : G ⧸ H) :
    (cosetFactor H g q : G) = ((g • q).out)⁻¹ * (g * q.out) := rfl

private lemma cosetFactor_spec (g : G) (q : G ⧸ H) :
    (g • q).out * (cosetFactor H g q : G) = g * q.out := by
  rw [cosetFactor_coe, mul_inv_cancel_left]

private lemma cosetFactor_mul (g g' : G) (q : G ⧸ H) :
    cosetFactor H (g * g') q = cosetFactor H g (g' • q) * cosetFactor H g' q := by
  refine Subtype.ext ?_
  simp only [Subgroup.coe_mul, cosetFactor_coe, mul_smul]
  group

end CosetFactor

section CoresFun

variable {k G : Type u} [CommRing k] [Group G] (A : Rep.{u} k G) (H : Subgroup G)
  [Fintype (G ⧸ H)]

private noncomputable def coresFun (φ : H → A) : G → A :=
  fun g => ∑ q : G ⧸ H, A.ρ ((g • q).out) (φ (cosetFactor H g q))

private lemma coresFun_apply (φ : H → A) (g : G) :
    coresFun A H φ g = ∑ q : G ⧸ H, A.ρ ((g • q).out) (φ (cosetFactor H g q)) := rfl

end CoresFun

section NormalCoset

variable {G : Type u} [Group G] (S : Subgroup G) [hS : S.Normal]

private theorem smul_quotient_eq_self_of_mem {s : G} (hs : s ∈ S) (x : G ⧸ S) : s • x = x := by
  have key : (↑(s * x.out) : G ⧸ S) = ↑(x.out) := QuotientGroup.eq.mpr (by
    have h := hS.conj_mem' s⁻¹ (S.inv_mem hs) x.out
    convert h using 1
    group)
  calc s • x = s • (↑(x.out) : G ⧸ S) := by rw [QuotientGroup.out_eq']
    _ = ↑(s * x.out) := rfl
    _ = ↑(x.out) := key
    _ = x := QuotientGroup.out_eq' x

private theorem out_smul_quotient_of_mem {s : G} (hs : s ∈ S) (x : G ⧸ S) :
    (s • x).out = x.out := by
  rw [smul_quotient_eq_self_of_mem S hs]

private theorem coe_cosetFactor_of_mem {s : G} (hs : s ∈ S) (x : G ⧸ S) :
    (cosetFactor S s x : G) = (x.out)⁻¹ * s * x.out := by
  rw [cosetFactor_coe, out_smul_quotient_of_mem S hs, mul_assoc]

end NormalCoset

section TransferCocycle

variable {k G : Type u} [CommRing k] [Group G] (A : Rep.{u} k G) (S : Subgroup G)
  [Fintype (G ⧸ S)]

private theorem coresFun_mem_cocycles₁ (c : cocycles₁ (Rep.res S.subtype A)) :
    coresFun A S (⇑c) ∈ cocycles₁ A := by
  rw [mem_cocycles₁_iff]
  intro g h
  have hco := (mem_cocycles₁_iff (A := Rep.res S.subtype A) (⇑c)).1 c.2

  have hsplit : ∀ x : G ⧸ S,
      A.ρ (((g * h) • x).out) (c (cosetFactor S (g * h) x))
        = A.ρ g (A.ρ ((h • x).out) (c (cosetFactor S h x)))
          + A.ρ ((g • (h • x)).out) (c (cosetFactor S g (h • x))) := by
    intro x
    have h1 : A.ρ ((g • (h • x)).out)
        (A.ρ (↑(cosetFactor S g (h • x)) : G) (c (cosetFactor S h x)))
          = A.ρ g (A.ρ ((h • x).out) (c (cosetFactor S h x))) := by
      rw [← Module.End.mul_apply (A.ρ ((g • (h • x)).out)) (A.ρ _), ← map_mul,
        cosetFactor_spec, map_mul, Module.End.mul_apply]
    rw [cosetFactor_mul, mul_smul,
      show (⇑c) (cosetFactor S g (h • x) * cosetFactor S h x)
          = A.ρ (↑(cosetFactor S g (h • x)) : G) (c (cosetFactor S h x))
            + c (cosetFactor S g (h • x)) from hco _ _,
      map_add, h1]
  calc coresFun A S (⇑c) (g * h)
      = ∑ x : G ⧸ S, (A.ρ g (A.ρ ((h • x).out) (c (cosetFactor S h x)))
          + A.ρ ((g • (h • x)).out) (c (cosetFactor S g (h • x)))) :=
        Finset.sum_congr rfl fun x _ => hsplit x
    _ = (∑ x : G ⧸ S, A.ρ g (A.ρ ((h • x).out) (c (cosetFactor S h x))))
          + ∑ x : G ⧸ S, A.ρ ((g • (h • x)).out) (c (cosetFactor S g (h • x))) :=
        Finset.sum_add_distrib
    _ = A.ρ g (coresFun A S (⇑c) h) + coresFun A S (⇑c) g := by
        congr 1
        · exact (map_sum (A.ρ g) _ _).symm
        · rw [coresFun_apply]
          exact Fintype.sum_equiv (MulAction.toPerm h) _ _ fun _ => rfl

end TransferCocycle

end groupCohomology
p2m_reactivate "P2MW.S_groupCohomology_exists_cocycles1_restrict_eq_add_of_isUnit_index.groupCohomology"

theorem solution
    {k G : Type u} [CommRing k] [Group G] (A : Rep.{u} k G) (S : Subgroup G) [S.Normal]
    [S.FiniteIndex] (hindex : IsUnit ((S.index : k)))
    (c : cocycles₁ (Rep.res S.subtype A))
    (hc : ∀ g : G, ∃ a : A, ∀ s t : S, (g⁻¹ * s * g : G) = t →
      A.ρ g (c t) - c s = A.ρ (s : G) a - a) :
    ∃ (c' : cocycles₁ A) (a : A), ∀ s : S, c' (s : G) = c s + (A.ρ (s : G) a - a) := by
  classical
  letI : Fintype (G ⧸ S) := Subgroup.fintypeQuotientOfFiniteIndex
  have hindex' : IsUnit ((Fintype.card (G ⧸ S) : k)) := by
    rwa [← Nat.card_eq_fintype_card, ← Subgroup.index_eq_card]
  choose a ha using hc

  let F : cocycles₁ A := ⟨coresFun A S (⇑c), coresFun_mem_cocycles₁ A S c⟩
  let b : A := ∑ x : G ⧸ S, a x.out
  have hF : ∀ s : S, F (s : G) = (Fintype.card (G ⧸ S)) • c s + (A.ρ (s : G) b - b) := by
    intro s
    show coresFun A S (⇑c) (s : G) = _
    rw [coresFun_apply]
    have step : ∀ x : G ⧸ S, A.ρ (((s : G) • x).out) (c (cosetFactor S (s : G) x))
        = c s + (A.ρ (s : G) (a x.out) - a x.out) := by
      intro x
      rw [out_smul_quotient_of_mem S s.2, ← ha x.out s (cosetFactor S (s : G) x)
        (coe_cosetFactor_of_mem S s.2 x).symm]
      abel
    rw [Finset.sum_congr rfl fun x _ => step x, Finset.sum_add_distrib, Finset.sum_const,
      Finset.card_univ, Finset.sum_sub_distrib, ← map_sum]
  refine ⟨((hindex'.unit⁻¹ : kˣ) : k) • F, ((hindex'.unit⁻¹ : kˣ) : k) • b, fun s => ?_⟩
  rw [show (((((hindex'.unit⁻¹ : kˣ) : k) • F : cocycles₁ A)) : G → A) (s : G)
        = ((hindex'.unit⁻¹ : kˣ) : k) • F (s : G) from rfl, hF, smul_add, ← Nat.cast_smul_eq_nsmul k, smul_smul,
    IsUnit.val_inv_mul, one_smul, map_smul, smul_sub]

end S_groupCohomology_exists_cocycles1_restrict_eq_add_of_isUnit_index
end P2MW

-- merged from Theorems/Thm_groupCohomology_exists_cocycles1_restrict_eq_add_of_isUnit_index.lean
section
set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
theorem groupCohomology.exists_cocycles1_restrict_eq_add_of_isUnit_index
    {k G : Type u} [CommRing k] [Group G] (A : Rep.{u} k G) (S : Subgroup G) [S.Normal]
    [S.FiniteIndex] (hindex : IsUnit ((S.index : k)))
    (c : cocycles₁ (Rep.res S.subtype A))
    (hc : ∀ g : G, ∃ a : A, ∀ s t : S, (g⁻¹ * s * g : G) = t →
      A.ρ g (c t) - c s = A.ρ (s : G) a - a) :
    ∃ (c' : cocycles₁ A) (a : A), ∀ s : S, c' (s : G) = c s + (A.ρ (s : G) a - a) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_exists_cocycles1_restrict_eq_add_of_isUnit_index.solution

end
