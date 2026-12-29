module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_RationalEnd
public import Theorems.Thm_WeierstrassCurve_exists_intermediateField_isGalois_card_torsion_eq_sq
public import Theorems.Thm_WeierstrassCurve_comp_mem_rationalHomSet
public import Definitions.Def_ModularCurve_ModuliPlace
public import Theorems.Thm_WeierstrassCurve_exists_mem_rationalHomSet_apply_eq_equivOfVariableChangeEq
public import Theorems.Thm_WeierstrassCurve_exists_variableChange_smul_eq_and_apply_some_eq_of_comp_eq_id_of_mem_rationalHomSet
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_exists_rationalHomSet_comp_eq_id_map_eq_iff_exists_variableChange_smul_eq
attribute [-instance] WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly
attribute [-simp] WeierstrassCurve.Affine.Point.netCol_one WeierstrassCurve.Affine.Point.xOrZero_zero WeierstrassCurve.Affine.Point.netPairing_zero_right WeierstrassCurve.Affine.Point.netW20_some WeierstrassCurve.Affine.Point.netCol_zero WeierstrassCurve.Affine.Point.netPairing_zero_left WeierstrassCurve.Affine.Point.xOrZero_some WeierstrassCurve.Affine.Point.netW20_zero TateCurve.cauchyMulInt_zero TateCurve.cauchyMulInt3_zero TateCurve.tent_one TateCurve.Gz_zero TateCurve.cauchyMulInt_one TateCurve.tent_zero TateCurve.Fz_zero TateCurve.xCoeffFull_succ TateCurve.a₆Coeff_zero TateCurve.a₄Coeff_succ TateCurve.a₄Coeff_zero TateCurve.cauchyMul_zero TateCurve.a₆Coeff_succ TateCurve.yCoeffFull_succ TateCurve.xCoeffFull_zero TateCurve.yCoeffFull_zero TateCurve.yfun_zero TateCurve.xfun_zero TateCurve.yTerm_zero TateCurve.xTerm_zero TateCurve.curve_a₂ TateCurve.b_one TateCurve.curve_a₁ TateCurve.term_zero TateCurve.curve_a₆ TateCurve.curve_a₄ TateCurve.curve_a₃ FLT.DivisorConvolution.sigma_zero_right FLT.DivisorConvolution.sigma_one_right FLT.DivisorConvolution.sigmaConv_one FLT.DivisorConvolution.sigmaConv_zero compl₂EDSAux_neg_two
attribute [-simp] compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two

set_option autoImplicit false

set_option autoImplicit false

namespace Ws47
namespace C0B1

section Group

variable {A B C : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]

end Group

section Curve

variable {κ : Type} [Field κ] [IsAlgClosed κ] [DecidableEq κ]

