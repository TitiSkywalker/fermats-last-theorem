import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_Dieudonne_DatumAndHonda
import Definitions.Def_Dieudonne_HondaSelfExt
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinDo.For
import Lean.Elab.BuiltinDo.If
import Lean.Elab.BuiltinDo.Jump
import Lean.Elab.BuiltinDo.Let
import Lean.Elab.BuiltinDo.Match
import Lean.Elab.BuiltinDo.MatchExpr
import Lean.Elab.BuiltinDo.Misc
import Lean.Elab.BuiltinDo.Repeat
import Lean.Elab.BuiltinDo.TryCatch
import Lean.Elab.BuiltinEvalCommand
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.DocString
import Lean.Elab.ErrorExplanation
import Lean.Elab.Extra
import Lean.Elab.GenInjective
import Lean.Elab.GuardMsgs
import Lean.Elab.Idbg
import Lean.Elab.Inductive
import Lean.Elab.InfoTrees
import Lean.Elab.InheritDoc
import Lean.Elab.LetRec
import Lean.Elab.Macro
import Lean.Elab.MacroRules
import Lean.Elab.MatchExpr
import Lean.Elab.Mixfix
import Lean.Elab.Print
import Lean.Elab.Quotation
import Lean.Elab.RecommendedSpelling
import Lean.Elab.StructInst
import Lean.Elab.Structure
import Lean.Elab.Tactic.AsAuxLemma
import Lean.Elab.Tactic.BVDecide.BVTrace
import Lean.Elab.Tactic.BVDecide.Normalize
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Rewrite
import Lean.Elab.Tactic.Conv.Unfold
import Lean.Elab.Tactic.Decide
import Lean.Elab.Tactic.DiscrTreeKey
import Lean.Elab.Tactic.Do.Internal.VCGen.Frontend
import Lean.Elab.Tactic.Do.ProofMode.Cases
import Lean.Elab.Tactic.Do.ProofMode.Clear
import Lean.Elab.Tactic.Do.ProofMode.Constructor
import Lean.Elab.Tactic.Do.ProofMode.Delab
import Lean.Elab.Tactic.Do.ProofMode.Exfalso
import Lean.Elab.Tactic.Do.ProofMode.Have
import Lean.Elab.Tactic.Do.ProofMode.LeftRight
import Lean.Elab.Tactic.Do.ProofMode.Refine
import Lean.Elab.Tactic.Do.ProofMode.RenameI
import Lean.Elab.Tactic.Do.ProofMode.Revert
import Lean.Elab.Tactic.Do.ProofMode.Specialize
import Lean.Elab.Tactic.Do.Spec
import Lean.Elab.Tactic.Do.Syntax
import Lean.Elab.Tactic.ExposeNames
import Lean.Elab.Tactic.Generalize
import Lean.Elab.Tactic.Grind.BuiltinTactic
import Lean.Elab.Tactic.Grind.Cbv
import Lean.Elab.Tactic.Grind.DSimp
import Lean.Elab.Tactic.Grind.DSimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Have
import Lean.Elab.Tactic.Grind.Lint
import Lean.Elab.Tactic.Grind.RegisterSymDSimp
import Lean.Elab.Tactic.Grind.RegisterSymSimp
import Lean.Elab.Tactic.Grind.Rewrite
import Lean.Elab.Tactic.Grind.ShowState
import Lean.Elab.Tactic.Grind.SimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Sym
import Lean.Elab.Tactic.Grind.Trace
import Lean.Elab.Tactic.Guard
import Lean.Elab.Tactic.Impossible
import Lean.Elab.Tactic.Injection
import Lean.Elab.Tactic.Match
import Lean.Elab.Tactic.NormCast
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Delta
import Lean.Elab.Tactic.Do.Internal.VCGen.Driver
import Lean.Elab.Tactic.Do.Internal.VCGen.FrameProcAttr
import Lean.Elab.Tactic.Do.ProofMode.Assumption
import Lean.Elab.Tactic.Do.ProofMode.Frame
import Lean.Elab.Tactic.Do.ProofMode.Intro
import Lean.Elab.Tactic.Do.ProofMode.Pure
import Lean.Elab.Tactic.Do.VCGen
import Lean.Elab.Tactic.Do.VCGen.SuggestInvariant
import Lean.Elab.Tactic.Grind.Filter
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
namespace P2MW.S_Deformation_HondaSystem_finrank_selfExt_eq_finrank_endHonda_of_L_eq_top

set_option autoImplicit false
set_option maxHeartbeats 800000

universe u v

open LinearMap Submodule Function

