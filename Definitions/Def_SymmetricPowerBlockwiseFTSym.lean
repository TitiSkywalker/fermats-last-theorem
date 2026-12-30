module
public import Definitions.Def_SymmetricPowerPowerSeriesFTSym
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

noncomputable section

namespace MvPowerSeries

open FixedPoints

universe u

variable (k : Type u) [CommRing k]

def blockPermEmbed (m : ℕ) (rs : Fin m → ℕ) :
    (∀ j, Equiv.Perm (Fin (rs j))) →* Equiv.Perm (Fin (∑ j, rs j)) := by
  induction m with
  | zero => exact 1
  | succ m ih =>
    refine MonoidHom.comp ?_ (MonoidHom.prod
      (ih (rs ∘ Fin.castSucc) |>.comp (MonoidHom.pi fun j =>
        Pi.evalMonoidHom _ (Fin.castSucc j)))
      (Pi.evalMonoidHom _ (Fin.last m)))
    refine MonoidHom.comp ?_ (Equiv.Perm.sumCongrHom _ _)

    exact (Equiv.permCongrHom
      (finSumFinEquiv.trans (finCongr (Fin.sum_univ_castSucc rs).symm))).toMonoidHom

@[reducible]
def blockPermMulSemiringAction (m : ℕ) (rs : Fin m → ℕ) :
    MulSemiringAction (∀ j, Equiv.Perm (Fin (rs j))) (MvPowerSeries (Fin (∑ j, rs j)) k) :=
  letI := AlgebraicCurve.SymmetricPower.permMulSemiringActionMvPowerSeries k (∑ j, rs j)
  MulSemiringAction.compHom _ (blockPermEmbed m rs)

@[reducible]
def blockPermSMulCommClass (m : ℕ) (rs : Fin m → ℕ) :
    letI := blockPermMulSemiringAction k m rs
    SMulCommClass (∀ j, Equiv.Perm (Fin (rs j))) k (MvPowerSeries (Fin (∑ j, rs j)) k) := by
  letI := AlgebraicCurve.SymmetricPower.permMulSemiringActionMvPowerSeries k (∑ j, rs j)
  letI := AlgebraicCurve.SymmetricPower.permSMulCommClassMvPowerSeries k (∑ j, rs j)
  letI := blockPermMulSemiringAction k m rs
  exact ⟨fun σ c p => smul_comm (blockPermEmbed m rs σ) c p⟩

variable {k}

section BlockIn

variable (m : ℕ) (rs : Fin (m + 1) → ℕ)

abbrev stepIdx : Fin (∑ j, (rs ∘ Fin.castSucc) j) ⊕ Fin (rs (Fin.last m)) ≃ Fin (∑ j, rs j) :=
  finSumFinEquiv.trans (finCongr (Fin.sum_univ_castSucc rs).symm)

theorem blockPermEmbed_succ (σ : ∀ j, Equiv.Perm (Fin (rs j))) :
    blockPermEmbed (m + 1) rs σ = (stepIdx m rs).permCongr
      (Equiv.sumCongr (blockPermEmbed m (rs ∘ Fin.castSucc) (fun j => σ (Fin.castSucc j)))
        (σ (Fin.last m))) := rfl

end BlockIn

variable {m : ℕ} {rs : Fin m → ℕ}

def blockIn : ∀ {m : ℕ} {rs : Fin m → ℕ} (j : Fin m), Fin (rs j) → Fin (∑ j, rs j)
  | 0, _, j, _ => j.elim0
  | _ + 1, rs, j, i =>
    j.lastCases (fun i => stepIdx _ rs (Sum.inr i))
      (fun j' i => stepIdx _ rs (Sum.inl (blockIn j' i))) i

theorem blockIn_last {rs : Fin (m + 1) → ℕ} (i : Fin (rs (Fin.last m))) :
    blockIn (rs := rs) (Fin.last m) i = stepIdx m rs (Sum.inr i) := by
  simp only [blockIn, Fin.lastCases_last]

