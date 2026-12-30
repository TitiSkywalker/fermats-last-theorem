module
public import Definitions.Def_AutomorphicForm_TransversalMeasure
public import Definitions.Def_AutomorphicForm_UnitFactorizableOfType
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_M4aHerbrand_AdeleTopologyFacts
public import Theorems.Thm_M4aHerbrand_subsingleton_ideleGaloisDescent
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_M4aHerbrand_IdeleGaloisDescent_unitsAct_idelesBaseChange

set_option autoImplicit false

open NumberField IsDedekindDomain

theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]
    (D : M4aHerbrand.IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L) (y : (AdeleRing (𝓞 K) K)ˣ) :
    M4aHerbrand.IdeleGaloisDescent.unitsAct D σ (AutomorphicForm.TransversalMeasure.idelesBaseChange K L y) =
      AutomorphicForm.TransversalMeasure.idelesBaseChange K L y := by
  have hD : D = M4aHerbrand.GenuineDescent.genuineDescentDatum K L :=
    (M4aHerbrand.subsingleton_ideleGaloisDescent (𝓞 L) K L).elim _ _
  subst hD
  refine Units.ext ?_
  show (M4aHerbrand.GenuineDescent.genuineDescentDatum K L).act σ
      ((AutomorphicForm.TransversalMeasure.idelesBaseChange K L y : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)
    = (AutomorphicForm.TransversalMeasure.idelesBaseChange K L y : AdeleRing (𝓞 L) L)
  rw [M4aHerbrand.GenuineDescent.genuineDescentDatum_act]
  letI := (M4aHerbrand.Bridge.genuineβ K L).toAlgebra
  have hval : ((AutomorphicForm.TransversalMeasure.idelesBaseChange K L y : (AdeleRing (𝓞 L) L)ˣ) : AdeleRing (𝓞 L) L)
      = algebraMap (AdeleRing (𝓞 K) K) (AdeleRing (𝓞 L) L) (y : AdeleRing (𝓞 K) K) := rfl
  rw [hval]
  exact ((M4aHerbrand.Bridge.genuineTensorEquiv K L).symm.trans
    ((Algebra.TensorProduct.congr AlgEquiv.refl σ).trans (M4aHerbrand.Bridge.genuineTensorEquiv K L))).commutes _
