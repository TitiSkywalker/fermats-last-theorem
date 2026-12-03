import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Polynomial.Basic
import Mathlib
import Definitions.Def_GaloisRep_AdZero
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
namespace P2MW.S_ResidualGaloisRep_finrank_invariants_res_adRep_eq_finrank_invariants_res_adZero_add_one

set_option autoImplicit false

namespace E87TS

open ResidualGaloisRep

variable {k : Type} [Field k]

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

theorem trace_one_eq_two (ρbar : ResidualGaloisRep k) :
    LinearMap.trace k ρbar.V (1 : Module.End k ρbar.V) = 2 := by
  rw [LinearMap.trace_one, ρbar.finrank_eq]; norm_num

noncomputable def proj (ρbar : ResidualGaloisRep k) : Module.End k ρbar.V →ₗ[k] Module.End k ρbar.V :=
  LinearMap.id - (LinearMap.trace k ρbar.V).smulRight ((2 : k)⁻¹ • (1 : Module.End k ρbar.V))

theorem proj_apply (ρbar : ResidualGaloisRep k) (f : Module.End k ρbar.V) :
    proj ρbar f = f - (LinearMap.trace k ρbar.V f * (2 : k)⁻¹) • (1 : Module.End k ρbar.V) := by
  simp [proj, LinearMap.smulRight_apply, smul_smul]

theorem trace_proj (ρbar : ResidualGaloisRep k) (h2 : (2 : k) ≠ 0) (f : Module.End k ρbar.V) :
    LinearMap.trace k ρbar.V (proj ρbar f) = 0 := by
  rw [proj_apply, map_sub, map_smul, trace_one_eq_two, smul_eq_mul, mul_assoc, inv_mul_cancel₀ h2, mul_one, sub_self]

theorem adRep_one (ρbar : ResidualGaloisRep k) (σ : Γℚ) : ρbar.adRep σ 1 = 1 := by
  rw [adRep_apply, mul_one, ← map_mul, mul_inv_cancel, map_one]

theorem adRep_proj (ρbar : ResidualGaloisRep k) (σ : Γℚ) (f : Module.End k ρbar.V) :
    ρbar.adRep σ (proj ρbar f) = proj ρbar (ρbar.adRep σ f) := by
  rw [proj_apply, proj_apply, map_sub, map_smul, adRep_one, trace_adRep_apply]

variable {G : Type} [Group G]

noncomputable def splitMap (ρbar : ResidualGaloisRep k) (h2 : (2 : k) ≠ 0) (φ : G →* Γℚ) :
    (Rep.res φ (Rep.of ρbar.adRep)).ρ.invariants →ₗ[k] ((Rep.res φ ρbar.adZero).ρ.invariants × k) :=
  LinearMap.prod
    (LinearMap.codRestrict _
      ((LinearMap.codRestrict (LinearMap.ker (LinearMap.trace k ρbar.V)) (proj ρbar)
          (fun f => (LinearMap.mem_ker).mpr (trace_proj ρbar h2 f))).comp (Submodule.subtype _))
      (by
        intro f
        rw [Representation.mem_invariants]
        intro g
        apply Subtype.ext
        have hf := (Representation.mem_invariants _ _).mp f.2 g
        change ρbar.adRep (φ g) (f : Module.End k ρbar.V) = f at hf
        change ρbar.adRep (φ g) (proj ρbar (f : Module.End k ρbar.V)) = proj ρbar (f : Module.End k ρbar.V)
        rw [adRep_proj, hf]))
    (((2 : k)⁻¹ • LinearMap.trace k ρbar.V).comp (Submodule.subtype _))

theorem splitMap_bijective (ρbar : ResidualGaloisRep k) (h2 : (2 : k) ≠ 0) (φ : G →* Γℚ) :
    Function.Bijective (splitMap ρbar h2 φ) := by
  constructor
  · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro f hf
    have h1 : proj ρbar (f : Module.End k ρbar.V) = 0 :=
      congrArg (fun x => (((x.1 : (Rep.res φ ρbar.adZero).ρ.invariants) :
        LinearMap.ker (LinearMap.trace k ρbar.V)) : Module.End k ρbar.V)) hf
    have h2' : (2 : k)⁻¹ * LinearMap.trace k ρbar.V (f : Module.End k ρbar.V) = 0 :=
      congrArg Prod.snd hf
    have htr : LinearMap.trace k ρbar.V (f : Module.End k ρbar.V) = 0 := by
      rcases mul_eq_zero.mp h2' with h | h
      · exact absurd h (inv_ne_zero h2)
      · exact h
    rw [proj_apply, htr, zero_mul, zero_smul, sub_zero] at h1
    exact Subtype.ext h1
  · rintro ⟨⟨⟨gE, hgtr⟩, hginv⟩, a⟩
    have htr : LinearMap.trace k ρbar.V gE = 0 := hgtr
    have hginv' : ∀ x, ρbar.adRep (φ x) gE = gE := fun x =>
      congrArg Subtype.val ((Representation.mem_invariants _ _).mp hginv x)
    refine ⟨⟨gE + a • 1, ?_⟩, ?_⟩
    · rw [Representation.mem_invariants]
      intro x
      change ρbar.adRep (φ x) (gE + a • 1) = gE + a • 1
      rw [map_add, map_smul, hginv' x, adRep_one]
    · apply Prod.ext
      · apply Subtype.ext; apply Subtype.ext
        change proj ρbar (gE + a • 1) = gE
        rw [proj_apply, map_add, map_smul, htr, trace_one_eq_two, zero_add, smul_eq_mul,
          mul_assoc, mul_inv_cancel₀ h2, mul_one, add_sub_cancel_right]
      · change (2 : k)⁻¹ * LinearMap.trace k ρbar.V (gE + a • 1) = a
        rw [map_add, map_smul, htr, trace_one_eq_two, zero_add, smul_eq_mul]
        field_simp

theorem main (ρbar : ResidualGaloisRep k) (h2 : (2 : k) ≠ 0) (φ : G →* Γℚ) :
    Module.finrank k (Rep.res φ (Rep.of ρbar.adRep)).ρ.invariants
      = Module.finrank k (Rep.res φ ρbar.adZero).ρ.invariants + 1 := by
  rw [LinearEquiv.finrank_eq (LinearEquiv.ofBijective _ (splitMap_bijective ρbar h2 φ)),
    Module.finrank_prod, Module.finrank_self]

end E87TS

theorem solution
    {k : Type} [Field k] (ρbar : ResidualGaloisRep k) (h2 : (2 : k) ≠ 0)
    {G : Type} [Group G] (φ : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) :
    Module.finrank k (Rep.res φ (Rep.of ρbar.adRep)).ρ.invariants =
      Module.finrank k (Rep.res φ ρbar.adZero).ρ.invariants + 1 :=
  E87TS.main ρbar h2 φ
