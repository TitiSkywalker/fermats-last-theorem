import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.AlgClosed.Basic
import Mathlib.AlgebraicGeometry.Geometrically.Integral
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.ExtremalEpi
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Mathlib
import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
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
namespace P2MW.S_AlgebraicGeometry_SchemeHomOver_ext_of_forall_point_of_isReduced_of_locallyOfFiniteType

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry NeronModelInfra

open CategoryTheory.Limits in
theorem solution
    (κ : Type u) [Field κ] [IsAlgClosed κ] {X Y : Scheme.{u}}
    {gX : X ⟶ Spec (CommRingCat.of κ)} {gY : Y ⟶ Spec (CommRingCat.of κ)}
    [LocallyOfFiniteType gX] [IsReduced X]
    (φ ψ : SchemeHomOver gX gY)
    (h : ∀ x : SchemeHomOver (𝟙 (Spec (CommRingCat.of κ))) gX, x.1 ≫ φ.1 = x.1 ≫ ψ.1) :
    φ = ψ := by
  classical
  haveI : JacobsonSpace ↥X := LocallyOfFiniteType.jacobsonSpace gX

  let fg : X ⟶ pullback gY gY := pullback.lift φ.1 ψ.1 (φ.2.trans ψ.2.symm)
  have hfg1 : fg ≫ pullback.fst gY gY = φ.1 := pullback.lift_fst _ _ _
  have hfg2 : fg ≫ pullback.snd gY gY = ψ.1 := pullback.lift_snd _ _ _
  let ι := pullback.fst fg (pullback.diagonal gY)
  haveI : IsImmersion ι := MorphismProperty.pullback_fst _ _ inferInstance

  have hι : ι ≫ φ.1 = ι ≫ ψ.1 := by
    have hc : ι ≫ fg = pullback.snd fg (pullback.diagonal gY) ≫ pullback.diagonal gY := pullback.condition
    have h1 := congrArg (· ≫ pullback.fst gY gY) hc
    have h2 := congrArg (· ≫ pullback.snd gY gY) hc
    simp only [Category.assoc, hfg1, hfg2, pullback.diagonal_fst, pullback.diagonal_snd, Category.comp_id] at h1 h2
    rw [h1, h2]

  have hcl : closedPoints ↥X ⊆ Set.range ι := by
    intro x hx
    let xp : Spec (CommRingCat.of κ) ⟶ X := pointOfClosedPoint gX x hx
    have hxp : xp ≫ gX = 𝟙 _ := pointOfClosedPoint_comp gX x hx
    have heq : xp ≫ φ.1 = xp ≫ ψ.1 := h ⟨xp, hxp⟩
    let e : Spec (CommRingCat.of κ) ⟶ pullback fg (pullback.diagonal gY) :=
      pullback.lift xp (xp ≫ φ.1) (by
        apply pullback.hom_ext
        · rw [Category.assoc, hfg1, Category.assoc, pullback.diagonal_fst, Category.comp_id]
        · rw [Category.assoc, hfg2, Category.assoc, pullback.diagonal_snd, Category.comp_id, heq])
    have he : e ≫ ι = xp := pullback.lift_fst _ _ _
    refine ⟨e (IsLocalRing.closedPoint κ), ?_⟩
    rw [← Scheme.Hom.comp_apply, he]
    exact pointOfClosedPoint_apply gX x hx _

  have hrange : Set.range ι = Set.univ := by
    obtain ⟨U, Z, hU, hZ, hUZ⟩ := ι.isLocallyClosed_range
    have hZ' : Z = Set.univ := by
      apply Set.eq_univ_of_univ_subset
      rw [← closure_closedPoints (X := ↥X)]
      exact closure_minimal (hcl.trans (hUZ.le.trans Set.inter_subset_right)) hZ
    rw [hZ', Set.inter_univ] at hUZ
    rw [hUZ]
    by_contra hne
    obtain ⟨x, hxU, hxc⟩ := nonempty_inter_closedPoints (Z := Uᶜ)
      (Set.nonempty_compl.mpr hne) hU.isClosed_compl.isLocallyClosed
    exact hxU (hUZ ▸ hcl hxc)
  haveI : IsClosedImmersion ι := IsClosedImmersion.of_isPreimmersion ι (by rw [hrange]; exact isClosed_univ)
  haveI : Surjective ι := ⟨Set.range_eq_univ.mp hrange⟩
  haveI : IsIso ι := isIso_of_isClosedImmersion_of_surjective ι
  apply Subtype.ext
  rw [← cancel_epi ι]
  exact hι
