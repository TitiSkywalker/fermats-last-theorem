module
public import Mathlib.MeasureTheory.Group.Measure
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open MeasureTheory Set
open scoped ENNReal

namespace MeasureTheory.ScalingDichotomy

section Slices

variable {G : Type*}

end Slices

section Dichotomy

variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul G]

end Dichotomy

end MeasureTheory.ScalingDichotomy
