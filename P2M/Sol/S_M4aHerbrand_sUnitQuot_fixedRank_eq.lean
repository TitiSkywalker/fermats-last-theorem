module
public import Mathlib.Algebra.BigOperators.Group.Finset.Lemmas
public import Mathlib.Algebra.BigOperators.Pi
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Pi.Units
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.Torsion.Pi
public import Mathlib.Algebra.Module.Torsion.Prod
public import Mathlib.Algebra.Polynomial.Module.AEval
public import Mathlib.Algebra.Ring.Aut
public import Mathlib.Data.ZMod.Basic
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
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.TensorProduct.Tower
public import Mathlib.NumberTheory.Divisors
public import Mathlib.NumberTheory.NumberField.ClassNumber
public import Mathlib.NumberTheory.NumberField.InfinitePlace.Ramification
public import Mathlib.NumberTheory.NumberField.Units.Basic
public import Mathlib.NumberTheory.NumberField.Units.DirichletTheorem
public import Mathlib.NumberTheory.RamificationInertia.Galois
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.DedekindDomain.Factorization
public import Mathlib.RingTheory.DedekindDomain.Ideal.Lemmas
public import Mathlib.RingTheory.DedekindDomain.SInteger
public import Mathlib.RingTheory.Finiteness.Basic
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.Localization
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.Idempotents
public import Mathlib.RingTheory.IntegralClosure.IntegralRestrict
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Ring
public import Definitions.Def_M4aHerbrand_IdeleClassVocab
public import P2M.Util
public import Definitions.Def_Compat_Mathlib430
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq

section Fold_OrbitPlaces

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
p2m_open "M4aHerbrand"

p2m_open "Ideal MulAction IsDedekindDomain Ideal.IsDedekindDomain"

noncomputable section

section Fibre

