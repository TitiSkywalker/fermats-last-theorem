import Mathlib
import Definitions.Def_ExtEndgame_ProductionDatum
import Definitions.Def_NumberField_LevelArithmeticModP
import Definitions.Def_M4aHerbrand_IdeleClassVocab
import Definitions.Def_GroupCohomology_RepPi
import Definitions.Def_NumberField_ArchimedeanIdeleModule
import P2M.Util
import P2M.Sol.S_NumberField_LevelArith_isGalois_levelField

set_option autoImplicit false
set_option maxHeartbeats 200000
set_option synthInstance.maxHeartbeats 400000
open CategoryTheory groupCohomology ExtCitation NumberField IsDedekindDomain M4aHerbrand NumberField.LevelArith
open scoped NumberField.LevelArith NumberField.PlaceDecomp
open scoped NumberField.InfPlaceDecomp

theorem NumberField.LevelArith.isGalois_levelField
    (L F : IntermediateField ℚ (AlgebraicClosure ℚ)) (hLF : L ≤ F) [FiniteDimensional ℚ ↥F] [Normal ℚ ↥F] :
    IsGalois ↥L ↥(levelField L F hLF) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_LevelArith_isGalois_levelField.solution