namespace WEEC
open Deformation Deformation.HondaSystem

variable {k : Type u} [Field k] {D : Type v} [AddCommGroup D] [Module k D] [FiniteDimensional k D]

theorem finrank_selfExt_eq_of_filteredEnd_eq_top (H : HondaSystem (0 : k) D)
    (hfe : H.filteredEnd = ⊤) (e : H.extPairs ≃ₗ[k] Module.End k D) :
    Module.finrank k H.selfExt = Module.finrank k H.endHonda := by

  have hdef : Module.finrank k H.selfExt =
      Module.finrank k (↥H.extPairs ⧸ (H.innerPairs.comap H.extPairs.subtype)) := rfl
  have hq := Submodule.finrank_quotient_add_finrank (H.innerPairs.comap H.extPairs.subtype)
  have hc : Module.finrank k (H.innerPairs.comap H.extPairs.subtype) = Module.finrank k H.innerPairs :=
    LinearEquiv.finrank_eq (Submodule.comapSubtypeEquivOfLe (innerPairs_le_extPairs H))
  have hinner : H.innerPairs = LinearMap.range H.innerDerivation := by
    rw [innerPairs, hfe, Submodule.map_top]
  have hend : H.endHonda = LinearMap.ker H.innerDerivation := by
    rw [endHonda, hfe, top_inf_eq]
  have hrn : Module.finrank k H.innerPairs + Module.finrank k (LinearMap.ker H.innerDerivation) =
      Module.finrank k (Module.End k D) := by
    rw [hinner]; exact LinearMap.finrank_range_add_finrank_ker _
  have he := LinearEquiv.finrank_eq e
  rw [hend, hdef]
  have key : Module.finrank k (↥H.extPairs ⧸ (H.innerPairs.comap H.extPairs.subtype)) +
      Module.finrank k (H.innerPairs.comap H.extPairs.subtype) =
      Module.finrank k (LinearMap.ker H.innerDerivation) +
      Module.finrank k (H.innerPairs.comap H.extPairs.subtype) := by
    rw [hq, he, ← hrn, hc, add_comm]
  exact Nat.add_right_cancel key

end WEEC

open Deformation Deformation.HondaSystem in

theorem solution
    {k : Type u} [Field k] {D : Type v} [AddCommGroup D] [Module k D]
    [FiniteDimensional k D] {ℓ : k} (hℓ : ℓ = 0) (H : Deformation.HondaSystem ℓ D)
    (hL : H.L = ⊤) :
    Module.finrank k H.selfExt = Module.finrank k H.endHonda := by
  subst hℓ

  have hF : H.F = 0 := by
    apply LinearMap.range_eq_bot.mp
    rw [eq_bot_iff]
    intro x hx
    obtain ⟨y, -, hy⟩ := H.sh1_le x (by rw [hL]; trivial) hx
    rw [Submodule.mem_bot, hy, zero_smul]
  have hVinj : Function.Injective H.V := by
    intro x y hxy
    have := H.sh3 (x - y) (by rw [hL]; trivial) (by rw [map_sub, hxy, sub_self])
    exact sub_eq_zero.mp this
  have hVsurj : Function.Surjective H.V := LinearMap.injective_iff_surjective.mp hVinj
  have hfe : H.filteredEnd = ⊤ := by
    ext a
    simp only [mem_filteredEnd_iff, hL, Submodule.mem_top, imp_self, implies_true]

  have hmem : ∀ XY : Module.End k D × Module.End k D, XY ∈ H.extPairs ↔ XY.1 = 0 := by
    intro XY
    rw [mem_extPairs_iff, hF, LinearMap.comp_zero, LinearMap.zero_comp, add_zero, zero_add]
    constructor
    · rintro ⟨h1, -⟩
      ext x
      obtain ⟨y, rfl⟩ := hVsurj x
      rw [← LinearMap.comp_apply, h1, LinearMap.zero_apply, LinearMap.zero_apply]
    · intro h
      rw [h, LinearMap.comp_zero, LinearMap.zero_comp]
      exact ⟨rfl, rfl⟩
  let e : H.extPairs ≃ₗ[k] Module.End k D :=
    { toFun := fun XY => XY.1.2
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      invFun := fun Y => ⟨(0, Y), (hmem _).mpr rfl⟩
      left_inv := fun XY => by
        apply Subtype.ext
        ext1
        · exact ((hmem XY.1).mp XY.2).symm
        · rfl
      right_inv := fun Y => rfl }
  exact WEEC.finrank_selfExt_eq_of_filteredEnd_eq_top H hfe e
