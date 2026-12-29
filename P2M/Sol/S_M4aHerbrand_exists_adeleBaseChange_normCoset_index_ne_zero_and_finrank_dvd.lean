module
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Lemmas
public import Mathlib.Algebra.BigOperators.Pi
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.Field.Basic
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Pi.Units
public import Mathlib.Algebra.GroupWithZero.Action.Pi
public import Mathlib.Algebra.GroupWithZero.Idempotent
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.Torsion.Pi
public import Mathlib.Algebra.Module.Torsion.Prod
public import Mathlib.Algebra.Polynomial.Module.AEval
public import Mathlib.Algebra.Ring.Aut
public import Mathlib.Algebra.Ring.Equiv
public import Mathlib.Algebra.Ring.Idempotent
public import Mathlib.Algebra.Ring.Pi
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Data.Fintype.Pigeonhole
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Dynamics.PeriodicPts.Defs
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import Mathlib.GroupTheory.Finiteness
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Perm.Cycle.Basic
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Torsion
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.TensorProduct.Tower
public import Mathlib.Logic.Function.Iterate
public import Mathlib.NumberTheory.Divisors
public import Mathlib.NumberTheory.NumberField.AdeleRing
public import Mathlib.NumberTheory.NumberField.Basic
public import Mathlib.NumberTheory.NumberField.InfinitePlace.Ramification
public import Mathlib.NumberTheory.NumberField.Units.DirichletTheorem
public import Mathlib.NumberTheory.RamificationInertia.Galois
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.Hilbert90
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.Algebraic.Basic
public import Mathlib.RingTheory.DedekindDomain.Different
public import Mathlib.RingTheory.DedekindDomain.Factorization
public import Mathlib.RingTheory.DedekindDomain.Ideal.Lemmas
public import Mathlib.RingTheory.DedekindDomain.SInteger
public import Mathlib.RingTheory.Finiteness.Basic
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.Localization
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.Idempotents
public import Mathlib.RingTheory.Norm.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.TensorProduct.Basic
public import Mathlib.RingTheory.TensorProduct.Free
public import Mathlib.RingTheory.TensorProduct.Pi
public import Mathlib.RingTheory.Trace.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.Valued.WithZeroMulInt
public import Definitions.Def_DedekindDomain_Completion_BaseChange
public import Definitions.Def_M4aHerbrand_GenuineTensorEquiv
public import Definitions.Def_M4aHerbrand_IdeleClassVocab
public import Theorems.Thm_IsDedekindDomain_FiniteAdeleRing_exists_monoidHom_units_classGroup_surjective_ker_eq
public import Definitions.Def_M4aHerbrand_AdeleBaseChange
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Theorems.Thm_M4aHerbrand_sUnit_tateCard_mul_localDegreeProd
public import Theorems.Thm_M4aHerbrand_finSIdele_tateCard_eq_localDegreeProd
public import Theorems.Thm_M4aHerbrand_infiniteIdele_tateCard_eq_localDegreeProd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-ext] IsDedekindDomain.HeightOneSpectrum.adicCompletion.ext
attribute [-ext] NumberField.InfinitePlace.Completion.ext
namespace P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd
attribute [-simp] NumberField.FiniteSIdele.fibre_inr NumberField.FiniteSIdele.fibre_inl GroupCohomology.RepPi.proj_hom_apply GroupCohomology.RepPi.map_hom_apply GroupCohomology.RepPi.piRepresentation_apply GroupCohomology.RepPi.lift_hom_apply Rep.coe_invariantsMap_apply Rep.tateH0Map_mk Rep.coe_tateHneg1Map_apply Representation.coe_normToInvariants_apply Representation.normBar_mk

set_option synthInstance.maxHeartbeats 1600000
set_option maxSynthPendingDepth 3
attribute [-instance] Quotient.instLE_mathlib

section Fold_RigidityIdempotents

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace Rigidity
p2m_open "M4aHerbrand"

variable {A : Type*} [CommRing A]

section Coordinates

variable {ι : Type*} {K : ι → Type*} [∀ i, CommRing (K i)] [∀ i, NoZeroDivisors (K i)]
  (ev : ∀ i, A →+* K i) (hev : ∀ a b : A, (∀ i, ev i a = ev i b) → a = b)
  (δ : ι → A) (hδ₁ : ∀ i, ev i (δ i) = 1) (hδ₀ : ∀ i j, j ≠ i → ev j (δ i) = 0)

end Coordinates

end M4aHerbrand.Rigidity

end Fold_RigidityIdempotents

section Fold_AdeleIndicators

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace Rigidity
p2m_open "M4aHerbrand"

section FamilyFree

variable {A : Type*} [CommRing A] {ι : Type*} (δ : ι → A)
  (hid : ∀ i, IsIdempotentElem (δ i)) (hne : ∀ i, δ i ≠ 0)
  (hfaith : ∀ a : A, (∀ i, a * δ i = 0) → a = 0)
  (hcorner : ∀ (e : A), IsIdempotentElem e → ∀ i, e * δ i = 0 ∨ e * δ i = δ i)

end FamilyFree

section Adele

open NumberField IsDedekindDomain

variable (R F : Type*) [CommRing R] [IsDedekindDomain R] [Field F] [Algebra R F] [IsFractionRing R F]

abbrev PlaceIndex := InfinitePlace F ⊕ HeightOneSpectrum R

noncomputable def finiteIndicator [DecidableEq (HeightOneSpectrum R)] (w : HeightOneSpectrum R) :
    FiniteAdeleRing R F :=
  ⟨Pi.single w 1, Filter.Eventually.of_forall fun v => by
    by_cases h : v = w
    · subst h; rw [Pi.single_eq_same]; exact one_mem _
    · rw [Pi.single_eq_of_ne h]; exact zero_mem _⟩

noncomputable def indicator [DecidableEq (InfinitePlace F)] [DecidableEq (HeightOneSpectrum R)] :
    PlaceIndex R F → AdeleRing R F
  | Sum.inl v => (Pi.single v 1, 0)
  | Sum.inr w => (0, finiteIndicator R F w)

variable [DecidableEq (InfinitePlace F)] [DecidableEq (HeightOneSpectrum R)]

end Adele

end M4aHerbrand.Rigidity

end Fold_AdeleIndicators

section Fold_AdeleCorners

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace Rigidity
p2m_open "M4aHerbrand"

open NumberField IsDedekindDomain

section Corners

variable (R F : Type*) [CommRing R] [IsDedekindDomain R] [Field F] [Algebra R F] [IsFractionRing R F]

variable [DecidableEq (InfinitePlace F)] [DecidableEq (HeightOneSpectrum R)]

end Corners

end M4aHerbrand.Rigidity

end Fold_AdeleCorners

section Fold_HerbrandQuotient

open Finset

namespace M4aLocalCFT

universe u

variable {A : Type u} [AddCommGroup A]

structure HerbrandPair (A : Type u) [AddCommGroup A] where

  derive : A →+ A

  norm : A →+ A

  derive_norm : ∀ a : A, derive (norm a) = 0

  norm_derive : ∀ a : A, norm (derive a) = 0

namespace HerbrandPair

variable (P : HerbrandPair A)

theorem range_norm_le_ker_derive : P.norm.range ≤ P.derive.ker := by
  rintro b ⟨a, rfl⟩
  exact P.derive_norm a

theorem range_derive_le_ker_norm : P.derive.range ≤ P.norm.ker := by
  rintro b ⟨a, rfl⟩
  exact P.norm_derive a

noncomputable def tateCard₀ : ℕ :=
  Nat.card (P.derive.ker ⧸ P.norm.range.addSubgroupOf P.derive.ker)

noncomputable def tateCard₁ : ℕ :=
  Nat.card (P.norm.ker ⧸ P.derive.range.addSubgroupOf P.norm.ker)

section Lagrange

private theorem card_ker_derive_eq :
    Nat.card P.derive.ker = P.tateCard₀ * Nat.card P.norm.range := by
  have h := AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup
    (P.norm.range.addSubgroupOf P.derive.ker)
  rw [h]
  congr 1
  exact Nat.card_congr
    (AddSubgroup.addSubgroupOfEquivOfLe P.range_norm_le_ker_derive).toEquiv

private theorem card_ker_norm_eq :
    Nat.card P.norm.ker = P.tateCard₁ * Nat.card P.derive.range := by
  have h := AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup
    (P.derive.range.addSubgroupOf P.norm.ker)
  rw [h]
  congr 1
  exact Nat.card_congr
    (AddSubgroup.addSubgroupOfEquivOfLe P.range_derive_le_ker_norm).toEquiv

private theorem card_eq_card_range_mul_card_ker (f : A →+ A) :
    Nat.card A = Nat.card f.range * Nat.card f.ker := by
  rw [AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup f.ker]
  congr 1
  exact Nat.card_congr (QuotientAddGroup.quotientKerEquivRange f).toEquiv

end Lagrange

theorem tateCard₀_eq_tateCard₁_of_finite [Finite A] : P.tateCard₀ = P.tateCard₁ := by
  haveI : Nonempty P.derive.range := ⟨0⟩
  haveI : Nonempty P.norm.range := ⟨0⟩
  have hDr : 0 < Nat.card P.derive.range := Nat.card_pos
  have hNr : 0 < Nat.card P.norm.range := Nat.card_pos

  have key : Nat.card P.derive.range * Nat.card P.norm.range * P.tateCard₀ =
      Nat.card P.derive.range * Nat.card P.norm.range * P.tateCard₁ := by
    calc Nat.card P.derive.range * Nat.card P.norm.range * P.tateCard₀
        = Nat.card P.derive.range * (P.tateCard₀ * Nat.card P.norm.range) := by ring
      _ = Nat.card P.derive.range * Nat.card P.derive.ker := by rw [← P.card_ker_derive_eq]
      _ = Nat.card A := (card_eq_card_range_mul_card_ker P.derive).symm
      _ = Nat.card P.norm.range * Nat.card P.norm.ker :=
          card_eq_card_range_mul_card_ker P.norm
      _ = Nat.card P.norm.range * (P.tateCard₁ * Nat.card P.derive.range) := by
          rw [← P.card_ker_norm_eq]
      _ = Nat.card P.derive.range * Nat.card P.norm.range * P.tateCard₁ := by ring
  exact Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hDr hNr) key

theorem tateCard₁_ne_zero_of_finite [Finite A] : P.tateCard₁ ≠ 0 := by
  rw [tateCard₁]
  exact Nat.card_ne_zero.mpr ⟨⟨QuotientAddGroup.mk 0⟩, inferInstance⟩

section Cyclic

variable (σ : AddAut A) (n : ℕ)

private theorem telescope (a : A) :
    ∑ i ∈ range n, ((σ ^ (i + 1)) a - (σ ^ i) a) = (σ ^ n) a - a := by
  induction n with
  | zero => simp
  | succ k ih =>
      rw [Finset.sum_range_succ, ih]
      abel

noncomputable def ofAddAut (hσ : σ ^ n = 1) : HerbrandPair A where
  derive := σ.toAddMonoidHom - AddMonoidHom.id A
  norm := ∑ i ∈ range n, (σ ^ i).toAddMonoidHom
  derive_norm a := by
    simp only [AddMonoidHom.sub_apply, AddMonoidHom.id_apply,
      AddMonoidHom.finsetSum_apply, AddEquiv.coe_toAddMonoidHom]
    rw [map_sum, ← Finset.sum_sub_distrib]
    have hstep : ∀ i ∈ range n, σ ((σ ^ i) a) - (σ ^ i) a
        = (σ ^ (i + 1)) a - (σ ^ i) a := by
      intro i _
      rw [pow_succ', AddAut.mul_apply']
    rw [Finset.sum_congr rfl hstep, telescope σ n a, hσ]
    simp
  norm_derive a := by
    simp only [AddMonoidHom.sub_apply, AddMonoidHom.id_apply,
      AddMonoidHom.finsetSum_apply, AddEquiv.coe_toAddMonoidHom]
    have hstep : ∀ i ∈ range n, (σ ^ i) (σ a - a) = (σ ^ (i + 1)) a - (σ ^ i) a := by
      intro i _
      rw [map_sub, pow_succ, AddAut.mul_apply']
    rw [Finset.sum_congr rfl hstep, telescope σ n a, hσ]
    simp

@[scoped simp] theorem ofAddAut_derive_apply (hσ : σ ^ n = 1) (a : A) :
    (ofAddAut σ n hσ).derive a = σ a - a := rfl

theorem ofAddAut_norm_apply (hσ : σ ^ n = 1) (a : A) :
    (ofAddAut σ n hσ).norm a = ∑ i ∈ range n, (σ ^ i) a := by
  show (∑ i ∈ range n, (σ ^ i).toAddMonoidHom) a = _
  simp only [AddMonoidHom.finsetSum_apply, AddEquiv.coe_toAddMonoidHom]

end Cyclic

end HerbrandPair
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair"

section Gates

open HerbrandPair

private def negAddAut (B : Type*) [AddCommGroup B] : AddAut B where
  toFun := Neg.neg
  invFun := Neg.neg
  left_inv := neg_neg
  right_inv := neg_neg
  map_add' := neg_add

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT"

end Fold_HerbrandQuotient
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT"

section Fold_HerbrandQuotientMultiplicative

open Finset

namespace M4aLocalCFT

section ExactCycle

theorem nat_card_eq_card_range_mul_card_ker {G H : Type*} [AddCommGroup G] [AddCommGroup H]
    (f : G →+ H) : Nat.card G = Nat.card f.range * Nat.card f.ker := by
  rw [AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup f.ker]
  congr 1
  exact Nat.card_congr (QuotientAddGroup.quotientKerEquivRange f).toEquiv

variable {G₀ G₁ G₂ G₃ G₄ G₅ : Type*}
  [AddCommGroup G₀] [AddCommGroup G₁] [AddCommGroup G₂]
  [AddCommGroup G₃] [AddCommGroup G₄] [AddCommGroup G₅]

theorem card_mul_eq_of_exactCycle
    (f₀ : G₀ →+ G₁) (f₁ : G₁ →+ G₂) (f₂ : G₂ →+ G₃)
    (f₃ : G₃ →+ G₄) (f₄ : G₄ →+ G₅) (f₅ : G₅ →+ G₀)
    (h₀ : f₀.range = f₁.ker) (h₁ : f₁.range = f₂.ker) (h₂ : f₂.range = f₃.ker)
    (h₃ : f₃.range = f₄.ker) (h₄ : f₄.range = f₅.ker) (h₅ : f₅.range = f₀.ker) :
    Nat.card G₀ * Nat.card G₂ * Nat.card G₄ =
      Nat.card G₁ * Nat.card G₃ * Nat.card G₅ := by
  have e₀ : Nat.card G₀ = Nat.card f₀.range * Nat.card f₅.range := by
    rw [nat_card_eq_card_range_mul_card_ker f₀, ← h₅]
  have e₁ : Nat.card G₁ = Nat.card f₁.range * Nat.card f₀.range := by
    rw [nat_card_eq_card_range_mul_card_ker f₁, ← h₀]
  have e₂ : Nat.card G₂ = Nat.card f₂.range * Nat.card f₁.range := by
    rw [nat_card_eq_card_range_mul_card_ker f₂, ← h₁]
  have e₃ : Nat.card G₃ = Nat.card f₃.range * Nat.card f₂.range := by
    rw [nat_card_eq_card_range_mul_card_ker f₃, ← h₂]
  have e₄ : Nat.card G₄ = Nat.card f₄.range * Nat.card f₃.range := by
    rw [nat_card_eq_card_range_mul_card_ker f₄, ← h₃]
  have e₅ : Nat.card G₅ = Nat.card f₅.range * Nat.card f₄.range := by
    rw [nat_card_eq_card_range_mul_card_ker f₅, ← h₄]
  rw [e₀, e₁, e₂, e₃, e₄, e₅]
  ring

end ExactCycle
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT"

namespace HerbrandPair

variable {A : Type*} {B : Type*} [AddCommGroup A] [AddCommGroup B]

@[simps derive norm]
noncomputable def prod (P : HerbrandPair A) (Q : HerbrandPair B) : HerbrandPair (A × B) where
  derive := P.derive.prodMap Q.derive
  norm := P.norm.prodMap Q.norm
  derive_norm a := by
    show (P.derive (P.norm a.1), Q.derive (Q.norm a.2)) = 0
    rw [P.derive_norm a.1, Q.derive_norm a.2]
    rfl
  norm_derive a := by
    show (P.norm (P.derive a.1), Q.norm (Q.derive a.2)) = 0
    rw [P.norm_derive a.1, Q.norm_derive a.2]
    rfl

variable (P : HerbrandPair A) (Q : HerbrandPair B)

private theorem fst_mem_ker_of_mem_ker_prod {x : A × B}
    (hx : x ∈ (P.prod Q).derive.ker) : x.1 ∈ P.derive.ker := by
  rw [AddMonoidHom.mem_ker] at hx ⊢
  exact (Prod.ext_iff.mp hx).1

private theorem snd_mem_ker_of_mem_ker_prod {x : A × B}
    (hx : x ∈ (P.prod Q).derive.ker) : x.2 ∈ Q.derive.ker := by
  rw [AddMonoidHom.mem_ker] at hx ⊢
  exact (Prod.ext_iff.mp hx).2

private noncomputable def prodTateCompare :
    ((P.prod Q).derive.ker) →+
      ((P.derive.ker ⧸ P.norm.range.addSubgroupOf P.derive.ker) ×
       (Q.derive.ker ⧸ Q.norm.range.addSubgroupOf Q.derive.ker)) where
  toFun x :=
    (QuotientAddGroup.mk ⟨x.1.1, fst_mem_ker_of_mem_ker_prod P Q x.2⟩,
     QuotientAddGroup.mk ⟨x.1.2, snd_mem_ker_of_mem_ker_prod P Q x.2⟩)
  map_zero' := rfl
  map_add' _ _ := rfl

private theorem prodTateCompare_surjective :
    Function.Surjective (prodTateCompare P Q) := by
  rintro ⟨c₁, c₂⟩
  refine QuotientAddGroup.induction_on c₁ fun a => ?_
  refine QuotientAddGroup.induction_on c₂ fun b => ?_
  refine ⟨⟨(a.1, b.1), ?_⟩, rfl⟩
  rw [AddMonoidHom.mem_ker]
  show (P.derive a.1, Q.derive b.1) = 0
  rw [AddMonoidHom.mem_ker.mp a.2, AddMonoidHom.mem_ker.mp b.2]
  rfl

private theorem ker_prodTateCompare :
    (prodTateCompare P Q).ker =
      (P.prod Q).norm.range.addSubgroupOf (P.prod Q).derive.ker := by
  ext x
  simp only [AddMonoidHom.mem_ker, AddSubgroup.mem_addSubgroupOf]
  constructor
  · intro h
    have h1 : (QuotientAddGroup.mk ⟨x.1.1, fst_mem_ker_of_mem_ker_prod P Q x.2⟩ :
        P.derive.ker ⧸ P.norm.range.addSubgroupOf P.derive.ker) = 0 := congrArg Prod.fst h
    have h2 : (QuotientAddGroup.mk ⟨x.1.2, snd_mem_ker_of_mem_ker_prod P Q x.2⟩ :
        Q.derive.ker ⧸ Q.norm.range.addSubgroupOf Q.derive.ker) = 0 := congrArg Prod.snd h
    rw [QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_addSubgroupOf] at h1 h2
    obtain ⟨a, ha⟩ := h1
    obtain ⟨b, hb⟩ := h2
    exact ⟨(a, b), Prod.ext ha hb⟩
  · rintro ⟨⟨a, b⟩, hab⟩
    have ha : P.norm a = x.1.1 := congrArg Prod.fst hab
    have hb : Q.norm b = x.1.2 := congrArg Prod.snd hab
    refine Prod.ext ?_ ?_ <;>
      simp only [prodTateCompare, AddMonoidHom.coe_mk, ZeroHom.coe_mk, Prod.fst_zero,
        Prod.snd_zero] <;>
      rw [QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_addSubgroupOf]
    · exact ⟨a, ha⟩
    · exact ⟨b, hb⟩

theorem tateCard₀_prod : (P.prod Q).tateCard₀ = P.tateCard₀ * Q.tateCard₀ := by
  rw [tateCard₀, tateCard₀, tateCard₀, ← Nat.card_prod, ← ker_prodTateCompare]
  exact Nat.card_congr
    (QuotientAddGroup.quotientKerEquivOfSurjective _
      (prodTateCompare_surjective P Q)).symm.toEquiv |>.symm

@[simps derive norm]
noncomputable def swap (P : HerbrandPair A) : HerbrandPair A where
  derive := P.norm
  norm := P.derive
  derive_norm := P.norm_derive
  norm_derive := P.derive_norm

@[scoped simp] theorem tateCard₀_swap : P.swap.tateCard₀ = P.tateCard₁ := rfl

@[scoped simp] theorem tateCard₁_swap : P.swap.tateCard₁ = P.tateCard₀ := rfl

@[scoped simp] theorem swap_swap : P.swap.swap = P := rfl

theorem swap_prod : (P.prod Q).swap = P.swap.prod Q.swap := rfl

theorem tateCard₁_prod : (P.prod Q).tateCard₁ = P.tateCard₁ * Q.tateCard₁ := by
  have := tateCard₀_prod P.swap Q.swap
  rwa [← swap_prod, tateCard₀_swap, tateCard₀_swap, tateCard₀_swap] at this

end HerbrandPair
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT"

open HerbrandPair

structure HerbrandTriple (A B C : Type*)
    [AddCommGroup A] [AddCommGroup B] [AddCommGroup C] where

  P : HerbrandPair A

  Q : HerbrandPair B

  R : HerbrandPair C

  ι : A →+ B

  π : B →+ C

  ι_injective : Function.Injective ι

  π_surjective : Function.Surjective π

  exact : ι.range = π.ker

  derive_ι : ∀ a, Q.derive (ι a) = ι (P.derive a)

  norm_ι : ∀ a, Q.norm (ι a) = ι (P.norm a)

  derive_π : ∀ b, R.derive (π b) = π (Q.derive b)

  norm_π : ∀ b, R.norm (π b) = π (Q.norm b)

namespace HerbrandTriple

variable {A B C : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
variable (T : HerbrandTriple A B C)

noncomputable def swap : HerbrandTriple A B C where
  P := T.P.swap
  Q := T.Q.swap
  R := T.R.swap
  ι := T.ι
  π := T.π
  ι_injective := T.ι_injective
  π_surjective := T.π_surjective
  exact := T.exact
  derive_ι := T.norm_ι
  norm_ι := T.derive_ι
  derive_π := T.norm_π
  norm_π := T.derive_π

@[scoped simp] theorem swap_swap : T.swap.swap = T := rfl

theorem exists_of_π_eq_zero {b : B} (hb : T.π b = 0) : ∃ a, T.ι a = b := by
  have : b ∈ T.π.ker := hb
  rw [← T.exact] at this
  exact this

private def ιKer : (T.P.derive.ker : AddSubgroup A) →+ (T.Q.derive.ker : AddSubgroup B) where
  toFun a := ⟨T.ι a.1, by
    rw [AddMonoidHom.mem_ker, T.derive_ι, AddMonoidHom.mem_ker.mp a.2, map_zero]⟩
  map_zero' := Subtype.ext (map_zero T.ι)
  map_add' a b := Subtype.ext (map_add T.ι a.1 b.1)

@[scoped simp] private theorem ιKer_coe (a : T.P.derive.ker) : (T.ιKer a : B) = T.ι a.1 := rfl

private def πKer : (T.Q.derive.ker : AddSubgroup B) →+ (T.R.derive.ker : AddSubgroup C) where
  toFun b := ⟨T.π b.1, by
    rw [AddMonoidHom.mem_ker, T.derive_π, AddMonoidHom.mem_ker.mp b.2, map_zero]⟩
  map_zero' := Subtype.ext (map_zero T.π)
  map_add' a b := Subtype.ext (map_add T.π a.1 b.1)

@[scoped simp] private theorem πKer_coe (b : T.Q.derive.ker) : (T.πKer b : C) = T.π b.1 := rfl

noncomputable def inducedι :
    (T.P.derive.ker ⧸ T.P.norm.range.addSubgroupOf T.P.derive.ker) →+
      (T.Q.derive.ker ⧸ T.Q.norm.range.addSubgroupOf T.Q.derive.ker) :=
  QuotientAddGroup.map _ _ T.ιKer (by
    intro x hx
    rw [AddSubgroup.mem_addSubgroupOf] at hx
    rw [AddSubgroup.mem_comap, AddSubgroup.mem_addSubgroupOf]
    obtain ⟨a, ha⟩ := hx
    exact ⟨T.ι a, by rw [T.norm_ι, ha]; rfl⟩)

noncomputable def inducedπ :
    (T.Q.derive.ker ⧸ T.Q.norm.range.addSubgroupOf T.Q.derive.ker) →+
      (T.R.derive.ker ⧸ T.R.norm.range.addSubgroupOf T.R.derive.ker) :=
  QuotientAddGroup.map _ _ T.πKer (by
    intro x hx
    rw [AddSubgroup.mem_addSubgroupOf] at hx
    rw [AddSubgroup.mem_comap, AddSubgroup.mem_addSubgroupOf]
    obtain ⟨b, hb⟩ := hx
    exact ⟨T.π b, by rw [T.norm_π, hb]; rfl⟩)

@[scoped simp] theorem inducedι_mk (a : T.P.derive.ker) :
    T.inducedι (QuotientAddGroup.mk a) = QuotientAddGroup.mk (T.ιKer a) :=
  rfl

@[scoped simp] theorem inducedπ_mk (b : T.Q.derive.ker) :
    T.inducedπ (QuotientAddGroup.mk b) = QuotientAddGroup.mk (T.πKer b) :=
  rfl

def ConnectingRel (c : C) (a : A) : Prop :=
  ∃ b : B, T.π b = c ∧ T.ι a = T.Q.derive b

theorem connectingRel_exists {c : C} (hc : c ∈ T.R.derive.ker) :
    ∃ a, a ∈ T.P.norm.ker ∧ T.ConnectingRel c a := by
  obtain ⟨b, rfl⟩ := T.π_surjective c
  have hdb : T.π (T.Q.derive b) = 0 := by
    rw [← T.derive_π]
    exact AddMonoidHom.mem_ker.mp hc
  obtain ⟨a, ha⟩ := T.exists_of_π_eq_zero hdb
  refine ⟨a, ?_, b, rfl, ha⟩
  rw [AddMonoidHom.mem_ker]
  apply T.ι_injective
  rw [← T.norm_ι, ha, T.Q.norm_derive, map_zero]

theorem connectingRel_sub_mem {c : C} {a a' : A} (h : T.ConnectingRel c a)
    (h' : T.ConnectingRel c a') : a - a' ∈ T.P.derive.range := by
  obtain ⟨b, hb, hab⟩ := h
  obtain ⟨b', hb', hab'⟩ := h'
  have hbb' : T.π (b - b') = 0 := by rw [map_sub, hb, hb', sub_self]
  obtain ⟨x, hx⟩ := T.exists_of_π_eq_zero hbb'
  refine ⟨x, T.ι_injective ?_⟩
  rw [← T.derive_ι, hx, map_sub, map_sub, hab, hab']

theorem connectingRel_add {c c' : C} {a a' : A} (h : T.ConnectingRel c a)
    (h' : T.ConnectingRel c' a') : T.ConnectingRel (c + c') (a + a') := by
  obtain ⟨b, hb, hab⟩ := h
  obtain ⟨b', hb', hab'⟩ := h'
  exact ⟨b + b', by rw [map_add, hb, hb'], by rw [map_add, map_add, hab, hab']⟩

theorem connectingRel_zero_of_mem_range_norm {c : C} (hc : c ∈ T.R.norm.range) :
    T.ConnectingRel c 0 := by
  obtain ⟨c', rfl⟩ := hc
  obtain ⟨b', rfl⟩ := T.π_surjective c'
  exact ⟨T.Q.norm b', by rw [T.norm_π], by rw [map_zero, T.Q.derive_norm]⟩

theorem connectingRel_zero : T.ConnectingRel 0 0 :=
  ⟨0, map_zero _, by rw [map_zero, map_zero]⟩

private noncomputable def connectingAux (c : T.R.derive.ker) : A :=
  (T.connectingRel_exists c.2).choose

private theorem connectingAux_mem (c : T.R.derive.ker) :
    T.connectingAux c ∈ T.P.norm.ker :=
  (T.connectingRel_exists c.2).choose_spec.1

private theorem connectingAux_rel (c : T.R.derive.ker) :
    T.ConnectingRel c.1 (T.connectingAux c) :=
  (T.connectingRel_exists c.2).choose_spec.2

private theorem tate₁_mk_eq_mk {a a' : A} (ha : a ∈ T.P.norm.ker) (ha' : a' ∈ T.P.norm.ker) :
    (QuotientAddGroup.mk ⟨a, ha⟩ :
        T.P.norm.ker ⧸ T.P.derive.range.addSubgroupOf T.P.norm.ker) =
      QuotientAddGroup.mk ⟨a', ha'⟩ ↔ a - a' ∈ T.P.derive.range := by
  rw [QuotientAddGroup.eq, AddSubgroup.mem_addSubgroupOf]
  constructor
  · intro h
    have := T.P.derive.range.neg_mem h
    simpa [sub_eq_add_neg, add_comm] using this
  · intro h
    have := T.P.derive.range.neg_mem h
    simpa [sub_eq_neg_add] using this

private noncomputable def connectingHom :
    (T.R.derive.ker : AddSubgroup C) →+
      (T.P.norm.ker ⧸ T.P.derive.range.addSubgroupOf T.P.norm.ker) where
  toFun c := QuotientAddGroup.mk ⟨T.connectingAux c, T.connectingAux_mem c⟩
  map_zero' := by
    rw [show (0 : (T.P.norm.ker ⧸ T.P.derive.range.addSubgroupOf T.P.norm.ker)) =
      QuotientAddGroup.mk ⟨0, T.P.norm.ker.zero_mem⟩ from rfl]
    rw [tate₁_mk_eq_mk]
    exact T.connectingRel_sub_mem (T.connectingAux_rel 0) T.connectingRel_zero
  map_add' c c' := by
    rw [show (QuotientAddGroup.mk ⟨T.connectingAux c, T.connectingAux_mem c⟩ +
        QuotientAddGroup.mk ⟨T.connectingAux c', T.connectingAux_mem c'⟩ :
        T.P.norm.ker ⧸ T.P.derive.range.addSubgroupOf T.P.norm.ker) =
      QuotientAddGroup.mk ⟨T.connectingAux c + T.connectingAux c',
        T.P.norm.ker.add_mem (T.connectingAux_mem c) (T.connectingAux_mem c')⟩ from rfl]
    rw [tate₁_mk_eq_mk]
    exact T.connectingRel_sub_mem (T.connectingAux_rel (c + c'))
      (T.connectingRel_add (T.connectingAux_rel c) (T.connectingAux_rel c'))

noncomputable def connecting :
    (T.R.derive.ker ⧸ T.R.norm.range.addSubgroupOf T.R.derive.ker) →+
      (T.P.norm.ker ⧸ T.P.derive.range.addSubgroupOf T.P.norm.ker) :=
  QuotientAddGroup.lift _ T.connectingHom (by
    intro c hc
    rw [AddSubgroup.mem_addSubgroupOf] at hc
    show (QuotientAddGroup.mk ⟨T.connectingAux c, T.connectingAux_mem c⟩ :
      T.P.norm.ker ⧸ T.P.derive.range.addSubgroupOf T.P.norm.ker) = 0
    rw [show (0 : (T.P.norm.ker ⧸ T.P.derive.range.addSubgroupOf T.P.norm.ker)) =
      QuotientAddGroup.mk ⟨0, T.P.norm.ker.zero_mem⟩ from rfl]
    rw [tate₁_mk_eq_mk]
    exact T.connectingRel_sub_mem (T.connectingAux_rel c) (T.connectingRel_zero_of_mem_range_norm hc))

@[scoped simp] theorem connecting_mk (c : T.R.derive.ker) :
    T.connecting (QuotientAddGroup.mk c) =
      QuotientAddGroup.mk ⟨T.connectingAux c, T.connectingAux_mem c⟩ :=
  rfl

theorem connecting_mk_eq_of_rel {c : T.R.derive.ker} {a : A} (ha : a ∈ T.P.norm.ker)
    (hrel : T.ConnectingRel c.1 a) :
    T.connecting (QuotientAddGroup.mk c) = QuotientAddGroup.mk ⟨a, ha⟩ := by
  rw [connecting_mk, tate₁_mk_eq_mk]
  exact T.connectingRel_sub_mem (T.connectingAux_rel c) hrel

theorem π_ι (a : A) : T.π (T.ι a) = 0 := by
  have h : T.ι a ∈ T.ι.range := ⟨a, rfl⟩
  rw [T.exact] at h
  exact h

private theorem tateQuot_mk_eq_mk {α : Type*} [AddCommGroup α] {K S : AddSubgroup α}
    (x y : K) :
    (QuotientAddGroup.mk x : K ⧸ S.addSubgroupOf K) = QuotientAddGroup.mk y ↔
      (x : α) - y ∈ S := by
  rw [QuotientAddGroup.eq, AddSubgroup.mem_addSubgroupOf]
  constructor
  · intro h
    have := S.neg_mem h
    simpa [neg_add_rev, sub_eq_add_neg, add_comm] using this
  · intro h
    have := S.neg_mem h
    simpa [sub_eq_neg_add] using this

private theorem tateQuot_mk_eq_zero {α : Type*} [AddCommGroup α] {K S : AddSubgroup α}
    (x : K) :
    (QuotientAddGroup.mk x : K ⧸ S.addSubgroupOf K) = 0 ↔ (x : α) ∈ S := by
  rw [QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_addSubgroupOf]

theorem exact_at_middle : T.inducedι.range = T.inducedπ.ker := by
  refine le_antisymm ?_ ?_
  · rintro x ⟨y, rfl⟩
    refine QuotientAddGroup.induction_on y fun a => ?_
    rw [AddMonoidHom.mem_ker, inducedι_mk, inducedπ_mk, tateQuot_mk_eq_zero]
    show T.π (T.ι a.1) ∈ T.R.norm.range
    rw [T.π_ι]
    exact zero_mem _
  · intro x hx
    revert hx
    refine QuotientAddGroup.induction_on x fun b => ?_
    intro hb
    rw [AddMonoidHom.mem_ker, inducedπ_mk, tateQuot_mk_eq_zero] at hb
    obtain ⟨c, hc⟩ := hb
    obtain ⟨b', rfl⟩ := T.π_surjective c
    have hsub : T.π (b.1 - T.Q.norm b') = 0 := by
      rw [map_sub, ← T.norm_π, hc]
      show T.π b.1 - (T.πKer b).1 = 0
      rw [πKer_coe, sub_self]
    obtain ⟨a, ha⟩ := T.exists_of_π_eq_zero hsub
    have haker : a ∈ T.P.derive.ker := by
      rw [AddMonoidHom.mem_ker]
      apply T.ι_injective
      rw [← T.derive_ι, ha, map_zero, map_sub, T.Q.derive_norm,
        AddMonoidHom.mem_ker.mp b.2, sub_zero]
    refine ⟨QuotientAddGroup.mk ⟨a, haker⟩, ?_⟩
    rw [inducedι_mk, tateQuot_mk_eq_mk]
    show T.ι a - b.1 ∈ T.Q.norm.range
    rw [ha]
    refine ⟨-b', ?_⟩
    rw [map_neg]
    abel

theorem exact_at_quot : T.inducedπ.range = T.connecting.ker := by
  refine le_antisymm ?_ ?_
  · rintro x ⟨y, rfl⟩
    refine QuotientAddGroup.induction_on y fun b => ?_
    rw [AddMonoidHom.mem_ker, inducedπ_mk]
    have hrel : T.ConnectingRel (T.πKer b).1 0 :=
      ⟨b.1, rfl, by rw [map_zero, AddMonoidHom.mem_ker.mp b.2]⟩
    rw [T.connecting_mk_eq_of_rel T.P.norm.ker.zero_mem hrel]
    exact (tateQuot_mk_eq_zero _).mpr (zero_mem _)
  · intro x hx
    revert hx
    refine QuotientAddGroup.induction_on x fun c => ?_
    intro hc
    rw [AddMonoidHom.mem_ker, connecting_mk, tateQuot_mk_eq_zero] at hc
    obtain ⟨x', hx'⟩ := hc
    replace hx' : T.P.derive x' = T.connectingAux c := hx'
    obtain ⟨b, hb, hab⟩ := T.connectingAux_rel c
    have hbker : b - T.ι x' ∈ T.Q.derive.ker := by
      rw [AddMonoidHom.mem_ker, map_sub, ← hab, T.derive_ι, hx', sub_self]
    refine ⟨QuotientAddGroup.mk ⟨b - T.ι x', hbker⟩, ?_⟩
    rw [inducedπ_mk, tateQuot_mk_eq_mk]
    show T.π (b - T.ι x') - c.1 ∈ T.R.norm.range
    rw [map_sub, T.π_ι, sub_zero, hb, sub_self]
    exact zero_mem _

theorem exact_at_sub : T.connecting.range = T.swap.inducedι.ker := by
  refine le_antisymm ?_ ?_
  · rintro x ⟨y, rfl⟩
    refine QuotientAddGroup.induction_on y fun c => ?_
    obtain ⟨b, hb, hab⟩ := T.connectingAux_rel c
    show T.swap.inducedι (T.connecting (QuotientAddGroup.mk c)) = 0
    rw [connecting_mk]
    show (QuotientAddGroup.mk (T.swap.ιKer ⟨T.connectingAux c, T.connectingAux_mem c⟩) :
      T.swap.Q.derive.ker ⧸ T.swap.Q.norm.range.addSubgroupOf T.swap.Q.derive.ker) = 0
    rw [tateQuot_mk_eq_zero]
    show T.ι (T.connectingAux c) ∈ T.Q.derive.range
    exact ⟨b, hab.symm⟩
  · intro x hx
    revert hx
    refine QuotientAddGroup.induction_on x fun a => ?_
    intro ha
    have ha' : T.ι a.1 ∈ T.Q.derive.range := by
      have h1 : (QuotientAddGroup.mk (T.swap.ιKer a) :
          T.swap.Q.derive.ker ⧸ T.swap.Q.norm.range.addSubgroupOf T.swap.Q.derive.ker) = 0 :=
        ha
      rw [tateQuot_mk_eq_zero] at h1
      exact h1
    obtain ⟨b, hb⟩ := ha'
    have hπb : T.π b ∈ T.R.derive.ker := by
      rw [AddMonoidHom.mem_ker, T.derive_π, hb]
      show T.π (T.ι a.1) = 0
      exact T.π_ι a.1
    refine ⟨QuotientAddGroup.mk ⟨T.π b, hπb⟩, ?_⟩
    exact T.connecting_mk_eq_of_rel a.2 ⟨b, rfl, hb.symm⟩

theorem tateCard_mul :
    T.P.tateCard₀ * T.R.tateCard₀ * T.Q.tateCard₁ =
      T.Q.tateCard₀ * T.P.tateCard₁ * T.R.tateCard₁ :=
  card_mul_eq_of_exactCycle
    T.inducedι T.inducedπ T.connecting T.swap.inducedι T.swap.inducedπ T.swap.connecting
    T.exact_at_middle T.exact_at_quot T.exact_at_sub
    T.swap.exact_at_middle T.swap.exact_at_quot T.swap.exact_at_sub

theorem tateCard_mul_of_finite_quot [Finite C] :
    T.P.tateCard₀ * T.Q.tateCard₁ = T.Q.tateCard₀ * T.P.tateCard₁ := by
  have key := T.tateCard_mul
  rw [T.R.tateCard₀_eq_tateCard₁_of_finite] at key
  have hR : T.R.tateCard₁ ≠ 0 := T.R.tateCard₁_ne_zero_of_finite
  refine Nat.eq_of_mul_eq_mul_right (Nat.pos_of_ne_zero hR) ?_
  calc T.P.tateCard₀ * T.Q.tateCard₁ * T.R.tateCard₁
      = T.P.tateCard₀ * T.R.tateCard₁ * T.Q.tateCard₁ := by ring
    _ = T.Q.tateCard₀ * T.P.tateCard₁ * T.R.tateCard₁ := key

end HerbrandTriple
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple"

section Gates

open HerbrandPair in

private noncomputable def prodTriple {A C : Type*} [AddCommGroup A] [AddCommGroup C]
    (P : HerbrandPair A) (R : HerbrandPair C) : HerbrandTriple A (A × C) C where
  P := P
  Q := P.prod R
  R := R
  ι := AddMonoidHom.inl A C
  π := AddMonoidHom.snd A C
  ι_injective a b h := by simpa using congrArg Prod.fst h
  π_surjective c := ⟨(0, c), rfl⟩
  exact := by
    ext x
    simp only [AddMonoidHom.mem_range, AddMonoidHom.mem_ker, AddMonoidHom.inl_apply,
      AddMonoidHom.coe_snd, Prod.ext_iff]
    constructor
    · rintro ⟨a, _, hc⟩
      exact hc.symm
    · intro h
      exact ⟨x.1, rfl, h.symm⟩
  derive_ι a := by
    show (P.derive a, R.derive 0) = (P.derive a, 0)
    rw [map_zero]
  norm_ι a := by
    show (P.norm a, R.norm 0) = (P.norm a, 0)
    rw [map_zero]
  derive_π _ := rfl
  norm_π _ := rfl

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple"

end Fold_HerbrandQuotientMultiplicative
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple"

section Fold_LocalUnitsCohomology

open Finset

namespace M4aLocalCFT
namespace LocalUnitsCohomology

noncomputable def intCyclicPair (n : ℕ) : HerbrandPair ℤ :=
  HerbrandPair.ofAddAut (1 : AddAut ℤ) n (one_pow n)

@[scoped simp] theorem intCyclicPair_derive_apply (n : ℕ) (a : ℤ) :
    (intCyclicPair n).derive a = 0 := by
  show (HerbrandPair.ofAddAut (1 : AddAut ℤ) n (one_pow n)).derive a = 0
  rw [HerbrandPair.ofAddAut_derive_apply]
  simp

private theorem intCyclicPair_norm_apply (n : ℕ) (a : ℤ) :
    (intCyclicPair n).norm a = (n : ℤ) * a := by
  show (HerbrandPair.ofAddAut (1 : AddAut ℤ) n (one_pow n)).norm a = (n : ℤ) * a
  rw [HerbrandPair.ofAddAut_norm_apply]
  simp [Finset.card_range]

private noncomputable def reduceModN (n : ℕ) :
    (intCyclicPair n).derive.ker →+ ZMod n :=
  (Int.castAddHom (ZMod n)).comp (intCyclicPair n).derive.ker.subtype

private theorem reduceModN_surjective (n : ℕ) : Function.Surjective (reduceModN n) := by
  intro z
  obtain ⟨a, ha⟩ := ZMod.intCast_surjective z
  refine ⟨⟨a, ?_⟩, ha⟩
  rw [AddMonoidHom.mem_ker, intCyclicPair_derive_apply]

private theorem reduceModN_ker (n : ℕ) (_hn : n ≠ 0) :
    (reduceModN n).ker
      = (intCyclicPair n).norm.range.addSubgroupOf (intCyclicPair n).derive.ker := by
  haveI : NeZero n := ⟨_hn⟩
  ext ⟨x, hx⟩
  simp only [AddMonoidHom.mem_ker, reduceModN, AddMonoidHom.coe_comp,
    Function.comp_apply, AddSubgroup.coe_subtype, Int.coe_castAddHom,
    AddSubgroup.mem_addSubgroupOf]
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd]
  constructor
  · rintro ⟨a, ha⟩
    exact ⟨a, by rw [intCyclicPair_norm_apply]; exact ha.symm⟩
  · rintro ⟨a, ha⟩
    rw [intCyclicPair_norm_apply] at ha
    exact ⟨a, ha.symm⟩

section Gates

open HerbrandPair HerbrandTriple

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple"

end LocalUnitsCohomology
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology"
end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology"

end Fold_LocalUnitsCohomology
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology"

section Fold_InducedModuleCohTrivial

open Finset

namespace M4aLocalCFT

open HerbrandPair LocalUnitsCohomology

namespace InducedModule

variable (n : ℕ) (M : Type*) [AddCommGroup M]

def shiftAut : AddAut (ZMod n → M) where
  toFun f := fun i => f (i + 1)
  invFun f := fun i => f (i - 1)
  left_inv f := funext fun i => congrArg f (by ring)
  right_inv f := funext fun i => congrArg f (by ring)
  map_add' _ _ := rfl

@[scoped simp] theorem shiftAut_apply (f : ZMod n → M) (i : ZMod n) :
    shiftAut n M f i = f (i + 1) := rfl

private theorem _root_.M4aLocalCFT.InducedModule.cast_succ (m : ℕ) : (((m + 1 : ℕ)) : ZMod n) = ((m : ℕ) : ZMod n) + 1 := by
  rw [Nat.cast_add, Nat.cast_one]

p2m_export "M4aLocalCFT.InducedModule" "cast_succ"
private theorem shiftAut_pow_apply (k : ℕ) (f : ZMod n → M) (i : ZMod n) :
    ((shiftAut n M) ^ k) f i = f (i + (k : ZMod n)) := by
  induction k generalizing f with
  | zero => simp
  | succ j ih =>
      rw [pow_succ, AddAut.mul_apply', ih, shiftAut_apply, cast_succ n j, ← add_assoc]

private theorem shiftAut_pow_n : (shiftAut n M) ^ n = 1 := by
  refine AddEquiv.ext fun f => funext fun i => ?_
  rw [shiftAut_pow_apply, AddAut.one_apply', ZMod.natCast_self, add_zero]

private noncomputable def inducedPair : HerbrandPair (ZMod n → M) :=
  HerbrandPair.ofAddAut (shiftAut n M) n (shiftAut_pow_n n M)

private theorem inducedPair_derive_apply (f : ZMod n → M) (i : ZMod n) :
    (inducedPair n M).derive f i = f (i + 1) - f i := by
  show (HerbrandPair.ofAddAut (shiftAut n M) n (shiftAut_pow_n n M)).derive f i = _
  rw [HerbrandPair.ofAddAut_derive_apply]
  rfl

private theorem inducedPair_norm_apply (f : ZMod n → M) (i : ZMod n) :
    (inducedPair n M).norm f i = ∑ k ∈ Finset.range n, f (i + (k : ZMod n)) := by
  show (HerbrandPair.ofAddAut (shiftAut n M) n (shiftAut_pow_n n M)).norm f i = _
  rw [HerbrandPair.ofAddAut_norm_apply, Finset.sum_apply]
  exact Finset.sum_congr rfl fun k _ => shiftAut_pow_apply n M k f i

omit [AddCommGroup M] in

private theorem apply_natCast_eq_apply_zero (f : ZMod n → M)
    (hf : ∀ j : ZMod n, f (j + 1) = f j) (m : ℕ) : f ((m : ℕ) : ZMod n) = f 0 := by
  induction m with
  | zero => exact congrArg f Nat.cast_zero
  | succ k ih =>
      rw [cast_succ n k, hf]
      exact ih

variable [NeZero n]

private theorem eq_const_of_derive_eq_zero {f : ZMod n → M}
    (hf : (inducedPair n M).derive f = 0) (i : ZMod n) : f i = f 0 := by
  have step : ∀ j : ZMod n, f (j + 1) = f j := by
    intro j
    have h := congrFun hf j
    rw [inducedPair_derive_apply, Pi.zero_apply] at h
    exact eq_of_sub_eq_zero h
  obtain ⟨m, -, rfl⟩ : ∃ m, m < n ∧ ((m : ℕ) : ZMod n) = i :=
    ⟨i.val, ZMod.val_lt i, ZMod.natCast_rightInverse i⟩
  exact apply_natCast_eq_apply_zero n M f step m

private def delta (c : M) : ZMod n → M := fun j => if j = 0 then c else 0

private theorem sum_delta (c : M) :
    ∑ k ∈ Finset.range n, delta n M c ((k : ℕ) : ZMod n) = c := by
  have key : (∑ k ∈ Finset.range n, delta n M c ((k : ℕ) : ZMod n))
      = delta n M c (((0 : ℕ)) : ZMod n) := by
    refine Finset.sum_eq_single 0 (fun k hk hk0 => ?_) (fun h => ?_)
    · refine if_neg fun hcast => hk0 ?_
      have hv := ZMod.val_cast_of_lt (Finset.mem_range.mp hk)
      rw [hcast, ZMod.val_zero] at hv
      exact hv.symm
    · exact absurd (Finset.mem_range.mpr (Nat.pos_of_ne_zero (NeZero.ne n))) h
  rw [key]
  show (if (((0 : ℕ)) : ZMod n) = 0 then c else 0) = c
  rw [if_pos Nat.cast_zero]

private theorem norm_delta (c : M) (i : ZMod n) :
    (inducedPair n M).norm (delta n M c) i = c := by
  have hconst : (inducedPair n M).norm (delta n M c) i
      = (inducedPair n M).norm (delta n M c) 0 :=
    eq_const_of_derive_eq_zero n M ((inducedPair n M).derive_norm (delta n M c)) i
  rw [hconst, inducedPair_norm_apply]
  simp only [zero_add]
  exact sum_delta n M c

private theorem derive_partialSum (g : ZMod n → M)
    (hg : ∑ k ∈ Finset.range n, g ((k : ℕ) : ZMod n) = 0) (i : ZMod n) :
    (∑ k ∈ Finset.range ((i + 1).val), g ((k : ℕ) : ZMod n))
      - ∑ k ∈ Finset.range i.val, g ((k : ℕ) : ZMod n) = g i := by
  obtain ⟨m, hm, rfl⟩ : ∃ m, m < n ∧ ((m : ℕ) : ZMod n) = i :=
    ⟨i.val, ZMod.val_lt i, ZMod.natCast_rightInverse i⟩
  rw [ZMod.val_cast_of_lt hm, ← cast_succ n m]
  rcases Nat.lt_or_ge (m + 1) n with hlt | hge
  ·
    rw [ZMod.val_cast_of_lt hlt, Finset.sum_range_succ]
    abel
  ·

    have hmn : m + 1 = n := by omega
    have h1 : (((m + 1 : ℕ)) : ZMod n) = 0 := by rw [hmn, ZMod.natCast_self]
    have hsplit : (∑ k ∈ Finset.range m, g ((k : ℕ) : ZMod n)) + g ((m : ℕ) : ZMod n)
        = ∑ k ∈ Finset.range n, g ((k : ℕ) : ZMod n) := by
      rw [← Finset.sum_range_succ (fun k => g ((k : ℕ) : ZMod n)) m, hmn]
    rw [h1, ZMod.val_zero, Finset.sum_range_zero]
    rw [← hsplit] at hg
    rw [← hg]
    abel

end InducedModule
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule"

end Fold_InducedModuleCohTrivial
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule"

section Fold_SemilocalHerbrand

open Finset

namespace M4aLocalCFT

open HerbrandPair LocalUnitsCohomology

namespace SemilocalHerbrand

variable (d m : ℕ) {M : Type*} [AddCommGroup M] (τ : AddAut M)

def twistedShiftAut : AddAut (ZMod d → M) where
  toFun f := fun i => if i + 1 = 0 then τ (f (i + 1)) else f (i + 1)
  invFun f := fun i => if i = 0 then τ.symm (f (i - 1)) else f (i - 1)
  left_inv f := by
    funext i
    have h1 : i - 1 + 1 = i := by ring
    simp only [h1]
    split_ifs with h
    · exact τ.symm_apply_apply _
    · rfl
  right_inv f := by
    funext i
    have h1 : i + 1 - 1 = i := by ring
    simp only [h1]
    split_ifs with h
    · exact τ.apply_symm_apply _
    · rfl
  map_add' f g := by
    funext i
    by_cases h : (i : ZMod d) + 1 = 0
    · simp only [Pi.add_apply, if_pos h, map_add]
    · simp only [Pi.add_apply, if_neg h]

@[scoped simp] theorem twistedShiftAut_apply (f : ZMod d → M) (i : ZMod d) :
    twistedShiftAut d τ f i = if i + 1 = 0 then τ (f (i + 1)) else f (i + 1) := rfl

private theorem _root_.M4aLocalCFT.SemilocalHerbrand.cast_succ (a : ℕ) :
    (((a + 1 : ℕ)) : ZMod d) = ((a : ℕ) : ZMod d) + 1 := by
  rw [Nat.cast_add, Nat.cast_one]

p2m_export "M4aLocalCFT.SemilocalHerbrand" "cast_succ"
variable [NeZero d]

private theorem d_pos : 0 < d := Nat.pos_of_ne_zero (NeZero.ne d)

omit [NeZero d] in

private theorem natCast_eq_zero_iff (j : ℕ) (hj0 : 0 < j) (hj : j < 2 * d) :
    ((j : ℕ) : ZMod d) = 0 ↔ j = d := by
  constructor
  · intro h
    rcases lt_trichotomy j d with hlt | heq | hgt
    · exfalso
      have hv := ZMod.val_cast_of_lt hlt
      rw [h, ZMod.val_zero] at hv
      omega
    · exact heq
    · exfalso
      have hcast : ((j - d : ℕ) : ZMod d) = 0 := by
        have hj' : ((j : ℕ) : ZMod d) = ((j - d : ℕ) : ZMod d) := by
          conv_lhs => rw [show j = (j - d) + d by omega]
          rw [Nat.cast_add, ZMod.natCast_self, add_zero]
        rw [← hj']
        exact h
      have hv := ZMod.val_cast_of_lt (show j - d < d by omega)
      rw [hcast, ZMod.val_zero] at hv
      omega
  · intro h
    rw [h]
    exact ZMod.natCast_self d

omit [NeZero d] in

private theorem twistedShiftAut_pow_apply_le (a : ℕ) (ha : a < d) :
    ∀ (k : ℕ), k ≤ d → ∀ (f : ZMod d → M),
      ((twistedShiftAut d τ) ^ k) f ((a : ℕ) : ZMod d)
        = if a + k < d then f (((a + k : ℕ)) : ZMod d)
          else τ (f (((a + k : ℕ)) : ZMod d)) := by
  intro k
  induction k with
  | zero =>
      intro _ f
      rw [pow_zero, AddAut.one_apply', if_pos (by omega), Nat.add_zero]
  | succ k ih =>
      intro hk f
      rw [pow_succ, AddAut.mul_apply', ih (by omega) (twistedShiftAut d τ f)]
      have hiff : (((a + k + 1 : ℕ)) : ZMod d) = 0 ↔ a + k + 1 = d :=
        natCast_eq_zero_iff d (a + k + 1) (by omega) (by omega)
      simp only [twistedShiftAut_apply, ← cast_succ, hiff]
      split_ifs <;> first | rfl | (exfalso; omega)

private theorem twistedShiftAut_pow_d_apply (f : ZMod d → M) (i : ZMod d) :
    ((twistedShiftAut d τ) ^ d) f i = τ (f i) := by
  obtain ⟨a, ha, rfl⟩ : ∃ a, a < d ∧ ((a : ℕ) : ZMod d) = i :=
    ⟨i.val, ZMod.val_lt i, ZMod.natCast_rightInverse i⟩
  rw [twistedShiftAut_pow_apply_le d τ a ha d le_rfl f, if_neg (by omega),
    show (((a + d : ℕ)) : ZMod d) = ((a : ℕ) : ZMod d) by
      rw [Nat.cast_add, ZMod.natCast_self, add_zero]]

private theorem twistedShiftAut_pow_apply_zero (r : ℕ) (hr : r < d) (f : ZMod d → M) :
    ((twistedShiftAut d τ) ^ r) f 0 = f ((r : ℕ) : ZMod d) := by
  have h0 : (((0 : ℕ)) : ZMod d) = (0 : ZMod d) := Nat.cast_zero
  rw [← h0, twistedShiftAut_pow_apply_le d τ 0 (d_pos d) r (by omega) f,
    if_pos (by omega), Nat.zero_add]

private theorem twistedShiftAut_pow_d_mul_apply (q : ℕ) (f : ZMod d → M) (i : ZMod d) :
    ((twistedShiftAut d τ) ^ (d * q)) f i = (τ ^ q) (f i) := by
  induction q generalizing f with
  | zero =>
      rw [Nat.mul_zero, pow_zero, pow_zero, AddAut.one_apply', AddAut.one_apply']
  | succ q ih =>
      rw [Nat.mul_succ, pow_add, AddAut.mul_apply', ih, twistedShiftAut_pow_d_apply,
        pow_succ, AddAut.mul_apply']

private theorem twistedShiftAut_pow_card (hτ : τ ^ m = 1) :
    (twistedShiftAut d τ) ^ (d * m) = 1 := by
  refine AddEquiv.ext fun f => funext fun i => ?_
  rw [twistedShiftAut_pow_d_mul_apply, hτ, AddAut.one_apply', AddAut.one_apply']

private noncomputable def coinducedPair (hτ : τ ^ m = 1) : HerbrandPair (ZMod d → M) :=
  HerbrandPair.ofAddAut (twistedShiftAut d τ) (d * m) (twistedShiftAut_pow_card d m τ hτ)

private theorem coinducedPair_derive_apply (hτ : τ ^ m = 1) (f : ZMod d → M) :
    (coinducedPair d m τ hτ).derive f = twistedShiftAut d τ f - f :=
  HerbrandPair.ofAddAut_derive_apply _ _ _ f

private theorem apply_eq_apply_zero_of_derive_eq_zero (hτ : τ ^ m = 1) {f : ZMod d → M}
    (hf : (coinducedPair d m τ hτ).derive f = 0) (i : ZMod d) : f i = f 0 := by
  have hstep : ∀ j : ZMod d, j + 1 ≠ 0 → f (j + 1) = f j := by
    intro j hj
    have h := congrFun hf j
    rw [coinducedPair_derive_apply, Pi.sub_apply, Pi.zero_apply, sub_eq_zero,
      twistedShiftAut_apply, if_neg hj] at h
    exact h
  have key : ∀ a : ℕ, a < d → f ((a : ℕ) : ZMod d) = f 0 := by
    intro a
    induction a with
    | zero => intro _; rw [Nat.cast_zero]
    | succ a ih =>
        intro ha
        have hne : ((a : ℕ) : ZMod d) + 1 ≠ 0 := by
          rw [← cast_succ]
          intro h0
          have := (natCast_eq_zero_iff d (a + 1) (by omega) (by omega)).mp h0
          omega
        rw [cast_succ, hstep _ hne]
        exact ih (by omega)
  obtain ⟨a, ha, rfl⟩ : ∃ a, a < d ∧ ((a : ℕ) : ZMod d) = i :=
    ⟨i.val, ZMod.val_lt i, ZMod.natCast_rightInverse i⟩
  exact key a ha

private theorem apply_zero_fixed_of_derive_eq_zero (hτ : τ ^ m = 1) {f : ZMod d → M}
    (hf : (coinducedPair d m τ hτ).derive f = 0) : τ (f 0) = f 0 := by
  have h := congrFun hf (-1)
  rw [coinducedPair_derive_apply, Pi.sub_apply, Pi.zero_apply, sub_eq_zero,
    twistedShiftAut_apply, if_pos (by ring : (-1 : ZMod d) + 1 = 0),
    (by ring : (-1 : ZMod d) + 1 = 0)] at h
  rw [h]
  exact apply_eq_apply_zero_of_derive_eq_zero d m τ hτ hf (-1)

private theorem derive_const_eq_zero (hτ : τ ^ m = 1) {c : M} (hc : τ c = c) :
    (coinducedPair d m τ hτ).derive (fun _ => c) = 0 := by
  rw [coinducedPair_derive_apply]
  funext i
  rw [Pi.sub_apply, Pi.zero_apply, twistedShiftAut_apply]
  split_ifs <;> simp [hc]

omit [NeZero d] in

def coinducedTrace : (ZMod d → M) →+ M where
  toFun f := ∑ r ∈ range d, f ((r : ℕ) : ZMod d)
  map_zero' := by simp
  map_add' f g := by
    simp only [Pi.add_apply]
    exact Finset.sum_add_distrib

omit [NeZero d] in
@[scoped simp] theorem coinducedTrace_apply (f : ZMod d → M) :
    coinducedTrace d f = ∑ r ∈ range d, f ((r : ℕ) : ZMod d) := rfl

private def delta (c : M) : ZMod d → M := fun j => if j = 0 then c else 0

private theorem coinducedTrace_delta (c : M) : coinducedTrace d (delta d c) = c := by
  rw [coinducedTrace_apply]
  have key : (∑ r ∈ Finset.range d, delta d c ((r : ℕ) : ZMod d))
      = delta d c (((0 : ℕ)) : ZMod d) := by
    refine Finset.sum_eq_single 0 (fun r hr hr0 => ?_) (fun h => ?_)
    · refine if_neg fun hcast => hr0 ?_
      have hv := ZMod.val_cast_of_lt (Finset.mem_range.mp hr)
      rw [hcast, ZMod.val_zero] at hv
      exact hv.symm
    · exact absurd (Finset.mem_range.mpr (d_pos d)) h
  rw [key]
  show (if (((0 : ℕ)) : ZMod d) = 0 then c else 0) = c
  rw [if_pos Nat.cast_zero]

private theorem sum_pow_apply_zero (q : ℕ) (f : ZMod d → M) :
    ∑ j ∈ range (d * q), ((twistedShiftAut d τ) ^ j) f 0
      = ∑ p ∈ range q, (τ ^ p) (coinducedTrace d f) := by
  induction q with
  | zero => simp
  | succ q ih =>
      rw [Nat.mul_succ, Finset.sum_range_add, ih, Finset.sum_range_succ]
      congr 1
      rw [coinducedTrace_apply, map_sum]
      refine Finset.sum_congr rfl fun r hr => ?_
      rw [pow_add, AddAut.mul_apply', twistedShiftAut_pow_d_mul_apply,
        twistedShiftAut_pow_apply_zero d τ r (Finset.mem_range.mp hr)]

private theorem coinducedPair_norm_apply_zero (hτ : τ ^ m = 1) (f : ZMod d → M) :
    (coinducedPair d m τ hτ).norm f 0
      = (HerbrandPair.ofAddAut τ m hτ).norm (coinducedTrace d f) := by
  rw [show (coinducedPair d m τ hτ).norm f
      = ∑ j ∈ range (d * m), ((twistedShiftAut d τ) ^ j) f from
    HerbrandPair.ofAddAut_norm_apply _ _ _ f]
  rw [HerbrandPair.ofAddAut_norm_apply, Finset.sum_apply]
  exact sum_pow_apply_zero d τ m f

private theorem coinducedPair_norm_apply (hτ : τ ^ m = 1) (f : ZMod d → M) (i : ZMod d) :
    (coinducedPair d m τ hτ).norm f i
      = (HerbrandPair.ofAddAut τ m hτ).norm (coinducedTrace d f) := by
  rw [← coinducedPair_norm_apply_zero d m τ hτ f]
  exact apply_eq_apply_zero_of_derive_eq_zero d m τ hτ
    ((coinducedPair d m τ hτ).derive_norm f) i

section DegreeZero

variable (hτ : τ ^ m = 1)

private theorem evalZero_mem (f : (coinducedPair d m τ hτ).derive.ker) :
    (f : ZMod d → M) 0 ∈ (HerbrandPair.ofAddAut τ m hτ).derive.ker := by
  rw [AddMonoidHom.mem_ker, HerbrandPair.ofAddAut_derive_apply, sub_eq_zero]
  exact apply_zero_fixed_of_derive_eq_zero d m τ hτ (AddMonoidHom.mem_ker.mp f.2)

private noncomputable def tateZeroCompare :
    (coinducedPair d m τ hτ).derive.ker →+
      ((HerbrandPair.ofAddAut τ m hτ).derive.ker ⧸
        (HerbrandPair.ofAddAut τ m hτ).norm.range.addSubgroupOf
          (HerbrandPair.ofAddAut τ m hτ).derive.ker) where
  toFun f := QuotientAddGroup.mk ⟨(f : ZMod d → M) 0, evalZero_mem d m τ hτ f⟩
  map_zero' := rfl
  map_add' _ _ := rfl

private theorem tateZeroCompare_surjective :
    Function.Surjective (tateZeroCompare d m τ hτ) := by
  intro y
  refine QuotientAddGroup.induction_on y fun c => ?_
  have hc : τ (c : M) = (c : M) := by
    have h := AddMonoidHom.mem_ker.mp c.2
    rw [HerbrandPair.ofAddAut_derive_apply, sub_eq_zero] at h
    exact h
  exact ⟨⟨fun _ => (c : M), AddMonoidHom.mem_ker.mpr
    (derive_const_eq_zero d m τ hτ hc)⟩,
    congrArg QuotientAddGroup.mk (Subtype.ext rfl)⟩

private theorem tateZeroCompare_ker :
    (tateZeroCompare d m τ hτ).ker
      = (coinducedPair d m τ hτ).norm.range.addSubgroupOf
          (coinducedPair d m τ hτ).derive.ker := by
  ext f
  simp only [AddMonoidHom.mem_ker, AddSubgroup.mem_addSubgroupOf, tateZeroCompare,
    AddMonoidHom.coe_mk, ZeroHom.coe_mk]
  rw [QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_addSubgroupOf]
  constructor
  · rintro ⟨x, hx⟩
    refine ⟨delta d x, ?_⟩
    funext i
    rw [coinducedPair_norm_apply d m τ hτ _ i, coinducedTrace_delta, hx]
    exact (apply_eq_apply_zero_of_derive_eq_zero d m τ hτ
      (AddMonoidHom.mem_ker.mp f.2) i).symm
  · rintro ⟨g, hg⟩
    exact ⟨coinducedTrace d g, by
      rw [← coinducedPair_norm_apply_zero d m τ hτ g, hg]⟩

end DegreeZero
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule"

private theorem coinducedTrace_twistedShiftAut (g : ZMod d → M) :
    coinducedTrace d (twistedShiftAut d τ g)
      = coinducedTrace d g + (τ (g 0) - g 0) := by
  obtain ⟨e, rfl⟩ : ∃ e, d = e + 1 := ⟨d - 1, by have := d_pos d; omega⟩
  simp only [coinducedTrace_apply]
  rw [Finset.sum_range_succ, Finset.sum_range_succ']
  have hwrap : (((e : ℕ)) : ZMod (e + 1)) + 1 = 0 := by
    rw [← cast_succ, ZMod.natCast_self]
  have hterm : ∀ r ∈ range e,
      twistedShiftAut (e + 1) τ g ((r : ℕ) : ZMod (e + 1))
        = g (((r + 1 : ℕ)) : ZMod (e + 1)) := by
    intro r hr
    rw [twistedShiftAut_apply, ← cast_succ, if_neg]
    intro h0
    have := (natCast_eq_zero_iff (e + 1) (r + 1) (by omega)
      (by have := Finset.mem_range.mp hr; omega)).mp h0
    have := Finset.mem_range.mp hr
    omega
  rw [Finset.sum_congr rfl hterm, twistedShiftAut_apply, if_pos hwrap, hwrap,
    Nat.cast_zero]
  abel

private theorem coinducedPair_derive_partialSum (hτ : τ ^ m = 1) (f : ZMod d → M)
    (x : M) (hx : τ x - x = coinducedTrace d f) :
    (coinducedPair d m τ hτ).derive
      (fun j => x + ∑ k ∈ range j.val, f ((k : ℕ) : ZMod d)) = f := by
  rw [coinducedPair_derive_apply]
  funext i
  obtain ⟨a, ha, rfl⟩ : ∃ a, a < d ∧ ((a : ℕ) : ZMod d) = i :=
    ⟨i.val, ZMod.val_lt i, ZMod.natCast_rightInverse i⟩
  rw [Pi.sub_apply, twistedShiftAut_apply, ← cast_succ]
  by_cases hwrap : a + 1 = d
  ·
    have h0 : (((a + 1 : ℕ)) : ZMod d) = 0 := by rw [hwrap]; exact ZMod.natCast_self d
    rw [if_pos h0, h0]
    show τ (x + ∑ k ∈ range (0 : ZMod d).val, f ((k : ℕ) : ZMod d))
        - (x + ∑ k ∈ range ((a : ℕ) : ZMod d).val, f ((k : ℕ) : ZMod d))
        = f ((a : ℕ) : ZMod d)
    rw [ZMod.val_zero, Finset.sum_range_zero, add_zero, ZMod.val_cast_of_lt ha]
    have hsum : (∑ r ∈ range d, f ((r : ℕ) : ZMod d))
        = (∑ k ∈ range a, f ((k : ℕ) : ZMod d)) + f ((a : ℕ) : ZMod d) := by
      rw [show range d = range (a + 1) by rw [hwrap], Finset.sum_range_succ]
    have htx : τ x - x
        = (∑ k ∈ range a, f ((k : ℕ) : ZMod d)) + f ((a : ℕ) : ZMod d) := by
      rw [hx, coinducedTrace_apply, hsum]
    calc τ x - (x + ∑ k ∈ range a, f ((k : ℕ) : ZMod d))
        = (τ x - x) - ∑ k ∈ range a, f ((k : ℕ) : ZMod d) := by abel
      _ = ((∑ k ∈ range a, f ((k : ℕ) : ZMod d)) + f ((a : ℕ) : ZMod d))
            - ∑ k ∈ range a, f ((k : ℕ) : ZMod d) := by rw [htx]
      _ = f ((a : ℕ) : ZMod d) := by abel
  ·
    have hlt : a + 1 < d := by omega
    have hne : (((a + 1 : ℕ)) : ZMod d) ≠ 0 := by
      intro h0
      have := (natCast_eq_zero_iff d (a + 1) (by omega) (by omega)).mp h0
      omega
    rw [if_neg hne]
    show (x + ∑ k ∈ range (((a + 1 : ℕ)) : ZMod d).val, f ((k : ℕ) : ZMod d))
        - (x + ∑ k ∈ range ((a : ℕ) : ZMod d).val, f ((k : ℕ) : ZMod d))
        = f ((a : ℕ) : ZMod d)
    rw [ZMod.val_cast_of_lt hlt, ZMod.val_cast_of_lt ha, Finset.sum_range_succ]
    abel

section DegreeOne

variable (hτ : τ ^ m = 1)

private theorem traceKer_mem (f : (coinducedPair d m τ hτ).norm.ker) :
    coinducedTrace d (f : ZMod d → M) ∈ (HerbrandPair.ofAddAut τ m hτ).norm.ker := by
  rw [AddMonoidHom.mem_ker]
  have h0 := congrFun (AddMonoidHom.mem_ker.mp f.2) 0
  rw [coinducedPair_norm_apply_zero d m τ hτ, Pi.zero_apply] at h0
  exact h0

private noncomputable def tateOneCompare :
    (coinducedPair d m τ hτ).norm.ker →+
      ((HerbrandPair.ofAddAut τ m hτ).norm.ker ⧸
        (HerbrandPair.ofAddAut τ m hτ).derive.range.addSubgroupOf
          (HerbrandPair.ofAddAut τ m hτ).norm.ker) where
  toFun f := QuotientAddGroup.mk ⟨coinducedTrace d (f : ZMod d → M),
    traceKer_mem d m τ hτ f⟩
  map_zero' := by
    refine congrArg QuotientAddGroup.mk (Subtype.ext ?_)
    exact map_zero (coinducedTrace d)
  map_add' f g := by
    refine congrArg QuotientAddGroup.mk (Subtype.ext ?_)
    exact map_add (coinducedTrace d) _ _

private theorem tateOneCompare_surjective :
    Function.Surjective (tateOneCompare d m τ hτ) := by
  intro y
  refine QuotientAddGroup.induction_on y fun c => ?_
  have hc : (HerbrandPair.ofAddAut τ m hτ).norm (c : M) = 0 := AddMonoidHom.mem_ker.mp c.2
  refine ⟨⟨delta d (c : M), AddMonoidHom.mem_ker.mpr ?_⟩, ?_⟩
  · funext i
    rw [coinducedPair_norm_apply d m τ hτ _ i, coinducedTrace_delta, hc, Pi.zero_apply]
  · exact congrArg QuotientAddGroup.mk (Subtype.ext (coinducedTrace_delta d (c : M)))

private theorem tateOneCompare_ker :
    (tateOneCompare d m τ hτ).ker
      = (coinducedPair d m τ hτ).derive.range.addSubgroupOf
          (coinducedPair d m τ hτ).norm.ker := by
  ext f
  simp only [AddMonoidHom.mem_ker, AddSubgroup.mem_addSubgroupOf, tateOneCompare,
    AddMonoidHom.coe_mk, ZeroHom.coe_mk]
  rw [QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_addSubgroupOf]
  constructor
  · rintro ⟨x, hx⟩
    rw [HerbrandPair.ofAddAut_derive_apply] at hx
    exact ⟨fun j => x + ∑ k ∈ range j.val, (f : ZMod d → M) ((k : ℕ) : ZMod d),
      coinducedPair_derive_partialSum d m τ hτ (f : ZMod d → M) x hx⟩
  · rintro ⟨g, hg⟩
    refine ⟨g 0, ?_⟩
    rw [HerbrandPair.ofAddAut_derive_apply]
    show τ (g 0) - g 0 = coinducedTrace d (f : ZMod d → M)
    have htr := congrArg (coinducedTrace d) hg
    rw [coinducedPair_derive_apply, map_sub, coinducedTrace_twistedShiftAut] at htr
    rw [← htr]
    abel

end DegreeOne
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule"

section Gates

private theorem negAddAut_apply (a : ℤ) : negAddAut ℤ a = -a := rfl

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule"

end SemilocalHerbrand
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand"

end Fold_SemilocalHerbrand
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand"

section Fold_IdempotentCycleShapiro

set_option autoImplicit false

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace IdempotentCycle
p2m_open "M4aHerbrand"

open M4aLocalCFT M4aLocalCFT.HerbrandPair M4aLocalCFT.SemilocalHerbrand M4aLocalCFT.LocalUnitsCohomology

section Transport

variable {A B : Type*} [AddCommGroup A] [AddCommGroup B]

theorem tateCard₀_congr (P : HerbrandPair A) (Q : HerbrandPair B) (Φ : A ≃+ B)
    (hd : ∀ a, Q.derive (Φ a) = Φ (P.derive a)) (hn : ∀ a, Q.norm (Φ a) = Φ (P.norm a)) :
    P.tateCard₀ = Q.tateCard₀ := by
  unfold HerbrandPair.tateCard₀

  have hker : ∀ a, a ∈ P.derive.ker ↔ Φ a ∈ Q.derive.ker := fun a => by
    rw [AddMonoidHom.mem_ker, AddMonoidHom.mem_ker, hd, Φ.map_eq_zero_iff]
  let Φk : P.derive.ker ≃+ Q.derive.ker :=
    { toFun := fun a => ⟨Φ a.1, (hker a.1).mp a.2⟩
      invFun := fun b => ⟨Φ.symm b.1, (hker _).mpr (by rw [Φ.apply_symm_apply]; exact b.2)⟩
      left_inv := fun a => Subtype.ext (Φ.symm_apply_apply a.1)
      right_inv := fun b => Subtype.ext (Φ.apply_symm_apply b.1)
      map_add' := fun a b => Subtype.ext (map_add Φ a.1 b.1) }
  have hΦk : ∀ a : P.derive.ker, (Φk a).1 = Φ a.1 := fun a => rfl
  have hmap : (P.norm.range.addSubgroupOf P.derive.ker).map Φk.toAddMonoidHom =
      Q.norm.range.addSubgroupOf Q.derive.ker := by
    ext b
    rw [AddSubgroup.mem_map, AddSubgroup.mem_addSubgroupOf, AddMonoidHom.mem_range]
    constructor
    · rintro ⟨a, ha, rfl⟩
      rw [AddSubgroup.mem_addSubgroupOf, AddMonoidHom.mem_range] at ha
      obtain ⟨a', ha'⟩ := ha
      refine ⟨Φ a', ?_⟩
      rw [AddEquiv.coe_toAddMonoidHom, hΦk, hn, ha']
    · rintro ⟨b', hb'⟩
      refine ⟨Φk.symm b, ?_, Φk.apply_symm_apply b⟩
      rw [AddSubgroup.mem_addSubgroupOf, AddMonoidHom.mem_range]
      refine ⟨Φ.symm b', ?_⟩
      apply Φ.injective
      rw [← hn, Φ.apply_symm_apply, hb']
      show b.1 = Φ (Φk.symm b).1
      rw [← hΦk, Φk.apply_symm_apply]
  rw [← hmap]
  exact Nat.card_congr (QuotientAddGroup.congr _ _ Φk rfl).toEquiv

theorem tateCard₁_congr (P : HerbrandPair A) (Q : HerbrandPair B) (Φ : A ≃+ B)
    (hd : ∀ a, Q.derive (Φ a) = Φ (P.derive a)) (hn : ∀ a, Q.norm (Φ a) = Φ (P.norm a)) :
    P.tateCard₁ = Q.tateCard₁ := by

  have := tateCard₀_congr P.swap Q.swap Φ hn hd
  simp only [HerbrandPair.tateCard₁, HerbrandPair.swap] at this ⊢
  exact this

theorem semiconj_pow (α : AddAut A) (β : AddAut B) (Φ : A ≃+ B) (h : ∀ a, Φ (α a) = β (Φ a)) (k : ℕ) (a : A) :
    Φ ((α ^ k) a) = (β ^ k) (Φ a) := by
  induction k generalizing a with
  | zero => rfl
  | succ k ih => rw [pow_succ, pow_succ, AddAut.mul_apply', AddAut.mul_apply', ih, h]

theorem tateCard₀_ofAddAut_congr (α : AddAut A) (β : AddAut B) (Φ : A ≃+ B) (h : ∀ a, Φ (α a) = β (Φ a))
    (n : ℕ) (hα : α ^ n = 1) (hβ : β ^ n = 1) :
    (ofAddAut α n hα).tateCard₀ = (ofAddAut β n hβ).tateCard₀ := by
  refine tateCard₀_congr _ _ Φ (fun a => ?_) (fun a => ?_)
  · rw [ofAddAut_derive_apply, ofAddAut_derive_apply, map_sub, h]
  · rw [ofAddAut_norm_apply, ofAddAut_norm_apply, map_sum]
    exact Finset.sum_congr rfl fun k _ => (semiconj_pow α β Φ h k a).symm

theorem tateCard₁_ofAddAut_congr (α : AddAut A) (β : AddAut B) (Φ : A ≃+ B) (h : ∀ a, Φ (α a) = β (Φ a))
    (n : ℕ) (hα : α ^ n = 1) (hβ : β ^ n = 1) :
    (ofAddAut α n hα).tateCard₁ = (ofAddAut β n hβ).tateCard₁ := by
  refine tateCard₁_congr _ _ Φ (fun a => ?_) (fun a => ?_)
  · rw [ofAddAut_derive_apply, ofAddAut_derive_apply, map_sub, h]
  · rw [ofAddAut_norm_apply, ofAddAut_norm_apply, map_sum]
    exact Finset.sum_congr rfl fun k _ => (semiconj_pow α β Φ h k a).symm

end Transport
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand"

section Cycle

variable {C : Type*} [CommRing C] {d : ℕ} [NeZero d]
variable (σ : C ≃+* C) (e : ZMod d → C) (hσe : ∀ i, σ (e i) = e (i + 1))

omit [NeZero d] in
include hσe in
theorem pow_apply_e (k : ℕ) (i : ZMod d) : (σ ^ k) (e i) = e (i + k) := by
  induction k generalizing i with
  | zero => rw [pow_zero, RingAut.one_apply, Nat.cast_zero, add_zero]
  | succ k ih => rw [pow_succ, RingAut.mul_apply, hσe, ih, Nat.cast_succ, add_assoc, add_comm 1]

omit [NeZero d] in
include hσe in
theorem symm_pow_apply_e (k : ℕ) (i : ZMod d) : (σ ^ k).symm (e i) = e (i - k) := by
  apply (σ ^ k).injective
  rw [RingEquiv.apply_symm_apply, pow_apply_e σ e hσe, sub_add_cancel]

omit [NeZero d] in
include hσe in
theorem pow_d_apply_e (i : ZMod d) : (σ ^ d) (e i) = e i := by
  rw [pow_apply_e σ e hσe, ZMod.natCast_self, add_zero]

end Cycle
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand"

section Corner

variable {C : Type*} [CommRing C] {d : ℕ} [NeZero d]
variable (e : ZMod d → C) (he : CompleteOrthogonalIdempotents e)

private abbrev _root_.M4aHerbrand.IdempotentCycle.Corner : Type _ := (he.idem 0).Corner

p2m_export "M4aHerbrand.IdempotentCycle" "Corner"

def cornerProj : C →+* Corner e he where
  toFun x := ⟨e 0 * x * e 0, x, rfl⟩
  map_one' := Subtype.ext (by show e 0 * 1 * e 0 = e 0; rw [mul_one, (he.idem 0).eq])
  map_mul' x y := Subtype.ext (by
    show e 0 * (x * y) * e 0 = (e 0 * x * e 0) * (e 0 * y * e 0)
    have h := (he.idem 0).eq
    calc e 0 * (x * y) * e 0 = (e 0 * e 0) * x * ((e 0 * e 0) * y) := by rw [h]; ring
      _ = (e 0 * x * e 0) * (e 0 * y * e 0) := by ring)
  map_zero' := Subtype.ext (by show e 0 * 0 * e 0 = 0; rw [mul_zero, zero_mul])
  map_add' x y := Subtype.ext (by show e 0 * (x + y) * e 0 = e 0 * x * e 0 + e 0 * y * e 0; ring)

@[scoped simp] theorem cornerProj_val (x : C) : (cornerProj e he x).1 = e 0 * x * e 0 := rfl

theorem cornerProj_val_self (y : Corner e he) : cornerProj e he y.1 = y := by
  apply Subtype.ext
  obtain ⟨r, hr⟩ := y.2
  show e 0 * y.1 * e 0 = y.1
  rw [← hr]
  have h := (he.idem 0).eq
  calc e 0 * (e 0 * r * e 0) * e 0 = (e 0 * e 0) * r * (e 0 * e 0) := by ring
    _ = e 0 * r * e 0 := by rw [h]

theorem val_eq_e_mul (y : Corner e he) : y.1 = e 0 * y.1 := by
  obtain ⟨r, hr⟩ := y.2
  rw [← hr]
  have h := (he.idem 0).eq
  calc e 0 * r * e 0 = (e 0 * e 0) * r * e 0 := by rw [h]
    _ = e 0 * (e 0 * r * e 0) := by ring

def cornerCongr (ρ : C ≃+* C) (hρ : ρ (e 0) = e 0) : Corner e he ≃+* Corner e he where
  toFun y := ⟨ρ y.1, by obtain ⟨r, hr⟩ := y.2; exact ⟨ρ r, by rw [← hr, map_mul, map_mul, hρ]⟩⟩
  invFun y := ⟨ρ.symm y.1, by
    obtain ⟨r, hr⟩ := y.2
    have hρ' : ρ.symm (e 0) = e 0 := by rw [← hρ, ρ.symm_apply_apply]; exact hρ.symm ▸ rfl
    exact ⟨ρ.symm r, by rw [← hr, map_mul, map_mul, hρ']⟩⟩
  left_inv y := Subtype.ext (ρ.symm_apply_apply y.1)
  right_inv y := Subtype.ext (ρ.apply_symm_apply y.1)
  map_mul' x y := Subtype.ext (map_mul ρ x.1 y.1)
  map_add' x y := Subtype.ext (map_add ρ x.1 y.1)

@[scoped simp] theorem cornerCongr_val (ρ : C ≃+* C) (hρ : ρ (e 0) = e 0) (y : Corner e he) :
    (cornerCongr e he ρ hρ y).1 = ρ y.1 := rfl

end Corner
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand"

section Splitting

variable {C : Type*} [CommRing C] {d : ℕ} [NeZero d]
variable (σ : C ≃+* C) (e : ZMod d → C) (he : CompleteOrthogonalIdempotents e) (hσe : ∀ i, σ (e i) = e (i + 1))

def splittingHom : C →+* (ZMod d → Corner e he) :=
  RingHom.pi fun i => (cornerProj e he).comp ((σ ^ i.val : C ≃+* C) : C →+* C)

@[scoped simp] theorem splittingHom_apply_val (x : C) (i : ZMod d) :
    (splittingHom σ e he x i).1 = e 0 * (σ ^ i.val) x * e 0 := rfl

include hσe in
theorem splittingHom_injective : Function.Injective (splittingHom σ e he) := by
  rw [injective_iff_map_eq_zero]
  intro x hx

  have hj : ∀ j : ZMod d, e j * x = 0 := by
    intro j
    have h := congrArg Subtype.val (congrFun hx (-j))
    rw [splittingHom_apply_val] at h
    change e 0 * (σ ^ (-j).val) x * e 0 = (0 : C) at h
    have h' := congrArg (σ ^ (-j).val).symm h
    rw [map_mul, map_mul, map_zero, symm_pow_apply_e σ e hσe, RingEquiv.symm_apply_apply, zero_sub,
      ZMod.natCast_zmod_val, neg_neg] at h'

    calc e j * x = e j * e j * x := by rw [(he.idem j).eq]
      _ = e j * x * e j := by ring
      _ = 0 := h'
  calc x = (∑ j, e j) * x := by rw [he.complete, one_mul]
    _ = ∑ j, e j * x := Finset.sum_mul _ _ _
    _ = 0 := Finset.sum_eq_zero fun j _ => hj j

include hσe in
theorem splittingHom_surjective : Function.Surjective (splittingHom σ e he) := by
  intro f
  refine ⟨∑ i, (σ ^ i.val).symm (f i).1, funext fun j => ?_⟩
  rw [map_sum, Finset.sum_apply, Finset.sum_eq_single j]
  ·
    show (cornerProj e he) ((σ ^ j.val) ((σ ^ j.val).symm (f j).1)) = f j
    rw [RingEquiv.apply_symm_apply, cornerProj_val_self]
  ·
    intro i _ hij
    apply Subtype.ext
    show e 0 * (σ ^ j.val) ((σ ^ i.val).symm (f i).1) * e 0 = 0
    rw [val_eq_e_mul e he (f i), map_mul, map_mul, symm_pow_apply_e σ e hσe, pow_apply_e σ e hσe, zero_sub,
      ZMod.natCast_zmod_val, ZMod.natCast_zmod_val]
    have hne : (0 : ZMod d) ≠ -i + j := fun h0 => hij (neg_add_eq_zero.mp h0.symm)
    rw [← mul_assoc (e 0), he.ortho hne, zero_mul, zero_mul]
  · intro hj; exact absurd (Finset.mem_univ j) hj

noncomputable def splitting : C ≃+* (ZMod d → Corner e he) :=
  RingEquiv.ofBijective (splittingHom σ e he) ⟨splittingHom_injective σ e he hσe, splittingHom_surjective σ e he hσe⟩

@[scoped simp] theorem splitting_apply (x : C) : splitting σ e he hσe x = splittingHom σ e he x := rfl

end Splitting
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand"

section Equivariance

variable {C : Type*} [CommRing C] {d : ℕ} [NeZero d]
variable (σ : C ≃+* C) (e : ZMod d → C) (he : CompleteOrthogonalIdempotents e) (hσe : ∀ i, σ (e i) = e (i + 1))

def cornerAut : Corner e he ≃+* Corner e he :=
  cornerCongr e he (σ ^ d) (pow_d_apply_e σ e hσe 0)

@[scoped simp] theorem cornerAut_val (y : Corner e he) : (cornerAut σ e he hσe y).1 = (σ ^ d) y.1 := rfl

end Equivariance
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand"

section Units

variable {C : Type*} [CommRing C] {d : ℕ} [NeZero d]
variable (σ : C ≃+* C) (e : ZMod d → C) (he : CompleteOrthogonalIdempotents e) (hσe : ∀ i, σ (e i) = e (i + 1))

def unitsAut : AddAut (Additive Cˣ) := MulEquiv.toAdditive (Units.mapEquiv σ.toMulEquiv)

theorem unitsAut_toMul_val (a : Additive Cˣ) : ((unitsAut σ a).toMul : C) = σ (a.toMul : C) := rfl

theorem unitsAut_pow_toMul_val (k : ℕ) (a : Additive Cˣ) :
    (((unitsAut σ ^ k) a).toMul : C) = (σ ^ k) (a.toMul : C) := by
  induction k generalizing a with
  | zero => rfl
  | succ k ih => rw [pow_succ, AddAut.mul_apply', ih, unitsAut_toMul_val, pow_succ, RingAut.mul_apply]

theorem unitsAut_pow_eq_one {n : ℕ} (hσ : σ ^ n = 1) : unitsAut σ ^ n = 1 := by
  refine AddEquiv.ext fun a => ?_
  apply Additive.toMul.injective
  apply Units.ext
  rw [unitsAut_pow_toMul_val, hσ, AddAut.one_apply', RingAut.one_apply]

noncomputable def unitsPair (n : ℕ) (hσ : σ ^ n = 1) : HerbrandPair (Additive Cˣ) :=
  ofAddAut (unitsAut σ) n (unitsAut_pow_eq_one σ hσ)

end Units
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand"

section Shapiro

variable {C : Type*} [CommRing C] {d : ℕ} [NeZero d]
variable (σ : C ≃+* C) (e : ZMod d → C) (he : CompleteOrthogonalIdempotents e) (hσe : ∀ i, σ (e i) = e (i + 1))

end Shapiro
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand"

section Controls

variable (R : Type*) [CommRing R] (d : ℕ) [NeZero d]

end Controls
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand"

end M4aHerbrand.IdempotentCycle
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand"

end Fold_IdempotentCycleShapiro
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle"

section Fold_AtomCycle

set_option autoImplicit false

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace AtomCycle
p2m_open "M4aHerbrand"

open Function

variable {X : Type*} [Fintype X] [DecidableEq X] {F : X → Type*} [∀ x, Field (F x)]

section Idempotents

omit [Fintype X] [DecidableEq X] in
theorem isIdempotentElem_pi_iff (c : Π x, F x) : IsIdempotentElem c ↔ ∀ x, c x = 0 ∨ c x = 1 := by
  constructor
  · intro h x
    have hx : IsIdempotentElem (c x) := by
      have := congrFun h.eq x
      exact this
    exact IsIdempotentElem.iff_eq_zero_or_one.mp hx
  · intro h
    show c * c = c
    funext x
    rcases h x with h0 | h1
    · simp only [Pi.mul_apply, h0, mul_zero]
    · simp only [Pi.mul_apply, h1, mul_one]

omit [Fintype X] in
theorem single_ne_zero (x : X) : (Pi.single x 1 : Π x, F x) ≠ 0 := fun h => by
  have := congrFun h x
  rw [Pi.single_eq_same, Pi.zero_apply] at this
  exact one_ne_zero this

omit [Fintype X] in
theorem single_injective_index {x y : X} (h : (Pi.single x 1 : Π x, F x) = Pi.single y 1) : x = y := by
  by_contra hne
  have := congrFun h x
  rw [Pi.single_eq_same, Pi.single_eq_of_ne hne] at this
  exact one_ne_zero this

omit [Fintype X] in

theorem eq_zero_or_eq_single_of_mul_single {f : Π x, F x} (hf : IsIdempotentElem f) (x : X)
    (hle : f * Pi.single x 1 = f) : f = 0 ∨ f = Pi.single x 1 := by
  have hoff : ∀ y, y ≠ x → f y = 0 := fun y hy => by
    have := congrFun hle y
    rw [Pi.mul_apply, Pi.single_eq_of_ne hy, mul_zero] at this
    exact this.symm
  rcases (isIdempotentElem_pi_iff f).mp hf x with h0 | h1
  · left; funext y
    by_cases hy : y = x
    · subst hy; exact h0
    · exact hoff y hy
  · right; funext y
    by_cases hy : y = x
    · subst hy; rw [h1, Pi.single_eq_same]
    · rw [hoff y hy, Pi.single_eq_of_ne hy]

end Idempotents
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle"

section Atoms

variable (ρ : (Π x, F x) ≃+* (Π x, F x))

omit [Fintype X] in
theorem exists_apply_single_ne_zero (x : X) : ∃ y, ρ (Pi.single x 1) y ≠ 0 :=
  Function.ne_iff.mp ((map_ne_zero_iff _ ρ.injective).mpr (single_ne_zero x))

noncomputable def atomPerm (x : X) : X := Classical.choose (exists_apply_single_ne_zero ρ x)

omit [Fintype X] in
theorem apply_single_atomPerm_ne_zero (x : X) : ρ (Pi.single x 1) (atomPerm ρ x) ≠ 0 :=
  Classical.choose_spec (exists_apply_single_ne_zero ρ x)

omit [Fintype X] in

theorem map_single (x : X) : ρ (Pi.single x 1) = Pi.single (atomPerm ρ x) 1 := by
  have hsx : IsIdempotentElem (Pi.single x 1 : Π x, F x) :=
    (isIdempotentElem_pi_iff _).mpr fun z => by
      by_cases hz : z = x
      · subst hz; right; exact Pi.single_eq_same _ _
      · left; exact Pi.single_eq_of_ne hz _
  have hid : IsIdempotentElem (ρ (Pi.single x 1)) := hsx.map ρ

  have h1 : ρ (Pi.single x 1) (atomPerm ρ x) = 1 :=
    ((isIdempotentElem_pi_iff _).mp hid (atomPerm ρ x)).resolve_left (apply_single_atomPerm_ne_zero ρ x)

  have hle : (Pi.single (atomPerm ρ x) 1 : Π x, F x) * ρ (Pi.single x 1) = Pi.single (atomPerm ρ x) 1 := by
    funext z
    by_cases hz : z = atomPerm ρ x
    · subst hz; rw [Pi.mul_apply, Pi.single_eq_same, one_mul, h1]
    · rw [Pi.mul_apply, Pi.single_eq_of_ne hz, zero_mul]

  have hsy : IsIdempotentElem (Pi.single (atomPerm ρ x) 1 : Π x, F x) :=
    (isIdempotentElem_pi_iff _).mpr fun z => by
      by_cases hz : z = atomPerm ρ x
      · subst hz; right; exact Pi.single_eq_same _ _
      · left; exact Pi.single_eq_of_ne hz _
  have hf : IsIdempotentElem (ρ.symm (Pi.single (atomPerm ρ x) 1)) := hsy.map ρ.symm
  have hfle : ρ.symm (Pi.single (atomPerm ρ x) 1) * Pi.single x 1 = ρ.symm (Pi.single (atomPerm ρ x) 1) := by
    apply ρ.injective
    rw [map_mul, RingEquiv.apply_symm_apply]
    exact hle
  rcases eq_zero_or_eq_single_of_mul_single hf x hfle with h0 | h
  · exact absurd ((map_eq_zero_iff _ ρ.symm.injective).mp h0) (single_ne_zero _)
  · rw [← h, RingEquiv.apply_symm_apply]

omit [Fintype X] in
theorem atomPerm_injective : Function.Injective (atomPerm ρ) := fun x y h => by
  apply single_injective_index (F := F)
  apply ρ.injective
  rw [map_single, map_single, h]

theorem atomPerm_bijective : Function.Bijective (atomPerm ρ) :=
  Finite.injective_iff_bijective.mp (atomPerm_injective ρ)

end Atoms
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle"

section OneCycle

variable (ρ : (Π x, F x) ≃+* (Π x, F x)) (x₀ : X)

local notation "π" => atomPerm ρ

variable (hfix : ∀ c : Π x, F x, IsIdempotentElem c → ρ c = c → c = 0 ∨ c = 1)

end OneCycle
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle"

section CycleData

variable (ρ : (Π x, F x) ≃+* (Π x, F x)) (x₀ : X)

local notation "π" => atomPerm ρ

variable [NeZero (Fintype.card X)]

variable (hfix : ∀ c : Π x, F x, IsIdempotentElem c → ρ c = c → c = 0 ∨ c = 1)

end CycleData
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle"

section CornerAtom

open M4aHerbrand.IdempotentCycle

variable {d : ℕ} [NeZero d] (e : ZMod d → Π x, F x) (he : CompleteOrthogonalIdempotents e) (x₀ : X)
  (h0 : e 0 = Pi.single x₀ 1)

include h0 in
omit [Fintype X] in
theorem corner_val_apply_of_ne (y : Corner e he) {z : X} (hz : z ≠ x₀) : y.1 z = 0 := by
  have h0z : e 0 z = 0 := by rw [h0]; exact Pi.single_eq_of_ne hz _
  calc y.1 z = (e 0 * y.1) z := congrFun (val_eq_e_mul e he y) z
    _ = e 0 z * y.1 z := rfl
    _ = 0 := by rw [h0z, zero_mul]

noncomputable def cornerAtomEquiv : Corner e he ≃+* F x₀ where
  toFun y := y.1 x₀
  invFun a := ⟨Pi.single x₀ a, Pi.single x₀ a, by
    rw [h0]; funext z
    by_cases hz : z = x₀
    · subst hz; simp only [Pi.mul_apply, Pi.single_eq_same, one_mul, mul_one]
    · simp only [Pi.mul_apply, Pi.single_eq_of_ne hz, zero_mul]⟩
  left_inv y := Subtype.ext (by
    funext z
    show Pi.single x₀ (y.1 x₀) z = y.1 z
    by_cases hz : z = x₀
    · subst hz; rw [Pi.single_eq_same]
    · rw [Pi.single_eq_of_ne hz, corner_val_apply_of_ne e he x₀ h0 y hz])
  right_inv a := by show Pi.single x₀ a x₀ = a; rw [Pi.single_eq_same]
  map_mul' y y' := rfl
  map_add' y y' := rfl

omit [Fintype X] in
@[scoped simp] theorem cornerAtomEquiv_apply (y : Corner e he) : cornerAtomEquiv e he x₀ h0 y = y.1 x₀ := rfl

variable (ρ : (Π x, F x) ≃+* (Π x, F x)) (hρe : ∀ i, ρ (e i) = e (i + 1))

end CornerAtom
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle"

section Assembly

open M4aHerbrand.IdempotentCycle

variable (ρ : (Π x, F x) ≃+* (Π x, F x)) (x₀ : X) [NeZero (Fintype.card X)]
  (hfix : ∀ c : Π x, F x, IsIdempotentElem c → ρ c = c → c = 0 ∨ c = 1)

end Assembly
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle"

end M4aHerbrand.AtomCycle
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle"

end Fold_AtomCycle
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle"

section Fold_AtomCycleLinear

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace AtomCycle
p2m_open "M4aHerbrand"

variable {X : Type*} [Fintype X] [DecidableEq X] {F : X → Type*} [∀ x, Field (F x)]

section Support

variable (ρ : (Π x, F x) ≃+* (Π x, F x))

omit [Fintype X] in

theorem map_single_eq (x : X) (a : F x) :
    ρ (Pi.single x a) = Pi.single (atomPerm ρ x) (ρ (Pi.single x a) (atomPerm ρ x)) := by
  have h : ρ (Pi.single x a) = ρ (Pi.single x a) * Pi.single (atomPerm ρ x) 1 := by
    rw [← map_single ρ x, ← map_mul]
    congr 1
    funext z
    by_cases hz : z = x
    · subst hz; rw [Pi.mul_apply, Pi.single_eq_same, Pi.single_eq_same, mul_one]
    · rw [Pi.mul_apply, Pi.single_eq_of_ne hz, Pi.single_eq_of_ne hz, mul_zero]
  funext z
  by_cases hz : z = atomPerm ρ x
  · subst hz; rw [Pi.single_eq_same]
  · rw [Pi.single_eq_of_ne hz, h, Pi.mul_apply, Pi.single_eq_of_ne hz, mul_zero]

omit [Fintype X] in
theorem map_single_apply_of_ne (x : X) (a : F x) {z : X} (hz : z ≠ atomPerm ρ x) : ρ (Pi.single x a) z = 0 := by
  rw [map_single_eq ρ x a, Pi.single_eq_of_ne hz]

omit [Fintype X] in

theorem atomPerm_symm_atomPerm (x : X) : atomPerm ρ.symm (atomPerm ρ x) = x := by
  apply single_injective_index (F := F)
  rw [← map_single ρ.symm, map_single ρ x |>.symm, RingEquiv.symm_apply_apply]

end Support
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle"

section Dimension

variable {k : Type*} [Field k] [∀ x, Algebra k (F x)]
variable (ρ : (Π x, F x) ≃ₐ[k] (Π x, F x))

omit [Fintype X] in

noncomputable def factorMap (x : X) : F x →ₗ[k] F (atomPerm (ρ : (Π x, F x) ≃+* (Π x, F x)) x) where
  toFun a := ρ (Pi.single x a) (atomPerm (ρ : (Π x, F x) ≃+* (Π x, F x)) x)
  map_add' a b := by rw [Pi.single_add, map_add, Pi.add_apply]
  map_smul' c a := by rw [Pi.single_smul, map_smul, Pi.smul_apply, RingHom.id_apply]

variable (x₀ : X) (hfix : ∀ c : Π x, F x, IsIdempotentElem c → ρ c = c → c = 0 ∨ c = 1)

end Dimension
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle"

section Order

variable (ρ : (Π x, F x) ≃+* (Π x, F x)) (x₀ : X)
  (hfix : ∀ c : Π x, F x, IsIdempotentElem c → ρ c = c → c = 0 ∨ c = 1)

variable [NeZero (Fintype.card X)]

end Order
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle"

section Algebra

variable {k : Type*} [Field k] [∀ x, Algebra k (F x)]
variable (ρ : (Π x, F x) ≃ₐ[k] (Π x, F x)) (x₀ : X) [NeZero (Fintype.card X)]
  (hfix : ∀ c : Π x, F x, IsIdempotentElem c → ρ c = c → c = 0 ∨ c = 1)

end Algebra
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle"

end M4aHerbrand.AtomCycle
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle"

end Fold_AtomCycleLinear
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle"

section Fold_CyclicRationalClassification

open Polynomial

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace CyclicRational
p2m_open "M4aHerbrand"

universe u v

section OnePiece

variable {M : Type u} {N : Type v}
  [AddCommGroup M] [Module ℚ[X] M] [Module ℚ M] [IsScalarTower ℚ ℚ[X] M]
  [AddCommGroup N] [Module ℚ[X] N] [Module ℚ N] [IsScalarTower ℚ ℚ[X] N]

scoped instance isScalarTower_quot_torsionBy (p : ℚ[X]) {S : Type*} [SMul S ℚ[X]] [SMul S M]
    [IsScalarTower S ℚ[X] M] [IsScalarTower S ℚ[X] ℚ[X]] :
    IsScalarTower S (ℚ[X] ⧸ Ideal.span {p}) (Submodule.torsionBy ℚ[X] M p) :=
  ⟨fun b d x => Quotient.inductionOn' d fun c => (smul_assoc b c x :)⟩

end OnePiece
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle"

section Classification

variable {M : Type u} {N : Type v}
  [AddCommGroup M] [Module ℚ[X] M] [Module ℚ M] [IsScalarTower ℚ ℚ[X] M]
  [AddCommGroup N] [Module ℚ[X] N] [Module ℚ N] [IsScalarTower ℚ ℚ[X] N]

end Classification
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle"

end M4aHerbrand.CyclicRational
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle"

end Fold_CyclicRationalClassification
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

section Fold_CyclicRationalFixedRanks

open Polynomial

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace CyclicRational
p2m_open "M4aHerbrand"

universe u v

variable {M : Type u} [AddCommGroup M] [Module ℚ[X] M] [Module ℚ M] [IsScalarTower ℚ ℚ[X] M]

variable {N : Type v} [AddCommGroup N] [Module ℚ[X] N] [Module ℚ N] [IsScalarTower ℚ ℚ[X] N]

end M4aHerbrand.CyclicRational
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

end Fold_CyclicRationalFixedRanks
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

section Fold_CyclicRationalEndomorphism

open Polynomial

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace CyclicRational
p2m_open "M4aHerbrand"

universe u v

variable {V : Type u} [AddCommGroup V] [Module ℚ V]

variable {W : Type v} [AddCommGroup W] [Module ℚ W]

end M4aHerbrand.CyclicRational
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

end Fold_CyclicRationalEndomorphism
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

section Fold_HerbrandLatticeComparison

namespace M4aLocalCFT

universe u

variable {A B : Type u} [AddCommGroup A] [AddCommGroup B]

namespace HerbrandPair

noncomputable def descendToQuotient (Q : HerbrandPair B) (S : AddSubgroup B)
    (hd : ∀ b ∈ S, Q.derive b ∈ S) (hn : ∀ b ∈ S, Q.norm b ∈ S) :
    HerbrandPair (B ⧸ S) where
  derive := QuotientAddGroup.map S S Q.derive hd
  norm := QuotientAddGroup.map S S Q.norm hn
  derive_norm := by
    intro x
    refine QuotientAddGroup.induction_on x fun b => ?_
    show QuotientAddGroup.map S S Q.derive hd
        (QuotientAddGroup.map S S Q.norm hn (QuotientAddGroup.mk b)) = 0
    rw [QuotientAddGroup.map_mk, QuotientAddGroup.map_mk, Q.derive_norm,
      QuotientAddGroup.mk_zero]
  norm_derive := by
    intro x
    refine QuotientAddGroup.induction_on x fun b => ?_
    show QuotientAddGroup.map S S Q.norm hn
        (QuotientAddGroup.map S S Q.derive hd (QuotientAddGroup.mk b)) = 0
    rw [QuotientAddGroup.map_mk, QuotientAddGroup.map_mk, Q.norm_derive,
      QuotientAddGroup.mk_zero]

@[scoped simp] theorem descendToQuotient_derive_mk (Q : HerbrandPair B) (S : AddSubgroup B)
    (hd : ∀ b ∈ S, Q.derive b ∈ S) (hn : ∀ b ∈ S, Q.norm b ∈ S) (b : B) :
    (Q.descendToQuotient S hd hn).derive (QuotientAddGroup.mk b)
      = QuotientAddGroup.mk (Q.derive b) :=
  rfl

@[scoped simp] theorem descendToQuotient_norm_mk (Q : HerbrandPair B) (S : AddSubgroup B)
    (hd : ∀ b ∈ S, Q.derive b ∈ S) (hn : ∀ b ∈ S, Q.norm b ∈ S) (b : B) :
    (Q.descendToQuotient S hd hn).norm (QuotientAddGroup.mk b)
      = QuotientAddGroup.mk (Q.norm b) :=
  rfl

end HerbrandPair
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

section Stability

variable (P : HerbrandPair A) (Q : HerbrandPair B) (f : A →+ B)

end Stability
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

namespace HerbrandTriple

end HerbrandTriple
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

section Gates

open LocalUnitsCohomology

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

end Fold_HerbrandLatticeComparison
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

section Fold_DenominatorClearing

namespace M4aLocalCFT

universe u

open AddSubgroup

variable {A B V : Type u} [AddCommGroup A] [AddCommGroup B] [AddCommGroup V]

def nsmulHom (n : ℕ) : B →+ B where
  toFun b := n • b
  map_zero' := nsmul_zero n
  map_add' x y := nsmul_add x y n

@[scoped simp] theorem nsmulHom_apply (n : ℕ) (b : B) : nsmulHom n b = n • b := rfl

section ClearDenominator

variable (ιA : A →+ V) (ιB : B →+ V) (hιB : Function.Injective ιB)
  (d : ℕ) (hmem : ∀ a : A, d • ιA a ∈ ιB.range)

end ClearDenominator
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

section Gates

noncomputable def eigenbasisHom : ℤ × ℤ →+ ℚ × ℚ where
  toFun p := (((p.1 : ℚ) + (p.2 : ℚ)) / 2, ((p.1 : ℚ) - (p.2 : ℚ)) / 2)
  map_zero' := by
    show ((((0 : ℤ) : ℚ) + ((0 : ℤ) : ℚ)) / 2, (((0 : ℤ) : ℚ) - ((0 : ℤ) : ℚ)) / 2) = (0, 0)
    norm_num
  map_add' p q := by
    show ((((p.1 + q.1 : ℤ) : ℚ) + ((p.2 + q.2 : ℤ) : ℚ)) / 2,
          (((p.1 + q.1 : ℤ) : ℚ) - ((p.2 + q.2 : ℤ) : ℚ)) / 2)
      = (((p.1 : ℚ) + (p.2 : ℚ)) / 2 + ((q.1 : ℚ) + (q.2 : ℚ)) / 2,
         ((p.1 : ℚ) - (p.2 : ℚ)) / 2 + ((q.1 : ℚ) - (q.2 : ℚ)) / 2)
    rw [Prod.mk.injEq]
    push_cast
    exact ⟨by ring, by ring⟩

noncomputable def intCastHom₂ : ℤ × ℤ →+ ℚ × ℚ where
  toFun p := ((p.1 : ℚ), (p.2 : ℚ))
  map_zero' := by
    show ((((0 : ℤ)) : ℚ), (((0 : ℤ)) : ℚ)) = (0, 0)
    norm_num
  map_add' p q := by
    show (((p.1 + q.1 : ℤ) : ℚ), ((p.2 + q.2 : ℤ) : ℚ)) = ((p.1 : ℚ) + (q.1 : ℚ), (p.2 : ℚ) + (q.2 : ℚ))
    rw [Prod.mk.injEq]
    push_cast
    exact ⟨rfl, rfl⟩

@[scoped simp] theorem eigenbasisHom_apply (p : ℤ × ℤ) :
    eigenbasisHom p = (((p.1 : ℚ) + (p.2 : ℚ)) / 2, ((p.1 : ℚ) - (p.2 : ℚ)) / 2) := rfl

@[scoped simp] theorem intCastHom₂_apply (p : ℤ × ℤ) :
    intCastHom₂ p = ((p.1 : ℚ), (p.2 : ℚ)) := rfl

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

end Fold_DenominatorClearing
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

section Fold_FGTateFinite

set_option autoImplicit false

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace FGTateFinite
p2m_open "M4aHerbrand"

open M4aLocalCFT Finset

section Helpers

variable {A : Type*} [AddCommGroup A] (σ : AddAut A) {n : ℕ} (h : σ ^ n = 1)

private theorem norm_eq_nsmul_of_mem_ker_derive (a : A) (ha : a ∈ (HerbrandPair.ofAddAut σ n h).derive.ker) :
    (HerbrandPair.ofAddAut σ n h).norm a = n • a := by
  have hfix : ∀ i, (σ ^ i) a = a := by
    have hσa : σ a = a := by
      have := AddMonoidHom.mem_ker.mp ha; rwa [HerbrandPair.ofAddAut_derive_apply, sub_eq_zero] at this
    intro i; induction i with
    | zero => simp
    | succ k ih => rw [pow_succ', AddAut.mul_apply', ih, hσa]
  rw [HerbrandPair.ofAddAut_norm_apply]
  calc ∑ i ∈ range n, (σ ^ i) a = ∑ _i ∈ range n, a :=
        Finset.sum_congr rfl (fun i _ => hfix i)
    _ = n • a := by rw [Finset.sum_const, card_range]

private theorem pow_apply_sub_mem_range_derive (a : A) (i : ℕ) :
    (σ ^ i) a - a ∈ (HerbrandPair.ofAddAut σ n h).derive.range := by
  induction i with
  | zero => simp
  | succ k ih =>
    have hstep : (σ ^ (k + 1)) a - a = (σ ((σ ^ k) a) - (σ ^ k) a) + ((σ ^ k) a - a) := by
      rw [pow_succ', AddAut.mul_apply']; abel
    rw [hstep]
    exact add_mem ⟨(σ ^ k) a, HerbrandPair.ofAddAut_derive_apply σ n h _⟩ ih

private theorem nsmul_mem_range_derive_of_mem_ker_norm (a : A)
    (ha : a ∈ (HerbrandPair.ofAddAut σ n h).norm.ker) :
    n • a ∈ (HerbrandPair.ofAddAut σ n h).derive.range := by
  have hid : n • a = ∑ i ∈ range n, (a - (σ ^ i) a) + (HerbrandPair.ofAddAut σ n h).norm a := by
    rw [HerbrandPair.ofAddAut_norm_apply, ← Finset.sum_add_distrib]
    simp [Finset.sum_const]
  rw [hid, AddMonoidHom.mem_ker.mp ha, add_zero]
  refine sum_mem fun i _ => ?_
  rw [show a - (σ ^ i) a = -((σ ^ i) a - a) from (neg_sub _ _).symm]
  exact neg_mem (pow_apply_sub_mem_range_derive σ h a i)

variable [AddGroup.FG A]

scoped instance instFGAddSubgroup (H : AddSubgroup A) : AddGroup.FG ↥H := by
  have hfin : Module.Finite ℤ A := Module.Finite.iff_addGroup_fg.mpr ‹_›
  have hN : (H.toIntSubmodule : Submodule ℤ A).FG := IsNoetherian.noetherian _
  rw [Submodule.fg_iff_addSubgroup_fg, AddSubgroup.toIntSubmodule_toAddSubgroup] at hN
  exact (AddGroup.fg_iff_addSubgroup_fg H).mpr hN

omit [AddGroup.FG A] in

private theorem isTorsion_tateQuot₀ (hn : 0 < n) :
    AddMonoid.IsTorsion (↥(HerbrandPair.ofAddAut σ n h).derive.ker ⧸
      ((HerbrandPair.ofAddAut σ n h).norm.range.addSubgroupOf (HerbrandPair.ofAddAut σ n h).derive.ker)) := by
  intro q
  refine isOfFinAddOrder_iff_nsmul_eq_zero.mpr ⟨n, hn, ?_⟩
  induction q using QuotientAddGroup.induction_on with
  | H a =>
    rw [← QuotientAddGroup.mk_nsmul, QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_addSubgroupOf]
    show (n • a : A) ∈ (HerbrandPair.ofAddAut σ n h).norm.range
    exact ⟨a.1, norm_eq_nsmul_of_mem_ker_derive σ h a.1 a.2⟩

omit [AddGroup.FG A] in

private theorem isTorsion_tateQuot₁ (hn : 0 < n) :
    AddMonoid.IsTorsion (↥(HerbrandPair.ofAddAut σ n h).norm.ker ⧸
      ((HerbrandPair.ofAddAut σ n h).derive.range.addSubgroupOf (HerbrandPair.ofAddAut σ n h).norm.ker)) := by
  intro q
  refine isOfFinAddOrder_iff_nsmul_eq_zero.mpr ⟨n, hn, ?_⟩
  induction q using QuotientAddGroup.induction_on with
  | H a =>
    rw [← QuotientAddGroup.mk_nsmul, QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_addSubgroupOf]
    show (n • a : A) ∈ (HerbrandPair.ofAddAut σ n h).derive.range
    exact nsmul_mem_range_derive_of_mem_ker_norm σ h a.1 a.2

end Helpers
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

private theorem tateCard_ne_zero_of_fg {A : Type*} [AddCommGroup A] [AddGroup.FG A] (σ : AddAut A) {n : ℕ} (hn : 0 < n)
    (h : σ ^ n = 1) :
    (HerbrandPair.ofAddAut σ n h).tateCard₀ ≠ 0 ∧ (HerbrandPair.ofAddAut σ n h).tateCard₁ ≠ 0 := by
  have hfin : Module.Finite ℤ A := Module.Finite.iff_addGroup_fg.mpr ‹_›
  refine ⟨?_, ?_⟩
  ·
    have : Finite (↥(HerbrandPair.ofAddAut σ n h).derive.ker ⧸
        ((HerbrandPair.ofAddAut σ n h).norm.range.addSubgroupOf (HerbrandPair.ofAddAut σ n h).derive.ker)) :=
      AddCommGroup.finite_of_fg_torsion
        (G := ↥(HerbrandPair.ofAddAut σ n h).derive.ker ⧸
          ((HerbrandPair.ofAddAut σ n h).norm.range.addSubgroupOf (HerbrandPair.ofAddAut σ n h).derive.ker))
        (isTorsion_tateQuot₀ σ h hn)
    exact Nat.card_pos.ne'
  ·
    have : Finite (↥(HerbrandPair.ofAddAut σ n h).norm.ker ⧸
        ((HerbrandPair.ofAddAut σ n h).derive.range.addSubgroupOf (HerbrandPair.ofAddAut σ n h).norm.ker)) :=
      AddCommGroup.finite_of_fg_torsion
        (G := ↥(HerbrandPair.ofAddAut σ n h).norm.ker ⧸
          ((HerbrandPair.ofAddAut σ n h).derive.range.addSubgroupOf (HerbrandPair.ofAddAut σ n h).norm.ker))
        (isTorsion_tateQuot₁ σ h hn)
    exact Nat.card_pos.ne'

end M4aHerbrand.FGTateFinite
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational"

section Battery
open M4aHerbrand.FGTateFinite
end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

section ed19Prints
open M4aHerbrand.FGTateFinite
set_option pp.deepTerms true in
set_option pp.funBinderTypes true in
#check @tateCard_ne_zero_of_fg
end ed19Prints
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

end Fold_FGTateFinite
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

section Fold_GaloisTensorFixed

set_option autoImplicit false

open scoped TensorProduct

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace GaloisTensor
p2m_open "M4aHerbrand"

variable (K L : Type*) [Field K] [Field L] [Algebra K L]
variable (A : Type*) [CommRing A] [Algebra K A]

noncomputable def actT (σ : L ≃ₐ[K] L) : A ⊗[K] L ≃ₐ[A] A ⊗[K] L :=
  Algebra.TensorProduct.congr AlgEquiv.refl σ

theorem actT_tmul (σ : L ≃ₐ[K] L) (a : A) (l : L) : actT K L A σ (a ⊗ₜ l) = a ⊗ₜ σ l := rfl

theorem actT_algebraMap (σ : L ≃ₐ[K] L) (a : A) :
    actT K L A σ (algebraMap A (A ⊗[K] L) a) = algebraMap A (A ⊗[K] L) a :=
  (actT K L A σ).commutes a

theorem algebraMap_tensor_injective [FiniteDimensional K L] [Algebra.IsSeparable K L] :
    Function.Injective (algebraMap A (A ⊗[K] L)) := by
  obtain ⟨d, hd⟩ := Algebra.trace_surjective K L 1
  let ε : L →ₗ[K] K := (Algebra.trace K L).comp (LinearMap.mulLeft K d)
  have hε : ε 1 = 1 := by simp [ε, hd]
  let r : A ⊗[K] L →ₗ[A] A := (TensorProduct.AlgebraTensorModule.rid K A A).toLinearMap ∘ₗ (ε.baseChange A)
  intro a b hab
  have h := congrArg r hab
  simpa [r, Algebra.TensorProduct.algebraMap_apply, hε] using h

section Transport

variable {C : Type*} [CommRing C] [Algebra A C]

noncomputable def actOf (te : A ⊗[K] L ≃ₐ[A] C) (σ : L ≃ₐ[K] L) : C ≃ₐ[A] C :=
  te.symm.trans ((actT K L A σ).trans te)

theorem actOf_apply (te : A ⊗[K] L ≃ₐ[A] C) (σ : L ≃ₐ[K] L) (c : C) :
    actOf K L A te σ c = te (actT K L A σ (te.symm c)) := rfl

end Transport
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

section Fixed

variable [FiniteDimensional K L] [IsGalois K L]

theorem forall_actT_eq_self_iff (x : A ⊗[K] L) :
    (∀ σ : L ≃ₐ[K] L, actT K L A σ x = x) ↔ x ∈ Set.range (algebraMap A (A ⊗[K] L)) := by
  constructor
  · intro hx
    obtain ⟨d, hd⟩ := Algebra.trace_surjective K L 1

    let P : L →ₗ[K] L := (Algebra.linearMap K L) ∘ₗ (Algebra.trace K L) ∘ₗ (LinearMap.mulLeft K d)
    have hP : ∀ l : L, P l = ∑ σ : L ≃ₐ[K] L, σ (d * l) := fun l => by
      simp only [P, Function.comp_apply, LinearMap.mulLeft_apply, Algebra.linearMap_apply]
      exact trace_eq_sum_automorphisms (d * l)
    let Q : A ⊗[K] L →ₗ[A] A ⊗[K] L := P.baseChange A

    have hQ : ∀ y : A ⊗[K] L, Q y = ∑ σ : L ≃ₐ[K] L, ((1 : A) ⊗ₜ[K] σ d) * actT K L A σ y := by
      intro y
      induction y using TensorProduct.induction_on with
      | zero => simp
      | tmul a l =>
          simp only [Q, LinearMap.baseChange_tmul, hP, actT_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul,
            map_mul, TensorProduct.tmul_sum]
      | add y z hy hz => simp only [map_add, hy, hz, mul_add, Finset.sum_add_distrib]

    have hQr : ∀ y : A ⊗[K] L, Q y ∈ Set.range (algebraMap A (A ⊗[K] L)) := by
      intro y
      induction y using TensorProduct.induction_on with
      | zero => exact ⟨0, by simp⟩
      | tmul a l =>
          refine ⟨Algebra.trace K L (d * l) • a, ?_⟩
          simp only [Q, LinearMap.baseChange_tmul]
          rw [Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply,
            TensorProduct.smul_tmul]
          congr 1
          simp only [P, LinearMap.coe_comp, Function.comp_apply, LinearMap.mulLeft_apply, Algebra.linearMap_apply,
            Algebra.algebraMap_eq_smul_one]
      | add y z hy hz =>
          obtain ⟨a, ha⟩ := hy; obtain ⟨b, hb⟩ := hz
          exact ⟨a + b, by rw [map_add, ha, hb, map_add]⟩

    have hfix : Q x = x := by
      rw [hQ]
      simp_rw [hx]
      rw [← Finset.sum_mul, ← TensorProduct.tmul_sum, ← trace_eq_sum_automorphisms, hd, map_one,
        ← Algebra.TensorProduct.one_def, one_mul]
    rw [← hfix]
    exact hQr x
  · rintro ⟨a, rfl⟩ σ
    exact actT_algebraMap K L A σ a

variable {C : Type*} [CommRing C] [Algebra A C]

theorem forall_actOf_eq_self_iff (te : A ⊗[K] L ≃ₐ[A] C) (c : C) :
    (∀ σ : L ≃ₐ[K] L, actOf K L A te σ c = c) ↔ c ∈ Set.range (algebraMap A C) := by
  have key : (∀ σ : L ≃ₐ[K] L, actOf K L A te σ c = c) ↔ ∀ σ : L ≃ₐ[K] L, actT K L A σ (te.symm c) = te.symm c := by
    refine forall_congr' fun σ => ?_
    rw [actOf_apply, ← te.symm.injective.eq_iff, AlgEquiv.symm_apply_apply]
  rw [key, forall_actT_eq_self_iff]
  constructor
  · rintro ⟨a, ha⟩
    refine ⟨a, ?_⟩
    rw [← te.apply_symm_apply c, ← ha, AlgEquiv.commutes]
  · rintro ⟨a, rfl⟩
    exact ⟨a, by rw [AlgEquiv.commutes]⟩

theorem algebraMap_injective_of_equiv (te : A ⊗[K] L ≃ₐ[A] C) : Function.Injective (algebraMap A C) := by
  intro a b h
  apply algebraMap_tensor_injective K L A
  apply te.injective
  rw [AlgEquiv.commutes, AlgEquiv.commutes, h]

theorem forall_actOf_units_eq_self_iff (te : A ⊗[K] L ≃ₐ[A] C) (u : Cˣ) :
    (∀ σ : L ≃ₐ[K] L, actOf K L A te σ (u : C) = u) ↔
      u ∈ (Units.map (algebraMap A C : A →* C)).range := by
  constructor
  · intro hu
    obtain ⟨a, ha⟩ := (forall_actOf_eq_self_iff K L A te (u : C)).mp hu
    have hu' : ∀ σ : L ≃ₐ[K] L, actOf K L A te σ (↑u⁻¹ : C) = ↑u⁻¹ := by
      intro σ
      have h1 : actOf K L A te σ (↑u⁻¹ : C) * (u : C) = 1 := by
        conv_lhs => rw [← hu σ, ← map_mul, Units.inv_mul, map_one]
      calc actOf K L A te σ (↑u⁻¹ : C) = actOf K L A te σ (↑u⁻¹ : C) * (u : C) * (↑u⁻¹ : C) := by
            rw [mul_assoc, Units.mul_inv, mul_one]
        _ = ↑u⁻¹ := by rw [h1, one_mul]
    obtain ⟨b, hb⟩ := (forall_actOf_eq_self_iff K L A te (↑u⁻¹ : C)).mp hu'
    have hab : a * b = 1 := by
      apply algebraMap_injective_of_equiv K L A te
      rw [map_mul, ha, hb, Units.mul_inv, map_one]
    refine ⟨Units.mkOfMulEqOne a b hab, Units.ext ?_⟩
    simp [ha]
  · rintro ⟨v, rfl⟩ σ
    simp only [Units.coe_map, MonoidHom.coe_coe]
    exact (forall_actOf_eq_self_iff K L A te _).mpr ⟨v, rfl⟩ σ

end Fixed
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

end M4aHerbrand.GaloisTensor
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

end Fold_GaloisTensorFixed
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

section Fold_RigidityAssembly

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace Rigidity
p2m_open "M4aHerbrand"

open NumberField IsDedekindDomain

section Assembly

variable (R E F : Type*) [CommRing R] [IsDedekindDomain R] [Field E] [Field F]
  [Algebra R F] [IsFractionRing R F] [Algebra E F]

variable {R E F}

end Assembly
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

end M4aHerbrand.Rigidity
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

end Fold_RigidityAssembly
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

section Fold_RigidityCornerFix

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace Rigidity
p2m_open "M4aHerbrand"

open NumberField IsDedekindDomain

section CornerFix

variable (R F : Type*) [CommRing R] [IsDedekindDomain R] [Field F] [Algebra R F] [IsFractionRing R F]

variable [DecidableEq (InfinitePlace F)] [DecidableEq (HeightOneSpectrum R)]

variable {R F}

variable (R F)

end CornerFix
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

end M4aHerbrand.Rigidity
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

end Fold_RigidityCornerFix
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

section Fold_PlaceSeparation

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace Rigidity
p2m_open "M4aHerbrand"

open NumberField IsDedekindDomain Filter Topology

section ValuedCriterion

theorem v_lt_one_of_tendsto_pow {K Γ₀ : Type*} [Ring K] [LinearOrderedCommGroupWithZero Γ₀]
    [hv : Valued K Γ₀] {x : K} (h : Tendsto (fun n : ℕ => x ^ n) atTop (𝓝 0)) : Valued.v x < 1 := by
  by_contra hx
  rw [not_lt] at hx
  have hmem : {y : K | hv.v.restrict y
      < ((1 : (MonoidWithZeroHom.ValueGroup₀ hv.v.toMonoidWithZeroHom)ˣ) : MonoidWithZeroHom.ValueGroup₀ hv.v.toMonoidWithZeroHom)} ∈ 𝓝 (0 : K) :=
    Valued.mem_nhds_zero.mpr ⟨1, fun _ hy => hy⟩
  have hev := h.eventually_mem hmem
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp hev
  have hN' := hN N le_rfl
  rw [Set.mem_setOf_eq, Units.val_one] at hN'

  have h2 : hv.v (x ^ N) < 1 := (Valuation.restrict_lt_one_iff _).mp hN'
  rw [map_pow] at h2
  exact absurd h2 (not_lt.mpr (one_le_pow_of_one_le' hx N))

end ValuedCriterion
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

section Separation

variable (R F : Type*) [CommRing R] [IsDedekindDomain R] [Field F] [Algebra R F] [IsFractionRing R F]

variable [DecidableEq (InfinitePlace F)] [DecidableEq (HeightOneSpectrum R)]

def IsNilAt (P : PlaceIndex R F) (x : F) : Prop :=
  Tendsto (fun n : ℕ => (algebraMap F (AdeleRing R F) x * indicator R F P) ^ (n + 1)) atTop (𝓝 0)

variable {R F}

theorem IsNilAt.map (φ : AdeleRing R F →+* AdeleRing R F) (hφ : Continuous φ)
    (hfix : ∀ x : F, φ (algebraMap F (AdeleRing R F) x) = algebraMap F (AdeleRing R F) x)
    {P Q : PlaceIndex R F} (hPQ : φ (indicator R F P) = indicator R F Q) {x : F}
    (hx : IsNilAt R F P x) : IsNilAt R F Q x := by
  unfold IsNilAt at hx ⊢
  have h0 : Tendsto φ (𝓝 0) (𝓝 0) := by
    have := hφ.tendsto 0
    rwa [map_zero] at this
  refine (h0.comp hx).congr (fun n => ?_)
  show φ ((algebraMap F (AdeleRing R F) x * indicator R F P) ^ (n + 1)) = _
  rw [map_pow, map_mul, hfix, hPQ]

variable (R F)

end Separation
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

section Uniqueness

variable (R E F : Type*) [CommRing R] [IsDedekindDomain R] [Field E] [Field F]
  [Algebra R F] [IsFractionRing R F] [Algebra E F]

end Uniqueness
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

end M4aHerbrand.Rigidity
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

end Fold_PlaceSeparation
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

section Fold_FibreCycle

open IsDedekindDomain IsDedekindDomain.HeightOneSpectrum NumberField
open scoped TensorProduct Pointwise
open Filter Topology

set_option synthInstance.maxHeartbeats 1600000
set_option maxSynthPendingDepth 3

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace Fibre
p2m_open "M4aHerbrand"

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
variable (v : HeightOneSpectrum (𝓞 K))

noncomputable scoped instance instFintypeExtension : Fintype (v.Extension (𝓞 L)) := Extension.fintype (𝓞 K) K L (𝓞 L) v

noncomputable scoped instance instDecidableEqExtension : DecidableEq (v.Extension (𝓞 L)) := Classical.decEq _

abbrev Fib : Type _ := Π w : v.Extension (𝓞 L), w.1.adicCompletion L

section TeV

scoped instance instIsScalarTowerKL (w : HeightOneSpectrum (𝓞 L)) : IsScalarTower K L (w.adicCompletion L) :=
  IsScalarTower.of_algebraMap_eq fun _ => rfl

scoped instance instIsScalarTowerKKv (w : v.Extension (𝓞 L)) :
    IsScalarTower K (v.adicCompletion K) (w.1.adicCompletion L) :=
  IsScalarTower.of_algebraMap_eq fun k => ((w.adicCompletionSemialgHom K L).commutes k).symm

noncomputable def teHom : (v.adicCompletion K) ⊗[K] L →ₐ[v.adicCompletion K] Fib K L v :=
  Algebra.TensorProduct.lift (Algebra.ofId (v.adicCompletion K) (Fib K L v))
    (IsScalarTower.toAlgHom K L (Fib K L v)) fun _ _ => Commute.all _ _

theorem teHom_tmul (x : v.adicCompletion K) (l : L) :
    teHom K L v (x ⊗ₜ l) = algebraMap (v.adicCompletion K) (Fib K L v) x * algebraMap L (Fib K L v) l :=
  Algebra.TensorProduct.lift_tmul _ _ _ x l

theorem teHom_eq_baseChange_comm (z : (v.adicCompletion K) ⊗[K] L) :
    teHom K L v z = adicCompletion.baseChange K L (𝓞 L) v (Algebra.TensorProduct.comm K (v.adicCompletion K) L z) := by
  induction z using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero, map_zero]
  | tmul x l =>
    rw [teHom_tmul, Algebra.TensorProduct.comm_tmul]
    funext w
    rw [adicCompletion.baseChange_tmul_apply, Pi.mul_apply, mul_comm]
    rfl
  | add a b ha hb => rw [map_add, ha, hb, map_add, map_add]

theorem teHom_bijective : Function.Bijective (teHom K L v) := by
  have h : (teHom K L v : (v.adicCompletion K) ⊗[K] L → Fib K L v) =
      adicCompletion.baseChange K L (𝓞 L) v ∘ Algebra.TensorProduct.comm K (v.adicCompletion K) L :=
    funext (teHom_eq_baseChange_comm K L v)
  rw [h]
  exact (adicCompletion.baseChange_bijective K L (𝓞 L) v).comp (Algebra.TensorProduct.comm K _ L).bijective

noncomputable def teV : (v.adicCompletion K) ⊗[K] L ≃ₐ[v.adicCompletion K] Fib K L v :=
  AlgEquiv.ofBijective (teHom K L v) (teHom_bijective K L v)

theorem teV_apply (z : (v.adicCompletion K) ⊗[K] L) : teV K L v z = teHom K L v z := rfl

theorem teV_one_tmul (l : L) : teV K L v (1 ⊗ₜ l) = algebraMap L (Fib K L v) l := by
  rw [teV_apply, teHom_tmul, map_one, one_mul]

theorem algebraMap_L_apply (l : L) (w : v.Extension (𝓞 L)) :
    algebraMap L (Fib K L v) l w = (l : w.1.adicCompletion L) := rfl

end TeV
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

section RhoV

noncomputable def rhoV (σ : L ≃ₐ[K] L) : Fib K L v ≃ₐ[v.adicCompletion K] Fib K L v :=
  GaloisTensor.actOf K L (v.adicCompletion K) (teV K L v) σ

theorem rhoV_algebraMap_L (σ : L ≃ₐ[K] L) (l : L) :
    rhoV K L v σ (algebraMap L (Fib K L v) l) = algebraMap L (Fib K L v) (σ l) := by
  rw [rhoV, GaloisTensor.actOf_apply, ← teV_one_tmul, AlgEquiv.symm_apply_apply, GaloisTensor.actT_tmul,
    teV_one_tmul]

end RhoV
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

section HFix

variable [IsGalois K L]

end HFix
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

section Counting

variable [IsGalois K L] (σ₀ : L ≃ₐ[K] L) (hσ₀ : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ₀) (w₀ : v.Extension (𝓞 L))

end Counting
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

section Stabiliser

end Stabiliser
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

end M4aHerbrand.Fibre
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite"

end Fold_FibreCycle
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Fold_HerbrandPi

set_option autoImplicit false

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace HerbrandPi
p2m_open "M4aHerbrand"

open M4aLocalCFT M4aLocalCFT.HerbrandPair M4aHerbrand.IdempotentCycle Finset

section Pi

variable {ι : Type*} {A : ι → Type*} [∀ i, AddCommGroup (A i)]

variable (P : ∀ i, HerbrandPair (A i))

end Pi
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section PiAut

variable {ι : Type*} {A : ι → Type*} [∀ i, AddCommGroup (A i)] (α : ∀ i, AddAut (A i))

end PiAut
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section ProdAut

variable {A B : Type*} [AddCommGroup A] [AddCommGroup B] (α : AddAut A) (β : AddAut B)

theorem prodCongr_pow_apply (k : ℕ) (z : A × B) : (α.prodCongr β ^ k) z = ((α ^ k) z.1, (β ^ k) z.2) := by
  induction k generalizing z with
  | zero => rfl
  | succ k ih => rw [pow_succ, pow_succ, pow_succ, AddAut.mul_apply', AddAut.mul_apply', AddAut.mul_apply', ih]; rfl

theorem prodCongr_pow_eq_one {n : ℕ} (hα : α ^ n = 1) (hβ : β ^ n = 1) : α.prodCongr β ^ n = 1 := by
  refine AddEquiv.ext fun z => ?_
  rw [prodCongr_pow_apply, hα, hβ]
  rfl

theorem tateCard₀_ofAddAut_prodCongr (n : ℕ) (hα : α ^ n = 1) (hβ : β ^ n = 1) (h : α.prodCongr β ^ n = 1) :
    (ofAddAut (α.prodCongr β) n h).tateCard₀ = ((ofAddAut α n hα).prod (ofAddAut β n hβ)).tateCard₀ := by
  refine tateCard₀_congr _ _ (AddEquiv.refl _) (fun z => ?_) (fun z => ?_)
  · rfl
  · show ((ofAddAut α n hα).norm z.1, (ofAddAut β n hβ).norm z.2) = (ofAddAut (α.prodCongr β) n h).norm z
    rw [ofAddAut_norm_apply, ofAddAut_norm_apply, ofAddAut_norm_apply, Prod.ext_iff]
    refine ⟨?_, ?_⟩
    · show ∑ k ∈ range n, (α ^ k) z.1 = (∑ k ∈ range n, (α.prodCongr β ^ k) z).1
      rw [Prod.fst_sum]; exact Finset.sum_congr rfl fun k _ => (congrArg Prod.fst (prodCongr_pow_apply α β k z)).symm
    · show ∑ k ∈ range n, (β ^ k) z.2 = (∑ k ∈ range n, (α.prodCongr β ^ k) z).2
      rw [Prod.snd_sum]; exact Finset.sum_congr rfl fun k _ => (congrArg Prod.snd (prodCongr_pow_apply α β k z)).symm

theorem tateCard₁_ofAddAut_prodCongr (n : ℕ) (hα : α ^ n = 1) (hβ : β ^ n = 1) (h : α.prodCongr β ^ n = 1) :
    (ofAddAut (α.prodCongr β) n h).tateCard₁ = ((ofAddAut α n hα).prod (ofAddAut β n hβ)).tateCard₁ := by
  refine tateCard₁_congr _ _ (AddEquiv.refl _) (fun z => ?_) (fun z => ?_)
  · rfl
  · show ((ofAddAut α n hα).norm z.1, (ofAddAut β n hβ).norm z.2) = (ofAddAut (α.prodCongr β) n h).norm z
    rw [ofAddAut_norm_apply, ofAddAut_norm_apply, ofAddAut_norm_apply, Prod.ext_iff]
    refine ⟨?_, ?_⟩
    · show ∑ k ∈ range n, (α ^ k) z.1 = (∑ k ∈ range n, (α.prodCongr β ^ k) z).1
      rw [Prod.fst_sum]; exact Finset.sum_congr rfl fun k _ => (congrArg Prod.fst (prodCongr_pow_apply α β k z)).symm
    · show ∑ k ∈ range n, (β ^ k) z.2 = (∑ k ∈ range n, (α.prodCongr β ^ k) z).2
      rw [Prod.snd_sum]; exact Finset.sum_congr rfl fun k _ => (congrArg Prod.snd (prodCongr_pow_apply α β k z)).symm

end ProdAut
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end M4aHerbrand.HerbrandPi
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Battery

end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end Fold_HerbrandPi
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Fold_GenuineFiniteAction

set_option autoImplicit false

set_option synthInstance.maxHeartbeats 1600000
set_option maxSynthPendingDepth 3

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace GenuineFiniteAction
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand M4aHerbrand.Bridge P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
open scoped TensorProduct

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

attribute [local instance] moduleFinite_ringOfIntegers

abbrev teF : ((FiniteAdeleRing (𝓞 K) K) ⊗[K] L) ≃+* FiniteAdeleRing (𝓞 L) L :=
  finiteBaseChangeRingEquiv (𝓞 K) K L (𝓞 L)

abbrev oneTensor (τ : L ≃ₐ[K] L) : ((FiniteAdeleRing (𝓞 K) K) ⊗[K] L) ≃+* ((FiniteAdeleRing (𝓞 K) K) ⊗[K] L) :=
  (Algebra.TensorProduct.congr (AlgEquiv.refl : FiniteAdeleRing (𝓞 K) K ≃ₐ[K] FiniteAdeleRing (𝓞 K) K) τ).toRingEquiv

omit [NumberField L] in
theorem oneTensor_tmul (τ : L ≃ₐ[K] L) (x : FiniteAdeleRing (𝓞 K) K) (l : L) :
    oneTensor K L τ (x ⊗ₜ l) = x ⊗ₜ τ l := rfl

def actFin (τ : L ≃ₐ[K] L) : FiniteAdeleRing (𝓞 L) L ≃+* FiniteAdeleRing (𝓞 L) L :=
  (teF K L).symm.trans ((oneTensor K L τ).trans (teF K L))

theorem actFin_teF (τ : L ≃ₐ[K] L) (t : (FiniteAdeleRing (𝓞 K) K) ⊗[K] L) :
    actFin K L τ (teF K L t) = teF K L (oneTensor K L τ t) := by
  show teF K L (oneTensor K L τ ((teF K L).symm (teF K L t))) = _
  rw [RingEquiv.symm_apply_apply]

theorem teF_tmul (x : FiniteAdeleRing (𝓞 K) K) (l : L) :
    teF K L (x ⊗ₜ l) = finiteConorm (𝓞 K) K L (𝓞 L) x * algebraMap L (FiniteAdeleRing (𝓞 L) L) l := by
  have h : x ⊗ₜ[K] l = (x ⊗ₜ[K] (1 : L)) * ((1 : FiniteAdeleRing (𝓞 K) K) ⊗ₜ[K] l) := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
  rw [h, map_mul, finiteBaseChangeRingEquiv_tmul_one, finiteBaseChangeRingEquiv_one_tmul]

theorem actFin_conorm_mul (τ : L ≃ₐ[K] L) (x : FiniteAdeleRing (𝓞 K) K) (l : L) :
    actFin K L τ (finiteConorm (𝓞 K) K L (𝓞 L) x * algebraMap L (FiniteAdeleRing (𝓞 L) L) l) =
      finiteConorm (𝓞 K) K L (𝓞 L) x * algebraMap L (FiniteAdeleRing (𝓞 L) L) (τ l) := by
  rw [← teF_tmul, actFin_teF, oneTensor_tmul, teF_tmul]

theorem finiteAdele_induction {p : FiniteAdeleRing (𝓞 L) L → Prop} (h0 : p 0)
    (hgen : ∀ (x : FiniteAdeleRing (𝓞 K) K) (l : L),
      p (finiteConorm (𝓞 K) K L (𝓞 L) x * algebraMap L (FiniteAdeleRing (𝓞 L) L) l))
    (hadd : ∀ y y', p y → p y' → p (y + y')) (y : FiniteAdeleRing (𝓞 L) L) : p y := by
  obtain ⟨t, rfl⟩ := (teF K L).surjective y
  induction t using TensorProduct.induction_on with
  | zero => rw [map_zero]; exact h0
  | tmul x l => rw [teF_tmul]; exact hgen x l
  | add a b ha hb => rw [map_add]; exact hadd _ _ ha hb

theorem genuineTensorEquiv_snd (z : (AdeleRing (𝓞 K) K) ⊗[K] L) :
    (letI := (genuineβ K L).toAlgebra; (genuineTensorEquiv K L z).2) =
      teF K L ((prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L z).2) := rfl

omit [NumberField L] in
theorem prodTensorAlgEquiv_snd_actT (τ : L ≃ₐ[K] L) (y : (AdeleRing (𝓞 K) K) ⊗[K] L) :
    (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L
        (GaloisTensor.actT K L (AdeleRing (𝓞 K) K) τ y)).2 =
      oneTensor K L τ (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L y).2 := by

  have h0 : (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L)
      (0 : (AdeleRing (𝓞 K) K) ⊗[K] L) = 0 := map_zero _
  have hadd' : ∀ c d : (AdeleRing (𝓞 K) K) ⊗[K] L,
      (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L) (c + d) =
        (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L) c +
          (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L) d := fun c d => map_add _ c d
  induction y using TensorProduct.induction_on with
  | zero => rw [map_zero, h0, Prod.snd_zero, map_zero]
  | tmul p l =>
    rw [GaloisTensor.actT_tmul]
    exact (congrArg Prod.snd (prodTensorAlgEquiv_tmul K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L p (τ l))).trans
      (congrArg (fun q : ((InfiniteAdeleRing K) ⊗[K] L) × ((FiniteAdeleRing (𝓞 K) K) ⊗[K] L) => oneTensor K L τ q.2)
        (prodTensorAlgEquiv_tmul K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L p l)).symm
  | add a b ha hb => rw [map_add, hadd', hadd', Prod.snd_add, Prod.snd_add, ha, hb, map_add]

theorem snd_actOf (τ : L ≃ₐ[K] L) (z : AdeleRing (𝓞 L) L) :
    (letI := (genuineβ K L).toAlgebra;
      (GaloisTensor.actOf K L (AdeleRing (𝓞 K) K) (genuineTensorEquiv K L) τ z).2) = actFin K L τ z.2 := by
  letI := (genuineβ K L).toAlgebra

  have hS : (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L
      ((genuineTensorEquiv K L).symm z)).2 = (teF K L).symm z.2 := by
    have h := (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L).toRingEquiv.apply_symm_apply
      ((RingEquiv.prodCongr (M4aHerbrand.ArchSemilocal.genuineInfinitePlaceData (K := K) (L := L)).baseChangeRingEquiv
        (teF K L)).symm z)
    exact congrArg Prod.snd h
  rw [GaloisTensor.actOf_apply, genuineTensorEquiv_snd, prodTensorAlgEquiv_snd_actT, hS]
  rfl

variable (v : HeightOneSpectrum (𝓞 K))

def piV : FiniteAdeleRing (𝓞 L) L →+* Fib K L v where
  toFun y w := y w.1
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl

theorem piV_apply (y : FiniteAdeleRing (𝓞 L) L) (w : v.Extension (𝓞 L)) : piV K L v y w = y w.1 := rfl

theorem piV_finiteConorm (x : FiniteAdeleRing (𝓞 K) K) :
    piV K L v (finiteConorm (𝓞 K) K L (𝓞 L) x) = algebraMap (v.adicCompletion K) (Fib K L v) (x v) := by
  funext w
  obtain ⟨w, rfl⟩ := w
  rfl

theorem piV_algebraMap (l : L) : piV K L v (algebraMap L (FiniteAdeleRing (𝓞 L) L) l) = algebraMap L (Fib K L v) l := by
  funext w
  rw [piV_apply, algebraMap_L_apply, FiniteAdeleRing.algebraMap_apply]

theorem piV_actFin (τ : L ≃ₐ[K] L) (y : FiniteAdeleRing (𝓞 L) L) :
    piV K L v (actFin K L τ y) = rhoV K L v τ (piV K L v y) := by
  induction y using finiteAdele_induction K L with
  | h0 => rw [map_zero, map_zero, map_zero]
  | hgen x l =>
    rw [actFin_conorm_mul, map_mul, map_mul, piV_finiteConorm, piV_algebraMap, piV_algebraMap, map_mul,
      AlgEquiv.commutes, rhoV_algebraMap_L]
  | hadd y y' hy hy' => simp only [map_add, hy, hy']

end M4aHerbrand.GenuineFiniteAction
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end Fold_GenuineFiniteAction
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Fold_FirstInequalityAssembly

open Finset

namespace M4aLocalCFT

namespace FirstInequality

open HerbrandPair LocalUnitsCohomology

theorem mul_eq_mul_of_hexagon {u₀ u₁ i₀ i₁ c₀ c₁ N n : ℕ}
    (hhex : u₀ * c₀ * i₁ = i₀ * u₁ * c₁)
    (hI : i₀ = N * i₁)
    (hU : u₀ * n = N * u₁) :
    u₀ * i₁ * c₀ = u₀ * i₁ * (n * c₁) := by
  calc u₀ * i₁ * c₀ = u₀ * c₀ * i₁ := by ring
    _ = i₀ * u₁ * c₁ := hhex
    _ = N * u₁ * (i₁ * c₁) := by rw [hI]; ring
    _ = u₀ * n * (i₁ * c₁) := by rw [hU]
    _ = u₀ * i₁ * (n * c₁) := by ring

variable {U I C : Type} [AddCommGroup U] [AddCommGroup I] [AddCommGroup C]

private noncomputable def quadraticSplitTriple : HerbrandTriple ℤ (ℤ × ℤ) ℤ :=
  prodTriple (intCyclicPair 2) (intCyclicPair 2)

end FirstInequality
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end Fold_FirstInequalityAssembly
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Fold_FirstInequalityShape

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace FirstInequalityShape
p2m_open "M4aHerbrand"

open M4aLocalCFT M4aLocalCFT.HerbrandPair

section Equivariant

variable {A B : Type*} [AddCommGroup A] [AddCommGroup B]
  (σ : AddAut A) (τ : AddAut B) (f : A →+ B) (hf : ∀ a, f (σ a) = τ (f a))

include hf in
theorem map_pow_apply (i : ℕ) (a : A) : f ((σ ^ i) a) = (τ ^ i) (f a) := by
  induction i generalizing a with
  | zero => rfl
  | succ i ih => rw [pow_succ, AddAut.mul_apply', ih, hf, pow_succ, AddAut.mul_apply']

include hf in

theorem derive_comm {n : ℕ} (hσ : σ ^ n = 1) (hτ : τ ^ n = 1) (a : A) :
    (ofAddAut τ n hτ).derive (f a) = f ((ofAddAut σ n hσ).derive a) := by
  rw [ofAddAut_derive_apply, ofAddAut_derive_apply, map_sub, hf]

include hf in

theorem norm_comm {n : ℕ} (hσ : σ ^ n = 1) (hτ : τ ^ n = 1) (a : A) :
    (ofAddAut τ n hτ).norm (f a) = f ((ofAddAut σ n hσ).norm a) := by
  rw [ofAddAut_norm_apply, ofAddAut_norm_apply, map_sum]
  exact Finset.sum_congr rfl fun i _ => (map_pow_apply σ τ f hf i a).symm

include hf in

theorem range_stable : ∀ b ∈ f.range, τ b ∈ f.range := by
  rintro _ ⟨a, rfl⟩
  exact ⟨σ a, hf a⟩

include hf in
theorem range_stable_symm : ∀ b ∈ f.range, τ.symm b ∈ f.range := by
  rintro _ ⟨a, rfl⟩
  refine ⟨σ.symm a, τ.injective ?_⟩
  rw [τ.apply_symm_apply, ← hf, σ.apply_symm_apply]

end Equivariant
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Quot

variable {A : Type*} [AddCommGroup A] (σ : AddAut A) (H : AddSubgroup A)

theorem map_eq_of_stable (h : ∀ a ∈ H, σ a ∈ H) (h' : ∀ a ∈ H, σ.symm a ∈ H) :
    H.map σ.toAddMonoidHom = H := by
  refine le_antisymm ?_ ?_
  · rintro _ ⟨a, ha, rfl⟩
    exact h a ha
  · intro a ha
    exact ⟨σ.symm a, h' a ha, σ.apply_symm_apply a⟩

def quotAut (h : ∀ a ∈ H, σ a ∈ H) (h' : ∀ a ∈ H, σ.symm a ∈ H) : AddAut (A ⧸ H) :=
  QuotientAddGroup.congr H H σ (map_eq_of_stable σ H h h')

theorem quotAut_mk (h : ∀ a ∈ H, σ a ∈ H) (h' : ∀ a ∈ H, σ.symm a ∈ H) (a : A) :
    quotAut σ H h h' (QuotientAddGroup.mk a) = QuotientAddGroup.mk (σ a) :=
  rfl

theorem mk'_quotAut (h : ∀ a ∈ H, σ a ∈ H) (h' : ∀ a ∈ H, σ.symm a ∈ H) (a : A) :
    QuotientAddGroup.mk' H (σ a) = quotAut σ H h h' (QuotientAddGroup.mk' H a) :=
  (quotAut_mk σ H h h' a).symm

theorem quotAut_pow_mk (h : ∀ a ∈ H, σ a ∈ H) (h' : ∀ a ∈ H, σ.symm a ∈ H) (i : ℕ) (a : A) :
    (quotAut σ H h h' ^ i) (QuotientAddGroup.mk a) = QuotientAddGroup.mk ((σ ^ i) a) :=
  (map_pow_apply σ (quotAut σ H h h') (QuotientAddGroup.mk' H) (mk'_quotAut σ H h h') i a).symm

theorem quotAut_pow_eq_one (h : ∀ a ∈ H, σ a ∈ H) (h' : ∀ a ∈ H, σ.symm a ∈ H) {n : ℕ}
    (hσ : σ ^ n = 1) : quotAut σ H h h' ^ n = 1 := by
  ext x
  induction x using QuotientAddGroup.induction_on with
  | H a => rw [quotAut_pow_mk, hσ]; rfl

end Quot
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Hexagon

variable {A B C : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]

theorem tateCard₀_quot_ne_zero (S : HerbrandTriple A B C) (hP : S.P.tateCard₁ ≠ 0)
    (hQ : S.Q.tateCard₀ ≠ 0) : S.R.tateCard₀ ≠ 0 := by
  haveI : Finite (S.P.norm.ker ⧸ S.P.derive.range.addSubgroupOf S.P.norm.ker) :=
    Nat.finite_of_card_ne_zero hP
  haveI : Finite (S.Q.derive.ker ⧸ S.Q.norm.range.addSubgroupOf S.Q.derive.ker) :=
    Nat.finite_of_card_ne_zero hQ
  have key := nat_card_eq_card_range_mul_card_ker S.connecting
  rw [← S.exact_at_quot] at key
  show Nat.card (S.R.derive.ker ⧸ S.R.norm.range.addSubgroupOf S.R.derive.ker) ≠ 0
  rw [key]
  refine mul_ne_zero ?_ ?_
  · exact Nat.card_ne_zero.mpr ⟨⟨0⟩, inferInstance⟩
  · exact Nat.card_ne_zero.mpr ⟨⟨0⟩, Finite.of_surjective _ S.inducedπ.rangeRestrict_surjective⟩

theorem tateCard₁_quot_ne_zero (T : HerbrandTriple A B C) (hP : T.P.tateCard₀ ≠ 0)
    (hQ : T.Q.tateCard₁ ≠ 0) : T.R.tateCard₁ ≠ 0 :=
  tateCard₀_quot_ne_zero T.swap hP hQ

theorem firstInequality_tateCard_eq' (T : HerbrandTriple A B C) {N n : ℕ}
    (hI : T.Q.tateCard₀ = N * T.Q.tateCard₁)
    (hU : T.P.tateCard₀ * n = N * T.P.tateCard₁)
    (hpos : T.P.tateCard₀ * T.Q.tateCard₁ ≠ 0) :
    T.R.tateCard₀ = n * T.R.tateCard₁ :=
  Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hpos) (FirstInequality.mul_eq_mul_of_hexagon T.tateCard_mul hI hU)

end Hexagon
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Shape

variable {U I C : Type*} [AddCommGroup U] [AddCommGroup I] [AddCommGroup C]

theorem tateCard₀_eq_of_shape (σU : AddAut U) (σI : AddAut I) (σC : AddAut C) {n : ℕ}
    (hU1 : σU ^ n = 1) (hI1 : σI ^ n = 1) (hC1 : σC ^ n = 1)
    (κ : U →+ I) (φ : I →+ C)
    (hκ : Function.Injective κ) (hκσ : ∀ u, κ (σU u) = σI (κ u)) (hφσ : ∀ i, φ (σI i) = σC (φ i))
    (hex : κ.range = φ.ker) (hfin : Finite (C ⧸ φ.range)) {N : ℕ}
    (hI : (ofAddAut σI n hI1).tateCard₀ = N * (ofAddAut σI n hI1).tateCard₁)
    (hU : (ofAddAut σU n hU1).tateCard₀ * n = N * (ofAddAut σU n hU1).tateCard₁)
    (hpos : (ofAddAut σU n hU1).tateCard₀ * (ofAddAut σI n hI1).tateCard₁ ≠ 0) :
    (ofAddAut σC n hC1).tateCard₀ = n * (ofAddAut σC n hC1).tateCard₁ := by

  have hs := range_stable σU σI κ hκσ
  have hs' := range_stable_symm σU σI κ hκσ
  let σQ : AddAut (I ⧸ κ.range) := quotAut σI κ.range hs hs'
  have hQ1 : σQ ^ n = 1 := quotAut_pow_eq_one σI κ.range hs hs' hI1
  have hmkσ : ∀ i, QuotientAddGroup.mk' κ.range (σI i) = σQ (QuotientAddGroup.mk' κ.range i) :=
    mk'_quotAut σI κ.range hs hs'

  let T₁ : HerbrandTriple U I (I ⧸ κ.range) :=
    { P := ofAddAut σU n hU1
      Q := ofAddAut σI n hI1
      R := ofAddAut σQ n hQ1
      ι := κ
      π := QuotientAddGroup.mk' κ.range
      ι_injective := hκ
      π_surjective := QuotientAddGroup.mk'_surjective _
      exact := (QuotientAddGroup.ker_mk' κ.range).symm
      derive_ι := derive_comm σU σI κ hκσ hU1 hI1
      norm_ι := norm_comm σU σI κ hκσ hU1 hI1
      derive_π := derive_comm σI σQ _ hmkσ hI1 hQ1
      norm_π := norm_comm σI σQ _ hmkσ hI1 hQ1 }
  have h1 : T₁.R.tateCard₀ = n * T₁.R.tateCard₁ := firstInequality_tateCard_eq' T₁ hI hU hpos
  have hR1 : T₁.R.tateCard₁ ≠ 0 :=
    tateCard₁_quot_ne_zero T₁ (left_ne_zero_of_mul hpos) (right_ne_zero_of_mul hpos)

  have hle : κ.range ≤ φ.ker := hex.le
  let φ' : I ⧸ κ.range →+ C := QuotientAddGroup.lift κ.range φ hle
  have hφ'mk : ∀ i, φ' (QuotientAddGroup.mk i) = φ i := fun i => QuotientAddGroup.lift_mk' κ.range hle i
  have hφ'inj : Function.Injective φ' := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    induction x using QuotientAddGroup.induction_on with
    | H i =>
      rw [hφ'mk] at hx
      have hi : i ∈ κ.range := by rw [hex]; exact hx
      exact (QuotientAddGroup.eq_zero_iff i).mpr hi
  have hφ'range : φ'.range = φ.range := by
    ext c
    constructor
    · rintro ⟨x, rfl⟩
      induction x using QuotientAddGroup.induction_on with
      | H i => exact ⟨i, (hφ'mk i).symm⟩
    · rintro ⟨i, rfl⟩
      exact ⟨QuotientAddGroup.mk i, hφ'mk i⟩
  have hφ'σ : ∀ x, φ' (σQ x) = σC (φ' x) := by
    intro x
    induction x using QuotientAddGroup.induction_on with
    | H i =>
      show φ' (quotAut σI κ.range hs hs' (QuotientAddGroup.mk i)) = σC (φ' (QuotientAddGroup.mk i))
      rw [quotAut_mk, hφ'mk, hφ'mk, hφσ]

  have ht := range_stable σI σC φ hφσ
  have ht' := range_stable_symm σI σC φ hφσ
  let σR : AddAut (C ⧸ φ.range) := quotAut σC φ.range ht ht'
  have hRn : σR ^ n = 1 := quotAut_pow_eq_one σC φ.range ht ht' hC1
  have hmkσ' : ∀ c, QuotientAddGroup.mk' φ.range (σC c) = σR (QuotientAddGroup.mk' φ.range c) :=
    mk'_quotAut σC φ.range ht ht'

  let T₂ : HerbrandTriple (I ⧸ κ.range) C (C ⧸ φ.range) :=
    { P := ofAddAut σQ n hQ1
      Q := ofAddAut σC n hC1
      R := ofAddAut σR n hRn
      ι := φ'
      π := QuotientAddGroup.mk' φ.range
      ι_injective := hφ'inj
      π_surjective := QuotientAddGroup.mk'_surjective _
      exact := by rw [hφ'range]; exact (QuotientAddGroup.ker_mk' φ.range).symm
      derive_ι := derive_comm σQ σC φ' hφ'σ hQ1 hC1
      norm_ι := norm_comm σQ σC φ' hφ'σ hQ1 hC1
      derive_π := derive_comm σC σR _ hmkσ' hC1 hRn
      norm_π := norm_comm σC σR _ hmkσ' hC1 hRn }
  haveI := hfin
  have h2 : T₁.R.tateCard₀ * (ofAddAut σC n hC1).tateCard₁ =
      (ofAddAut σC n hC1).tateCard₀ * T₁.R.tateCard₁ := T₂.tateCard_mul_of_finite_quot
  rw [h1] at h2
  have h3 : (ofAddAut σC n hC1).tateCard₀ * T₁.R.tateCard₁ =
      n * (ofAddAut σC n hC1).tateCard₁ * T₁.R.tateCard₁ := by
    rw [← h2]; ring
  exact Nat.eq_of_mul_eq_mul_right (Nat.pos_of_ne_zero hR1) h3

theorem dvd_tateCard₀_of_shape (σU : AddAut U) (σI : AddAut I) (σC : AddAut C) {n : ℕ}
    (hU1 : σU ^ n = 1) (hI1 : σI ^ n = 1) (hC1 : σC ^ n = 1)
    (κ : U →+ I) (φ : I →+ C)
    (hκ : Function.Injective κ) (hκσ : ∀ u, κ (σU u) = σI (κ u)) (hφσ : ∀ i, φ (σI i) = σC (φ i))
    (hex : κ.range = φ.ker) (hfin : Finite (C ⧸ φ.range)) {N : ℕ}
    (hI : (ofAddAut σI n hI1).tateCard₀ = N * (ofAddAut σI n hI1).tateCard₁)
    (hU : (ofAddAut σU n hU1).tateCard₀ * n = N * (ofAddAut σU n hU1).tateCard₁)
    (hpos : (ofAddAut σU n hU1).tateCard₀ * (ofAddAut σI n hI1).tateCard₁ ≠ 0) :
    n ∣ (ofAddAut σC n hC1).tateCard₀ :=
  ⟨_, tateCard₀_eq_of_shape σU σI σC hU1 hI1 hC1 κ φ hκ hκσ hφσ hex hfin hI hU hpos⟩

end Shape
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Control

end Control
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end M4aHerbrand.FirstInequalityShape
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end Fold_FirstInequalityShape
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Fold_IdeleClassPair

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace IdeleClassPair
p2m_open "M4aHerbrand"

p2m_open "NumberField M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair"

variable {R E F : Type*} [CommRing R] [IsDedekindDomain R] [Field E] [Field F]
  [Algebra R F] [IsFractionRing R F] [Algebra E F]

def classAut (D : IdeleGaloisDescent R E F) (g : F ≃ₐ[E] F) : MulAut (IdeleClassGroup R F) :=
  QuotientGroup.congr (principalIdeles R F) (principalIdeles R F) (D.unitsAct g) (D.map_principalIdeles g)

theorem classAut_mk (D : IdeleGaloisDescent R E F) (g : F ≃ₐ[E] F) (u : (AdeleRing R F)ˣ) :
    classAut D g (QuotientGroup.mk u) = QuotientGroup.mk (D.unitsAct g u) := rfl

def classAutHom (D : IdeleGaloisDescent R E F) : (F ≃ₐ[E] F) →* MulAut (IdeleClassGroup R F) where
  toFun := classAut D
  map_one' := by
    refine MulEquiv.ext fun c => ?_
    induction c using QuotientGroup.induction_on with
    | H u => rw [classAut_mk, map_one]; rfl
  map_mul' g h := by
    refine MulEquiv.ext fun c => ?_
    induction c using QuotientGroup.induction_on with
    | H u => rw [classAut_mk, map_mul]; rfl

theorem classAut_one (D : IdeleGaloisDescent R E F) : classAut D 1 = 1 := map_one (classAutHom D)

theorem classAut_pow (D : IdeleGaloisDescent R E F) (g : F ≃ₐ[E] F) (i : ℕ) :
    classAut D (g ^ i) = classAut D g ^ i :=
  map_pow (classAutHom D) g i

theorem toAdditive_one {G : Type*} [Group G] :
    MulEquiv.toAdditive (1 : MulAut G) = (1 : AddAut (Additive G)) :=
  AddEquiv.ext fun _ => rfl

theorem toAdditive_mul {G : Type*} [Group G] (a b : MulAut G) :
    MulEquiv.toAdditive (a * b) = MulEquiv.toAdditive a * MulEquiv.toAdditive b :=
  AddEquiv.ext fun _ => rfl

theorem toAdditive_pow {G : Type*} [Group G] (a : MulAut G) (i : ℕ) :
    MulEquiv.toAdditive (a ^ i) = MulEquiv.toAdditive a ^ i := by
  induction i with
  | zero => rw [pow_zero, pow_zero, toAdditive_one]
  | succ i ih => rw [pow_succ, pow_succ, toAdditive_mul, ih]

def idelesAddAut (D : IdeleGaloisDescent R E F) (g : F ≃ₐ[E] F) : AddAut (Additive (AdeleRing R F)ˣ) :=
  MulEquiv.toAdditive (D.unitsAct g)

def classAddAut (D : IdeleGaloisDescent R E F) (g : F ≃ₐ[E] F) : AddAut (Additive (IdeleClassGroup R F)) :=
  MulEquiv.toAdditive (classAut D g)

theorem classAddAut_apply (D : IdeleGaloisDescent R E F) (g : F ≃ₐ[E] F) (c : Additive (IdeleClassGroup R F)) :
    classAddAut D g c = Additive.ofMul (D.classAct g c.toMul) := rfl

theorem idelesAddAut_pow (D : IdeleGaloisDescent R E F) (g : F ≃ₐ[E] F) (i : ℕ) :
    idelesAddAut D (g ^ i) = idelesAddAut D g ^ i := by
  rw [idelesAddAut, map_pow, toAdditive_pow]; rfl

theorem classAddAut_pow (D : IdeleGaloisDescent R E F) (g : F ≃ₐ[E] F) (i : ℕ) :
    classAddAut D (g ^ i) = classAddAut D g ^ i := by
  rw [classAddAut, classAut_pow, toAdditive_pow]; rfl

theorem idelesAddAut_pow_card (D : IdeleGaloisDescent R E F) (g : F ≃ₐ[E] F) :
    idelesAddAut D g ^ Nat.card (F ≃ₐ[E] F) = 1 := by
  rw [← idelesAddAut_pow, pow_card_eq_one', idelesAddAut, map_one, toAdditive_one]

theorem classAddAut_pow_card (D : IdeleGaloisDescent R E F) (g : F ≃ₐ[E] F) :
    classAddAut D g ^ Nat.card (F ≃ₐ[E] F) = 1 := by
  rw [← classAddAut_pow, pow_card_eq_one', classAddAut, classAut_one, toAdditive_one]

def classPair (D : IdeleGaloisDescent R E F) (σ : F ≃ₐ[E] F) : HerbrandPair (Additive (IdeleClassGroup R F)) :=
  ofAddAut (classAddAut D σ) (Nat.card (F ≃ₐ[E] F)) (classAddAut_pow_card D σ)

def classMap : Additive (AdeleRing R F)ˣ →+ Additive (IdeleClassGroup R F) :=
  MonoidHom.toAdditive (QuotientGroup.mk' (principalIdeles R F))

theorem classMap_apply (x : Additive (AdeleRing R F)ˣ) :
    classMap (R := R) (F := F) x = Additive.ofMul (QuotientGroup.mk x.toMul) := rfl

theorem classMap_surjective : Function.Surjective (classMap (R := R) (F := F)) := fun c => by
  obtain ⟨u, hu⟩ := QuotientGroup.mk'_surjective (principalIdeles R F) c.toMul
  exact ⟨Additive.ofMul u, congrArg Additive.ofMul hu⟩

theorem mem_ker_classMap (x : Additive (AdeleRing R F)ˣ) :
    x ∈ (classMap (R := R) (F := F)).ker ↔ x.toMul ∈ principalIdeles R F := by
  rw [AddMonoidHom.mem_ker, classMap_apply]
  exact QuotientGroup.eq_one_iff x.toMul

theorem classMap_equivariant (D : IdeleGaloisDescent R E F) (g : F ≃ₐ[E] F) (x : Additive (AdeleRing R F)ˣ) :
    classMap (idelesAddAut D g x) = classAddAut D g (classMap x) := rfl

section Dock

variable [Finite (F ≃ₐ[E] F)]

omit [Finite (F ≃ₐ[E] F)] in

theorem classPair_derive (D : IdeleGaloisDescent R E F) (σ : F ≃ₐ[E] F) :
    (classPair D σ).derive = MonoidHom.toAdditive (ideleClassDerive D σ) := by
  refine AddMonoidHom.ext fun b => ?_
  show classAddAut D σ b - b = Additive.ofMul (ideleClassDerive D σ b.toMul)
  rw [classAddAut_apply]
  show Additive.ofMul (D.classAct σ b.toMul) - Additive.ofMul b.toMul =
    Additive.ofMul (D.classAct σ b.toMul * (b.toMul)⁻¹)
  rw [← div_eq_mul_inv]
  rfl

theorem classPair_norm (D : IdeleGaloisDescent R E F) (σ : F ≃ₐ[E] F) (hσ : ∀ τ, τ ∈ Subgroup.zpowers σ) :
    (classPair D σ).norm = MonoidHom.toAdditive (ideleClassNorm D) := by
  classical
  letI := Fintype.ofFinite (F ≃ₐ[E] F)
  have hord : orderOf σ = Nat.card (F ≃ₐ[E] F) := orderOf_eq_card_of_forall_mem_zpowers hσ
  refine AddMonoidHom.ext fun b => ?_
  show (ofAddAut (classAddAut D σ) (Nat.card (F ≃ₐ[E] F)) (classAddAut_pow_card D σ)).norm b =
    Additive.ofMul (ideleClassNorm D b.toMul)
  rw [ofAddAut_norm_apply]
  have hterm : ∀ i : ℕ, (classAddAut D σ ^ i) b = Additive.ofMul (D.classAct (σ ^ i) b.toMul) := by
    intro i
    rw [← classAddAut_pow]
    rfl
  rw [Finset.sum_congr rfl fun i _ => hterm i]
  show Additive.ofMul (∏ i ∈ Finset.range (Nat.card (F ≃ₐ[E] F)), D.classAct (σ ^ i) b.toMul) =
    Additive.ofMul (ideleClassNorm D b.toMul)
  refine congrArg Additive.ofMul ?_
  have hserved : ideleClassNorm D b.toMul = ∏ s : F ≃ₐ[E] F, D.classAct s b.toMul := rfl
  rw [hserved, ← hord]
  refine Finset.prod_bij (fun i _ => σ ^ i) (fun i _ => Finset.mem_univ _) ?_ ?_ (fun i _ => rfl)
  · intro i hi j hj hij
    exact pow_injOn_Iio_orderOf (by simpa using Finset.mem_range.mp hi)
      (Finset.mem_range.mp hj) hij
  · intro s _
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp
      ((mem_zpowers_iff_mem_range_orderOf (x := σ) (y := s)).mp (hσ s))
    exact ⟨i, by simpa using hi, rfl⟩

theorem tateCard₀_classPair (D : IdeleGaloisDescent R E F) (σ : F ≃ₐ[E] F)
    (hσ : ∀ τ, τ ∈ Subgroup.zpowers σ) :
    (classPair D σ).tateCard₀ =
      Nat.card ((ideleClassDerive D σ).ker ⧸
        ((ideleClassNorm D).range.subgroupOf (ideleClassDerive D σ).ker)) := by
  show Nat.card ((classPair D σ).derive.ker ⧸
    ((classPair D σ).norm.range.addSubgroupOf (classPair D σ).derive.ker)) = _
  rw [classPair_derive D σ, classPair_norm D σ hσ]
  rfl

end Dock
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end M4aHerbrand.IdeleClassPair
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end Fold_IdeleClassPair
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Fold_SIdeles

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace SIdele
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand"

variable (K L : Type*) [Field K] [Field L] [NumberField L] [Algebra K L]

def sIdeles (S : Set (HeightOneSpectrum (𝓞 K))) : Subgroup (AdeleRing (𝓞 L) L)ˣ where
  carrier := {u | ∀ w : HeightOneSpectrum (𝓞 L), w.under (𝓞 K) ∉ S →
    Valued.v (((u : AdeleRing (𝓞 L) L).2 : FiniteAdeleRing (𝓞 L) L) w) = 1}
  one_mem' := fun w _ => by
    show Valued.v ((1 : FiniteAdeleRing (𝓞 L) L) w) = 1
    rw [show (1 : FiniteAdeleRing (𝓞 L) L) w = 1 from rfl, map_one]
  mul_mem' := fun {u u'} hu hu' w hw => by
    show Valued.v ((((u : AdeleRing (𝓞 L) L).2 : FiniteAdeleRing (𝓞 L) L) w) *
      (((u' : AdeleRing (𝓞 L) L).2 : FiniteAdeleRing (𝓞 L) L) w)) = 1
    rw [map_mul, hu w hw, hu' w hw, one_mul]
  inv_mem' := fun {u} hu w hw => by
    have h1 : (((↑u⁻¹ : AdeleRing (𝓞 L) L).2 : FiniteAdeleRing (𝓞 L) L) w) *
        (((↑u : AdeleRing (𝓞 L) L).2 : FiniteAdeleRing (𝓞 L) L) w) = 1 := by
      show (((↑u⁻¹ * ↑u : AdeleRing (𝓞 L) L).2 : FiniteAdeleRing (𝓞 L) L) w) = 1
      rw [Units.inv_mul]
      rfl
    have h2 := congrArg Valued.v h1
    rwa [map_mul, map_one, hu w hw, mul_one] at h2

def sUnits (S : Set (HeightOneSpectrum (𝓞 K))) : Subgroup (AdeleRing (𝓞 L) L)ˣ :=
  sIdeles K L S ⊓ principalIdeles (𝓞 L) L

def restrictMulAut {G : Type*} [Group G] (e : MulAut G) (H : Subgroup G) (h : ∀ x, x ∈ H ↔ e x ∈ H) : MulAut H where
  toFun x := ⟨e (x : G), (h (x : G)).mp x.2⟩
  invFun x := ⟨e.symm (x : G), (h _).mpr (by rw [e.apply_symm_apply]; exact x.2)⟩
  left_inv x := Subtype.ext (e.symm_apply_apply (x : G))
  right_inv x := Subtype.ext (e.apply_symm_apply (x : G))
  map_mul' x y := Subtype.ext (map_mul e (x : G) (y : G))

theorem pow_eq_one_of_equivariant_injective {A B : Type*} [AddCommGroup A] [AddCommGroup B] (σ : AddAut A) (τ : AddAut B)
    (f : A →+ B) (hf : ∀ a, f (σ a) = τ (f a)) (hinj : Function.Injective f) {n : ℕ} (hτ : τ ^ n = 1) : σ ^ n = 1 := by
  ext a
  apply hinj
  rw [M4aHerbrand.FirstInequalityShape.map_pow_apply σ τ f hf n a, hτ]
  rfl

theorem mem_principalIdeles_iff_unitsAct_mem (D : IdeleGaloisDescent (𝓞 L) K L) (τ : L ≃ₐ[K] L)
    (u : (AdeleRing (𝓞 L) L)ˣ) :
    u ∈ principalIdeles (𝓞 L) L ↔ D.unitsAct τ u ∈ principalIdeles (𝓞 L) L := by
  constructor
  · intro hu
    rw [← D.map_principalIdeles τ]
    exact ⟨u, hu, rfl⟩
  · intro hu
    rw [← D.map_principalIdeles τ] at hu
    obtain ⟨u', hu', h⟩ := hu
    have hu'u : u' = u := (D.unitsAct τ).injective h
    rw [← hu'u]
    exact hu'

def subgroupAddAut (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L) (H : Subgroup (AdeleRing (𝓞 L) L)ˣ)
    (h : ∀ u, u ∈ H ↔ D.unitsAct σ u ∈ H) : AddAut (Additive H) :=
  MulEquiv.toAdditive (restrictMulAut (D.unitsAct σ) H h)

theorem subtype_subgroupAddAut (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L) (H : Subgroup (AdeleRing (𝓞 L) L)ˣ)
    (h : ∀ u, u ∈ H ↔ D.unitsAct σ u ∈ H) (x : Additive H) :
    MonoidHom.toAdditive H.subtype (subgroupAddAut K L D σ H h x) =
      IdeleClassPair.idelesAddAut D σ (MonoidHom.toAdditive H.subtype x) := rfl

theorem subgroupAddAut_pow_card (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (H : Subgroup (AdeleRing (𝓞 L) L)ˣ) (h : ∀ u, u ∈ H ↔ D.unitsAct σ u ∈ H) :
    subgroupAddAut K L D σ H h ^ Nat.card (L ≃ₐ[K] L) = 1 :=
  pow_eq_one_of_equivariant_injective _ _ (MonoidHom.toAdditive H.subtype) (subtype_subgroupAddAut K L D σ H h)
    (fun _ _ hxy => H.subtype_injective hxy) (IdeleClassPair.idelesAddAut_pow_card D σ)

theorem sUnits_stable (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L) (S : Set (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S) (u : (AdeleRing (𝓞 L) L)ˣ) :
    u ∈ sUnits K L S ↔ D.unitsAct σ u ∈ sUnits K L S :=
  and_congr (hS u) (mem_principalIdeles_iff_unitsAct_mem K L D σ u)

def sIdelePair (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L) (S : Set (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S) :
    M4aLocalCFT.HerbrandPair (Additive (sIdeles K L S)) :=
  M4aLocalCFT.HerbrandPair.ofAddAut (subgroupAddAut K L D σ _ hS) (Nat.card (L ≃ₐ[K] L))
    (subgroupAddAut_pow_card K L D σ _ hS)

def sUnitPair (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L) (S : Set (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S) :
    M4aLocalCFT.HerbrandPair (Additive (sUnits K L S)) :=
  M4aLocalCFT.HerbrandPair.ofAddAut (subgroupAddAut K L D σ _ (sUnits_stable K L D σ S hS)) (Nat.card (L ≃ₐ[K] L))
    (subgroupAddAut_pow_card K L D σ _ (sUnits_stable K L D σ S hS))

theorem finite_coker (S : Set (HeightOneSpectrum (𝓞 K))) [(sIdeles K L S ⊔ principalIdeles (𝓞 L) L).FiniteIndex] :
    Finite (Additive (IdeleClassGroup (𝓞 L) L) ⧸
      ((IdeleClassPair.classMap (R := 𝓞 L) (F := L)).comp (MonoidHom.toAdditive (sIdeles K L S).subtype)).range) := by

  have hmem : ∀ x : (AdeleRing (𝓞 L) L)ˣ, x ∈ sIdeles K L S ⊔ principalIdeles (𝓞 L) L →
      IdeleClassPair.classMap (Additive.ofMul x) ∈
        ((IdeleClassPair.classMap (R := 𝓞 L) (F := L)).comp (MonoidHom.toAdditive (sIdeles K L S).subtype)).range := by
    intro x hx
    obtain ⟨i, hi, p, hp, hip⟩ := Subgroup.mem_sup.mp hx
    refine ⟨Additive.ofMul ⟨i, hi⟩, ?_⟩
    show IdeleClassPair.classMap (Additive.ofMul i) = IdeleClassPair.classMap (Additive.ofMul x)
    rw [IdeleClassPair.classMap_apply, IdeleClassPair.classMap_apply]
    refine congrArg Additive.ofMul ?_
    rw [QuotientGroup.eq]
    show i⁻¹ * x ∈ principalIdeles (𝓞 L) L
    rw [← hip, inv_mul_cancel_left]
    exact hp

  let f : (AdeleRing (𝓞 L) L)ˣ ⧸ (sIdeles K L S ⊔ principalIdeles (𝓞 L) L) →
      Additive (IdeleClassGroup (𝓞 L) L) ⧸ ((IdeleClassPair.classMap (R := 𝓞 L) (F := L)).comp
        (MonoidHom.toAdditive (sIdeles K L S).subtype)).range :=
    Quotient.lift (fun x : (AdeleRing (𝓞 L) L)ˣ =>
        (QuotientAddGroup.mk (IdeleClassPair.classMap (Additive.ofMul x)) :
          Additive (IdeleClassGroup (𝓞 L) L) ⧸ ((IdeleClassPair.classMap (R := 𝓞 L) (F := L)).comp
            (MonoidHom.toAdditive (sIdeles K L S).subtype)).range))
      (fun a b hab => by
        have hab' : a⁻¹ * b ∈ sIdeles K L S ⊔ principalIdeles (𝓞 L) L := QuotientGroup.leftRel_apply.mp hab
        refine QuotientAddGroup.eq.mpr ?_
        have h := hmem _ hab'
        rwa [show Additive.ofMul (a⁻¹ * b) = -Additive.ofMul a + Additive.ofMul b from rfl, map_add, map_neg] at h)
  have hf : Function.Surjective f := by
    intro q
    induction q using QuotientAddGroup.induction_on with
    | H c =>
      obtain ⟨x, rfl⟩ := IdeleClassPair.classMap_surjective c
      exact ⟨QuotientGroup.mk (Additive.toMul x), rfl⟩
  exact Finite.of_surjective f hf

set_option maxSynthPendingDepth 3 in

theorem card_dvd_tateCard₀_classPair (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (S : Set (HeightOneSpectrum (𝓞 K))) (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S)
    [(sIdeles K L S ⊔ principalIdeles (𝓞 L) L).FiniteIndex] {N : ℕ}
    (hI : (sIdelePair K L D σ S hS).tateCard₀ = N * (sIdelePair K L D σ S hS).tateCard₁)
    (hU : (sUnitPair K L D σ S hS).tateCard₀ * Nat.card (L ≃ₐ[K] L) = N * (sUnitPair K L D σ S hS).tateCard₁)
    (hpos : (sUnitPair K L D σ S hS).tateCard₀ * (sIdelePair K L D σ S hS).tateCard₁ ≠ 0) :
    Nat.card (L ≃ₐ[K] L) ∣ (IdeleClassPair.classPair D σ).tateCard₀ := by
  let κ : Additive (sUnits K L S) →+ Additive (sIdeles K L S) :=
    MonoidHom.toAdditive (Subgroup.inclusion (inf_le_left : sUnits K L S ≤ sIdeles K L S))
  let φ : Additive (sIdeles K L S) →+ Additive (IdeleClassGroup (𝓞 L) L) :=
    (IdeleClassPair.classMap (R := 𝓞 L) (F := L)).comp (MonoidHom.toAdditive (sIdeles K L S).subtype)
  have hκ : Function.Injective κ := fun _ _ hxy =>
    Subgroup.inclusion_injective (inf_le_left : sUnits K L S ≤ sIdeles K L S) hxy
  have hex : κ.range = φ.ker := by
    ext x
    constructor
    · rintro ⟨u, rfl⟩
      have hu : ((Additive.toMul u : sUnits K L S) : (AdeleRing (𝓞 L) L)ˣ) ∈ principalIdeles (𝓞 L) L :=
        (Subgroup.mem_inf.mp (Additive.toMul u).2).2
      show IdeleClassPair.classMap (MonoidHom.toAdditive (sIdeles K L S).subtype (κ u)) = 0
      exact AddMonoidHom.mem_ker.mp
        ((IdeleClassPair.mem_ker_classMap (MonoidHom.toAdditive (sIdeles K L S).subtype (κ u))).mpr hu)
    · intro hx
      have hx0 : IdeleClassPair.classMap (MonoidHom.toAdditive (sIdeles K L S).subtype x) = 0 :=
        AddMonoidHom.mem_ker.mp hx
      have hx' : ((Additive.toMul x : sIdeles K L S) : (AdeleRing (𝓞 L) L)ˣ) ∈ principalIdeles (𝓞 L) L :=
        (IdeleClassPair.mem_ker_classMap _).mp (AddMonoidHom.mem_ker.mpr hx0)
      exact ⟨Additive.ofMul ⟨((Additive.toMul x : sIdeles K L S) : (AdeleRing (𝓞 L) L)ˣ),
        (Additive.toMul x : sIdeles K L S).2, hx'⟩, rfl⟩
  have hκσ : ∀ u, κ (subgroupAddAut K L D σ _ (sUnits_stable K L D σ S hS) u) = subgroupAddAut K L D σ _ hS (κ u) :=
    fun _ => rfl
  have hφσ : ∀ i, φ (subgroupAddAut K L D σ _ hS i) = IdeleClassPair.classAddAut D σ (φ i) := fun i => by
    show IdeleClassPair.classMap (MonoidHom.toAdditive (sIdeles K L S).subtype (subgroupAddAut K L D σ _ hS i)) =
      IdeleClassPair.classAddAut D σ (IdeleClassPair.classMap (MonoidHom.toAdditive (sIdeles K L S).subtype i))
    rw [subtype_subgroupAddAut, IdeleClassPair.classMap_equivariant]
  exact M4aHerbrand.FirstInequalityShape.dvd_tateCard₀_of_shape
    (subgroupAddAut K L D σ _ (sUnits_stable K L D σ S hS)) (subgroupAddAut K L D σ _ hS)
    (IdeleClassPair.classAddAut D σ)
    (subgroupAddAut_pow_card K L D σ _ (sUnits_stable K L D σ S hS)) (subgroupAddAut_pow_card K L D σ _ hS)
    (IdeleClassPair.classAddAut_pow_card D σ)
    κ φ hκ hκσ hφσ hex (finite_coker K L S) hI hU hpos

end M4aHerbrand.SIdele
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end Fold_SIdeles
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Fold_GenuineStability

set_option autoImplicit false

set_option synthInstance.maxHeartbeats 1600000
set_option maxSynthPendingDepth 3

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace GenuineStability
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand M4aHerbrand.Bridge P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.GenuineFiniteAction P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SIdele Filter Topology"

open scoped TensorProduct

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
variable (v : HeightOneSpectrum (𝓞 K))

attribute [local instance] moduleFinite_ringOfIntegers

section Factor

variable (ρ : Fib K L v ≃ₐ[v.adicCompletion K] Fib K L v)

abbrev perm : v.Extension (𝓞 L) → v.Extension (𝓞 L) :=
  AtomCycle.atomPerm (ρ : Fib K L v ≃+* Fib K L v)

def factorHom (w : v.Extension (𝓞 L)) : (w.1.adicCompletion L) →+* ((perm K L v ρ w).1.adicCompletion L) where
  toFun a := ρ (Pi.single w a) (perm K L v ρ w)
  map_one' := by
    have h := congrFun (AtomCycle.map_single (ρ : Fib K L v ≃+* Fib K L v) w) (perm K L v ρ w)
    rw [Pi.single_eq_same] at h
    exact h
  map_mul' a b := by
    show ρ (Pi.single w (a * b)) (perm K L v ρ w) = ρ (Pi.single w a) (perm K L v ρ w) * ρ (Pi.single w b) (perm K L v ρ w)
    rw [Pi.single_mul, map_mul, Pi.mul_apply]
  map_zero' := by
    show ρ (Pi.single w 0) (perm K L v ρ w) = 0
    rw [Pi.single_zero, map_zero, Pi.zero_apply]
  map_add' a b := by
    show ρ (Pi.single w (a + b)) (perm K L v ρ w) = ρ (Pi.single w a) (perm K L v ρ w) + ρ (Pi.single w b) (perm K L v ρ w)
    rw [Pi.single_add, map_add, Pi.add_apply]

theorem factorHom_apply (w : v.Extension (𝓞 L)) (a : w.1.adicCompletion L) :
    factorHom K L v ρ w a = ρ (Pi.single w a) (perm K L v ρ w) := rfl

theorem continuous_factorHom (w : v.Extension (𝓞 L)) : Continuous (factorHom K L v ρ w) :=
  IsModuleTopology.continuous_of_linearMap (AtomCycle.factorMap ρ w)

theorem v_factorHom_lt_one (w : v.Extension (𝓞 L)) {a : w.1.adicCompletion L} (ha : Valued.v a < 1) :
    Valued.v (factorHom K L v ρ w a) < 1 := by
  have ht : Tendsto (fun n : ℕ => a ^ n) atTop (𝓝 0) := Valued.tendsto_zero_pow_of_v_lt_one ha
  have ht' : Tendsto (fun n : ℕ => (factorHom K L v ρ w a) ^ n) atTop (𝓝 0) := by
    have h := ((continuous_factorHom K L v ρ w).tendsto 0).comp ht
    rw [map_zero] at h
    refine (tendsto_congr fun n => ?_).mp h
    rw [Function.comp_apply, map_pow]
  exact Rigidity.v_lt_one_of_tendsto_pow ht'

theorem one_lt_v_factorHom (w : v.Extension (𝓞 L)) {a : w.1.adicCompletion L} (ha : 1 < Valued.v a) :
    1 < Valued.v (factorHom K L v ρ w a) := by
  have ha0 : a ≠ 0 := by
    rintro rfl
    rw [map_zero] at ha
    exact absurd ha (not_lt.mpr zero_le')
  have hva : 0 < Valued.v a := zero_lt_iff.mpr ((map_ne_zero _).mpr ha0)
  have hlt : Valued.v a⁻¹ < 1 := by rw [map_inv₀, inv_lt_one₀ hva]; exact ha
  have h := v_factorHom_lt_one K L v ρ w hlt
  rw [map_inv₀, map_inv₀] at h
  have hφ0 : 0 < Valued.v (factorHom K L v ρ w a) := by
    rw [zero_lt_iff, map_ne_zero]
    exact (map_ne_zero (factorHom K L v ρ w)).mpr ha0
  rwa [inv_lt_one₀ hφ0] at h

theorem apply_perm (z : Fib K L v) (w : v.Extension (𝓞 L)) : ρ z (perm K L v ρ w) = factorHom K L v ρ w (z w) := by
  rw [factorHom_apply]
  conv_lhs => rw [← Finset.univ_sum_single z]
  rw [map_sum, Finset.sum_apply, Finset.sum_eq_single w]
  · intro w₁ _ hw₁
    exact AtomCycle.map_single_apply_of_ne (ρ : Fib K L v ≃+* Fib K L v) w₁ (z w₁)
      (fun h => hw₁ (AtomCycle.atomPerm_injective (ρ : Fib K L v ≃+* Fib K L v) h).symm)
  · intro h
    exact absurd (Finset.mem_univ w) h

end Factor
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Box

theorem v_apply_congr (z : Fib K L v) {w w' : v.Extension (𝓞 L)} (h : w = w') : Valued.v (z w) = Valued.v (z w') := by
  subst h
  rfl

theorem v_rho_eq_one (ρ : Fib K L v ≃ₐ[v.adicCompletion K] Fib K L v) (z : Fib K L v)
    (hz : ∀ w : v.Extension (𝓞 L), Valued.v (z w) = 1) (w' : v.Extension (𝓞 L)) : Valued.v (ρ z w') = 1 := by
  obtain ⟨w, rfl⟩ := (AtomCycle.atomPerm_bijective (ρ : Fib K L v ≃+* Fib K L v)).2 w'

  rw [show ρ z (AtomCycle.atomPerm (ρ : Fib K L v ≃+* Fib K L v) w) = factorHom K L v ρ w (z w) from apply_perm K L v ρ z w]

  have hback : ∀ b : (perm K L v ρ w).1.adicCompletion L,
      ρ (Pi.single w (z w)) (perm K L v ρ w) = b →
        Valued.v (z w) = Valued.v (factorHom K L v ρ.symm (perm K L v ρ w) b) := by
    intro b hb
    have hidx : perm K L v ρ.symm (perm K L v ρ w) = w :=
      AtomCycle.atomPerm_symm_atomPerm (ρ : Fib K L v ≃+* Fib K L v) w
    have h1 : Valued.v (z w) = Valued.v ((ρ.symm (ρ z)) w) := by rw [AlgEquiv.symm_apply_apply]
    rw [h1, ← v_apply_congr K L v (ρ.symm (ρ z)) hidx, apply_perm K L v ρ.symm (ρ z) (perm K L v ρ w),
      apply_perm K L v ρ z w, factorHom_apply K L v ρ, hb]
  rcases lt_trichotomy (Valued.v (factorHom K L v ρ w (z w))) 1 with hlt | heq | hgt
  · have h := v_factorHom_lt_one K L v ρ.symm (perm K L v ρ w) hlt
    rw [← hback (factorHom K L v ρ w (z w)) rfl, hz w] at h
    exact absurd h (lt_irrefl 1)
  · exact heq
  · have h := one_lt_v_factorHom K L v ρ.symm (perm K L v ρ w) hgt
    rw [← hback (factorHom K L v ρ w (z w)) rfl, hz w] at h
    exact absurd h (lt_irrefl 1)

theorem forall_v_rho_eq_one_iff (ρ : Fib K L v ≃ₐ[v.adicCompletion K] Fib K L v) (z : Fib K L v) :
    (∀ w : v.Extension (𝓞 L), Valued.v (ρ z w) = 1) ↔ ∀ w : v.Extension (𝓞 L), Valued.v (z w) = 1 :=
  ⟨fun h w => by
    have h' := v_rho_eq_one K L v ρ.symm (ρ z) h w
    rwa [AlgEquiv.symm_apply_apply] at h', fun h w => v_rho_eq_one K L v ρ z h w⟩

end Box
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Stability

theorem mem_sIdeles_iff_forall_fibre (S : Set (HeightOneSpectrum (𝓞 K))) (u : (AdeleRing (𝓞 L) L)ˣ) :
    u ∈ sIdeles K L S ↔ ∀ v : HeightOneSpectrum (𝓞 K), v ∉ S →
      ∀ w : v.Extension (𝓞 L), Valued.v (piV K L v (u : AdeleRing (𝓞 L) L).2 w) = 1 := by
  constructor
  · intro hu v hv w
    rw [piV_apply]
    exact hu w.1 (by rw [w.2]; exact hv)
  · intro h w hw
    exact h (w.under (𝓞 K)) hw ⟨w, rfl⟩

theorem mem_sIdeles_iff_of_snd_eq (S : Set (HeightOneSpectrum (𝓞 K))) (τ : L ≃ₐ[K] L) (u u' : (AdeleRing (𝓞 L) L)ˣ)
    (h : (u' : AdeleRing (𝓞 L) L).2 = actFin K L τ (u : AdeleRing (𝓞 L) L).2) :
    u ∈ sIdeles K L S ↔ u' ∈ sIdeles K L S := by
  rw [mem_sIdeles_iff_forall_fibre, mem_sIdeles_iff_forall_fibre]
  refine forall_congr' fun v => forall_congr' fun _ => ?_
  rw [h, piV_actFin]
  exact (forall_v_rho_eq_one_iff K L v (rhoV K L v τ) _).symm

end Stability
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end M4aHerbrand.GenuineStability
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end Fold_GenuineStability
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Fold_FinSIdeleNumeratorCore

set_option autoImplicit false

set_option synthInstance.maxHeartbeats 1600000
set_option maxSynthPendingDepth 3

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace FinSIdele
p2m_open "M4aHerbrand"

open NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum M4aLocalCFT M4aLocalCFT.HerbrandPair
p2m_open "M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.GenuineFiniteAction P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.GenuineStability P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle"
open M4aHerbrand.HerbrandPi

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

attribute [local instance] M4aHerbrand.Bridge.moduleFinite_ringOfIntegers

section Carrier

def finSIdeles (S : Set (HeightOneSpectrum (𝓞 K))) : Subgroup (FiniteAdeleRing (𝓞 L) L)ˣ where
  carrier := {x | ∀ w : HeightOneSpectrum (𝓞 L), w.under (𝓞 K) ∉ S →
    Valued.v (((x : (FiniteAdeleRing (𝓞 L) L)ˣ) : FiniteAdeleRing (𝓞 L) L) w) = 1}
  one_mem' := fun w _ => by
    show Valued.v ((1 : FiniteAdeleRing (𝓞 L) L) w) = 1
    exact map_one _
  mul_mem' := fun {x x'} hx hx' w hw => by
    show Valued.v (((x : FiniteAdeleRing (𝓞 L) L) w) * ((x' : FiniteAdeleRing (𝓞 L) L) w)) = 1
    rw [map_mul, hx w hw, hx' w hw, one_mul]
  inv_mem' := fun {x} hx w hw => by
    have h1 : ((x : FiniteAdeleRing (𝓞 L) L) w) * (((x⁻¹ : (FiniteAdeleRing (𝓞 L) L)ˣ) : FiniteAdeleRing (𝓞 L) L) w) = 1 := by
      show ((↑x * ↑x⁻¹ : FiniteAdeleRing (𝓞 L) L) w) = 1
      rw [Units.mul_inv]
      rfl
    have hv := congrArg Valued.v h1
    rw [map_mul, map_one, hx w hw, one_mul] at hv
    exact hv

omit [NumberField K] in
theorem mem_finSIdeles_iff (S : Set (HeightOneSpectrum (𝓞 K))) (x : (FiniteAdeleRing (𝓞 L) L)ˣ) :
    x ∈ finSIdeles K L S ↔ ∀ w : HeightOneSpectrum (𝓞 L), w.under (𝓞 K) ∉ S →
      Valued.v ((x : FiniteAdeleRing (𝓞 L) L) w) = 1 := Iff.rfl

theorem mem_finSIdeles_iff_forall_fibre (S : Set (HeightOneSpectrum (𝓞 K))) (x : (FiniteAdeleRing (𝓞 L) L)ˣ) :
    x ∈ finSIdeles K L S ↔ ∀ v : HeightOneSpectrum (𝓞 K), v ∉ S →
      ∀ w : v.Extension (𝓞 L), Valued.v (piV K L v (x : FiniteAdeleRing (𝓞 L) L) w) = 1 := by
  constructor
  · intro hx v hv w
    rw [piV_apply]
    exact hx w.1 (by rw [w.2]; exact hv)
  · intro h w hw
    exact h (w.under (𝓞 K)) hw ⟨w, rfl⟩

end Carrier
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Action

def finAct (τ : L ≃ₐ[K] L) : MulAut (FiniteAdeleRing (𝓞 L) L)ˣ := Units.mapEquiv (actFin K L τ).toMulEquiv

theorem coe_finAct (τ : L ≃ₐ[K] L) (x : (FiniteAdeleRing (𝓞 L) L)ˣ) :
    ((finAct K L τ x : (FiniteAdeleRing (𝓞 L) L)ˣ) : FiniteAdeleRing (𝓞 L) L) = actFin K L τ x := rfl

theorem mem_finSIdeles_iff_finAct_mem (S : Set (HeightOneSpectrum (𝓞 K))) (τ : L ≃ₐ[K] L) (x : (FiniteAdeleRing (𝓞 L) L)ˣ) :
    x ∈ finSIdeles K L S ↔ finAct K L τ x ∈ finSIdeles K L S := by
  rw [mem_finSIdeles_iff_forall_fibre, mem_finSIdeles_iff_forall_fibre]
  refine forall_congr' fun v => forall_congr' fun _ => ?_
  rw [coe_finAct, piV_actFin]
  exact (forall_v_rho_eq_one_iff K L v (rhoV K L v τ) _).symm

def finSMulAut (τ : L ≃ₐ[K] L) (S : Set (HeightOneSpectrum (𝓞 K))) : MulAut (finSIdeles K L S) :=
  SIdele.restrictMulAut (finAct K L τ) (finSIdeles K L S) (mem_finSIdeles_iff_finAct_mem K L S τ)

def finSAut (τ : L ≃ₐ[K] L) (S : Set (HeightOneSpectrum (𝓞 K))) : AddAut (Additive (finSIdeles K L S)) :=
  MulEquiv.toAdditive (finSMulAut K L τ S)

end Action
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
end M4aHerbrand.FinSIdele
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end Fold_FinSIdeleNumeratorCore
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Fold_Ours_FinSIdeleNumeratorCore

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace FinSIdele
p2m_open "M4aHerbrand"

open NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum M4aLocalCFT M4aLocalCFT.HerbrandPair
p2m_open "M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.GenuineFiniteAction P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdeleClassPair"
open scoped TensorProduct

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

theorem oneTensor_mul_apply (σ τ : L ≃ₐ[K] L) (t : (FiniteAdeleRing (𝓞 K) K) ⊗[K] L) :
    oneTensor K L (σ * τ) t = oneTensor K L σ (oneTensor K L τ t) := by
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | tmul x l => rfl
  | add a b ha hb => simp only [map_add, ha, hb]

theorem oneTensor_one_apply (t : (FiniteAdeleRing (𝓞 K) K) ⊗[K] L) : oneTensor K L 1 t = t := by
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | tmul x l => rfl
  | add a b ha hb => simp only [map_add, ha, hb]

theorem actFin_mul_apply (σ τ : L ≃ₐ[K] L) (y : FiniteAdeleRing (𝓞 L) L) :
    actFin K L (σ * τ) y = actFin K L σ (actFin K L τ y) := by
  obtain ⟨t, rfl⟩ := (teF K L).surjective y
  rw [actFin_teF, actFin_teF, actFin_teF, oneTensor_mul_apply]

theorem actFin_one_apply (y : FiniteAdeleRing (𝓞 L) L) : actFin K L 1 y = y := by
  obtain ⟨t, rfl⟩ := (teF K L).surjective y
  rw [actFin_teF, oneTensor_one_apply]

def finActHom : (L ≃ₐ[K] L) →* MulAut (FiniteAdeleRing (𝓞 L) L)ˣ where
  toFun := finAct K L
  map_one' := MulEquiv.ext fun x => Units.ext (by
    show ((finAct K L 1 x : (FiniteAdeleRing (𝓞 L) L)ˣ) : FiniteAdeleRing (𝓞 L) L) = x
    rw [coe_finAct, actFin_one_apply])
  map_mul' σ τ := MulEquiv.ext fun x => Units.ext (by
    show ((finAct K L (σ * τ) x : (FiniteAdeleRing (𝓞 L) L)ˣ) : FiniteAdeleRing (𝓞 L) L)
      = ((finAct K L σ (finAct K L τ x) : (FiniteAdeleRing (𝓞 L) L)ˣ) : FiniteAdeleRing (𝓞 L) L)
    rw [coe_finAct, coe_finAct, coe_finAct, actFin_mul_apply])

def finAddAut (τ : L ≃ₐ[K] L) : AddAut (Additive (FiniteAdeleRing (𝓞 L) L)ˣ) := MulEquiv.toAdditive (finActHom K L τ)

theorem finAddAut_pow (τ : L ≃ₐ[K] L) (i : ℕ) : finAddAut K L (τ ^ i) = finAddAut K L τ ^ i := by
  rw [finAddAut, finAddAut, map_pow, toAdditive_pow]

theorem finAddAut_pow_card (τ : L ≃ₐ[K] L) : finAddAut K L τ ^ Nat.card (L ≃ₐ[K] L) = 1 := by
  rw [← finAddAut_pow, pow_card_eq_one', finAddAut, map_one, toAdditive_one]

theorem subtype_finSAut (τ : L ≃ₐ[K] L) (S : Set (HeightOneSpectrum (𝓞 K))) (x : Additive (finSIdeles K L S)) :
    MonoidHom.toAdditive (finSIdeles K L S).subtype (finSAut K L τ S x)
      = finAddAut K L τ (MonoidHom.toAdditive (finSIdeles K L S).subtype x) := rfl

section Pair

variable (S : Finset (HeightOneSpectrum (𝓞 K))) (σ : L ≃ₐ[K] L)

theorem finSAut_pow_card : finSAut K L σ (↑S : Set (HeightOneSpectrum (𝓞 K))) ^ Nat.card (L ≃ₐ[K] L) = 1 :=
  SIdele.pow_eq_one_of_equivariant_injective _ _ (MonoidHom.toAdditive (finSIdeles K L ↑S).subtype)
    (subtype_finSAut K L σ ↑S) (fun _ _ hxy => (finSIdeles K L (↑S : Set (HeightOneSpectrum (𝓞 K)))).subtype_injective hxy)
    (finAddAut_pow_card K L σ)

def finSIdelePair : HerbrandPair (Additive (finSIdeles K L (↑S : Set (HeightOneSpectrum (𝓞 K))))) :=
  ofAddAut (finSAut K L σ ↑S) (Nat.card (L ≃ₐ[K] L)) (finSAut_pow_card K L S σ)

end Pair
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end M4aHerbrand.FinSIdele
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end Fold_Ours_FinSIdeleNumeratorCore
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Fold_FirstInequalityPos

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace FirstInequalityPos
p2m_open "M4aHerbrand"

open M4aLocalCFT M4aLocalCFT.HerbrandPair M4aHerbrand.FirstInequalityShape

section Middle

variable {A B C : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]

theorem tateCard₀_mid_ne_zero (T : HerbrandTriple A B C) (hP : T.P.tateCard₀ ≠ 0) (hR : T.R.tateCard₀ ≠ 0) :
    T.Q.tateCard₀ ≠ 0 := by
  haveI : Finite (T.P.derive.ker ⧸ T.P.norm.range.addSubgroupOf T.P.derive.ker) := Nat.finite_of_card_ne_zero hP
  haveI : Finite (T.R.derive.ker ⧸ T.R.norm.range.addSubgroupOf T.R.derive.ker) := Nat.finite_of_card_ne_zero hR
  have key := nat_card_eq_card_range_mul_card_ker T.inducedπ
  rw [← T.exact_at_middle] at key
  show Nat.card (T.Q.derive.ker ⧸ T.Q.norm.range.addSubgroupOf T.Q.derive.ker) ≠ 0
  rw [key]
  refine mul_ne_zero ?_ ?_
  · exact Nat.card_ne_zero.mpr ⟨⟨0⟩, inferInstance⟩
  · exact Nat.card_ne_zero.mpr ⟨⟨0⟩, Finite.of_surjective _ T.inducedι.rangeRestrict_surjective⟩

theorem tateCard₁_mid_ne_zero (T : HerbrandTriple A B C) (hP : T.P.tateCard₁ ≠ 0) (hR : T.R.tateCard₁ ≠ 0) :
    T.Q.tateCard₁ ≠ 0 :=
  tateCard₀_mid_ne_zero T.swap hP hR

end Middle
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Shape

variable {U I C : Type*} [AddCommGroup U] [AddCommGroup I] [AddCommGroup C]

theorem tateCard₁_ne_zero_of_shape (σU : AddAut U) (σI : AddAut I) (σC : AddAut C) {n : ℕ}
    (hU1 : σU ^ n = 1) (hI1 : σI ^ n = 1) (hC1 : σC ^ n = 1)
    (κ : U →+ I) (φ : I →+ C)
    (hκ : Function.Injective κ) (hκσ : ∀ u, κ (σU u) = σI (κ u)) (hφσ : ∀ i, φ (σI i) = σC (φ i))
    (hex : κ.range = φ.ker) (hfin : Finite (C ⧸ φ.range))
    (hpos : (ofAddAut σU n hU1).tateCard₀ * (ofAddAut σI n hI1).tateCard₁ ≠ 0) :
    (ofAddAut σC n hC1).tateCard₁ ≠ 0 := by

  have hs := range_stable σU σI κ hκσ
  have hs' := range_stable_symm σU σI κ hκσ
  let σQ : AddAut (I ⧸ κ.range) := quotAut σI κ.range hs hs'
  have hQ1 : σQ ^ n = 1 := quotAut_pow_eq_one σI κ.range hs hs' hI1
  have hmkσ : ∀ i, QuotientAddGroup.mk' κ.range (σI i) = σQ (QuotientAddGroup.mk' κ.range i) :=
    mk'_quotAut σI κ.range hs hs'

  let T₁ : HerbrandTriple U I (I ⧸ κ.range) :=
    { P := ofAddAut σU n hU1
      Q := ofAddAut σI n hI1
      R := ofAddAut σQ n hQ1
      ι := κ
      π := QuotientAddGroup.mk' κ.range
      ι_injective := hκ
      π_surjective := QuotientAddGroup.mk'_surjective _
      exact := (QuotientAddGroup.ker_mk' κ.range).symm
      derive_ι := derive_comm σU σI κ hκσ hU1 hI1
      norm_ι := norm_comm σU σI κ hκσ hU1 hI1
      derive_π := derive_comm σI σQ _ hmkσ hI1 hQ1
      norm_π := norm_comm σI σQ _ hmkσ hI1 hQ1 }
  have hR1 : T₁.R.tateCard₁ ≠ 0 :=
    tateCard₁_quot_ne_zero T₁ (left_ne_zero_of_mul hpos) (right_ne_zero_of_mul hpos)

  have hle : κ.range ≤ φ.ker := hex.le
  let φ' : I ⧸ κ.range →+ C := QuotientAddGroup.lift κ.range φ hle
  have hφ'mk : ∀ i, φ' (QuotientAddGroup.mk i) = φ i := fun i => QuotientAddGroup.lift_mk' κ.range hle i
  have hφ'inj : Function.Injective φ' := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    induction x using QuotientAddGroup.induction_on with
    | H i =>
      rw [hφ'mk] at hx
      have hi : i ∈ κ.range := by rw [hex]; exact hx
      exact (QuotientAddGroup.eq_zero_iff i).mpr hi
  have hφ'range : φ'.range = φ.range := by
    ext c
    constructor
    · rintro ⟨x, rfl⟩
      induction x using QuotientAddGroup.induction_on with
      | H i => exact ⟨i, (hφ'mk i).symm⟩
    · rintro ⟨i, rfl⟩
      exact ⟨QuotientAddGroup.mk i, hφ'mk i⟩
  have hφ'σ : ∀ x, φ' (σQ x) = σC (φ' x) := by
    intro x
    induction x using QuotientAddGroup.induction_on with
    | H i =>
      show φ' (quotAut σI κ.range hs hs' (QuotientAddGroup.mk i)) = σC (φ' (QuotientAddGroup.mk i))
      rw [quotAut_mk, hφ'mk, hφ'mk, hφσ]

  have ht := range_stable σI σC φ hφσ
  have ht' := range_stable_symm σI σC φ hφσ
  let σR : AddAut (C ⧸ φ.range) := quotAut σC φ.range ht ht'
  have hRn : σR ^ n = 1 := quotAut_pow_eq_one σC φ.range ht ht' hC1
  have hmkσ' : ∀ c, QuotientAddGroup.mk' φ.range (σC c) = σR (QuotientAddGroup.mk' φ.range c) :=
    mk'_quotAut σC φ.range ht ht'

  let T₂ : HerbrandTriple (I ⧸ κ.range) C (C ⧸ φ.range) :=
    { P := ofAddAut σQ n hQ1
      Q := ofAddAut σC n hC1
      R := ofAddAut σR n hRn
      ι := φ'
      π := QuotientAddGroup.mk' φ.range
      ι_injective := hφ'inj
      π_surjective := QuotientAddGroup.mk'_surjective _
      exact := by rw [hφ'range]; exact (QuotientAddGroup.ker_mk' φ.range).symm
      derive_ι := derive_comm σQ σC φ' hφ'σ hQ1 hC1
      norm_ι := norm_comm σQ σC φ' hφ'σ hQ1 hC1
      derive_π := derive_comm σC σR _ hmkσ' hC1 hRn
      norm_π := norm_comm σC σR _ hmkσ' hC1 hRn }
  haveI := hfin

  have hR2 : T₂.R.tateCard₁ ≠ 0 := by
    show Nat.card (T₂.R.norm.ker ⧸ T₂.R.derive.range.addSubgroupOf T₂.R.norm.ker) ≠ 0
    exact Nat.card_ne_zero.mpr ⟨⟨0⟩, inferInstance⟩
  exact tateCard₁_mid_ne_zero T₂ hR1 hR2

theorem tateCard₀_ne_zero_of_shape (σU : AddAut U) (σI : AddAut I) (σC : AddAut C) {n : ℕ} (hn : n ≠ 0)
    (hU1 : σU ^ n = 1) (hI1 : σI ^ n = 1) (hC1 : σC ^ n = 1)
    (κ : U →+ I) (φ : I →+ C)
    (hκ : Function.Injective κ) (hκσ : ∀ u, κ (σU u) = σI (κ u)) (hφσ : ∀ i, φ (σI i) = σC (φ i))
    (hex : κ.range = φ.ker) (hfin : Finite (C ⧸ φ.range)) {N : ℕ}
    (hI : (ofAddAut σI n hI1).tateCard₀ = N * (ofAddAut σI n hI1).tateCard₁)
    (hU : (ofAddAut σU n hU1).tateCard₀ * n = N * (ofAddAut σU n hU1).tateCard₁)
    (hpos : (ofAddAut σU n hU1).tateCard₀ * (ofAddAut σI n hI1).tateCard₁ ≠ 0) :
    (ofAddAut σC n hC1).tateCard₀ ≠ 0 := by
  rw [tateCard₀_eq_of_shape σU σI σC hU1 hI1 hC1 κ φ hκ hκσ hφσ hex hfin hI hU hpos]
  exact mul_ne_zero hn (tateCard₁_ne_zero_of_shape σU σI σC hU1 hI1 hC1 κ φ hκ hκσ hφσ hex hfin hpos)

end Shape
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Idele

p2m_open "NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SIdele"

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

set_option maxSynthPendingDepth 3 in

theorem tateCard₀_classPair_ne_zero (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (S : Set (HeightOneSpectrum (𝓞 K))) (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S)
    [(sIdeles K L S ⊔ principalIdeles (𝓞 L) L).FiniteIndex] {N : ℕ}
    (hI : (sIdelePair K L D σ S hS).tateCard₀ = N * (sIdelePair K L D σ S hS).tateCard₁)
    (hU : (sUnitPair K L D σ S hS).tateCard₀ * Nat.card (L ≃ₐ[K] L) = N * (sUnitPair K L D σ S hS).tateCard₁)
    (hpos : (sUnitPair K L D σ S hS).tateCard₀ * (sIdelePair K L D σ S hS).tateCard₁ ≠ 0) :
    (IdeleClassPair.classPair D σ).tateCard₀ ≠ 0 := by
  let κ : Additive (sUnits K L S) →+ Additive (sIdeles K L S) :=
    MonoidHom.toAdditive (Subgroup.inclusion (inf_le_left : sUnits K L S ≤ sIdeles K L S))
  let φ : Additive (sIdeles K L S) →+ Additive (IdeleClassGroup (𝓞 L) L) :=
    (IdeleClassPair.classMap (R := 𝓞 L) (F := L)).comp (MonoidHom.toAdditive (sIdeles K L S).subtype)
  have hκ : Function.Injective κ := fun _ _ hxy =>
    Subgroup.inclusion_injective (inf_le_left : sUnits K L S ≤ sIdeles K L S) hxy
  have hex : κ.range = φ.ker := by
    ext x
    constructor
    · rintro ⟨u, rfl⟩
      have hu : ((Additive.toMul u : sUnits K L S) : (AdeleRing (𝓞 L) L)ˣ) ∈ principalIdeles (𝓞 L) L :=
        (Subgroup.mem_inf.mp (Additive.toMul u).2).2
      show IdeleClassPair.classMap (MonoidHom.toAdditive (sIdeles K L S).subtype (κ u)) = 0
      exact AddMonoidHom.mem_ker.mp
        ((IdeleClassPair.mem_ker_classMap (MonoidHom.toAdditive (sIdeles K L S).subtype (κ u))).mpr hu)
    · intro hx
      have hx0 : IdeleClassPair.classMap (MonoidHom.toAdditive (sIdeles K L S).subtype x) = 0 :=
        AddMonoidHom.mem_ker.mp hx
      have hx' : ((Additive.toMul x : sIdeles K L S) : (AdeleRing (𝓞 L) L)ˣ) ∈ principalIdeles (𝓞 L) L :=
        (IdeleClassPair.mem_ker_classMap _).mp (AddMonoidHom.mem_ker.mpr hx0)
      exact ⟨Additive.ofMul ⟨((Additive.toMul x : sIdeles K L S) : (AdeleRing (𝓞 L) L)ˣ),
        (Additive.toMul x : sIdeles K L S).2, hx'⟩, rfl⟩
  have hκσ : ∀ u, κ (subgroupAddAut K L D σ _ (sUnits_stable K L D σ S hS) u) = subgroupAddAut K L D σ _ hS (κ u) :=
    fun _ => rfl
  have hφσ : ∀ i, φ (subgroupAddAut K L D σ _ hS i) = IdeleClassPair.classAddAut D σ (φ i) := fun i => by
    show IdeleClassPair.classMap (MonoidHom.toAdditive (sIdeles K L S).subtype (subgroupAddAut K L D σ _ hS i)) =
      IdeleClassPair.classAddAut D σ (IdeleClassPair.classMap (MonoidHom.toAdditive (sIdeles K L S).subtype i))
    rw [subtype_subgroupAddAut, IdeleClassPair.classMap_equivariant]
  exact tateCard₀_ne_zero_of_shape
    (subgroupAddAut K L D σ _ (sUnits_stable K L D σ S hS)) (subgroupAddAut K L D σ _ hS)
    (IdeleClassPair.classAddAut D σ) (Nat.card_pos.ne')
    (subgroupAddAut_pow_card K L D σ _ (sUnits_stable K L D σ S hS)) (subgroupAddAut_pow_card K L D σ _ hS)
    (IdeleClassPair.classAddAut_pow_card D σ)
    κ φ hκ hκσ hφσ hex (finite_coker K L S) hI hU hpos

set_option maxSynthPendingDepth 3 in

theorem tateCard₀_classPair_ne_zero_and_card_dvd (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (S : Set (HeightOneSpectrum (𝓞 K))) (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S)
    [(sIdeles K L S ⊔ principalIdeles (𝓞 L) L).FiniteIndex] {N : ℕ}
    (hI : (sIdelePair K L D σ S hS).tateCard₀ = N * (sIdelePair K L D σ S hS).tateCard₁)
    (hU : (sUnitPair K L D σ S hS).tateCard₀ * Nat.card (L ≃ₐ[K] L) = N * (sUnitPair K L D σ S hS).tateCard₁)
    (hpos : (sUnitPair K L D σ S hS).tateCard₀ * (sIdelePair K L D σ S hS).tateCard₁ ≠ 0) :
    (IdeleClassPair.classPair D σ).tateCard₀ ≠ 0 ∧ Nat.card (L ≃ₐ[K] L) ∣ (IdeleClassPair.classPair D σ).tateCard₀ :=
  ⟨tateCard₀_classPair_ne_zero K L D σ S hS hI hU hpos, card_dvd_tateCard₀_classPair K L D σ S hS hI hU hpos⟩

end Idele
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end M4aHerbrand.FirstInequalityPos
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Battery
end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section ed19Prints
set_option pp.deepTerms true in
#check @M4aHerbrand.FirstInequalityPos.tateCard₁_ne_zero_of_shape
set_option pp.deepTerms true in
#check @M4aHerbrand.FirstInequalityPos.tateCard₀_classPair_ne_zero_and_card_dvd
end ed19Prints
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end Fold_FirstInequalityPos
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Fold_GaloisTensorNorm

set_option autoImplicit false

open scoped TensorProduct

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace GaloisTensor
p2m_open "M4aHerbrand"

section Split

variable (K L : Type*) [Field K] [Field L] [Algebra K L] [FiniteDimensional K L] [IsGalois K L]

noncomputable def splitHom : L ⊗[K] L →ₐ[L] ((L ≃ₐ[K] L) → L) :=
  Algebra.TensorProduct.lift (Algebra.ofId L ((L ≃ₐ[K] L) → L))
    (Pi.algHom (R := K) (A := fun _ : L ≃ₐ[K] L => L) fun σ : L ≃ₐ[K] L => (σ : L →ₐ[K] L))
    (fun _ _ => Commute.all _ _)

omit [FiniteDimensional K L] [IsGalois K L] in
theorem splitHom_tmul (l m : L) : splitHom K L (l ⊗ₜ m) = fun σ : L ≃ₐ[K] L => l * σ m := by
  ext σ
  simp [splitHom, Algebra.ofId_apply]

omit [IsGalois K L] in
set_option maxHeartbeats 4000000 in
theorem splitHom_surjective : Function.Surjective (splitHom K L) := by
  classical
  let e := Module.Free.chooseBasis K L

  have hq : Submodule.span L (Set.range fun k (j : L ≃ₐ[K] L) ↦ j (e k)) = ⊤ := by
    apply span_flip_eq_top_iff_linearIndependent.mpr <|
      ((linearIndependent_algHom_toLinearMap K L L).comp _
        (algEquivEquivAlgHom K L).injective).map' _ (e.constr L).symm.ker
  have hr : (⊤ : Submodule L ((L ≃ₐ[K] L) → L)) ≤ LinearMap.range (splitHom K L).toLinearMap := by
    rw [← hq, Submodule.span_le]
    rintro _ ⟨k, rfl⟩
    refine ⟨(1 : L) ⊗ₜ e k, ?_⟩
    rw [AlgHom.toLinearMap_apply, splitHom_tmul]
    ext σ
    exact one_mul _
  intro v
  obtain ⟨x, hx⟩ := hr (Submodule.mem_top : v ∈ ⊤)
  exact ⟨x, hx⟩

theorem splitHom_bijective : Function.Bijective (splitHom K L) := by
  classical
  refine ⟨?_, splitHom_surjective K L⟩
  let e := Module.Free.chooseBasis K L
  haveI : FiniteDimensional L (L ⊗[K] L) := Module.Finite.of_basis (Algebra.TensorProduct.basis L e)
  have hdim : Module.finrank L (L ⊗[K] L) = Module.finrank L ((L ≃ₐ[K] L) → L) := by
    rw [Module.finrank_eq_card_basis (Algebra.TensorProduct.basis L e), Module.finrank_fintype_fun_eq_card,
      ← Module.finrank_eq_card_basis e, ← Nat.card_eq_fintype_card, IsGalois.card_aut_eq_finrank]
  have h := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim
    (f := (splitHom K L).toLinearMap)).mpr (splitHom_surjective K L)
  exact h

private noncomputable def _root_.M4aHerbrand.GaloisTensor.splitEquiv : L ⊗[K] L ≃ₐ[L] ((L ≃ₐ[K] L) → L) :=
  AlgEquiv.ofBijective (splitHom K L) (splitHom_bijective K L)

p2m_export "M4aHerbrand.GaloisTensor" "splitEquiv"
theorem splitEquiv_tmul (l m : L) : splitEquiv K L (l ⊗ₜ m) = fun σ : L ≃ₐ[K] L => l * σ m := by
  rw [splitEquiv, AlgEquiv.coe_ofBijective, splitHom_tmul]

end Split
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section SplitOver

variable (K L : Type*) [Field K] [Field L] [Algebra K L] [FiniteDimensional K L] [IsGalois K L]
variable (C : Type*) [CommRing C] [Algebra K C] [Algebra L C] [IsScalarTower K L C]

open Classical in

noncomputable def splitEquivOver : C ⊗[K] L ≃ₐ[C] ((L ≃ₐ[K] L) → C) :=
  (Algebra.TensorProduct.cancelBaseChange K L C C L).symm.trans <|
    (Algebra.TensorProduct.congr (AlgEquiv.refl : C ≃ₐ[C] C) (splitEquiv K L)).trans <|
      (Algebra.TensorProduct.piRight L C C (fun _ : L ≃ₐ[K] L => L)).trans <|
        AlgEquiv.piCongrRight fun _ => Algebra.TensorProduct.rid L C C

theorem splitEquivOver_tmul (c : C) (m : L) :
    splitEquivOver K L C (c ⊗ₜ m) = fun σ : L ≃ₐ[K] L => c * algebraMap L C (σ m) := by
  classical
  ext σ
  simp [splitEquivOver, Algebra.TensorProduct.cancelBaseChange_symm_tmul, splitEquiv_tmul,
    Algebra.TensorProduct.rid_tmul, Algebra.smul_def, mul_comm]

end SplitOver
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section NormPi

theorem norm_pi {ι : Type*} [Fintype ι] (C : Type*) [CommRing C] (c : ι → C) :
    Algebra.norm C c = ∏ i, c i := by
  classical
  rw [Algebra.norm_apply]
  have h : (Algebra.lmul C (ι → C) c : (ι → C) →ₗ[C] (ι → C)) =
      LinearMap.pi (fun i => (Algebra.lmul C C (c i) : C →ₗ[C] C).comp (LinearMap.proj i)) := by
    apply LinearMap.ext
    intro v
    funext i
    rfl
  rw [h, LinearMap.det_pi]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [← Algebra.norm_apply, Algebra.norm_self, MonoidHom.id_apply]

end NormPi
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section NormBaseChange

variable {A S : Type*} [CommRing A] [CommRing S] [Algebra A S] {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem norm_one_tmul (b : Module.Basis ι A S) (A' : Type*) [CommRing A'] [Algebra A A'] (y : S) :
    Algebra.norm A' ((1 : A') ⊗ₜ[A] y) = algebraMap A A' (Algebra.norm A y) := by
  rw [Algebra.norm_eq_matrix_det (Algebra.TensorProduct.basis A' b), Algebra.norm_eq_matrix_det b,
    RingHom.map_det, RingHom.mapMatrix_apply, Algebra.leftMulMatrix_apply, Algebra.leftMulMatrix_apply]
  congr 1
  have h : (Algebra.lmul A' (A' ⊗[A] S) ((1 : A') ⊗ₜ[A] y) : A' ⊗[A] S →ₗ[A'] A' ⊗[A] S) =
      (Algebra.lmul A S y : S →ₗ[A] S).baseChange A' := by
    apply TensorProduct.AlgebraTensorModule.ext
    intro a s
    simp [LinearMap.baseChange_tmul, Algebra.TensorProduct.tmul_mul_tmul]
  rw [h, LinearMap.toMatrix_baseChange]

end NormBaseChange
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section NormProd

variable (K L : Type*) [Field K] [Field L] [Algebra K L] [FiniteDimensional K L] [IsGalois K L]
variable (A : Type*) [CommRing A] [Algebra K A]

noncomputable local instance instAlgebraRight : Algebra L (A ⊗[K] L) := Algebra.TensorProduct.rightAlgebra

local instance instIsScalarTowerRight : IsScalarTower K L (A ⊗[K] L) :=
  IsScalarTower.of_algebraMap_eq fun k => by
    show algebraMap K (A ⊗[K] L) k = (1 : A) ⊗ₜ[K] algebraMap K L k
    rw [Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one,
      TensorProduct.smul_tmul]

omit [FiniteDimensional K L] [IsGalois K L] in
theorem algebraMap_right_apply (m : L) : algebraMap L (A ⊗[K] L) m = (1 : A) ⊗ₜ[K] m := rfl

noncomputable def conjSplit : (A ⊗[K] L) ⊗[A] (A ⊗[K] L) ≃ₐ[A ⊗[K] L] ((L ≃ₐ[K] L) → A ⊗[K] L) :=
  (Algebra.TensorProduct.cancelBaseChange K A (A ⊗[K] L) (A ⊗[K] L) L).trans (splitEquivOver K L (A ⊗[K] L))

theorem conjSplit_one_tmul (y : A ⊗[K] L) :
    conjSplit K L A ((1 : A ⊗[K] L) ⊗ₜ[A] y) = fun σ : L ≃ₐ[K] L => actT K L A σ y := by
  induction y using TensorProduct.induction_on with
  | zero => funext σ; simp
  | tmul a m =>
      funext σ
      simp only [conjSplit, AlgEquiv.trans_apply, Algebra.TensorProduct.cancelBaseChange_tmul, splitEquivOver_tmul,
        algebraMap_right_apply, actT_tmul, Algebra.smul_def, Algebra.TensorProduct.algebraMap_apply,
        Algebra.algebraMap_self, RingHom.id_apply, mul_one, Algebra.TensorProduct.tmul_mul_tmul, one_mul]
  | add y z hy hz =>
      rw [TensorProduct.tmul_add, map_add, hy, hz]
      funext σ
      simp

theorem algebraMap_norm_eq_prod_actT (y : A ⊗[K] L) :
    algebraMap A (A ⊗[K] L) (Algebra.norm A y) = ∏ σ : L ≃ₐ[K] L, actT K L A σ y := by
  classical
  let e := Module.Free.chooseBasis K L
  rw [← norm_one_tmul (Algebra.TensorProduct.basis A e) (A ⊗[K] L) y,
    ← Algebra.norm_eq_of_algEquiv (conjSplit K L A) ((1 : A ⊗[K] L) ⊗ₜ[A] y), conjSplit_one_tmul, norm_pi]

variable {C : Type*} [CommRing C] [Algebra A C]

theorem algebraMap_norm_eq_prod_actOf (te : A ⊗[K] L ≃ₐ[A] C) (c : C) :
    algebraMap A C (Algebra.norm A c) = ∏ σ : L ≃ₐ[K] L, actOf K L A te σ c := by
  have h := congrArg te (algebraMap_norm_eq_prod_actT K L A (te.symm c))
  rw [AlgEquiv.commutes, Algebra.norm_eq_of_algEquiv, map_prod] at h
  simpa only [actOf_apply] using h

theorem prod_map_actOf_units (te : A ⊗[K] L ≃ₐ[A] C) (u : Cˣ) :
    ∏ σ : L ≃ₐ[K] L, Units.map (actOf K L A te σ : C →* C) u =
      Units.map (algebraMap A C : A →* C) (Units.map (Algebra.norm A : C →* A) u) := by
  ext
  push_cast
  exact (algebraMap_norm_eq_prod_actOf K L A te (u : C)).symm

end NormProd
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end M4aHerbrand.GaloisTensor
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end Fold_GaloisTensorNorm
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Fold_GenuineArchAction

set_option autoImplicit false

set_option synthInstance.maxHeartbeats 1600000
set_option maxSynthPendingDepth 3

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace GenuineArchAction
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand M4aHerbrand.Bridge P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.GenuineFiniteAction"
open scoped TensorProduct

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

attribute [local instance] M4aHerbrand.Bridge.moduleFinite_ringOfIntegers

abbrev teInf : ((InfiniteAdeleRing K) ⊗[K] L) ≃+* InfiniteAdeleRing L :=
  (M4aHerbrand.ArchSemilocal.genuineInfinitePlaceData (K := K) (L := L)).baseChangeRingEquiv

abbrev oneTensorInf (τ : L ≃ₐ[K] L) : ((InfiniteAdeleRing K) ⊗[K] L) ≃+* ((InfiniteAdeleRing K) ⊗[K] L) :=
  (Algebra.TensorProduct.congr (AlgEquiv.refl : InfiniteAdeleRing K ≃ₐ[K] InfiniteAdeleRing K) τ).toRingEquiv

def actInf (τ : L ≃ₐ[K] L) : InfiniteAdeleRing L ≃+* InfiniteAdeleRing L :=
  (teInf K L).symm.trans ((oneTensorInf K L τ).trans (teInf K L))

theorem genuineTensorEquiv_fst (z : (AdeleRing (𝓞 K) K) ⊗[K] L) :
    (letI := (genuineβ K L).toAlgebra; (genuineTensorEquiv K L z).1) =
      teInf K L ((prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L z).1) := rfl

omit [NumberField L] in
theorem prodTensorAlgEquiv_fst_actT (τ : L ≃ₐ[K] L) (y : (AdeleRing (𝓞 K) K) ⊗[K] L) :
    (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L
        (GaloisTensor.actT K L (AdeleRing (𝓞 K) K) τ y)).1 =
      oneTensorInf K L τ (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L y).1 := by

  have h0 : (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L)
      (0 : (AdeleRing (𝓞 K) K) ⊗[K] L) = 0 := map_zero _
  have hadd' : ∀ c d : (AdeleRing (𝓞 K) K) ⊗[K] L,
      (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L) (c + d) =
        (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L) c +
          (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L) d := fun c d => map_add _ c d
  induction y using TensorProduct.induction_on with
  | zero => rw [map_zero, h0, Prod.fst_zero, map_zero]
  | tmul p l =>
    rw [GaloisTensor.actT_tmul]
    exact (congrArg Prod.fst (prodTensorAlgEquiv_tmul K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L p (τ l))).trans
      (congrArg (fun q : ((InfiniteAdeleRing K) ⊗[K] L) × ((FiniteAdeleRing (𝓞 K) K) ⊗[K] L) => oneTensorInf K L τ q.1)
        (prodTensorAlgEquiv_tmul K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L p l)).symm
  | add a b ha hb => rw [map_add, hadd', hadd', Prod.fst_add, Prod.fst_add, ha, hb, map_add]

theorem fst_actOf (τ : L ≃ₐ[K] L) (z : AdeleRing (𝓞 L) L) :
    (letI := (genuineβ K L).toAlgebra;
      (GaloisTensor.actOf K L (AdeleRing (𝓞 K) K) (genuineTensorEquiv K L) τ z).1) = actInf K L τ z.1 := by
  letI := (genuineβ K L).toAlgebra
  have hS : (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L
      ((genuineTensorEquiv K L).symm z)).1 = (teInf K L).symm z.1 := by
    have h := (prodTensorAlgEquiv K (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K) L).toRingEquiv.apply_symm_apply
      ((RingEquiv.prodCongr (teInf K L) (teF K L)).symm z)
    exact congrArg Prod.fst h
  rw [GaloisTensor.actOf_apply, genuineTensorEquiv_fst, prodTensorAlgEquiv_fst_actT, hS]
  rfl

end M4aHerbrand.GenuineArchAction
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end Fold_GenuineArchAction
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Fold_Hilbert90Idele

noncomputable section

p2m_open "NumberField M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand groupCohomology"

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace Hilbert90Idele
p2m_open "M4aHerbrand"

variable {K L : Type*} [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

abbrev ιL : Lˣ →* (AdeleRing (𝓞 L) L)ˣ :=
  Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L)

theorem ιL_injective : Function.Injective (ιL : Lˣ →* (AdeleRing (𝓞 L) L)ˣ) :=
  Units.map_injective (NumberField.AdeleRing.algebraMap_injective (𝓞 L) L)

omit [NumberField K] in

theorem unitsAct_ιL (D : IdeleGaloisDescent (𝓞 L) K L) (τ : L ≃ₐ[K] L) (x : Lˣ) :
    D.unitsAct τ (ιL x) = ιL (Units.map (τ : L →* L) x) :=
  Units.ext (D.compat τ x)

theorem ideleClass_h90 (D : IdeleGaloisDescent (𝓞 L) K L)
    (β : AdeleRing (𝓞 K) K →+* AdeleRing (𝓞 L) L)
    (hfix : ∀ u : (AdeleRing (𝓞 L) L)ˣ, (∀ τ : L ≃ₐ[K] L, D.unitsAct τ u = u) ↔ u ∈ (Units.map β.toMonoidHom).range) :
    ∀ u : (AdeleRing (𝓞 L) L)ˣ, (∀ τ : L ≃ₐ[K] L, (D.unitsAct τ u)⁻¹ * u ∈ principalIdeles (𝓞 L) L) →
      u ∈ (Units.map β.toMonoidHom).range ⊔ principalIdeles (𝓞 L) L := by
  intro u hall

  let ℓ : (L ≃ₐ[K] L) → Lˣ := fun τ => (hall τ).choose
  have hℓ : ∀ τ, ιL (ℓ τ) = (D.unitsAct τ u)⁻¹ * u := fun τ => (hall τ).choose_spec

  have hcoc : IsMulCocycle₁ ℓ := by
    intro σ τ
    apply ιL_injective
    rw [AlgEquiv.smul_units_def, map_mul, ← unitsAct_ιL D σ, hℓ σ, hℓ τ, hℓ (σ * τ),
      map_mul D.unitsAct, MulAut.mul_apply, map_mul, map_inv]

    rw [mul_assoc, mul_inv_cancel_left]

  obtain ⟨b, hb⟩ := isMulCoboundary₁_of_isMulCocycle₁_of_aut_to_units ℓ hcoc

  have hfixed : ∀ τ, D.unitsAct τ (u * ιL b) = u * ιL b := fun τ => by
    have : ιL (τ • b) = (D.unitsAct τ u)⁻¹ * u * ιL b := by
      rw [div_eq_iff_eq_mul.mp (hb τ), map_mul, hℓ τ]
    rw [map_mul, unitsAct_ιL D τ, ← AlgEquiv.smul_units_def, this, mul_comm u (ιL b),
      ← mul_assoc, ← mul_assoc, mul_inv_cancel, one_mul, mul_comm]

  have hrange := (hfix (u * ιL b)).mp hfixed
  have : u = (u * ιL b) * (ιL b)⁻¹ := by rw [mul_inv_cancel_right]
  rw [this]
  exact Subgroup.mul_mem_sup hrange (Subgroup.inv_mem _ ⟨b, rfl⟩)

end M4aHerbrand.Hilbert90Idele
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Battery
open M4aHerbrand.Hilbert90Idele
end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section ed19Prints
open M4aHerbrand.Hilbert90Idele
set_option pp.deepTerms true in
set_option pp.funBinderTypes true in
#check @ideleClass_h90
end ed19Prints
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end Fold_Hilbert90Idele
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Fold_LocalDegreeProd

set_option autoImplicit false

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace LocalDegree
p2m_open "M4aHerbrand"

open NumberField IsDedekindDomain

variable (K L : Type*) [Field K] [Field L] [Algebra K L]

noncomputable def finSplit (v : HeightOneSpectrum (𝓞 K)) : ℕ :=
  Nat.card {w : HeightOneSpectrum (𝓞 L) // w.under (𝓞 K) = v}

noncomputable def infSplit (v : InfinitePlace K) : ℕ :=
  Nat.card {w : InfinitePlace L // InfinitePlace.comap w (algebraMap K L) = v}

variable [NumberField K]

noncomputable def localDegreeProd (S : Finset (HeightOneSpectrum (𝓞 K))) : ℕ :=
  (∏ v ∈ S, Nat.card (L ≃ₐ[K] L) / finSplit K L v) * ∏ v : InfinitePlace K, Nat.card (L ≃ₐ[K] L) / infSplit K L v

theorem localDegreeProd_def (S : Finset (HeightOneSpectrum (𝓞 K))) :
    localDegreeProd K L S =
      (∏ v ∈ S, Nat.card (L ≃ₐ[K] L) / finSplit K L v) * ∏ v : InfinitePlace K, Nat.card (L ≃ₐ[K] L) / infSplit K L v :=
  rfl

end M4aHerbrand.LocalDegree
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Battery
open M4aHerbrand.LocalDegree
end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section ed19Prints
open M4aHerbrand.LocalDegree
set_option pp.deepTerms true in
set_option pp.funBinderTypes true in
#check @localDegreeProd
end ed19Prints
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end Fold_LocalDegreeProd
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

section Fold_NormCosetIndex

set_option autoImplicit false

open NumberField

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace NormCoset
p2m_open "M4aHerbrand"

noncomputable section

variable {K L : Type*} [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

namespace Descent

variable (D : IdeleGaloisDescent (𝓞 L) K L)

omit [NumberField K] in
theorem classAct_mk (g : L ≃ₐ[K] L) (u : (AdeleRing (𝓞 L) L)ˣ) :
    D.classAct g (QuotientGroup.mk u) = QuotientGroup.mk (D.unitsAct g u) := rfl

omit [NumberField K] in
theorem unitsAct_algebraMap (g : L ≃ₐ[K] L) (x : Lˣ) :
    D.unitsAct g (Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) x) =
      Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) (Units.map (g : L →* L) x) :=
  Units.ext (D.compat g x)

omit [NumberField K] in
theorem classAct_one (c : IdeleClassGroup (𝓞 L) L) : D.classAct 1 c = c := by
  induction c using QuotientGroup.induction_on with
  | H u => rw [classAct_mk, map_one]; rfl

omit [NumberField K] in
theorem classAct_mul (g h : L ≃ₐ[K] L) (c : IdeleClassGroup (𝓞 L) L) :
    D.classAct (g * h) c = D.classAct g (D.classAct h c) := by
  induction c using QuotientGroup.induction_on with
  | H u => rw [classAct_mk, classAct_mk, classAct_mk, map_mul]; rfl

theorem classAct_eq_self_of_generator (σ : L ≃ₐ[K] L) (hσ : ∀ τ, τ ∈ Subgroup.zpowers σ)
    (c : IdeleClassGroup (𝓞 L) L) (hc : D.classAct σ c = c) (τ : L ≃ₐ[K] L) : D.classAct τ c = c := by
  have hτ : τ ∈ Submonoid.powers σ := mem_powers_iff_mem_zpowers.mpr (hσ τ)
  obtain ⟨n, rfl⟩ := (Submonoid.mem_powers_iff _ _).mp hτ
  clear hτ
  induction n with
  | zero => rw [pow_zero, classAct_one]
  | succ n ih => rw [pow_succ, classAct_mul, hc, ih]

theorem ideleClassNorm_mk (u : (AdeleRing (𝓞 L) L)ˣ) :
    ideleClassNorm D (QuotientGroup.mk u) = QuotientGroup.mk (∏ τ : L ≃ₐ[K] L, D.unitsAct τ u) := by
  classical
  have h : ∀ s : Finset (L ≃ₐ[K] L), (∏ τ ∈ s, D.classAct τ (QuotientGroup.mk u)) =
      (QuotientGroup.mk (∏ τ ∈ s, D.unitsAct τ u) : IdeleClassGroup (𝓞 L) L) := fun s => by
    induction s using Finset.induction_on with
    | empty => rw [Finset.prod_empty, Finset.prod_empty]; rfl
    | insert τ s hτs ih => rw [Finset.prod_insert hτs, Finset.prod_insert hτs, ih, classAct_mk]; rfl
  calc ideleClassNorm D (QuotientGroup.mk u)
        = ∏ τ ∈ @Finset.univ _ (Fintype.ofFinite _), D.classAct τ (QuotientGroup.mk u) := rfl
    _ = QuotientGroup.mk (∏ τ ∈ @Finset.univ _ (Fintype.ofFinite _), D.unitsAct τ u) := h _
    _ = QuotientGroup.mk (∏ τ : L ≃ₐ[K] L, D.unitsAct τ u) := by
          congr
          exact Subsingleton.elim _ _

end Descent
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

open Descent

section Main

variable [IsGalois K L]
variable (D : IdeleGaloisDescent (𝓞 L) K L) (β : AdeleRing (𝓞 K) K →+* AdeleRing (𝓞 L) L)

omit [IsGalois K L] in

theorem map_principalIdeles_le (hβ : ∀ x : K, β (algebraMap K (AdeleRing (𝓞 K) K) x) = algebraMap L (AdeleRing (𝓞 L) L) (algebraMap K L x)) :
    (principalIdeles (𝓞 K) K).map (Units.map β.toMonoidHom) ≤ principalIdeles (𝓞 L) L := by
  rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
  exact ⟨Units.map (algebraMap K L).toMonoidHom x, Units.ext (hβ x).symm⟩

theorem map_mem_principalIdeles_iff
    (hβ : ∀ x : K, β (algebraMap K (AdeleRing (𝓞 K) K) x) = algebraMap L (AdeleRing (𝓞 L) L) (algebraMap K L x))
    (hβinj : Function.Injective β)
    (hfix : ∀ u : (AdeleRing (𝓞 L) L)ˣ, (∀ τ : L ≃ₐ[K] L, D.unitsAct τ u = u) ↔ u ∈ (Units.map β.toMonoidHom).range)
    (w : (AdeleRing (𝓞 K) K)ˣ) :
    Units.map β.toMonoidHom w ∈ principalIdeles (𝓞 L) L ↔ w ∈ principalIdeles (𝓞 K) K := by
  constructor
  · rintro ⟨x, hx⟩

    have hfixed : ∀ τ : L ≃ₐ[K] L, τ (x : L) = x := by
      intro τ
      have h1 : D.unitsAct τ (Units.map β.toMonoidHom w) = Units.map β.toMonoidHom w :=
        (hfix _).mpr ⟨w, rfl⟩ τ
      rw [← hx, unitsAct_algebraMap] at h1
      have h2 := congrArg (fun v : (AdeleRing (𝓞 L) L)ˣ => (v : AdeleRing (𝓞 L) L)) h1
      exact NumberField.AdeleRing.algebraMap_injective (𝓞 L) L h2
    obtain ⟨k, hk⟩ := (IsGalois.mem_range_algebraMap_iff_fixed (x : L)).mpr hfixed
    have hk0 : k ≠ 0 := by
      rintro rfl
      rw [map_zero] at hk
      exact x.ne_zero hk.symm
    refine ⟨Units.mk0 k hk0, ?_⟩
    apply Units.ext
    apply hβinj
    show β (algebraMap K (AdeleRing (𝓞 K) K) k) = β w
    rw [hβ, hk]
    exact congrArg (fun v : (AdeleRing (𝓞 L) L)ˣ => (v : AdeleRing (𝓞 L) L)) hx
  · intro hw
    exact map_principalIdeles_le β hβ ⟨w, hw, rfl⟩

def classOfβ : (AdeleRing (𝓞 K) K)ˣ →* IdeleClassGroup (𝓞 L) L :=
  (QuotientGroup.mk' (principalIdeles (𝓞 L) L)).comp (Units.map β.toMonoidHom)

omit [IsGalois K L] [Algebra K L] in
theorem classOfβ_apply (v : (AdeleRing (𝓞 K) K)ˣ) : classOfβ β v = QuotientGroup.mk (Units.map β.toMonoidHom v) := rfl

omit [IsGalois K L] in
theorem classOfβ_mem_ker
    (hfix : ∀ u : (AdeleRing (𝓞 L) L)ˣ, (∀ τ : L ≃ₐ[K] L, D.unitsAct τ u = u) ↔ u ∈ (Units.map β.toMonoidHom).range)
    (σ : L ≃ₐ[K] L) (v : (AdeleRing (𝓞 K) K)ˣ) : classOfβ β v ∈ (ideleClassDerive D σ).ker := by
  rw [MonoidHom.mem_ker]
  show D.classAct σ (classOfβ β v) * (classOfβ β v)⁻¹ = 1
  rw [classOfβ_apply, classAct_mk, (hfix _).mpr ⟨v, rfl⟩ σ, mul_inv_cancel]

abbrev Tate0 (σ : L ≃ₐ[K] L) : Type _ :=
  (ideleClassDerive D σ).ker ⧸ ((ideleClassNorm D).range.subgroupOf (ideleClassDerive D σ).ker)

scoped instance instNormalTate (σ : L ≃ₐ[K] L) :
    ((ideleClassNorm D).range.subgroupOf (ideleClassDerive D σ).ker).Normal :=
  ⟨fun a ha b => by rwa [mul_comm b a, mul_assoc, mul_inv_cancel, mul_one]⟩

def toTate
    (hfix : ∀ u : (AdeleRing (𝓞 L) L)ˣ, (∀ τ : L ≃ₐ[K] L, D.unitsAct τ u = u) ↔ u ∈ (Units.map β.toMonoidHom).range)
    (σ : L ≃ₐ[K] L) : (AdeleRing (𝓞 K) K)ˣ →* Tate0 D σ :=
  (QuotientGroup.mk' _).comp ((classOfβ β).codRestrict _ (classOfβ_mem_ker D β hfix σ))

theorem toTate_apply
    (hfix : ∀ u : (AdeleRing (𝓞 L) L)ˣ, (∀ τ : L ≃ₐ[K] L, D.unitsAct τ u = u) ↔ u ∈ (Units.map β.toMonoidHom).range)
    (σ : L ≃ₐ[K] L) (v : (AdeleRing (𝓞 K) K)ˣ) :
    toTate D β hfix σ v = QuotientGroup.mk ⟨classOfβ β v, classOfβ_mem_ker D β hfix σ v⟩ := rfl

theorem toTate_surjective
    (hfix : ∀ u : (AdeleRing (𝓞 L) L)ˣ, (∀ τ : L ≃ₐ[K] L, D.unitsAct τ u = u) ↔ u ∈ (Units.map β.toMonoidHom).range)
    (σ : L ≃ₐ[K] L) (hσ : ∀ τ, τ ∈ Subgroup.zpowers σ)
    (h90 : ∀ u : (AdeleRing (𝓞 L) L)ˣ, (∀ τ : L ≃ₐ[K] L, (D.unitsAct τ u)⁻¹ * u ∈ principalIdeles (𝓞 L) L) →
      u ∈ (Units.map β.toMonoidHom).range ⊔ principalIdeles (𝓞 L) L) :
    Function.Surjective (toTate D β hfix σ) := by
  intro q
  induction q using QuotientGroup.induction_on with
  | H c =>
    obtain ⟨c, hc⟩ := c
    induction c using QuotientGroup.induction_on with
    | H u =>

      have hσc : D.classAct σ (QuotientGroup.mk u) = QuotientGroup.mk u := by
        rw [MonoidHom.mem_ker] at hc
        exact mul_inv_eq_one.mp hc
      have hall : ∀ τ, (D.unitsAct τ u)⁻¹ * u ∈ principalIdeles (𝓞 L) L := fun τ => by
        rw [← QuotientGroup.eq, ← classAct_mk]
        exact classAct_eq_self_of_generator D σ hσ _ hσc τ
      obtain ⟨_, ⟨v, rfl⟩, p, hp, hvp⟩ := Subgroup.mem_sup.mp (h90 u hall)
      refine ⟨v, ?_⟩
      rw [toTate_apply]
      congr 1
      apply Subtype.ext
      show QuotientGroup.mk (Units.map β.toMonoidHom v) = QuotientGroup.mk u
      rw [QuotientGroup.eq, ← hvp, inv_mul_cancel_left]
      exact hp

theorem toTate_ker (Nrm : (AdeleRing (𝓞 L) L)ˣ →* (AdeleRing (𝓞 K) K)ˣ)
    (hβ : ∀ x : K, β (algebraMap K (AdeleRing (𝓞 K) K) x) = algebraMap L (AdeleRing (𝓞 L) L) (algebraMap K L x))
    (hβinj : Function.Injective β)
    (hfix : ∀ u : (AdeleRing (𝓞 L) L)ˣ, (∀ τ : L ≃ₐ[K] L, D.unitsAct τ u = u) ↔ u ∈ (Units.map β.toMonoidHom).range)
    (hnorm : ∀ u : (AdeleRing (𝓞 L) L)ˣ, ∏ τ : L ≃ₐ[K] L, D.unitsAct τ u = Units.map β.toMonoidHom (Nrm u))
    (σ : L ≃ₐ[K] L) :
    (toTate D β hfix σ).ker = principalIdeles (𝓞 K) K ⊔ Nrm.range := by
  ext v
  rw [MonoidHom.mem_ker, toTate_apply, QuotientGroup.eq_one_iff, Subgroup.mem_subgroupOf]
  change classOfβ β v ∈ (ideleClassNorm D).range ↔ _
  constructor
  · rintro ⟨c, hc⟩
    induction c using QuotientGroup.induction_on with
    | H u =>
      rw [ideleClassNorm_mk, hnorm, classOfβ_apply, QuotientGroup.eq, ← map_inv, ← map_mul,
        map_mem_principalIdeles_iff D β hβ hβinj hfix] at hc

      refine Subgroup.mem_sup.mpr ⟨(Nrm u)⁻¹ * v, hc, Nrm u, ⟨u, rfl⟩, ?_⟩
      rw [mul_comm, mul_inv_cancel_left]
  · intro hv
    obtain ⟨p, hp, _, ⟨u, rfl⟩, rfl⟩ := Subgroup.mem_sup.mp hv
    refine ⟨QuotientGroup.mk u, ?_⟩
    rw [ideleClassNorm_mk, hnorm, classOfβ_apply, QuotientGroup.eq, ← map_inv, ← map_mul,
      map_mem_principalIdeles_iff D β hβ hβinj hfix, mul_comm p (Nrm u), inv_mul_cancel_left]
    exact hp

theorem normCoset_index_eq_tateCard (Nrm : (AdeleRing (𝓞 L) L)ˣ →* (AdeleRing (𝓞 K) K)ˣ)
    (σ : L ≃ₐ[K] L) (hσ : ∀ τ, τ ∈ Subgroup.zpowers σ)
    (hβ : ∀ x : K, β (algebraMap K (AdeleRing (𝓞 K) K) x) = algebraMap L (AdeleRing (𝓞 L) L) (algebraMap K L x))
    (hβinj : Function.Injective β)
    (hfix : ∀ u : (AdeleRing (𝓞 L) L)ˣ, (∀ τ : L ≃ₐ[K] L, D.unitsAct τ u = u) ↔ u ∈ (Units.map β.toMonoidHom).range)
    (h90 : ∀ u : (AdeleRing (𝓞 L) L)ˣ, (∀ τ : L ≃ₐ[K] L, (D.unitsAct τ u)⁻¹ * u ∈ principalIdeles (𝓞 L) L) →
      u ∈ (Units.map β.toMonoidHom).range ⊔ principalIdeles (𝓞 L) L)
    (hnorm : ∀ u : (AdeleRing (𝓞 L) L)ˣ, ∏ τ : L ≃ₐ[K] L, D.unitsAct τ u = Units.map β.toMonoidHom (Nrm u)) :
    (principalIdeles (𝓞 K) K ⊔ Nrm.range).index =
      Nat.card ((ideleClassDerive D σ).ker ⧸ ((ideleClassNorm D).range.subgroupOf (ideleClassDerive D σ).ker)) := by
  rw [← toTate_ker D β Nrm hβ hβinj hfix hnorm σ, Subgroup.index_ker,
    MonoidHom.range_eq_top.mpr (toTate_surjective D β hfix σ hσ h90), Subgroup.card_top]

end Main
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end M4aHerbrand.NormCoset
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre"

end Fold_NormCosetIndex
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset"

section Fold_OrbitPlaces

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
p2m_open "M4aHerbrand"

p2m_open "Ideal MulAction IsDedekindDomain Ideal.IsDedekindDomain"

noncomputable section

section Fibre

variable {A B : Type*} [CommRing A] [CommRing B] [Algebra A B]
  (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [IsGaloisGroup G A B]
  (p : Ideal A)

end Fibre
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset"

section DedekindBridge

variable {A B : Type*} [CommRing A] [IsDedekindDomain A] [CommRing B] [IsDomain B]
  [Algebra A B] [FaithfulSMul A B] [Algebra.IsIntegral A B]

def underPlace (w : HeightOneSpectrum B) : HeightOneSpectrum A where
  asIdeal := w.asIdeal.under A
  isPrime := by haveI := w.isPrime; infer_instance
  ne_bot := w.asIdeal.under_ne_bot A w.ne_bot

omit [FaithfulSMul A B] in
@[scoped simp] theorem underPlace_asIdeal (w : HeightOneSpectrum B) :
    (underPlace (A := A) w).asIdeal = w.asIdeal.under A :=
  rfl

def finitePlacesOver (S' : Set (HeightOneSpectrum A)) : Set (HeightOneSpectrum B) :=
  {w | underPlace (A := A) w ∈ S'}

omit [FaithfulSMul A B] in
theorem mem_finitePlacesOver {S' : Set (HeightOneSpectrum A)} {w : HeightOneSpectrum B} :
    w ∈ finitePlacesOver (B := B) S' ↔ underPlace (A := A) w ∈ S' :=
  Iff.rfl

def placeOfPrimesOver (v : HeightOneSpectrum A) (Q : primesOver v.asIdeal B) :
    HeightOneSpectrum B where
  asIdeal := Q.1
  isPrime := Q.2.1
  ne_bot := by
    rintro hbot
    apply v.ne_bot
    have hover : v.asIdeal = Q.1.under A := Q.2.2.over
    rw [hover, hbot, under_def, Ideal.comap_bot_of_injective (algebraMap A B)
      (FaithfulSMul.algebraMap_injective A B)]

def fiberEquivPrimesOver (S' : Set (HeightOneSpectrum A)) (v : S') :
    {w : finitePlacesOver (B := B) S' //
        (⟨underPlace (A := A) w.1, w.2⟩ : S') = v}
      ≃ primesOver (v : HeightOneSpectrum A).asIdeal B where
  toFun w :=
    ⟨w.1.1.asIdeal, w.1.1.isPrime, ⟨by
      have h : underPlace (A := A) w.1.1 = (v : HeightOneSpectrum A) :=
        congrArg Subtype.val w.2
      rw [← h]
      rfl⟩⟩
  invFun Q :=
    ⟨⟨placeOfPrimesOver (A := A) (v : HeightOneSpectrum A) Q, by
        rw [mem_finitePlacesOver]
        have hu : underPlace (A := A)
            (placeOfPrimesOver (A := A) (v : HeightOneSpectrum A) Q)
            = (v : HeightOneSpectrum A) :=
          HeightOneSpectrum.ext (by rw [underPlace_asIdeal]; exact Q.2.2.over.symm)
        rw [hu]
        exact v.2⟩,
      Subtype.ext (HeightOneSpectrum.ext
        (by rw [underPlace_asIdeal]; exact Q.2.2.over.symm))⟩
  left_inv w := Subtype.ext (Subtype.ext (HeightOneSpectrum.ext rfl))
  right_inv Q := Subtype.ext rfl

def finitePlacesOverEquivSigma (S' : Set (HeightOneSpectrum A)) :
    finitePlacesOver (B := B) S' ≃ Σ v : S', primesOver (v : HeightOneSpectrum A).asIdeal B :=
  ((Equiv.sigmaFiberEquiv
      (fun w : finitePlacesOver (B := B) S' =>
        (⟨underPlace (A := A) w.1, w.2⟩ : S'))).symm).trans
    (Equiv.sigmaCongrRight fun v => fiberEquivPrimesOver (B := B) S' v)

end DedekindBridge
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset"

end M4aHerbrand
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset"

end Fold_OrbitPlaces
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset"

section Fold_OrbitCount

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
p2m_open "M4aHerbrand"

p2m_open "Ideal MulAction IsDedekindDomain Ideal.IsDedekindDomain"

open scoped Pointwise

noncomputable section

section PlacesAction

variable {A B : Type*} [CommRing A] [IsDedekindDomain A] [CommRing B] [IsDomain B]
  [Algebra A B] [FaithfulSMul A B] [Algebra.IsIntegral A B] [Module.IsTorsionFree A B]
  (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [IsGaloisGroup G A B]

scoped instance instMulActionPlaces : MulAction G (HeightOneSpectrum B) where
  smul σ w :=
    { asIdeal := σ • w.asIdeal
      isPrime := by haveI := w.isPrime; infer_instance
      ne_bot := fun hbot => w.ne_bot (by
        have h : σ⁻¹ • σ • w.asIdeal = σ⁻¹ • (⊥ : Ideal B) := by rw [hbot]
        rwa [inv_smul_smul, Ideal.pointwise_smul_def, Ideal.map_bot] at h) }
  one_smul w := HeightOneSpectrum.ext (one_smul G w.asIdeal)
  mul_smul σ τ w := HeightOneSpectrum.ext (mul_smul σ τ w.asIdeal)

omit [IsDomain B] [Finite G] in
@[scoped simp] theorem smul_place_asIdeal (σ : G) (w : HeightOneSpectrum B) :
    (σ • w).asIdeal = σ • w.asIdeal :=
  rfl

omit [FaithfulSMul A B] [Module.IsTorsionFree A B] [Finite G] in
theorem underPlace_smul (σ : G) (w : HeightOneSpectrum B) :
    underPlace (A := A) (σ • w) = underPlace (A := A) w :=
  HeightOneSpectrum.ext (Ideal.under_smul A w.asIdeal σ)

scoped instance instMulActionFinitePlacesOver (S' : Set (HeightOneSpectrum A)) :
    MulAction G ↥(finitePlacesOver (B := B) S') where
  smul σ w := ⟨σ • w.1, by
    show underPlace (A := A) (σ • w.1) ∈ S'
    rw [underPlace_smul]
    exact w.2⟩
  one_smul w := Subtype.ext (one_smul G w.1)
  mul_smul σ τ w := Subtype.ext (mul_smul σ τ w.1)

omit [FaithfulSMul A B] [Module.IsTorsionFree A B] [Finite G] in
@[scoped simp] theorem smul_finitePlacesOver_coe (S' : Set (HeightOneSpectrum A)) (σ : G)
    (w : ↥(finitePlacesOver (B := B) S')) :
    ((σ • w : ↥(finitePlacesOver (B := B) S')) : HeightOneSpectrum B) = σ • (w : HeightOneSpectrum B) :=
  rfl

end PlacesAction
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset"

end M4aHerbrand
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset"

end Fold_OrbitCount
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset"

section Fold_PlacePermLattice

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace PermLattice
p2m_open "M4aHerbrand"

open M4aLocalCFT M4aLocalCFT.HerbrandPair M4aLocalCFT.SemilocalHerbrand M4aLocalCFT.LocalUnitsCohomology
open M4aHerbrand.IdempotentCycle M4aHerbrand.HerbrandPi Finset

section Generic

variable {X : Type*}

def permLatticeAut (π : Equiv.Perm X) : AddAut (X → ℤ) where
  toFun f := fun x => f (π.symm x)
  invFun f := fun x => f (π x)
  left_inv f := funext fun x => congrArg f (π.symm_apply_apply x)
  right_inv f := funext fun x => congrArg f (π.apply_symm_apply x)
  map_add' _ _ := rfl

@[scoped simp] theorem permLatticeAut_apply (π : Equiv.Perm X) (f : X → ℤ) (x : X) :
    permLatticeAut π f x = f (π.symm x) := rfl

theorem permLatticeAut_mul (π ρ : Equiv.Perm X) :
    permLatticeAut (π * ρ) = permLatticeAut π * permLatticeAut ρ :=
  AddEquiv.ext fun _ => funext fun _ => rfl

theorem permLatticeAut_one : permLatticeAut (1 : Equiv.Perm X) = 1 :=
  AddEquiv.ext fun _ => funext fun _ => rfl

def permLatticeAutHom : Equiv.Perm X →* AddAut (X → ℤ) where
  toFun := permLatticeAut
  map_one' := permLatticeAut_one
  map_mul' := permLatticeAut_mul

@[scoped simp] theorem permLatticeAutHom_apply (π : Equiv.Perm X) : permLatticeAutHom π = permLatticeAut π := rfl

end Generic
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset"

section GroupForm

variable {G X Y : Type*} [Group G] [Finite G]

end GroupForm
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset"

end M4aHerbrand.PermLattice
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset"

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace PlacePermLattice
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.LocalDegree"
open M4aLocalCFT M4aLocalCFT.HerbrandPair
open scoped Pointwise

section FinitePlaces

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]

theorem place_under_smul (τ : L ≃ₐ[K] L) (w : HeightOneSpectrum (𝓞 L)) : (τ • w).under (𝓞 K) = w.under (𝓞 K) :=
  HeightOneSpectrum.ext (Ideal.under_smul (𝓞 K) w.asIdeal τ)

def galPermSL (S : Set (HeightOneSpectrum (𝓞 K))) :
    (L ≃ₐ[K] L) →* Equiv.Perm ↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ S} where
  toFun τ := (MulAction.toPerm τ).subtypePerm fun w => by
    show (τ • w).under (𝓞 K) ∈ S ↔ w.under (𝓞 K) ∈ S
    rw [place_under_smul]
  map_one' := Equiv.ext fun w => Subtype.ext (one_smul _ w.1)
  map_mul' τ τ' := Equiv.ext fun w => Subtype.ext (mul_smul τ τ' w.1)

@[scoped simp] theorem galPermSL_apply_coe (S : Set (HeightOneSpectrum (𝓞 K))) (τ : L ≃ₐ[K] L)
    (w : ↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ S}) : ((galPermSL K L S τ w : _) : HeightOneSpectrum (𝓞 L)) = τ • w.1 :=
  rfl

@[scoped simp] theorem galPermSL_symm_apply_coe (S : Set (HeightOneSpectrum (𝓞 K))) (τ : L ≃ₐ[K] L)
    (w : ↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ S}) :
    (((galPermSL K L S τ).symm w : _) : HeightOneSpectrum (𝓞 L)) = τ⁻¹ • w.1 :=
  rfl

def placePermAut (σ : L ≃ₐ[K] L) (S : Set (HeightOneSpectrum (𝓞 K))) :
    AddAut (↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ S} → ℤ) :=
  permLatticeAut (galPermSL K L S σ)

@[scoped simp] theorem placePermAut_apply (σ : L ≃ₐ[K] L) (S : Set (HeightOneSpectrum (𝓞 K)))
    (f : ↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ S} → ℤ) (w : ↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ S}) :
    placePermAut K L σ S f w = f ((galPermSL K L S σ).symm w) :=
  rfl

end FinitePlaces
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice"

section InfinitePlaces

variable (K L : Type*) [Field K] [Field L] [Algebra K L]

def infPermAut (σ : L ≃ₐ[K] L) : AddAut (InfinitePlace L → ℤ) :=
  permLatticeAut (MulAction.toPermHom (L ≃ₐ[K] L) (InfinitePlace L) σ)

@[scoped simp] theorem infPermAut_apply (σ : L ≃ₐ[K] L) (f : InfinitePlace L → ℤ) (w : InfinitePlace L) :
    infPermAut K L σ f w = f (σ⁻¹ • w) :=
  rfl

variable [NumberField K] [NumberField L] [IsGalois K L]

end InfinitePlaces
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice"

end M4aHerbrand.PlacePermLattice
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

section Battery
end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

section ed19Prints
set_option pp.deepTerms true
set_option pp.funBinderTypes true
end ed19Prints
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

end Fold_PlacePermLattice
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

section Fold_RamifiedFinite

noncomputable section

open NumberField IsDedekindDomain

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace RamifiedFinite
p2m_open "M4aHerbrand"

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

theorem exists_finset_ramificationIdx_eq_one :
    ∃ S : Finset (HeightOneSpectrum (𝓞 K)), ∀ w : HeightOneSpectrum (𝓞 L), w.under (𝓞 K) ∉ S →
        (w.under (𝓞 K)).asIdeal.ramificationIdx' w.asIdeal = 1 := by
  classical

  have hdiff : (differentIdeal (𝓞 K) (𝓞 L) : Ideal (𝓞 L)) ≠ 0 := differentIdeal_ne_bot
  have hT : {w : HeightOneSpectrum (𝓞 L) | w.asIdeal ∣ differentIdeal (𝓞 K) (𝓞 L)}.Finite :=
    Ideal.finite_factors hdiff

  refine ⟨hT.toFinset.image (fun w => w.under (𝓞 K)), fun w hw => ?_⟩

  have hwT : w ∉ hT.toFinset := by
    intro hwT
    exact hw (Finset.mem_image_of_mem _ hwT)
  rw [Set.Finite.mem_toFinset] at hwT
  have hndvd : ¬ w.asIdeal ∣ differentIdeal (𝓞 K) (𝓞 L) := hwT

  have hun : Algebra.IsUnramifiedAt (𝓞 K) w.asIdeal := not_dvd_differentIdeal_iff.mp hndvd

  haveI := hun
  haveI : w.asIdeal.LiesOver (w.under (𝓞 K)).asIdeal := ⟨rfl⟩
  exact (Ideal.ramificationIdx'_eq_ramificationIdx (w.under (𝓞 K)).asIdeal w.asIdeal
    (w.under (𝓞 K)).ne_bot).trans Ideal.ramificationIdx_eq_one_of_isUnramifiedAt

end M4aHerbrand.RamifiedFinite
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

section Battery
open M4aHerbrand.RamifiedFinite
end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

section ed19Prints
open M4aHerbrand.RamifiedFinite
set_option pp.deepTerms true in
set_option pp.funBinderTypes true in
#check @exists_finset_ramificationIdx_eq_one
end ed19Prints
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"
end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

end Fold_RamifiedFinite
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

section Fold_RationalData

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace RationalData
p2m_open "M4aHerbrand"

open TensorProduct M4aLocalCFT M4aLocalCFT.HerbrandPair

private theorem flat_int_rat : Module.Flat ℤ ℚ :=
  IsLocalization.flat ℚ (nonZeroDivisors ℤ)

attribute [local instance] flat_int_rat

section Denominators

variable {U V : Type*} [AddCommGroup U] [AddCommGroup V] [Module ℚ V]

end Denominators
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

section Hull

variable (A : Type*) [AddCommGroup A]

def hullAut : AddAut A →* AddAut (ℚ ⊗[ℤ] A) where
  toFun σ := (σ.toIntLinearEquiv.baseChange ℤ ℚ A A).toAddEquiv
  map_one' := by
    refine AddEquiv.ext fun x => ?_
    induction x using TensorProduct.induction_on with
    | zero => rw [map_zero, map_zero]
    | tmul q a => rfl
    | add x y hx hy => rw [map_add, map_add, hx, hy]
  map_mul' σ τ := by
    refine AddEquiv.ext fun x => ?_
    induction x using TensorProduct.induction_on with
    | zero => rw [map_zero, map_zero]
    | tmul q a => rfl
    | add x y hx hy => rw [map_add, map_add, hx, hy]

@[scoped simp] theorem hullAut_tmul (σ : AddAut A) (q : ℚ) (a : A) : hullAut A σ (q ⊗ₜ[ℤ] a) = q ⊗ₜ[ℤ] σ a := rfl

def hullEmbed : A →+ ℚ ⊗[ℤ] A :=
  ((TensorProduct.mk ℤ ℚ A) 1).toAddMonoidHom

@[scoped simp] theorem hullEmbed_apply (a : A) : hullEmbed A a = (1 : ℚ) ⊗ₜ[ℤ] a := rfl

end Hull
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

section Comp

variable (A B : Type*) [AddCommGroup A] [AddCommGroup B]

def compEmbed (φ : ℚ ⊗[ℤ] A ≃ₗ[ℚ] ℚ ⊗[ℤ] B) : A →+ ℚ ⊗[ℤ] B :=
  φ.toLinearMap.toAddMonoidHom.comp (hullEmbed A)

@[scoped simp] theorem compEmbed_apply (φ : ℚ ⊗[ℤ] A ≃ₗ[ℚ] ℚ ⊗[ℤ] B) (a : A) : compEmbed A B φ a = φ (hullEmbed A a) := rfl

end Comp
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

section CrossEquation

universe u

variable {A B : Type u} [AddCommGroup A] [AddCommGroup B]
  [Module.Finite ℤ A] [Module.Free ℤ A] [Module.Finite ℤ B] [Module.Free ℤ B]

end CrossEquation
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

section FixedRanks

variable (A : Type*) [AddCommGroup A]

def intLin : AddAut A →* Module.End ℤ A where
  toFun σ := σ.toAddMonoidHom.toIntLinearMap
  map_one' := rfl
  map_mul' _ _ := rfl

@[scoped simp] theorem intLin_apply (σ : AddAut A) (a : A) : intLin A σ a = σ a := rfl

def hullEnd : AddAut A →* Module.End ℚ (ℚ ⊗[ℤ] A) :=
  (Module.End.baseChangeHom ℤ ℚ A).toRingHom.toMonoidHom.comp (intLin A)

theorem hullEnd_eq_baseChange (σ : AddAut A) : hullEnd A σ = (intLin A σ).baseChange ℚ := rfl

@[scoped simp] theorem hullEnd_tmul (σ : AddAut A) (q : ℚ) (a : A) : hullEnd A σ (q ⊗ₜ[ℤ] a) = q ⊗ₜ[ℤ] σ a := by
  rw [hullEnd_eq_baseChange, LinearMap.baseChange_tmul, intLin_apply]

private def fixedSubmodule (σ : AddAut A) : Submodule ℤ A :=
  LinearMap.ker (intLin A σ - 1)

end FixedRanks
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

section CrossEquationOfRanks

universe u

variable {A B : Type u} [AddCommGroup A] [AddCommGroup B]
  [Module.Finite ℤ A] [Module.IsTorsionFree ℤ A] [Module.Finite ℤ B] [Module.IsTorsionFree ℤ B]

end CrossEquationOfRanks
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

section Products

variable (A B : Type*) [AddCommGroup A] [AddCommGroup B]

end Products
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

end M4aHerbrand.RationalData
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section Battery
end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section ed19Prints
set_option pp.deepTerms true
set_option pp.funBinderTypes true
end ed19Prints
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

end Fold_RationalData
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section Fold_SIdeleFiniteness

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace SIdeleFiniteness
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SIdele"

variable (K L : Type*) [Field K] [Field L] [NumberField L] [Algebra K L]

def finProj : (AdeleRing (𝓞 L) L)ˣ →* (FiniteAdeleRing (𝓞 L) L)ˣ where
  toFun u := ⟨(u : AdeleRing (𝓞 L) L).2, ((u⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L).2,
    by show (↑u * ↑u⁻¹ : AdeleRing (𝓞 L) L).2 = 1; rw [Units.mul_inv]; rfl,
    by show (↑u⁻¹ * ↑u : AdeleRing (𝓞 L) L).2 = 1; rw [Units.inv_mul]; rfl⟩
  map_one' := Units.ext rfl
  map_mul' _ _ := Units.ext rfl

theorem finProj_principal (l : Lˣ) :
    finProj L (Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) l) =
      Units.map (algebraMap L (FiniteAdeleRing (𝓞 L) L) : L →* FiniteAdeleRing (𝓞 L) L) l :=
  Units.ext rfl

theorem valuation_eq_one_of_mem_unitIdeles (x : (FiniteAdeleRing (𝓞 L) L)ˣ)
    (hx : x ∈ IsDedekindDomain.FiniteAdeleRing.unitIdeles (𝓞 L) L) (w : HeightOneSpectrum (𝓞 L)) :
    Valued.v ((x : FiniteAdeleRing (𝓞 L) L) w) = 1 := by
  obtain ⟨h1, h2⟩ := hx
  have hle : Valued.v ((x : FiniteAdeleRing (𝓞 L) L) w) ≤ 1 := h1 w
  have hle' : Valued.v (((x⁻¹ : (FiniteAdeleRing (𝓞 L) L)ˣ) : FiniteAdeleRing (𝓞 L) L) w) ≤ 1 := h2 w
  have hprod : ((x : FiniteAdeleRing (𝓞 L) L) w) * (((x⁻¹ : (FiniteAdeleRing (𝓞 L) L)ˣ) : FiniteAdeleRing (𝓞 L) L) w) = 1 := by
    show ((↑x * ↑x⁻¹ : FiniteAdeleRing (𝓞 L) L) w) = 1
    rw [Units.mul_inv]
    rfl
  have hv := congrArg Valued.v hprod
  rw [map_mul, map_one] at hv
  refine le_antisymm hle ?_

  calc (1 : WithZero (Multiplicative ℤ)) = Valued.v ((x : FiniteAdeleRing (𝓞 L) L) w) *
        Valued.v (((x⁻¹ : (FiniteAdeleRing (𝓞 L) L)ˣ) : FiniteAdeleRing (𝓞 L) L) w) := hv.symm
    _ ≤ Valued.v ((x : FiniteAdeleRing (𝓞 L) L) w) * 1 := mul_le_mul_right hle' _
    _ = Valued.v ((x : FiniteAdeleRing (𝓞 L) L) w) := mul_one _

theorem mem_sIdeles_of_finProj_mem_unitIdeles (S : Set (HeightOneSpectrum (𝓞 K))) (u : (AdeleRing (𝓞 L) L)ˣ)
    (hu : finProj L u ∈ IsDedekindDomain.FiniteAdeleRing.unitIdeles (𝓞 L) L) : u ∈ sIdeles K L S :=
  fun w _ => valuation_eq_one_of_mem_unitIdeles L (finProj L u) hu w

theorem finiteIndex_sIdeles_sup_principalIdeles (S : Set (HeightOneSpectrum (𝓞 K))) :
    (sIdeles K L S ⊔ principalIdeles (𝓞 L) L).FiniteIndex := by
  obtain ⟨φ, -, hker⟩ :=
    IsDedekindDomain.FiniteAdeleRing.exists_monoidHom_units_classGroup_surjective_ker_eq (𝓞 L) L
  let ψ : (AdeleRing (𝓞 L) L)ˣ →* ClassGroup (𝓞 L) := φ.comp (finProj L)
  haveI : ψ.ker.FiniteIndex := inferInstance
  refine Subgroup.finiteIndex_of_le (H := ψ.ker) (K := sIdeles K L S ⊔ principalIdeles (𝓞 L) L) ?_
  intro u hu
  have hu' : finProj L u ∈ φ.ker := by
    rw [MonoidHom.mem_ker] at hu ⊢
    exact hu
  rw [hker] at hu'
  obtain ⟨x, hx, q, ⟨l, rfl⟩, hxl⟩ := Subgroup.mem_sup.mp hu'
  refine Subgroup.mem_sup.mpr
    ⟨u * (Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) l)⁻¹, ?_,
      Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) l, ⟨l, rfl⟩,
      inv_mul_cancel_right _ _⟩
  refine mem_sIdeles_of_finProj_mem_unitIdeles K L S _ ?_
  have hfin : finProj L (u * (Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) l)⁻¹) = x := by
    rw [map_mul, map_inv, finProj_principal, ← hxl, mul_inv_cancel_right]
  rw [hfin]
  exact hx

end M4aHerbrand.SIdeleFiniteness
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

end Fold_SIdeleFiniteness
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section Fold_SIdeleSplit

set_option autoImplicit false

set_option synthInstance.maxHeartbeats 1600000
set_option maxSynthPendingDepth 3

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace SIdeleSplit
p2m_open "M4aHerbrand"

open NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum M4aLocalCFT M4aLocalCFT.HerbrandPair
p2m_open "M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.GenuineFiniteAction P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.GenuineArchAction P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle"
open M4aHerbrand.SIdele M4aHerbrand.SIdeleFiniteness M4aHerbrand.FinSIdele M4aHerbrand.HerbrandPi
open scoped TensorProduct

attribute [local instance] M4aHerbrand.Bridge.moduleFinite_ringOfIntegers

section Parts

variable (K L : Type*) [Field K] [Field L] [NumberField L] [Algebra K L]

def infProj : (AdeleRing (𝓞 L) L)ˣ →* (InfiniteAdeleRing L)ˣ where
  toFun u := ⟨(u : AdeleRing (𝓞 L) L).1, ((u⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L).1,
    by show (↑u * ↑u⁻¹ : AdeleRing (𝓞 L) L).1 = 1; rw [Units.mul_inv]; rfl,
    by show (↑u⁻¹ * ↑u : AdeleRing (𝓞 L) L).1 = 1; rw [Units.inv_mul]; rfl⟩
  map_one' := Units.ext rfl
  map_mul' _ _ := Units.ext rfl

def joinIdele (a : (InfiniteAdeleRing L)ˣ) (x : (FiniteAdeleRing (𝓞 L) L)ˣ) : (AdeleRing (𝓞 L) L)ˣ where
  val := ((a : InfiniteAdeleRing L), (x : FiniteAdeleRing (𝓞 L) L))
  inv := (((a⁻¹ : (InfiniteAdeleRing L)ˣ) : InfiniteAdeleRing L), ((x⁻¹ : (FiniteAdeleRing (𝓞 L) L)ˣ) : FiniteAdeleRing (𝓞 L) L))
  val_inv := by
    refine Prod.ext ?_ ?_
    · show (a : InfiniteAdeleRing L) * ↑a⁻¹ = 1
      exact Units.mul_inv a
    · show (x : FiniteAdeleRing (𝓞 L) L) * ↑x⁻¹ = 1
      exact Units.mul_inv x
  inv_val := by
    refine Prod.ext ?_ ?_
    · show (↑a⁻¹ : InfiniteAdeleRing L) * a = 1
      exact Units.inv_mul a
    · show (↑x⁻¹ : FiniteAdeleRing (𝓞 L) L) * x = 1
      exact Units.inv_mul x

theorem infProj_joinIdele (a : (InfiniteAdeleRing L)ˣ) (x : (FiniteAdeleRing (𝓞 L) L)ˣ) : infProj L (joinIdele L a x) = a :=
  Units.ext rfl

theorem finProj_joinIdele (a : (InfiniteAdeleRing L)ˣ) (x : (FiniteAdeleRing (𝓞 L) L)ˣ) : finProj L (joinIdele L a x) = x :=
  Units.ext rfl

theorem joinIdele_infProj_finProj (u : (AdeleRing (𝓞 L) L)ˣ) : joinIdele L (infProj L u) (finProj L u) = u :=
  Units.ext rfl

theorem mem_sIdeles_iff_finProj_mem (S : Set (HeightOneSpectrum (𝓞 K))) (u : (AdeleRing (𝓞 L) L)ˣ) :
    u ∈ sIdeles K L S ↔ finProj L u ∈ finSIdeles K L S := Iff.rfl

def splitEquiv (S : Set (HeightOneSpectrum (𝓞 K))) : sIdeles K L S ≃* (InfiniteAdeleRing L)ˣ × finSIdeles K L S where
  toFun u := (infProj L (u : (AdeleRing (𝓞 L) L)ˣ),
    ⟨finProj L (u : (AdeleRing (𝓞 L) L)ˣ), (mem_sIdeles_iff_finProj_mem K L S _).mp u.2⟩)
  invFun p := ⟨joinIdele L p.1 (p.2 : (FiniteAdeleRing (𝓞 L) L)ˣ),
    (mem_sIdeles_iff_finProj_mem K L S _).mpr (by rw [finProj_joinIdele]; exact p.2.2)⟩
  left_inv u := Subtype.ext (joinIdele_infProj_finProj L (u : (AdeleRing (𝓞 L) L)ˣ))
  right_inv p := Prod.ext (infProj_joinIdele L p.1 _) (Subtype.ext (finProj_joinIdele L p.1 _))
  map_mul' u u' := Prod.ext (map_mul (infProj L) _ _) (Subtype.ext (map_mul (finProj L) _ _))

end Parts
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section Arch

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

omit [NumberField K] [NumberField L] in
theorem oneTensorInf_one_apply (t : (InfiniteAdeleRing K) ⊗[K] L) : oneTensorInf K L 1 t = t := by
  induction t using TensorProduct.induction_on with
  | zero => exact map_zero _
  | tmul x l => rfl
  | add a b ha hb => rw [map_add, ha, hb]

omit [NumberField K] [NumberField L] in
theorem oneTensorInf_mul_apply (σ τ : L ≃ₐ[K] L) (t : (InfiniteAdeleRing K) ⊗[K] L) :
    oneTensorInf K L (σ * τ) t = oneTensorInf K L σ (oneTensorInf K L τ t) := by
  induction t using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero, map_zero]
  | tmul x l => rfl
  | add a b ha hb => rw [map_add, ha, hb, map_add, map_add]

theorem actInf_one : actInf K L 1 = 1 :=
  RingEquiv.ext fun z => by
    show teInf K L (oneTensorInf K L 1 ((teInf K L).symm z)) = z
    rw [oneTensorInf_one_apply, RingEquiv.apply_symm_apply]

theorem actInf_mul (σ τ : L ≃ₐ[K] L) : actInf K L (σ * τ) = actInf K L σ * actInf K L τ :=
  RingEquiv.ext fun z => by
    show teInf K L (oneTensorInf K L (σ * τ) ((teInf K L).symm z)) =
      teInf K L (oneTensorInf K L σ ((teInf K L).symm (teInf K L (oneTensorInf K L τ ((teInf K L).symm z)))))
    rw [RingEquiv.symm_apply_apply, oneTensorInf_mul_apply]

def actInfHom : (L ≃ₐ[K] L) →* RingAut (InfiniteAdeleRing L) where
  toFun := actInf K L
  map_one' := actInf_one K L
  map_mul' := actInf_mul K L

theorem actInf_pow (σ : L ≃ₐ[K] L) (k : ℕ) : actInf K L (σ ^ k) = actInf K L σ ^ k :=
  map_pow (actInfHom K L) σ k

theorem actInf_pow_card (σ : L ≃ₐ[K] L) : actInf K L σ ^ Nat.card (L ≃ₐ[K] L) = 1 := by
  rw [← actInf_pow, pow_card_eq_one', actInf_one]

def archPair (σ : L ≃ₐ[K] L) : HerbrandPair (Additive (InfiniteAdeleRing L)ˣ) :=
  unitsPair (actInf K L σ) (Nat.card (L ≃ₐ[K] L)) (actInf_pow_card K L σ)

theorem archPair_def (σ : L ≃ₐ[K] L) :
    archPair K L σ = ofAddAut (unitsAut (actInf K L σ)) (Nat.card (L ≃ₐ[K] L)) (unitsAut_pow_eq_one _ (actInf_pow_card K L σ)) :=
  rfl

end Arch
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section Equivariance

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

omit [NumberField K] in

def splitAdd (S : Set (HeightOneSpectrum (𝓞 K))) :
    Additive (sIdeles K L S) ≃+ Additive (InfiniteAdeleRing L)ˣ × Additive (finSIdeles K L S) where
  toFun p := (Additive.ofMul (splitEquiv K L S p.toMul).1, Additive.ofMul (splitEquiv K L S p.toMul).2)
  invFun q := Additive.ofMul ((splitEquiv K L S).symm (q.1.toMul, q.2.toMul))
  left_inv p := by
    show Additive.ofMul ((splitEquiv K L S).symm (splitEquiv K L S p.toMul)) = p
    rw [MulEquiv.symm_apply_apply]
    rfl
  right_inv q := by
    show (Additive.ofMul ((splitEquiv K L S) ((splitEquiv K L S).symm (q.1.toMul, q.2.toMul))).1,
      Additive.ofMul ((splitEquiv K L S) ((splitEquiv K L S).symm (q.1.toMul, q.2.toMul))).2) = q
    rw [MulEquiv.apply_symm_apply]
    rfl
  map_add' p p' := by
    show (Additive.ofMul (splitEquiv K L S (p.toMul * p'.toMul)).1, Additive.ofMul (splitEquiv K L S (p.toMul * p'.toMul)).2) = _
    rw [map_mul]
    rfl

variable (S : Finset (HeightOneSpectrum (𝓞 K))) (σ : L ≃ₐ[K] L)

abbrev splitAddAut : AddAut (Additive (InfiniteAdeleRing L)ˣ × Additive (finSIdeles K L (↑S : Set (HeightOneSpectrum (𝓞 K))))) :=
  (unitsAut (actInf K L σ)).prodCongr (finSAut K L σ ↑S)

theorem splitAddAut_pow_card : splitAddAut K L S σ ^ Nat.card (L ≃ₐ[K] L) = 1 :=
  prodCongr_pow_eq_one (unitsAut (actInf K L σ)) (finSAut K L σ ↑S) (unitsAut_pow_eq_one _ (actInf_pow_card K L σ))
    (finSAut_pow_card K L S σ)

variable (D : IdeleGaloisDescent (𝓞 L) K L)

omit [NumberField K] in

theorem sIdelePair_def (S' : Set (HeightOneSpectrum (𝓞 K))) (hS : ∀ u, u ∈ sIdeles K L S' ↔ D.unitsAct σ u ∈ sIdeles K L S') :
    sIdelePair K L D σ S' hS =
      ofAddAut (subgroupAddAut K L D σ _ hS) (Nat.card (L ≃ₐ[K] L)) (subgroupAddAut_pow_card K L D σ _ hS) :=
  rfl

theorem splitAdd_subgroupAddAut
    (hS : ∀ u, u ∈ sIdeles K L (↑S : Set (HeightOneSpectrum (𝓞 K))) ↔ D.unitsAct σ u ∈ sIdeles K L (↑S : Set (HeightOneSpectrum (𝓞 K))))
    (h₁ : ∀ u : (AdeleRing (𝓞 L) L)ˣ,
      ((D.unitsAct σ u : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L).1 = actInf K L σ (u : AdeleRing (𝓞 L) L).1)
    (h₂ : ∀ u : (AdeleRing (𝓞 L) L)ˣ,
      ((D.unitsAct σ u : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L).2 = actFin K L σ (u : AdeleRing (𝓞 L) L).2)
    (p : Additive (sIdeles K L (↑S : Set (HeightOneSpectrum (𝓞 K))))) :
    splitAdd K L ↑S (subgroupAddAut K L D σ _ hS p) = splitAddAut K L S σ (splitAdd K L ↑S p) := by
  refine Prod.ext ?_ ?_
  · apply Additive.toMul.injective
    apply Units.ext
    show ((D.unitsAct σ ((p.toMul : sIdeles K L ↑S) : (AdeleRing (𝓞 L) L)ˣ) : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L).1 =
      actInf K L σ (((p.toMul : sIdeles K L ↑S) : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L).1
    exact h₁ _
  · apply Additive.toMul.injective
    apply Subtype.ext
    apply Units.ext
    show ((D.unitsAct σ ((p.toMul : sIdeles K L ↑S) : (AdeleRing (𝓞 L) L)ˣ) : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L).2 =
      actFin K L σ (((p.toMul : sIdeles K L ↑S) : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L).2
    exact h₂ _

end Equivariance
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section ProductLaw

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
variable (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L) (S : Finset (HeightOneSpectrum (𝓞 K)))
  (hS : ∀ u, u ∈ sIdeles K L (↑S : Set (HeightOneSpectrum (𝓞 K))) ↔ D.unitsAct σ u ∈ sIdeles K L (↑S : Set (HeightOneSpectrum (𝓞 K))))
  (h₁ : ∀ u : (AdeleRing (𝓞 L) L)ˣ,
    ((D.unitsAct σ u : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L).1 = actInf K L σ (u : AdeleRing (𝓞 L) L).1)
  (h₂ : ∀ u : (AdeleRing (𝓞 L) L)ˣ,
    ((D.unitsAct σ u : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L).2 = actFin K L σ (u : AdeleRing (𝓞 L) L).2)

include h₁ h₂ in

theorem tateCard₀_sIdelePair_eq_mul :
    (sIdelePair K L D σ ↑S hS).tateCard₀ = (archPair K L σ).tateCard₀ * (finSIdelePair K L S σ).tateCard₀ := by
  have e₁ := tateCard₀_ofAddAut_congr (subgroupAddAut K L D σ _ hS) (splitAddAut K L S σ) (splitAdd K L ↑S)
    (splitAdd_subgroupAddAut K L S σ D hS h₁ h₂) (Nat.card (L ≃ₐ[K] L)) (subgroupAddAut_pow_card K L D σ _ hS)
    (splitAddAut_pow_card K L S σ)
  have e₂ := tateCard₀_ofAddAut_prodCongr (unitsAut (actInf K L σ)) (finSAut K L σ ↑S) (Nat.card (L ≃ₐ[K] L))
    (unitsAut_pow_eq_one _ (actInf_pow_card K L σ)) (finSAut_pow_card K L S σ) (splitAddAut_pow_card K L S σ)
  rw [sIdelePair_def, e₁, e₂, tateCard₀_prod]
  rfl

include h₁ h₂ in

theorem tateCard₁_sIdelePair_eq_mul :
    (sIdelePair K L D σ ↑S hS).tateCard₁ = (archPair K L σ).tateCard₁ * (finSIdelePair K L S σ).tateCard₁ := by
  have e₁ := tateCard₁_ofAddAut_congr (subgroupAddAut K L D σ _ hS) (splitAddAut K L S σ) (splitAdd K L ↑S)
    (splitAdd_subgroupAddAut K L S σ D hS h₁ h₂) (Nat.card (L ≃ₐ[K] L)) (subgroupAddAut_pow_card K L D σ _ hS)
    (splitAddAut_pow_card K L S σ)
  have e₂ := tateCard₁_ofAddAut_prodCongr (unitsAut (actInf K L σ)) (finSAut K L σ ↑S) (Nat.card (L ≃ₐ[K] L))
    (unitsAut_pow_eq_one _ (actInf_pow_card K L σ)) (finSAut_pow_card K L S σ) (splitAddAut_pow_card K L S σ)
  rw [sIdelePair_def, e₁, e₂, tateCard₁_prod]
  rfl

end ProductLaw
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

end M4aHerbrand.SIdeleSplit
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section Battery
end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section ed19Prints
set_option pp.deepTerms true in
#check @M4aHerbrand.SIdeleSplit.splitEquiv
set_option pp.deepTerms true in
#check @M4aHerbrand.SIdeleSplit.actInf_pow_card
set_option pp.deepTerms true in
#check @M4aHerbrand.SIdeleSplit.archPair
set_option pp.deepTerms true in
set_option pp.funBinderTypes true in
#check @M4aHerbrand.SIdeleSplit.tateCard₀_sIdelePair_eq_mul
set_option pp.deepTerms true in
set_option pp.funBinderTypes true in
#check @M4aHerbrand.SIdeleSplit.tateCard₁_sIdelePair_eq_mul
end ed19Prints
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

end Fold_SIdeleSplit
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section Fold_SUnitBasic

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
p2m_open "M4aHerbrand"

open IsDedekindDomain IsDedekindDomain.HeightOneSpectrum FractionalIdeal WithZero

open scoped nonZeroDivisors

noncomputable section

variable {R : Type*} [CommRing R] [IsDedekindDomain R]
  {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]

omit [IsDedekindDomain R] in
theorem spanSingleton_units_ne_zero (x : Kˣ) : spanSingleton R⁰ (x : K) ≠ 0 :=
  spanSingleton_ne_zero_iff.mpr x.ne_zero

theorem count_spanSingleton_units_mul (v : HeightOneSpectrum R) (x y : Kˣ) :
    count K v (spanSingleton R⁰ ((x * y : Kˣ) : K)) =
      count K v (spanSingleton R⁰ (x : K)) + count K v (spanSingleton R⁰ (y : K)) := by
  rw [Units.val_mul, ← spanSingleton_mul_spanSingleton]
  exact count_mul K v (spanSingleton_units_ne_zero x) (spanSingleton_units_ne_zero y)

theorem count_spanSingleton_mk' (v : HeightOneSpectrum R) {r : R} (hr : r ≠ 0) (s : R⁰) :
    count K v (spanSingleton R⁰ (IsLocalization.mk' K r s)) =
      ((Associates.mk v.asIdeal).count (Associates.mk (Ideal.span {r} : Ideal R)).factors : ℤ)
        - ((Associates.mk v.asIdeal).count
            (Associates.mk (Ideal.span {(s : R)} : Ideal R)).factors : ℤ) := by
  have hmk : IsLocalization.mk' K r s ≠ 0 := by
    rw [IsFractionRing.mk'_eq_div]
    exact div_ne_zero (by rwa [Ne, IsFractionRing.to_map_eq_zero_iff])
      (by rw [Ne, IsFractionRing.to_map_eq_zero_iff]; exact nonZeroDivisors.coe_ne_zero s)
  have hrep : spanSingleton R⁰ (IsLocalization.mk' K r s) =
      spanSingleton R⁰ ((algebraMap R K) (s : R))⁻¹ * ↑(Ideal.span {r} : Ideal R) := by
    rw [coeIdeal_span_singleton, spanSingleton_mul_spanSingleton, inv_mul_eq_div,
      ← IsFractionRing.mk'_eq_div]
  exact count_well_defined K v (spanSingleton_ne_zero_iff.mpr hmk) hrep

theorem valuation_eq_one_iff_count_eq_zero (v : HeightOneSpectrum R) (x : Kˣ) :
    v.valuation K (x : K) = 1 ↔ count K v (spanSingleton R⁰ (x : K)) = 0 := by
  obtain ⟨⟨r, s⟩, hx⟩ := IsLocalization.mk'_surjective (M := R⁰) (S := K) (x : K)
  change IsLocalization.mk' K r s = (x : K) at hx
  have hr : r ≠ 0 := by
    rintro rfl
    rw [IsLocalization.mk'_zero] at hx
    exact x.ne_zero hx.symm
  rw [← hx, valuation_of_mk', count_spanSingleton_mk' v hr s,
    intValuation_if_neg v hr, intValuation_if_neg v (nonZeroDivisors.coe_ne_zero s),
    ← exp_sub, show (1 : ℤᵐ⁰) = exp 0 by rw [exp_zero], exp_inj]
  omega

theorem mem_unit_iff_count {T : Set (HeightOneSpectrum R)} {x : Kˣ} :
    x ∈ T.unit K ↔ ∀ v ∉ T, count K v (spanSingleton R⁰ (x : K)) = 0 := by
  have hmem : x ∈ T.unit K ↔
      ∀ v : HeightOneSpectrum R, v ∉ T → v.valuation K (x : K) = 1 := Iff.rfl
  rw [hmem]
  exact forall_congr' fun v => forall_congr' fun _ => valuation_eq_one_iff_count_eq_zero v x

def sUnitCountHom (T : Set (HeightOneSpectrum R)) :
    Additive ↥(T.unit K) →+ (↥T → ℤ) where
  toFun x v := count K (v : HeightOneSpectrum R)
    (spanSingleton R⁰ (((x.toMul : ↥(T.unit K)) : Kˣ) : K))
  map_zero' := by
    funext v
    show count K (v : HeightOneSpectrum R) (spanSingleton R⁰ ((1 : Kˣ) : K)) = 0
    rw [Units.val_one, spanSingleton_one, count_one]
  map_add' x y := by
    funext v
    show count K (v : HeightOneSpectrum R)
        (spanSingleton R⁰ (((x.toMul * y.toMul : ↥(T.unit K)) : Kˣ) : K)) = _
    have hco : ((x.toMul * y.toMul : ↥(T.unit K)) : Kˣ)
        = ((x.toMul : ↥(T.unit K)) : Kˣ) * ((y.toMul : ↥(T.unit K)) : Kˣ) := rfl
    rw [hco, count_spanSingleton_units_mul]
    rfl

@[scoped simp] theorem sUnitCountHom_apply (T : Set (HeightOneSpectrum R))
    (x : ↥(T.unit K)) (v : ↥T) :
    sUnitCountHom T (Additive.ofMul x) v
      = count K (v : HeightOneSpectrum R) (spanSingleton R⁰ ((x : Kˣ) : K)) :=
  rfl

theorem sUnitCountHom_apply' (T : Set (HeightOneSpectrum R))
    (x : Additive ↥(T.unit K)) (v : ↥T) :
    sUnitCountHom T x v
      = count K (v : HeightOneSpectrum R)
          (spanSingleton R⁰ (((x.toMul : ↥(T.unit K)) : Kˣ) : K)) :=
  rfl

theorem valuation_algebraMap_units_eq_one (v : HeightOneSpectrum R) (u : Rˣ) :
    v.valuation K (algebraMap R K (u : R)) = 1 := by
  have h1 : v.valuation K (algebraMap R K (u : R)) ≤ 1 := by
    rw [valuation_of_algebraMap]; exact v.intValuation_le_one _
  have h2 : v.valuation K (algebraMap R K ((u⁻¹ : Rˣ) : R)) ≤ 1 := by
    rw [valuation_of_algebraMap]; exact v.intValuation_le_one _
  have h3 : v.valuation K (algebraMap R K (u : R))
      * v.valuation K (algebraMap R K ((u⁻¹ : Rˣ) : R)) = 1 := by
    rw [← map_mul (v.valuation K), ← map_mul (algebraMap R K), Units.mul_inv, map_one, map_one]
  exact eq_one_of_one_le_mul_left h1 h2 h3.ge

def ringUnitsUnitHom (T : Set (HeightOneSpectrum R)) : Rˣ →* ↥(T.unit K) where
  toFun u := ⟨Units.map (algebraMap R K : R →* K) u, fun v _ => by
    show v.valuation K ((Units.map (algebraMap R K : R →* K) u : Kˣ) : K) = 1
    exact valuation_algebraMap_units_eq_one v u⟩
  map_one' := Subtype.ext (map_one _)
  map_mul' a b := Subtype.ext (map_mul _ a b)

@[scoped simp] theorem ringUnitsUnitHom_apply_coe (T : Set (HeightOneSpectrum R)) (u : Rˣ) :
    ((ringUnitsUnitHom (K := K) T u : ↥(T.unit K)) : Kˣ)
      = Units.map (algebraMap R K : R →* K) u :=
  rfl

theorem ringUnitsUnitHom_injective (T : Set (HeightOneSpectrum R)) :
    Function.Injective (ringUnitsUnitHom (K := K) (R := R) T) := fun _ _ h =>
  Units.map_injective (f := (algebraMap R K : R →* K))
    (IsFractionRing.injective R K) (Subtype.ext_iff.mp h)

theorem exists_ringUnits_eq_of_forall_valuation_eq_one {x : Kˣ}
    (h : ∀ v : HeightOneSpectrum R, v.valuation K (x : K) = 1) :
    ∃ u : Rˣ, Units.map (algebraMap R K : R →* K) u = x := by
  obtain ⟨r, hr⟩ := mem_integers_of_valuation_le_one (R := R) K (x : K) fun v => (h v).le
  obtain ⟨s, hs⟩ := mem_integers_of_valuation_le_one (R := R) K ((x⁻¹ : Kˣ) : K) fun v =>
    le_of_eq (by rw [Units.val_inv_eq_inv_val, map_inv₀, h v, inv_one])
  have hrs : r * s = 1 := by
    apply IsFractionRing.injective R K
    rw [map_mul, map_one, hr, hs, Units.val_inv_eq_inv_val, mul_inv_cancel₀ x.ne_zero]
  exact ⟨⟨r, s, hrs, by rwa [mul_comm] at hrs⟩, Units.ext hr⟩

noncomputable def ringUnitsAddEquivCountHomKer (T : Set (HeightOneSpectrum R)) :
    Additive Rˣ ≃+ ↥(sUnitCountHom (K := K) (R := R) T).ker := by
  refine AddEquiv.ofBijective
    (AddMonoidHom.codRestrict
      (MonoidHom.toAdditive (ringUnitsUnitHom (K := K) T)) _ ?_)
    ⟨?_, ?_⟩
  ·
    intro u
    show sUnitCountHom T (Additive.ofMul (ringUnitsUnitHom (K := K) T u.toMul)) = 0
    funext v
    rw [sUnitCountHom_apply, Pi.zero_apply]
    refine (valuation_eq_one_iff_count_eq_zero (v : HeightOneSpectrum R) _).mp ?_
    show (v : HeightOneSpectrum R).valuation K
        ((Units.map (algebraMap R K : R →* K) u.toMul : Kˣ) : K) = 1
    exact valuation_algebraMap_units_eq_one _ _
  ·
    intro a b h
    have h' := Subtype.ext_iff.mp h
    exact Additive.toMul.injective
      (ringUnitsUnitHom_injective (K := K) T (Additive.toMul.injective h'))
  ·
    rintro ⟨x, hx⟩
    set xm : ↥(T.unit K) := x.toMul with hxm
    have hall : ∀ v : HeightOneSpectrum R,
        count K v (spanSingleton R⁰ ((xm : Kˣ) : K)) = 0 := by
      intro v
      by_cases hvT : v ∈ T
      · have := congrFun hx ⟨v, hvT⟩
        rwa [sUnitCountHom_apply', Pi.zero_apply] at this
      · exact mem_unit_iff_count.mp xm.2 v hvT
    have hval : ∀ v : HeightOneSpectrum R, v.valuation K ((xm : Kˣ) : K) = 1 := fun v =>
      (valuation_eq_one_iff_count_eq_zero v _).mpr (hall v)
    obtain ⟨u, hu⟩ := exists_ringUnits_eq_of_forall_valuation_eq_one hval
    refine ⟨Additive.ofMul u, Subtype.ext ?_⟩
    show Additive.ofMul (ringUnitsUnitHom (K := K) T u) = x
    apply Additive.toMul.injective
    exact Subtype.ext hu

theorem moduleFinite_additive_unit (T : Set (HeightOneSpectrum R)) [Finite T]
    (hRu : Module.Finite ℤ (Additive Rˣ)) :
    Module.Finite ℤ (Additive ↥(T.unit K)) := by
  rw [Module.finite_def]
  refine Submodule.fg_of_fg_map_of_fg_inf_ker
    (sUnitCountHom (K := K) (R := R) T).toIntLinearMap ?_ ?_
  · haveI : Fintype ↥T := Fintype.ofFinite ↥T
    have : Module.Finite ℤ (↥T → ℤ) := inferInstance
    exact IsNoetherian.noetherian _
  · rw [top_inf_eq, ← Module.Finite.iff_fg]
    exact Module.Finite.equiv
      (ringUnitsAddEquivCountHomKer (K := K) (R := R) T).toIntLinearEquiv

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

end M4aHerbrand
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section NumberFieldInstance

open NumberField

noncomputable scoped instance (K : Type*) [Field K] [NumberField K]
    (T : Set (IsDedekindDomain.HeightOneSpectrum (RingOfIntegers K))) [Finite T] :
    Module.Finite ℤ (Additive ↥(T.unit K)) :=
  M4aHerbrand.moduleFinite_additive_unit T inferInstance

end NumberFieldInstance
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

end Fold_SUnitBasic
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section Fold_SUnitDock

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace SUnitDock
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SIdele"

variable (K L : Type*) [Field K] [Field L] [NumberField L] [Algebra K L]

abbrev SL (S : Set (HeightOneSpectrum (𝓞 K))) : Set (HeightOneSpectrum (𝓞 L)) :=
  {w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ S}

theorem diag_mem_sIdeles (S : Set (HeightOneSpectrum (𝓞 K))) (l : ↥((SL K L S).unit L)) :
    Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) (l : Lˣ) ∈ sIdeles K L S := by
  intro w hw
  show Valued.v
    (((Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) (l : Lˣ)
      : AdeleRing (𝓞 L) L).2 : FiniteAdeleRing (𝓞 L) L) w) = 1
  have hcoe : ((Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) (l : Lˣ)
      : AdeleRing (𝓞 L) L).2 : FiniteAdeleRing (𝓞 L) L) w = ((l : Lˣ) : L) := by
    rw [Units.coe_map]
    exact AdeleRing.algebraMap_snd_apply (𝓞 L) L ((l : Lˣ) : L) w
  rw [hcoe, HeightOneSpectrum.valuedAdicCompletion_eq_valuation']
  exact l.2 w hw

def toSUnits (S : Set (HeightOneSpectrum (𝓞 K))) : ↥((SL K L S).unit L) →* ↥(sUnits K L S) where
  toFun l := ⟨Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) (l : Lˣ),
    diag_mem_sIdeles K L S l, ⟨(l : Lˣ), rfl⟩⟩
  map_one' := Subtype.ext (map_one _)
  map_mul' _ _ := Subtype.ext (map_mul _ _ _)

theorem toSUnits_coe (S : Set (HeightOneSpectrum (𝓞 K))) (l : ↥((SL K L S).unit L)) :
    ((toSUnits K L S l : sUnits K L S) : (AdeleRing (𝓞 L) L)ˣ)
      = Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) (l : Lˣ) := rfl

theorem toSUnits_injective (S : Set (HeightOneSpectrum (𝓞 K))) : Function.Injective (toSUnits K L S) := by
  intro l l' hll'
  have h := congrArg (fun u => ((u : sUnits K L S) : (AdeleRing (𝓞 L) L)ˣ)) hll'
  simp only [toSUnits_coe] at h
  have hinj : Function.Injective
      (Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L)) := by
    intro a b hab
    exact Units.ext (AdeleRing.algebraMap_injective (𝓞 L) L (Units.ext_iff.mp hab))
  exact Subtype.ext (hinj h)

theorem mem_SL_unit_of_diag_mem_sIdeles (S : Set (HeightOneSpectrum (𝓞 K))) (l : Lˣ)
    (hmem : Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) l ∈ sIdeles K L S) :
    l ∈ (SL K L S).unit L := by
  intro w hw
  have h := hmem w hw
  have hcoe : ((Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) l
      : AdeleRing (𝓞 L) L).2 : FiniteAdeleRing (𝓞 L) L) w = ((l : L) : w.adicCompletion L) := by
    rw [Units.coe_map]
    exact AdeleRing.algebraMap_snd_apply (𝓞 L) L (l : L) w
  rw [hcoe, HeightOneSpectrum.valuedAdicCompletion_eq_valuation'] at h
  exact h

theorem toSUnits_surjective (S : Set (HeightOneSpectrum (𝓞 K))) : Function.Surjective (toSUnits K L S) := by
  intro u
  obtain ⟨l, hl⟩ := u.2.2
  have hls : l ∈ (SL K L S).unit L := mem_SL_unit_of_diag_mem_sIdeles K L S l (hl ▸ u.2.1)
  exact ⟨⟨l, hls⟩, Subtype.ext hl⟩

end M4aHerbrand.SUnitDock
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

end Fold_SUnitDock
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section Fold_SUnitTransport

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace SUnitTransport
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SIdele P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitDock"
open M4aLocalCFT M4aLocalCFT.HerbrandPair M4aHerbrand.IdempotentCycle

variable (K L : Type*) [Field K] [Field L] [NumberField L] [Algebra K L]

theorem unitsAct_diag (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L) (l : Lˣ) :
    D.unitsAct σ (Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) l)
      = Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) (Units.map (σ : L →* L) l) :=
  Units.ext (D.compat σ l)

theorem galAct_mem_SL_unit (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (S : Set (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S)
    (l : Lˣ) (hl : l ∈ (SL K L S).unit L) :
    Units.map (σ : L →* L) l ∈ (SL K L S).unit L := by
  have hdl : Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) l ∈ sIdeles K L S :=
    diag_mem_sIdeles K L S ⟨l, hl⟩
  have hσdl : D.unitsAct σ _ ∈ sIdeles K L S := (hS _).mp hdl
  rw [unitsAct_diag K L D σ l] at hσdl
  exact mem_SL_unit_of_diag_mem_sIdeles K L S _ hσdl

theorem sIdeles_stable_inv (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (S : Set (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S)
    (u : (AdeleRing (𝓞 L) L)ˣ) :
    u ∈ sIdeles K L S ↔ D.unitsAct σ⁻¹ u ∈ sIdeles K L S := by
  have hcancel : D.unitsAct σ (D.unitsAct σ⁻¹ u) = u := by
    rw [← MulAut.mul_apply, ← map_mul, mul_inv_cancel, map_one, MulAut.one_apply]
  constructor
  · intro hu
    refine (hS (D.unitsAct σ⁻¹ u)).mpr ?_
    rw [hcancel]; exact hu
  · intro hu
    have := (hS (D.unitsAct σ⁻¹ u)).mp hu
    rw [hcancel] at this; exact this

theorem mem_SL_unit_iff (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (S : Set (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S)
    (l : Lˣ) :
    l ∈ (SL K L S).unit L ↔ Units.mapEquiv σ.toMulEquiv l ∈ (SL K L S).unit L := by
  refine ⟨galAct_mem_SL_unit K L D σ S hS l, fun hl => ?_⟩
  have h := galAct_mem_SL_unit K L D σ⁻¹ S (sIdeles_stable_inv K L D σ S hS)
    (Units.mapEquiv σ.toMulEquiv l) hl
  have hcoe : Units.map ((σ⁻¹ : L ≃ₐ[K] L) : L →* L) (Units.mapEquiv σ.toMulEquiv l) = l := by
    ext
    show (σ⁻¹ : L ≃ₐ[K] L) (σ (l : L)) = (l : L)
    rw [AlgEquiv.aut_inv, AlgEquiv.symm_apply_apply]
  rw [hcoe] at h
  exact h

def galAutSLUnit (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (S : Set (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S) :
    MulAut ↥((SL K L S).unit L) :=
  restrictMulAut (Units.mapEquiv σ.toMulEquiv) ((SL K L S).unit L) (mem_SL_unit_iff K L D σ S hS)

theorem galAutSLUnit_coe (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (S : Set (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S)
    (l : ↥((SL K L S).unit L)) :
    ((galAutSLUnit K L D σ S hS l : ↥((SL K L S).unit L)) : Lˣ) = Units.map (σ : L →* L) (l : Lˣ) := rfl

theorem galAutSLUnit_pow_card (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (S : Set (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S) :
    MulEquiv.toAdditive (galAutSLUnit K L D σ S hS) ^ Nat.card (L ≃ₐ[K] L) = 1 := by
  refine pow_eq_one_of_equivariant_injective _ (subgroupAddAut K L D σ _ (sUnits_stable K L D σ S hS))
    (MonoidHom.toAdditive (toSUnits K L S)) (fun a => ?_) ?_ (subgroupAddAut_pow_card K L D σ _ _)
  ·
    apply Additive.toMul.injective
    apply Subtype.ext
    show ((toSUnits K L S (galAutSLUnit K L D σ S hS (Additive.toMul a)) : sUnits K L S) : (AdeleRing (𝓞 L) L)ˣ)
      = D.unitsAct σ ((toSUnits K L S (Additive.toMul a) : sUnits K L S) : (AdeleRing (𝓞 L) L)ˣ)
    rw [toSUnits_coe, toSUnits_coe, galAutSLUnit_coe, unitsAct_diag]
  · intro a b hab
    exact Additive.ofMul.injective (toSUnits_injective K L S (Additive.toMul.injective hab))

def sLUnitPair (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (S : Set (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S) :
    HerbrandPair (Additive ↥((SL K L S).unit L)) :=
  ofAddAut (MulEquiv.toAdditive (galAutSLUnit K L D σ S hS)) (Nat.card (L ≃ₐ[K] L))
    (galAutSLUnit_pow_card K L D σ S hS)

def dockAddEquiv (S : Set (HeightOneSpectrum (𝓞 K))) :
    Additive ↥(sUnits K L S) ≃+ Additive ↥((SL K L S).unit L) :=
  MulEquiv.toAdditive (MulEquiv.ofBijective (toSUnits K L S)
    ⟨toSUnits_injective K L S, toSUnits_surjective K L S⟩).symm

theorem dockAddEquiv_equivariant (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (S : Set (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S)
    (a : Additive ↥(sUnits K L S)) :
    dockAddEquiv K L S (subgroupAddAut K L D σ _ (sUnits_stable K L D σ S hS) a)
      = MulEquiv.toAdditive (galAutSLUnit K L D σ S hS) (dockAddEquiv K L S a) := by
  set e := (MulEquiv.ofBijective (toSUnits K L S)
    ⟨toSUnits_injective K L S, toSUnits_surjective K L S⟩).symm
  apply Additive.toMul.injective
  apply Subtype.ext
  apply Units.map_injective (NumberField.AdeleRing.algebraMap_injective (𝓞 L) L)

  set u := Additive.toMul a
  have huσ : (restrictMulAut (D.unitsAct σ) (sUnits K L S) (sUnits_stable K L D σ S hS) u : (AdeleRing (𝓞 L) L)ˣ)
      = D.unitsAct σ (u : (AdeleRing (𝓞 L) L)ˣ) := rfl
  have hpin : ∀ x : ↥(sUnits K L S),
      Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L)
        ((e x : ↥((SL K L S).unit L)) : Lˣ) = (x : (AdeleRing (𝓞 L) L)ˣ) := by
    intro x
    have h := MulEquiv.ofBijective_apply_symm_apply (n := x) (toSUnits K L S)
      ⟨toSUnits_injective K L S, toSUnits_surjective K L S⟩
    calc Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L)
          ((e x : ↥((SL K L S).unit L)) : Lˣ)
        = ((toSUnits K L S (e x) : sUnits K L S) : (AdeleRing (𝓞 L) L)ˣ) := (toSUnits_coe K L S _).symm
      _ = (x : (AdeleRing (𝓞 L) L)ˣ) := congrArg (fun y => ((y : sUnits K L S) : (AdeleRing (𝓞 L) L)ˣ)) h
  calc Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L)
        ((e (restrictMulAut (D.unitsAct σ) (sUnits K L S) (sUnits_stable K L D σ S hS) u)
          : ↥((SL K L S).unit L)) : Lˣ)
      = ((restrictMulAut (D.unitsAct σ) (sUnits K L S) (sUnits_stable K L D σ S hS) u
          : sUnits K L S) : (AdeleRing (𝓞 L) L)ˣ) := hpin _
    _ = D.unitsAct σ (u : (AdeleRing (𝓞 L) L)ˣ) := huσ
    _ = D.unitsAct σ (Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L)
          ((e u : ↥((SL K L S).unit L)) : Lˣ)) := by rw [hpin u]
    _ = Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L)
          (Units.map (σ : L →* L) ((e u : ↥((SL K L S).unit L)) : Lˣ)) := unitsAct_diag K L D σ _

theorem tateCard₀_sUnitPair_eq (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (S : Set (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S) :
    (sUnitPair K L D σ S hS).tateCard₀ = (sLUnitPair K L D σ S hS).tateCard₀ :=
  tateCard₀_ofAddAut_congr _ _ (dockAddEquiv K L S) (dockAddEquiv_equivariant K L D σ S hS) _ _ _

theorem tateCard₁_sUnitPair_eq (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (S : Set (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S) :
    (sUnitPair K L D σ S hS).tateCard₁ = (sLUnitPair K L D σ S hS).tateCard₁ :=
  tateCard₁_ofAddAut_congr _ _ (dockAddEquiv K L S) (dockAddEquiv_equivariant K L D σ S hS) _ _ _

end M4aHerbrand.SUnitTransport
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

end Fold_SUnitTransport
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section Fold_TorsionCollapseCrossEquation

open Finset

namespace M4aLocalCFT

universe u

variable {A : Type u} [AddCommGroup A]

namespace HerbrandPair

noncomputable def restrictToSubgroup (P : HerbrandPair A) (S : AddSubgroup A)
    (hd : ∀ a ∈ S, P.derive a ∈ S) (hn : ∀ a ∈ S, P.norm a ∈ S) :
    HerbrandPair S where
  derive :=
    { toFun := fun a => ⟨P.derive a.1, hd a.1 a.2⟩
      map_zero' := Subtype.ext (map_zero P.derive)
      map_add' := fun a b => Subtype.ext (map_add P.derive a.1 b.1) }
  norm :=
    { toFun := fun a => ⟨P.norm a.1, hn a.1 a.2⟩
      map_zero' := Subtype.ext (map_zero P.norm)
      map_add' := fun a b => Subtype.ext (map_add P.norm a.1 b.1) }
  derive_norm a := Subtype.ext (P.derive_norm a.1)
  norm_derive a := Subtype.ext (P.norm_derive a.1)

@[scoped simp] theorem restrictToSubgroup_derive_coe (P : HerbrandPair A) (S : AddSubgroup A)
    (hd : ∀ a ∈ S, P.derive a ∈ S) (hn : ∀ a ∈ S, P.norm a ∈ S) (a : S) :
    (((P.restrictToSubgroup S hd hn).derive a : S) : A) = P.derive a :=
  rfl

@[scoped simp] theorem restrictToSubgroup_norm_coe (P : HerbrandPair A) (S : AddSubgroup A)
    (hd : ∀ a ∈ S, P.derive a ∈ S) (hn : ∀ a ∈ S, P.norm a ∈ S) (a : S) :
    (((P.restrictToSubgroup S hd hn).norm a : S) : A) = P.norm a :=
  rfl

end HerbrandPair
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

namespace HerbrandTriple

end HerbrandTriple
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section Gates

open HerbrandPair

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

end Fold_TorsionCollapseCrossEquation
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section Fold_SUnitQuotient

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "Bridge.moduleFinite_ringOfIntegers Bridge.genuineTensorEquiv Bridge.genuineβ Bridge.genuineβ_compat ArchSemilocal.genuineInfinitePlaceData principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive actOf AdeleBaseChange GenuineDescent.genuineBaseChange GenuineDescent.genuineDescentDatum GenuineDescent.genuineDescentDatum_act sUnit_tateCard_mul_localDegreeProd finSIdele_tateCard_eq_localDegreeProd infiniteIdele_tateCard_eq_localDegreeProd"
namespace SUnitQuotient
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SIdele P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitDock P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitTransport"
open M4aLocalCFT M4aLocalCFT.HerbrandPair M4aLocalCFT.LocalUnitsCohomology M4aHerbrand.FirstInequalityShape
open M4aHerbrand.IdempotentCycle

section GenericTorsion

variable {A : Type*} [AddCommGroup A]

end GenericTorsion
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

abbrev sLUnitTorsion (S : Set (HeightOneSpectrum (𝓞 K))) :
    AddSubgroup (Additive ↥((SL K L S).unit L)) :=
  AddCommGroup.torsion (Additive ↥((SL K L S).unit L))

omit [NumberField K] in

theorem exists_ringUnits_eq_of_mem_sLUnitTorsion (S : Set (HeightOneSpectrum (𝓞 K)))
    {l : Additive ↥((SL K L S).unit L)} (hl : l ∈ sLUnitTorsion K L S) :
    ∃ u : (𝓞 L)ˣ, Units.map (algebraMap (𝓞 L) L : 𝓞 L →* L) u
      = ((Additive.toMul l : ↥((SL K L S).unit L)) : Lˣ) := by
  refine exists_ringUnits_eq_of_forall_valuation_eq_one (R := 𝓞 L) fun v => ?_
  have hlL : IsOfFinOrder ((Additive.toMul l : ↥((SL K L S).unit L)) : Lˣ) :=
    (Subgroup.subtype ((SL K L S).unit L)).isOfFinOrder hl
  obtain ⟨m, hm, hlm⟩ := isOfFinOrder_iff_pow_eq_one.mp hlL
  have hvm : v.valuation L ((Additive.toMul l : ↥((SL K L S).unit L)) : Lˣ).val ^ m = 1 := by
    rw [← map_pow, ← Units.val_pow_eq_pow_val, hlm, Units.val_one, map_one]
  rcases lt_trichotomy (v.valuation L ((Additive.toMul l : ↥((SL K L S).unit L)) : Lˣ).val) 1 with h | h | h
  · exact absurd hvm (ne_of_lt (pow_lt_one₀ (zero_le' (α := WithZero (Multiplicative ℤ))) h hm.ne'))
  · exact h
  · exact absurd hvm (ne_of_gt (one_lt_pow₀ h hm.ne'))

theorem sLUnitTorsion_injects_into_units_torsion (S : Set (HeightOneSpectrum (𝓞 K))) :
    ∃ f : ↥(sLUnitTorsion K L S) → NumberField.Units.torsion L, Function.Injective f := by
  classical
  have hinj := Units.map_injective
    (f := (algebraMap (𝓞 L) L : 𝓞 L →* L)) (IsFractionRing.injective (𝓞 L) L)
  refine ⟨fun x => ⟨(exists_ringUnits_eq_of_mem_sLUnitTorsion K L S x.2).choose, ?_⟩, ?_⟩
  ·
    show IsOfFinOrder _
    have hspec := (exists_ringUnits_eq_of_mem_sLUnitTorsion K L S x.2).choose_spec
    have hlL : IsOfFinOrder (Units.map (algebraMap (𝓞 L) L : 𝓞 L →* L)
        (exists_ringUnits_eq_of_mem_sLUnitTorsion K L S x.2).choose) := by
      rw [hspec]
      exact (Subgroup.subtype ((SL K L S).unit L)).isOfFinOrder x.2
    obtain ⟨m, hm, hlm⟩ := isOfFinOrder_iff_pow_eq_one.mp hlL
    exact isOfFinOrder_iff_pow_eq_one.mpr ⟨m, hm, hinj (by rw [map_pow, hlm, map_one])⟩
  ·
    intro x y hxy
    have hx := (exists_ringUnits_eq_of_mem_sLUnitTorsion K L S x.2).choose_spec
    have hy := (exists_ringUnits_eq_of_mem_sLUnitTorsion K L S y.2).choose_spec
    refine Subtype.ext (Additive.toMul.injective (Subtype.ext (a2 := Additive.toMul y.1) ?_))
    rw [← hx, ← hy]
    exact congrArg (Units.map (algebraMap (𝓞 L) L : 𝓞 L →* L)) (Subtype.ext_iff.mp hxy)

scoped instance instFiniteSLUnitTorsion (S : Set (HeightOneSpectrum (𝓞 K))) :
    Finite ↥(sLUnitTorsion K L S) := by
  obtain ⟨f, hf⟩ := sLUnitTorsion_injects_into_units_torsion K L S
  exact Finite.of_injective f hf

variable [IsGalois K L]
variable (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L) (S : Set (HeightOneSpectrum (𝓞 K)))
  (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S)

section ModuleInstances

omit [NumberField L] [IsGalois K L] in

theorem sL_eq_finitePlacesOver (S : Set (HeightOneSpectrum (𝓞 K))) :
    SL K L S = finitePlacesOver (A := 𝓞 K) (B := 𝓞 L) S :=
  Set.ext fun w => by
    show w.under (𝓞 K) ∈ S ↔ underPlace (A := 𝓞 K) w ∈ S
    rw [show underPlace (A := 𝓞 K) w = w.under (𝓞 K) from HeightOneSpectrum.ext rfl]

omit [IsGalois K L] in

scoped instance instFiniteSL (S : Finset (HeightOneSpectrum (𝓞 K))) : Finite ↥(SL K L (↑S)) := by
  rw [sL_eq_finitePlacesOver]
  exact Finite.of_equiv _ (finitePlacesOverEquivSigma (A := 𝓞 K) (B := 𝓞 L) (↑S)).symm

variable (S : Finset (HeightOneSpectrum (𝓞 K)))

omit [IsGalois K L] in
scoped instance instAddGroupFGQuotTorsion :
    AddGroup.FG (Additive ↥((SL K L ↑S).unit L) ⧸ sLUnitTorsion K L ↑S) := by
  haveI : AddGroup.FG (Additive ↥((SL K L ↑S).unit L)) :=
    Module.Finite.iff_addGroup_fg.mp
      (inferInstance : Module.Finite ℤ (Additive ↥((SL K L ↑S).unit L)))
  exact QuotientAddGroup.fg _

omit [IsGalois K L] in
scoped instance instModuleFiniteQuotTorsion :
    Module.Finite ℤ (Additive ↥((SL K L ↑S).unit L) ⧸ sLUnitTorsion K L ↑S) :=
  Module.Finite.iff_addGroup_fg.mpr (instAddGroupFGQuotTorsion K L S)

omit [NumberField K] [IsGalois K L] in

scoped instance instIsTorsionFreeQuotTorsion :
    Module.IsTorsionFree ℤ (Additive ↥((SL K L ↑S).unit L) ⧸ sLUnitTorsion K L ↑S) :=
  inferInstance

omit [IsGalois K L] in

scoped instance instModuleFreeQuotTorsion :
    Module.Free ℤ (Additive ↥((SL K L ↑S).unit L) ⧸ sLUnitTorsion K L ↑S) :=
  Module.free_of_finite_type_torsion_free'

end ModuleInstances
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

end M4aHerbrand.SUnitQuotient
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitQuotient"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData"

section Prints

set_option pp.deepTerms true
set_option pp.funBinderTypes true

end Prints
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitQuotient"
end
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitQuotient"

end Fold_SUnitQuotient
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitQuotient"

open NumberField IsDedekindDomain

section ReDock

p2m_open "M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SIdele P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitQuotient P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitTransport P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitDock P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.LocalDegree"

namespace M4aKummer
namespace ReDock

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L]
  [Algebra K L] [IsGalois K L]

theorem hU_dock (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (hσ : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (S : Finset (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ u, u ∈ sIdeles K L ↑S ↔ D.unitsAct σ u ∈ sIdeles K L ↑S) :
    (sUnitPair K L D σ ↑S hS).tateCard₀ * Nat.card (L ≃ₐ[K] L)
      = localDegreeProd K L S * (sUnitPair K L D σ ↑S hS).tateCard₁ := by
  have H := M4aHerbrand.sUnit_tateCard_mul_localDegreeProd K L σ hσ S
    (SL K L ↑S) rfl
    (galAutSLUnit K L D σ ↑S hS) (fun u => rfl)
    ((sLUnitPair K L D σ ↑S hS).derive) (fun u => rfl)
    ((sLUnitPair K L D σ ↑S hS).norm)
    (fun u => by
      rw [show (sLUnitPair K L D σ ↑S hS).norm
          = (M4aLocalCFT.HerbrandPair.ofAddAut
              (MulEquiv.toAdditive (galAutSLUnit K L D σ ↑S hS)) (Nat.card (L ≃ₐ[K] L))
              (galAutSLUnit_pow_card K L D σ ↑S hS)).norm from rfl,
        M4aLocalCFT.HerbrandPair.ofAddAut_norm_apply]
      refine Finset.sum_congr rfl fun i hi => ?_
      clear hi
      induction i generalizing u with
      | zero => rfl
      | succ n ih => rw [pow_succ, pow_succ]; exact ih _)
    (finSplit K L) (fun v => rfl)
    (infSplit K L) (fun v => rfl)
  rw [tateCard₀_sUnitPair_eq, tateCard₁_sUnitPair_eq]
  exact H.1

theorem hUpos_dock (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    (hσ : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (S : Finset (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ u, u ∈ sIdeles K L ↑S ↔ D.unitsAct σ u ∈ sIdeles K L ↑S) :
    (sUnitPair K L D σ ↑S hS).tateCard₀ ≠ 0 := by
  have H := M4aHerbrand.sUnit_tateCard_mul_localDegreeProd K L σ hσ S
    (SL K L ↑S) rfl
    (galAutSLUnit K L D σ ↑S hS) (fun u => rfl)
    ((sLUnitPair K L D σ ↑S hS).derive) (fun u => rfl)
    ((sLUnitPair K L D σ ↑S hS).norm)
    (fun u => by
      rw [show (sLUnitPair K L D σ ↑S hS).norm
          = (M4aLocalCFT.HerbrandPair.ofAddAut
              (MulEquiv.toAdditive (galAutSLUnit K L D σ ↑S hS)) (Nat.card (L ≃ₐ[K] L))
              (galAutSLUnit_pow_card K L D σ ↑S hS)).norm from rfl,
        M4aLocalCFT.HerbrandPair.ofAddAut_norm_apply]
      refine Finset.sum_congr rfl fun i hi => ?_
      clear hi
      induction i generalizing u with
      | zero => rfl
      | succ n ih => rw [pow_succ, pow_succ]; exact ih _)
    (finSplit K L) (fun v => rfl)
    (infSplit K L) (fun v => rfl)
  rw [tateCard₀_sUnitPair_eq]
  exact H.2

end M4aKummer.ReDock
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitQuotient"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitQuotient"

end ReDock
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitQuotient"

section RTateGlue

open NumberField IsDedekindDomain
p2m_open "M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SIdele P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.LocalDegree M4aHerbrand.GenuineDescent"
open M4aLocalCFT M4aLocalCFT.HerbrandPair

namespace M4aKummer
namespace RTate

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

theorem finnum_dock [IsGalois K L] (σ : L ≃ₐ[K] L) (hσ : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (S : Finset (HeightOneSpectrum (𝓞 K)))
    (hSram : ∀ w : HeightOneSpectrum (𝓞 L), w.under (𝓞 K) ∉ S → (w.under (𝓞 K)).asIdeal.ramificationIdx' w.asIdeal = 1) :
    (FinSIdele.finSIdelePair K L S σ).tateCard₀ = ∏ v ∈ S, Nat.card (L ≃ₐ[K] L) / finSplit K L v ∧
    (FinSIdele.finSIdelePair K L S σ).tateCard₁ = 1 :=
  M4aHerbrand.finSIdele_tateCard_eq_localDegreeProd K L σ hσ S hSram (genuineDescentDatum K L)
    (FinSIdele.finSIdeles K L ↑S) (FinSIdele.mem_finSIdeles_iff K L ↑S)
    (FinSIdele.finSMulAut K L σ ↑S)
    (fun x => by
      rw [genuineDescentDatum_act]
      exact (GenuineFiniteAction.snd_actOf K L σ _).trans rfl)
    (FinSIdele.finSIdelePair K L S σ).derive (fun u => rfl)
    (FinSIdele.finSIdelePair K L S σ).norm
    (fun u => by
      rw [show (FinSIdele.finSIdelePair K L S σ).norm
          = (ofAddAut (FinSIdele.finSAut K L σ ↑S) (Nat.card (L ≃ₐ[K] L)) (FinSIdele.finSAut_pow_card K L S σ)).norm
          from rfl,
        ofAddAut_norm_apply]
      refine Finset.sum_congr rfl fun i hi => ?_
      clear hi
      induction i generalizing u with
      | zero => rfl
      | succ n ih => rw [pow_succ, pow_succ]; exact ih _)
    (finSplit K L) (fun v => rfl)

theorem archnum_dock [IsGalois K L] (σ : L ≃ₐ[K] L) (hσ : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ) :
    (SIdeleSplit.archPair K L σ).tateCard₀ = ∏ v : InfinitePlace K, Nat.card (L ≃ₐ[K] L) / infSplit K L v ∧
    (SIdeleSplit.archPair K L σ).tateCard₁ = 1 :=
  M4aHerbrand.infiniteIdele_tateCard_eq_localDegreeProd K L σ hσ (genuineDescentDatum K L)
    (Units.mapEquiv (GenuineArchAction.actInf K L σ).toMulEquiv)
    (fun x => by
      rw [genuineDescentDatum_act]
      exact (GenuineArchAction.fst_actOf K L σ _).trans rfl)
    (SIdeleSplit.archPair K L σ).derive (fun u => rfl)
    (SIdeleSplit.archPair K L σ).norm
    (fun u => by
      rw [SIdeleSplit.archPair_def, ofAddAut_norm_apply]
      refine Finset.sum_congr rfl fun i hi => ?_
      clear hi
      induction i generalizing u with
      | zero => rfl
      | succ n ih => rw [pow_succ, pow_succ]; exact ih _)
    (infSplit K L) (fun v => rfl)

theorem unitsAct_genuine_eq (τ : L ≃ₐ[K] L) (u : (AdeleRing (𝓞 L) L)ˣ) :
    (genuineDescentDatum K L).unitsAct τ u =
      letI := (M4aHerbrand.Bridge.genuineβ K L).toAlgebra
      Units.map (M4aHerbrand.GaloisTensor.actOf K L (AdeleRing (𝓞 K) K) (M4aHerbrand.Bridge.genuineTensorEquiv K L) τ :
        AdeleRing (𝓞 L) L →* AdeleRing (𝓞 L) L) u :=
  Units.ext rfl

theorem algebraMap_genuine_eq :
    (letI := (M4aHerbrand.Bridge.genuineβ K L).toAlgebra; (algebraMap (AdeleRing (𝓞 K) K) (AdeleRing (𝓞 L) L) :
      AdeleRing (𝓞 K) K →* AdeleRing (𝓞 L) L)) = (M4aHerbrand.Bridge.genuineβ K L).toMonoidHom := rfl

theorem genuineβ_injective [IsGalois K L] : Function.Injective (M4aHerbrand.Bridge.genuineβ K L) := by
  letI := (M4aHerbrand.Bridge.genuineβ K L).toAlgebra
  exact M4aHerbrand.GaloisTensor.algebraMap_injective_of_equiv K L (AdeleRing (𝓞 K) K)
    (M4aHerbrand.Bridge.genuineTensorEquiv K L)

theorem hfix_genuine [IsGalois K L] (u : (AdeleRing (𝓞 L) L)ˣ) :
    (∀ τ : L ≃ₐ[K] L, (genuineDescentDatum K L).unitsAct τ u = u) ↔
      u ∈ (Units.map (M4aHerbrand.Bridge.genuineβ K L).toMonoidHom).range := by
  letI := (M4aHerbrand.Bridge.genuineβ K L).toAlgebra
  rw [← algebraMap_genuine_eq K L,
    ← M4aHerbrand.GaloisTensor.forall_actOf_units_eq_self_iff K L (AdeleRing (𝓞 K) K)
      (M4aHerbrand.Bridge.genuineTensorEquiv K L) u]
  refine forall_congr' fun τ => ?_
  rw [unitsAct_genuine_eq K L τ u, Units.ext_iff, Units.coe_map, MonoidHom.coe_coe]

theorem h90_genuine [IsGalois K L] (u : (AdeleRing (𝓞 L) L)ˣ)
    (hall : ∀ τ : L ≃ₐ[K] L, ((genuineDescentDatum K L).unitsAct τ u)⁻¹ * u ∈ principalIdeles (𝓞 L) L) :
    u ∈ (Units.map (M4aHerbrand.Bridge.genuineβ K L).toMonoidHom).range ⊔ principalIdeles (𝓞 L) L :=
  M4aHerbrand.Hilbert90Idele.ideleClass_h90 (genuineDescentDatum K L) (M4aHerbrand.Bridge.genuineβ K L)
    (hfix_genuine K L) u hall

theorem hnorm_genuine [IsGalois K L] (u : (AdeleRing (𝓞 L) L)ˣ) :
    ∏ τ : L ≃ₐ[K] L, (genuineDescentDatum K L).unitsAct τ u =
      Units.map (M4aHerbrand.Bridge.genuineβ K L).toMonoidHom ((genuineBaseChange K L).idelicNorm u) := by
  letI := (M4aHerbrand.Bridge.genuineβ K L).toAlgebra
  have h := M4aHerbrand.GaloisTensor.prod_map_actOf_units K L (AdeleRing (𝓞 K) K)
    (M4aHerbrand.Bridge.genuineTensorEquiv K L) u
  rw [Finset.prod_congr rfl fun τ _ => unitsAct_genuine_eq K L τ u, h]
  rfl

open M4aHerbrand.SIdeleSplit in

theorem htate_genuine [IsGalois K L] [IsCyclic (L ≃ₐ[K] L)] (σ : L ≃ₐ[K] L) (hσ : ∀ τ, τ ∈ Subgroup.zpowers σ) :
    Nat.card ((ideleClassDerive (genuineDescentDatum K L) σ).ker ⧸
        ((ideleClassNorm (genuineDescentDatum K L)).range.subgroupOf (ideleClassDerive (genuineDescentDatum K L) σ).ker)) ≠ 0 ∧
    Module.finrank K L ∣
      Nat.card ((ideleClassDerive (genuineDescentDatum K L) σ).ker ⧸
        ((ideleClassNorm (genuineDescentDatum K L)).range.subgroupOf (ideleClassDerive (genuineDescentDatum K L) σ).ker)) := by
  have hU : ∀ S : Finset (HeightOneSpectrum (𝓞 K)),
      ∀ hS : (∀ u : (AdeleRing (𝓞 L) L)ˣ,
          u ∈ sIdeles K L (↑S) ↔ (genuineDescentDatum K L).unitsAct σ u ∈ sIdeles K L (↑S)),
        (sUnitPair K L (genuineDescentDatum K L) σ (↑S) hS).tateCard₀ * Nat.card (L ≃ₐ[K] L) =
          localDegreeProd K L S * (sUnitPair K L (genuineDescentDatum K L) σ (↑S) hS).tateCard₁ :=
    fun S hS => M4aKummer.ReDock.hU_dock K L (genuineDescentDatum K L) σ hσ S hS
  have hA₀ : (M4aHerbrand.SIdeleSplit.archPair K L σ).tateCard₀ = ∏ v : InfinitePlace K, Nat.card (L ≃ₐ[K] L) / infSplit K L v :=
    (archnum_dock K L σ hσ).1
  have hA₁ : (M4aHerbrand.SIdeleSplit.archPair K L σ).tateCard₁ = 1 :=
    (archnum_dock K L σ hσ).2
  obtain ⟨S, hSram⟩ := M4aHerbrand.RamifiedFinite.exists_finset_ramificationIdx_eq_one K L
  have hS : ∀ u : (AdeleRing (𝓞 L) L)ˣ,
      u ∈ sIdeles K L (↑S) ↔ (genuineDescentDatum K L).unitsAct σ u ∈ sIdeles K L (↑S) :=
    fun u => M4aHerbrand.GenuineStability.mem_sIdeles_iff_of_snd_eq K L (↑S) σ u _
      (M4aHerbrand.GenuineFiniteAction.snd_actOf K L σ (u : AdeleRing (𝓞 L) L))
  have h₁ : ∀ u : (AdeleRing (𝓞 L) L)ˣ,
      (((genuineDescentDatum K L).unitsAct σ u : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L).1 =
        M4aHerbrand.GenuineArchAction.actInf K L σ (u : AdeleRing (𝓞 L) L).1 :=
    fun u => M4aHerbrand.GenuineArchAction.fst_actOf K L σ (u : AdeleRing (𝓞 L) L)
  have h₂ : ∀ u : (AdeleRing (𝓞 L) L)ˣ,
      (((genuineDescentDatum K L).unitsAct σ u : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L).2 =
        M4aHerbrand.GenuineFiniteAction.actFin K L σ (u : AdeleRing (𝓞 L) L).2 :=
    fun u => M4aHerbrand.GenuineFiniteAction.snd_actOf K L σ (u : AdeleRing (𝓞 L) L)
  have hfin₀ : (M4aHerbrand.FinSIdele.finSIdelePair K L S σ).tateCard₀ =
      ∏ v ∈ S, Nat.card (L ≃ₐ[K] L) / finSplit K L v :=
    (finnum_dock K L σ hσ S hSram).1
  have hfin₁ : (M4aHerbrand.FinSIdele.finSIdelePair K L S σ).tateCard₁ = 1 :=
    (finnum_dock K L σ hσ S hSram).2
  have e₀ : (sIdelePair K L (genuineDescentDatum K L) σ (↑S) hS).tateCard₀ =
      (∏ v : InfinitePlace K, Nat.card (L ≃ₐ[K] L) / infSplit K L v) * ∏ v ∈ S, Nat.card (L ≃ₐ[K] L) / finSplit K L v :=
    (M4aHerbrand.SIdeleSplit.tateCard₀_sIdelePair_eq_mul K L (genuineDescentDatum K L) σ S hS h₁ h₂).trans
      (congrArg₂ (HMul.hMul : ℕ → ℕ → ℕ) hA₀ hfin₀)
  have e₁ : (sIdelePair K L (genuineDescentDatum K L) σ (↑S) hS).tateCard₁ = 1 :=
    (M4aHerbrand.SIdeleSplit.tateCard₁_sIdelePair_eq_mul K L (genuineDescentDatum K L) σ S hS h₁ h₂).trans
      ((congrArg₂ (HMul.hMul : ℕ → ℕ → ℕ) hA₁ hfin₁).trans (Nat.mul_one 1))
  have hI : (sIdelePair K L (genuineDescentDatum K L) σ (↑S) hS).tateCard₀ =
      localDegreeProd K L S * (sIdelePair K L (genuineDescentDatum K L) σ (↑S) hS).tateCard₁ := by
    rw [e₀, e₁, localDegreeProd_def]
    exact (Nat.mul_comm _ _).trans (Nat.mul_one _).symm
  have hIpos : (sIdelePair K L (genuineDescentDatum K L) σ (↑S) hS).tateCard₁ ≠ 0 := by
    rw [e₁]
    exact Nat.one_ne_zero
  have hUpos : (sUnitPair K L (genuineDescentDatum K L) σ (↑S) hS).tateCard₀ ≠ 0 :=
    M4aKummer.ReDock.hUpos_dock K L (genuineDescentDatum K L) σ hσ S hS
  rw [← IsGalois.card_aut_eq_finrank K L, ← IdeleClassPair.tateCard₀_classPair (genuineDescentDatum K L) σ hσ]
  haveI := M4aHerbrand.SIdeleFiniteness.finiteIndex_sIdeles_sup_principalIdeles K L (↑S : Set (HeightOneSpectrum (𝓞 K)))
  exact M4aHerbrand.FirstInequalityPos.tateCard₀_classPair_ne_zero_and_card_dvd K L (genuineDescentDatum K L) σ (↑S) hS hI
    (hU S hS) (mul_ne_zero hUpos hIpos)

theorem hidx_genuine [IsGalois K L] [IsCyclic (L ≃ₐ[K] L)] :
    (principalIdeles (𝓞 K) K ⊔ (genuineBaseChange K L).idelicNorm.range).index ≠ 0 ∧
    Module.finrank K L ∣ (principalIdeles (𝓞 K) K ⊔ (genuineBaseChange K L).idelicNorm.range).index := by
  obtain ⟨σ, hσ⟩ := IsCyclic.exists_generator (α := L ≃ₐ[K] L)
  rw [M4aHerbrand.NormCoset.normCoset_index_eq_tateCard (genuineDescentDatum K L) (M4aHerbrand.Bridge.genuineβ K L)
    (genuineBaseChange K L).idelicNorm σ hσ (M4aHerbrand.Bridge.genuineβ_compat K L) (genuineβ_injective K L)
    (hfix_genuine K L) (h90_genuine K L) (hnorm_genuine K L)]
  exact htate_genuine K L σ hσ

end M4aKummer.RTate
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitQuotient"
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitQuotient"

end RTateGlue
p2m_reactivate "P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.AtomCycle P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.Fibre P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.NormCoset P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand.SUnitQuotient"

p2m_open "NumberField M4aHerbrand P2MW.S_M4aHerbrand_exists_adeleBaseChange_normCoset_index_ne_zero_and_finrank_dvd.M4aHerbrand"

theorem solution
    (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [IsGalois K L] [IsCyclic (L ≃ₐ[K] L)] :
    ∃ B : AdeleBaseChange (𝓞 K) K (𝓞 L) L,
      (principalIdeles (𝓞 K) K ⊔ B.idelicNorm.range).index ≠ 0 ∧
      Module.finrank K L ∣ (principalIdeles (𝓞 K) K ⊔ B.idelicNorm.range).index :=
  ⟨M4aHerbrand.GenuineDescent.genuineBaseChange K L, M4aKummer.RTate.hidx_genuine K L⟩

