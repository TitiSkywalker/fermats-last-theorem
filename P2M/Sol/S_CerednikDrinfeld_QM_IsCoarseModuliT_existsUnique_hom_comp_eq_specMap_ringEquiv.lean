import Definitions.Def_CerednikDrinfeld_QMCoarseModuli
import Mathlib.CategoryTheory.Groupoid.Discrete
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
namespace P2MW.S_CerednikDrinfeld_QM_IsCoarseModuliT_existsUnique_hom_comp_eq_specMap_ringEquiv

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian CerednikDrinfeld CerednikDrinfeld.QM
open scoped Quaternion

namespace GalCoarseT

theorem spec_comp_symm {K : Type} [CommRing K] (τ : K ≃+* K) :
    Spec.map (CommRingCat.ofHom (τ : K →+* K)) ≫ Spec.map (CommRingCat.ofHom (τ.symm : K →+* K)) = 𝟙 _ := by
  rw [← Spec.map_comp, ← CommRingCat.ofHom_comp]
  change Spec.map (CommRingCat.ofHom (τ.toRingHom.comp τ.symm.toRingHom)) = 𝟙 _
  rw [RingEquiv.toRingHom_comp_symm_toRingHom, CommRingCat.ofHom_id]
  exact Spec.map_id _

theorem spec_symm_comp {K : Type} [CommRing K] (τ : K ≃+* K) :
    Spec.map (CommRingCat.ofHom (τ.symm : K →+* K)) ≫ Spec.map (CommRingCat.ofHom (τ : K →+* K)) = 𝟙 _ := by
  have := spec_comp_symm τ.symm
  simpa using this

end GalCoarseT

open GalCoarseT in
theorem solution
    {a b : ℚ} (Λ : Submodule ℤ ℍ[ℚ, a, b]) (N ℓ : ℕ) {K : Type} [CommRing K]
    (𝒴 : Scheme.{0}) (g : 𝒴 ⟶ Spec (CommRingCat.of K))
    (ptT : ∀ (S : Type) [CommRing S] (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of K)),
      FakeEllipticCurve.WithExtraLevel Λ N ℓ S → SchemeHomOver s g)
    (hco : IsCoarseModuliT Λ N ℓ 𝒴 g ptT) (τ : K ≃+* K) :
    ∃! h : 𝒴 ⟶ 𝒴, h ≫ g = g ≫ Spec.map (CommRingCat.ofHom (τ : K →+* K)) ∧
      ∀ (S : Type) [CommRing S] (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of K))
        (u : FakeEllipticCurve.WithExtraLevel Λ N ℓ S),
        (ptT S (s ≫ Spec.map (CommRingCat.ofHom (τ : K →+* K))) u).1 = (ptT S s u).1 ≫ h := by
  classical
  set sτ := Spec.map (CommRingCat.ofHom (τ : K →+* K)) with hsτ
  set sτ' := Spec.map (CommRingCat.ofHom (τ.symm : K →+* K)) with hsτ'
  have h1 : sτ ≫ sτ' = 𝟙 _ := spec_comp_symm τ
  have h2 : sτ' ≫ sτ = 𝟙 _ := spec_symm_comp τ

  let pt' : ∀ (S : Type) [CommRing S] (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of K)),
      FakeEllipticCurve.WithExtraLevel Λ N ℓ S → SchemeHomOver s (g ≫ sτ') :=
    fun S _ s u => ⟨(ptT S (s ≫ sτ) u).1, by
      rw [← Category.assoc, (ptT S (s ≫ sτ) u).2, Category.assoc, h1, Category.comp_id]⟩
  have hiso : ∀ (S : Type) [CommRing S] (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of K))
      (u u' : FakeEllipticCurve.WithExtraLevel Λ N ℓ S),
      FakeEllipticCurve.WithExtraLevel.Iso u u' → pt' S s u = pt' S s u' := by
    intro S _ s u u' huu'
    apply Subtype.ext
    show (ptT S (s ≫ sτ) u).1 = (ptT S (s ≫ sτ) u').1
    rw [hco.ptT_iso S (s ≫ sτ) u u' huu']
  have hpb : ∀ (S S' : Type) [CommRing S] [CommRing S'] (φ : S →+* S')
      (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of K)) (s' : Spec (CommRingCat.of S') ⟶ Spec (CommRingCat.of K)),
      Spec.map (CommRingCat.ofHom φ) ≫ s = s' →
      ∀ (u : FakeEllipticCurve.WithExtraLevel Λ N ℓ S) (u' : FakeEllipticCurve.WithExtraLevel Λ N ℓ S'),
      FakeEllipticCurve.WithExtraLevel.IsPullback φ u u' → (pt' S' s' u').1 = Spec.map (CommRingCat.ofHom φ) ≫ (pt' S s u).1 := by
    intro S S' _ _ φ s s' hs u u' hpu
    show (ptT S' (s' ≫ sτ) u').1 = Spec.map (CommRingCat.ofHom φ) ≫ (ptT S (s ≫ sτ) u).1
    exact hco.ptT_pullback S S' φ (s ≫ sτ) (s' ≫ sτ) (by rw [← Category.assoc, hs]) u u' hpu
  obtain ⟨h, ⟨hhg, hhpt⟩, huniq⟩ := hco.univ 𝒴 (g ≫ sτ') pt' hiso hpb
  refine ⟨h, ⟨?_, ?_⟩, ?_⟩
  ·
    have := congrArg (· ≫ sτ) hhg
    simp only [Category.assoc, h2, Category.comp_id] at this
    exact this
  · intro S _ s u
    exact hhpt S s u
  ·
    intro h' ⟨hh'g, hh'pt⟩
    apply huniq
    refine ⟨?_, ?_⟩
    · rw [← Category.assoc, hh'g, Category.assoc, h1, Category.comp_id]
    · intro S _ s u
      exact hh'pt S s u