variable {A B : Type*} [CommRing A] [CommRing B] [Algebra A B]
  (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [IsGaloisGroup G A B]
  (p : Ideal A)

end Fibre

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

end

end M4aHerbrand
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand"

end Fold_OrbitPlaces
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand"

section Fold_SUnitBasic

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand"

end M4aHerbrand
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand"

section NumberFieldInstance

open NumberField

noncomputable scoped instance (K : Type*) [Field K] [NumberField K]
    (T : Set (IsDedekindDomain.HeightOneSpectrum (RingOfIntegers K))) [Finite T] :
    Module.Finite ℤ (Additive ↥(T.unit K)) :=
  M4aHerbrand.moduleFinite_additive_unit T inferInstance

end NumberFieldInstance
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand"

end Fold_SUnitBasic
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand"

section Fold_CountMapFormula

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
p2m_open "M4aHerbrand"

open IsDedekindDomain IsDedekindDomain.HeightOneSpectrum FractionalIdeal Ideal

open scoped nonZeroDivisors

noncomputable section

variable {A K B L : Type*}
  [CommRing A] [IsDedekindDomain A] [Field K] [Algebra A K] [IsFractionRing A K]
  [CommRing B] [IsDedekindDomain B] [Field L] [Algebra B L] [IsFractionRing B L]
  [Algebra A B] [FaithfulSMul A B] [Algebra.IsIntegral A B] [Module.IsTorsionFree A B]

omit [FaithfulSMul A B] [Module.IsTorsionFree A B] in
theorem asIdeal_mem_primesOver_iff (w : HeightOneSpectrum B) (u : HeightOneSpectrum A) :
    w.asIdeal ∈ (u.asIdeal.primesOver B : Set (Ideal B)) ↔ underPlace (A := A) w = u := by
  constructor
  · rintro ⟨-, hover⟩
    exact HeightOneSpectrum.ext hover.over.symm
  · rintro rfl
    exact ⟨w.isPrime, ⟨rfl⟩⟩

theorem coeIdeal_finsetProd {ι : Type*} (s : Finset ι) (I : ι → Ideal B) :
    (↑(∏ i ∈ s, I i) : FractionalIdeal B⁰ L) = ∏ i ∈ s, (↑(I i) : FractionalIdeal B⁰ L) :=
  map_prod (coeIdealHom B⁰ L) I s

theorem count_finsetProd {ι : Type*} (w : HeightOneSpectrum B) (s : Finset ι)
    (I : ι → FractionalIdeal B⁰ L) (h : ∀ i ∈ s, I i ≠ 0) :
    count L w (∏ i ∈ s, I i) = ∑ i ∈ s, count L w (I i) := by
  classical
  induction s using Finset.cons_induction with
  | empty => simp [count_one]
  | cons a s ha ih =>
    rw [Finset.prod_cons, Finset.sum_cons,
      count_mul L w (h a (Finset.mem_cons_self a s))
        (Finset.prod_ne_zero_iff.mpr fun i hi => h i (Finset.mem_cons_of_mem hi)),
      ih fun i hi => h i (Finset.mem_cons_of_mem hi)]

open scoped Classical in
theorem count_coeIdeal_map_asIdeal (u : HeightOneSpectrum A) (w : HeightOneSpectrum B) :
    count L w (↑(Ideal.map (algebraMap A B) u.asIdeal) : FractionalIdeal B⁰ L)
      = if underPlace (A := A) w = u
        then (Ideal.ramificationIdx' u.asIdeal w.asIdeal : ℤ) else 0 := by
  classical
  have hPne : ∀ P ∈ (u.asIdeal.primesOver B).toFinset, P ≠ (⊥ : Ideal B) := by
    intro P hP
    rintro rfl
    refine u.ne_bot ?_
    have hover : u.asIdeal = (⊥ : Ideal B).under A := (Set.mem_toFinset.mp hP).2.over
    rwa [under_def, Ideal.comap_bot_of_injective (algebraMap A B)
      (FaithfulSMul.algebraMap_injective A B)] at hover
  rw [Ideal.map_algebraMap_eq_finsetProd_pow u.ne_bot, coeIdeal_finsetProd,
    count_finsetProd w _ _ (fun P hP =>
      coeIdeal_ne_zero.mpr (pow_ne_zero _ (hPne P hP)))]
  have hterm : ∀ P ∈ (u.asIdeal.primesOver B).toFinset,
      count L w (↑(P ^ u.asIdeal.ramificationIdx' P) : FractionalIdeal B⁰ L)
        = if P = w.asIdeal then (u.asIdeal.ramificationIdx' P : ℤ) else 0 := by
    intro P hP
    have hPmem := Set.mem_toFinset.mp hP
    have hwP : count L w (↑P : FractionalIdeal B⁰ L)
        = if (⟨P, hPmem.1, hPne P hP⟩ : HeightOneSpectrum B) = w then 1 else 0 :=
      count_maximal L w ⟨P, hPmem.1, hPne P hP⟩
    rw [coeIdeal_pow, count_pow, hwP]
    by_cases hPw : P = w.asIdeal
    · rw [if_pos (HeightOneSpectrum.ext hPw), if_pos hPw, mul_one]
    · rw [if_neg (fun hh => hPw (congrArg HeightOneSpectrum.asIdeal hh)), if_neg hPw,
        mul_zero]
  have hterm' : ∀ P ∈ (u.asIdeal.primesOver B).toFinset,
      count L w (↑(P ^ P.ramificationIdx A) : FractionalIdeal B⁰ L)
        = if P = w.asIdeal then (u.asIdeal.ramificationIdx' P : ℤ) else 0 := by
    intro P hP
    have hPmem := Set.mem_toFinset.mp hP
    haveI : P.IsPrime := hPmem.1
    haveI : P.LiesOver u.asIdeal := hPmem.2
    rw [← Ideal.ramificationIdx'_eq_ramificationIdx (p := u.asIdeal) (q := P) u.ne_bot]
    exact hterm P hP
  rw [Finset.sum_congr rfl hterm', Finset.sum_ite_eq' _ w.asIdeal _]
  by_cases h : underPlace (A := A) w = u
  · rw [if_pos h, if_pos (Set.mem_toFinset.mpr ((asIdeal_mem_primesOver_iff w u).mpr h))]
  · rw [if_neg h, if_neg fun hmem =>
      h ((asIdeal_mem_primesOver_iff w u).mp (Set.mem_toFinset.mp hmem))]

open scoped Classical in
theorem count_coeIdeal_map (w : HeightOneSpectrum B) (J : Ideal A) :
    count L w (↑(Ideal.map (algebraMap A B) J) : FractionalIdeal B⁰ L)
      = (Ideal.ramificationIdx' (underPlace (A := A) w).asIdeal w.asIdeal : ℤ)
        * count K (underPlace (A := A) w) (↑J : FractionalIdeal A⁰ K) := by
  classical
  refine UniqueFactorizationMonoid.induction_on_prime J ?_ ?_ ?_
  · rw [Submodule.zero_eq_bot, Ideal.map_bot, coeIdeal_bot, coeIdeal_bot, count_zero,
      count_zero, mul_zero]
  · intro I hI
    rw [Ideal.isUnit_iff.mp hI, Ideal.map_top]
    simp [count_one]
  · intro I p' hI hp' ih
    have hp'prime : p'.IsPrime := Ideal.isPrime_of_prime hp'
    have hp'ne : p' ≠ ⊥ := by rw [← Submodule.zero_eq_bot]; exact hp'.ne_zero
    have hIne : I ≠ ⊥ := by rw [← Submodule.zero_eq_bot]; exact hI
    set u' : HeightOneSpectrum A := ⟨p', hp'prime, hp'ne⟩ with hu'
    have hmapp' : Ideal.map (algebraMap A B) p' ≠ ⊥ := Ideal.map_ne_bot_of_ne_bot hp'ne
    have hmapI : Ideal.map (algebraMap A B) I ≠ ⊥ := Ideal.map_ne_bot_of_ne_bot hIne
    have hcm : count K (underPlace (A := A) w) (↑p' : FractionalIdeal A⁰ K)
        = if u' = underPlace (A := A) w then 1 else 0 :=
      count_maximal K (underPlace (A := A) w) u'
    rw [Ideal.map_mul, coeIdeal_mul, coeIdeal_mul,
      count_mul L w (coeIdeal_ne_zero.mpr hmapp') (coeIdeal_ne_zero.mpr hmapI),
      count_mul K (underPlace (A := A) w) (coeIdeal_ne_zero.mpr hp'ne)
        (coeIdeal_ne_zero.mpr hIne),
      ih, count_coeIdeal_map_asIdeal u' w, hcm]
    by_cases h : underPlace (A := A) w = u'
    · rw [if_pos h, if_pos h.symm, ← h]
      ring
    · rw [if_neg h, if_neg fun hh => h hh.symm]
      ring

theorem count_spanSingleton_algebraMap
    [Algebra K L] [Algebra A L] [IsScalarTower A B L] [IsScalarTower A K L]
    (w : HeightOneSpectrum B) (x : Kˣ) :
    count L w (spanSingleton B⁰ (algebraMap K L (x : K)))
      = (Ideal.ramificationIdx' (underPlace (A := A) w).asIdeal w.asIdeal : ℤ)
        * count K (underPlace (A := A) w) (spanSingleton A⁰ (x : K)) := by
  obtain ⟨⟨r, s⟩, hx⟩ := IsLocalization.mk'_surjective (M := A⁰) (S := K) (x : K)
  change IsLocalization.mk' K r s = (x : K) at hx
  have hr : r ≠ 0 := by
    rintro rfl
    rw [IsLocalization.mk'_zero] at hx
    exact x.ne_zero hx.symm
  have hrB : algebraMap A B r ≠ 0 := by
    rw [Ne, FaithfulSMul.algebraMap_eq_zero_iff]
    exact hr
  have hsB : algebraMap A B (s : A) ≠ 0 := by
    rw [Ne, FaithfulSMul.algebraMap_eq_zero_iff]
    exact nonZeroDivisors.coe_ne_zero s
  have hxL : algebraMap K L (x : K)
      = IsLocalization.mk' L (algebraMap A B r)
          (⟨algebraMap A B (s : A), mem_nonZeroDivisors_of_ne_zero hsB⟩ : B⁰) := by
    rw [← hx, IsFractionRing.mk'_eq_div, IsFractionRing.mk'_eq_div, map_div₀]
    congr 1
    · rw [← IsScalarTower.algebraMap_apply A K L, IsScalarTower.algebraMap_apply A B L]
    · show algebraMap K L (algebraMap A K (s : A)) = algebraMap B L (algebraMap A B (s : A))
      rw [← IsScalarTower.algebraMap_apply A K L, IsScalarTower.algebraMap_apply A B L]
  have hspanr : (Ideal.span {algebraMap A B r} : Ideal B)
      = Ideal.map (algebraMap A B) (Ideal.span {r}) := by
    rw [Ideal.map_span, Set.image_singleton]
  have hspans : (Ideal.span {algebraMap A B (s : A)} : Ideal B)
      = Ideal.map (algebraMap A B) (Ideal.span {(s : A)}) := by
    rw [Ideal.map_span, Set.image_singleton]
  have hsr : (Ideal.span {r} : Ideal A) ≠ 0 := by
    rw [Submodule.zero_eq_bot, Ne, Ideal.span_singleton_eq_bot]
    exact hr
  have hss : (Ideal.span {(s : A)} : Ideal A) ≠ 0 := by
    rw [Submodule.zero_eq_bot, Ne, Ideal.span_singleton_eq_bot]
    exact nonZeroDivisors.coe_ne_zero s
  have hsrB : (Ideal.span {algebraMap A B r} : Ideal B) ≠ 0 := by
    rw [Submodule.zero_eq_bot, Ne, Ideal.span_singleton_eq_bot]
    exact hrB
  have hssB : (Ideal.span {algebraMap A B (s : A)} : Ideal B) ≠ 0 := by
    rw [Submodule.zero_eq_bot, Ne, Ideal.span_singleton_eq_bot]
    exact hsB
  rw [hxL, ← hx, count_spanSingleton_mk' (K := L) w hrB _,
    count_spanSingleton_mk' (K := K) (underPlace (A := A) w) hr s]
  have e1 : ((Associates.mk w.asIdeal).count
        (Associates.mk (Ideal.span {algebraMap A B r} : Ideal B)).factors : ℤ)
      = (Ideal.ramificationIdx' (underPlace (A := A) w).asIdeal w.asIdeal : ℤ)
        * ((Associates.mk (underPlace (A := A) w).asIdeal).count
            (Associates.mk (Ideal.span {r} : Ideal A)).factors : ℤ) := by
    rw [← count_coe L w hsrB, ← count_coe K (underPlace (A := A) w) hsr, hspanr,
      count_coeIdeal_map (K := K) w (Ideal.span {r})]
  have e2 : ((Associates.mk w.asIdeal).count
        (Associates.mk (Ideal.span {algebraMap A B (s : A)} : Ideal B)).factors : ℤ)
      = (Ideal.ramificationIdx' (underPlace (A := A) w).asIdeal w.asIdeal : ℤ)
        * ((Associates.mk (underPlace (A := A) w).asIdeal).count
            (Associates.mk (Ideal.span {(s : A)} : Ideal A)).factors : ℤ) := by
    rw [← count_coe L w hssB, ← count_coe K (underPlace (A := A) w) hss, hspans,
      count_coeIdeal_map (K := K) w (Ideal.span {(s : A)})]
  rw [e1, e2]
  ring

end
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand"

end M4aHerbrand
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand"

end Fold_CountMapFormula
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand"

section Fold_CyclicRationalClassification

open Polynomial

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand"

section Classification

variable {M : Type u} {N : Type v}
  [AddCommGroup M] [Module ℚ[X] M] [Module ℚ M] [IsScalarTower ℚ ℚ[X] M]
  [AddCommGroup N] [Module ℚ[X] N] [Module ℚ N] [IsScalarTower ℚ ℚ[X] N]

end Classification
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand"

end M4aHerbrand.CyclicRational
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand"

end Fold_CyclicRationalClassification
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational"

section Fold_CyclicRationalFixedRanks

open Polynomial

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace CyclicRational
p2m_open "M4aHerbrand"

universe u v

variable {M : Type u} [AddCommGroup M] [Module ℚ[X] M] [Module ℚ M] [IsScalarTower ℚ ℚ[X] M]

variable {N : Type v} [AddCommGroup N] [Module ℚ[X] N] [Module ℚ N] [IsScalarTower ℚ ℚ[X] N]

end M4aHerbrand.CyclicRational
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational"

end Fold_CyclicRationalFixedRanks
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational"

section Fold_CyclicRationalEndomorphism

open Polynomial

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace CyclicRational
p2m_open "M4aHerbrand"

universe u v

variable {V : Type u} [AddCommGroup V] [Module ℚ V]

variable {W : Type v} [AddCommGroup W] [Module ℚ W]

end M4aHerbrand.CyclicRational
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational"

end Fold_CyclicRationalEndomorphism
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational"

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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational"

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

private theorem ofAddAut_norm_apply (hσ : σ ^ n = 1) (a : A) :
    (ofAddAut σ n hσ).norm a = ∑ i ∈ range n, (σ ^ i) a := by
  show (∑ i ∈ range n, (σ ^ i).toAddMonoidHom) a = _
  simp only [AddMonoidHom.finsetSum_apply, AddEquiv.coe_toAddMonoidHom]

end Cyclic
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational"

end HerbrandPair
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair"

section Gates

open HerbrandPair

private def negAddAut (B : Type*) [AddCommGroup B] : AddAut B where
  toFun := Neg.neg
  invFun := Neg.neg
  left_inv := neg_neg
  right_inv := neg_neg
  map_add' := neg_add

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT"

end Fold_HerbrandQuotient
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT"

section Fold_HerbrandQuotientMultiplicative

open Finset

namespace M4aLocalCFT

section ExactCycle

variable {G₀ G₁ G₂ G₃ G₄ G₅ : Type*}
  [AddCommGroup G₀] [AddCommGroup G₁] [AddCommGroup G₂]
  [AddCommGroup G₃] [AddCommGroup G₄] [AddCommGroup G₅]

end ExactCycle
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT"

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

@[simps derive norm]
noncomputable def swap (P : HerbrandPair A) : HerbrandPair A where
  derive := P.norm
  norm := P.derive
  derive_norm := P.norm_derive
  norm_derive := P.derive_norm

@[scoped simp] theorem tateCard₀_swap : P.swap.tateCard₀ = P.tateCard₁ := rfl

@[scoped simp] theorem tateCard₁_swap : P.swap.tateCard₁ = P.tateCard₀ := rfl

@[scoped simp] theorem swap_swap : P.swap.swap = P := rfl

end HerbrandPair
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT"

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
    simpa [neg_add_rev, sub_eq_add_neg, add_comm] using this
  · intro h
    have := T.P.derive.range.neg_mem h
    simpa [neg_sub, sub_eq_neg_add] using this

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

private theorem tateQuot_mk_eq_mk {α : Type*} [AddCommGroup α] {K S : AddSubgroup α}
    (x y : K) :
    (QuotientAddGroup.mk x : K ⧸ S.addSubgroupOf K) = QuotientAddGroup.mk y ↔
      (x : α) - y ∈ S := by
  rw [QuotientAddGroup.eq, AddSubgroup.mem_addSubgroupOf]
  constructor
  · intro h
    have := S.neg_mem h
    simpa [sub_eq_add_neg, add_comm] using this
  · intro h
    have := S.neg_mem h
    simpa [neg_sub, sub_eq_neg_add] using this

private theorem tateQuot_mk_eq_zero {α : Type*} [AddCommGroup α] {K S : AddSubgroup α}
    (x : K) :
    (QuotientAddGroup.mk x : K ⧸ S.addSubgroupOf K) = 0 ↔ (x : α) ∈ S := by
  rw [QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_addSubgroupOf]

end HerbrandTriple
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple"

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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple"

end Fold_HerbrandQuotientMultiplicative
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple"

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
  simp [Finset.sum_const, Finset.card_range]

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
    AddSubgroup.mem_addSubgroupOf, AddMonoidHom.mem_range]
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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple"

end LocalUnitsCohomology
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology"
end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology"

end Fold_LocalUnitsCohomology
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology"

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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

end Fold_InducedModuleCohTrivial
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

section Stability

variable (P : HerbrandPair A) (Q : HerbrandPair B) (f : A →+ B)

end Stability
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

namespace HerbrandTriple

end HerbrandTriple
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

section Gates

open LocalUnitsCohomology

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

end Fold_HerbrandLatticeComparison
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

end Fold_DenominatorClearing
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

section Fold_OrbitCount

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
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

noncomputable def orbitQuotientFinitePlacesOverEquiv (S' : Set (HeightOneSpectrum A)) :
    orbitRel.Quotient G ↥(finitePlacesOver (B := B) S') ≃ ↥S' := by
  refine Equiv.ofBijective
    (Quotient.lift
      (fun w : ↥(finitePlacesOver (B := B) S') =>
        (⟨underPlace (A := A) w.1, w.2⟩ : ↥S')) ?_) ⟨?_, ?_⟩
  · rintro w₁ w₂ h
    obtain ⟨σ, hσ⟩ := MulAction.mem_orbit_iff.mp (MulAction.orbitRel_apply.mp h)
    subst hσ
    exact Subtype.ext (underPlace_smul (A := A) G σ w₂.1)
  · intro qa qb
    refine Quotient.inductionOn₂ qa qb ?_
    intro w₁ w₂ hf
    have hv : underPlace (A := A) w₁.1 = underPlace (A := A) w₂.1 :=
      congrArg Subtype.val hf
    have hQ₁ : w₁.1.asIdeal ∈
        ((underPlace (A := A) w₂.1).asIdeal.primesOver B : Set (Ideal B)) := by
      refine ⟨w₁.1.isPrime, ⟨?_⟩⟩
      rw [← hv]
      rfl
    have hQ₂ : w₂.1.asIdeal ∈
        ((underPlace (A := A) w₂.1).asIdeal.primesOver B : Set (Ideal B)) :=
      ⟨w₂.1.isPrime, ⟨rfl⟩⟩
    obtain ⟨σ, hσ⟩ := MulAction.exists_smul_eq G
      (⟨w₂.1.asIdeal, hQ₂⟩ : (underPlace (A := A) w₂.1).asIdeal.primesOver B)
      ⟨w₁.1.asIdeal, hQ₁⟩
    have hσ' : σ • w₂.1.asIdeal = w₁.1.asIdeal := by
      have h := congrArg Subtype.val hσ
      rwa [Ideal.coe_smul_primesOver] at h
    refine Quotient.sound (MulAction.orbitRel_apply.mpr (MulAction.mem_orbit_iff.mpr
      ⟨σ, ?_⟩))
    exact Subtype.ext (HeightOneSpectrum.ext hσ')
  · intro v
    obtain ⟨Q⟩ :=
      (inferInstance : Nonempty ((v : HeightOneSpectrum A).asIdeal.primesOver B))
    have hu : underPlace (A := A)
        (placeOfPrimesOver (A := A) (v : HeightOneSpectrum A) Q)
        = (v : HeightOneSpectrum A) :=
      HeightOneSpectrum.ext (by rw [underPlace_asIdeal]; exact Q.2.2.over.symm)
    refine ⟨Quotient.mk _
      ⟨placeOfPrimesOver (A := A) (v : HeightOneSpectrum A) Q, ?_⟩, ?_⟩
    · show underPlace (A := A)
        (placeOfPrimesOver (A := A) (v : HeightOneSpectrum A) Q) ∈ S'
      rw [hu]
      exact v.2
    · exact Subtype.ext hu

end PlacesAction
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

end
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

end M4aHerbrand
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

end Fold_OrbitCount
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

section Gates

private theorem negAddAut_apply (a : ℤ) : negAddAut ℤ a = -a := rfl

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule"

end SemilocalHerbrand
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand"

end Fold_SemilocalHerbrand
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand"

section Fold_IdempotentCycleShapiro

set_option autoImplicit false

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace IdempotentCycle
p2m_open "M4aHerbrand"

open M4aLocalCFT M4aLocalCFT.HerbrandPair M4aLocalCFT.SemilocalHerbrand M4aLocalCFT.LocalUnitsCohomology

section Transport

variable {A B : Type*} [AddCommGroup A] [AddCommGroup B]

end Transport
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand"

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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand"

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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand"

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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand"

section Equivariance

variable {C : Type*} [CommRing C] {d : ℕ} [NeZero d]
variable (σ : C ≃+* C) (e : ZMod d → C) (he : CompleteOrthogonalIdempotents e) (hσe : ∀ i, σ (e i) = e (i + 1))

def cornerAut : Corner e he ≃+* Corner e he :=
  cornerCongr e he (σ ^ d) (pow_d_apply_e σ e hσe 0)

@[scoped simp] theorem cornerAut_val (y : Corner e he) : (cornerAut σ e he hσe y).1 = (σ ^ d) y.1 := rfl

end Equivariance
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand"

section Units

variable {C : Type*} [CommRing C] {d : ℕ} [NeZero d]
variable (σ : C ≃+* C) (e : ZMod d → C) (he : CompleteOrthogonalIdempotents e) (hσe : ∀ i, σ (e i) = e (i + 1))

end Units
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand"

section Shapiro

variable {C : Type*} [CommRing C] {d : ℕ} [NeZero d]
variable (σ : C ≃+* C) (e : ZMod d → C) (he : CompleteOrthogonalIdempotents e) (hσe : ∀ i, σ (e i) = e (i + 1))

end Shapiro
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand"

section Controls

variable (R : Type*) [CommRing R] (d : ℕ) [NeZero d]

end Controls
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand"

end M4aHerbrand.IdempotentCycle
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand"

end Fold_IdempotentCycleShapiro
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"

section Fold_HerbrandPi

set_option autoImplicit false

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace HerbrandPi
p2m_open "M4aHerbrand"

open M4aLocalCFT M4aLocalCFT.HerbrandPair M4aHerbrand.IdempotentCycle Finset

section Pi

variable {ι : Type*} {A : ι → Type*} [∀ i, AddCommGroup (A i)]

variable (P : ∀ i, HerbrandPair (A i))

end Pi
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"

section PiAut

variable {ι : Type*} {A : ι → Type*} [∀ i, AddCommGroup (A i)] (α : ∀ i, AddAut (A i))

end PiAut
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"

section ProdAut

variable {A B : Type*} [AddCommGroup A] [AddCommGroup B] (α : AddAut A) (β : AddAut B)

end ProdAut
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"

end M4aHerbrand.HerbrandPi
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"

section Battery

end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"

end Fold_HerbrandPi
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"

section Fold_LocalDegreeProd

set_option autoImplicit false

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace LocalDegree
p2m_open "M4aHerbrand"

open NumberField IsDedekindDomain

variable (K L : Type*) [Field K] [Field L] [Algebra K L]

private noncomputable def finSplit (v : HeightOneSpectrum (𝓞 K)) : ℕ :=
  Nat.card {w : HeightOneSpectrum (𝓞 L) // w.under (𝓞 K) = v}

private noncomputable def infSplit (v : InfinitePlace K) : ℕ :=
  Nat.card {w : InfinitePlace L // InfinitePlace.comap w (algebraMap K L) = v}

variable [NumberField K]

private noncomputable def localDegreeProd (S : Finset (HeightOneSpectrum (𝓞 K))) : ℕ :=
  (∏ v ∈ S, Nat.card (L ≃ₐ[K] L) / finSplit K L v) * ∏ v : InfinitePlace K, Nat.card (L ≃ₐ[K] L) / infSplit K L v

end M4aHerbrand.LocalDegree
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"

section Battery
open M4aHerbrand.LocalDegree
end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"

section ed19Prints
open M4aHerbrand.LocalDegree
set_option pp.deepTerms true in
set_option pp.funBinderTypes true in
#check @localDegreeProd
end ed19Prints
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"

end Fold_LocalDegreeProd
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"

section Fold_PlacePermLattice

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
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

theorem permLatticeAut_pow (π : Equiv.Perm X) (k : ℕ) : permLatticeAut π ^ k = permLatticeAut (π ^ k) := by
  rw [← permLatticeAutHom_apply, ← map_pow, permLatticeAutHom_apply]

end Generic
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"

section GroupForm

variable {G X Y : Type*} [Group G] [Finite G]

end GroupForm
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"

end M4aHerbrand.PermLattice
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle"

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace PlacePermLattice
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.LocalDegree"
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

omit [IsGalois K L] in

theorem finite_placesOver (S : Finset (HeightOneSpectrum (𝓞 K))) :
    Finite ↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))} := by
  have heq : {w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}
      = finitePlacesOver (A := 𝓞 K) (B := 𝓞 L) ↑S :=
    Set.ext fun w => by
      show w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K))) ↔ underPlace (A := 𝓞 K) w ∈ (↑S : Set _)
      rw [show underPlace (A := 𝓞 K) w = w.under (𝓞 K) from HeightOneSpectrum.ext rfl]
  rw [heq]
  exact Finite.of_equiv _ (finitePlacesOverEquivSigma (A := 𝓞 K) (B := 𝓞 L) ↑S).symm

end FinitePlaces
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice"

section InfinitePlaces

variable (K L : Type*) [Field K] [Field L] [Algebra K L]

def infPermAut (σ : L ≃ₐ[K] L) : AddAut (InfinitePlace L → ℤ) :=
  permLatticeAut (MulAction.toPermHom (L ≃ₐ[K] L) (InfinitePlace L) σ)

@[scoped simp] theorem infPermAut_apply (σ : L ≃ₐ[K] L) (f : InfinitePlace L → ℤ) (w : InfinitePlace L) :
    infPermAut K L σ f w = f (σ⁻¹ • w) :=
  rfl

variable [NumberField K] [NumberField L] [IsGalois K L]

end InfinitePlaces
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice"

end M4aHerbrand.PlacePermLattice
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice"

end
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

section Battery
end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

section ed19Prints
set_option pp.deepTerms true
set_option pp.funBinderTypes true
end ed19Prints
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

end Fold_PlacePermLattice
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

section Fold_FirstInequalityAssembly

open Finset

namespace M4aLocalCFT

namespace FirstInequality

open HerbrandPair LocalUnitsCohomology

variable {U I C : Type} [AddCommGroup U] [AddCommGroup I] [AddCommGroup C]

private noncomputable def quadraticSplitTriple : HerbrandTriple ℤ (ℤ × ℤ) ℤ :=
  prodTriple (intCyclicPair 2) (intCyclicPair 2)

end FirstInequality
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

end Fold_FirstInequalityAssembly
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

section Fold_FirstInequalityShape

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace FirstInequalityShape
p2m_open "M4aHerbrand"

open M4aLocalCFT M4aLocalCFT.HerbrandPair

section Equivariant

variable {A B : Type*} [AddCommGroup A] [AddCommGroup B]
  (σ : AddAut A) (τ : AddAut B) (f : A →+ B) (hf : ∀ a, f (σ a) = τ (f a))

end Equivariant
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

section Quot

variable {A : Type*} [AddCommGroup A] (σ : AddAut A) (H : AddSubgroup A)

end Quot
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

section Hexagon

variable {A B C : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]

end Hexagon
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

section Shape

variable {U I C : Type*} [AddCommGroup U] [AddCommGroup I] [AddCommGroup C]

end Shape
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

section Control

end Control
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

end M4aHerbrand.FirstInequalityShape
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

end
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

end Fold_FirstInequalityShape
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

section Fold_RationalData

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace RationalData
p2m_open "M4aHerbrand"

open TensorProduct M4aLocalCFT M4aLocalCFT.HerbrandPair

private theorem flat_int_rat : Module.Flat ℤ ℚ :=
  IsLocalization.flat ℚ (nonZeroDivisors ℤ)

attribute [local instance] flat_int_rat

section Denominators

variable {U V : Type*} [AddCommGroup U] [AddCommGroup V] [Module ℚ V]

end Denominators
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

section Comp

variable (A B : Type*) [AddCommGroup A] [AddCommGroup B]

def compEmbed (φ : ℚ ⊗[ℤ] A ≃ₗ[ℚ] ℚ ⊗[ℤ] B) : A →+ ℚ ⊗[ℤ] B :=
  φ.toLinearMap.toAddMonoidHom.comp (hullEmbed A)

@[scoped simp] theorem compEmbed_apply (φ : ℚ ⊗[ℤ] A ≃ₗ[ℚ] ℚ ⊗[ℤ] B) (a : A) : compEmbed A B φ a = φ (hullEmbed A a) := rfl

end Comp
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

section CrossEquation

universe u

variable {A B : Type u} [AddCommGroup A] [AddCommGroup B]
  [Module.Finite ℤ A] [Module.Free ℤ A] [Module.Finite ℤ B] [Module.Free ℤ B]

end CrossEquation
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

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

def fixedSubmodule (σ : AddAut A) : Submodule ℤ A :=
  LinearMap.ker (intLin A σ - 1)

theorem mem_fixedSubmodule_iff (σ : AddAut A) (a : A) : a ∈ fixedSubmodule A σ ↔ σ a = a := by
  show a ∈ LinearMap.ker (intLin A σ - 1) ↔ σ a = a
  rw [LinearMap.mem_ker, LinearMap.sub_apply, Module.End.one_apply, sub_eq_zero, intLin_apply]

end FixedRanks
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

section CrossEquationOfRanks

universe u

variable {A B : Type u} [AddCommGroup A] [AddCommGroup B]
  [Module.Finite ℤ A] [Module.IsTorsionFree ℤ A] [Module.Finite ℤ B] [Module.IsTorsionFree ℤ B]

end CrossEquationOfRanks
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

section Products

variable (A B : Type*) [AddCommGroup A] [AddCommGroup B]

end Products
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

end M4aHerbrand.RationalData
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice"

end
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

section Battery
end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

section ed19Prints
set_option pp.deepTerms true
set_option pp.funBinderTypes true
end ed19Prints
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

end Fold_RationalData
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

section Fold_PermFixedRank

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace PermFixedRank
p2m_open "M4aHerbrand"

open M4aHerbrand.PermLattice M4aHerbrand.RationalData

section Generic

variable {X : Type*}

theorem mem_fixedSubmodule_permLatticeAut_iff (π : Equiv.Perm X) (f : X → ℤ) :
    f ∈ fixedSubmodule (X → ℤ) (permLatticeAut π) ↔ ∀ x, f (π x) = f x := by
  rw [mem_fixedSubmodule_iff]
  constructor
  · intro h x
    have hx := congrFun h (π x)
    rw [permLatticeAut_apply, Equiv.symm_apply_apply] at hx
    exact hx.symm
  · intro h
    funext x
    rw [permLatticeAut_apply]
    have hx := h (π.symm x)
    rw [Equiv.apply_symm_apply] at hx
    exact hx.symm

theorem apply_zpow_eq_of_invariant (π : Equiv.Perm X) (f : X → ℤ) (h : ∀ x, f (π x) = f x) (k : ℤ) (x : X) :
    f ((π ^ k) x) = f x := by
  have hinv : ∀ y, f (π⁻¹ y) = f y := fun y => by
    have hy := h (π⁻¹ y)
    rw [show π (π⁻¹ y) = y from π.apply_symm_apply y] at hy
    exact hy.symm
  induction k using Int.induction_on generalizing x with
  | zero => rfl
  | succ k ih => rw [zpow_add_one, Equiv.Perm.mul_apply, ih, h]
  | pred k ih => rw [zpow_sub_one, Equiv.Perm.mul_apply, ih, hinv]

theorem apply_eq_of_orbitRel (π : Equiv.Perm X) (f : X → ℤ) (h : ∀ x, f (π x) = f x) {a b : X}
    (hab : MulAction.orbitRel (Subgroup.zpowers π) X a b) : f a = f b := by
  obtain ⟨g, rfl⟩ := MulAction.orbitRel_apply.mp hab
  obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp g.2
  show f ((g : Equiv.Perm X) b) = f b
  rw [← hk]
  exact apply_zpow_eq_of_invariant π f h k b

def fixedSubmodulePermEquiv (π : Equiv.Perm X) :
    fixedSubmodule (X → ℤ) (permLatticeAut π) ≃ₗ[ℤ] (MulAction.orbitRel.Quotient (Subgroup.zpowers π) X → ℤ) where
  toFun f := Quotient.lift f.1 fun _ _ hab =>
    apply_eq_of_orbitRel π f.1 ((mem_fixedSubmodule_permLatticeAut_iff π f.1).1 f.2) hab
  invFun g := ⟨fun x => g (Quotient.mk (MulAction.orbitRel (Subgroup.zpowers π) X) x),
    (mem_fixedSubmodule_permLatticeAut_iff π _).2 fun x => congrArg g (Quotient.sound
      (MulAction.orbitRel_apply.mpr (MulAction.mem_orbit x (⟨π, Subgroup.mem_zpowers π⟩ : Subgroup.zpowers π))))⟩
  left_inv _ := rfl
  right_inv _ := funext fun q => Quotient.inductionOn q fun _ => rfl
  map_add' _ _ := funext fun q => Quotient.inductionOn q fun _ => rfl
  map_smul' _ _ := funext fun q => Quotient.inductionOn q fun _ => rfl

theorem finrank_fixedSubmodule_permLatticeAut [Finite X] (π : Equiv.Perm X) :
    Module.finrank ℤ (fixedSubmodule (X → ℤ) (permLatticeAut π))
      = Nat.card (MulAction.orbitRel.Quotient (Subgroup.zpowers π) X) := by
  classical
  haveI : Fintype (MulAction.orbitRel.Quotient (Subgroup.zpowers π) X) := Fintype.ofFinite _
  rw [LinearEquiv.finrank_eq (fixedSubmodulePermEquiv π), Module.finrank_fintype_fun_eq_card, Nat.card_eq_fintype_card]

end Generic
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

section Instance

open NumberField IsDedekindDomain M4aHerbrand.PlacePermLattice

theorem placePermAut_pow (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]
    (σ : L ≃ₐ[K] L) (S : Set (HeightOneSpectrum (𝓞 K))) (e : ℕ) :
    placePermAut K L σ S ^ e = permLatticeAut (galPermSL K L S (σ ^ e)) := by
  show permLatticeAut (galPermSL K L S σ) ^ e = permLatticeAut (galPermSL K L S (σ ^ e))
  rw [permLatticeAut_pow, map_pow]

theorem infPermAut_pow (K L : Type*) [Field K] [Field L] [Algebra K L] (σ : L ≃ₐ[K] L) (e : ℕ) :
    infPermAut K L σ ^ e = permLatticeAut (MulAction.toPermHom (L ≃ₐ[K] L) (InfinitePlace L) (σ ^ e)) := by
  show permLatticeAut (MulAction.toPermHom (L ≃ₐ[K] L) (InfinitePlace L) σ) ^ e
    = permLatticeAut (MulAction.toPermHom (L ≃ₐ[K] L) (InfinitePlace L) (σ ^ e))
  rw [permLatticeAut_pow, map_pow]

theorem finrank_fixedSubmodule_placePermAut_pow (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L] [IsGalois K L] (σ : L ≃ₐ[K] L) (S : Finset (HeightOneSpectrum (𝓞 K))) (e : ℕ) :
    Module.finrank ℤ (fixedSubmodule
        (↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))} → ℤ)
        (placePermAut K L σ ↑S ^ e))
      = Nat.card (MulAction.orbitRel.Quotient (Subgroup.zpowers (galPermSL K L ↑S (σ ^ e)))
          ↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}) := by
  haveI := finite_placesOver K L S
  rw [placePermAut_pow, finrank_fixedSubmodule_permLatticeAut]

theorem finrank_fixedSubmodule_infPermAut_pow (K L : Type*) [Field K] [Field L] [NumberField L] [Algebra K L]
    (σ : L ≃ₐ[K] L) (e : ℕ) :
    Module.finrank ℤ (fixedSubmodule (InfinitePlace L → ℤ) (infPermAut K L σ ^ e))
      = Nat.card (MulAction.orbitRel.Quotient
          (Subgroup.zpowers (MulAction.toPermHom (L ≃ₐ[K] L) (InfinitePlace L) (σ ^ e))) (InfinitePlace L)) := by
  rw [infPermAut_pow, finrank_fixedSubmodule_permLatticeAut]

end Instance
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

end M4aHerbrand.PermFixedRank
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

end
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

section Battery
end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

section ed19Prints
set_option pp.deepTerms true
set_option pp.funBinderTypes true
end ed19Prints
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

end Fold_PermFixedRank
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

section Fold_SUnitDescent

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
p2m_open "M4aHerbrand"

open IsDedekindDomain IsDedekindDomain.HeightOneSpectrum FractionalIdeal Ideal

open scoped nonZeroDivisors

noncomputable section

section FieldHalf

variable (K L : Type*) [Field K] [Field L] [Algebra K L]

def unitsFixedSubgroup : Subgroup Lˣ where
  carrier := {x : Lˣ | ∀ σ : L ≃ₐ[K] L, σ (x : L) = (x : L)}
  one_mem' := fun σ => map_one σ
  mul_mem' := by
    intro x y hx hy σ
    rw [Units.val_mul, map_mul, hx σ, hy σ]
  inv_mem' := by
    intro x hx σ
    rw [Units.val_inv_eq_inv_val, map_inv₀, hx σ]

theorem mem_unitsFixedSubgroup_iff {x : Lˣ} :
    x ∈ unitsFixedSubgroup K L ↔ ∀ σ : L ≃ₐ[K] L, σ (x : L) = (x : L) :=
  Iff.rfl

def unitsBaseMap : Kˣ →* Lˣ := Units.map (algebraMap K L : K →* L)

@[scoped simp] theorem unitsBaseMap_coe (y : Kˣ) :
    ((unitsBaseMap K L y : Lˣ) : L) = algebraMap K L (y : K) := rfl

theorem unitsBaseMap_injective : Function.Injective (unitsBaseMap K L) := by
  intro a b hab
  ext
  exact (algebraMap K L).injective (congrArg (fun u : Lˣ => (u : L)) hab)

theorem unitsBaseMap_mem_unitsFixedSubgroup (y : Kˣ) :
    unitsBaseMap K L y ∈ unitsFixedSubgroup K L := fun σ => by
  rw [unitsBaseMap_coe]
  exact σ.commutes (y : K)

theorem mem_unitsFixedSubgroup_iff_mem_range [FiniteDimensional K L] [IsGalois K L]
    (x : Lˣ) :
    x ∈ unitsFixedSubgroup K L ↔ x ∈ (unitsBaseMap K L).range := by
  constructor
  · intro hx
    have hmem : (x : L) ∈ Set.range (algebraMap K L) :=
      (IsGalois.mem_range_algebraMap_iff_fixed (F := K) (x : L)).mpr fun σ => hx σ
    have hmeminv : ((x⁻¹ : Lˣ) : L) ∈ Set.range (algebraMap K L) :=
      (IsGalois.mem_range_algebraMap_iff_fixed (F := K) _).mpr fun σ =>
        (unitsFixedSubgroup K L).inv_mem hx σ
    obtain ⟨a, ha⟩ := hmem
    obtain ⟨b, hb⟩ := hmeminv
    have hab : algebraMap K L (a * b) = algebraMap K L 1 := by
      rw [map_mul, ha, hb, map_one]
      exact_mod_cast x.mul_inv
    have hab1 : a * b = 1 := (algebraMap K L).injective hab
    exact ⟨Units.mkOfMulEqOne a b hab1, Units.ext (ha)⟩
  · rintro ⟨y, rfl⟩
    exact unitsBaseMap_mem_unitsFixedSubgroup K L y

end FieldHalf
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

section SupportHalf

variable {A K B L : Type*}
  [CommRing A] [IsDedekindDomain A] [Field K] [Algebra A K] [IsFractionRing A K]
  [CommRing B] [IsDedekindDomain B] [Field L] [Algebra B L] [IsFractionRing B L]
  [Algebra A B] [FaithfulSMul A B] [Algebra.IsIntegral A B] [Module.IsTorsionFree A B]
  [Algebra K L] [Algebra A L] [IsScalarTower A B L] [IsScalarTower A K L]

omit [FaithfulSMul A B] in
theorem ramificationIdx_underPlace_ne_zero (w : HeightOneSpectrum B) :
    Ideal.ramificationIdx' (underPlace (A := A) w).asIdeal w.asIdeal ≠ 0 := by
  refine IsDedekindDomain.ramificationIdx_ne_zero
    (Ideal.map_ne_bot_of_ne_bot (underPlace (A := A) w).ne_bot) w.isPrime ?_
  exact Ideal.map_comap_le

theorem unitsBaseMap_mem_unit_iff (T : Set (HeightOneSpectrum A)) (y : Kˣ) :
    unitsBaseMap K L y ∈ (finitePlacesOver (B := B) T).unit L ↔ y ∈ T.unit K := by
  rw [mem_unit_iff_count, mem_unit_iff_count]
  constructor
  · intro h v hv
    haveI := v.isPrime
    obtain ⟨Q⟩ := (inferInstance : Nonempty (v.asIdeal.primesOver B))
    set w := placeOfPrimesOver (A := A) v Q with hwdef
    have huw : underPlace (A := A) w = v :=
      HeightOneSpectrum.ext (by rw [underPlace_asIdeal]; exact Q.2.2.over.symm)
    have hw : w ∉ finitePlacesOver (B := B) T := by
      rw [mem_finitePlacesOver, huw]; exact hv
    have h0 := h w hw
    rw [unitsBaseMap_coe, count_spanSingleton_algebraMap (A := A) w y, huw] at h0
    rcases mul_eq_zero.mp h0 with he | hc
    · refine absurd (Int.natCast_eq_zero.mp he) ?_
      rw [← huw]
      exact ramificationIdx_underPlace_ne_zero (A := A) w
    · exact hc
  · intro h w hw
    rw [unitsBaseMap_coe, count_spanSingleton_algebraMap (A := A) w y]
    rw [mem_finitePlacesOver] at hw
    rw [h (underPlace (A := A) w) hw, mul_zero]

theorem unitsFixedSubgroup_inf_sUnit_eq_map (T : Set (HeightOneSpectrum A))
    [FiniteDimensional K L] [IsGalois K L] :
    unitsFixedSubgroup K L ⊓ (finitePlacesOver (B := B) T).unit L
      = Subgroup.map (unitsBaseMap K L) (T.unit K) := by
  ext x
  simp only [Subgroup.mem_inf, Subgroup.mem_map]
  constructor
  · rintro ⟨hfix, hsup⟩
    obtain ⟨y, rfl⟩ := (mem_unitsFixedSubgroup_iff_mem_range K L x).mp hfix
    exact ⟨y, (unitsBaseMap_mem_unit_iff (B := B) T y).mp hsup, rfl⟩
  · rintro ⟨y, hy, rfl⟩
    exact ⟨unitsBaseMap_mem_unitsFixedSubgroup K L y,
      (unitsBaseMap_mem_unit_iff (B := B) T y).mpr hy⟩

end SupportHalf
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

end
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

end M4aHerbrand
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

end Fold_SUnitDescent
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

section Fold_SUnitDirichlet

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
p2m_open "M4aHerbrand"

open IsDedekindDomain IsDedekindDomain.HeightOneSpectrum FractionalIdeal NumberField Module

open scoped nonZeroDivisors

noncomputable section

theorem finrank_eq_zero_of_finite (G : Type*) [AddCommGroup G] [Finite G] :
    finrank ℤ G = 0 := by
  apply finrank_eq_zero_of_rank_eq_zero
  rw [rank_eq_zero_iff]
  exact fun x => ⟨Nat.card G, Nat.cast_ne_zero.mpr Nat.card_pos.ne',
    by simp⟩

variable (K : Type*) [Field K] [NumberField K]

theorem finrank_additive_ringOfIntegers_units :
    finrank ℤ (Additive (RingOfIntegers K)ˣ) = NumberField.Units.rank K := by
  set N : Submodule ℤ (Additive (RingOfIntegers K)ˣ) :=
    AddSubgroup.toIntSubmodule (Subgroup.toAddSubgroup (NumberField.Units.torsion K)) with hN
  have hsplit := Submodule.finrank_quotient_add_finrank N
  have hN0 : finrank ℤ (↥N) = 0 := by
    have : Finite (↥N) := (inferInstance : Finite (NumberField.Units.torsion K))
    exact finrank_eq_zero_of_finite _
  have hquot : finrank ℤ (Additive (RingOfIntegers K)ˣ ⧸ N) = NumberField.Units.rank K := by
    have := NumberField.Units.rank_modTorsion K
    exact this
  rw [← hsplit, hN0, add_zero]
  exact hquot

theorem finrank_unit_le (T : Set (HeightOneSpectrum (RingOfIntegers K))) [Finite T] :
    finrank ℤ (Additive ↥(T.unit K)) ≤ Nat.card T + NumberField.Units.rank K := by
  haveI : Fintype ↥T := Fintype.ofFinite ↥T
  set f := (sUnitCountHom (R := RingOfIntegers K) (K := K) T).toIntLinearMap with hf
  have hsplit := Submodule.finrank_quotient_add_finrank (R := ℤ) (LinearMap.ker f)
  have hquot : finrank ℤ (Additive ↥(T.unit K) ⧸ LinearMap.ker f) ≤ Nat.card T := by
    calc finrank ℤ (Additive ↥(T.unit K) ⧸ LinearMap.ker f)
        = finrank ℤ ↥(LinearMap.range f) := LinearEquiv.finrank_eq f.quotKerEquivRange
      _ ≤ finrank ℤ (↥T → ℤ) := Submodule.finrank_le _
      _ = Nat.card T := by rw [Module.finrank_pi, Nat.card_eq_fintype_card]
  have hker : finrank ℤ ↥(LinearMap.ker f) = NumberField.Units.rank K := by
    have e : Additive (RingOfIntegers K)ˣ ≃+ ↥(LinearMap.ker f) :=
      ringUnitsAddEquivCountHomKer T
    rw [← LinearEquiv.finrank_eq e.toIntLinearEquiv]
    exact finrank_additive_ringOfIntegers_units K
  rw [← hsplit, hker]
  exact Nat.add_le_add_right hquot _

theorem isPrincipal_asIdeal_pow_classNumber (v : HeightOneSpectrum (RingOfIntegers K)) :
    (v.asIdeal ^ classNumber K : Ideal (RingOfIntegers K)).IsPrincipal := by
  have hv : v.asIdeal ∈ (Ideal (RingOfIntegers K))⁰ :=
    mem_nonZeroDivisors_of_ne_zero (v.ne_bot)
  have hpow : v.asIdeal ^ classNumber K ∈ (Ideal (RingOfIntegers K))⁰ := pow_mem hv _
  have h1 : ClassGroup.mk0 (⟨v.asIdeal ^ classNumber K, hpow⟩ : (Ideal (RingOfIntegers K))⁰)
      = 1 := by
    have hrw : (⟨v.asIdeal ^ classNumber K, hpow⟩ : (Ideal (RingOfIntegers K))⁰)
        = (⟨v.asIdeal, hv⟩ : (Ideal (RingOfIntegers K))⁰) ^ classNumber K := rfl
    rw [hrw, map_pow]
    exact pow_card_eq_one
  exact (ClassGroup.mk0_eq_one_iff hpow).mp h1

open scoped Classical in
theorem exists_sUnitCountHom_eq_classNumber_smul_single
    (T : Set (HeightOneSpectrum (RingOfIntegers K))) (v : ↥T) :
    ∃ x : Additive ↥(T.unit K),
      sUnitCountHom (R := RingOfIntegers K) (K := K) T x
        = (classNumber K : ℤ) • Pi.single v 1 := by
  classical
  obtain ⟨g, hg⟩ :=
    (isPrincipal_asIdeal_pow_classNumber K (v : HeightOneSpectrum (RingOfIntegers K))).principal
  have hg0 : g ≠ 0 := by
    rintro rfl
    have hpow0 : (v : HeightOneSpectrum (RingOfIntegers K)).asIdeal ^ classNumber K ≠ 0 :=
      pow_ne_zero _ ((v : HeightOneSpectrum (RingOfIntegers K)).ne_bot)
    rw [hg] at hpow0
    simp at hpow0
  have hK0 : algebraMap (RingOfIntegers K) K g ≠ 0 := by
    rwa [Ne, IsFractionRing.to_map_eq_zero_iff]
  set xu : Kˣ := Units.mk0 _ hK0 with hxu
  have hspan : spanSingleton (RingOfIntegers K)⁰ ((xu : Kˣ) : K)
      = ((v : HeightOneSpectrum (RingOfIntegers K)).asIdeal
          : FractionalIdeal (RingOfIntegers K)⁰ K) ^ classNumber K := by
    show spanSingleton (RingOfIntegers K)⁰ (algebraMap (RingOfIntegers K) K g) = _
    rw [← coeIdeal_span_singleton, show Ideal.span {g}
        = (v : HeightOneSpectrum (RingOfIntegers K)).asIdeal ^ classNumber K from hg.symm,
      coeIdeal_pow]
  have hprofile : ∀ w : HeightOneSpectrum (RingOfIntegers K),
      count K w (spanSingleton (RingOfIntegers K)⁰ ((xu : Kˣ) : K))
        = if w = (v : HeightOneSpectrum (RingOfIntegers K)) then (classNumber K : ℤ) else 0 := by
    intro w
    rw [hspan]
    by_cases hwv : w = (v : HeightOneSpectrum (RingOfIntegers K))
    · subst hwv
      rw [if_pos rfl, count_pow_self]
    · rw [if_neg hwv, count_pow, count_maximal_coprime K w (Ne.symm hwv), mul_zero]
  have hmem : xu ∈ T.unit K := by
    refine mem_unit_iff_count.mpr fun w hw => ?_
    rw [hprofile w, if_neg]
    rintro rfl
    exact hw v.2
  refine ⟨Additive.ofMul (⟨xu, hmem⟩ : ↥(T.unit K)), ?_⟩
  funext w
  rw [sUnitCountHom_apply, hprofile (w : HeightOneSpectrum (RingOfIntegers K))]
  by_cases hwv : w = v
  · subst hwv
    rw [if_pos rfl]
    simp
  · rw [if_neg (fun h => hwv (Subtype.ext h))]
    have : Pi.single (M := fun _ : ↥T => ℤ) v 1 w = 0 := by
      rw [Pi.single_apply, if_neg hwv]
    simp [this]

open scoped Classical in
theorem classNumber_smul_mem_range_sUnitCountHom
    (T : Set (HeightOneSpectrum (RingOfIntegers K))) [Finite T] (y : ↥T → ℤ) :
    (classNumber K : ℤ) • y ∈ LinearMap.range
      (sUnitCountHom (R := RingOfIntegers K) (K := K) T).toIntLinearMap := by
  classical
  haveI : Fintype ↥T := Fintype.ofFinite ↥T
  have hsum : (classNumber K : ℤ) • y
      = ∑ v : ↥T, y v • ((classNumber K : ℤ) • Pi.single v 1) := by
    funext w
    simp only [Pi.smul_apply, smul_eq_mul, Finset.sum_apply, Pi.single_apply, mul_ite,
      mul_one, mul_zero]
    rw [Finset.sum_ite_eq]
    simp [Finset.mem_univ, mul_comm]
  rw [hsum]
  refine Submodule.sum_mem _ fun v _ => Submodule.smul_mem _ _ ?_
  obtain ⟨x, hx⟩ := exists_sUnitCountHom_eq_classNumber_smul_single K T v
  exact ⟨x, hx⟩

theorem finrank_unit_eq (T : Set (HeightOneSpectrum (RingOfIntegers K))) [Finite T] :
    finrank ℤ (Additive ↥(T.unit K)) = Nat.card T + NumberField.Units.rank K := by
  haveI : Fintype ↥T := Fintype.ofFinite ↥T
  refine le_antisymm (finrank_unit_le K T) ?_
  set f := (sUnitCountHom (R := RingOfIntegers K) (K := K) T).toIntLinearMap with hf
  have hker : finrank ℤ ↥(LinearMap.ker f) = NumberField.Units.rank K := by
    have e : Additive (RingOfIntegers K)ˣ ≃+ ↥(LinearMap.ker f) :=
      ringUnitsAddEquivCountHomKer T
    rw [← LinearEquiv.finrank_eq e.toIntLinearEquiv]
    exact finrank_additive_ringOfIntegers_units K
  have hrange_ge : Nat.card T ≤ finrank ℤ ↥(LinearMap.range f) := by
    let g : (↥T → ℤ) →ₗ[ℤ] ↥(LinearMap.range f) :=
      LinearMap.codRestrict (LinearMap.range f) ((classNumber K : ℤ) • LinearMap.id)
        fun y => classNumber_smul_mem_range_sUnitCountHom K T y
    have hg_inj : Function.Injective g := fun a b hab => by
      have h := congrArg Subtype.val hab
      simp only [g, LinearMap.codRestrict_apply, LinearMap.smul_apply, LinearMap.id_apply] at h
      ext w
      have hw : a w = b w ∨ (classNumber K : ℤ) = 0 := by
        have h' := congrFun h w
        simp only [Pi.smul_apply, smul_eq_mul] at h'
        rcases mul_eq_mul_left_iff.mp h' with h'' | h''
        · exact Or.inl h''
        · exact Or.inr h''
      refine hw.resolve_right ?_
      exact_mod_cast (classNumber_pos K).ne'
    haveI : Module.Finite ℤ ↥(LinearMap.range f) := by
      rw [Module.Finite.iff_fg]; exact IsNoetherian.noetherian _
    calc Nat.card T = finrank ℤ (↥T → ℤ) := by
          rw [Module.finrank_pi, Nat.card_eq_fintype_card]
      _ ≤ finrank ℤ ↥(LinearMap.range f) := LinearMap.finrank_le_finrank_of_injective hg_inj
  have hsplit := Submodule.finrank_quotient_add_finrank (R := ℤ) (LinearMap.ker f)
  rw [← hsplit, hker]
  refine Nat.add_le_add_right ?_ _
  exact le_of_le_of_eq hrange_ge (LinearEquiv.finrank_eq f.quotKerEquivRange).symm

end
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

end M4aHerbrand
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

end Fold_SUnitDirichlet
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

section Fold_FGTateFinite

set_option autoImplicit false

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData"

section Battery
open M4aHerbrand.FGTateFinite
end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

section ed19Prints
open M4aHerbrand.FGTateFinite
set_option pp.deepTerms true in
set_option pp.funBinderTypes true in
#check @tateCard_ne_zero_of_fg
end ed19Prints
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

end Fold_FGTateFinite
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

section Fold_IdeleClassPair

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace IdeleClassPair
p2m_open "M4aHerbrand"

p2m_open "NumberField M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair"

variable {R E F : Type*} [CommRing R] [IsDedekindDomain R] [Field E] [Field F]
  [Algebra R F] [IsFractionRing R F] [Algebra E F]

section Dock

variable [Finite (F ≃ₐ[E] F)]

end Dock
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

end M4aHerbrand.IdeleClassPair
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

end
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

end Fold_IdeleClassPair
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

section Fold_SIdeles

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace SIdele
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand"

variable (K L : Type*) [Field K] [Field L] [NumberField L] [Algebra K L]

private def sIdeles (S : Set (HeightOneSpectrum (𝓞 K))) : Subgroup (AdeleRing (𝓞 L) L)ˣ where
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

end M4aHerbrand.SIdele
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

end
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

end Fold_SIdeles
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

section Fold_SUnitDock

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace SUnitDock
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SIdele"

variable (K L : Type*) [Field K] [Field L] [NumberField L] [Algebra K L]

abbrev SL (S : Set (HeightOneSpectrum (𝓞 K))) : Set (HeightOneSpectrum (𝓞 L)) :=
  {w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ S}

end M4aHerbrand.SUnitDock
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

end
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

end Fold_SUnitDock
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

section Fold_SUnitTransport

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace SUnitTransport
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SIdele P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitDock"
open M4aLocalCFT M4aLocalCFT.HerbrandPair M4aHerbrand.IdempotentCycle

variable (K L : Type*) [Field K] [Field L] [NumberField L] [Algebra K L]

end M4aHerbrand.SUnitTransport
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

end
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

end Fold_SUnitTransport
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

section Fold_SUnitHerbrand

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace SUnitHerbrand
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SIdele P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitDock"
open M4aHerbrand.SUnitTransport M4aHerbrand.FGTateFinite
open M4aLocalCFT M4aLocalCFT.HerbrandPair

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

omit [NumberField L] in

theorem SL_eq_finitePlacesOver (S : Set (HeightOneSpectrum (𝓞 K))) :
    SL K L S = finitePlacesOver (A := 𝓞 K) (B := 𝓞 L) S := by
  have heq : ∀ w : HeightOneSpectrum (𝓞 L), underPlace (A := 𝓞 K) w = w.under (𝓞 K) :=
    fun w => HeightOneSpectrum.ext rfl
  ext w
  show w.under (𝓞 K) ∈ S ↔ underPlace (A := 𝓞 K) w ∈ S
  rw [heq]

private scoped instance _root_.M4aHerbrand.SUnitHerbrand.instFiniteSL (S : Finset (HeightOneSpectrum (𝓞 K))) : Finite ↥(SL K L (↑S)) := by
  rw [SL_eq_finitePlacesOver]
  exact Finite.of_equiv (Σ v : ↥(↑S : Set (HeightOneSpectrum (𝓞 K))),
      Ideal.primesOver (v : HeightOneSpectrum (𝓞 K)).asIdeal (𝓞 L))
    (finitePlacesOverEquivSigma (A := 𝓞 K) (B := 𝓞 L) (↑S)).symm

p2m_export "M4aHerbrand.SUnitHerbrand" "instFiniteSL"

scoped instance instFGSLUnit (S : Finset (HeightOneSpectrum (𝓞 K))) :
    AddGroup.FG (Additive ↥((SL K L (↑S)).unit L)) :=
  Module.Finite.iff_addGroup_fg.mp inferInstance

end M4aHerbrand.SUnitHerbrand
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite"

end
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand"

section Battery
end Battery
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand"

end Fold_SUnitHerbrand
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand"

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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand"

namespace HerbrandTriple

end HerbrandTriple
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand"

section Gates

open HerbrandPair

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand"

end Fold_TorsionCollapseCrossEquation
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand"

section Fold_SUnitQuotient

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace SUnitQuotient
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SIdele P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitDock P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitTransport"
open M4aLocalCFT M4aLocalCFT.HerbrandPair M4aLocalCFT.LocalUnitsCohomology M4aHerbrand.FirstInequalityShape
open M4aHerbrand.IdempotentCycle

section GenericTorsion

variable {A : Type*} [AddCommGroup A]

end GenericTorsion
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand"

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

private scoped instance _root_.M4aHerbrand.SUnitQuotient.instFiniteSL (S : Finset (HeightOneSpectrum (𝓞 K))) : Finite ↥(SL K L (↑S)) := by
  rw [sL_eq_finitePlacesOver]
  exact Finite.of_equiv _ (finitePlacesOverEquivSigma (A := 𝓞 K) (B := 𝓞 L) (↑S)).symm

p2m_export "M4aHerbrand.SUnitQuotient" "instFiniteSL"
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
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand"

end M4aHerbrand.SUnitQuotient
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand"

section Prints

set_option pp.deepTerms true
set_option pp.funBinderTypes true

end Prints
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"
end
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"

end Fold_SUnitQuotient
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"

section Fold_E2Ranks

set_option autoImplicit false

noncomputable section

namespace M4aHerbrand
p2m_export "M4aHerbrand" "principalIdeles IdeleClassGroup IdeleGaloisDescent ideleClassNorm ideleClassDerive"
namespace E2Ranks
p2m_open "M4aHerbrand"

p2m_open "NumberField IsDedekindDomain IntermediateField M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand Module MulAction"
open M4aHerbrand.SIdele M4aHerbrand.SUnitDock M4aHerbrand.SUnitTransport
open M4aHerbrand.SUnitQuotient M4aHerbrand.PlacePermLattice M4aHerbrand.PermFixedRank
open M4aHerbrand.SUnitHerbrand

open Module

universe u

variable {A : Type u} [AddCommGroup A]

theorem finite_torsion [Module.Finite ℤ A] : Finite ↥(AddCommGroup.torsion A) := by
  haveI : IsNoetherian ℤ A := inferInstance
  haveI hfg : Module.Finite ℤ ↥((AddCommGroup.torsion A).toIntSubmodule) :=
    Module.Finite.iff_fg.mpr (IsNoetherian.noetherian _)
  have htor : Module.IsTorsion ℤ ↥((AddCommGroup.torsion A).toIntSubmodule) := by
    rintro ⟨a, ha⟩
    obtain ⟨n, hn, hna⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp ha
    refine ⟨⟨(n : ℤ), mem_nonZeroDivisors_of_ne_zero (by exact_mod_cast hn.ne')⟩, ?_⟩
    apply Subtype.ext
    show ((n : ℤ) • a : A) = 0
    rw [natCast_zsmul]
    exact hna
  haveI : Finite ↥((AddCommGroup.torsion A).toIntSubmodule) :=
    Module.finite_of_fg_torsion _ htor
  exact Finite.of_equiv ↥((AddCommGroup.torsion A).toIntSubmodule)
    (Equiv.subtypeEquivRight (fun x => Iff.rfl))

section A0

variable [Module.Finite ℤ A] (α : AddAut A) (β : AddAut (A ⧸ AddCommGroup.torsion A))
  (hcomm : ∀ a : A, β (QuotientAddGroup.mk a) = QuotientAddGroup.mk (α a))

omit [Module.Finite ℤ A] in
include hcomm in

theorem mk_mem_fixedSubmodule_of_mem {a : A} (ha : a ∈ RationalData.fixedSubmodule _ α) :
    (QuotientAddGroup.mk' (AddCommGroup.torsion A)).toIntLinearMap a ∈ RationalData.fixedSubmodule _ β := by
  rw [RationalData.mem_fixedSubmodule_iff] at ha ⊢
  show β (QuotientAddGroup.mk a) = QuotientAddGroup.mk a
  rw [hcomm, ha]

def fixedQuotMap : ↥(RationalData.fixedSubmodule _ α) →ₗ[ℤ] ↥(RationalData.fixedSubmodule _ β) :=
  LinearMap.restrict (QuotientAddGroup.mk' (AddCommGroup.torsion A)).toIntLinearMap
    (fun _ ha => mk_mem_fixedSubmodule_of_mem α β hcomm ha)

theorem finite_ker_fixedQuotMap : Finite ↥(LinearMap.ker (fixedQuotMap α β hcomm)) := by
  haveI := finite_torsion (A := A)
  have hmap : ∀ x : ↥(LinearMap.ker (fixedQuotMap α β hcomm)),
      ((x : ↥(RationalData.fixedSubmodule _ α)) : A) ∈ AddCommGroup.torsion A := by
    intro x
    have hx := x.2
    rw [LinearMap.mem_ker] at hx
    have h0 : (QuotientAddGroup.mk ((x : ↥(RationalData.fixedSubmodule _ α)) : A) : A ⧸ AddCommGroup.torsion A)
        = 0 :=
      congrArg (fun z : ↥(RationalData.fixedSubmodule _ β) => (z : A ⧸ AddCommGroup.torsion A)) hx
    rwa [QuotientAddGroup.eq_zero_iff] at h0
  refine Finite.of_injective
    (fun x => (⟨((x : ↥(RationalData.fixedSubmodule _ α)) : A), hmap x⟩ : ↥(AddCommGroup.torsion A))) ?_
  intro x y hxy
  have h := congrArg (fun z : ↥(AddCommGroup.torsion A) => (z : A)) hxy
  exact Subtype.ext (Subtype.ext h)

omit [Module.Finite ℤ A] in

theorem card_torsion_smul_mem_range (y : ↥(RationalData.fixedSubmodule _ β)) :
    (Nat.card ↥(AddCommGroup.torsion A)) • y ∈ LinearMap.range (fixedQuotMap α β hcomm) := by
  obtain ⟨x, hx⟩ := QuotientAddGroup.mk_surjective ((y : A ⧸ AddCommGroup.torsion A))
  have hyfix : β (QuotientAddGroup.mk x) = QuotientAddGroup.mk x := by
    rw [hx]
    exact (RationalData.mem_fixedSubmodule_iff _ β _).mp y.2
  have hmk : (QuotientAddGroup.mk (α x) : A ⧸ AddCommGroup.torsion A)
      = QuotientAddGroup.mk x := by
    rw [← hcomm]
    exact hyfix
  have hmem : α x - x ∈ AddCommGroup.torsion A := by
    rw [← QuotientAddGroup.eq_zero_iff, QuotientAddGroup.mk_sub, hmk, sub_self]
  set N := Nat.card ↥(AddCommGroup.torsion A) with hN
  have hNt : N • (α x - x) = 0 := by
    have h0 : N • (⟨α x - x, hmem⟩ : ↥(AddCommGroup.torsion A)) = 0 := by
      exact card_nsmul_eq_zero'
    have hco := congrArg (fun z : ↥(AddCommGroup.torsion A) => (z : A)) h0
    exact hco
  have hfix : N • x ∈ RationalData.fixedSubmodule _ α := by
    rw [RationalData.mem_fixedSubmodule_iff, map_nsmul]
    have h2 : N • α x - N • x = 0 := by
      rw [← smul_sub, hNt]
    exact sub_eq_zero.mp h2
  refine ⟨⟨N • x, hfix⟩, ?_⟩
  apply Subtype.ext
  show (QuotientAddGroup.mk (N • x) : A ⧸ AddCommGroup.torsion A)
      = ((N • y : ↥(RationalData.fixedSubmodule _ β)) : A ⧸ AddCommGroup.torsion A)
  have hcoe : ((N • y : ↥(RationalData.fixedSubmodule _ β)) : A ⧸ AddCommGroup.torsion A)
      = N • (y : A ⧸ AddCommGroup.torsion A) := rfl
  have hmkN : (QuotientAddGroup.mk (N • x) : A ⧸ AddCommGroup.torsion A)
      = N • (QuotientAddGroup.mk x : A ⧸ AddCommGroup.torsion A) :=
    map_nsmul (QuotientAddGroup.mk' (AddCommGroup.torsion A)) N x
  rw [hcoe, hmkN, hx]

end A0
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"

section A0Main

variable [Module.Finite ℤ A] (α : AddAut A) (β : AddAut (A ⧸ AddCommGroup.torsion A))
  (hcomm : ∀ a : A, β (QuotientAddGroup.mk a) = QuotientAddGroup.mk (α a))

theorem finite_quotTorsion : Module.Finite ℤ (A ⧸ AddCommGroup.torsion A) := by
  haveI : AddGroup.FG (A ⧸ AddCommGroup.torsion A) := by
    haveI : AddGroup.FG A := Module.Finite.iff_addGroup_fg.mp inferInstance
    exact QuotientAddGroup.fg _
  exact Module.Finite.iff_addGroup_fg.mpr inferInstance

include hcomm in

theorem finrank_fixedSubmodule_quot_eq :
    finrank ℤ ↥(RationalData.fixedSubmodule _ β) = finrank ℤ ↥(RationalData.fixedSubmodule _ α) := by
  classical
  haveI := finite_torsion (A := A)
  haveI hQfin : Module.Finite ℤ (A ⧸ AddCommGroup.torsion A) := finite_quotTorsion (A := A)
  haveI hFα : Module.Finite ℤ ↥(RationalData.fixedSubmodule _ α) :=
    Module.Finite.iff_fg.mpr (IsNoetherian.noetherian _)
  haveI hFβ : Module.Finite ℤ ↥(RationalData.fixedSubmodule _ β) :=
    Module.Finite.iff_fg.mpr (IsNoetherian.noetherian _)
  set φ := fixedQuotMap α β hcomm with hφ
  haveI hRfin : Module.Finite ℤ ↥(LinearMap.range φ) :=
    Module.Finite.iff_fg.mpr (IsNoetherian.noetherian _)

  have h1 : finrank ℤ ↥(RationalData.fixedSubmodule _ α) = finrank ℤ ↥(LinearMap.range φ) := by
    have hker0 : finrank ℤ ↥(LinearMap.ker φ) = 0 := by
      haveI := finite_ker_fixedQuotMap α β hcomm
      exact finrank_eq_zero_of_finite _
    have hsplit := Submodule.finrank_quotient_add_finrank (R := ℤ) (LinearMap.ker φ)
    rw [hker0, add_zero] at hsplit
    rw [← hsplit]
    exact LinearEquiv.finrank_eq φ.quotKerEquivRange

  have h2 : finrank ℤ ↥(LinearMap.range φ) ≤ finrank ℤ ↥(RationalData.fixedSubmodule _ β) :=
    LinearMap.finrank_le_finrank_of_injective
      (Submodule.injective_subtype (LinearMap.range φ))

  have h3 : finrank ℤ ↥(RationalData.fixedSubmodule _ β) ≤ finrank ℤ ↥(LinearMap.range φ) := by
    set N := Nat.card ↥(AddCommGroup.torsion A) with hNdef
    haveI : Nonempty ↥(AddCommGroup.torsion A) := ⟨⟨0, zero_mem _⟩⟩
    have hN0 : N ≠ 0 := Nat.card_pos.ne'
    haveI htf : Module.IsTorsionFree ℤ (A ⧸ AddCommGroup.torsion A) := inferInstance
    haveI htfβ : Module.IsTorsionFree ℤ ↥(RationalData.fixedSubmodule _ β) :=
      Function.Injective.moduleIsTorsionFree (RationalData.fixedSubmodule _ β).subtype
        (Submodule.injective_subtype _)
        (fun r m => map_smul (RationalData.fixedSubmodule _ β).subtype r m)
    have hmem : ∀ y : ↥(RationalData.fixedSubmodule _ β), (N : ℤ) • y ∈ LinearMap.range φ := by
      intro y
      have h := card_torsion_smul_mem_range α β hcomm y
      rwa [natCast_zsmul]
    let ψ : ↥(RationalData.fixedSubmodule _ β) →ₗ[ℤ] ↥(LinearMap.range φ) :=
      LinearMap.codRestrict _ ((N : ℤ) • LinearMap.id) hmem
    have hψinj : Function.Injective ψ := by
      intro a b hab
      have h' : (N : ℤ) • a = (N : ℤ) • b := by
        have hco := congrArg
          (fun z : ↥(LinearMap.range φ) => (z : ↥(RationalData.fixedSubmodule _ β))) hab
        simpa [ψ, LinearMap.codRestrict_apply] using hco
      have hz : (N : ℤ) • (a - b) = 0 := by
        rw [smul_sub, h', sub_self]
      have hNz : (N : ℤ) ≠ 0 := by exact_mod_cast hN0
      rcases (Module.isTorsionFree_iff_smul_eq_zero.mp htfβ) _ _ hz with h0 | h0
      · exact absurd h0 hNz
      · exact sub_eq_zero.mp h0
    exact LinearMap.finrank_le_finrank_of_injective hψinj
  have hβr : finrank ℤ ↥(RationalData.fixedSubmodule _ β) = finrank ℤ ↥(LinearMap.range φ) :=
    le_antisymm h3 h2
  rw [hβr, h1]

end A0Main
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"

p2m_open "NumberField IsDedekindDomain IntermediateField M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand Module"
open M4aHerbrand.SIdele M4aHerbrand.SUnitDock M4aHerbrand.SUnitTransport

section Bridge

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L]
  [Algebra K L] [IsGalois K L]

omit [IsGalois K L] in

theorem forall_fixedFieldGal_iff_pow_fixed (σ : L ≃ₐ[K] L) (e : ℕ) (x : L) :
    (∀ τ : L ≃ₐ[↥(fixedField (Subgroup.zpowers (σ ^ e)))] L, τ x = x)
      ↔ (σ ^ e) x = x := by
  constructor
  · intro h
    exact h ((subgroupEquivAlgEquiv (Subgroup.zpowers (σ ^ e)))
      ⟨σ ^ e, Subgroup.mem_zpowers _⟩)
  · intro h τ
    obtain ⟨g, rfl⟩ := (subgroupEquivAlgEquiv (Subgroup.zpowers (σ ^ e))).surjective τ
    have hle : Subgroup.zpowers (σ ^ e) ≤ MulAction.stabilizer (L ≃ₐ[K] L) x :=
      Subgroup.zpowers_le.mpr (by
        show (σ ^ e) • x = x
        simpa using h)
    have hg := hle g.2
    rw [MulAction.mem_stabilizer_iff, AlgEquiv.smul_def] at hg
    exact hg

omit [IsGalois K L] in

theorem mem_unitsFixedSubgroup_fixedField_iff (σ : L ≃ₐ[K] L) (e : ℕ) (u : Lˣ) :
    u ∈ unitsFixedSubgroup ↥(fixedField (Subgroup.zpowers (σ ^ e))) L
      ↔ (σ ^ e) (u : L) = (u : L) := by
  rw [mem_unitsFixedSubgroup_iff]
  exact forall_fixedFieldGal_iff_pow_fixed K L σ e (u : L)

omit [IsGalois K L] in

theorem setSL_eq_finitePlacesOver_fixedField (σ : L ≃ₐ[K] L) (e : ℕ)
    (S : Set (HeightOneSpectrum (𝓞 K))) :
    {w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ S}
      = finitePlacesOver (A := 𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) (B := 𝓞 L)
          {v : HeightOneSpectrum (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) |
            v.under (𝓞 K) ∈ S} := by
  ext w
  have hup : underPlace (A := 𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) w
      = w.under (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) :=
    HeightOneSpectrum.ext rfl
  show w.under (𝓞 K) ∈ S ↔ _ ∈ _
  rw [finitePlacesOver, Set.mem_setOf_eq, hup]
  have huu : (w.under (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e))))).under (𝓞 K)
      = w.under (𝓞 K) :=
    HeightOneSpectrum.ext (Ideal.under_under w.asIdeal)
  rw [Set.mem_setOf_eq, huu]

end Bridge
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"

section PowCoe

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L]
  [Algebra K L] [IsGalois K L]
variable (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
  (S : Set (HeightOneSpectrum (𝓞 K)))
  (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S)

theorem toAdditive_mulAut_pow {M : Type*} [Group M] (γ : M ≃* M) (e : ℕ) :
    (MulEquiv.toAdditive γ) ^ e = MulEquiv.toAdditive (γ ^ e) := by
  induction e with
  | zero =>
      apply AddEquiv.ext
      intro x
      rfl
  | succ n ih =>
      rw [pow_succ, pow_succ, ih]
      apply AddEquiv.ext
      intro x
      rfl

end PowCoe
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"

section FixedRank

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L]
  [Algebra K L] [IsGalois K L]
variable (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
  (S : Set (HeightOneSpectrum (𝓞 K)))
  (hS : ∀ u, u ∈ sIdeles K L S ↔ D.unitsAct σ u ∈ sIdeles K L S)
  (e : ℕ)

omit [IsGalois K L] in

theorem unitsBaseMap_mem_SL_unit
    (y : (↥(fixedField (Subgroup.zpowers (σ ^ e))))ˣ)
    (hy : y ∈ ({v : HeightOneSpectrum (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) |
        v.under (𝓞 K) ∈ S}).unit ↥(fixedField (Subgroup.zpowers (σ ^ e)))) :
    unitsBaseMap ↥(fixedField (Subgroup.zpowers (σ ^ e))) L y ∈ (SL K L S).unit L := by
  have hset := setSL_eq_finitePlacesOver_fixedField K L σ e S
  show unitsBaseMap _ L y ∈ ({w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ S}).unit L
  rw [hset]
  exact (unitsBaseMap_mem_unit_iff (B := 𝓞 L) _ y).mpr hy

omit [NumberField K] [NumberField L] [IsGalois K L] in

theorem pow_fixes_algebraMap_fixedField
    (z : ↥(fixedField (Subgroup.zpowers (σ ^ e)))) :
    (σ ^ e) (algebraMap ↥(fixedField (Subgroup.zpowers (σ ^ e))) L z)
      = algebraMap ↥(fixedField (Subgroup.zpowers (σ ^ e))) L z := by
  have hz := z.2
  rw [mem_fixedField_iff] at hz
  exact hz (σ ^ e) (Subgroup.mem_zpowers _)

end FixedRank
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"

p2m_open "NumberField IsDedekindDomain IntermediateField M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand MulAction"
open M4aHerbrand.PlacePermLattice

section B0

theorem natCard_orbitQuot_eq_of_equivariant
    {G₁ G₂ X₁ X₂ : Type*} [Group G₁] [Group G₂] [MulAction G₁ X₁] [MulAction G₂ X₂]
    (f : G₁ →* G₂) (hf : Function.Surjective f) (φ : X₁ ≃ X₂)
    (hcompat : ∀ (g : G₁) (x : X₁), φ (g • x) = f g • φ x) :
    Nat.card (MulAction.orbitRel.Quotient G₁ X₁)
      = Nat.card (MulAction.orbitRel.Quotient G₂ X₂) := by
  apply Nat.card_congr
  refine Quotient.congr φ ?_
  intro x y
  constructor
  · rintro ⟨g, rfl⟩
    exact ⟨f g, (hcompat g y).symm⟩
  · rintro ⟨g₂, hg₂⟩
    obtain ⟨g, rfl⟩ := hf g₂
    exact ⟨g, φ.injective ((hcompat g y).trans hg₂)⟩

def zpowersMapPerm {G X : Type*} [Group G] (f : G →* Equiv.Perm X) (g : G) :
    ↥(Subgroup.zpowers g) →* ↥(Subgroup.zpowers (f g)) where
  toFun h := ⟨f (h : G), by
    obtain ⟨k, hk⟩ := h.2
    exact ⟨k, by rw [← hk, map_zpow]⟩⟩
  map_one' := Subtype.ext (map_one f)
  map_mul' a b := Subtype.ext (map_mul f _ _)

theorem zpowersMapPerm_surjective {G X : Type*} [Group G] (f : G →* Equiv.Perm X) (g : G) :
    Function.Surjective (zpowersMapPerm f g) := by
  rintro ⟨p, hp⟩
  obtain ⟨k, hk⟩ := hp
  exact ⟨⟨g ^ k, ⟨k, rfl⟩⟩, Subtype.ext ((map_zpow f g k).trans hk)⟩

end B0
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"

section B1B2

open IntermediateField

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L]
  [Algebra K L] [IsGalois K L]
variable (σ : L ≃ₐ[K] L) (e : ℕ)

omit [IsGalois K L] in

theorem subgroupEquivAlgEquiv_symm_apply_eq
    (τ' : L ≃ₐ[↥(fixedField (Subgroup.zpowers (σ ^ e)))] L) (x : L) :
    (((subgroupEquivAlgEquiv (Subgroup.zpowers (σ ^ e))).symm τ'
      : ↥(Subgroup.zpowers (σ ^ e))) : L ≃ₐ[K] L) x = τ' x :=
  rfl

omit [NumberField K] [NumberField L] [IsGalois K L] in
open scoped Pointwise in

theorem smul_place_eq_of_apply_eq (g : L ≃ₐ[K] L)
    (τ' : L ≃ₐ[↥(fixedField (Subgroup.zpowers (σ ^ e)))] L)
    (hfun : ∀ x : L, g x = τ' x) (w : HeightOneSpectrum (𝓞 L)) :
    g • w = τ' • w := by
  apply HeightOneSpectrum.ext
  show g • w.asIdeal = τ' • w.asIdeal
  rw [Ideal.pointwise_smul_def, Ideal.pointwise_smul_def]
  have hhom : (MulSemiringAction.toRingHom (L ≃ₐ[K] L) (𝓞 L) g)
      = MulSemiringAction.toRingHom
          (L ≃ₐ[↥(fixedField (Subgroup.zpowers (σ ^ e)))] L) (𝓞 L) τ' := by
    ext x
    rw [MulSemiringAction.toRingHom_apply, MulSemiringAction.toRingHom_apply]
    rw [show ((g • x : 𝓞 L) : L) = g • (x : L) from rfl,
        show ((τ' • x : 𝓞 L) : L) = τ' • (x : L) from rfl]
    rw [AlgEquiv.smul_def, AlgEquiv.smul_def]
    exact hfun (x : L)
  rw [hhom]

omit [NumberField K] [NumberField L] [IsGalois K L] in

theorem symm_apply_eq_of_apply_eq (g : L ≃ₐ[K] L)
    (τ' : L ≃ₐ[↥(fixedField (Subgroup.zpowers (σ ^ e)))] L)
    (hfun : ∀ x : L, g x = τ' x) (x : L) : g.symm x = τ'.symm x := by
  apply τ'.injective
  rw [← hfun (g.symm x), AlgEquiv.apply_symm_apply, AlgEquiv.apply_symm_apply]

omit [NumberField K] [NumberField L] [IsGalois K L] in

theorem smul_infinitePlace_eq_of_apply_eq (g : L ≃ₐ[K] L)
    (τ' : L ≃ₐ[↥(fixedField (Subgroup.zpowers (σ ^ e)))] L)
    (hfun : ∀ x : L, g x = τ' x) (v : InfinitePlace L) :
    g • v = τ' • v := by
  rw [InfinitePlace.smul_eq_comap, InfinitePlace.smul_eq_comap]
  congr 1
  exact RingHom.ext (symm_apply_eq_of_apply_eq K L σ e g τ' hfun)

def galMeToZpowersPerm (S : Set (HeightOneSpectrum (𝓞 K))) :
    (L ≃ₐ[↥(fixedField (Subgroup.zpowers (σ ^ e)))] L)
      →* ↥(Subgroup.zpowers (galPermSL K L S (σ ^ e))) :=
  (zpowersMapPerm (galPermSL K L S) (σ ^ e)).comp
    ((subgroupEquivAlgEquiv (Subgroup.zpowers (σ ^ e))).symm.toMonoidHom)

theorem galMeToZpowersPerm_surjective (S : Set (HeightOneSpectrum (𝓞 K))) :
    Function.Surjective (galMeToZpowersPerm K L σ e S) :=
  (zpowersMapPerm_surjective (galPermSL K L S) (σ ^ e)).comp
    (subgroupEquivAlgEquiv (Subgroup.zpowers (σ ^ e))).symm.surjective

def galMeToZpowersPermInf :
    (L ≃ₐ[↥(fixedField (Subgroup.zpowers (σ ^ e)))] L)
      →* ↥(Subgroup.zpowers
          (MulAction.toPermHom (L ≃ₐ[K] L) (InfinitePlace L) (σ ^ e))) :=
  (zpowersMapPerm (MulAction.toPermHom (L ≃ₐ[K] L) (InfinitePlace L)) (σ ^ e)).comp
    ((subgroupEquivAlgEquiv (Subgroup.zpowers (σ ^ e))).symm.toMonoidHom)

omit [IsGalois K L] in
theorem galMeToZpowersPermInf_surjective :
    Function.Surjective (galMeToZpowersPermInf K L σ e) :=
  (zpowersMapPerm_surjective (MulAction.toPermHom (L ≃ₐ[K] L) (InfinitePlace L)) (σ ^ e)).comp
    (subgroupEquivAlgEquiv (Subgroup.zpowers (σ ^ e))).symm.surjective

set_option maxSynthPendingDepth 3 in

theorem natCard_orbitQuot_galPermSL_pow (S : Set (HeightOneSpectrum (𝓞 K))) :
    Nat.card (MulAction.orbitRel.Quotient
        ↥(Subgroup.zpowers (galPermSL K L S (σ ^ e)))
        ↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ S})
      = Nat.card ↥{v : HeightOneSpectrum (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) |
          v.under (𝓞 K) ∈ S} := by
  have hmem : ∀ w : HeightOneSpectrum (𝓞 L),
      w ∈ finitePlacesOver (A := 𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) (B := 𝓞 L)
          {v : HeightOneSpectrum (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) |
            v.under (𝓞 K) ∈ S}
        ↔ w.under (𝓞 K) ∈ S := by
    intro w
    show underPlace (A := 𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) w
        ∈ {v : HeightOneSpectrum (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) |
            v.under (𝓞 K) ∈ S} ↔ w.under (𝓞 K) ∈ S
    rw [show underPlace (A := 𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) w
        = w.under (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e))))
      from HeightOneSpectrum.ext rfl]
    show (w.under (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e))))).under (𝓞 K) ∈ S
        ↔ w.under (𝓞 K) ∈ S
    rw [show (w.under (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e))))).under (𝓞 K)
        = w.under (𝓞 K) from HeightOneSpectrum.ext (Ideal.under_under w.asIdeal)]
  have h1 := @natCard_orbitQuot_eq_of_equivariant
    (L ≃ₐ[↥(fixedField (Subgroup.zpowers (σ ^ e)))] L)
    ↥(Subgroup.zpowers (galPermSL K L S (σ ^ e)))
    ↥(finitePlacesOver (A := 𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) (B := 𝓞 L)
        {v : HeightOneSpectrum (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) |
          v.under (𝓞 K) ∈ S})
    ↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ S}
    inferInstance inferInstance inferInstance inferInstance
    (galMeToZpowersPerm K L σ e S) (galMeToZpowersPerm_surjective K L σ e S)
    (Equiv.subtypeEquivRight hmem)
    (by
      intro τ' x
      apply Subtype.ext
      show τ' • (x : HeightOneSpectrum (𝓞 L))
          = (((subgroupEquivAlgEquiv (Subgroup.zpowers (σ ^ e))).symm τ'
              : ↥(Subgroup.zpowers (σ ^ e))) : L ≃ₐ[K] L) • (x : HeightOneSpectrum (𝓞 L))
      exact (smul_place_eq_of_apply_eq K L σ e _ τ'
        (subgroupEquivAlgEquiv_symm_apply_eq K L σ e τ') _).symm)
  rw [← h1]
  exact Nat.card_congr (orbitQuotientFinitePlacesOverEquiv
    (A := 𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) (B := 𝓞 L)
    (L ≃ₐ[↥(fixedField (Subgroup.zpowers (σ ^ e)))] L) _)

theorem natCard_orbitQuot_infPerm_pow :
    Nat.card (MulAction.orbitRel.Quotient
        ↥(Subgroup.zpowers (MulAction.toPermHom (L ≃ₐ[K] L) (InfinitePlace L) (σ ^ e)))
        (InfinitePlace L))
      = Nat.card (InfinitePlace ↥(fixedField (Subgroup.zpowers (σ ^ e)))) := by
  have h1 := natCard_orbitQuot_eq_of_equivariant
    (galMeToZpowersPermInf K L σ e) (galMeToZpowersPermInf_surjective K L σ e)
    (Equiv.refl (InfinitePlace L))
    (by
      intro τ' v
      show τ' • v
          = (((subgroupEquivAlgEquiv (Subgroup.zpowers (σ ^ e))).symm τ'
              : ↥(Subgroup.zpowers (σ ^ e))) : L ≃ₐ[K] L) • v
      exact (smul_infinitePlace_eq_of_apply_eq K L σ e _ τ'
        (subgroupEquivAlgEquiv_symm_apply_eq K L σ e τ') v).symm)
  rw [← h1]
  exact Nat.card_congr (InfinitePlace.orbitRelEquiv
    (k := ↥(fixedField (Subgroup.zpowers (σ ^ e)))) (K := L))

end B1B2
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"

section Head

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L]
  [Algebra K L] [IsGalois K L]
variable (D : IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
  (S : Finset (HeightOneSpectrum (𝓞 K)))
  (hS : ∀ u, u ∈ sIdeles K L (↑S : Set (HeightOneSpectrum (𝓞 K)))
    ↔ D.unitsAct σ u ∈ sIdeles K L (↑S : Set (HeightOneSpectrum (𝓞 K))))

end Head
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"

end M4aHerbrand.E2Ranks
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"

end
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"

end Fold_E2Ranks
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"

set_option autoImplicit false

open NumberField IsDedekindDomain IntermediateField Module
p2m_open "M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SIdele P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitDock P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitTransport"
open M4aHerbrand.SUnitQuotient M4aHerbrand.PlacePermLattice M4aHerbrand.PermFixedRank
open M4aHerbrand.SUnitHerbrand M4aHerbrand.E2Ranks

namespace HrankSolProbeM10

theorem ker_sub_id_eq_fixedSubmodule {A : Type*} [AddCommGroup A] (γ : AddAut A) :
    LinearMap.ker (γ.toAddMonoidHom.toIntLinearMap - LinearMap.id)
      = RationalData.fixedSubmodule A γ := by
  ext x
  rw [LinearMap.mem_ker, RationalData.mem_fixedSubmodule_iff]
  rw [LinearMap.sub_apply, LinearMap.id_apply, sub_eq_zero]
  exact Iff.rfl

theorem mem_torsion_iff' {A : Type*} [AddCommGroup A] (x : A) :
    x ∈ AddCommGroup.torsion A ↔ ∃ n : ℕ, n ≠ 0 ∧ n • x = 0 := by
  rw [AddCommGroup.mem_torsion, isOfFinAddOrder_iff_nsmul_eq_zero]
  constructor
  · rintro ⟨n, hn, h⟩; exact ⟨n, Nat.pos_iff_ne_zero.mp hn, h⟩
  · rintro ⟨n, hn, h⟩; exact ⟨n, Nat.pos_iff_ne_zero.mpr hn, h⟩

section PhiGrain

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L]
  [Algebra K L]
variable (σ : L ≃ₐ[K] L) (S : Finset (HeightOneSpectrum (𝓞 K)))
variable (Φ : ↥(({w : HeightOneSpectrum (𝓞 L) |
    w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)
      ≃* ↥(({w : HeightOneSpectrum (𝓞 L) |
    w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L))
variable (hΦ : ∀ u, (((Φ u : Lˣ) : L)) = σ (((u : Lˣ) : L)))

omit [NumberField K] in
include hΦ in

theorem phi_pow_coe (e : ℕ) (u : ↥(({w : HeightOneSpectrum (𝓞 L) |
    w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)) :
    (((Φ ^ e) u : Lˣ) : L) = (σ ^ e : L ≃ₐ[K] L) (((u : Lˣ) : L)) := by
  induction e generalizing u with
  | zero =>
      simp only [pow_zero]
      rfl
  | succ n ih =>
      have h1 : (Φ ^ (n + 1)) u = (Φ ^ n) (Φ u) := by
        rw [pow_succ]
        rfl
      rw [h1, ih, hΦ]
      show (σ ^ n : L ≃ₐ[K] L) ((σ : L ≃ₐ[K] L) ((u : Lˣ) : L))
          = (σ ^ (n + 1) : L ≃ₐ[K] L) ((u : Lˣ) : L)
      rw [pow_succ]
      rfl

omit [NumberField K] in
include hΦ in

theorem mem_fixedSubmodule_toAdditive_phi_pow_iff (e : ℕ)
    (x : Additive ↥(({w : HeightOneSpectrum (𝓞 L) |
      w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)) :
    x ∈ RationalData.fixedSubmodule _ ((MulEquiv.toAdditive Φ) ^ e)
      ↔ (σ ^ e : L ≃ₐ[K] L) (((Additive.toMul x : ↥(({w : HeightOneSpectrum (𝓞 L) |
          w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)) : Lˣ) : L)
        = (((Additive.toMul x : ↥(({w : HeightOneSpectrum (𝓞 L) |
          w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)) : Lˣ) : L) := by
  rw [RationalData.mem_fixedSubmodule_iff, toAdditive_mulAut_pow]
  constructor
  · intro h
    have hcoe := congrArg
      (fun z : Additive ↥(({w : HeightOneSpectrum (𝓞 L) |
          w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L) =>
        (((Additive.toMul z : ↥(({w : HeightOneSpectrum (𝓞 L) |
          w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)) : Lˣ) : L)) h
    have hcoe' : ((((Φ ^ e) (Additive.toMul x)
        : ↥(({w : HeightOneSpectrum (𝓞 L) |
          w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)) : Lˣ) : L)
          = (((Additive.toMul x : ↥(({w : HeightOneSpectrum (𝓞 L) |
            w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)) : Lˣ) : L) := hcoe
    rw [phi_pow_coe K L σ S Φ hΦ e] at hcoe'
    exact hcoe'
  · intro h
    apply Additive.toMul.injective
    apply Subtype.ext
    apply Units.ext
    have hval : ((((Φ ^ e) (Additive.toMul x)
        : ↥(({w : HeightOneSpectrum (𝓞 L) |
          w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)) : Lˣ) : L)
          = (((Additive.toMul x : ↥(({w : HeightOneSpectrum (𝓞 L) |
            w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)) : Lˣ) : L) := by
      rw [phi_pow_coe K L σ S Φ hΦ e]
      exact h
    exact hval

include hΦ in

noncomputable def fixedUnitHomPhi (e : ℕ) :
    Additive ↥(({v : HeightOneSpectrum (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) |
        v.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit
          ↥(fixedField (Subgroup.zpowers (σ ^ e))))
      →+ ↥(RationalData.fixedSubmodule _ ((MulEquiv.toAdditive Φ) ^ e)) :=
  AddMonoidHom.mk'
    (fun y =>
      ⟨Additive.ofMul
        (⟨unitsBaseMap ↥(fixedField (Subgroup.zpowers (σ ^ e))) L
            ((Additive.toMul y :
              ↥(({v : HeightOneSpectrum (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) |
                  v.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit
                    ↥(fixedField (Subgroup.zpowers (σ ^ e))))) :
              (↥(fixedField (Subgroup.zpowers (σ ^ e))))ˣ),
          unitsBaseMap_mem_SL_unit K L σ (↑S) e _ (Additive.toMul y).2⟩
          : ↥(({w : HeightOneSpectrum (𝓞 L) |
              w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)),
        by
          rw [mem_fixedSubmodule_toAdditive_phi_pow_iff K L σ S Φ hΦ]
          show (σ ^ e : L ≃ₐ[K] L) ((unitsBaseMap _ L _ : Lˣ) : L) = ((unitsBaseMap _ L _ : Lˣ) : L)
          rw [unitsBaseMap_coe]
          exact pow_fixes_algebraMap_fixedField K L σ e _⟩)
    (fun a b => by
      apply Subtype.ext
      apply Additive.toMul.injective
      apply Subtype.ext
      show unitsBaseMap _ L ((Additive.toMul (a + b) :
            ↥(_root_.Set.unit _ _)) : (↥(fixedField (Subgroup.zpowers (σ ^ e))))ˣ)
          = unitsBaseMap _ L _ * unitsBaseMap _ L _
      rw [← map_mul]
      rfl)

include hΦ in
theorem fixedUnitHomPhi_injective (e : ℕ) :
    Function.Injective (fixedUnitHomPhi K L σ S Φ hΦ e) := by
  intro a b hab
  have h1 := congrArg
    (fun z : ↥(RationalData.fixedSubmodule _ ((MulEquiv.toAdditive Φ) ^ e)) =>
      ((Additive.toMul (z : Additive ↥(({w : HeightOneSpectrum (𝓞 L) |
          w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L))
        : ↥(({w : HeightOneSpectrum (𝓞 L) |
          w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)) : Lˣ)) hab
  have h2 := unitsBaseMap_injective ↥(fixedField (Subgroup.zpowers (σ ^ e))) L h1
  apply Additive.toMul.injective
  exact Subtype.ext h2

include hΦ in
theorem fixedUnitHomPhi_surjective [IsGalois K L] (e : ℕ) :
    Function.Surjective (fixedUnitHomPhi K L σ S Φ hΦ e) := by
  rintro ⟨x, hx⟩
  rw [mem_fixedSubmodule_toAdditive_phi_pow_iff K L σ S Φ hΦ] at hx
  have hfix : ((Additive.toMul x : ↥(({w : HeightOneSpectrum (𝓞 L) |
      w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)) : Lˣ)
      ∈ unitsFixedSubgroup ↥(fixedField (Subgroup.zpowers (σ ^ e))) L :=
    (mem_unitsFixedSubgroup_fixedField_iff K L σ e _).mpr hx
  have hset' : {w : HeightOneSpectrum (𝓞 L) |
      w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}
      = finitePlacesOver (A := 𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) (B := 𝓞 L)
          {v : HeightOneSpectrum (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) |
            v.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))} :=
    setSL_eq_finitePlacesOver_fixedField K L σ e (↑S : Set (HeightOneSpectrum (𝓞 K)))
  have hgroup : ({w : HeightOneSpectrum (𝓞 L) |
      w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L
      = (finitePlacesOver (A := 𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) (B := 𝓞 L)
          {v : HeightOneSpectrum (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) |
            v.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L :=
    congrArg (fun W : Set (HeightOneSpectrum (𝓞 L)) => W.unit L) hset'
  have hmem : ((Additive.toMul x : ↥(({w : HeightOneSpectrum (𝓞 L) |
      w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)) : Lˣ)
      ∈ (finitePlacesOver (A := 𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) (B := 𝓞 L)
          {v : HeightOneSpectrum (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) |
            v.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L :=
    (SetLike.ext_iff.mp hgroup _).mp
      (Additive.toMul x : ↥(({w : HeightOneSpectrum (𝓞 L) |
        w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)).2
  have hint : ((Additive.toMul x : ↥(({w : HeightOneSpectrum (𝓞 L) |
      w.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L)) : Lˣ)
      ∈ unitsFixedSubgroup ↥(fixedField (Subgroup.zpowers (σ ^ e))) L
        ⊓ (finitePlacesOver (A := 𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) (B := 𝓞 L)
            {v : HeightOneSpectrum (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) |
              v.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit L := ⟨hfix, hmem⟩
  rw [unitsFixedSubgroup_inf_sUnit_eq_map, Subgroup.mem_map] at hint
  obtain ⟨y, hy, hyx⟩ := hint
  refine ⟨Additive.ofMul
    (⟨y, hy⟩ : ↥(({v : HeightOneSpectrum (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) |
        v.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit
          ↥(fixedField (Subgroup.zpowers (σ ^ e))))), ?_⟩
  apply Subtype.ext
  apply Additive.toMul.injective
  apply Subtype.ext
  exact hyx

include hΦ in

theorem finrank_fixedSubmodule_phi_pow [IsGalois K L] (e : ℕ) :
    finrank ℤ ↥(RationalData.fixedSubmodule _ ((MulEquiv.toAdditive Φ) ^ e))
      = finrank ℤ (Additive ↥(({v : HeightOneSpectrum
          (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) |
            v.under (𝓞 K) ∈ (↑S : Set (HeightOneSpectrum (𝓞 K)))}).unit
              ↥(fixedField (Subgroup.zpowers (σ ^ e))))) :=
  (LinearEquiv.finrank_eq
    (AddEquiv.toIntLinearEquiv
      (AddEquiv.ofBijective (fixedUnitHomPhi K L σ S Φ hΦ e)
        ⟨fixedUnitHomPhi_injective K L σ S Φ hΦ e,
          fixedUnitHomPhi_surjective K L σ S Φ hΦ e⟩))).symm

end PhiGrain
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"

open Pointwise in
theorem sUnitQuot_fixedRank_eq_impl
    (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L] [IsGalois K L]
    (σ : L ≃ₐ[K] L)
    (S : Finset (HeightOneSpectrum (𝓞 K)))
    (W : Set (HeightOneSpectrum (𝓞 L))) (hW : W = {w | w.under (𝓞 K) ∈ ↑S})
    (Φ : ↥(W.unit L) ≃* ↥(W.unit L))
    (hΦ : ∀ u, (((Φ u : Lˣ) : L)) = σ (((u : Lˣ) : L)))
    (T : AddSubgroup (Additive ↥(W.unit L)))
    (hT : ∀ x, x ∈ T ↔ ∃ n : ℕ, n ≠ 0 ∧ n • x = 0)
    (ψ : AddAut (Additive ↥(W.unit L) ⧸ T))
    (hψ : ∀ u, ψ (QuotientAddGroup.mk (Additive.ofMul u))
          = QuotientAddGroup.mk (Additive.ofMul (Φ u)))
    (π : Equiv.Perm ↥W)
    (hπ : ∀ w, (π w).1.asIdeal = Ideal.map ((galRestrict (𝓞 K) K L (𝓞 L)) σ) w.1.asIdeal)
    (πl : AddAut (↥W → ℤ)) (hπl : ∀ f w, πl f w = f (π.symm w))
    (ρ : Equiv.Perm (InfinitePlace L)) (hρ : ∀ v, ρ v = v.comap (σ.symm : L →+* L))
    (ρl : AddAut (InfinitePlace L → ℤ)) (hρl : ∀ f v, ρl f v = f (ρ.symm v)) :
    ∀ e : ℕ,
      Module.finrank ℤ ↥(LinearMap.ker (((ψ ^ e) : AddAut _).toAddMonoidHom.toIntLinearMap - LinearMap.id)) + 1
        = Module.finrank ℤ ↥(LinearMap.ker (((πl ^ e) : AddAut _).toAddMonoidHom.toIntLinearMap - LinearMap.id))
          + Module.finrank ℤ ↥(LinearMap.ker (((ρl ^ e) : AddAut _).toAddMonoidHom.toIntLinearMap - LinearMap.id)) := by
  classical
  subst hW

  have hTeq : T = AddCommGroup.torsion _ :=
    AddSubgroup.ext fun x => (hT x).trans (mem_torsion_iff' x).symm
  subst hTeq

  have hgal : ∀ w : ↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ ↑S},
      (galPermSL K L ↑S σ w).1.asIdeal
        = Ideal.map ((galRestrict (𝓞 K) K L (𝓞 L)) σ) w.1.asIdeal := by
    intro w
    have hfun : ∀ x : 𝓞 L, σ • x = (galRestrict (𝓞 K) K L (𝓞 L)) σ x := by
      intro x
      have hcoe : ((σ • x : 𝓞 L) : L) = (((galRestrict (𝓞 K) K L (𝓞 L)) σ x : 𝓞 L) : L) := by
        rw [show ((σ • x : 𝓞 L) : L) = σ • (x : L) from rfl, AlgEquiv.smul_def]
        exact (algebraMap_galRestrict_apply (𝓞 K) σ x).symm
      exact Subtype.ext hcoe
    show σ • w.1.asIdeal = Ideal.map ((galRestrict (𝓞 K) K L (𝓞 L)) σ) w.1.asIdeal
    rw [Ideal.pointwise_smul_def]
    show Ideal.span _ = Ideal.span _
    exact congrArg Ideal.span (congrArg₂ Set.image (funext hfun) rfl)
  have hπeq : π = galPermSL K L ↑S σ := by
    apply Equiv.ext
    intro w
    apply Subtype.ext
    apply IsDedekindDomain.HeightOneSpectrum.ext
    rw [hπ w, ← hgal w]
  subst hπeq

  have hπleq : πl = placePermAut K L σ ↑S := by
    apply AddEquiv.ext
    intro f
    funext w
    exact hπl f w
  subst hπleq

  have hρeq : ρ = MulAction.toPerm σ := by
    apply Equiv.ext
    intro v
    exact (hρ v).trans rfl
  subst hρeq
  have hρleq : ρl = infPermAut K L σ := by
    apply AddEquiv.ext
    intro f
    funext v
    exact hρl f v
  subst hρleq

  intro e
  rw [ker_sub_id_eq_fixedSubmodule, ker_sub_id_eq_fixedSubmodule, ker_sub_id_eq_fixedSubmodule]
  have hstep : ∀ a, ψ (QuotientAddGroup.mk a)
      = QuotientAddGroup.mk ((MulEquiv.toAdditive Φ) a) := fun a => hψ (Additive.toMul a)
  have hpow : ∀ a, (ψ ^ e) (QuotientAddGroup.mk a)
      = QuotientAddGroup.mk (((MulEquiv.toAdditive Φ) ^ e) a) := by
    intro a
    induction e generalizing a with
    | zero => rfl
    | succ n ih =>
        rw [pow_succ, pow_succ]
        show (ψ ^ n) (ψ (QuotientAddGroup.mk a)) = _
        rw [hstep a, ih]
        rfl

  haveI hfinW : Finite ↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ ↑S} :=
    SUnitQuotient.instFiniteSL (K := K) (L := L) (S := S)
  have hA0 : finrank ℤ ↥(RationalData.fixedSubmodule _ (ψ ^ e))
      = finrank ℤ ↥(RationalData.fixedSubmodule _ ((MulEquiv.toAdditive Φ) ^ e)) :=
    finrank_fixedSubmodule_quot_eq (α := (MulEquiv.toAdditive Φ) ^ e) (β := ψ ^ e)
      (fun a => hpow a)
  have h4g : finrank ℤ ↥(RationalData.fixedSubmodule _ ((MulEquiv.toAdditive Φ) ^ e))
      = finrank ℤ (Additive ↥(({v : HeightOneSpectrum
          (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) | v.under (𝓞 K) ∈ ↑S}).unit
              ↥(fixedField (Subgroup.zpowers (σ ^ e))))) :=
    finrank_fixedSubmodule_phi_pow K L σ S Φ hΦ e
  haveI hfin : Finite ↥{v : HeightOneSpectrum
      (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) | v.under (𝓞 K) ∈ ↑S} :=
    SUnitQuotient.instFiniteSL (K := K) (L := ↥(fixedField (Subgroup.zpowers (σ ^ e)))) (S := S)
  have hDir : finrank ℤ (Additive ↥(({v : HeightOneSpectrum
      (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) | v.under (𝓞 K) ∈ ↑S}).unit
          ↥(fixedField (Subgroup.zpowers (σ ^ e)))))
      = Nat.card {v : HeightOneSpectrum
          (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) | v.under (𝓞 K) ∈ ↑S}
        + NumberField.Units.rank ↥(fixedField (Subgroup.zpowers (σ ^ e))) :=
    finrank_unit_eq (K := ↥(fixedField (Subgroup.zpowers (σ ^ e)))) _
  have hB1 : finrank ℤ ↥(RationalData.fixedSubmodule
        (↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ ↑S} → ℤ)
        (placePermAut K L σ ↑S ^ e))
      = Nat.card (MulAction.orbitRel.Quotient
          ↥(Subgroup.zpowers (galPermSL K L ↑S (σ ^ e)))
          ↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ ↑S}) :=
    finrank_fixedSubmodule_placePermAut_pow K L σ S e
  have hB2 : finrank ℤ ↥(RationalData.fixedSubmodule (InfinitePlace L → ℤ)
        (infPermAut K L σ ^ e))
      = Nat.card (MulAction.orbitRel.Quotient
          ↥(Subgroup.zpowers (MulAction.toPermHom (L ≃ₐ[K] L) (InfinitePlace L) (σ ^ e)))
          (InfinitePlace L)) :=
    finrank_fixedSubmodule_infPermAut_pow K L σ e
  have hT1 : Nat.card (MulAction.orbitRel.Quotient
        ↥(Subgroup.zpowers (galPermSL K L ↑S (σ ^ e)))
        ↥{w : HeightOneSpectrum (𝓞 L) | w.under (𝓞 K) ∈ ↑S})
      = Nat.card {v : HeightOneSpectrum
          (𝓞 ↥(fixedField (Subgroup.zpowers (σ ^ e)))) | v.under (𝓞 K) ∈ ↑S} :=
    natCard_orbitQuot_galPermSL_pow K L σ e ↑S
  have hT2 : Nat.card (MulAction.orbitRel.Quotient
        ↥(Subgroup.zpowers (MulAction.toPermHom (L ≃ₐ[K] L) (InfinitePlace L) (σ ^ e)))
        (InfinitePlace L))
      = Nat.card (InfinitePlace ↥(fixedField (Subgroup.zpowers (σ ^ e)))) :=
    natCard_orbitQuot_infPerm_pow K L σ e
  rw [hA0, h4g, hDir, hB1, hB2, hT1, hT2]
  have hpos : 0 < Fintype.card (InfinitePlace ↥(fixedField (Subgroup.zpowers (σ ^ e)))) :=
    Fintype.card_pos
  rw [Nat.card_eq_fintype_card (α := InfinitePlace ↥(fixedField (Subgroup.zpowers (σ ^ e))))]
  unfold NumberField.Units.rank
  omega

end HrankSolProbeM10
p2m_reactivate "P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.CyclicRational P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.InducedModule P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aLocalCFT.SemilocalHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.IdempotentCycle P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.PlacePermLattice P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.RationalData P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.FGTateFinite P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitHerbrand P2MW.S_M4aHerbrand_sUnitQuot_fixedRank_eq.M4aHerbrand.SUnitQuotient"

theorem solution
    (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L] [IsGalois K L]
    (σ : L ≃ₐ[K] L)
    (S : Finset (HeightOneSpectrum (𝓞 K)))

    (W : Set (HeightOneSpectrum (𝓞 L))) (hW : W = {w | w.under (𝓞 K) ∈ ↑S})

    (Φ : ↥(W.unit L) ≃* ↥(W.unit L))
    (hΦ : ∀ u, (((Φ u : Lˣ) : L)) = σ (((u : Lˣ) : L)))

    (T : AddSubgroup (Additive ↥(W.unit L)))
    (hT : ∀ x, x ∈ T ↔ ∃ n : ℕ, n ≠ 0 ∧ n • x = 0)

    (ψ : AddAut (Additive ↥(W.unit L) ⧸ T))
    (hψ : ∀ u, ψ (QuotientAddGroup.mk (Additive.ofMul u))
          = QuotientAddGroup.mk (Additive.ofMul (Φ u)))

    (π : Equiv.Perm ↥W)
    (hπ : ∀ w, (π w).1.asIdeal = Ideal.map ((galRestrict (𝓞 K) K L (𝓞 L)) σ) w.1.asIdeal)
    (πl : AddAut (↥W → ℤ)) (hπl : ∀ f w, πl f w = f (π.symm w))

    (ρ : Equiv.Perm (InfinitePlace L)) (hρ : ∀ v, ρ v = v.comap (σ.symm : L →+* L))
    (ρl : AddAut (InfinitePlace L → ℤ)) (hρl : ∀ f v, ρl f v = f (ρ.symm v)) :
    ∀ e : ℕ,
      Module.finrank ℤ ↥(LinearMap.ker (((ψ ^ e) : AddAut _).toAddMonoidHom.toIntLinearMap - LinearMap.id)) + 1
        = Module.finrank ℤ ↥(LinearMap.ker (((πl ^ e) : AddAut _).toAddMonoidHom.toIntLinearMap - LinearMap.id))
          + Module.finrank ℤ ↥(LinearMap.ker (((ρl ^ e) : AddAut _).toAddMonoidHom.toIntLinearMap - LinearMap.id)) :=
  HrankSolProbeM10.sUnitQuot_fixedRank_eq_impl K L σ S W hW Φ hΦ T hT ψ hψ π hπ πl hπl ρ hρ ρl hρl
