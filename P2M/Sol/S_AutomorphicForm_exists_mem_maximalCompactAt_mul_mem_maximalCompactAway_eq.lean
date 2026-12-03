import Definitions.Def_AutomorphicForm_AdelicMaximalCompact
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.RepresentationTheory.Continuous.TopRep
import Definitions.Def_AdelicDock_LocalEmbedding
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
namespace P2MW.S_AutomorphicForm_exists_mem_maximalCompactAt_mul_mem_maximalCompactAway_eq

set_option autoImplicit false

open NumberField NumberField.AdelicLevel IsDedekindDomain AutomorphicForm
open AutomorphicForm.WindowedSiegel

namespace SplitKit

open AdelicDock

variable {F : Type} [Field F] [NumberField F]

theorem finEntry_eq {g h : AdelicGL2 (𝓞 F) F}
    (h₂ : ∀ w : HeightOneSpectrum (𝓞 F),
      finComponent (𝓞 F) F w (glFin (𝓞 F) F g) = finComponent (𝓞 F) F w (glFin (𝓞 F) F h))
    (i j : Fin 2) :
    ((g : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) i j).2
      = ((h : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) i j).2 := by
  apply Subtype.ext
  funext w
  have := congrArg (fun m : GL (Fin 2) (w.adicCompletion F) =>
    (m : Matrix (Fin 2) (Fin 2) (w.adicCompletion F)) i j) (h₂ w)
  simp [finComponent_apply, glFin_apply] at this
  exact this

theorem adelicGL2_ext {g h : AdelicGL2 (𝓞 F) F}
    (h₁ : glArch (𝓞 F) F g = glArch (𝓞 F) F h)
    (h₂ : ∀ w : HeightOneSpectrum (𝓞 F),
      finComponent (𝓞 F) F w (glFin (𝓞 F) F g) = finComponent (𝓞 F) F w (glFin (𝓞 F) F h)) :
    g = h := by
  apply Matrix.GeneralLinearGroup.ext
  intro i j
  apply Prod.ext
  · have := congrArg (fun m : GL (Fin 2) (InfiniteAdeleRing F) =>
      (m : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F)) i j) h₁
    simpa [glArch_apply] using this
  · exact finEntry_eq h₂ i j

noncomputable def atPlace (v : HeightOneSpectrum (𝓞 F)) (g : GL (Fin 2) (v.adicCompletion F)) :
    AdelicGL2 (𝓞 F) F :=
  finEmbed (𝓞 F) F (localEmbed (𝓞 F) F v g)

theorem glArch_atPlace (v : HeightOneSpectrum (𝓞 F)) (g : GL (Fin 2) (v.adicCompletion F)) :
    glArch (𝓞 F) F (atPlace v g) = 1 := glArch_finEmbed _ _ _

theorem finComponent_atPlace_self (v : HeightOneSpectrum (𝓞 F)) (g : GL (Fin 2) (v.adicCompletion F)) :
    finComponent (𝓞 F) F v (glFin (𝓞 F) F (atPlace v g)) = g := by
  rw [atPlace, glFin_finEmbed, finComponent_localEmbed_self]

theorem finComponent_atPlace_of_ne (v : HeightOneSpectrum (𝓞 F)) (g : GL (Fin 2) (v.adicCompletion F))
    {w : HeightOneSpectrum (𝓞 F)} (hw : w ≠ v) :
    finComponent (𝓞 F) F w (glFin (𝓞 F) F (atPlace v g)) = 1 := by
  rw [atPlace, glFin_finEmbed, finComponent_localEmbed_of_ne _ _ _ _ hw]

theorem localEmbed_entries_integral (v : HeightOneSpectrum (𝓞 F)) (g : GL (Fin 2) (v.adicCompletion F))
    (hg : ∀ i j, (g : Matrix (Fin 2) (Fin 2) (v.adicCompletion F)) i j ∈ v.adicCompletionIntegers F)
    (i j : Fin 2) :
    ((localEmbed (𝓞 F) F v g : GL (Fin 2) (FiniteAdeleRing (𝓞 F) F)) :
      Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 F) F)) i j ∈ integralFiniteAdeles (𝓞 F) F := by
  intro w
  rw [coe_localEmbed]
  by_cases hw : w = v
  · subst hw
    rw [localMat_apply_self]
    exact hg i j
  · rw [localMat_apply_of_ne _ _ _ _ i j hw, Matrix.one_apply]
    split_ifs
    · exact one_mem _
    · exact zero_mem _

theorem atPlace_mem (v : HeightOneSpectrum (𝓞 F)) {k : AdelicGL2 (𝓞 F) F} (hk : k ∈ adelicMaximalCompact F) :
    atPlace v (finComponent (𝓞 F) F v (glFin (𝓞 F) F k)) ∈ adelicMaximalCompact F := by
  set g := finComponent (𝓞 F) F v (glFin (𝓞 F) F k) with hgdef
  have hkf := mem_finiteIntegralGL2_iff.mp hk.1
  have hint : ∀ i j, (g : Matrix (Fin 2) (Fin 2) (v.adicCompletion F)) i j ∈ v.adicCompletionIntegers F := by
    intro i j
    rw [hgdef, finComponent_apply]
    exact hkf.1 i j v
  have hint' : ∀ i j, ((g⁻¹ : GL (Fin 2) (v.adicCompletion F)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion F)) i j
      ∈ v.adicCompletionIntegers F := by
    intro i j
    rw [hgdef, ← map_inv, ← map_inv, finComponent_apply]
    exact (mem_finiteIntegralGL2_iff.mp ((adelicMaximalCompact F).inv_mem hk).1).1 i j v
  refine ⟨?_, fun w => ?_⟩
  · rw [atPlace, glFin_finEmbed, mem_finiteIntegralGL2_iff]
    refine ⟨localEmbed_entries_integral v g hint, ?_⟩
    intro i j
    rw [← map_inv]
    exact localEmbed_entries_integral v g⁻¹ hint' i j
  · rw [glArch_atPlace, map_one]
    exact isRowIsometry_one

