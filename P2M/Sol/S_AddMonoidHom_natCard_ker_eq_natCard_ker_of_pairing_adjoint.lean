import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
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
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.EnoughRootsOfUnity
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AddMonoidHom_natCard_ker_eq_natCard_ker_of_pairing_adjoint

set_option maxHeartbeats 3200000

namespace ADJKERAux

open scoped Classical

scoped instance finite_monoidHom_units (G : Type*) [CommGroup G] [Finite G] (K : Type*) [Field K] : Finite (G →* Kˣ) := by
  classical
  haveI := Fintype.ofFinite G
  have hexp : 0 < Monoid.exponent G := Monoid.exponent_pos.mpr Monoid.ExponentExists.of_finite
  let n : ℕ+ := ⟨Monoid.exponent G, hexp⟩
  let F : (G →* Kˣ) → (G → rootsOfUnity n K) := fun χ g =>
    ⟨χ g, by
      rw [mem_rootsOfUnity]
      show (χ g) ^ Monoid.exponent G = 1
      rw [← map_pow, Monoid.pow_exponent_eq_one, map_one]⟩
  refine Finite.of_injective F fun χ χ' h => ?_
  ext g
  have := congrArg (fun f => ((f g : rootsOfUnity n K) : Kˣ)) h
  exact congrArg Units.val this

theorem natCard_monoidHom_units_le (G : Type*) [CommGroup G] [Finite G] (K : Type*) [Field K] :
    Nat.card (G →* Kˣ) ≤ Nat.card G := by
  classical
  haveI := Fintype.ofFinite G
  haveI := Fintype.ofFinite (G →* Kˣ)

  let ι : (G →* Kˣ) → (G →* K) := fun χ => (Units.coeHom K).comp χ
  have hι : Function.Injective ι := by
    intro χ χ' h; ext g
    have := DFunLike.congr_fun h g
    exact this
  have hli : LinearIndependent K (fun χ : G →* Kˣ => ((ι χ : G →* K) : G → K)) :=
    (linearIndependent_monoidHom G K).comp ι hι
  have h1 := hli.fintype_card_le_finrank
  rw [Module.finrank_pi K, Fintype.card_eq_nat_card, Fintype.card_eq_nat_card] at h1
  exact h1

section Pairing

variable {P : Type*} [AddCommGroup P] [Finite P] {K : Type*} [Field K]
  (e : P → P → Kˣ)
  (hadd₁ : ∀ x x' y, e (x + x') y = e x y * e x' y) (hadd₂ : ∀ x y y', e x (y + y') = e x y * e x y')

include hadd₁ in
theorem e_zero_left (y : P) : e 0 y = 1 := by
  have h := hadd₁ 0 0 y
  rw [add_zero] at h
  exact (mul_eq_left.mp h.symm)

include hadd₂ in
theorem e_zero_right (x : P) : e x 0 = 1 := by
  have h := hadd₂ x 0 0
  rw [add_zero] at h
  exact (mul_eq_left.mp h.symm)

include hadd₁ in
theorem e_neg_left (x y : P) : e (-x) y = (e x y)⁻¹ := by
  have h := hadd₁ (-x) x y
  rw [neg_add_cancel, e_zero_left e hadd₁] at h
  exact eq_inv_of_mul_eq_one_left h.symm

