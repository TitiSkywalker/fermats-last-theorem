import Mathlib.Algebra.Azumaya.Basic
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicTopology.ModelCategory.Basic
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Kernels
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.Basic
import Mathlib.CategoryTheory.Enriched.Limits.HasConicalTerminal
import Mathlib.CategoryTheory.Galois.Basic
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Limits.Shapes.Preorder.HasIterationOfShape
import Mathlib.CategoryTheory.Pi.Monoidal
import Mathlib.CategoryTheory.Presentable.LocallyPresentable
import Mathlib.CategoryTheory.RegularCategory.Basic
import Mathlib.CategoryTheory.Sites.LocalSite
import Mathlib.CategoryTheory.Triangulated.Pretriangulated
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib
import Definitions.Def_JacJ1Iface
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
namespace P2MW.S_GoodReductionJacobian_AbelianSchemePropertyBundle_isClosed_setOf_forall_comp_eq_comp

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

namespace P2mWs30ClosedLocus

theorem epi_specMap_of_field {K L : Type} [Field K] [Field L] (φ : K →+* L) :
    Epi (Spec.map (CommRingCat.ofHom φ)) := by
  letI : Algebra K L := φ.toAlgebra
  haveI : Flat (Spec.map (CommRingCat.ofHom φ)) :=
    Flat.SpecMap_iff.mpr (RingHom.flat_algebraMap_iff.mpr inferInstance)
  haveI : Surjective (Spec.map (CommRingCat.ofHom φ)) :=
    ⟨fun x => ⟨IsLocalRing.closedPoint L, Subsingleton.elim _ _⟩⟩
  exact Flat.epi_of_flat_of_surjective _

theorem exists_geometric_point {X : Scheme.{0}} (a : X) :
    ∃ (K : Type) (_ : Field K) (_ : IsAlgClosed K) (x : Spec (CommRingCat.of K) ⟶ X),
      x.base (IsLocalRing.closedPoint K) = a := by
  let k := X.residueField a
  let K := AlgebraicClosure k
  refine ⟨K, inferInstance, inferInstance,
    Spec.map (CommRingCat.ofHom (algebraMap k K)) ≫ X.fromSpecResidueField a, ?_⟩
  exact X.fromSpecResidueField_apply a _

theorem comp_eq_iff_of_field {X Y : Scheme.{0}} (τ σ : X ⟶ Y) {K : Type} [Field K]
    (x : Spec (CommRingCat.of K) ⟶ X) :
    x ≫ τ = x ≫ σ ↔
      X.fromSpecResidueField (x.base (IsLocalRing.closedPoint K)) ≫ τ =
        X.fromSpecResidueField (x.base (IsLocalRing.closedPoint K)) ≫ σ := by
  have hx := X.descResidueField_stalkClosedPointTo_fromSpecResidueField K x
  constructor
  · intro h
    haveI := epi_specMap_of_field (Scheme.descResidueField (Scheme.stalkClosedPointTo x)).hom
    rw [← cancel_epi (Spec.map (CommRingCat.ofHom (Scheme.descResidueField (Scheme.stalkClosedPointTo x)).hom)),
      CommRingCat.ofHom_hom, ← Category.assoc, ← Category.assoc, hx]
    exact h
  · intro h
    rw [← hx, Category.assoc, Category.assoc, h]

end P2mWs30ClosedLocus

