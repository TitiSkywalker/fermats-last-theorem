import Definitions.Def_AlgebraicGeometry_PolarisedAbelianScheme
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
namespace P2MW.S_AlgebraicGeometry_PolarisedAbelianScheme_IsPullback_of_isPullback_comp

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian
open scoped TensorProduct

theorem solution
    {g d n : ℕ} {S S' S'' : Type} [CommRing S] [CommRing S'] [CommRing S''] (φ : S →+* S') (ψ : S' →+* S'')
    (u : PolarisedAbelianScheme g d n S) (v : PolarisedAbelianScheme g d n S') (w : PolarisedAbelianScheme g d n S'')
    (h : PolarisedAbelianScheme.IsPullback (ψ.comp φ) u w) (h₁ : PolarisedAbelianScheme.IsPullback φ u v) :
    PolarisedAbelianScheme.IsPullback ψ v w := by
  obtain ⟨gW, hgW, hmulW, hPW, ⟨iW⟩⟩ := h
  obtain ⟨gV, hgV, hmulV, hPV, ⟨iV⟩⟩ := h₁
  have e : Spec.map (CommRingCat.ofHom (ψ.comp φ)) =
      Spec.map (CommRingCat.ofHom ψ) ≫ Spec.map (CommRingCat.ofHom φ) := by
    rw [CommRingCat.ofHom_comp, Spec.map_comp]

  let gWV : w.A ⟶ v.A := hgV.lift gW (w.f ≫ Spec.map (CommRingCat.ofHom ψ)) (by rw [hgW.w, e, Category.assoc])
  have h1 : gWV ≫ gV = gW := hgV.lift_fst _ _ _
  have h2 : gWV ≫ v.f = w.f ≫ Spec.map (CommRingCat.ofHom ψ) := hgV.lift_snd _ _ _
  have hg : CategoryTheory.IsPullback gWV w.f v.f (Spec.map (CommRingCat.ofHom ψ)) := by
    refine IsPullback.of_right ?_ h2 hgV
    rw [h1, ← e]; exact hgW

  have mul_congr : ∀ {T : Scheme} {t₁ t₂ : T ⟶ Spec (CommRingCat.of S)} (_ : t₁ = t₂)
      {x₁ y₁ : SchemeHomOver t₁ u.f} {x₂ y₂ : SchemeHomOver t₂ u.f} (_ : x₁.1 = x₂.1) (_ : y₁.1 = y₂.1),
      (u.L.mul t₁ x₁ y₁).1 = (u.L.mul t₂ x₂ y₂).1 := by
    intro T t₁ t₂ ht x₁ y₁ x₂ y₂ hx hy
    subst ht
    rw [Subtype.ext hx, Subtype.ext hy]
  refine ⟨gWV, hg, ?_, ?_, ⟨?_⟩⟩
  · intro T t' x y
    apply hgV.hom_ext
    · rw [Category.assoc, h1, hmulW, hmulV]
      exact mul_congr (by rw [e, Category.assoc]) (by simp [h1]) (by simp [h1])
    · rw [Category.assoc, h2, ← Category.assoc, (w.L.mul t' x y).2,
        (v.L.mul (t' ≫ Spec.map (CommRingCat.ofHom ψ)) _ _).2]
  · intro i
    apply hgV.hom_ext
    · rw [Category.assoc, h1, hPW, Category.assoc, hPV, ← Category.assoc, ← e]
    · rw [Category.assoc, h2, ← Category.assoc, (w.P i).2, Category.assoc, (v.P i).2, Category.id_comp,
        Category.comp_id]
  · exact (Scheme.Modules.pullback gWV).mapIso iV.symm ≪≫ (Scheme.Modules.pullbackComp gWV gV).app u.pol ≪≫
      (Scheme.Modules.pullbackCongr h1).app u.pol ≪≫ iW
