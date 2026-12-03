import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Extremal.Turan
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Extremal.Basic
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AddSubgroup_mem_of_forall_pairing_annihilator_eq_one_of_nondegenerate

set_option autoImplicit false

namespace AddSubgroup
p2m_export "AddSubgroup" "coe_mk neg_mem' mk ext eq_of_le_of_card_ge"
namespace BiannihilatorSol
p2m_open "AddSubgroup"

theorem finite_monoidHom (K : Type*) [CommGroup K] [Finite K] (L : Type*) [Field L] : Finite (K →* L) := by
  haveI := Fintype.ofFinite K
  exact (linearIndependent_monoidHom K L).finite

theorem card_monoidHom_le (K : Type*) [CommGroup K] [Finite K] (L : Type*) [Field L] :
    Nat.card (K →* L) ≤ Nat.card K := by
  classical
  haveI := Fintype.ofFinite K
  have hli := linearIndependent_monoidHom K L
  haveI : Finite (K →* L) := hli.finite
  haveI := Fintype.ofFinite (K →* L)
  have h2 : Fintype.card (K →* L) ≤ Fintype.card K := by
    have := hli.fintype_card_le_finrank
    rwa [Module.finrank_fintype_fun_eq_card] at this
  rwa [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]

end AddSubgroup.BiannihilatorSol

