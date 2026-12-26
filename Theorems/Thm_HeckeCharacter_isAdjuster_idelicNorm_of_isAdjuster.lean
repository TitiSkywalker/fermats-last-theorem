module
public import Definitions.Def_LanglandsTunnell_ArtinCoreCTM
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import P2M.Util
public import P2M.Sol.S_HeckeCharacter_isAdjuster_idelicNorm_of_isAdjuster
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instHenselianLocalRingOfCompactSpaceOfIsNoetherianRing NumberField.instHenselianLocalRingAdicCompletionIntegers instIsAdicCompleteMaximalIdealOfCompactSpace NumberField.instIsAdicCompleteMaximalIdealAdicCompletionIntegers instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instCountableOfNumberField_definitions

set_option autoImplicit false
open NumberField IsDedekindDomain

theorem HeckeCharacter.isAdjuster_idelicNorm_of_isAdjuster (A B : Type*) [Field A]
    [NumberField A] [Field B] [NumberField B] [Algebra A B] (𝔪 : Ideal (𝓞 A))
    {v : (AdeleRing (𝓞 B) B)ˣ} {α : Bˣ} :
    HeckeCharacter.IsAdjuster B (HeckeCharacter.modulusExt A B 𝔪) v α →
      HeckeCharacter.IsAdjuster A 𝔪
        ((M4aHerbrand.GenuineDescent.genuineBaseChange A B).idelicNorm v)
        (Units.map (Algebra.norm A) α) := by p2m_exact_reverting @_root_.P2MW.S_HeckeCharacter_isAdjuster_idelicNorm_of_isAdjuster.solution
