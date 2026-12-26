module
public import Mathlib
public import Definitions.Def_FormalHecke_Eigensystem
public import Definitions.Def_ModularForm_EisensteinChiNegThree
public import Definitions.Def_CuspForm_IntegralLattice
public import Definitions.Def_PowerSeries_FormalHeckeOperators
public import P2M.Util
public import P2M.Sol.S_FLT_OccurrenceStatement_three_dvd_coeff_heckeT_two_sub_smul_of_not_dvd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open EisensteinWeightOne
theorem FLT.OccurrenceStatement.three_dvd_coeff_heckeT_two_sub_smul_of_not_dvd
    {R : Type*} [CommRing R] {N : ℕ} {a : ℕ → R}
    (heig : FormalHecke.IsEigensystem
      (fun ℓ => if ℓ ∣ N then 0 else ((chiNegThree ℓ : ℤ) : R)) a)
    {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓN : ¬ ℓ ∣ N) (n : ℕ) :
    (3 : R) ∣ PowerSeries.coeff n
      (PowerSeries.heckeT ℓ 2 (bridgeProduct a) - a ℓ • bridgeProduct a) := by p2m_exact_reverting @_root_.P2MW.S_FLT_OccurrenceStatement_three_dvd_coeff_heckeT_two_sub_smul_of_not_dvd.solution
