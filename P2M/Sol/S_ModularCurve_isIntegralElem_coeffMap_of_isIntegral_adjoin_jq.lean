import Definitions.Def_ModularCurve_JqCoeff
import Definitions.Def_ModularCurve_LaurentCoeff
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
namespace P2MW.S_ModularCurve_isIntegralElem_coeffMap_of_isIntegral_adjoin_jq

open ModularCurve

private lemma coeffMap_intCast_injective_s18 :
    Function.Injective (ModularCurve.coeffMap (Int.castRingHom ℚ) : LaurentSeries ℤ →+* LaurentSeries ℚ) := by
  intro x y h
  ext k
  have := congrArg (fun z : LaurentSeries ℚ => z.coeff k) h
  simp only [ModularCurve.coeffMap_coeff, eq_intCast] at this
  exact_mod_cast this

private lemma jq_eq_coeffMap_s18 :
    ModularCurve.jq = ModularCurve.coeffMap (Int.castRingHom ℚ) (ModularCurve.jqModC ℤ) := by
  rw [← ModularCurve.jqModC_rat, ModularCurve.jqModC_eq_map_intCast]
  rfl

theorem solution (y : LaurentSeries ℚ)
    (hy : IsIntegral (Algebra.adjoin ℤ ({ModularCurve.jq} : Set (LaurentSeries ℚ))) y) :
    (ModularCurve.coeffMap (Int.castRingHom ℚ)).IsIntegralElem y := by
  set φ : LaurentSeries ℤ →+* LaurentSeries ℚ := ModularCurve.coeffMap (Int.castRingHom ℚ) with hφ
  set A : Subalgebra ℤ (LaurentSeries ℚ) := Algebra.adjoin ℤ ({ModularCurve.jq} : Set (LaurentSeries ℚ)) with hA

  let B : Subalgebra ℤ (LaurentSeries ℚ) :=
    { φ.range with
      algebraMap_mem' := fun r => by
        refine ⟨(r : LaurentSeries ℤ), ?_⟩
        rw [eq_intCast (algebraMap ℤ (LaurentSeries ℚ)) r, map_intCast] }
  have hAB : A ≤ B := by
    refine Algebra.adjoin_le ?_
    rintro _ rfl
    exact ⟨ModularCurve.jqModC ℤ, jq_eq_coeffMap_s18.symm⟩
  have hle : A.toSubring ≤ φ.range := fun x hx => hAB hx

  have hbij : Function.Bijective φ.rangeRestrict :=
    ⟨fun a b h => coeffMap_intCast_injective_s18 (by simpa using congrArg Subtype.val h),
      φ.rangeRestrict_surjective⟩
  let e : LaurentSeries ℤ ≃+* φ.range := RingEquiv.ofBijective φ.rangeRestrict hbij
  let h : A →+* LaurentSeries ℤ := e.symm.toRingHom.comp (Subring.inclusion hle)
  have h3 : ∀ z : φ.range, φ (e.symm z) = (z : LaurentSeries ℚ) := fun z =>
    calc φ (e.symm z) = ((e (e.symm z) : φ.range) : LaurentSeries ℚ) := rfl
      _ = (z : LaurentSeries ℚ) := by rw [e.apply_symm_apply]
  have hcomp : φ.comp h = (algebraMap A (LaurentSeries ℚ) : A →+* LaurentSeries ℚ) :=
    RingHom.ext fun a => by
      simp only [h, RingHom.comp_apply, RingEquiv.toRingHom_eq_coe, RingHom.coe_coe]
      exact h3 _
  obtain ⟨p, hpm, hp⟩ := hy
  refine ⟨p.map h, hpm.map h, ?_⟩
  rw [Polynomial.eval₂_map, hcomp]
  exact hp
