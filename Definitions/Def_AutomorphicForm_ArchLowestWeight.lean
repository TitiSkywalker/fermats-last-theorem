module
public import Mathlib
public import Definitions.Def_AutomorphicForm_ViaCompactCuspNotion
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField NumberField.InfinitePlace NumberField.InfinitePlace.Completion
open scoped Manifold

noncomputable section

namespace AutomorphicForm

def IsArchLowestWeightAt {F : Type} [Field F] [NumberField F] (w : InfinitePlace F)
    (hw : w.IsReal) (φ : AdelicGL2 (𝓞 F) F → ℂ) : Prop :=
  ∃ σ : ℂ, ∀ g : AdelicGL2 (𝓞 F) F, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) fun z : UpperHalfPlane =>
    (((z.im : ℝ) : ℂ) ^ σ) * φ (g * adelicArchGLInclAt F w
      (Matrix.GeneralLinearGroup.map
        ((InfinitePlace.Completion.ringEquivRealOfIsReal hw).symm.toRingHom)
        (iwasawaSectionGL z)))

variable {F : Type} [Field F] [NumberField F]

theorem isArchLowestWeightAt_zero (w : InfinitePlace F) (hw : w.IsReal) :
    IsArchLowestWeightAt w hw (fun _ => 0) :=
  ⟨0, fun _ => by simpa using mdifferentiable_const⟩

end AutomorphicForm

end

section Battery
open AutomorphicForm
end Battery
