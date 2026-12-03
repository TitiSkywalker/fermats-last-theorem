import Mathlib
import Definitions.Def_ModularCurve_DRModelPackageCrossingFrame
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
namespace P2MW.S_ModularCurve_DRModelPackage_residue_baseGerm_surjective_and_isClosed_crossingPt

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry ModularCurve ModularCurve.DRModelPackage

universe u

noncomputable section

namespace CrossRat

theorem residue_germ_surjective_of_field (K : Type u) [Field K] (pt : Spec (CommRingCat.of K)) :
    Function.Surjective fun k : K => IsLocalRing.residue ((Spec (CommRingCat.of K)).presheaf.stalk pt)
      ((Spec (CommRingCat.of K)).presheaf.germ ⊤ pt trivial ((Scheme.ΓSpecIso (CommRingCat.of K)).inv k)) := by
  letI : Algebra (CommRingCat.of K) ((Spec (CommRingCat.of K)).presheaf.stalk pt) :=
    StructureSheaf.stalkAlgebra (CommRingCat.of K) pt
  haveI : IsLocalization.AtPrime ((Spec (CommRingCat.of K)).presheaf.stalk pt) pt.asIdeal :=
    StructureSheaf.IsLocalization.to_stalk (CommRingCat.of K) pt
  have hpt : pt.asIdeal = ⊥ := by
    haveI : pt.asIdeal.IsPrime := pt.isPrime
    exact Ideal.eq_bot_of_prime _
  have hbij : Function.Bijective (algebraMap (CommRingCat.of K) ((Spec (CommRingCat.of K)).presheaf.stalk pt)) := by
    refine IsField.localization_map_bijective (M := pt.asIdeal.primeCompl) ?_ (Field.toIsField K)
    intro h0
    exact h0 (by rw [hpt]; exact Ideal.zero_mem _)
  intro z
  obtain ⟨w, rfl⟩ := Ideal.Quotient.mk_surjective z
  obtain ⟨k, rfl⟩ := hbij.2 w
  exact ⟨k, rfl⟩

theorem residue_germ_surjective_and_isClosed {O : Type u} [CommRing O] [IsLocalRing O] {X : Scheme.{u}}
    (π : X ⟶ Spec (CommRingCat.of O))
    (s : Spec (CommRingCat.of (IsLocalRing.ResidueField O)) ⟶ X)
    (hs : s ≫ π = Spec.map (CommRingCat.ofHom (IsLocalRing.residue O))) :
    (Function.Surjective fun o : O => IsLocalRing.residue (X.presheaf.stalk (s.base (IsLocalRing.closedPoint _)))
      (X.presheaf.germ ⊤ (s.base (IsLocalRing.closedPoint _)) trivial (π.appTop ((Scheme.ΓSpecIso (CommRingCat.of O)).inv o)))) ∧
    IsClosed ({s.base (IsLocalRing.closedPoint (IsLocalRing.ResidueField O))} : Set X) := by
  set k₀ := IsLocalRing.ResidueField O
  set pt : Spec (CommRingCat.of k₀) := IsLocalRing.closedPoint k₀
  set x := s.base pt
  constructor
  · intro z

    let w := s.residueFieldMap pt z
    obtain ⟨k, hk⟩ := residue_germ_surjective_of_field k₀ pt w
    obtain ⟨o, rfl⟩ := Ideal.Quotient.mk_surjective k
    refine ⟨o, (s.residueFieldMap pt).hom.injective ?_⟩
    change (X.residue x ≫ s.residueFieldMap pt) (X.presheaf.germ ⊤ x trivial (π.appTop _)) = w
    rw [Scheme.residue_residueFieldMap, CommRingCat.comp_apply, Scheme.Hom.germ_stalkMap_apply]
    rw [← hk]
    change IsLocalRing.residue _ _ = IsLocalRing.residue _ _
    congr 2
    change (s.appTop (π.appTop ((Scheme.ΓSpecIso (CommRingCat.of O)).inv o))) =
      (Scheme.ΓSpecIso (CommRingCat.of k₀)).inv (IsLocalRing.residue O o)
    rw [← CommRingCat.comp_apply _ s.appTop, ← Scheme.Hom.comp_appTop, hs]
    exact (congrArg (fun φ => φ.hom o) (Scheme.ΓSpecIso_inv_naturality (CommRingCat.ofHom (IsLocalRing.residue O)))).symm
  ·
    haveI : IsClosedImmersion (Spec.map (CommRingCat.ofHom (IsLocalRing.residue O))) :=
      IsClosedImmersion.spec_of_surjective _ Ideal.Quotient.mk_surjective
    let s' := pullback.lift s (𝟙 _) (by rw [hs, Category.id_comp])
    have hsec : s' ≫ pullback.snd π (Spec.map (CommRingCat.ofHom (IsLocalRing.residue O))) = 𝟙 _ := pullback.lift_snd _ _ _
    haveI : IsClosedImmersion s' := isClosedImmersion_of_comp_eq_id _ s' hsec
    haveI : IsClosedImmersion (pullback.fst π (Spec.map (CommRingCat.ofHom (IsLocalRing.residue O)))) :=
      MorphismProperty.pullback_fst _ _ inferInstance
    have hs' : s = s' ≫ pullback.fst _ _ := (pullback.lift_fst _ _ _).symm
    haveI : IsClosedImmersion s := by rw [hs']; infer_instance
    have hrange : Set.range s.base = {x} := by
      ext y
      simp only [Set.mem_range, Set.mem_singleton_iff]
      constructor
      · rintro ⟨q, rfl⟩
        rw [Subsingleton.elim q pt]
      · rintro rfl; exact ⟨pt, rfl⟩
    rw [← hrange]
    exact s.isClosedEmbedding.isClosed_range

end CrossRat

end

theorem solution
    (p : ℕ) [Fact p.Prime] (hp : 5 ≤ p) (𝔛 : DRModelPackage p)
    (O : Type) [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    (hϖ : IsLocalRing.maximalIdeal O = Ideal.span {((p : ℕ) : O)})
    (κ : Type) [Field κ] [CharP κ p] [IsAlgClosed κ] (toκ : O →+* κ)
    (n : ↥(pullback (𝔛.compInf κ) (𝔛.compZero κ)))
    (hinf : 𝔛.ξinf O κ toκ ⤳ 𝔛.crossingPt O κ toκ n) (hzero : 𝔛.ξzero O κ toκ ⤳ 𝔛.crossingPt O κ toκ n)
    (hrat : ∃ s : Spec (CommRingCat.of (IsLocalRing.ResidueField O)) ⟶
        pullback (DRModel.toBase p) (Spec.map (CommRingCat.ofHom (algebraMap ℤ O))),
      s ≫ pullback.snd _ _ = Spec.map (CommRingCat.ofHom (IsLocalRing.residue O)) ∧
      s.base (IsLocalRing.closedPoint (IsLocalRing.ResidueField O)) = 𝔛.crossingPt O κ toκ n) :
    (Function.Surjective fun o : O => IsLocalRing.residue ((baseChangeO p O).presheaf.stalk (𝔛.crossingPt O κ toκ n))
      (baseGerm O (𝔛.crossingPt O κ toκ n) o)) ∧
    IsClosed ({𝔛.crossingPt O κ toκ n} : Set ↥(baseChangeO p O)) := by
  obtain ⟨s, hs1, hs2⟩ := hrat
  rw [← hs2]
  exact CrossRat.residue_germ_surjective_and_isClosed (baseChangeO.toBase p O) s hs1
