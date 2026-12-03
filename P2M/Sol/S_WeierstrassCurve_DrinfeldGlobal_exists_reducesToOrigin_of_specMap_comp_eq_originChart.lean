import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.ModelTheory.Basic
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib
import Definitions.Def_WeierstrassCurve_ProjModel
import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
import Definitions.Def_WeierstrassCurve_SectionAtOrigin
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
namespace P2MW.S_WeierstrassCurve_DrinfeldGlobal_exists_reducesToOrigin_of_specMap_comp_eq_originChart

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal IsLocalRing

attribute [local instance] MvPolynomial.gradedAlgebra

namespace OriginLiftAux

theorem isLocalHom_of_ker_eq {T : Type u} [CommRing T] [IsLocalRing T] {K : Type u} [Field K]
    (π : T →+* K) (hπ : RingHom.ker π = maximalIdeal T) : IsLocalHom π := by
  refine ⟨fun a ha => ?_⟩
  by_contra hna
  have hmem : a ∈ maximalIdeal T := (IsLocalRing.mem_maximalIdeal a).mpr hna
  rw [← hπ, RingHom.mem_ker] at hmem
  rw [hmem] at ha
  exact not_isUnit_zero ha

end OriginLiftAux

open OriginLiftAux

theorem solution
    {T : Type u} [CommRing T] [IsLocalRing T] (W : WeierstrassCurve.Projective T) (P : Section W)
    {K : Type u} [Field K] (π : T →+* K) (hπ : RingHom.ker π = maximalIdeal T)
    (χbar : OriginChartRing W →+* K)
    (h : Spec.map (CommRingCat.ofHom π) ≫ P.1 = Spec.map (CommRingCat.ofHom χbar) ≫ originChartι W)
    (hx : χbar (xOverY W) = 0) (hz : χbar (zOverY W) = 0) :
    ∃ χ : OriginChartRing W →+* T, ReducesToOrigin P χ (maximalIdeal T) ∧ π.comp χ = χbar := by
  classical
  haveI : IsLocalHom (CommRingCat.ofHom π).hom := by
    rw [CommRingCat.hom_ofHom]; exact isLocalHom_of_ker_eq π hπ

  have hclosed : P.1 (closedPoint T) ∈ (originChartι W).opensRange := by
    rw [Scheme.Hom.mem_opensRange]
    refine ⟨Spec.map (CommRingCat.ofHom χbar) (closedPoint K), ?_⟩
    have e : (Spec.map (CommRingCat.ofHom π) ≫ P.1) (closedPoint K) =
        (Spec.map (CommRingCat.ofHom χbar) ≫ originChartι W) (closedPoint K) := by rw [h]
    simp only [Scheme.Hom.comp_apply] at e
    rw [Spec_closedPoint] at e
    exact e.symm
  have htop : P.1 ⁻¹ᵁ (originChartι W).opensRange = ⊤ :=
    Scheme.preimage_eq_top_of_closedPoint_mem P.1 hclosed
  have hrange : Set.range P.1 ⊆ Set.range (originChartι W) := by
    rintro _ ⟨x, rfl⟩
    have hx' : x ∈ P.1 ⁻¹ᵁ (originChartι W).opensRange := by rw [htop]; trivial
    exact hx'

  set l := IsOpenImmersion.lift (originChartι W) P.1 hrange with hl_def
  have hl : l ≫ originChartι W = P.1 := IsOpenImmersion.lift_fac _ _ _
  set χ : OriginChartRing W →+* T := (Spec.preimage l).hom with hχ
  have hSpecχ : Spec.map (CommRingCat.ofHom χ) = l := by
    rw [hχ, CommRingCat.ofHom_hom, Spec.map_preimage]
  have hsec : IsOriginChartSection P χ := by
    show P.1 = Spec.map (CommRingCat.ofHom χ) ≫ originChartι W
    rw [hSpecχ, hl]

  have hcomp : π.comp χ = χbar := by
    have e1 : Spec.map (CommRingCat.ofHom π) ≫ l = Spec.map (CommRingCat.ofHom χbar) := by
      rw [← cancel_mono (originChartι W), Category.assoc, hl, h]
    have e2 : Spec.map (CommRingCat.ofHom (π.comp χ)) = Spec.map (CommRingCat.ofHom χbar) := by
      rw [CommRingCat.ofHom_comp, Spec.map_comp, hSpecχ, e1]
    have e3 := congrArg CommRingCat.Hom.hom (Spec.map_injective e2)
    simpa only [CommRingCat.hom_ofHom] using e3
  have hker : ∀ a, χbar a = 0 → χ a ∈ maximalIdeal T := fun a ha => by
    rw [← hπ, RingHom.mem_ker, ← RingHom.comp_apply, hcomp, ha]
  refine ⟨χ, ?_, hcomp⟩
  unfold ReducesToOrigin originParam originW
  exact ⟨hsec, (maximalIdeal T).neg_mem (hker _ hx), (maximalIdeal T).neg_mem (hker _ hz)⟩
