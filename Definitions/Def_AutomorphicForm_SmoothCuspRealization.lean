module
public import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
public import Definitions.Def_AutomorphicForm_HeckeEigensystemMap
public import Definitions.Def_LocalLanglands_HeckeCosetSystem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open IsDedekindDomain NumberField MeasureTheory Matrix
open AutomorphicForm HeckeIntegralSeam

noncomputable section

namespace AutomorphicForm

variable (F : Type) [Field F] [NumberField F]

namespace SmoothCusp

def heckeCosetSum {n : ℕ} (reps : Fin n → AdelicGL2 (𝓞 F) F)
    (φ : AdelicGL2 (𝓞 F) F → ℂ) (g : AdelicGL2 (𝓞 F) F) : ℂ :=
  ∑ i, φ (g * reps i)

theorem heckeCosetSum_mul_right {n : ℕ} {U : Subgroup (AdelicGL2 (𝓞 F) F)}
    {φ : AdelicGL2 (𝓞 F) F → ℂ}
    (hinv : ∀ g : AdelicGL2 (𝓞 F) F, ∀ u ∈ U, φ (g * u) = φ g)
    (reps : Fin n → AdelicGL2 (𝓞 F) F) (u : Fin n → AdelicGL2 (𝓞 F) F)
    (hu : ∀ i, u i ∈ U) (g : AdelicGL2 (𝓞 F) F) :
    heckeCosetSum F (fun i => reps i * u i) φ g = heckeCosetSum F reps φ g := by
  unfold heckeCosetSum
  congr 1; ext i
  rw [← mul_assoc]
  exact hinv (g * reps i) (u i) (hu i)

def IsHeckeCosetEigenfunctionAt (U : Subgroup (AdelicGL2 (𝓞 F) F))
    (gv : AdelicGL2 (𝓞 F) F) (v : HeightOneSpectrum (𝓞 F))
    (φ : AdelicGL2 (𝓞 F) F → ℂ) (c : ℂ) : Prop :=
  ∃ reps : Fin (Ideal.absNorm v.asIdeal + 1) → AdelicGL2 (𝓞 F) F,
    IsHeckeCosetSystem U gv reps ∧
    ∀ g : AdelicGL2 (𝓞 F) F, heckeCosetSum F reps φ g = c * φ g

end SmoothCusp

open SmoothCusp

structure SmoothCuspRealizationAt (pins : CarrierPins F) (Φ : HeckeEigensystem F ℂ) where
  toFun : AdelicGL2 (𝓞 F) F → ℂ
  exists_ne_zero : ∃ g : AdelicGL2 (𝓞 F) F, toFun g ≠ 0
  centralChar : pins.Z →* ℂˣ
  smoothCusp : IsSmoothCuspAutomorphicFnAt F pins centralChar toFun
  level_invariant : ∀ g : AdelicGL2 (𝓞 F) F, ∀ u ∈ pins.U Φ.level, toFun (g * u) = toFun g
  exceptionalSet : Finset (HeightOneSpectrum (𝓞 F))
  hecke_eigen : ∀ v : HeightOneSpectrum (𝓞 F), v ∉ exceptionalSet →
    IsHeckeCosetEigenfunctionAt F (pins.U Φ.level) (pins.gen v) v toFun (Φ.a v)
  central_eigen : ∀ v : HeightOneSpectrum (𝓞 F), v ∉ exceptionalSet →
    ∀ g : AdelicGL2 (𝓞 F) F,
      toFun (centralScalar (𝓞 F) F (Matrix.GeneralLinearGroup.det (pins.gen v)) * g)
        = Φ.b v * toFun g

def IsSmoothCuspRealizable (pins : CarrierPins F) (Φ : HeckeEigensystem F ℂ) : Prop :=
  Nonempty (SmoothCuspRealizationAt F pins Φ)

variable {F}

theorem SmoothCuspRealizationAt.toFun_ne_zero {pins : CarrierPins F}
    {Φ : HeckeEigensystem F ℂ} (R : SmoothCuspRealizationAt F pins Φ) :
    R.toFun ≠ fun _ => 0 := by
  obtain ⟨g, hg⟩ := R.exists_ne_zero
  intro h; exact hg (congrFun h g)

theorem SmoothCuspRealizationAt.left_invariant {pins : CarrierPins F}
    {Φ : HeckeEigensystem F ℂ} (R : SmoothCuspRealizationAt F pins Φ)
    (γ : GL (Fin 2) F) (g : AdelicGL2 (𝓞 F) F) :
    R.toFun (globalPoints (𝓞 F) F γ * g) = R.toFun g := by
  letI := pins.mS
  exact (((lsXiMemberAt_iff (𝓞 F) F pins.μ pins.Z R.centralChar pins.D R.toFun).mp
    R.smoothCusp.1.1).1).left_invariant γ g

