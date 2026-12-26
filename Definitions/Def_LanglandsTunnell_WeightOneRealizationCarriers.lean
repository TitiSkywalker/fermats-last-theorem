module
public import Mathlib
public import Definitions.Def_LanglandsTunnell_RealizationDictionary
public import Definitions.Def_LanglandsTunnell_TunnellExistenceCarriers
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm
open FLT.ExplicitLift EisensteinWeightOne CuspForm Zsqrtd
open CongruenceSubgroup

noncomputable section

namespace CuspForm

def IsWeightOneChiNegThreeRealized (M : ℕ) (b : ℕ → ℤ√(-2)) : Prop :=
  ∃ (ι : ℤ√(-2) →+* ℂ) (f : CuspForm (Gamma1 M) 1),
    ∀ n : ℕ, ModularFormClass.qCoeff f n = ι (b n)

end CuspForm

namespace AutomorphicForm

end AutomorphicForm

namespace CuspForm

end CuspForm

namespace AutomorphicForm

end AutomorphicForm

namespace LanglandsTunnell

end LanglandsTunnell

end
