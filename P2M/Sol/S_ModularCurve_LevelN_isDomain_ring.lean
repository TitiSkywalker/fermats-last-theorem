module
public import Mathlib
public import Definitions.Def_ModularCurve_LevelNFunctionField
public import Theorems.Thm_WLight_levelN_structure_package
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_LevelN_isDomain_ring

set_option autoImplicit false

open scoped MatrixGroups

theorem solution (M : ℕ) [NeZero M] : IsDomain (ModularCurve.LevelN.ring M) := by

  have hpkg := WLight.levelN_structure_package M PeriodPair.ofTau
    (fun τ => ⟨PeriodPair.ofTau_ω₁ τ, PeriodPair.ofTau_ω₂ τ⟩)
    (ModularCurve.LevelN.wp M) (fun v τ => rfl)
    (ModularCurve.LevelN.fricke M) (fun v τ => rfl)
    ModularCurve.LevelN.jAnalytic (fun τ => rfl)
  obtain ⟨-, -, -, -, -, hdom⟩ := hpkg

  haveI : NoZeroDivisors (ModularCurve.LevelN.ring M) := ⟨fun {a b} h => by
    have h' := hdom (a : UpperHalfPlane → ℂ) (b : UpperHalfPlane → ℂ) a.2 b.2
      (congrArg Subtype.val h)
    rcases h' with ha | hb
    · left; exact Subtype.ext ha
    · right; exact Subtype.ext hb⟩
  haveI : Nontrivial (ModularCurve.LevelN.ring M) := inferInstance
  exact NoZeroDivisors.to_isDomain _
