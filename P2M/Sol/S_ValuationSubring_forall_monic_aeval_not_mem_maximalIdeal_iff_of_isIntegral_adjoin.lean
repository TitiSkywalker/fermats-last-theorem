import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_forall_monic_aeval_not_mem_maximalIdeal_iff_of_isIntegral_adjoin

set_option autoImplicit false
set_option maxHeartbeats 0

open IsLocalRing Polynomial

namespace ResTransfer

variable {A K : Type} [CommRing A] [IsLocalRing A] [Field K] [Algebra A K] (V : ValuationSubring K)
  (hAV : ∀ a : A, algebraMap A K a ∈ V)

def ι : A →+* ↥V where
  toFun a := ⟨algebraMap A K a, hAV a⟩
  map_one' := Subtype.ext (by change algebraMap A K 1 = 1; exact map_one _)
  map_mul' a b := Subtype.ext (by change algebraMap A K (a * b) = algebraMap A K a * algebraMap A K b; exact map_mul _ _ _)
  map_zero' := Subtype.ext (by change algebraMap A K 0 = 0; exact map_zero _)
  map_add' a b := Subtype.ext (by change algebraMap A K (a + b) = algebraMap A K a + algebraMap A K b; exact map_add _ _ _)

theorem aeval_map_eq_val (v : K) (hv : v ∈ V) (p : Polynomial A) :
    Polynomial.aeval v (p.map (algebraMap A K)) = ((p.eval₂ (ι V hAV) ⟨v, hv⟩ : ↥V) : K) := by
  rw [Polynomial.aeval_def, Polynomial.eval₂_map, Algebra.algebraMap_self, RingHom.id_comp]
  change Polynomial.eval₂ (algebraMap A K) v p = V.subtype (Polynomial.eval₂ (ι V hAV) ⟨v, hv⟩ p)
  rw [Polynomial.hom_eval₂]
  rfl

end ResTransfer