theorem blockIn_castSucc {rs : Fin (m + 1) → ℕ} (j : Fin m) (i : Fin ((rs ∘ Fin.castSucc) j)) :
    blockIn (rs := rs) (Fin.castSucc j) i = stepIdx m rs (Sum.inl (blockIn j i)) := by
  simp only [blockIn, Fin.lastCases_castSucc]

@[simp] theorem blockPermEmbed_apply (σ : ∀ j, Equiv.Perm (Fin (rs j))) (j : Fin m)
    (i : Fin (rs j)) :
    (blockPermEmbed m rs σ) (blockIn j i) = blockIn j (σ j i) := by
  induction m with
  | zero => exact j.elim0
  | succ m ih =>
    revert i
    refine Fin.lastCases ?_ ?_ j
    · intro i
      rw [blockIn_last, blockIn_last, blockPermEmbed_succ,
        Equiv.permCongr_apply, Equiv.symm_apply_apply]
      rfl
    · intro j' i
      rw [blockIn_castSucc, blockIn_castSucc, blockPermEmbed_succ,
        Equiv.permCongr_apply, Equiv.symm_apply_apply, Equiv.sumCongr_apply, Sum.map_inl,
        ih (rs := rs ∘ Fin.castSucc) (fun j => σ (Fin.castSucc j)) j' i]

theorem blockIn_eq_finSigmaFinEquiv (j : Fin m) (i : Fin (rs j)) :
    blockIn (rs := rs) j i = finSigmaFinEquiv ⟨j, i⟩ := by
  induction m with
  | zero => exact j.elim0
  | succ m ih =>
    have hval : ∀ {n : ℕ} {rs' : Fin n → ℕ} (j' : Fin n) (i' : Fin (rs' j')),
        ((finSigmaFinEquiv ⟨j', i'⟩ : Fin (∑ j, rs' j)) : ℕ)
          = ∑ a : Fin j'.1, rs' (Fin.castLE j'.2.le a) + (i' : ℕ) :=
      fun j' i' => finSigmaFinEquiv_apply ⟨j', i'⟩
    apply Fin.ext
    revert i
    refine Fin.lastCases ?_ ?_ j
    · intro i
      rw [blockIn_last, hval]
      show ((finCongr (Fin.sum_univ_castSucc rs).symm : Fin _ ≃ Fin _)
          (finSumFinEquiv (Sum.inr i)) : ℕ) = _
      simp only [Fin.val_cast, finSumFinEquiv_apply_right, Fin.val_natAdd]
      exact congrArg (· + (i : ℕ))
        (Finset.sum_congr rfl fun a _ => congrArg rs (Fin.ext rfl))
    · intro j' i
      rw [blockIn_castSucc, hval]
      show ((finCongr (Fin.sum_univ_castSucc rs).symm : Fin _ ≃ Fin _)
          (finSumFinEquiv (Sum.inl (blockIn (rs := rs ∘ Fin.castSucc) j' i))) : ℕ) = _
      simp only [finCongr_apply, Fin.val_cast, finSumFinEquiv_apply_left, Fin.val_castAdd]
      rw [Fin.ext_iff.mp (ih (rs := rs ∘ Fin.castSucc) j' i), hval]
      exact congrArg (· + (i : ℕ))
        (Finset.sum_congr rfl fun a _ => congrArg rs (Fin.ext rfl))

open AlgebraicCurve.SymmetricPower AlgebraicCurve.SymmetricPower.PowerSeriesFTSym

namespace BlockwiseFTSym

abbrev toBlock (l : Fin (∑ j, rs j)) : (j : Fin m) × Fin (rs j) :=
  (finSigmaFinEquiv (n := rs)).symm l

theorem toBlock_blockIn (j : Fin m) (i : Fin (rs j)) :
    toBlock (rs := rs) (blockIn (rs := rs) j i) = ⟨j, i⟩ := by
  rw [toBlock, blockIn_eq_finSigmaFinEquiv, Equiv.symm_apply_apply]

variable (k m rs) in

def bes (l : Fin (∑ j, rs j)) : MvPolynomial (Fin (∑ j, rs j)) k :=
  let ⟨j, i⟩ := toBlock l
  MvPolynomial.rename (blockIn (rs := rs) j) (MvPolynomial.esymm (Fin (rs j)) k (i + 1))

theorem bes_blockIn_gen (j : Fin m) (i : Fin (rs j)) :
    bes k m rs (blockIn (rs := rs) j i)
      = MvPolynomial.rename (blockIn (rs := rs) j) (MvPolynomial.esymm (Fin (rs j)) k (i + 1)) := by
  unfold bes
  rw [toBlock_blockIn]

variable (k m rs) in

def bea (l : Fin (∑ j, rs j)) : MvPowerSeries (Fin (∑ j, rs j)) k :=
  (bes k m rs l : MvPowerSeries (Fin (∑ j, rs j)) k)

theorem bes_isHomogeneous (l : Fin (∑ j, rs j)) :
    (bes k m rs l).IsHomogeneous ((toBlock l).2 + 1) := by
  unfold bes
  rcases hjl : toBlock (rs := rs) l with ⟨j, i⟩
  simp only
  exact (esymm_isHomogeneous (k := k) (r := rs j) (i + 1)).rename_isHomogeneous

theorem constantCoeff_bea (l : Fin (∑ j, rs j)) :
    MvPowerSeries.constantCoeff (bea k m rs l) = 0 := by
  rw [← MvPowerSeries.coeff_zero_eq_constantCoeff_apply, bea, MvPolynomial.coeff_coe]
  exact (bes_isHomogeneous l).coeff_eq_zero (by simp)

variable (k m rs) in
theorem hasSubst_bea : MvPowerSeries.HasSubst (bea k m rs) :=
  MvPowerSeries.hasSubst_of_constantCoeff_zero constantCoeff_bea

def bwt (d : Fin (∑ j, rs j) →₀ ℕ) : ℕ :=
  d.sum fun l n => (((toBlock l).2 : ℕ) + 1) * n

theorem le_bwt (d : Fin (∑ j, rs j) →₀ ℕ) (l : Fin (∑ j, rs j)) : d l ≤ bwt d := by
  by_cases hl : l ∈ d.support
  · calc d l ≤ ((((toBlock l).2 : ℕ)) + 1) * d l := Nat.le_mul_of_pos_left _ (Nat.succ_pos _)
      _ ≤ bwt d := Finset.single_le_sum
          (f := fun l => (((toBlock l).2 : ℕ) + 1) * d l) (fun _ _ => Nat.zero_le _) hl
  · rw [Finsupp.notMem_support_iff.mp hl]; exact Nat.zero_le _

end BlockwiseFTSym

namespace BlockwiseFTSym

section MapFixedPoints

variable {R : Type*} [CommRing R] {G : Type*} [Group G] [MulSemiringAction G R]
  {σ : Type*}

@[reducible]
def mapMulSemiringAction : MulSemiringAction G (MvPolynomial σ R) where
  smul g p := MvPolynomial.map (MulSemiringAction.toRingHom G R g) p
  one_smul p := by
    show MvPolynomial.map _ p = p
    rw [show MulSemiringAction.toRingHom G R 1 = RingHom.id R from RingHom.ext (one_smul G)]
    exact MvPolynomial.map_id p
  mul_smul g h p := by
    show MvPolynomial.map _ p = MvPolynomial.map _ (MvPolynomial.map _ p)
    rw [MvPolynomial.map_map]
    exact congrArg (fun φ => MvPolynomial.map φ p)
      (RingHom.ext fun r => mul_smul g h r)
  smul_zero _ := map_zero _
  smul_add _ _ _ := map_add _ _ _
  smul_one _ := map_one _
  smul_mul _ _ _ := map_mul _ _ _

end MapFixedPoints

section Step

variable (k) {m : ℕ} (rs : Fin (m + 1) → ℕ)

def psiX : MvPolynomial (Fin (∑ j, rs j)) k ≃ₐ[k]
    MvPolynomial (Fin (rs (Fin.last m))) (MvPolynomial (Fin (∑ j, (rs ∘ Fin.castSucc) j)) k) :=
  (MvPolynomial.renameEquiv k ((stepIdx m rs).symm.trans (Equiv.sumComm _ _))).trans
    (MvPolynomial.sumAlgEquiv k _ _)

theorem stepIdx_symm_blockIn_last (i : Fin (rs (Fin.last m))) :
    ((stepIdx m rs).symm.trans (Equiv.sumComm _ _)) (blockIn (rs := rs) (Fin.last m) i)
      = Sum.inl i := by
  rw [blockIn_last, Equiv.trans_apply, Equiv.symm_apply_apply, Equiv.sumComm_apply, Sum.swap_inr]

theorem stepIdx_symm_blockIn_castSucc (j : Fin m) (i : Fin ((rs ∘ Fin.castSucc) j)) :
    ((stepIdx m rs).symm.trans (Equiv.sumComm _ _)) (blockIn (rs := rs) (Fin.castSucc j) i)
      = Sum.inr (blockIn (rs := rs ∘ Fin.castSucc) j i) := by
  rw [blockIn_castSucc, Equiv.trans_apply, Equiv.symm_apply_apply, Equiv.sumComm_apply, Sum.swap_inl]

theorem psiX_rename_blockIn_last (p : MvPolynomial (Fin (rs (Fin.last m))) k) :
    psiX k rs (MvPolynomial.rename (blockIn (rs := rs) (Fin.last m)) p)
      = MvPolynomial.map (algebraMap k _) p := by
  have key : (psiX k rs).toAlgHom.comp (MvPolynomial.rename (blockIn (rs := rs) (Fin.last m)))
      = MvPolynomial.mapAlgHom
          (Algebra.ofId k (MvPolynomial (Fin (∑ j, (rs ∘ Fin.castSucc) j)) k)) := by
    rw [show (psiX k rs).toAlgHom
        = (MvPolynomial.sumAlgEquiv k _ _).toAlgHom.comp
            (MvPolynomial.rename ((stepIdx m rs).symm.trans (Equiv.sumComm _ _))) from rfl,
      AlgHom.comp_assoc, MvPolynomial.rename_comp_rename,
      show ((stepIdx m rs).symm.trans (Equiv.sumComm _ _) : _ → _)
          ∘ blockIn (rs := rs) (Fin.last m) = Sum.inl from
        funext fun i => stepIdx_symm_blockIn_last rs i]
    exact MvPolynomial.sumAlgEquiv_comp_rename_inl k _ _
  exact DFunLike.congr_fun key p

theorem psiX_rename_blockIn_castSucc (j : Fin m) (p : MvPolynomial (Fin ((rs ∘ Fin.castSucc) j)) k) :
    psiX k rs (MvPolynomial.rename (blockIn (rs := rs) (Fin.castSucc j)) p)
      = MvPolynomial.C (MvPolynomial.rename (blockIn (rs := rs ∘ Fin.castSucc) j) p) := by
  have key : (psiX k rs).toAlgHom.comp (MvPolynomial.rename (blockIn (rs := rs) (Fin.castSucc j)))
      = (IsScalarTower.toAlgHom k (MvPolynomial (Fin (∑ j, (rs ∘ Fin.castSucc) j)) k) _).comp
          (MvPolynomial.rename (blockIn (rs := rs ∘ Fin.castSucc) j)) := by
    rw [show (psiX k rs).toAlgHom
        = (MvPolynomial.sumAlgEquiv k _ _).toAlgHom.comp
            (MvPolynomial.rename ((stepIdx m rs).symm.trans (Equiv.sumComm _ _))) from rfl,
      AlgHom.comp_assoc, MvPolynomial.rename_comp_rename,
      show ((stepIdx m rs).symm.trans (Equiv.sumComm _ _) : _ → _)
          ∘ blockIn (rs := rs) (Fin.castSucc j)
          = (Sum.inr : Fin _ → _) ∘ blockIn (rs := rs ∘ Fin.castSucc) j from
        funext fun i => stepIdx_symm_blockIn_castSucc rs j i,

      ← MvPolynomial.sumAlgEquiv_comp_rename_inr k _ _,
      AlgHom.comp_assoc, MvPolynomial.rename_comp_rename]
  exact DFunLike.congr_fun key p

theorem bes_blockIn (j : Fin (m + 1)) (i : Fin (rs j)) :
    bes k (m + 1) rs (blockIn (rs := rs) j i)
      = MvPolynomial.rename (blockIn (rs := rs) j) (MvPolynomial.esymm (Fin (rs j)) k (i + 1)) := by
  unfold bes
  rw [toBlock_blockIn]

theorem psiX_symm_X (i : Fin (rs (Fin.last m))) :
    (psiX k rs).symm (MvPolynomial.X i)
      = MvPolynomial.X (blockIn (rs := rs) (Fin.last m) i) := by
  rw [AlgEquiv.symm_apply_eq, ← MvPolynomial.rename_X (blockIn (rs := rs) (Fin.last m)) i,
    psiX_rename_blockIn_last, MvPolynomial.map_X]

theorem psiX_symm_C (r : MvPolynomial (Fin (∑ j, (rs ∘ Fin.castSucc) j)) k) :
    (psiX k rs).symm (MvPolynomial.C r)
      = MvPolynomial.rename (fun l => stepIdx m rs (Sum.inl l)) r := by
  rw [AlgEquiv.symm_apply_eq]
  have key : (psiX k rs).toAlgHom.comp
      (MvPolynomial.rename (fun l => stepIdx m rs (Sum.inl l)))
      = IsScalarTower.toAlgHom k (MvPolynomial (Fin (∑ j, (rs ∘ Fin.castSucc) j)) k) _ := by
    rw [show (psiX k rs).toAlgHom
        = (MvPolynomial.sumAlgEquiv k _ _).toAlgHom.comp
            (MvPolynomial.rename ((stepIdx m rs).symm.trans (Equiv.sumComm _ _))) from rfl,
      AlgHom.comp_assoc, MvPolynomial.rename_comp_rename,
      show ((stepIdx m rs).symm.trans (Equiv.sumComm _ _) : _ → _)
          ∘ (fun l => stepIdx m rs (Sum.inl l)) = Sum.inr from
        funext fun l => by
          rw [Function.comp_apply, Equiv.trans_apply, Equiv.symm_apply_apply,
            Equiv.sumComm_apply, Sum.swap_inl]]
    exact MvPolynomial.sumAlgEquiv_comp_rename_inr k _ _
  exact (DFunLike.congr_fun key r).symm

theorem step_conjugate :
    ((psiX k rs).toAlgHom.comp (MvPolynomial.aeval (bes k (m + 1) rs))).comp
        (psiX k rs).symm.toAlgHom
      = ((MvPolynomial.aeval (R := MvPolynomial (Fin (∑ j, (rs ∘ Fin.castSucc) j)) k)
            (es (MvPolynomial (Fin (∑ j, (rs ∘ Fin.castSucc) j)) k)
              (rs (Fin.last m)))).restrictScalars k).comp
          (MvPolynomial.mapAlgHom (R := k)
            (MvPolynomial.aeval (bes k m (rs ∘ Fin.castSucc)))) := by
  refine AlgHom.coe_ringHom_injective (MvPolynomial.ringHom_ext ?_ ?_)
  ·
    intro r
    simp only [AlgHom.coe_toRingHom, AlgHom.comp_apply, AlgEquiv.coe_toAlgHom,
      AlgHom.restrictScalars_apply]
    rw [psiX_symm_C, MvPolynomial.mapAlgHom_apply, MvPolynomial.map_C, MvPolynomial.aeval_C]
    change _ = MvPolynomial.C (MvPolynomial.aeval _ r)
    have lhs_is : ∀ r', psiX k rs (MvPolynomial.aeval (bes k (m + 1) rs)
        (MvPolynomial.rename (fun l => stepIdx m rs (Sum.inl l)) r'))
        = ((psiX k rs).toAlgHom.comp ((MvPolynomial.aeval (bes k (m + 1) rs)).comp
            (MvPolynomial.rename (fun l => stepIdx m rs (Sum.inl l))))) r' := fun _ => rfl
    have rhs_is : ∀ r', (MvPolynomial.C (MvPolynomial.aeval (bes k m (rs ∘ Fin.castSucc)) r')
        : MvPolynomial (Fin (rs (Fin.last m))) _)
        = ((IsScalarTower.toAlgHom k (MvPolynomial (Fin (∑ j, (rs ∘ Fin.castSucc) j)) k) _).comp
            (MvPolynomial.aeval (bes k m (rs ∘ Fin.castSucc)))) r' := fun _ => rfl
    rw [lhs_is, rhs_is]
    refine DFunLike.congr_fun (MvPolynomial.algHom_ext fun l' => ?_) r
    rw [← lhs_is, ← rhs_is, MvPolynomial.rename_X, MvPolynomial.aeval_X, MvPolynomial.aeval_X]
    obtain ⟨⟨j', i'⟩, rfl⟩ :=
      (finSigmaFinEquiv (n := rs ∘ Fin.castSucc)).surjective l'
    rw [← blockIn_eq_finSigmaFinEquiv, ← blockIn_castSucc, bes_blockIn,
      psiX_rename_blockIn_castSucc]
    congr 1
    exact (bes_blockIn_gen (k := k) (rs := rs ∘ Fin.castSucc) j' i').symm
  ·
    intro i
    simp only [AlgHom.coe_toRingHom, AlgHom.comp_apply, AlgEquiv.coe_toAlgHom,
      AlgHom.restrictScalars_apply]
    rw [psiX_symm_X, MvPolynomial.aeval_X, bes_blockIn, psiX_rename_blockIn_last,
      MvPolynomial.mapAlgHom_apply, MvPolynomial.map_X, MvPolynomial.aeval_X]
    show _ = MvPolynomial.esymm _ _ (i + 1)
    exact MvPolynomial.map_esymm _ _ _ _

end Step

section StepEquivariance

variable (k : Type u) [CommRing k] {m : ℕ} (rs : Fin (m + 1) → ℕ)

end StepEquivariance

variable (k m rs) in

theorem aeval_bes_injective :
    Function.Injective (MvPolynomial.aeval (R := k) (bes k m rs)) := by
  induction m with
  | zero =>

    have hz : ∑ j : Fin 0, rs j = 0 := by simp
    have hid : MvPolynomial.aeval (R := k) (bes k 0 rs) = AlgHom.id k _ :=
      MvPolynomial.algHom_ext fun i => (Fin.cast hz i).elim0
    rw [hid]
    exact fun _ _ h => h
  | succ m ih =>

    have hconj := step_conjugate k rs
    have heq : ∀ q,
        psiX k rs (MvPolynomial.aeval (bes k (m + 1) rs) q)
          = (((MvPolynomial.aeval (R := MvPolynomial _ k)
              (es (MvPolynomial (Fin (∑ j, (rs ∘ Fin.castSucc) j)) k)
                (rs (Fin.last m)))).restrictScalars k).comp
            (MvPolynomial.mapAlgHom (R := k)
              (MvPolynomial.aeval (bes k m (rs ∘ Fin.castSucc))))) (psiX k rs q) := fun q => by
      have := DFunLike.congr_fun hconj (psiX k rs q)
      rwa [AlgHom.comp_apply, AlgHom.comp_apply, AlgEquiv.toAlgHom_apply,
        AlgEquiv.toAlgHom_apply, AlgEquiv.symm_apply_apply] at this
    intro q q' h
    have h' : psiX k rs (MvPolynomial.aeval _ q) = psiX k rs (MvPolynomial.aeval _ q') :=
      congrArg _ h
    rw [heq, heq] at h'

    have hinj1 : Function.Injective
        (MvPolynomial.aeval (R := MvPolynomial _ k)
          (es (MvPolynomial (Fin (∑ j, (rs ∘ Fin.castSucc) j)) k) (rs (Fin.last m)))) :=
      aeval_es_injective

    have hinj2 : Function.Injective
        (MvPolynomial.mapAlgHom (R := k) (σ := Fin (rs (Fin.last m)))
          (MvPolynomial.aeval (bes k m (rs ∘ Fin.castSucc)))) := by
      intro a b hab
      simp only [MvPolynomial.mapAlgHom_apply] at hab
      exact MvPolynomial.map_injective _
        (fun x y hxy => ih (rs := rs ∘ Fin.castSucc) hxy) hab
    exact (psiX k rs).injective (hinj2 (hinj1 h'))

def beP (d : Fin (∑ j, rs j) →₀ ℕ) : MvPolynomial (Fin (∑ j, rs j)) k :=
  d.prod fun l n => bes k m rs l ^ n

theorem beP_isHomogeneous (d : Fin (∑ j, rs j) →₀ ℕ) :
    (beP (k := k) (rs := rs) d).IsHomogeneous (bwt d) :=
  MvPolynomial.IsHomogeneous.prod d.support (fun l => bes k m rs l ^ d l)
    (fun l => (((toBlock l).2 : ℕ) + 1) * d l)
    fun l _ => (bes_isHomogeneous l).pow (d l)

theorem prod_bea_eq_coe_beP (d : Fin (∑ j, rs j) →₀ ℕ) :
    (d.prod fun l n => bea k m rs l ^ n)
      = ((beP d : MvPolynomial (Fin (∑ j, rs j)) k) : MvPowerSeries _ k) := by
  simp only [Finsupp.prod, beP, bea]
  rw [← MvPolynomial.coeToMvPowerSeries.ringHom_apply, map_prod]
  refine Finset.prod_congr rfl fun l _ => ?_
  rw [map_pow, MvPolynomial.coeToMvPowerSeries.ringHom_apply]

def bwtSet (N : ℕ) : Finset (Fin (∑ j, rs j) →₀ ℕ) :=
  (Finset.Iic (bnd N)).filter fun d => bwt d = N

theorem mem_bwtSet {N : ℕ} {d : Fin (∑ j, rs j) →₀ ℕ} : d ∈ bwtSet (rs := rs) N ↔ bwt d = N := by
  rw [bwtSet, Finset.mem_filter, Finset.mem_Iic, and_iff_right_iff_imp]
  intro h l
  rw [bnd, Finsupp.coe_equivFunOnFinite_symm]
  exact h ▸ le_bwt d l

theorem coeff_aeval_bes (q : MvPolynomial (Fin (∑ j, rs j)) k) (e : Fin (∑ j, rs j) →₀ ℕ) :
    MvPolynomial.coeff e (MvPolynomial.aeval (bes k m rs) q)
      = ∑ d ∈ bwtSet e.degree,
          MvPolynomial.coeff d q * MvPolynomial.coeff e (beP (k := k) (rs := rs) d) := by
  conv_lhs => rw [q.as_sum, map_sum, MvPolynomial.coeff_sum]
  simp_rw [MvPolynomial.aeval_monomial, MvPolynomial.algebraMap_eq, MvPolynomial.coeff_C_mul]
  change ∑ d ∈ q.support, MvPolynomial.coeff d q * MvPolynomial.coeff e (beP (k := k) d) = _
  rw [← Finset.sum_filter_add_sum_filter_not q.support (fun d => bwt d = e.degree)]
  have h0 : ∑ d ∈ q.support.filter (fun d => ¬ bwt d = e.degree),
      MvPolynomial.coeff d q * MvPolynomial.coeff e (beP (k := k) (rs := rs) d) = 0 :=
    Finset.sum_eq_zero fun d hd => by
      rw [(beP_isHomogeneous d).coeff_eq_zero (Ne.symm (Finset.mem_filter.mp hd).2), mul_zero]
  rw [h0, add_zero]
  have hset : q.support.filter (fun d => bwt d = e.degree)
      = (bwtSet (rs := rs) e.degree).filter (· ∈ q.support) := by
    ext d
    simp only [Finset.mem_filter, mem_bwtSet]
    exact and_comm
  rw [hset, Finset.sum_filter]
  refine Finset.sum_congr rfl fun d _ => ?_
  split_ifs with h
  · rfl
  · rw [MvPolynomial.notMem_support_iff.mp h, zero_mul]

theorem coeff_subst_bea (f : MvPowerSeries (Fin (∑ j, rs j)) k) (e : Fin (∑ j, rs j) →₀ ℕ) :
    MvPowerSeries.coeff e (MvPowerSeries.subst (bea k m rs) f)
      = ∑ d ∈ bwtSet e.degree,
          MvPowerSeries.coeff d f * MvPolynomial.coeff e (beP (k := k) (rs := rs) d) := by
  rw [MvPowerSeries.coeff_subst (hasSubst_bea k m rs)]
  rw [finsum_eq_sum_of_support_subset _ (s := bwtSet (rs := rs) e.degree) ?_]
  · refine Finset.sum_congr rfl fun d _ => ?_
    rw [prod_bea_eq_coe_beP, MvPolynomial.coeff_coe, smul_eq_mul]
  · intro d hd
    rw [Function.mem_support, prod_bea_eq_coe_beP, MvPolynomial.coeff_coe] at hd
    rw [Finset.mem_coe, mem_bwtSet]
    by_contra hne
    exact hd (by rw [(beP_isHomogeneous d).coeff_eq_zero (Ne.symm hne), smul_zero])

theorem aeval_truncFinset_isHomogeneous (f : MvPowerSeries (Fin (∑ j, rs j)) k) (N : ℕ) :
    (MvPolynomial.aeval (bes k m rs)
      (MvPowerSeries.truncFinset k (bwtSet (rs := rs) N) f)).IsHomogeneous N := by
  rw [MvPowerSeries.truncFinset_apply, map_sum]
  apply MvPolynomial.IsHomogeneous.sum
  intro d hd
  rw [MvPolynomial.aeval_monomial, MvPolynomial.algebraMap_eq, ← mem_bwtSet.mp hd]
  exact (beP_isHomogeneous d).C_mul _

theorem coeff_subst_bea_eq_coeff_aeval (f : MvPowerSeries (Fin (∑ j, rs j)) k)
    (e : Fin (∑ j, rs j) →₀ ℕ) :
    MvPowerSeries.coeff e (MvPowerSeries.subst (bea k m rs) f)
      = MvPolynomial.coeff e (MvPolynomial.aeval (bes k m rs)
          (MvPowerSeries.truncFinset k (bwtSet (rs := rs) e.degree) f)) := by
  rw [coeff_subst_bea, coeff_aeval_bes]
  refine Finset.sum_congr rfl fun d hd => ?_
  rw [MvPowerSeries.coeff_truncFinset_of_mem _ hd]

theorem subst_bea_injective : Function.Injective (MvPowerSeries.subst (R := k) (bea k m rs)) := by
  rw [← MvPowerSeries.coe_substAlgHom (hasSubst_bea k m rs)]
  refine (injective_iff_map_eq_zero _).mpr fun f hf => ?_
  rw [MvPowerSeries.coe_substAlgHom] at hf
  ext d
  have hP : MvPolynomial.aeval (bes k m rs)
      (MvPowerSeries.truncFinset k (bwtSet (rs := rs) (bwt d)) f) = 0 := by
    ext e
    by_cases he : e.degree = bwt d
    · rw [← he, ← coeff_subst_bea_eq_coeff_aeval, hf, map_zero, MvPolynomial.coeff_zero]
    · rw [(aeval_truncFinset_isHomogeneous f (bwt d)).coeff_eq_zero he, MvPolynomial.coeff_zero]
  have h0 : MvPowerSeries.truncFinset k (bwtSet (rs := rs) (bwt d)) f = 0 :=
    aeval_bes_injective k m rs (by rw [hP, map_zero])
  have := congrArg (MvPolynomial.coeff d) h0
  rwa [MvPowerSeries.coeff_truncFinset_of_mem _ (mem_bwtSet.mpr rfl), MvPolynomial.coeff_zero]
    at this

end BlockwiseFTSym

open BlockwiseFTSym

variable (k) (m : ℕ) (rs : Fin m → ℕ)

end MvPowerSeries
