import Mathlib.Algebra.DualNumber
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Order.Category.PartOrdEmb
import Mathlib
import Definitions.Def_AlgebraicGeometry_SquareZeroDeformation
import Definitions.Def_AlgebraicGeometry_SquareZeroRelTangent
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
namespace P2MW.S_AlgebraicGeometry_RelTangentPoints_existsUnique_comp_openInclusion_eq

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace FactorAux

theorem subsingleton_spec (k : Type u) [Field k] (V : Type u) [AddCommGroup V] [Module k V] [Module kᵐᵒᵖ V]
    [IsCentralScalar k V] : Subsingleton (PrimeSpectrum (TrivSqZeroExt k V)) := by
  have key : ∀ P : PrimeSpectrum (TrivSqZeroExt k V), P.asIdeal = IsLocalRing.maximalIdeal _ := by
    intro P
    refine le_antisymm (IsLocalRing.le_maximalIdeal P.isPrime.ne_top) fun m hm => ?_
    have hfst : m.fst = 0 := by
      by_contra h
      exact hm (TrivSqZeroExt.isUnit_iff_isUnit_fst.mpr (Ne.isUnit h))
    have hsq : m * m = 0 := by
      have : m = TrivSqZeroExt.inr m.snd := by ext <;> simp [hfst]
      rw [this, TrivSqZeroExt.inr_mul_inr]
    have : m * m ∈ P.asIdeal := by rw [hsq]; exact P.asIdeal.zero_mem
    exact (P.isPrime.mem_or_mem this).elim id id
  exact ⟨fun P Q => PrimeSpectrum.ext ((key P).trans (key Q).symm)⟩

end FactorAux

theorem solution
    {k : Type u} [Field k] {X : Scheme.{u}} (x : X ⟶ Spec (CommRingCat.of k))
    (pt : Spec (CommRingCat.of k) ⟶ X)
    (V : Type u) [AddCommGroup V] [Module k V] [Module kᵐᵒᵖ V] [IsCentralScalar k V]
    {Z₀ Z : Scheme.{u}} (f₀ : Z₀ ⟶ Spec (CommRingCat.of k))
    (q₁ : Z ⟶ Z₀) (q₂ : Z ⟶ SquareZero.spec k V) (hZ : IsPullback q₁ q₂ f₀ (SquareZero.toBase k V))
    (w : RelTangentPoints x pt V f₀ q₁ q₂ hZ)
    (U : X.Opens) (p₁ : Spec (CommRingCat.of k) ⟶ (U : Scheme.{u})) (hp₁ : p₁ ≫ U.ι = pt) :
    ∃! w₁ : Z ⟶ (U : Scheme.{u}), w₁ ≫ U.ι = w.1 := by

  set s := SquareZero.zeroSection V f₀ q₁ q₂ hZ with hs
  have hsq : IsPullback s f₀ q₂ (SquareZero.basePoint k V) := by
    refine IsPullback.of_right ?_ (SquareZero.zeroSection_snd V f₀ q₁ q₂ hZ) hZ
    rw [hs, SquareZero.zeroSection_fst, SquareZero.basePoint_toBase]
    exact IsPullback.of_horiz_isIso ⟨by simp⟩
  have hbp : Surjective (SquareZero.basePoint k V) := by
    exact ⟨fun d => ⟨(⟨⊥, Ideal.isPrime_bot⟩ : PrimeSpectrum k),
      @Subsingleton.elim _ (FactorAux.subsingleton_spec k V) _ _⟩⟩
  have hsurj : Surjective s := MorphismProperty.of_isPullback (P := @Surjective) hsq.flip hbp
  have hrange : Set.range w.1.base ⊆ Set.range U.ι.base := by
    rintro _ ⟨z, rfl⟩
    obtain ⟨z₀, rfl⟩ := hsurj.surj z
    refine ⟨p₁.base (f₀.base z₀), ?_⟩
    have h1 : w.1.base (s.base z₀) = pt.base (f₀.base z₀) := by
      have := congrArg (fun h : Z₀ ⟶ X => h.base z₀) w.zeroSection_comp
      exact this
    have h2 : U.ι.base (p₁.base (f₀.base z₀)) = pt.base (f₀.base z₀) := by
      have := congrArg (fun h : Spec (CommRingCat.of k) ⟶ X => h.base (f₀.base z₀)) hp₁
      exact this
    exact h2.trans h1.symm
  refine ⟨IsOpenImmersion.lift U.ι w.1 hrange, IsOpenImmersion.lift_fac _ _ _, fun w₁ hw₁ => ?_⟩
  exact (cancel_mono U.ι).mp (hw₁.trans (IsOpenImmersion.lift_fac _ _ _).symm)
