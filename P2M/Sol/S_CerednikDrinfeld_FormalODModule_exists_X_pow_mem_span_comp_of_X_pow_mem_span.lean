import Mathlib.Order.Category.Semilat
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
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
namespace P2MW.S_CerednikDrinfeld_FormalODModule_exists_X_pow_mem_span_comp_of_X_pow_mem_span

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

namespace NilpCoords

variable {B : Type} [CommRing B]

theorem map_span_range_eq {φ ψ : Series B} (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0) :
    Ideal.map (MvPowerSeries.substAlgHom (MvPowerSeries.hasSubst_of_constantCoeff_zero hφ0)).toRingHom
      (Ideal.span (Set.range ψ)) = Ideal.span (Set.range (ψ.comp φ)) := by
  rw [Ideal.map_span]
  congr 1
  ext f
  constructor
  · rintro ⟨_, ⟨j, rfl⟩, rfl⟩
    refine ⟨j, ?_⟩
    show MvPowerSeries.subst φ (ψ j) = _
    rw [← MvPowerSeries.coe_substAlgHom (MvPowerSeries.hasSubst_of_constantCoeff_zero hφ0)]
    rfl
  · rintro ⟨j, rfl⟩
    refine ⟨ψ j, ⟨j, rfl⟩, ?_⟩
    show _ = MvPowerSeries.subst φ (ψ j)
    rw [← MvPowerSeries.coe_substAlgHom (MvPowerSeries.hasSubst_of_constantCoeff_zero hφ0)]
    rfl

theorem pow_mem_span_comp {φ ψ : Series B} (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0)
    {N : ℕ} {i : Fin 2}
    (h : (MvPowerSeries.X i : MvPowerSeries (Fin 2) B) ^ N ∈ Ideal.span (Set.range ψ)) :
    φ i ^ N ∈ Ideal.span (Set.range (ψ.comp φ)) := by
  have ha := MvPowerSeries.hasSubst_of_constantCoeff_zero hφ0
  have hmap := Ideal.mem_map_of_mem (MvPowerSeries.substAlgHom ha).toRingHom h
  rw [map_span_range_eq hφ0, map_pow] at hmap
  have hX : (MvPowerSeries.substAlgHom ha).toRingHom (MvPowerSeries.X i : MvPowerSeries (Fin 2) B) = φ i := by
    show MvPowerSeries.substAlgHom ha (MvPowerSeries.X i : MvPowerSeries (Fin 2) B) = φ i
    rw [MvPowerSeries.substAlgHom_X]
  rwa [hX] at hmap

theorem span_pow_le {φ : Series B} {M : ℕ} {J : Ideal (MvPowerSeries (Fin 2) B)}
    (h : ∀ i, φ i ^ M ∈ J) : Ideal.span (Set.range φ) ^ (M + M) ≤ J := by
  have hI : Ideal.span (Set.range φ) ≤ Ideal.span {φ 0} ⊔ Ideal.span {φ 1} := by
    rw [Ideal.span_le]
    rintro _ ⟨i, rfl⟩
    fin_cases i
    · exact Ideal.mem_sup_left (Ideal.mem_span_singleton_self _)
    · exact Ideal.mem_sup_right (Ideal.mem_span_singleton_self _)
  refine (Ideal.pow_right_mono hI _).trans ?_
  refine Ideal.sup_pow_add_le_pow_sup_pow.trans ?_
  rw [Ideal.span_singleton_pow, Ideal.span_singleton_pow]
  refine sup_le ?_ ?_
  · rw [Ideal.span_le, Set.singleton_subset_iff]; exact h 0
  · rw [Ideal.span_le, Set.singleton_subset_iff]; exact h 1

end NilpCoords

theorem solution
    {B : Type} [CommRing B] {φ ψ : Series B}
    (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0)
    (hφ : ∃ N : ℕ, ∀ i : Fin 2, (MvPowerSeries.X i : MvPowerSeries (Fin 2) B) ^ N ∈ Ideal.span (Set.range φ))
    (hψ : ∃ N : ℕ, ∀ i : Fin 2, (MvPowerSeries.X i : MvPowerSeries (Fin 2) B) ^ N ∈ Ideal.span (Set.range ψ)) :
    ∃ N : ℕ, ∀ i : Fin 2,
      (MvPowerSeries.X i : MvPowerSeries (Fin 2) B) ^ N ∈ Ideal.span (Set.range (ψ.comp φ)) := by
  obtain ⟨N, hN⟩ := hφ
  obtain ⟨M, hM⟩ := hψ
  have h1 : ∀ i : Fin 2, φ i ^ M ∈ Ideal.span (Set.range (ψ.comp φ)) :=
    fun i => NilpCoords.pow_mem_span_comp hφ0 (hM i)
  refine ⟨N * (M + M), fun i => ?_⟩
  rw [pow_mul]
  exact NilpCoords.span_pow_le h1 (Ideal.pow_mem_pow (hN i) _)
