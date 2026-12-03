import Definitions.Def_CerednikDrinfeld_QMCoarseModuli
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
namespace P2MW.S_CerednikDrinfeld_QM_IsCoarseModuliT_exists_hom_pullback_bijective_points

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian CerednikDrinfeld CerednikDrinfeld.QM
open scoped Quaternion

theorem solution
    {a b : ℚ} (Λ : Submodule ℤ ℍ[ℚ, a, b]) (N ℓ : ℕ)
    {B₀ B₁ : Type} [CommRing B₀] [CommRing B₁] (ι : Spec (CommRingCat.of B₁) ⟶ Spec (CommRingCat.of B₀))

    (𝒴 : Scheme.{0}) (g : 𝒴 ⟶ Spec (CommRingCat.of B₀))
    (ptT : ∀ (S : Type) [CommRing S] (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of B₀)),
      FakeEllipticCurve.WithExtraLevel Λ N ℓ S → SchemeHomOver s g)
    (ptT_iso : ∀ (S : Type) [CommRing S] (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of B₀))
      (u u' : FakeEllipticCurve.WithExtraLevel Λ N ℓ S), FakeEllipticCurve.WithExtraLevel.Iso u u' → ptT S s u = ptT S s u')
    (ptT_pullback : ∀ (S S' : Type) [CommRing S] [CommRing S'] (φ : S →+* S')
      (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of B₀)) (s' : Spec (CommRingCat.of S') ⟶ Spec (CommRingCat.of B₀)),
      Spec.map (CommRingCat.ofHom φ) ≫ s = s' →
      ∀ (u : FakeEllipticCurve.WithExtraLevel Λ N ℓ S) (u' : FakeEllipticCurve.WithExtraLevel Λ N ℓ S'),
      FakeEllipticCurve.WithExtraLevel.IsPullback φ u u' → (ptT S' s' u').1 = Spec.map (CommRingCat.ofHom φ) ≫ (ptT S s u).1)
    (ptT_surjective : ∀ (k : Type) [Field k] [IsAlgClosed k] (s : Spec (CommRingCat.of k) ⟶ Spec (CommRingCat.of B₀))
      (y : SchemeHomOver s g), ∃ u : FakeEllipticCurve.WithExtraLevel Λ N ℓ k, ptT k s u = y)
    (ptT_injective : ∀ (k : Type) [Field k] [IsAlgClosed k] (s : Spec (CommRingCat.of k) ⟶ Spec (CommRingCat.of B₀))
      (u u' : FakeEllipticCurve.WithExtraLevel Λ N ℓ k), ptT k s u = ptT k s u' → FakeEllipticCurve.WithExtraLevel.Iso u u')

    (Y : Scheme.{0}) (πY : Y ⟶ Spec (CommRingCat.of B₁))
    (ptY : ∀ (S : Type) [CommRing S] (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of B₁)),
      FakeEllipticCurve.WithExtraLevel Λ N ℓ S → SchemeHomOver s πY)
    (hY : IsCoarseModuliT Λ N ℓ Y πY ptY) :
    ∃ h : Y ⟶ pullback g ι,
      h ≫ pullback.snd g ι = πY ∧
      (∀ (S : Type) [CommRing S] (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of B₁))
        (u : FakeEllipticCurve.WithExtraLevel Λ N ℓ S), (ptY S s u).1 ≫ h ≫ pullback.fst g ι = (ptT S (s ≫ ι) u).1) ∧
      (∀ h' : Y ⟶ pullback g ι, h' ≫ pullback.snd g ι = πY →
        (∀ (S : Type) [CommRing S] (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of B₁))
          (u : FakeEllipticCurve.WithExtraLevel Λ N ℓ S), (ptY S s u).1 ≫ h' ≫ pullback.fst g ι = (ptT S (s ≫ ι) u).1) →
        h' = h) ∧
      (∀ (k : Type) [Field k] [IsAlgClosed k] (s : Spec (CommRingCat.of k) ⟶ Spec (CommRingCat.of B₁))
        (P P' : SchemeHomOver s πY), P.1 ≫ h = P'.1 ≫ h → P = P') ∧
      (∀ (k : Type) [Field k] [IsAlgClosed k] (s : Spec (CommRingCat.of k) ⟶ Spec (CommRingCat.of B₁))
        (Q : SchemeHomOver s (pullback.snd g ι)), ∃ P : SchemeHomOver s πY, P.1 ≫ h = Q.1) := by

  let pt' : ∀ (S : Type) [CommRing S] (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of B₁)),
      FakeEllipticCurve.WithExtraLevel Λ N ℓ S → SchemeHomOver s (pullback.snd g ι) :=
    fun S _ s u => ⟨pullback.lift (ptT S (s ≫ ι) u).1 s (by rw [(ptT S (s ≫ ι) u).2]), pullback.lift_snd _ _ _⟩
  have hpt'fst : ∀ (S : Type) [CommRing S] (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of B₁))
      (u : FakeEllipticCurve.WithExtraLevel Λ N ℓ S), (pt' S s u).1 ≫ pullback.fst g ι = (ptT S (s ≫ ι) u).1 :=
    fun S _ s u => pullback.lift_fst _ _ _

  have hi : ∀ (S : Type) [CommRing S] (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of B₁))
      (u u' : FakeEllipticCurve.WithExtraLevel Λ N ℓ S), FakeEllipticCurve.WithExtraLevel.Iso u u' → pt' S s u = pt' S s u' := by
    intro S _ s u u' e
    apply Subtype.ext
    apply pullback.hom_ext
    · rw [hpt'fst, hpt'fst, ptT_iso S (s ≫ ι) u u' e]
    · rw [(pt' S s u).2, (pt' S s u').2]

  have hb : ∀ (S S' : Type) [CommRing S] [CommRing S'] (ψ : S →+* S')
      (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of B₁)) (s' : Spec (CommRingCat.of S') ⟶ Spec (CommRingCat.of B₁)),
      Spec.map (CommRingCat.ofHom ψ) ≫ s = s' →
      ∀ (u : FakeEllipticCurve.WithExtraLevel Λ N ℓ S) (u' : FakeEllipticCurve.WithExtraLevel Λ N ℓ S'), FakeEllipticCurve.WithExtraLevel.IsPullback ψ u u' →
        (pt' S' s' u').1 = Spec.map (CommRingCat.ofHom ψ) ≫ (pt' S s u).1 := by
    intro S S' _ _ ψ s s' hs u u' hp
    apply pullback.hom_ext
    · rw [Category.assoc, hpt'fst, hpt'fst]
      exact ptT_pullback S S' ψ (s ≫ ι) (s' ≫ ι) (by rw [← Category.assoc, hs]) u u' hp
    · rw [Category.assoc, (pt' S s u).2, (pt' S' s' u').2, hs]

  obtain ⟨h, ⟨hh, hhpt⟩, huniq⟩ := hY.univ (pullback g ι) (pullback.snd g ι) pt' hi hb
  refine ⟨h, hh, ?_, ?_, ?_, ?_⟩
  · intro S _ s u
    rw [← Category.assoc, ← hhpt S s u, hpt'fst]
  · intro h' hh' hh'pt
    refine huniq h' ⟨hh', fun S _ s u => ?_⟩
    apply pullback.hom_ext
    · rw [hpt'fst, Category.assoc, hh'pt S s u]
    · rw [(pt' S s u).2, Category.assoc, hh', (ptY S s u).2]
  ·
    intro k _ _ s P P' hPP'
    obtain ⟨u, hu⟩ := hY.ptT_surjective k s P
    obtain ⟨u', hu'⟩ := hY.ptT_surjective k s P'
    have key : ptT k (s ≫ ι) u = ptT k (s ≫ ι) u' := by
      apply Subtype.ext
      rw [← hpt'fst, ← hpt'fst, hhpt k s u, hhpt k s u', hu, hu', hPP']
    have e : FakeEllipticCurve.WithExtraLevel.Iso u u' := ptT_injective k (s ≫ ι) u u' key
    rw [← hu, ← hu']
    exact hY.ptT_iso k s u u' e
  ·
    intro k _ _ s Q
    obtain ⟨u, hu⟩ := ptT_surjective k (s ≫ ι)
      ⟨Q.1 ≫ pullback.fst g ι, by rw [Category.assoc, pullback.condition, ← Category.assoc, Q.2]⟩
    refine ⟨ptY k s u, ?_⟩
    apply pullback.hom_ext
    · rw [← hhpt k s u, hpt'fst, hu]
    · rw [Category.assoc, hh, (ptY k s u).2, Q.2]
