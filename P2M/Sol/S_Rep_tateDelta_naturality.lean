module
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Topology.Category.TopCat.Monoidal
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_GroupCohomology_TateCohomology
import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateShiftMaps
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
namespace P2MW.S_Rep_tateDelta_naturality

set_option autoImplicit false
universe u
open CategoryTheory Rep

set_option maxHeartbeats 3200000

theorem solution {k G : Type u} [CommRing k] [Group G] [Fintype G]
    {X Y : ShortComplex (Rep.{u} k G)} (hX : X.ShortExact) (hY : Y.ShortExact) (τ : X ⟶ Y) (n : ℤ) :
    Rep.tateδ hX n ≫ Rep.tateMap τ.τ₁ (n + 1) = Rep.tateMap τ.τ₃ n ≫ Rep.tateδ hY n := by
  match n with
  | Int.ofNat (m + 1) =>
    exact HomologicalComplex.HomologySequence.δ_naturality
      ((groupCohomology.cochainsFunctor k G).mapShortComplex.map τ)
      (groupCohomology.map_cochainsFunctor_shortExact hX) (groupCohomology.map_cochainsFunctor_shortExact hY)
      (m + 1) (m + 2) rfl
  | Int.ofNat 0 =>

    show ModuleCat.ofHom (Rep.tateδ₀ hX) ≫ groupCohomology.map (MonoidHom.id G) τ.τ₁ 1
      = ModuleCat.ofHom (Rep.tateH0Map τ.τ₃) ≫ ModuleCat.ofHom (Rep.tateδ₀ hY)
    have hδ := HomologicalComplex.HomologySequence.δ_naturality
      ((groupCohomology.cochainsFunctor k G).mapShortComplex.map τ)
      (groupCohomology.map_cochainsFunctor_shortExact hX) (groupCohomology.map_cochainsFunctor_shortExact hY) 0 1 rfl
    have hH0 := groupCohomology.map_id_comp_H0Iso_hom τ.τ₃
    apply ModuleCat.hom_ext
    refine Submodule.linearMap_qext _ (LinearMap.ext fun z => ?_)
    change (groupCohomology.map (MonoidHom.id G) τ.τ₁ 1).hom (Rep.tateδ₀ hX (Submodule.Quotient.mk z))
      = Rep.tateδ₀ hY (Rep.tateH0Map τ.τ₃ (Submodule.Quotient.mk z))
    rw [Rep.tateH0Map_mk, Rep.tateδ₀_mk, Rep.tateδ₀_mk]
    have h1 := congrArg (fun ψ => ψ.hom ((groupCohomology.H0Iso X.X₃).inv z)) hδ
    simp only [LinearMap.comp_apply] at h1
    change (groupCohomology.map (MonoidHom.id G) τ.τ₁ 1).hom
        ((groupCohomology.δ hX 0 1 rfl).hom ((groupCohomology.H0Iso X.X₃).inv z))
      = (groupCohomology.δ hY 0 1 rfl).hom ((groupCohomology.map (MonoidHom.id G) τ.τ₃ 0).hom ((groupCohomology.H0Iso X.X₃).inv z)) at h1
    rw [h1]
    congr 1

    have e1 : (groupCohomology.H0Iso X.X₃).hom.hom ((groupCohomology.H0Iso X.X₃).inv.hom z) = z :=
      congrArg (fun ψ => ψ.hom z) (groupCohomology.H0Iso X.X₃).inv_hom_id
    have e2 : ∀ w, (groupCohomology.H0Iso Y.X₃).inv.hom ((groupCohomology.H0Iso Y.X₃).hom.hom w) = w := fun w =>
      congrArg (fun ψ => ψ.hom w) (groupCohomology.H0Iso Y.X₃).hom_inv_id
    have h2 := congrArg (fun ψ => (groupCohomology.H0Iso Y.X₃).inv.hom (ψ.hom ((groupCohomology.H0Iso X.X₃).inv.hom z))) hH0
    change (groupCohomology.H0Iso Y.X₃).inv.hom ((groupCohomology.H0Iso Y.X₃).hom.hom
        ((groupCohomology.map (MonoidHom.id G) τ.τ₃ 0).hom ((groupCohomology.H0Iso X.X₃).inv.hom z)))
      = (groupCohomology.H0Iso Y.X₃).inv.hom (((Rep.invariantsFunctor k G).map τ.τ₃).hom
        ((groupCohomology.H0Iso X.X₃).hom.hom ((groupCohomology.H0Iso X.X₃).inv.hom z))) at h2
    rw [e2, e1] at h2
    exact h2
  | Int.negSucc 0 =>

    show ModuleCat.ofHom (Rep.tateδneg1 hX) ≫ ModuleCat.ofHom (Rep.tateH0Map τ.τ₁)
      = ModuleCat.ofHom (Rep.tateHneg1Map τ.τ₃) ≫ ModuleCat.ofHom (Rep.tateδneg1 hY)
    rw [← ModuleCat.ofHom_comp, ← ModuleCat.ofHom_comp]
    congr 1
    apply LinearMap.ext
    intro x
    obtain ⟨⟨b, hb⟩, rfl⟩ := Rep.seamθ_surjective hX x

    let a : X.X₁.ρ.invariants := ⟨Rep.seamψ hX ⟨b, hb⟩, Rep.seamψ_mem_invariants hX ⟨b, hb⟩⟩
    have hab : X.f.hom a = X.X₂.ρ.norm b := Rep.f_seamψ hX ⟨b, hb⟩

    have hc : Y.g.hom (τ.τ₂.hom b) = τ.τ₃.hom (X.g.hom b) := by
      rw [← Rep.comp_apply, τ.comm₂₃, Rep.comp_apply]
    have hb' : Y.X₃.ρ.norm (Y.g.hom (τ.τ₂.hom b)) = 0 := by
      rw [hc, ← Rep.hom_norm_apply, show X.X₃.ρ.norm (X.g.hom b) = 0 from hb, map_zero]
    have hab' : Y.f.hom (Rep.invariantsMap τ.τ₁ a) = Y.X₂.ρ.norm (τ.τ₂.hom b) := by
      rw [Rep.coe_invariantsMap_apply, ← Rep.comp_apply, τ.comm₁₂, Rep.comp_apply, hab, Rep.hom_norm_apply]
    have hθ : Rep.tateHneg1Map τ.τ₃ (Rep.seamθ X ⟨b, hb⟩) = Rep.seamθ Y ⟨τ.τ₂.hom b, hb'⟩ := by
      apply Subtype.ext
      rw [Rep.coe_tateHneg1Map_apply, Rep.coe_seamθ_apply, Rep.coe_seamθ_apply, Rep.coinvariantsMap_mk, hc]
    rw [LinearMap.comp_apply, LinearMap.comp_apply, Rep.tateδneg1_mk hX b hb a hab, Rep.tateH0Map_mk, hθ,
      Rep.tateδneg1_mk hY (τ.τ₂.hom b) hb' (Rep.invariantsMap τ.τ₁ a) hab']
  | Int.negSucc 1 =>

    show ModuleCat.ofHom (Rep.tateδneg2 hX) ≫ ModuleCat.ofHom (Rep.tateHneg1Map τ.τ₁)
      = groupHomology.map (MonoidHom.id G) τ.τ₃ 1 ≫ ModuleCat.ofHom (Rep.tateδneg2 hY)
    have hδ := HomologicalComplex.HomologySequence.δ_naturality
      ((groupHomology.chainsFunctor k G).mapShortComplex.map τ)
      (groupHomology.map_chainsFunctor_shortExact hX) (groupHomology.map_chainsFunctor_shortExact hY) 1 0 rfl
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    apply Subtype.ext
    change Rep.coinvariantsMap τ.τ₁ ((groupHomology.H0Iso X.X₁).hom (groupHomology.δ hX 1 0 rfl z))
      = (groupHomology.H0Iso Y.X₁).hom (groupHomology.δ hY 1 0 rfl (groupHomology.map (MonoidHom.id G) τ.τ₃ 1 z))
    have h1 := congrArg (fun ψ => ψ.hom z) hδ
    change (groupHomology.map (MonoidHom.id G) τ.τ₁ 0).hom (groupHomology.δ hX 1 0 rfl z)
      = groupHomology.δ hY 1 0 rfl (groupHomology.map (MonoidHom.id G) τ.τ₃ 1 z) at h1
    rw [← h1]
    exact (groupHomology.map_id_comp_H0Iso_hom_apply τ.τ₁ _).symm
  | Int.negSucc (m + 2) =>
    exact HomologicalComplex.HomologySequence.δ_naturality
      ((groupHomology.chainsFunctor k G).mapShortComplex.map τ)
      (groupHomology.map_chainsFunctor_shortExact hX) (groupHomology.map_chainsFunctor_shortExact hY)
      (m + 2) (m + 1) rfl
