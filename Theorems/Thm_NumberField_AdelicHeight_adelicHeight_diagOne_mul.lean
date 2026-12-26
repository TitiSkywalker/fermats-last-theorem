module
public import Definitions.Def_AutomorphicForm_RightConvolution
public import Definitions.Def_AutomorphicForm_FactorizableTestFn
public import Definitions.Def_AutomorphicForm_BoundedGenuineCuspRealization
public import Definitions.Def_NumberField_TateGlobalZeta
public import Definitions.Def_NumberField_AdelicHeight
public import P2M.Util
public import P2M.Sol.S_NumberField_AdelicHeight_adelicHeight_diagOne_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instCountableOfNumberField_definitions

set_option autoImplicit false

open NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar MeasureTheory
open AutomorphicForm AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering
open IsDedekindDomain NumberField.TateGlobal NumberField.AdelicHeight

theorem NumberField.AdelicHeight.adelicHeight_diagOne_mul
    (F : Type) [Field F] [NumberField F] (a : (AdeleRing (𝓞 F) F)ˣ) (h : AdelicGL2 (𝓞 F) F) :
    adelicHeight F (diagOne a * h) = ideleNorm F a * adelicHeight F h := by p2m_exact_reverting @_root_.P2MW.S_NumberField_AdelicHeight_adelicHeight_diagOne_mul.solution
