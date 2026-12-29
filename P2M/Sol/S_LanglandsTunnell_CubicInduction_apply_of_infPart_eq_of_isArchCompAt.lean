module
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import Definitions.Def_RatIdele_Normalizer
public import Definitions.Def_LanglandsTunnell_ConverseData
public import Definitions.Def_LanglandsTunnell_CubicInduction_GlobalZeta31
public import Definitions.Def_LanglandsTunnell_CubicInduction_MirabolicMajorant
public import Definitions.Def_LanglandsTunnell_CubicLambda
public import Definitions.Def_LanglandsTunnell_CubicInduction_ArchZeta31
public import Definitions.Def_LanglandsTunnell_HeckeTate
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_CubicInduction_apply_of_infPart_eq_of_isArchCompAt

set_option autoImplicit false

open NumberField LanglandsTunnell.Converse

open LanglandsTunnell.CubicInduction in

theorem solution
    (χ : (AdeleRing (𝓞 ℚ) ℚ)ˣ →* ℂˣ)
    (E : (InfiniteAdeleRing ℚ)ˣ →* (AdeleRing (𝓞 ℚ) ℚ)ˣ)
    (hE : ∀ u : (InfiniteAdeleRing ℚ)ˣ,
      M4aHerbrand.infPart (E u) = u ∧ RatIdele.finPart (E u) = 1)
    (t : ℂ) (e : ℤ) (hχ : ∀ v : InfinitePlace ℚ, v.IsReal → IsArchCompAt ℚ χ v t e)
    (z : (InfiniteAdeleRing ℚ)ˣ) (v : InfinitePlace ℚ) (hv : v.IsReal) :
    ((χ (E z) : ℂˣ) : ℂ) =
      ((‖(z : InfiniteAdeleRing ℚ) v‖ : ℂ) ^ ((v.mult : ℂ) * t)) *
        (NumberField.InfinitePlace.Completion.extensionEmbedding v ((z : InfiniteAdeleRing ℚ) v) /
            (‖(z : InfiniteAdeleRing ℚ) v‖ : ℂ)) ^ e := by

  let zv : (v.Completion)ˣ :=
    ⟨(z : InfiniteAdeleRing ℚ) v, ((z⁻¹ : (InfiniteAdeleRing ℚ)ˣ) : InfiniteAdeleRing ℚ) v,
      congrFun z.mul_inv v, congrFun z.inv_mul v⟩
  have hEz : E z = TateGlobal.archUnitHom v zv := by
    apply Units.ext
    show ((E z : (AdeleRing (𝓞 ℚ) ℚ)ˣ) : AdeleRing (𝓞 ℚ) ℚ)
      = ((AdelicVolume.archCentralUnit ℚ v zv : (AdeleRing (𝓞 ℚ) ℚ)ˣ) : AdeleRing (𝓞 ℚ) ℚ)
    have h1 : ((E z : (AdeleRing (𝓞 ℚ) ℚ)ˣ) : AdeleRing (𝓞 ℚ) ℚ).1 = (z : InfiniteAdeleRing ℚ) :=
      congrArg Units.val (hE z).1
    have h2 : ((E z : (AdeleRing (𝓞 ℚ) ℚ)ˣ) : AdeleRing (𝓞 ℚ) ℚ).2 = 1 := congrArg Units.val (hE z).2
    refine Prod.ext ?_ ?_
    · rw [h1]
      funext w
      have hw : w = v := Subsingleton.elim w v
      subst hw
      exact (AdelicVolume.archCentralUnit_fst_self (F := ℚ) w zv).symm
    · rw [h2]
      exact (AdelicVolume.archCentralUnit_snd (F := ℚ) v zv).symm
  rw [hEz]
  exact hχ v hv zv