theorem SmoothCuspRealizationAt.isKfSmooth {pins : CarrierPins F}
    {Φ : HeckeEigensystem F ℂ} (R : SmoothCuspRealizationAt F pins Φ) :
    IsKfSmooth F R.toFun :=
  R.smoothCusp.2

variable (F)

namespace SmoothCusp

theorem not_isHeckeCosetEigenfunctionAt_bot (gv : AdelicGL2 (𝓞 F) F)
    (v : HeightOneSpectrum (𝓞 F)) (φ : AdelicGL2 (𝓞 F) F → ℂ) (c : ℂ) :
    ¬ IsHeckeCosetEigenfunctionAt F ⊥ gv v φ c := by
  rintro ⟨reps, hsys, -⟩
  have hall : ∀ i, reps i = gv := fun i => by
    obtain ⟨u, hu, w, hw, hx⟩ := HeckePair.mem_doubleCoset_iff.mp (hsys.mem_doubleCoset i)
    rw [Subgroup.mem_bot] at hu hw
    rw [hu, hw, one_mul, mul_one] at hx; exact hx.symm
  have hN : Ideal.absNorm v.asIdeal ≠ 0 := Ideal.absNorm_eq_zero_iff.not.mpr v.ne_bot
  have h1 : 1 < Ideal.absNorm v.asIdeal + 1 := by omega
  have heq : (0 : Fin (Ideal.absNorm v.asIdeal + 1)) = ⟨1, h1⟩ := by
    apply hsys.mk_injective
    show QuotientGroup.mk (reps 0) = QuotientGroup.mk (reps ⟨1, h1⟩)
    rw [hall 0, hall ⟨1, h1⟩]
  have : (0 : ℕ) = 1 := congrArg Fin.val heq
  omega

end SmoothCusp

variable {F}

theorem SmoothCuspRealizationAt.centralChar_apply_eq {pins : CarrierPins F}
    {Φ : HeckeEigensystem F ℂ} (R : SmoothCuspRealizationAt F pins Φ)
    (z : pins.Z) {g : AdelicGL2 (𝓞 F) F} (hg : R.toFun g ≠ 0) :
    ((R.centralChar z : ℂˣ) : ℂ) =
      R.toFun (centralScalar (𝓞 F) F (z : (AdeleRing (𝓞 F) F)ˣ) * g) / R.toFun g := by
  letI := pins.mS
  have ht := (((lsXiMemberAt_iff (𝓞 F) F pins.μ pins.Z R.centralChar pins.D R.toFun).mp
    R.smoothCusp.1.1).1).central_transform z g
  rw [ht, mul_div_assoc, div_self hg, mul_one]

theorem SmoothCuspRealizationAt.centralChar_det_gen_eq_b {pins : CarrierPins F}
    {Φ : HeckeEigensystem F ℂ} (R : SmoothCuspRealizationAt F pins Φ)
    {v : HeightOneSpectrum (𝓞 F)} (hv : v ∉ R.exceptionalSet) (z : pins.Z)
    (hz : (z : (AdeleRing (𝓞 F) F)ˣ) = Matrix.GeneralLinearGroup.det (pins.gen v)) :
    ((R.centralChar z : ℂˣ) : ℂ) = Φ.b v := by
  obtain ⟨g, hg⟩ := R.exists_ne_zero
  rw [R.centralChar_apply_eq z hg, hz, R.central_eigen v hv g, mul_div_assoc, div_self hg,
    mul_one]

section Inhabitor

variable (F)

def degenerateEigensystem (N : Ideal (𝓞 F)) (hN : N ≠ ⊥) : HeckeEigensystem F ℂ where
  level := N
  level_ne_bot := hN
  a := fun v => ((Ideal.absNorm v.asIdeal : ℕ) : ℂ) + 1
  b := fun _ => 1

@[simp] theorem degenerateEigensystem_a (N : Ideal (𝓞 F)) (hN : N ≠ ⊥)
    (v : HeightOneSpectrum (𝓞 F)) :
    (degenerateEigensystem F N hN).a v = ((Ideal.absNorm v.asIdeal : ℕ) : ℂ) + 1 := rfl

@[simp] theorem degenerateEigensystem_b (N : Ideal (𝓞 F)) (hN : N ≠ ⊥)
    (v : HeightOneSpectrum (𝓞 F)) : (degenerateEigensystem F N hN).b v = 1 := rfl

end Inhabitor

end AutomorphicForm

end
