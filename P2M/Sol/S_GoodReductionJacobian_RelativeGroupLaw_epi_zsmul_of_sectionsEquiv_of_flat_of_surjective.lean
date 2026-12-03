import Mathlib.Algebra.Homology.HomotopyCategory.Plus
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib
import Definitions.Def_AlgebraicGeometry_FppfSiteCohomology
import Definitions.Def_GoodReductionJacobian_RelativeGroupLawKernel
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_epi_zsmul_of_sectionsEquiv_of_flat_of_surjective

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits Opposite AlgebraicGeometry AlgebraicGeometry.Scheme
open GoodReductionJacobian NeronModelInfra

universe u

namespace P3Fppf

theorem isLocallySurjective_zsmul
    {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)}
    (G : RelativeGroupLaw R f)
    (𝒢 : Sheaf (smallFppfTopology (Spec (CommRingCat.of R))) Ab.{u + 1})
    (e : ∀ U : (Spec (CommRingCat.of R)).Fppf, 𝒢.1.obj (op U) ≃ SchemeHomOver U.hom f)
    (he : ∀ {U V : (Spec (CommRingCat.of R)).Fppf} (k : U ⟶ V) (s : 𝒢.1.obj (op V)),
        e U (𝒢.1.map k.op s) = schemeHomOverComp k.left (MorphismProperty.Over.w k) (e V s))
    (n : ℕ)
    (hn : ∀ (U : (Spec (CommRingCat.of R)).Fppf) (s : 𝒢.1.obj (op U)),
        (e U (((n : ℤ) • 𝟙 𝒢 : 𝒢 ⟶ 𝒢).1.app (op U) s)).1 = (e U s).1 ≫ G.schemeNsmul n)
    [Flat (G.schemeNsmul n)] [Surjective (G.schemeNsmul n)] [LocallyOfFinitePresentation (G.schemeNsmul n)] :
    Sheaf.IsLocallySurjective ((n : ℤ) • 𝟙 𝒢 : 𝒢 ⟶ 𝒢) := by
  constructor
  intro U s

  let σ : U.left ⟶ A := (e U s).1
  have hσ : σ ≫ f = U.hom := (e U s).2
  let N : A ⟶ A := G.schemeNsmul n
  let p1 : pullback σ N ⟶ U.left := pullback.fst σ N
  let p2 : pullback σ N ⟶ A := pullback.snd σ N
  haveI : Flat p1 := MorphismProperty.pullback_fst (P := @Flat) _ _ ‹_›
  haveI : LocallyOfFinitePresentation p1 :=
    MorphismProperty.pullback_fst (P := @LocallyOfFinitePresentation) _ _ ‹_›
  haveI : Surjective p1 := MorphismProperty.pullback_fst (P := @Surjective) _ _ ‹_›
  have hV : fppfProperty (p1 ≫ U.hom) := fppfProperty.comp_mem _ _ ⟨‹_›, ‹_›⟩ U.prop
  let V : (Spec (CommRingCat.of R)).Fppf := MorphismProperty.Over.mk ⊤ (p1 ≫ U.hom) hV
  let g : V ⟶ U := MorphismProperty.Over.homMk p1 rfl trivial
  have hg : g.left = p1 := rfl

  have hp2 : p2 ≫ f = V.hom := by
    change p2 ≫ f = p1 ≫ U.hom
    rw [← G.schemeNsmul_over n, ← Category.assoc, ← hσ, Category.assoc]
    exact (pullback.condition_assoc (f := σ) (g := N) f).symm
  have himg : (Presheaf.imageSieve ((n : ℤ) • 𝟙 𝒢 : 𝒢 ⟶ 𝒢).1 s) g := by
    refine ⟨(e V).symm ⟨p2, hp2⟩, ?_⟩
    apply (e V).injective
    apply Subtype.ext
    rw [hn V, Equiv.apply_symm_apply, he g s, schemeHomOverComp_coe, hg]
    exact (pullback.condition (f := σ) (g := N)).symm

  refine (Functor.mem_restrictedTopology_iff (G := Scheme.Fppf.forget _)
    (K := fppfTopology.over _)).mpr ?_
  refine (GrothendieckTopology.mem_over_iff _ _).mpr ?_
  change Sieve.overEquiv ((Scheme.Fppf.forget _).obj U)
      ((Presheaf.imageSieve ((n : ℤ) • 𝟙 𝒢 : 𝒢 ⟶ 𝒢).1 s).functorPushforward
        (Scheme.Fppf.forget _)) ∈ Scheme.grothendieckTopology fppfProperty U.left
  refine GrothendieckTopology.superset_covering _ ?_
    (Precoverage.generate_mem_toGrothendieck (Scheme.Hom.singleton_mem_fppfPrecoverage p1))
  rw [Sieve.generate_le_iff]
  rintro Z h ⟨⟩
  rw [Sieve.overEquiv_iff]
  refine ⟨V, g, 𝟙 _, himg, ?_⟩
  apply Over.OverMorphism.ext
  exact (Category.id_comp p1).symm

end P3Fppf

theorem solution
    {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)}
    (G : RelativeGroupLaw R f)
    (𝒢 : Sheaf (smallFppfTopology (Spec (CommRingCat.of R))) Ab.{u + 1})
    (e : ∀ U : (Spec (CommRingCat.of R)).Fppf, 𝒢.1.obj (op U) ≃ SchemeHomOver U.hom f)
    (he : ∀ {U V : (Spec (CommRingCat.of R)).Fppf} (k : U ⟶ V) (s : 𝒢.1.obj (op V)),
        e U (𝒢.1.map k.op s) = schemeHomOverComp k.left (MorphismProperty.Over.w k) (e V s))
    (n : ℕ)
    (hn : ∀ (U : (Spec (CommRingCat.of R)).Fppf) (s : 𝒢.1.obj (op U)),
        (e U (((n : ℤ) • 𝟙 𝒢 : 𝒢 ⟶ 𝒢).1.app (op U) s)).1 = (e U s).1 ≫ G.schemeNsmul n)
    [Flat (G.schemeNsmul n)] [Surjective (G.schemeNsmul n)] [LocallyOfFinitePresentation (G.schemeNsmul n)] :
    Epi ((n : ℤ) • 𝟙 𝒢 : 𝒢 ⟶ 𝒢) := by
  haveI := P3Fppf.isLocallySurjective_zsmul G 𝒢 e he n hn
  infer_instance
