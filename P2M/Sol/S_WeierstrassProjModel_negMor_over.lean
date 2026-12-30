module
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.FilteredAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Definitions.Def_WeierstrassCurve_ProjModel
public import Definitions.Def_WeierstrassCurve_ProjModel_GroupLawVocabulary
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
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassProjModel_negMor_over

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits
open MvPolynomial WeierstrassCurve HomogeneousLocalization WeierstrassProjModel

attribute [local instance] MvPolynomial.gradedAlgebra
attribute [local instance] WeierstrassProjModel.kw_pbac_awayAlgebra

universe u

private theorem sol_Away_map_fromZeroRingHom {A : Type u} [CommRing A] {σ : Type u}
    [SetLike σ A] [AddSubgroupClass σ A] {𝒢 : ℕ → σ} [GradedRing 𝒢]
    (g : 𝒢 →+*ᵍ 𝒢) (s : A) :
    (HomogeneousLocalization.Away.map g s).comp (fromZeroRingHom 𝒢 (.powers s))
      = (fromZeroRingHom 𝒢 (.powers (g s))).comp g.gradedZeroRingHom := by
  refine RingHom.ext fun a => ?_
  simp only [RingHom.comp_apply]
  ext
  show (HomogeneousLocalization.map g _
      (HomogeneousLocalization.mk ⟨0, a, 1, one_mem _⟩)).val
    = (HomogeneousLocalization.mk
        ⟨0, g.gradedZeroRingHom a, 1, one_mem _⟩
          : HomogeneousLocalization 𝒢 (.powers (g s))).val
  rw [HomogeneousLocalization.map_mk]
  simp only [HomogeneousLocalization.val_mk]
  congr 1
  exact Subtype.ext (by simp)

set_option backward.isDefEq.respectTransparency false in

private theorem sol_Proj_map_toSpecZero {A : Type u} [CommRing A] {σ : Type u}
    [SetLike σ A] [AddSubgroupClass σ A] {𝒢 : ℕ → σ} [GradedRing 𝒢] (g : 𝒢 →+*ᵍ 𝒢)
    (hg : HomogeneousIdeal.irrelevant 𝒢 ≤ (HomogeneousIdeal.irrelevant 𝒢).map g) :
    Proj.map g hg ≫ Proj.toSpecZero 𝒢
      = Proj.toSpecZero 𝒢 ≫ Spec.map (CommRingCat.ofHom g.gradedZeroRingHom) := by
  refine (Proj.mapAffineOpenCover g hg).openCover.hom_ext _ _ fun s => ?_
  simp only [Scheme.AffineOpenCover.openCover_f,
    Proj.mapAffineOpenCover_f, Proj.awayι_comp_map_assoc g hg s.1.2 _ s.2.2,
    Proj.awayι_toSpecZero, Proj.awayι_toSpecZero_assoc]
  rw [← Spec.map_comp, ← Spec.map_comp, ← CommRingCat.ofHom_comp, ← CommRingCat.ofHom_comp,
    sol_Away_map_fromZeroRingHom]

private theorem sol_negGradedHom_zero_comp_algebraMap {R : Type u} [CommRing R]
    (W : WeierstrassCurve R) :
    (kw_lrAddNegDiag_negGradedHom W).gradedZeroRingHom.comp
        (algebraMap R (projModelGradingCR W.toProjective 0))
      = algebraMap R (projModelGradingCR W.toProjective 0) := by
  refine RingHom.ext fun r => Subtype.ext ?_
  show kw_lrAddNegDiag_negGradedHom W
      ↑(algebraMap R (projModelGradingCR W.toProjective 0) r)
    = ↑(algebraMap R (projModelGradingCR W.toProjective 0) r)
  have halg : (↑(algebraMap R (projModelGradingCR W.toProjective 0) r)
      : ProjModelRingCR W.toProjective)
    = algebraMap R (ProjModelRingCR W.toProjective) r := rfl
  rw [halg]
  show kw_lrAddNegDiag_negQuotHom W (algebraMap R (ProjModelRingCR W.toProjective) r)
    = algebraMap R (ProjModelRingCR W.toProjective) r
  show Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal
      (kw_lrAddNegDiag_negSubst W (C r))
    = Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal (C r)
  rw [show kw_lrAddNegDiag_negSubst W (C r) = C r
    from (kw_lrAddNegDiag_negSubst W).commutes r]

theorem solution {R : Type*} [CommRing R] (W : WeierstrassCurve R) :
    kw_lrAddNegDiag_negMor W ≫ projModelStrCR W.toProjective
      = projModelStrCR W.toProjective := by
  show Proj.map (kw_lrAddNegDiag_negGradedHom W)
        (kw_lrAddNegDiag_negGradedHom_irrelevant_le W)
      ≫ (Proj.toSpecZero _ ≫ Spec.map (CommRingCat.ofHom
          (algebraMap R (projModelGradingCR W.toProjective 0))))
    = Proj.toSpecZero _ ≫ Spec.map (CommRingCat.ofHom
        (algebraMap R (projModelGradingCR W.toProjective 0)))
  rw [← Category.assoc,
    sol_Proj_map_toSpecZero (kw_lrAddNegDiag_negGradedHom W)
      (kw_lrAddNegDiag_negGradedHom_irrelevant_le W),
    Category.assoc, ← Spec.map_comp, ← CommRingCat.ofHom_comp,
    sol_negGradedHom_zero_comp_algebraMap W]