theorem natCard_torsion_eq_sq (E : WeierstrassCurve κ) [E.IsElliptic] (n : ℕ) (hn : (n : κ) ≠ 0) :
    Nat.card {P : E.toAffine.Point // n • P = 0} = n ^ 2 := by
  obtain ⟨L, -, -, hcard, -⟩ :=
    WeierstrassCurve.exists_intermediateField_isGalois_card_torsion_eq_sq (F := κ) (Ω := κ) E (n := n) hn
  have hL : ∀ t : κ, t ∈ L := fun t => L.algebraMap_mem t
  have hLinj : Function.Injective (L.val : ↥L →ₐ[κ] κ) := L.val.toRingHom.injective
  let φ : (E.baseChange ↥L).toAffine.Point →+ (E.baseChange κ).toAffine.Point :=
    WeierstrassCurve.Affine.Point.map (W' := E) L.val
  have hinj : Function.Injective φ := WeierstrassCurve.Affine.Point.map_injective (W' := E) L.val
  have hsurj : Function.Surjective φ := by
    rintro (_ | ⟨u, v, h⟩)
    · exact ⟨0, rfl⟩
    · exact ⟨.some ⟨u, hL u⟩ ⟨v, hL v⟩ ((WeierstrassCurve.Affine.baseChange_nonsingular E hLinj ⟨u, hL u⟩ ⟨v, hL v⟩).mp h), rfl⟩
  rw [← hcard]
  refine (Nat.card_congr (Equiv.ofBijective
    (fun P : {P : (E.baseChange ↥L).toAffine.Point // n • P = 0} =>
      (⟨φ P.1, by rw [← map_nsmul, P.2, map_zero]⟩ : {P : (E.baseChange κ).toAffine.Point // n • P = 0}))
    ⟨fun P Q hPQ => Subtype.ext (hinj (congrArg Subtype.val hPQ)), fun Q => ?_⟩)).symm
  obtain ⟨P, hP⟩ := hsurj Q.1
  refine ⟨⟨P, hinj ?_⟩, Subtype.ext hP⟩
  rw [map_nsmul, hP, Q.2, map_zero]

end Curve

section Dual

variable {κ : Type} [Field κ] [DecidableEq κ]

end Dual

section Step

variable {κ : Type} [Field κ] [IsAlgClosed κ] [DecidableEq κ]

end Step

end Ws47.C0B1

set_option autoImplicit false

namespace Ws47
namespace IsoVC

open WeierstrassCurve WeierstrassCurve.Affine

variable {κ : Type} [Field κ] [IsAlgClosed κ] [DecidableEq κ]

theorem finite_setOf_x_eq (E : WeierstrassCurve κ) (x₀ : κ) :
    {P : E.toAffine.Point | ∃ y h, P = .some x₀ y h}.Finite := by
  classical

  let p : Polynomial κ := Polynomial.X ^ 2 + Polynomial.C (E.a₁ * x₀ + E.a₃) * Polynomial.X -
    Polynomial.C (x₀ ^ 3 + E.a₂ * x₀ ^ 2 + E.a₄ * x₀ + E.a₆)
  have hp : p ≠ 0 := by
    have hm : p.Monic := by
      show (Polynomial.X ^ 2 + Polynomial.C (E.a₁ * x₀ + E.a₃) * Polynomial.X -
        Polynomial.C (x₀ ^ 3 + E.a₂ * x₀ ^ 2 + E.a₄ * x₀ + E.a₆)).Monic
      have h2 : (Polynomial.X ^ 2 : Polynomial κ).Monic := Polynomial.monic_X_pow 2
      have hdeg1 : (Polynomial.C (E.a₁ * x₀ + E.a₃) * Polynomial.X : Polynomial κ).degree < 2 := by
        calc (Polynomial.C (E.a₁ * x₀ + E.a₃) * Polynomial.X : Polynomial κ).degree
            ≤ (Polynomial.C (E.a₁ * x₀ + E.a₃)).degree + Polynomial.X.degree := Polynomial.degree_mul_le _ _
          _ ≤ 0 + 1 := add_le_add Polynomial.degree_C_le Polynomial.degree_X_le
          _ < 2 := by norm_num
      have hdeg0 : (Polynomial.C (x₀ ^ 3 + E.a₂ * x₀ ^ 2 + E.a₄ * x₀ + E.a₆) : Polynomial κ).degree < 2 :=
        lt_of_le_of_lt Polynomial.degree_C_le (by norm_num)
      have h12 : (Polynomial.X ^ 2 + Polynomial.C (E.a₁ * x₀ + E.a₃) * Polynomial.X : Polynomial κ).Monic :=
        h2.add_of_left (by rwa [Polynomial.degree_X_pow])
      refine h12.sub_of_left (lt_of_lt_of_le hdeg0 ?_)
      rw [Polynomial.degree_add_eq_left_of_degree_lt (by rwa [Polynomial.degree_X_pow]), Polynomial.degree_X_pow]; rfl
    exact hm.ne_zero
  have hroots : {y : κ | p.IsRoot y}.Finite := Polynomial.finite_setOf_isRoot hp

  refine (hroots.image (fun y => if h : E.toAffine.Nonsingular x₀ y then (Point.some x₀ y h : E.toAffine.Point) else 0)).subset ?_
  rintro P ⟨y, h, rfl⟩
  refine ⟨y, ?_, by simp [h]⟩
  have heq : E.toAffine.Equation x₀ y := h.1
  rw [WeierstrassCurve.Affine.equation_iff] at heq
  show p.IsRoot y
  simp only [p, Polynomial.IsRoot, Polynomial.eval_sub, Polynomial.eval_add, Polynomial.eval_pow, Polynomial.eval_X,
    Polynomial.eval_mul, Polynomial.eval_C]
  rw [← heq]; ring

theorem finite_bad (E : WeierstrassCurve κ) (B : Set κ) (hB : B.Finite) :
    {P : E.toAffine.Point | ∃ x y h, x ∈ B ∧ P = .some x y h}.Finite := by
  refine (hB.biUnion (fun x _ => finite_setOf_x_eq E x)).subset ?_
  rintro P ⟨x, y, h, hx, rfl⟩
  exact Set.mem_biUnion hx ⟨y, h, rfl⟩

theorem infinite_point (E : WeierstrassCurve κ) [E.IsElliptic] : Infinite E.toAffine.Point := by
  by_contra hfin
  rw [not_infinite_iff_finite] at hfin

  obtain ⟨ℓ, hℓge, hℓ⟩ := Nat.exists_infinite_primes (Nat.card E.toAffine.Point + ringChar κ + 1)
  have hℓκ : (ℓ : κ) ≠ 0 := by
    intro h
    have hdvd : ringChar κ ∣ ℓ := (ringChar.spec κ ℓ).mp h
    rcases (Nat.dvd_prime hℓ).mp hdvd with h1 | h1
    · exact (CharP.ringChar_ne_one (R := κ)) h1
    · omega
  have hcard := C0B1.natCard_torsion_eq_sq E ℓ hℓκ
  have hle : Nat.card {P : E.toAffine.Point // ℓ • P = 0} ≤ Nat.card E.toAffine.Point :=
    Nat.card_le_card_of_injective (fun P => P.1) Subtype.val_injective
  rw [hcard] at hle
  nlinarith [hℓ.one_lt]

theorem main (N : ℕ) [NeZero N]
    (E E' : WeierstrassCurve κ) [E.IsElliptic] [E'.IsElliptic]
    (C : AddSubgroup E.toAffine.Point) (hC : Nat.card C = N)
    (C' : AddSubgroup E'.toAffine.Point) (hC' : Nat.card C' = N) :
    (∃ ι ∈ rationalHomSet κ E E', ∃ ι' ∈ rationalHomSet κ E' E,
        ι'.comp ι = AddMonoidHom.id _ ∧ ι.comp ι' = AddMonoidHom.id _ ∧ C' = C.map ι) ↔
      ∃ γ : VariableChange κ, γ • E = E' ∧
        ∀ T ∈ C, ∃ T' ∈ C', HEq (Point.vcInvFun γ E.toAffine T) T' := by
  classical
  haveI : Finite C' := Nat.finite_of_card_ne_zero (by rw [hC']; exact NeZero.ne N)
  constructor
  · rintro ⟨ι, hι, ι', hι', h1, h2, hC'eq⟩
    obtain ⟨γ, hγ, B, hB, hformula⟩ :=
      exists_variableChange_smul_eq_and_apply_some_eq_of_comp_eq_id_of_mem_rationalHomSet κ E E' ι hι ι' hι' h1 h2
    refine ⟨γ, hγ, ?_⟩
    subst hγ

    obtain ⟨j, hj, j', hj', hjeq, hj1, hj2⟩ :=
      exists_mem_rationalHomSet_apply_eq_equivOfVariableChangeEq E γ (V := γ • E) rfl
    have hj'eq : ∀ T : E.toAffine.Point, j' T = Point.vcInvFun γ E.toAffine T := by
      intro T
      have h : j (j' T) = T := congrArg (fun f : E.toAffine.Point →+ E.toAffine.Point => f T) hj2

      have h2 : Point.vcFun γ E.toAffine (j' T) = T := ((hjeq (j' T)).symm.trans h)
      have h3 := congrArg (Point.vcInvFun γ E.toAffine) h2
      exact ((Point.vcFun_leftInverse (C := γ) (W := E.toAffine) (j' T)).symm.trans h3)

    have hgood : ∀ T : E.toAffine.Point, T ∉ {P : E.toAffine.Point | ∃ x y h, x ∈ B ∧ P = .some x y h} → ι T = j' T := by
      rintro (_ | ⟨x, y, hxy⟩) hT
      · exact (map_zero ι).trans (map_zero j').symm
      · have hx : x ∉ B := fun hx => hT ⟨x, y, hxy, hx, rfl⟩
        obtain ⟨hxy', hι⟩ := hformula x y hxy hx
        refine hι.trans ?_
        rw [hj'eq]
        rfl

    have hall : ∀ T : E.toAffine.Point, ι T = j' T := by
      intro T
      set S := {P : E.toAffine.Point | ∃ x y h, x ∈ B ∧ P = .some x y h} with hS
      have hSfin : S.Finite := finite_bad E B hB
      have hS2fin : ((fun Q => Q - T) '' S).Finite := hSfin.image _
      haveI := infinite_point E
      obtain ⟨Q, hQ⟩ := (hSfin.union hS2fin).infinite_compl.nonempty
      rw [Set.mem_compl_iff, Set.mem_union, not_or] at hQ
      have hQ1 : Q ∉ S := hQ.1
      have hQ2 : T + Q ∉ S := by
        intro h; apply hQ.2; exact ⟨T + Q, h, by simp⟩
      have e1 := hgood Q hQ1
      have e2 := hgood (T + Q) hQ2
      have e3 : ι T + ι Q = j' T + j' Q := by rw [← map_add, ← map_add]; exact e2
      rw [e1] at e3
      exact add_right_cancel e3
    intro T hT
    refine ⟨ι T, by rw [hC'eq]; exact AddSubgroup.mem_map_of_mem ι hT, ?_⟩
    rw [← hj'eq, hall]
  · rintro ⟨γ, hγ, hT⟩
    subst hγ
    obtain ⟨j, hj, j', hj', hjeq, hj1, hj2⟩ :=
      exists_mem_rationalHomSet_apply_eq_equivOfVariableChangeEq E γ (V := γ • E) rfl
    have hj'eq : ∀ T : E.toAffine.Point, j' T = Point.vcInvFun γ E.toAffine T := by
      intro T
      have h : j (j' T) = T := congrArg (fun f : E.toAffine.Point →+ E.toAffine.Point => f T) hj2

      have h2 : Point.vcFun γ E.toAffine (j' T) = T := ((hjeq (j' T)).symm.trans h)
      have h3 := congrArg (Point.vcInvFun γ E.toAffine) h2
      exact ((Point.vcFun_leftInverse (C := γ) (W := E.toAffine) (j' T)).symm.trans h3)
    refine ⟨j', hj', j, hj, hj2, hj1, ?_⟩

    have hle : C.map j' ≤ C' := by
      rintro _ ⟨T, hTC, rfl⟩
      obtain ⟨T', hT'C, hheq⟩ := hT T hTC
      have : j' T = T' := by rw [hj'eq]; exact eq_of_heq hheq
      rw [this]; exact hT'C
    have hinj : Function.Injective j' := by
      intro P Q h
      have hj := congrArg j h
      have e1 : j (j' P) = P := congrArg (fun f : E.toAffine.Point →+ E.toAffine.Point => f P) hj2
      have e2 : j (j' Q) = Q := congrArg (fun f : E.toAffine.Point →+ E.toAffine.Point => f Q) hj2
      exact e1.symm.trans (hj.trans e2)
    have hfinC' : Finite C' := Nat.finite_of_card_ne_zero (by rw [hC']; exact NeZero.ne N)
    have hfinal := @AddSubgroup.eq_of_le_of_card_ge (γ • E).toAffine.Point _ (C.map j') C' hfinC' hle
      (by rw [hC']; exact le_of_eq (hC.symm.trans (Nat.card_congr (C.equivMapOfInjective j' hinj).toEquiv)))
    exact hfinal.symm

end Ws47.IsoVC

theorem solution
    {κ : Type} [Field κ] [IsAlgClosed κ] [DecidableEq κ] (N : ℕ) [NeZero N]
    (E E' : WeierstrassCurve κ) [E.IsElliptic] [E'.IsElliptic]
    (C : AddSubgroup E.toAffine.Point) (hC : Nat.card C = N)
    (C' : AddSubgroup E'.toAffine.Point) (hC' : Nat.card C' = N) :
    (∃ ι ∈ WeierstrassCurve.rationalHomSet κ E E', ∃ ι' ∈ WeierstrassCurve.rationalHomSet κ E' E,
        ι'.comp ι = AddMonoidHom.id _ ∧ ι.comp ι' = AddMonoidHom.id _ ∧ C' = C.map ι) ↔
      ∃ γ : WeierstrassCurve.VariableChange κ, γ • E = E' ∧
        ∀ T ∈ C, ∃ T' ∈ C', HEq (WeierstrassCurve.Affine.Point.vcInvFun γ E.toAffine T) T' :=
  Ws47.IsoVC.main N E E' C hC C' hC'
