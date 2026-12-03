import Definitions.Def_CerednikDrinfeld_SchemeNilpPoints
import Mathlib.AlgebraicGeometry.Gluing
import Mathlib.Order.SuccPred.Tree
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
namespace P2MW.S_AlgebraicGeometry_Scheme_nilpPoints_forall_isNoetherianRing_eq_of_forall_eq_of_forall_isIdempotentElem

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry CerednikDrinfeld.FormalOmega Topology TopologicalSpace

namespace P2mExtend

theorem isOpen_connectedComponent_of_noetherianSpace {α : Type} [TopologicalSpace α] [NoetherianSpace α]
    (x : α) : IsOpen (connectedComponent x) := by
  classical
  have hfin : (irreducibleComponents α).Finite := NoetherianSpace.finite_irreducibleComponents
  have hcl : IsClosed (⋃ Z ∈ {Z ∈ irreducibleComponents α | ¬ Z ⊆ connectedComponent x}, Z) :=
    (hfin.subset (Set.sep_subset _ _)).isClosed_biUnion
      fun Z hZ => isClosed_of_mem_irreducibleComponents Z hZ.1
  have heq : (connectedComponent x)ᶜ = ⋃ Z ∈ {Z ∈ irreducibleComponents α | ¬ Z ⊆ connectedComponent x}, Z := by
    ext y
    simp only [Set.mem_compl_iff, Set.mem_iUnion, Set.mem_setOf_eq, exists_prop]
    constructor
    · intro hy
      exact ⟨irreducibleComponent y, ⟨irreducibleComponent_mem_irreducibleComponents y,
        fun h => hy (h mem_irreducibleComponent)⟩, mem_irreducibleComponent⟩
    · rintro ⟨Z, ⟨hZ, hZC⟩, hyZ⟩ hyC
      apply hZC
      rw [connectedComponent_eq hyC]
      exact hZ.1.2.isPreconnected.subset_connectedComponent hyZ
  rw [← isClosed_compl_iff, heq]
  exact hcl

theorem isIdempotentElem_eq_zero_or_one_of_preconnectedSpace {S : Type} [CommRing S]
    [PreconnectedSpace (PrimeSpectrum S)] (f : S) (hf : IsIdempotentElem f) : f = 0 ∨ f = 1 := by
  have key : ∀ g : S, IsIdempotentElem g → (PrimeSpectrum.basicOpen g : Set (PrimeSpectrum S)) = ∅ → g = 0 := by
    intro g hg h
    have hbot : PrimeSpectrum.basicOpen g = ⊥ := TopologicalSpace.Opens.ext (by simpa using h)
    obtain ⟨n, hn⟩ := (PrimeSpectrum.basicOpen_eq_bot_iff g).mp hbot
    cases n with
    | zero =>
      rw [pow_zero] at hn
      rw [← mul_one g, hn, mul_zero]
    | succ n => rw [← hg.pow_succ_eq n, hn]
  have hclopen : IsClopen (PrimeSpectrum.basicOpen f : Set (PrimeSpectrum S)) :=
    PrimeSpectrum.isClopen_iff.mpr ⟨f, hf, rfl⟩
  rcases isClopen_iff.mp hclopen with h | h
  · exact Or.inl (key f hf h)
  · right
    have h1 : (PrimeSpectrum.basicOpen (1 - f) : Set (PrimeSpectrum S)) = ∅ := by
      rw [← PrimeSpectrum.zeroLocus_eq_basicOpen_of_isIdempotentElem f hf]
      exact Set.compl_univ_iff.mp (by rw [← PrimeSpectrum.basicOpen_eq_zeroLocus_compl]; exact h)
    have := key (1 - f) hf.one_sub h1
    exact (sub_eq_zero.mp this).symm

theorem exists_idempotent_basicOpen_localization_connected {B : Type} [CommRing B] [IsNoetherianRing B]
    (p : PrimeSpectrum B) :
    ∃ e : B, IsIdempotentElem e ∧ p ∈ PrimeSpectrum.basicOpen e ∧
      ∀ f : Localization.Away e, IsIdempotentElem f → f = 0 ∨ f = 1 := by
  obtain ⟨e, he, hC⟩ := PrimeSpectrum.isClopen_iff.mp
    ⟨isClosed_connectedComponent, isOpen_connectedComponent_of_noetherianSpace p⟩
  refine ⟨e, he, ?_, ?_⟩
  · have : p ∈ connectedComponent p := mem_connectedComponent
    rw [hC] at this
    exact this
  · have hemb := PrimeSpectrum.localization_away_isOpenEmbedding (Localization.Away e) e
    have hrange : Set.range (PrimeSpectrum.comap (algebraMap B (Localization.Away e))) = connectedComponent p := by
      rw [PrimeSpectrum.localization_away_comap_range (Localization.Away e) e, hC]
    haveI : PreconnectedSpace (PrimeSpectrum (Localization.Away e)) := ⟨by
      rw [← hemb.isInducing.isPreconnected_image, Set.image_univ, hrange]
      exact isPreconnected_connectedComponent⟩
    exact isIdempotentElem_eq_zero_or_one_of_preconnectedSpace

