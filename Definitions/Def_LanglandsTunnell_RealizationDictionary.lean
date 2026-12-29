module
public import Mathlib
public import Definitions.Def_AutomorphicForm_HeckeEigensystem
public import Definitions.Def_FormalHecke_Eigensystem
public import Definitions.Def_LanglandsTunnell_ExplicitLift
public import Definitions.Def_ModularForm_EisensteinChiNegThree
public import Definitions.Def_CuspForm_IntegralLattice
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm
open FLT.ExplicitLift EisensteinWeightOne CuspForm Zsqrtd

noncomputable section

namespace AutomorphicForm

def ratPrime (p : Nat.Primes) : HeightOneSpectrum (𝓞 ℚ) :=
  (Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).symm p

end AutomorphicForm

end