theorem mul_atPlace_comm (v : HeightOneSpectrum (𝓞 F)) (k : AdelicGL2 (𝓞 F) F) :
    k * atPlace v (finComponent (𝓞 F) F v (glFin (𝓞 F) F k))
      = atPlace v (finComponent (𝓞 F) F v (glFin (𝓞 F) F k)) * k := by
  apply adelicGL2_ext
  · rw [map_mul, map_mul, glArch_atPlace, mul_one, one_mul]
  · intro w
    rw [map_mul, map_mul, map_mul, map_mul]
    by_cases hw : w = v
    · subst hw
      rw [finComponent_atPlace_self]
    · rw [finComponent_atPlace_of_ne _ _ hw, mul_one, one_mul]

end SplitKit

open SplitKit AdelicDock

open scoped Classical in
theorem solution
    (F : Type) [Field F] [NumberField F] (S : Finset (HeightOneSpectrum (𝓞 F)))
    (k : AdelicGL2 (𝓞 F) F) (_hk : k ∈ adelicMaximalCompact F) :
    ∃ k₁ k₂ : AdelicGL2 (𝓞 F) F, k₁ ∈ maximalCompactAt F S ∧ k₂ ∈ maximalCompactAway F S ∧ k = k₁ * k₂ := by
  have hk := _hk
  induction S using Finset.induction_on with
  | empty =>

    set kf : AdelicGL2 (𝓞 F) F := finEmbed (𝓞 F) F (glFin (𝓞 F) F k) with hkf
    have hkfK : kf ∈ adelicMaximalCompact F := by
      refine ⟨?_, fun w => ?_⟩
      · rw [hkf, glFin_finEmbed]; exact hk.1
      · rw [hkf, glArch_finEmbed, map_one]; exact isRowIsometry_one
    refine ⟨k * kf⁻¹, kf, ?_, ?_, by rw [inv_mul_cancel_right]⟩
    · rw [mem_maximalCompactAt_iff]
      refine ⟨(adelicMaximalCompact F).mul_mem hk ((adelicMaximalCompact F).inv_mem hkfK), fun w _ => ?_⟩
      rw [map_mul, map_inv, hkf, glFin_finEmbed, mul_inv_cancel, map_one]
    · rw [mem_maximalCompactAway_iff]
      refine ⟨hkfK, by rw [hkf, glArch_finEmbed], fun w hw => ?_⟩
      simp at hw
  | insert v S hv IH =>
    obtain ⟨k₁, k₂, hk₁, hk₂, rfl⟩ := IH
    rw [mem_maximalCompactAt_iff] at hk₁
    rw [mem_maximalCompactAway_iff] at hk₂
    obtain ⟨hk₁K, hk₁S⟩ := hk₁
    obtain ⟨hk₂K, hk₂arch, hk₂S⟩ := hk₂
    set g := finComponent (𝓞 F) F v (glFin (𝓞 F) F k₂) with hgdef
    set kv : AdelicGL2 (𝓞 F) F := atPlace v g with hkvdef
    have hkvK : kv ∈ adelicMaximalCompact F := atPlace_mem v hk₂K
    have hcomm : k₂ * kv = kv * k₂ := mul_atPlace_comm v k₂
    refine ⟨k₁ * kv, kv⁻¹ * k₂, ?_, ?_, ?_⟩
    · rw [mem_maximalCompactAt_iff]
      refine ⟨(adelicMaximalCompact F).mul_mem hk₁K hkvK, fun w hw => ?_⟩
      rw [Finset.mem_insert, not_or] at hw
      rw [map_mul, map_mul, hk₁S w hw.2, hkvdef, finComponent_atPlace_of_ne _ _ hw.1, mul_one]
    · rw [mem_maximalCompactAway_iff]
      refine ⟨(adelicMaximalCompact F).mul_mem ((adelicMaximalCompact F).inv_mem hkvK) hk₂K, ?_, fun w hw => ?_⟩
      · rw [map_mul, map_inv, hkvdef, glArch_atPlace, inv_one, one_mul, hk₂arch]
      · rw [map_mul, map_mul, map_inv, map_inv]
        rcases Finset.mem_insert.mp hw with rfl | hwS
        · rw [hkvdef, finComponent_atPlace_self, hgdef, inv_mul_cancel]
        · have hwv : w ≠ v := fun h => hv (h ▸ hwS)
          rw [hk₂S w hwS, hkvdef, finComponent_atPlace_of_ne _ _ hwv, inv_one, mul_one]
    ·
      rw [mul_assoc, ← mul_assoc kv, mul_inv_cancel, one_mul]