open P2mWs30ClosedLocus in
theorem solution
    {S : Type} [CommRing S] {A Y : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of S)}
    (hA : AbelianSchemePropertyBundle S f)
    (g : Y ⟶ Spec (CommRingCat.of S)) [IsSeparated g] (τ : A ⟶ Y) (hτ : τ ≫ g = f)
    (c : Spec (CommRingCat.of S) ⟶ Y) (hc : c ≫ g = 𝟙 _) :
    IsClosed {s : ↥(Spec (CommRingCat.of S)) |
      ∀ (K : Type) [Field K] [IsAlgClosed K] (x : Spec (CommRingCat.of K) ⟶ A),
        f.base (x.base (IsLocalRing.closedPoint K)) = s → x ≫ τ = x ≫ f ≫ c} := by
  classical
  haveI := hA.smooth

  let B := Spec (CommRingCat.of S)
  let X' : Over B := Over.mk f
  let Y' : Over B := Over.mk g
  let τ' : X' ⟶ Y' := Over.homMk τ hτ
  let σ' : X' ⟶ Y' := Over.homMk (f ≫ c) (by show f ≫ c ≫ g = f; rw [hc, Category.comp_id])
  haveI : IsSeparated Y'.hom := ‹IsSeparated g›
  let ι : (equalizer τ' σ').left ⟶ A := (equalizer.ι τ' σ').left
  haveI : IsClosedImmersion ι := isClosedImmersion_equalizer_ι_left τ' σ'
  let E : Set A := Set.range ι.base
  have hE : IsClosed E := ι.isClosedEmbedding.isClosed_range
  have hιc : ι ≫ τ = ι ≫ f ≫ c := by
    have := equalizer.condition τ' σ'
    have h2 := congrArg CommaMorphism.left this
    simp only [Over.comp_left] at h2
    exact h2

  let P : A → Prop := fun a => A.fromSpecResidueField a ≫ τ = A.fromSpecResidueField a ≫ f ≫ c
  have L1 : ∀ a, P a → a ∈ E := by
    intro a ha
    let W' : Over B := Over.mk (A.fromSpecResidueField a ≫ f)
    let k : W' ⟶ X' := Over.homMk (A.fromSpecResidueField a) rfl
    have hk : k ≫ τ' = k ≫ σ' := by
      ext
      simp only [Over.comp_left, Over.homMk_left, k, τ', σ']
      exact ha
    let l := equalizer.lift k hk
    have hl : l.left ≫ ι = A.fromSpecResidueField a := by
      have := equalizer.lift_ι k hk
      have h2 := congrArg CommaMorphism.left this
      simp only [Over.comp_left] at h2
      exact h2
    refine ⟨l.left.base (IsLocalRing.closedPoint _), ?_⟩
    change (l.left ≫ ι).base _ = a
    rw [hl]
    exact A.fromSpecResidueField_apply a _
  have L2 : ∀ a, a ∈ E → P a := by
    rintro _ ⟨b, rfl⟩
    have nat := ι.SpecMap_residueFieldMap_fromSpecResidueField b
    haveI := epi_specMap_of_field (ι.residueFieldMap b).hom
    show A.fromSpecResidueField (ι.base b) ≫ τ = A.fromSpecResidueField (ι.base b) ≫ f ≫ c
    rw [← cancel_epi (Spec.map (CommRingCat.ofHom (ι.residueFieldMap b).hom)), CommRingCat.ofHom_hom,
      ← Category.assoc, nat, ← Category.assoc (Spec.map _), nat, Category.assoc, Category.assoc, hιc]

  have hZ : {s : ↥(Spec (CommRingCat.of S)) |
      ∀ (K : Type) [Field K] [IsAlgClosed K] (x : Spec (CommRingCat.of K) ⟶ A),
        f.base (x.base (IsLocalRing.closedPoint K)) = s → x ≫ τ = x ≫ f ≫ c} = (f.base '' Eᶜ)ᶜ := by
    ext s
    constructor
    · intro hs
      rintro ⟨a, haE, rfl⟩
      apply haE
      obtain ⟨K, _, _, x, hx⟩ := exists_geometric_point a
      have hconst := hs K x (by rw [hx])
      apply L1
      have := (comp_eq_iff_of_field τ (f ≫ c) x).mp hconst
      rwa [hx] at this
    · intro hs K _ _ x hx
      have haE : x.base (IsLocalRing.closedPoint K) ∈ E := by
        by_contra h
        exact hs ⟨_, h, hx⟩
      exact (comp_eq_iff_of_field τ (f ≫ c) x).mpr (L2 _ haE)
  rw [hZ]
  exact (f.isOpenMap _ hE.isOpen_compl).isClosed_compl
