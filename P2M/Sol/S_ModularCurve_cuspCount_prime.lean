module
public import Definitions.Def_ModularCurve_GenusNumerics
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_cuspCount_prime

open ModularCurve

theorem solution {p : ℕ} (hp : p.Prime) : cuspCount p = 2 := by
  rw [cuspCount, hp.divisors, Finset.sum_pair hp.one_lt.ne]
  rw [Nat.div_one, Nat.div_self hp.pos]
  simp
