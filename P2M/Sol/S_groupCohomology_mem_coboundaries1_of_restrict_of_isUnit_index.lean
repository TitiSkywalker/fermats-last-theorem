import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.OfAssociative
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
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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

namespace P2MW.S_groupCohomology_mem_coboundaries1_of_restrict_of_isUnit_index

set_option autoImplicit false

universe u

p2m_open "CategoryTheory groupCohomology P2MW.S_groupCohomology_mem_coboundaries1_of_restrict_of_isUnit_index.groupCohomology"

namespace groupCohomology
p2m_export "groupCohomology" "coboundaries₁ mem_cocycles₁_iff map cocycles d₀₁_hom_apply cocycles₁ cocycles₁_map_inv"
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

section TransferRes

variable {k G : Type u} [CommRing k] [Group G] {A : Rep.{u} k G} {H : Subgroup G}
  [Fintype (G ⧸ H)]

private lemma sum_reindex_smul {M : Type*} [AddCommMonoid M] (F : (G ⧸ H) → M) (g : G) :
    ∑ q : G ⧸ H, F (g • q) = ∑ q : G ⧸ H, F q :=
  Fintype.sum_equiv (MulAction.toPerm g) _ _ fun _ => rfl

private theorem coresFun_apply_of_forall_eq_sub (φ : H → A) {a : A}
    (hφ : ∀ h : H, φ h = A.ρ (h : G) a - a) (g : G) :
    coresFun A H φ g = A.ρ g (∑ q : G ⧸ H, A.ρ q.out a) - ∑ q : G ⧸ H, A.ρ q.out a := by
  rw [coresFun_apply]
  have step : ∀ q : G ⧸ H, A.ρ ((g • q).out) (φ (cosetFactor H g q))
      = A.ρ g (A.ρ q.out a) - A.ρ ((g • q).out) a := by
    intro q
    rw [hφ, map_sub, ← Module.End.mul_apply, ← map_mul, cosetFactor_spec, map_mul,
      Module.End.mul_apply]
  rw [Finset.sum_congr rfl fun q _ => step q, Finset.sum_sub_distrib, ← map_sum,
    sum_reindex_smul (fun q => A.ρ q.out a) g]

private theorem coresFun_res_apply (x : cocycles₁ A) (g : G) :
    coresFun A H (fun h : H => x (h : G)) g
      = (Fintype.card (G ⧸ H)) • x g
        + (A.ρ g (∑ q : G ⧸ H, x q.out) - ∑ q : G ⧸ H, x q.out) := by
  have hx : ∀ a b : G, x (a * b) = A.ρ a (x b) + x a :=
    (mem_cocycles₁_iff (⇑x)).1 x.2
  rw [coresFun_apply]
  have step : ∀ q : G ⧸ H,
      A.ρ ((g • q).out) ((fun h : H => x (h : G)) (cosetFactor H g q))
        = (A.ρ g (x q.out) + x g) - x ((g • q).out) := by
    intro q
    show A.ρ ((g • q).out) (x ((cosetFactor H g q : G))) = _
    rw [cosetFactor_coe, hx (((g • q).out)⁻¹) (g * q.out), map_add, ← Module.End.mul_apply,
      ← map_mul, mul_inv_cancel, map_one, Module.End.one_apply, cocycles₁_map_inv,
      hx g q.out]
    abel
  rw [Finset.sum_congr rfl fun q _ => step q, Finset.sum_sub_distrib, Finset.sum_add_distrib,
    ← map_sum, Finset.sum_const, Finset.card_univ, sum_reindex_smul (fun q => x q.out) g]
  abel

variable (A H) in

private theorem card_smul_mem_coboundaries₁_of_res (x : cocycles₁ A) {a : A}
    (ha : ∀ h : H, x (h : G) = A.ρ (h : G) a - a) :
    (Fintype.card (G ⧸ H)) • ⇑x ∈ coboundaries₁ A := by
  refine ⟨(∑ q : G ⧸ H, A.ρ q.out a) - ∑ q : G ⧸ H, x q.out, funext fun g => ?_⟩
  have key : A.ρ g (∑ q : G ⧸ H, A.ρ q.out a) - ∑ q : G ⧸ H, A.ρ q.out a
      = (Fintype.card (G ⧸ H)) • x g
        + (A.ρ g (∑ q : G ⧸ H, x q.out) - ∑ q : G ⧸ H, x q.out) :=
    (coresFun_apply_of_forall_eq_sub (fun h : H => x (h : G)) ha g).symm.trans
      (coresFun_res_apply x g)
  rw [d₀₁_hom_apply, Pi.smul_apply, map_sub, sub_sub_sub_comm, key]
  abel

end TransferRes

end groupCohomology
p2m_reactivate "P2MW.S_groupCohomology_mem_coboundaries1_of_restrict_of_isUnit_index.groupCohomology"

theorem solution
    {k G : Type u} [CommRing k] [Group G] (A : Rep.{u} k G) (S : Subgroup G)
    [S.FiniteIndex] (hindex : IsUnit ((S.index : k)))
    (c : cocycles₁ A) (hc : ∃ a : A, ∀ s : S, c (s : G) = A.ρ (s : G) a - a) :
    ∃ a : A, ∀ g : G, c g = A.ρ g a - a := by
  letI : Fintype (G ⧸ S) := Subgroup.fintypeQuotientOfFiniteIndex
  have hindex' : IsUnit ((Fintype.card (G ⧸ S) : k)) := by
    rwa [← Nat.card_eq_fintype_card, ← Subgroup.index_eq_card]
  obtain ⟨a, ha⟩ := hc
  obtain ⟨b, hb⟩ := card_smul_mem_coboundaries₁_of_res A S c ha
  refine ⟨((hindex'.unit⁻¹ : kˣ) : k) • b, fun g => ?_⟩
  have hbg : A.ρ g b - b = (Fintype.card (G ⧸ S)) • c g := by
    have := congrFun hb g
    rw [d₀₁_hom_apply] at this
    rw [this, Pi.smul_apply]
  rw [map_smul, ← smul_sub, hbg, ← Nat.cast_smul_eq_nsmul k, smul_smul, IsUnit.val_inv_mul,
    one_smul]

end S_groupCohomology_mem_coboundaries1_of_restrict_of_isUnit_index
end P2MW

-- merged from Theorems/Thm_groupCohomology_mem_coboundaries1_of_restrict_of_isUnit_index.lean
section
set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
theorem groupCohomology.mem_coboundaries1_of_restrict_of_isUnit_index
    {k G : Type u} [CommRing k] [Group G] (A : Rep.{u} k G) (S : Subgroup G)
    [S.FiniteIndex] (hindex : IsUnit ((S.index : k)))
    (c : cocycles₁ A) (hc : ∃ a : A, ∀ s : S, c (s : G) = A.ρ (s : G) a - a) :
    ∃ a : A, ∀ g : G, c g = A.ρ g a - a := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_mem_coboundaries1_of_restrict_of_isUnit_index.solution

end
