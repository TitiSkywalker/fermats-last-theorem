module
public import Mathlib.NumberTheory.Height.NumberField
public import P2M.Util
public import P2M.Sol.S_Height_logHeight_algebraMap
public import Mathlib.RingTheory.Ideal.Norm.RelNorm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Height.logHeight_algebraMap {K L : Type*} [Field K] [NumberField K]
    [Field L] [NumberField L] [Algebra K L] {ι : Type*} [Finite ι] (x : ι → K) :
    logHeight (fun i => algebraMap K L (x i))
      = (Module.finrank K L : ℝ) * logHeight x := by p2m_exact_reverting @_root_.P2MW.S_Height_logHeight_algebraMap.solution
