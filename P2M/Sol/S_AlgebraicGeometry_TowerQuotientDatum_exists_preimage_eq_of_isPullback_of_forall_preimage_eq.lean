import Definitions.Def_AlgebraicGeometry_TowerQuotientDatum
import Mathlib.Algebra.GradedMonoid
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.GroupTheory.Nilpotent
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TensorProduct.Nontrivial
import Mathlib.Topology.Category.Compactum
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
namespace P2MW.S_AlgebraicGeometry_TowerQuotientDatum_exists_preimage_eq_of_isPullback_of_forall_preimage_eq

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪)
    (X : ℕ → Scheme.{0}) (xb : ∀ n : ℕ, X n ⟶ Spec (CommRingCat.of (𝒪 ⧸ Ideal.span {π ^ (n + 1)})))
    (xt : ∀ n : ℕ, X n ⟶ X (n + 1))
    (G : Type) [Group G] [Finite G] (a : ∀ n : ℕ, G →* Aut (X n))
    (D : TowerQuotientDatum 𝒪 π X xb xt G a)
    (X' Y' : ℕ → Scheme.{0}) (a' : ∀ n : ℕ, G →* Aut (X' n))
    (p' : ∀ n : ℕ, X' n ⟶ Y' n) (q : ∀ n : ℕ, X' n ⟶ X n) (r : ∀ n : ℕ, Y' n ⟶ D.Y n)
    (hsq : ∀ n : ℕ, IsPullback (q n) (p' n) (D.p n) (r n))
    (hq_a : ∀ (n : ℕ) (g : G), (a' n g).hom ≫ q n = q n ≫ (a n g).hom)
    (hp'_inv : ∀ (n : ℕ) (g : G), (a' n g).hom ≫ p' n = p' n)
    (n : ℕ) :
    Function.Surjective (p' n).base ∧ IsClosedMap (p' n).base ∧
    (∀ x x' : X' n, (p' n).base x = (p' n).base x' → ∃ g : G, (a' n g).hom.base x = x') ∧
    (∀ O : (X' n).Opens, (∀ g : G, (a' n g).hom ⁻¹ᵁ O = O) → ∃ U' : (Y' n).Opens, (p' n) ⁻¹ᵁ U' = O) := by
  classical

  have hsurj : Surjective (p' n) := MorphismProperty.of_isPullback (P := @Surjective) (hsq n) (D.p_surjective n)
  haveI hfin : IsFinite (p' n) := MorphismProperty.of_isPullback (P := @IsFinite) (hsq n) (D.p_isFinite n)
  have hcl : IsClosedMap (p' n).base := (p' n).isClosedMap

  have horb : ∀ x x' : X' n, (p' n).base x = (p' n).base x' → ∃ g : G, (a' n g).hom.base x = x' := by
    intro x x' hxx
    let k₀ : CommRingCat := (Y' n).residueField ((p' n).base x)
    let k₁ : CommRingCat := (X' n).residueField x
    let k₂ : CommRingCat := (X' n).residueField x'
    let i₁ : k₀ ⟶ k₁ := (p' n).residueFieldMap x
    let i₂ : k₀ ⟶ k₂ := ((Y' n).residueFieldCongr hxx).hom ≫ (p' n).residueFieldMap x'
    letI alg₁ : Algebra k₀ k₁ := i₁.hom.toAlgebra
    letI alg₂ : Algebra k₀ k₂ := i₂.hom.toAlgebra
    haveI : Nontrivial (TensorProduct k₀ k₁ k₂) :=
      Algebra.TensorProduct.nontrivial_of_algebraMap_injective_of_isDomain k₀ k₁ k₂ i₁.hom.injective i₂.hom.injective
    obtain ⟨m, hm⟩ := Ideal.exists_maximal (TensorProduct k₀ k₁ k₂)
    letI : Field (TensorProduct k₀ k₁ k₂ ⧸ m) := Ideal.Quotient.field m
    let K : Type := AlgebraicClosure (TensorProduct k₀ k₁ k₂ ⧸ m)
    let j : TensorProduct k₀ k₁ k₂ →+* K := (algebraMap _ K).comp (Ideal.Quotient.mk m)
    let j₁ : k₁ →+* K := j.comp (Algebra.TensorProduct.includeLeft (R := k₀) (S := k₀) (A := k₁) (B := k₂)).toRingHom
    let j₂ : k₂ →+* K := j.comp (Algebra.TensorProduct.includeRight (R := k₀) (A := k₁) (B := k₂)).toRingHom
    have hj : j₁.comp i₁.hom = j₂.comp i₂.hom := by
      ext c
      show j (Algebra.TensorProduct.includeLeft (R := k₀) (S := k₀) (A := k₁) (B := k₂) (algebraMap k₀ k₁ c)) =
        j (Algebra.TensorProduct.includeRight (R := k₀) (A := k₁) (B := k₂) (algebraMap k₀ k₂ c))
      rw [AlgHom.commutes, AlgHom.commutes]

    let ξ₁ : Spec (CommRingCat.of K) ⟶ X' n := Spec.map (CommRingCat.ofHom j₁) ≫ (X' n).fromSpecResidueField x
    let ξ₂ : Spec (CommRingCat.of K) ⟶ X' n := Spec.map (CommRingCat.ofHom j₂) ≫ (X' n).fromSpecResidueField x'
    have hξp : ξ₁ ≫ p' n = ξ₂ ≫ p' n := by
      show (Spec.map (CommRingCat.ofHom j₁) ≫ (X' n).fromSpecResidueField x) ≫ p' n =
        (Spec.map (CommRingCat.ofHom j₂) ≫ (X' n).fromSpecResidueField x') ≫ p' n
      rw [Category.assoc, Category.assoc, ← Scheme.Hom.SpecMap_residueFieldMap_fromSpecResidueField,
        ← Scheme.Hom.SpecMap_residueFieldMap_fromSpecResidueField,
        ← (Y' n).residueFieldCongr_fromSpecResidueField hxx, ← Spec.map_comp_assoc, ← Spec.map_comp_assoc,
        ← Spec.map_comp_assoc]
      congr 2
      show i₁ ≫ CommRingCat.ofHom j₁ = (((Y' n).residueFieldCongr hxx).hom ≫ (p' n).residueFieldMap x') ≫ CommRingCat.ofHom j₂
      ext c
      exact congrArg (fun φ : (k₀ : Type) →+* K => φ c) hj
    have hw := (hsq n).w
    have hξY : (ξ₂ ≫ q n) ≫ D.p n = (ξ₁ ≫ q n) ≫ D.p n := by
      have h := congrArg (· ≫ r n) hξp
      simp only [Category.assoc] at h ⊢
      rw [hw, h]
    obtain ⟨g, hg⟩ := ((D.fib n K ((ξ₁ ≫ q n) ≫ D.p n)).2 (ξ₁ ≫ q n) (ξ₂ ≫ q n) rfl).mp hξY
    have hξ : ξ₁ ≫ (a' n g).hom = ξ₂ := by
      apply (hsq n).hom_ext
      · rw [Category.assoc, hq_a, ← Category.assoc, ← hg]
      · rw [Category.assoc, hp'_inv, hξp]
    refine ⟨g, ?_⟩
    have hb := congrArg (fun φ => φ.base (default : Spec (CommRingCat.of K))) hξ
    simp only [Scheme.Hom.comp_base, TopCat.comp_app] at hb
    have h1 : ξ₁.base default = x := by
      show ((X' n).fromSpecResidueField x).base ((Spec.map (CommRingCat.ofHom j₁)).base default) = x
      exact (X' n).fromSpecResidueField_apply x _
    have h2 : ξ₂.base default = x' := by
      show ((X' n).fromSpecResidueField x').base ((Spec.map (CommRingCat.ofHom j₂)).base default) = x'
      exact (X' n).fromSpecResidueField_apply x' _
    rw [h1, h2] at hb
    exact hb
  refine ⟨hsurj.surj, hcl, horb, ?_⟩

  intro O hO
  refine ⟨⟨((p' n).base '' (O : Set (X' n))ᶜ)ᶜ, (hcl _ (isClosed_compl_iff.2 O.2)).isOpen_compl⟩, ?_⟩
  ext z
  change (p' n).base z ∈ ((p' n).base '' (O : Set (X' n))ᶜ)ᶜ ↔ z ∈ O
  rw [Set.mem_compl_iff, Set.mem_image]
  constructor
  · intro hz
    by_contra hzO
    exact hz ⟨z, hzO, rfl⟩
  · rintro hz ⟨z', hz', e⟩
    obtain ⟨g, rfl⟩ := horb z z' e.symm
    apply hz'
    have : z ∈ (a' n g).hom ⁻¹ᵁ O := by rw [hO]; exact hz
    exact this