include hadd₁ in
theorem e_sub_left (x x' y : P) : e (x - x') y = e x y * (e x' y)⁻¹ := by
  rw [sub_eq_add_neg, hadd₁, e_neg_left e hadd₁]

def chR (y : P) : Multiplicative P →* Kˣ where
  toFun x := e (Multiplicative.toAdd x) y
  map_one' := by show e 0 y = 1; exact e_zero_left e hadd₁ y
  map_mul' a b := by show e (Multiplicative.toAdd a + Multiplicative.toAdd b) y = _; exact hadd₁ _ _ _

@[scoped simp] theorem chR_apply (y : P) (x : Multiplicative P) : chR e hadd₁ y x = e (Multiplicative.toAdd x) y := rfl

def annR (S : AddSubgroup P) : AddSubgroup P where
  carrier := {y | ∀ s ∈ S, e s y = 1}
  zero_mem' := fun s _ => e_zero_right e hadd₂ s
  add_mem' := by
    intro a b ha hb s hs
    show e s (a + b) = 1
    rw [hadd₂, ha s hs, hb s hs, one_mul]
  neg_mem' := by
    intro a ha s hs
    show e s (-a) = 1
    have h := hadd₂ s (-a) a
    rw [neg_add_cancel, e_zero_right e hadd₂, ha s hs, mul_one] at h
    exact h.symm

theorem mem_annR {S : AddSubgroup P} {y : P} : y ∈ annR e hadd₂ S ↔ ∀ s ∈ S, e s y = 1 := Iff.rfl

include hadd₁ hadd₂ in

theorem natCard_annR_mul_natCard
    (hleft : ∀ x, (∀ y, e x y = 1) → x = 0) (hright : ∀ y, (∀ x, e x y = 1) → y = 0)
    (hsurj : ∀ χ : Multiplicative P →* Kˣ, ∃ y, ∀ x, e x y = χ (Multiplicative.ofAdd x))
    (S : AddSubgroup P) :
    Nat.card (annR e hadd₂ S) * Nat.card S = Nat.card P := by
  classical

  let incl : Multiplicative S →* Multiplicative P := AddMonoidHom.toMultiplicative S.subtype
  let ρ : (Multiplicative P →* Kˣ) →* (Multiplicative S →* Kˣ) :=
    { toFun := fun χ => χ.comp incl
      map_one' := by ext; rfl
      map_mul' := fun _ _ => by ext; rfl }

  have hbij : Function.Bijective (chR e hadd₁) := by
    constructor
    · intro y y' h
      have : ∀ x, e x (y - y') = 1 := by
        intro x
        have hx := DFunLike.congr_fun h (Multiplicative.ofAdd x)
        simp only [chR_apply, toAdd_ofAdd] at hx
        have h2 := hadd₂ x (y - y') y'
        rw [sub_add_cancel, hx] at h2
        exact (mul_eq_right.mp h2.symm)
      exact sub_eq_zero.mp (hright _ this)
    · intro χ
      obtain ⟨y, hy⟩ := hsurj χ
      exact ⟨y, MonoidHom.ext fun x => by rw [chR_apply, hy]; rfl⟩
  have hcardHom : Nat.card (Multiplicative P →* Kˣ) = Nat.card P := (Nat.card_eq_of_bijective _ hbij).symm

  have hker : Nat.card ρ.ker = Nat.card (annR e hadd₂ S) := by
    refine (Nat.card_eq_of_bijective (fun y : annR e hadd₂ S => (⟨chR e hadd₁ y.1, ?_⟩ : ρ.ker)) ⟨?_, ?_⟩).symm
    · rw [MonoidHom.mem_ker]
      refine MonoidHom.ext fun s => ?_
      show e (Multiplicative.toAdd (incl s)) y.1 = 1
      exact y.2 _ (by show ((S.subtype) (Multiplicative.toAdd s) : P) ∈ S; exact (Multiplicative.toAdd s).2)
    · intro y y' h
      exact Subtype.ext (hbij.1 (congrArg (fun z : ρ.ker => (z : Multiplicative P →* Kˣ)) h))
    · rintro ⟨χ, hχ⟩
      obtain ⟨y, rfl⟩ := hbij.2 χ
      refine ⟨⟨y, fun s hs => ?_⟩, rfl⟩
      have := DFunLike.congr_fun (MonoidHom.mem_ker.mp hχ) (Multiplicative.ofAdd ⟨s, hs⟩)
      exact this

  have hle1 : Nat.card ρ.range ≤ Nat.card S :=
    (Nat.card_le_card_of_injective (fun χ : ρ.range => (χ : Multiplicative S →* Kˣ)) Subtype.val_injective).trans
      (by have h__af := natCard_monoidHom_units_le (Multiplicative S) K; simp at h__af ⊢; exact h__af)
  have hle2 : Nat.card S ≤ Nat.card ρ.range := by

    let ev : Multiplicative S → (ρ.range →* Kˣ) := fun s =>
      { toFun := fun χ => (χ : Multiplicative S →* Kˣ) s
        map_one' := rfl
        map_mul' := fun _ _ => rfl }
    have hev : Function.Injective ev := by
      intro s s' h
      have key : ∀ y : P, e (S.subtype (Multiplicative.toAdd s)) y = e (S.subtype (Multiplicative.toAdd s')) y := by
        intro y
        have := DFunLike.congr_fun h ⟨ρ (chR e hadd₁ y), ⟨_, rfl⟩⟩
        exact this
      have hzero : (S.subtype (Multiplicative.toAdd s) : P) - S.subtype (Multiplicative.toAdd s') = 0 :=
        hleft _ fun y => by rw [e_sub_left e hadd₁, key y, mul_inv_cancel]
      have : Multiplicative.toAdd s = Multiplicative.toAdd s' := S.subtype_injective (sub_eq_zero.mp hzero)
      exact Multiplicative.toAdd.injective this
    calc Nat.card S = Nat.card (Multiplicative S) := Nat.card_congr Multiplicative.toAdd.symm
      _ ≤ Nat.card (ρ.range →* Kˣ) := Nat.card_le_card_of_injective ev hev
      _ ≤ Nat.card ρ.range := natCard_monoidHom_units_le _ K
  have hrange : Nat.card ρ.range = Nat.card S := le_antisymm hle1 hle2

  have hexact : Nat.card (Multiplicative P →* Kˣ) = Nat.card ρ.ker * Nat.card ρ.range := by
    rw [Subgroup.card_eq_card_quotient_mul_card_subgroup ρ.ker, mul_comm,
      Nat.card_congr (QuotientGroup.quotientKerEquivRange ρ).toEquiv]
  rw [← hcardHom, hexact, hker, hrange]

end Pairing

end ADJKERAux
p2m_reactivate "P2MW.S_AddMonoidHom_natCard_ker_eq_natCard_ker_of_pairing_adjoint.ADJKERAux"

set_option autoImplicit false

theorem solution
    {P : Type*} [AddCommGroup P] [Finite P] {K : Type*} [Field K]
    (e : P → P → Kˣ)
    (hadd₁ : ∀ x x' y, e (x + x') y = e x y * e x' y) (hadd₂ : ∀ x y y', e x (y + y') = e x y * e x y')
    (hleft : ∀ x, (∀ y, e x y = 1) → x = 0) (hright : ∀ y, (∀ x, e x y = 1) → y = 0)
    (hsurj : ∀ χ : Multiplicative P →* Kˣ, ∃ y, ∀ x, e x y = χ (Multiplicative.ofAdd x))
    (T T' : P →+ P) (hadj : ∀ x y, e (T x) y = e x (T' y)) :
    Nat.card (T.ker) = Nat.card (T'.ker) := by
  classical

  have hkerT' : ∀ y, y ∈ T'.ker ↔ y ∈ ADJKERAux.annR e hadd₂ T.range := by
    intro y
    rw [AddMonoidHom.mem_ker, ADJKERAux.mem_annR]
    constructor
    · rintro h _ ⟨x, rfl⟩
      rw [hadj, h, ADJKERAux.e_zero_right e hadd₂]
    · intro h
      apply hright
      intro x
      rw [← hadj]
      exact h _ ⟨x, rfl⟩
  have hEq : T'.ker = ADJKERAux.annR e hadd₂ T.range := AddSubgroup.ext hkerT'

  have h1 := ADJKERAux.natCard_annR_mul_natCard e hadd₁ hadd₂ hleft hright hsurj T.range
  have h2 : Nat.card T.ker * Nat.card T.range = Nat.card P := by
    rw [AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup T.ker, mul_comm,
      Nat.card_congr (QuotientAddGroup.quotientKerEquivRange T).toEquiv]
  have hpos : 0 < Nat.card T.range := Nat.card_pos
  rw [hEq]
  exact Nat.eq_of_mul_eq_mul_right hpos (h2.trans h1.symm)

end S_AddMonoidHom_natCard_ker_eq_natCard_ker_of_pairing_adjoint
end P2MW

-- merged from Theorems/Thm_AddMonoidHom_natCard_ker_eq_natCard_ker_of_pairing_adjoint.lean
section
set_option autoImplicit false

theorem AddMonoidHom.natCard_ker_eq_natCard_ker_of_pairing_adjoint
    {P : Type*} [AddCommGroup P] [Finite P] {K : Type*} [Field K]
    (e : P → P → Kˣ)
    (hadd₁ : ∀ x x' y, e (x + x') y = e x y * e x' y) (hadd₂ : ∀ x y y', e x (y + y') = e x y * e x y')
    (hleft : ∀ x, (∀ y, e x y = 1) → x = 0) (hright : ∀ y, (∀ x, e x y = 1) → y = 0)
    (hsurj : ∀ χ : Multiplicative P →* Kˣ, ∃ y, ∀ x, e x y = χ (Multiplicative.ofAdd x))
    (T T' : P →+ P) (hadj : ∀ x y, e (T x) y = e x (T' y)) :
    Nat.card (T.ker) = Nat.card (T'.ker) := by p2m_exact_reverting @_root_.P2MW.S_AddMonoidHom_natCard_ker_eq_natCard_ker_of_pairing_adjoint.solution

end