end P2mExtend

theorem solution
    {𝒪 : Type} [CommRing 𝒪] (π : 𝒪) (F : AlgFunctor 𝒪)
    {N : Scheme.{0}} (fN : N ⟶ Spec (CommRingCat.of 𝒪))
    (u₁ u₂ : ∀ (B : Type) [CommRing B] [IsNoetherianRing B] [Algebra 𝒪 B], IsNilpotent (algebraMap 𝒪 B π) → F.obj B → (Scheme.nilpPoints fN).obj B)
    (hu₁ : ∀ (B : Type) [CommRing B] [IsNoetherianRing B] [Algebra 𝒪 B] (B' : Type) [CommRing B'] [IsNoetherianRing B'] [Algebra 𝒪 B']
      (hB : IsNilpotent (algebraMap 𝒪 B π)) (hB' : IsNilpotent (algebraMap 𝒪 B' π)) (φ : B →ₐ[𝒪] B') (x : F.obj B),
      u₁ B' hB' (F.map φ x) = (Scheme.nilpPoints fN).map φ (u₁ B hB x))
    (hu₂ : ∀ (B : Type) [CommRing B] [IsNoetherianRing B] [Algebra 𝒪 B] (B' : Type) [CommRing B'] [IsNoetherianRing B'] [Algebra 𝒪 B']
      (hB : IsNilpotent (algebraMap 𝒪 B π)) (hB' : IsNilpotent (algebraMap 𝒪 B' π)) (φ : B →ₐ[𝒪] B') (x : F.obj B),
      u₂ B' hB' (F.map φ x) = (Scheme.nilpPoints fN).map φ (u₂ B hB x))
    (heq : ∀ (B : Type) [CommRing B] [IsNoetherianRing B] [Algebra 𝒪 B] (hB : IsNilpotent (algebraMap 𝒪 B π)),
      (∀ e : B, IsIdempotentElem e → e = 0 ∨ e = 1) → ∀ x : F.obj B, u₁ B hB x = u₂ B hB x) :
    ∀ (B : Type) [CommRing B] [IsNoetherianRing B] [Algebra 𝒪 B] (hB : IsNilpotent (algebraMap 𝒪 B π)) (x : F.obj B),
      u₁ B hB x = u₂ B hB x := by
  intro B _ _ _ hB x
  classical
  apply Subtype.ext
  choose e he hpe hconn using
    fun p : PrimeSpectrum B => P2mExtend.exists_idempotent_basicOpen_localization_connected p
  let 𝒰 : (Spec (CommRingCat.of B)).OpenCover :=
    { I₀ := PrimeSpectrum B
      X := fun p => Spec (CommRingCat.of (Localization.Away (e p)))
      f := fun p => Spec.map (CommRingCat.ofHom (algebraMap B (Localization.Away (e p))))
      mem₀ := by
        rw [Scheme.presieve₀_mem_precoverage_iff]
        refine ⟨fun p => ⟨p, ?_⟩, fun p => inferInstance⟩
        have := PrimeSpectrum.localization_away_comap_range (Localization.Away (e p)) (e p)
        exact (eq_iff_iff.mp congr(p ∈ $this)).mpr (hpe p) }
  refine 𝒰.hom_ext _ _ fun p => ?_
  change Spec.map (CommRingCat.ofHom (algebraMap B (Localization.Away (e p)))) ≫ (u₁ B hB x).1 =
    Spec.map (CommRingCat.ofHom (algebraMap B (Localization.Away (e p)))) ≫ (u₂ B hB x).1
  have hS : IsNilpotent (algebraMap 𝒪 (Localization.Away (e p)) π) := by
    rw [IsScalarTower.algebraMap_apply 𝒪 B (Localization.Away (e p))]
    exact hB.map _
  have h1 := congrArg Subtype.val
    (hu₁ B (Localization.Away (e p)) hB hS (IsScalarTower.toAlgHom 𝒪 B (Localization.Away (e p))) x)
  have h2 := congrArg Subtype.val
    (hu₂ B (Localization.Away (e p)) hB hS (IsScalarTower.toAlgHom 𝒪 B (Localization.Away (e p))) x)
  have h3 := congrArg Subtype.val (heq (Localization.Away (e p)) hS (hconn p)
    (F.map (IsScalarTower.toAlgHom 𝒪 B (Localization.Away (e p))) x))
  simp only [Scheme.nilpPoints_map_val] at h1 h2
  have hφ : (IsScalarTower.toAlgHom 𝒪 B (Localization.Away (e p))).toRingHom =
      algebraMap B (Localization.Away (e p)) := rfl
  rw [hφ] at h1 h2
  rw [← h1, ← h2, h3]
