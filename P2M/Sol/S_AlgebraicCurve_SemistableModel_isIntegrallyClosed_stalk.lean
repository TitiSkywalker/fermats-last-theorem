import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Definitions.Def_AlgebraicCurve_SemistableCharts
import Definitions.Def_AlgebraicCurve_SemistableModel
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
namespace P2MW.S_AlgebraicCurve_SemistableModel_isIntegrallyClosed_stalk

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve

universe u u'

theorem NormX.mem_of_isIntegral_of_le {F : Type u'} [Field F] (R : Subring F) (V : ValuationSubring F)
    (hRV : R ≤ V.toSubring) (y : F) (hy : IsIntegral R y) : y ∈ V := by
  have hV : V.valuation.Integers V :=
    { hom_inj := Subtype.coe_injective
      map_le_one := fun a => V.valuation_le_one a
      exists_of_le_one := fun r hr => ⟨⟨r, (V.valuation_le_one_iff r).mp hr⟩, rfl⟩ }
  rw [← V.valuation_le_one_iff, ← hV.isIntegral_iff_v_le_one]
  obtain ⟨p, hp, hpy⟩ := hy
  refine ⟨p.map (Subring.inclusion hRV), hp.map _, ?_⟩
  rw [Polynomial.eval₂_map]
  convert hpy using 2
  rfl

theorem solution
    {L : Type u} [Field L] {A : ValuationSubring L}
    {F : Type u'} [Field F] [Algebra L F]
    {ιV ιE : Type*} {Fbar : ιV → Type*} [∀ i, Field (Fbar i)] [∀ i, Algebra (IsLocalRing.ResidueField A) (Fbar i)]
    {C : ∀ i, ComponentChart A F (Fbar i)} {An : ιE → Annulus A F} {src tgt : ιE → ιV}
    {xs : ∀ e, Place (IsLocalRing.ResidueField A) (Fbar (src e))}
    {xt : ∀ e, Place (IsLocalRing.ResidueField A) (Fbar (tgt e))}
    (M : SemistableModel A F Fbar C An src tgt xs xt) (x : M.X) :
    IsIntegrallyClosed (M.X.presheaf.stalk x) := by
  classical

  by_cases hgen : x = genericPoint M.X
  · subst hgen
    exact Field.instIsIntegrallyClosed _

  let K := M.X.functionField
  let θ : M.X.presheaf.stalk x →+* F := (M.ffEquiv.symm : K ≃+* F).toRingHom.comp (algebraMap _ K)
  have hθ : SemistableModel.localRing M.X M.ffEquiv x = θ.range := rfl

  suffices H : ∀ y : F, IsIntegral θ.range y → y ∈ θ.range by
    rw [isIntegrallyClosed_iff K]
    intro k hk
    have hk' : IsIntegral θ.range ((M.ffEquiv.symm : K ≃+* F) k) := by
      obtain ⟨p, hp, hpk⟩ := hk
      refine ⟨p.map θ.rangeRestrict, hp.map _, ?_⟩
      rw [Polynomial.eval₂_map]
      have hc : (algebraMap θ.range F).comp θ.rangeRestrict =
          (M.ffEquiv.symm : K ≃+* F).toRingHom.comp (algebraMap _ K) := by
        ext; rfl
      rw [hc]
      change Polynomial.eval₂ _ ((M.ffEquiv.symm : K ≃+* F).toRingHom k) p = 0
      rw [← Polynomial.hom_eval₂, hpk, map_zero]
    obtain ⟨o, ho⟩ := (RingHom.mem_range).mp (H _ hk')
    refine ⟨o, ?_⟩
    apply (M.ffEquiv.symm : K ≃+* F).injective
    exact ho.symm ▸ rfl

  obtain ⟨c, hc⟩ := M.classify_bijective.surjective x
  rcases c with u | P | i | iQ | e
  · exact absurd hc.symm hgen
  ·
    simp only [Sum.elim_inr, Sum.elim_inl] at hc
    subst hc
    have hR : θ.range = P.toValuationSubring.toSubring := hθ ▸ M.localRing_pt P
    intro y hy
    rw [hR]
    exact NormX.mem_of_isIntegral_of_le _ _ hR.le y hy
  ·
    simp only [Sum.elim_inr, Sum.elim_inl] at hc
    subst hc
    have hR : θ.range = (C i).integers.toSubring := hθ ▸ M.localRing_gen i
    intro y hy
    rw [hR]
    exact NormX.mem_of_isIntegral_of_le _ _ hR.le y hy
  ·
    obtain ⟨i, Q⟩ := iQ
    simp only [Sum.elim_inr, Sum.elim_inl] at hc
    subst hc
    intro y hy
    show y ∈ SemistableModel.localRing M.X M.ffEquiv (M.sm i Q)
    rw [M.localRing_sm]
    refine ⟨NormX.mem_of_isIntegral_of_le _ _ (fun f hf => ((M.localRing_sm i Q f).mp (hθ ▸ hf)).1) y hy, ?_⟩
    intro P hP hPQ
    exact NormX.mem_of_isIntegral_of_le _ _ (fun f hf => ((M.localRing_sm i Q f).mp (hθ ▸ hf)).2 P hP hPQ) y hy
  ·
    simp only [Sum.elim_inr] at hc
    subst hc
    intro y hy
    show y ∈ SemistableModel.localRing M.X M.ffEquiv (M.nd e)
    rw [M.localRing_nd]
    refine ⟨NormX.mem_of_isIntegral_of_le _ _ (fun f hf => ((M.localRing_nd e f).mp (hθ ▸ hf)).1) y hy,
      NormX.mem_of_isIntegral_of_le _ _ (fun f hf => ((M.localRing_nd e f).mp (hθ ▸ hf)).2.1) y hy, ?_⟩
    intro P hP
    exact NormX.mem_of_isIntegral_of_le _ _ (fun f hf => ((M.localRing_nd e f).mp (hθ ▸ hf)).2.2 P hP) y hy
