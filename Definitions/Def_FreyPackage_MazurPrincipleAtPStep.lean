import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib
import Definitions.Def_FLTPrelim_GaloisRep
import Definitions.Def_RibetLevelLowering_CharacterGroupApparatusV2
import Definitions.Def_FreyPackage_LevelRaising
import Definitions.Def_RibetLevelLowering_ExchangeData

set_option autoImplicit false

open WeierstrassCurve WeierstrassCurve.Affine.Point

namespace FreyPackage

abbrev MazurPrincipleAtPStep (P : FreyPackage) : Prop :=
  ∀ M : ℕ,
    GaloisRepIsIrreducible (K := AlgebraicClosure ℚ) ℚ P.freyCurve P.p →
    0 < M → ¬ P.p ∣ M → P.ModularRepOfLevelAt (M * P.p) →
    P.ModularRepOfLevelAt M

end FreyPackage
