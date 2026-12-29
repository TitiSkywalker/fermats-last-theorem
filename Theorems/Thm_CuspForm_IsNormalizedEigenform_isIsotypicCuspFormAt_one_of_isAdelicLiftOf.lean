module
public import Definitions.Def_CuspForm_PrimitiveFormGamma1
public import Definitions.Def_CuspForm_AdelicLiftGamma1
public import Definitions.Def_CuspForm_AdelicLift
public import Definitions.Def_CuspForm_Newforms
public import Definitions.Def_AutomorphicForm_CuspidalConstituent
public import P2M.Util
public import P2M.Sol.S_CuspForm_IsNormalizedEigenform_isIsotypicCuspFormAt_one_of_isAdelicLiftOf
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instCountableOfNumberField_definitions
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL AutomorphicForm.mem_borelSubgroup_iff AutomorphicForm.borelDiagFst_apply_val AutomorphicForm.borelDiagSnd_apply_val NumberField.StandardAddChar.ratArchLine_apply NumberField.StandardAddChar.AdelicTraceData.mk.sizeOf_spec NumberField.StandardAddChar.AdelicTraceData.mk.injEq AutomorphicForm.whittakerCoefficient_zero LocalGL2.coe_localRepSome LocalGL2.coe_diagPi LocalGL2.coe_localRepInf LocalGL2.coe_localRepSome_inv LocalGL2.coe_unipotentInt LocalGL2.coe_weylInt LocalGL2.coe_diagPi_inv LocalGL2.transposeGL_val LocalGL2.transposeGL_one LocalGL2.swapUnit_val

set_option autoImplicit false

open MeasureTheory NumberField IsDedekindDomain
open NumberField.AdelicHaar NumberField.AdelicLevel NumberField.AdelicBox
open AutomorphicForm AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering

theorem CuspForm.IsNormalizedEigenform.isIsotypicCuspFormAt_one_of_isAdelicLiftOf
    {M : ℕ} [NeZero M] {g : CuspForm (CongruenceSubgroup.Gamma0 M) 2}
    (hg : g.IsNormalizedEigenform)
    (Φ : AdelicGL2 (𝓞 ℚ) ℚ → ℂ) (hΦ : g.IsAdelicLiftOf Φ)
    (S : Finset (HeightOneSpectrum (𝓞 ℚ)))
    (hS : ∀ v : HeightOneSpectrum (𝓞 ℚ), v ∉ S → ¬ v.asIdeal ∣ AdelicDock.ratLevel M)
    (Ψ : HeckeEigensystem ℚ ℂ)
    (ha : ∀ v : HeightOneSpectrum (𝓞 ℚ), v ∉ S →
      Ψ.a v = ModularFormClass.qCoeff g (Ideal.absNorm v.asIdeal))
    (hb : ∀ v : HeightOneSpectrum (𝓞 ℚ), v ∉ S → Ψ.b v = (Ideal.absNorm v.asIdeal : ℂ)) :
    IsIsotypicCuspFormAt ℚ (productionPinsGeneral ℚ) (1 : (productionPinsGeneral ℚ).Z →* ℂˣ) (AdelicDock.ratLevel M) S Ψ Φ := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_IsNormalizedEigenform_isIsotypicCuspFormAt_one_of_isAdelicLiftOf.solution