open ResTransfer in
theorem solution
    (A K : Type) [CommRing A] [IsLocalRing A] [Field K] [Algebra A K] (V : ValuationSubring K)
    (hAV : ∀ a : A, algebraMap A K a ∈ V)
    (hmV : ∀ a : A, a ∈ maximalIdeal A → (⟨algebraMap A K a, hAV a⟩ : ↥V) ∈ maximalIdeal ↥V)
    (x y : K) (hx : x ∈ V) (hy : y ∈ V)
    (hxy : IsIntegral ↥(Algebra.adjoin A ({x} : Set K)) y)
    (hyx : IsIntegral ↥(Algebra.adjoin A ({y} : Set K)) x) :
    (∀ p : Polynomial A, p.Monic → ∀ hp : Polynomial.aeval x (p.map (algebraMap A K)) ∈ V,
        (⟨_, hp⟩ : ↥V) ∉ maximalIdeal ↥V) ↔
    (∀ p : Polynomial A, p.Monic → ∀ hp : Polynomial.aeval y (p.map (algebraMap A K)) ∈ V,
        (⟨_, hp⟩ : ↥V) ∉ maximalIdeal ↥V) := by
  classical

  set κ := ResidueField ↥V with hκ
  set kA := ResidueField A with hkA
  let ιV : A →+* ↥V := ResTransfer.ι V hAV
  let φ : A →+* κ := (IsLocalRing.residue ↥V).comp ιV
  have hφker : ∀ a : A, a ∈ maximalIdeal A → φ a = 0 := by
    intro a ha
    change IsLocalRing.residue ↥V (ιV a) = 0
    rw [IsLocalRing.residue_eq_zero_iff]
    exact hmV a ha
  let φbar : kA →+* κ := Ideal.Quotient.lift (maximalIdeal A) φ hφker
  have hφbar : ∀ a : A, φbar (IsLocalRing.residue A a) = φ a := fun a => Ideal.Quotient.lift_mk _ _ _
  letI algk : Algebra kA κ := φbar.toAlgebra

  have L2 : ∀ (v : K) (hv : v ∈ V),
      (∃ p : Polynomial A, p.Monic ∧ ∃ hp : Polynomial.aeval v (p.map (algebraMap A K)) ∈ V, (⟨_, hp⟩ : ↥V) ∈ maximalIdeal ↥V) ↔
      IsIntegral kA (IsLocalRing.residue ↥V ⟨v, hv⟩) := by
    intro v hv

    have hres : ∀ p : Polynomial A, IsLocalRing.residue ↥V (p.eval₂ ιV ⟨v, hv⟩) =
        Polynomial.aeval (IsLocalRing.residue ↥V ⟨v, hv⟩) (p.map (IsLocalRing.residue A)) := by
      intro p
      rw [Polynomial.hom_eval₂, Polynomial.aeval_def, Polynomial.eval₂_map]
      congr 1
      try (ext a; change φ a = φbar (IsLocalRing.residue A a); rw [hφbar])
    have hval : ∀ p : Polynomial A, (⟨Polynomial.aeval v (p.map (algebraMap A K)),
        by rw [ResTransfer.aeval_map_eq_val V hAV v hv p]; exact (p.eval₂ ιV ⟨v, hv⟩).2⟩ : ↥V) = p.eval₂ ιV ⟨v, hv⟩ :=
      fun p => Subtype.ext (ResTransfer.aeval_map_eq_val V hAV v hv p)
    constructor
    · rintro ⟨p, hpm, hp, hpmem⟩
      refine ⟨p.map (IsLocalRing.residue A), hpm.map _, ?_⟩
      rw [← Polynomial.aeval_def, ← hres, IsLocalRing.residue_eq_zero_iff]
      convert hpmem using 1
      exact (hval p).symm
    · rintro ⟨P, hPm, hP⟩

      obtain ⟨p, hpP, -, hpm⟩ := Polynomial.lifts_and_degree_eq_and_monic
        ((Polynomial.lifts_iff_coeff_lifts P).mpr (fun n => Ideal.Quotient.mk_surjective (P.coeff n))) hPm
      refine ⟨p, hpm, by rw [ResTransfer.aeval_map_eq_val V hAV v hv p]; exact (p.eval₂ ιV ⟨v, hv⟩).2, ?_⟩
      have hpP' : p.map (IsLocalRing.residue A) = P := hpP
      rw [hval p, ← IsLocalRing.residue_eq_zero_iff, hres, hpP']
      exact hP

  have L3 : ∀ (a b : K) (ha : a ∈ V) (hb : b ∈ V), IsIntegral ↥(Algebra.adjoin A ({b} : Set K)) a →
      IsIntegral kA (IsLocalRing.residue ↥V ⟨b, hb⟩) → IsIntegral kA (IsLocalRing.residue ↥V ⟨a, ha⟩) := by
    intro a b ha hb hint hbint

    let fr : Polynomial A →ₐ[A] ↥(Algebra.adjoin A ({b} : Set K)) :=
      (Polynomial.aeval b : Polynomial A →ₐ[A] K).codRestrict (Algebra.adjoin A ({b} : Set K))
        (fun g => Polynomial.aeval_mem_adjoin_singleton A b)
    have hfr : ∀ g, ((fr g : ↥(Algebra.adjoin A ({b} : Set K))) : K) = Polynomial.aeval b g := fun _ => rfl
    have hfrsurj : Function.Surjective fr := by
      intro r
      have : (r : K) ∈ (Polynomial.aeval b : Polynomial A →ₐ[A] K).range := by
        rw [← Algebra.adjoin_singleton_eq_range_aeval]; exact r.2
      obtain ⟨g, hg⟩ := this
      exact ⟨g, Subtype.ext hg⟩
    obtain ⟨Q, hQm, hQ⟩ := hint
    obtain ⟨Qg, hQg, -, hQgm⟩ := Polynomial.lifts_and_degree_eq_and_monic
      ((Polynomial.lifts_iff_coeff_lifts Q).mpr (fun n => hfrsurj (Q.coeff n))) hQm

    let f : Polynomial A →+* K := (Polynomial.aeval b : Polynomial A →ₐ[A] K).toRingHom
    have hrelK : Qg.eval₂ f a = 0 := by
      have h1 : Polynomial.aeval a Q = 0 := hQ
      rw [← hQg, Polynomial.aeval_def, Polynomial.eval₂_map] at h1
      convert h1 using 2
      rfl

    let fV : Polynomial A →+* ↥V := Polynomial.eval₂RingHom ιV ⟨b, hb⟩
    have hfV : ∀ g, ((fV g : ↥V) : K) = f g := by
      intro g
      change V.subtype (Polynomial.eval₂ ιV ⟨b, hb⟩ g) = Polynomial.aeval b g
      rw [Polynomial.hom_eval₂, Polynomial.aeval_def]
      rfl
    have hrelV : Qg.eval₂ fV ⟨a, ha⟩ = 0 := by
      apply Subtype.ext
      change V.subtype (Qg.eval₂ fV ⟨a, ha⟩) = 0
      rw [Polynomial.hom_eval₂]
      have : V.subtype.comp fV = f := RingHom.ext (fun g => hfV g)
      rw [this]
      exact hrelK
    let fκ : Polynomial A →+* κ := Polynomial.eval₂RingHom φ (IsLocalRing.residue ↥V ⟨b, hb⟩)
    have hfκ : (IsLocalRing.residue ↥V).comp fV = fκ := by
      apply Polynomial.ringHom_ext
      · intro c
        change IsLocalRing.residue ↥V (Polynomial.eval₂ ιV ⟨b, hb⟩ (Polynomial.C c)) = Polynomial.eval₂ φ _ (Polynomial.C c)
        rw [Polynomial.eval₂_C, Polynomial.eval₂_C]; rfl
      · change IsLocalRing.residue ↥V (Polynomial.eval₂ ιV ⟨b, hb⟩ Polynomial.X) = Polynomial.eval₂ φ _ Polynomial.X
        rw [Polynomial.eval₂_X, Polynomial.eval₂_X]
    have hrelκ : Qg.eval₂ fκ (IsLocalRing.residue ↥V ⟨a, ha⟩) = 0 := by
      rw [← hfκ, ← Polynomial.hom_eval₂, hrelV, map_zero]

    letI alg1 : Algebra (Polynomial A) κ := fκ.toAlgebra
    have hI1 : @IsIntegral (Polynomial A) κ _ _ alg1 (IsLocalRing.residue ↥V ⟨a, ha⟩) :=
      ⟨Qg, hQgm, by rw [Polynomial.eval₂_eq_eval_map] at hrelκ ⊢; exact hrelκ⟩
    let fκbar : Polynomial kA →+* κ := (Polynomial.aeval (IsLocalRing.residue ↥V ⟨b, hb⟩) : Polynomial kA →ₐ[kA] κ).toRingHom
    letI alg2 : Algebra (Polynomial A) (Polynomial kA) := (Polynomial.mapRingHom (IsLocalRing.residue A)).toAlgebra
    letI alg3 : Algebra (Polynomial kA) κ := fκbar.toAlgebra
    haveI tow1 : IsScalarTower (Polynomial A) (Polynomial kA) κ := by
      refine IsScalarTower.of_algebraMap_eq (fun g => ?_)
      change fκ g = Polynomial.aeval (IsLocalRing.residue ↥V ⟨b, hb⟩) (Polynomial.mapRingHom (IsLocalRing.residue A) g)
      rw [Polynomial.coe_mapRingHom, Polynomial.aeval_def, Polynomial.eval₂_map]
      congr 1
      try (ext c; change φ c = φbar (IsLocalRing.residue A c); rw [hφbar])
    have hI2 : @IsIntegral (Polynomial kA) κ _ _ alg3 (IsLocalRing.residue ↥V ⟨a, ha⟩) := hI1.tower_top

    let S' : Subalgebra kA κ := Algebra.adjoin kA ({IsLocalRing.residue ↥V ⟨b, hb⟩} : Set κ)
    let fr' : Polynomial kA →ₐ[kA] ↥S' :=
      (Polynomial.aeval (IsLocalRing.residue ↥V ⟨b, hb⟩) : Polynomial kA →ₐ[kA] κ).codRestrict S'
        (fun g => Polynomial.aeval_mem_adjoin_singleton kA _)
    letI alg4 : Algebra (Polynomial kA) ↥S' := fr'.toRingHom.toAlgebra
    haveI tow2 : IsScalarTower (Polynomial kA) ↥S' κ := IsScalarTower.of_algebraMap_eq (fun g => rfl)
    have hI3 : IsIntegral ↥S' (IsLocalRing.residue ↥V ⟨a, ha⟩) := hI2.tower_top

    haveI : Algebra.IsIntegral kA ↥S' := by
      refine ⟨fun s => ?_⟩
      have hs : IsIntegral kA (s : κ) := adjoin_le_integralClosure hbint s.2
      exact (isIntegral_algHom_iff S'.val Subtype.val_injective).mp hs
    exact isIntegral_trans (R := kA) (A := ↥S') _ hI3

  have key : ∀ (v : K) (hv : v ∈ V),
      (∀ p : Polynomial A, p.Monic → ∀ hp : Polynomial.aeval v (p.map (algebraMap A K)) ∈ V, (⟨_, hp⟩ : ↥V) ∉ maximalIdeal ↥V) ↔
      ¬ IsIntegral kA (IsLocalRing.residue ↥V ⟨v, hv⟩) := by
    intro v hv
    rw [← L2 v hv]
    constructor
    · rintro h ⟨p, hpm, hp, hmem⟩; exact h p hpm hp hmem
    · intro h p hpm hp hmem; exact h ⟨p, hpm, hp, hmem⟩
  rw [key x hx, key y hy, not_iff_not]
  exact ⟨fun h => L3 y x hy hx hxy h, fun h => L3 x y hx hy hyx h⟩

end S_ValuationSubring_forall_monic_aeval_not_mem_maximalIdeal_iff_of_isIntegral_adjoin
end P2MW

-- merged from Theorems/Thm_ValuationSubring_forall_monic_aeval_not_mem_maximalIdeal_iff_of_isIntegral_adjoin.lean
section
set_option autoImplicit false

open IsLocalRing

theorem ValuationSubring.forall_monic_aeval_not_mem_maximalIdeal_iff_of_isIntegral_adjoin
    (A K : Type) [CommRing A] [IsLocalRing A] [Field K] [Algebra A K] (V : ValuationSubring K)
    (hAV : ∀ a : A, algebraMap A K a ∈ V)
    (hmV : ∀ a : A, a ∈ maximalIdeal A → (⟨algebraMap A K a, hAV a⟩ : ↥V) ∈ maximalIdeal ↥V)
    (x y : K) (hx : x ∈ V) (hy : y ∈ V)
    (hxy : IsIntegral ↥(Algebra.adjoin A ({x} : Set K)) y)
    (hyx : IsIntegral ↥(Algebra.adjoin A ({y} : Set K)) x) :
    (∀ p : Polynomial A, p.Monic → ∀ hp : Polynomial.aeval x (p.map (algebraMap A K)) ∈ V,
        (⟨_, hp⟩ : ↥V) ∉ maximalIdeal ↥V) ↔
    (∀ p : Polynomial A, p.Monic → ∀ hp : Polynomial.aeval y (p.map (algebraMap A K)) ∈ V,
        (⟨_, hp⟩ : ↥V) ∉ maximalIdeal ↥V) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_forall_monic_aeval_not_mem_maximalIdeal_iff_of_isIntegral_adjoin.solution

end
