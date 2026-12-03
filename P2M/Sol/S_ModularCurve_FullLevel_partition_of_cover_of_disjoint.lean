import Definitions.Def_ModularCurve_FullLevelJacobian
import Definitions.Def_ModularCurve_JZeroSemistableSpecialization
import Definitions.Def_AlgebraicCurve_GluedPic0Functoriality
import Definitions.Def_CuspidalType_IsCuspidalOfType
import Definitions.Def_HeckeGalois_EichlerShimura
import Definitions.Def_ModularCurve_ComponentGroup
import Definitions.Def_ModularCurve_FinitePlaceLift
import Definitions.Def_ModularCurve_JqCoeff
import Definitions.Def_ModularCurve_XHOperators
import Definitions.Def_AlgebraicCurve_SemistableCharts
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
namespace P2MW.S_ModularCurve_FullLevel_partition_of_cover_of_disjoint

set_option autoImplicit false

open AlgebraicCurve ModularCurve ModularCurve.FullLevel IsLocalRing

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

set_option synthInstance.maxHeartbeats 1600000

theorem solution
    {q : ℕ} [Fact q.Prime] {M' : ℕ} [NeZero M'] {A : ValuationSubring (AlgebraicClosure ℚ)}
    {W : Finset (Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M'))}
    (FIg : CuspidalType.ProjLine q → Type) [∀ ℓ, Field (FIg ℓ)] [∀ ℓ, Algebra (ResidueField A) (FIg ℓ)]
    (FSS : ↥W → Type) [∀ s, Field (FSS s)] [∀ s, Algebra (ResidueField A) (FSS s)]
    (CIg : ∀ ℓ, ComponentChart A (fieldBar q M') (FIg ℓ))
    (CSS : ∀ s, ComponentChart A (fieldBar q M') (FSS s))
    (An : CuspidalType.ProjLine q → ↥W → Annulus A (fieldBar q M'))

    (Over : ↥W → Place (AlgebraicClosure ℚ) (fieldBar q M') → Prop)

    (hOrd : ∀ P, (∀ s, ¬ Over s P) → ∃ ℓ, P ∈ (CIg ℓ).dom)

    (hSS : ∀ s P, Over s P → P ∈ (CSS s).dom ∨ ∃ ℓ, P ∈ (An ℓ s).dom)

    (hIgSep : ∀ ℓ ℓ' (P : Place (AlgebraicClosure ℚ) (fieldBar q M')), P ∈ (CIg ℓ).dom → P ∈ (CIg ℓ').dom → ℓ = ℓ')
    (hIgTube : ∀ ℓ, ∀ P ∈ (CIg ℓ).dom, ∀ s, ¬ Over s P)
    (hSSTube : ∀ s, ∀ P ∈ (CSS s).dom, Over s P)

    (hAnDisj : ∀ s ℓ ℓ' P, P ∈ (An ℓ s).dom → P ∈ (An ℓ' s).dom → ℓ = ℓ')
    (hAnTube : ∀ s ℓ, ∀ P ∈ (An ℓ s).dom, Over s P)
    (hAnAvoid : ∀ s ℓ, ∀ P ∈ (An ℓ s).dom, (∀ ℓ', P ∉ (CIg ℓ').dom) ∧ P ∉ (CSS s).dom)

    (hTubeDisj : ∀ s s' P, Over s P → Over s' P → s = s') :
    (∀ P : Place (AlgebraicClosure ℚ) (fieldBar q M'),
      (∃ ℓ, P ∈ (CIg ℓ).dom) ∨ (∃ s, P ∈ (CSS s).dom) ∨ (∃ ℓ s, P ∈ (An ℓ s).dom)) ∧
    (∀ P : Place (AlgebraicClosure ℚ) (fieldBar q M'),
      (∀ ℓ ℓ', P ∈ (CIg ℓ).dom → P ∈ (CIg ℓ').dom → ℓ = ℓ') ∧
      (∀ s s', P ∈ (CSS s).dom → P ∈ (CSS s').dom → s = s') ∧
      (∀ ℓ s ℓ' s', P ∈ (An ℓ s).dom → P ∈ (An ℓ' s').dom → ℓ = ℓ' ∧ s = s') ∧
      (∀ ℓ s, ¬ (P ∈ (CIg ℓ).dom ∧ P ∈ (CSS s).dom)) ∧
      (∀ ℓ ℓ' s, ¬ (P ∈ (CIg ℓ).dom ∧ P ∈ (An ℓ' s).dom)) ∧
      (∀ s ℓ s', ¬ (P ∈ (CSS s).dom ∧ P ∈ (An ℓ s').dom))) := by
  classical
  refine ⟨fun P => ?_, fun P => ?_⟩
  · by_cases h : ∃ s, Over s P
    · obtain ⟨s, hs⟩ := h
      rcases hSS s P hs with h1 | ⟨ℓ, h2⟩
      · exact Or.inr (Or.inl ⟨s, h1⟩)
      · exact Or.inr (Or.inr ⟨ℓ, s, h2⟩)
    · push_neg at h
      obtain ⟨ℓ, hℓ⟩ := hOrd P h
      exact Or.inl ⟨ℓ, hℓ⟩
  · refine ⟨fun ℓ ℓ' h h' => hIgSep ℓ ℓ' P h h', ?_, ?_, ?_, ?_, ?_⟩
    · intro s s' h h'
      exact hTubeDisj s s' P (hSSTube s P h) (hSSTube s' P h')
    · intro ℓ s ℓ' s' h h'
      have hss' : s = s' := hTubeDisj s s' P (hAnTube s ℓ P h) (hAnTube s' ℓ' P h')
      subst hss'
      exact ⟨hAnDisj s ℓ ℓ' P h h', rfl⟩
    · rintro ℓ s ⟨h, h'⟩
      exact hIgTube ℓ P h s (hSSTube s P h')
    · rintro ℓ ℓ' s ⟨h, h'⟩
      exact (hAnAvoid s ℓ' P h').1 ℓ h
    · rintro s ℓ s' ⟨h, h'⟩
      have hss' : s = s' := hTubeDisj s s' P (hSSTube s P h) (hAnTube s' ℓ P h')
      subst hss'
      exact (hAnAvoid s ℓ P h').2 h
