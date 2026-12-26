module
public import Mathlib
public import Definitions.Def_Gamma0HeckeOperatorHom
public import Definitions.Def_ModularCurve_PeriodMap
public import Definitions.Def_Gamma0CoeffCohomology
public import Definitions.Def_ProjectiveLineMatrixAction
public import Definitions.Def_IharaIota
public import P2M.Util
public import P2M.Sol.S_HeckeEis_exists_mem_coeffParabolicCocycles_forall_apply_infty_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups

theorem HeckeEis.exists_mem_coeffParabolicCocycles_forall_apply_infty_eq (N p : ℕ) [NeZero p]
    (hpN : Nat.Coprime p N) (K : Type*) [CommRing K]
    (φ : Additive (CongruenceSubgroup.Gamma0 (N * p)) →+ K)
    (hφ : φ ∈ ModularCurve.Period.parabolicHoms K (CongruenceSubgroup.Gamma0 (N * p)) K) :
    ∃ z : CongruenceSubgroup.Gamma0 N → ModularCurve.ProjectiveLine (ZMod p) → K,
      z ∈ HeckeEis.coeffParabolicCocycles ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype) ∧
      ∀ γ : CongruenceSubgroup.Gamma0 (N * p),
        z (Ihara.ι₀ N p γ) (⟦⟨((0 : ZMod p), (1 : ZMod p)), ModularCurve.isUnimodularRow_one_right (0 : ZMod p)⟩⟧ : ModularCurve.ProjectiveLine (ZMod p)) = φ (Additive.ofMul γ) := by p2m_exact_reverting @_root_.P2MW.S_HeckeEis_exists_mem_coeffParabolicCocycles_forall_apply_infty_eq.solution
