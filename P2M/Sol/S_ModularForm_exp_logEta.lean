module

public import Mathlib.NumberTheory.ModularForms.DedekindEta
public import Mathlib.Analysis.SpecialFunctions.Log.Summable
public import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularForm_exp_logEta

set_option autoImplicit false

noncomputable section

open Complex ModularGroup

open UpperHalfPlane hiding I

open scoped ModularForm MatrixGroups Real Topology

namespace DedekindEtaLog

def logEta (z : ℂ) : ℂ := π * I * z / 12 + ∑' n : ℕ, log (1 - ModularForm.eta_q n z)

lemma summable_log (z : ℍ) : Summable fun n : ℕ => log (1 - ModularForm.eta_q n z) := by
  have h := Complex.summable_log_one_add_of_summable (Summable.of_norm (ModularForm.summable_eta_q z))
  simpa [sub_eq_add_neg] using h

theorem exp_logEta (z : ℍ) : exp (logEta z) = η (z : ℂ) := by
  rw [logEta, exp_add, ModularForm.eta,
    ← Complex.cexp_tsum_eq_tprod (fun n => ModularForm.one_sub_eta_q_ne_zero n z.2) (summable_log z)]
  congr 1
  rw [Function.Periodic.qParam]
  congr 1
  push_cast
  ring

end DedekindEtaLog

end

theorem solution (z : UpperHalfPlane) : Complex.exp (Real.pi * Complex.I * (z : ℂ) / 12 + ∑' n : ℕ, Complex.log (1 - ModularForm.eta_q n (z : ℂ))) = ModularForm.eta z :=
  DedekindEtaLog.exp_logEta z

end S_ModularForm_exp_logEta
end P2MW
end

-- merged from Theorems/Thm_ModularForm_exp_logEta.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularForm.exp_logEta (z : UpperHalfPlane) : Complex.exp (Real.pi * Complex.I * (z : ℂ) / 12 + ∑' n : ℕ, Complex.log (1 - ModularForm.eta_q n (z : ℂ))) = ModularForm.eta z := by p2m_exact_reverting @_root_.P2MW.S_ModularForm_exp_logEta.solution

end
