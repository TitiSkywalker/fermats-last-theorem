module
public import Mathlib
public import Definitions.Def_GaloisRep_AdZero
public import Definitions.Def_GroupCohomology_TangentSpace
public import Definitions.Def_ExtEndgame_ProductionDatum
public import Definitions.Def_GaloisRep_LocalFlatClasses
public import Definitions.Def_HopfAlgebra_CartierDual
public import Definitions.Def_GaloisRep_OrdinaryUnitClasses
public import P2M.Util
public import P2M.Sol.S_PadicInt_exists_intermediateField_finiteDimensional_forall_algHom_apply_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory groupCohomology TrivSqZeroExt ExtCitation

theorem PadicInt.exists_intermediateField_finiteDimensional_forall_algHom_apply_mem
    (p : ℕ) [Fact p.Prime] (H : Type) [CommRing H] [Algebra ℤ_[p] H] [Module.Finite ℤ_[p] H] :
    ∃ L : IntermediateField ℚ_[p] (PadicAlgCl p), FiniteDimensional ℚ_[p] L ∧
      ∀ (f : H →ₐ[ℤ_[p]] PadicAlgCl p) (h : H), f h ∈ L := by p2m_exact_reverting @_root_.P2MW.S_PadicInt_exists_intermediateField_finiteDimensional_forall_algHom_apply_mem.solution