open AddSubgroup.BiannihilatorSol in
theorem solution
    {G : Type} [AddCommGroup G] [Finite G] {L : Type} [Field L] (n : ℕ) (hn : n ≠ 0)
    (B : G → G → L)
    (hval : ∀ x y : G, B x y ^ n = 1)
    (hadd₁ : ∀ x x' y : G, B (x + x') y = B x y * B x' y)
    (hadd₂ : ∀ x y y' : G, B x (y + y') = B x y * B x y')
    (hleft : ∀ x : G, (∀ y : G, B x y = 1) → x = 0)
    (hright : ∀ y : G, (∀ x : G, B x y = 1) → y = 0)
    (A : AddSubgroup G) (x : G)
    (hx : ∀ y : G, (∀ a ∈ A, B a y = 1) → B x y = 1) :
    x ∈ A := by
  classical
  haveI := Fintype.ofFinite G

  have hB0 : ∀ x y : G, B x y ≠ 0 := fun x y h => by
    have := hval x y; rw [h, zero_pow hn] at this; exact zero_ne_one this
  have hzero₁ : ∀ y : G, B 0 y = 1 := fun y => by
    have h := hadd₁ 0 0 y
    rw [add_zero] at h
    exact (mul_left_cancel₀ (hB0 0 y) (by rw [mul_one]; exact h)).symm
  have hzero₂ : ∀ x : G, B x 0 = 1 := fun x => by
    have h := hadd₂ x 0 0
    rw [add_zero] at h
    exact (mul_left_cancel₀ (hB0 x 0) (by rw [mul_one]; exact h)).symm
  have hneg₂ : ∀ x y : G, B x (-y) = (B x y)⁻¹ := fun x y => by
    have h := hadd₂ x y (-y)
    rw [add_neg_cancel, hzero₂] at h
    exact eq_inv_of_mul_eq_one_left (by rw [mul_comm]; exact h.symm)
  have hneg₁ : ∀ x y : G, B (-x) y = (B x y)⁻¹ := fun x y => by
    have h := hadd₁ x (-x) y
    rw [add_neg_cancel, hzero₁] at h
    exact eq_inv_of_mul_eq_one_left (by rw [mul_comm]; exact h.symm)

  let Ap : AddSubgroup G :=
    { carrier := {y | ∀ a ∈ A, B a y = 1}
      zero_mem' := fun a _ => hzero₂ a
      add_mem' := fun {y y'} hy hy' a ha => by rw [hadd₂, hy a ha, hy' a ha, one_mul]
      neg_mem' := fun {y} hy a ha => by rw [hneg₂, hy a ha, inv_one] }
  have mem_Ap : ∀ y : G, y ∈ Ap ↔ ∀ a ∈ A, B a y = 1 := fun _ => Iff.rfl
  let App : AddSubgroup G :=
    { carrier := {x | ∀ z ∈ Ap, B x z = 1}
      zero_mem' := fun z _ => hzero₁ z
      add_mem' := fun {x x'} hx hx' z hz => by rw [hadd₁, hx z hz, hx' z hz, one_mul]
      neg_mem' := fun {x} hx z hz => by rw [hneg₁, hx z hz, inv_one] }
  have mem_App : ∀ x : G, x ∈ App ↔ ∀ z ∈ Ap, B x z = 1 := fun _ => Iff.rfl
  have hAle : A ≤ App := fun a ha z hz => hz a ha
  have hxmem : x ∈ App := fun z hz => hx z hz

  have hwd : ∀ x : G, (∀ z ∈ Ap, B x z = 1) → ∀ y y' : G, (QuotientAddGroup.mk y : G ⧸ Ap) = QuotientAddGroup.mk y' → B x y = B x y' := by
    intro x hx y y' h
    rw [QuotientAddGroup.eq] at h
    have := hx _ h
    rw [hadd₂, hneg₂, inv_mul_eq_one₀ (hB0 x y)] at this
    exact this

  let ρ₀ : G → (Multiplicative A →* L) := fun y =>
    { toFun := fun a => B ((Multiplicative.toAdd a : A) : G) y
      map_one' := hzero₁ y
      map_mul' := fun a b => hadd₁ _ _ y }
  have hρ₀ : ∀ y y' : G, ρ₀ y = ρ₀ y' → (QuotientAddGroup.mk y : G ⧸ Ap) = QuotientAddGroup.mk y' := by
    intro y y' h
    rw [QuotientAddGroup.eq, mem_Ap]
    intro a ha
    have := DFunLike.congr_fun h (Multiplicative.ofAdd ⟨a, ha⟩)
    simp only [ρ₀, MonoidHom.coe_mk, OneHom.coe_mk, toAdd_ofAdd] at this
    rw [hadd₂, hneg₂, this, inv_mul_cancel₀ (hB0 a y')]
  let ρ : G ⧸ Ap → (Multiplicative A →* L) := Quotient.lift ρ₀ fun y y' h => by

    have hq : (QuotientAddGroup.mk y : G ⧸ Ap) = QuotientAddGroup.mk y' := Quotient.sound h
    ext a
    simp only [ρ₀]
    rw [QuotientAddGroup.eq] at hq
    have := hq ((Multiplicative.toAdd a : A) : G) (Multiplicative.toAdd a).2
    rw [hadd₂, hneg₂, inv_mul_eq_one₀ (hB0 _ y)] at this
    exact this
  have hρ : Function.Injective ρ := by
    intro q q'
    induction q using Quotient.inductionOn with | h y => ?_
    induction q' using Quotient.inductionOn with | h y' => ?_
    intro h
    exact hρ₀ y y' h
  haveI := finite_monoidHom (Multiplicative A) L
  haveI := finite_monoidHom (Multiplicative (G ⧸ Ap)) L
  have ha : Nat.card (G ⧸ Ap) ≤ Nat.card A :=
    (Nat.card_le_card_of_injective ρ hρ).trans ((card_monoidHom_le (Multiplicative A) L).trans (by simp))

  let μ : App → (Multiplicative (G ⧸ Ap) →* L) := fun x =>
    { toFun := fun q => Quotient.lift (fun y : G => B (x : G) y)
          (fun y y' h => hwd x x.2 y y' (Quotient.sound h)) (Multiplicative.toAdd q)
      map_one' := by
        show Quotient.lift (fun y : G => B (x : G) y) _ (QuotientAddGroup.mk 0 : G ⧸ Ap) = 1
        exact hzero₂ x
      map_mul' := fun q q' => by
        induction q using Quotient.inductionOn with | h y => ?_
        induction q' using Quotient.inductionOn with | h y' => ?_
        exact hadd₂ (x : G) y y' }
  have hμ : Function.Injective μ := by
    intro x x' h
    apply Subtype.ext
    have hxy : ∀ y : G, B (x : G) y = B (x' : G) y := fun y =>
      DFunLike.congr_fun h (Multiplicative.ofAdd (QuotientAddGroup.mk y : G ⧸ Ap))
    have hsub : (x : G) - x' = 0 := hleft _ fun y => by
      rw [sub_eq_add_neg, hadd₁, hneg₁, hxy, mul_inv_cancel₀ (hB0 _ y)]
    exact sub_eq_zero.mp hsub
  have hb : Nat.card App ≤ Nat.card (G ⧸ Ap) :=
    (Nat.card_le_card_of_injective μ hμ).trans ((card_monoidHom_le (Multiplicative (G ⧸ Ap)) L).trans (by simp))

  have hEq : A = App := AddSubgroup.eq_of_le_of_card_ge hAle (hb.trans ha)
  rw [hEq]
  exact hxmem

end S_AddSubgroup_mem_of_forall_pairing_annihilator_eq_one_of_nondegenerate
end P2MW

-- merged from Theorems/Thm_AddSubgroup_mem_of_forall_pairing_annihilator_eq_one_of_nondegenerate.lean
section
set_option autoImplicit false

theorem AddSubgroup.mem_of_forall_pairing_annihilator_eq_one_of_nondegenerate
    {G : Type} [AddCommGroup G] [Finite G] {L : Type} [Field L] (n : ℕ) (hn : n ≠ 0)
    (B : G → G → L)
    (hval : ∀ x y : G, B x y ^ n = 1)
    (hadd₁ : ∀ x x' y : G, B (x + x') y = B x y * B x' y)
    (hadd₂ : ∀ x y y' : G, B x (y + y') = B x y * B x y')
    (hleft : ∀ x : G, (∀ y : G, B x y = 1) → x = 0)
    (hright : ∀ y : G, (∀ x : G, B x y = 1) → y = 0)
    (A : AddSubgroup G) (x : G)
    (hx : ∀ y : G, (∀ a ∈ A, B a y = 1) → B x y = 1) :
    x ∈ A := by p2m_exact_reverting @_root_.P2MW.S_AddSubgroup_mem_of_forall_pairing_annihilator_eq_one_of_nondegenerate.solution

end
