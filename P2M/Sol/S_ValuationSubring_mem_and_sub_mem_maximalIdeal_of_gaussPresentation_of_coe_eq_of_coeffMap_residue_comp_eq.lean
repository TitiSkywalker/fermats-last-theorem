module
public import Definitions.Def_ModularCurve_LaurentCoeff
import Mathlib.RingTheory.LaurentSeries
public import Mathlib.RingTheory.Valuation.ValuationSubring
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ValuationSubring_mem_and_sub_mem_maximalIdeal_of_gaussPresentation_of_coe_eq_of_coeffMap_residue_comp_eq

set_option autoImplicit false

open ModularCurve IsLocalRing

namespace IgResid

section algebra

variable {M : Type*} [CommRing M]

private theorem presentation_sub {F TF a b a' b' : M} (h1 : F * b = a) (h2 : TF * b' = a') :
    (TF - F) * (b * b') = a' * b - a * b' := by
  linear_combination b * h2 - b' * h1

private theorem key_identity {g v a b a' b' : M} (hgp : g * b = a) (hvy : v * b' = a') (hv : g * v = 1) :
    b * b' = a * a' := by
  calc b * b' = (g * v) * (b * b') := by rw [hv, one_mul]
    _ = (g * b) * (v * b') := by ring
    _ = a * a' := by rw [hgp, hvy]

end algebra

section coeff

variable {R S : Type*} [CommRing R] [CommRing S]

private theorem coeffMap_injective {f : R →+* S} (hf : Function.Injective f) : Function.Injective (coeffMap f) := by
  intro a b h
  ext k
  apply hf
  have := congrArg (fun z : LaurentSeries S => z.coeff k) h
  exact this

end coeff

end IgResid

open IgResid in
theorem solution
    {L : Type} [Field L] (A : ValuationSubring L)
    (F : IntermediateField L (LaurentSeries L))
    (O : ValuationSubring F)
    (hO : ∀ f : F, f ∈ O ↔
      ∃ x y : LaurentSeries A, coeffMap (IsLocalRing.residue A) y ≠ 0 ∧
        (f : LaurentSeries L) * coeffMap A.subtype y = coeffMap A.subtype x)
    (Φ : LaurentSeries L →+* LaurentSeries L) (Ψ : LaurentSeries A →+* LaurentSeries A)
    (hΦΨ : ∀ y : LaurentSeries A, Φ (coeffMap A.subtype y) = coeffMap A.subtype (Ψ y))
    (hΨ : ∀ y : LaurentSeries A, coeffMap (IsLocalRing.residue A) (Ψ y) = coeffMap (IsLocalRing.residue A) y)
    (T : F →+* F) (hT : ∀ f : F, ((T f : F) : LaurentSeries L) = Φ (f : LaurentSeries L))
    (f : F) (hf : f ∈ O) :
    ∃ hTf : T f ∈ O, (⟨T f, hTf⟩ : O) - ⟨f, hf⟩ ∈ IsLocalRing.maximalIdeal O := by
  obtain ⟨x, y, hy, hfy⟩ := (hO f).mp hf

  have hTfy : ((T f : F) : LaurentSeries L) * coeffMap A.subtype (Ψ y) = coeffMap A.subtype (Ψ x) := by
    rw [hT, ← hΦΨ, ← hΦΨ, ← map_mul, hfy]
  have hΨy : coeffMap (IsLocalRing.residue A) (Ψ y) ≠ 0 := by rwa [hΨ]
  have hTf : T f ∈ O := (hO (T f)).mpr ⟨Ψ x, Ψ y, hΨy, hTfy⟩
  refine ⟨hTf, ?_⟩

  have hnum0 : coeffMap (IsLocalRing.residue A) (Ψ x * y - x * Ψ y) = 0 := by
    rw [map_sub, map_mul, map_mul, hΨ, hΨ, sub_self]
  have hden0 : coeffMap (IsLocalRing.residue A) (y * Ψ y) ≠ 0 := by
    rw [map_mul, hΨ]
    exact mul_ne_zero hy hy
  have hgp : ((T f - f : F) : LaurentSeries L) * coeffMap A.subtype (y * Ψ y) =
      coeffMap A.subtype (Ψ x * y - x * Ψ y) := by
    rw [AddSubgroupClass.coe_sub, map_mul, map_sub, map_mul, map_mul]
    exact presentation_sub hfy hTfy
  have hgO : T f - f ∈ O := (hO (T f - f)).mpr ⟨Ψ x * y - x * Ψ y, y * Ψ y, hden0, hgp⟩

  have hgnu : ¬ IsUnit (⟨T f - f, hgO⟩ : O) := by
    intro hunit
    obtain ⟨v, hv⟩ := hunit.exists_right_inv
    obtain ⟨x', y', hy', hvy⟩ := (hO (v : F)).mp v.2
    have hvF : (T f - f) * (v : F) = 1 := congrArg Subtype.val hv
    have hv' : ((T f - f : F) : LaurentSeries L) * ((v : F) : LaurentSeries L) = 1 := by
      rw [← MulMemClass.coe_mul, hvF, OneMemClass.coe_one]
    have key := key_identity hgp hvy hv'
    rw [← map_mul, ← map_mul] at key
    have key' := coeffMap_injective Subtype.val_injective key
    have h2 := congrArg (coeffMap (IsLocalRing.residue A)) key'
    rw [map_mul _ (y * Ψ y) y', map_mul _ (Ψ x * y - x * Ψ y) x', hnum0, zero_mul] at h2
    exact mul_ne_zero hden0 hy' h2

  have hsub : (⟨T f, hTf⟩ : O) - ⟨f, hf⟩ = ⟨T f - f, hgO⟩ := Subtype.ext rfl
  rw [hsub, IsLocalRing.mem_maximalIdeal, _root_.mem_nonunits_iff]
  exact hgnu
