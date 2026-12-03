import Definitions.Def_CerednikDrinfeld_MumfordGlue
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
import Mathlib.RingTheory.TotallySplit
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_MumfordGlue_locallyOfFiniteType_and_quasiCompact

set_option autoImplicit false

open scoped TensorProduct MatrixGroups
open CategoryTheory AlgebraicGeometry LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega

theorem solution
    {r : ℕ} [Fact r.Prime]
    (𝒪 : Type) [CommRing 𝒪] [IsDomain 𝒪] (hdvr : IsDiscreteValuationRing 𝒪)
    (π : 𝒪) (hπ : Irreducible π) (hres : Nat.card (𝒪 ⧸ Ideal.span {π}) = r)
    (K₀ : Type) [Field K₀] [Algebra 𝒪 K₀] [IsFractionRing 𝒪 K₀]
    (g₁ : Matrix.GeneralLinearGroup (Fin 2) K₀) (hg₁ : (g₁ : Matrix (Fin 2) (Fin 2) K₀) = Matrix.diagonal ![algebraMap 𝒪 K₀ π, 1])
    (N : Subgroup (PGL(2, K₀)))
    (Gl : MumfordGlue 𝒪 π K₀ r g₁ N)
    :
    ∀ n : ℕ, LocallyOfFiniteType (Gl.zb n) ∧ QuasiCompact (Gl.zb n) := by
  classical
  intro n

  let I : Ideal (chartERing 𝒪 π r) := Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1)}
  let J : Ideal 𝒪 := Ideal.span {π ^ (n + 1)}
  have hJI : J ≤ I.comap (algebraMap 𝒪 (chartERing 𝒪 π r)) := by
    rw [Ideal.span_singleton_le_iff_mem, Ideal.mem_comap, map_pow]
    exact Ideal.subset_span rfl
  let φ : 𝒪 ⧸ J →+* chartERing 𝒪 π r ⧸ I := Ideal.quotientMap I (algebraMap 𝒪 (chartERing 𝒪 π r)) hJI
  have hφmk : φ.comp (Ideal.Quotient.mk J) = algebraMap 𝒪 (chartERing 𝒪 π r ⧸ I) :=
    RingHom.ext fun o => by rw [RingHom.comp_apply]; exact Ideal.quotientMap_mk

  have hφft : φ.FiniteType := by
    letI : Algebra (𝒪 ⧸ J) (chartERing 𝒪 π r ⧸ I) := φ.toAlgebra
    haveI : IsScalarTower 𝒪 (𝒪 ⧸ J) (chartERing 𝒪 π r ⧸ I) :=
      IsScalarTower.of_algebraMap_eq (fun o => (congrArg (fun g : 𝒪 →+* _ => g o) hφmk).symm)
    haveI h0 : Algebra.FiniteType 𝒪 (edgeQuot 𝒪 π) :=
      (inferInstance : Algebra.FiniteType 𝒪 (MvPolynomial (Fin 2) 𝒪)).of_surjective (edgeQuot.mk 𝒪 π)
        Ideal.Quotient.mk_surjective
    haveI h1 : Algebra.FiniteType (edgeQuot 𝒪 π) (chartERing 𝒪 π r) := inferInstance
    haveI h2 : Algebra.FiniteType 𝒪 (chartERing 𝒪 π r) := h0.trans h1
    haveI h3 : Algebra.FiniteType 𝒪 (chartERing 𝒪 π r ⧸ I) :=
      h2.of_surjective (Ideal.Quotient.mkₐ 𝒪 I) Ideal.Quotient.mk_surjective
    exact Algebra.FiniteType.of_restrictScalars_finiteType 𝒪 (𝒪 ⧸ J) (chartERing 𝒪 π r ⧸ I)

  have hζ : ∀ h : Matrix.GeneralLinearGroup (Fin 2) K₀, Gl.ζ h n ≫ Gl.zb n = Spec.map (CommRingCat.ofHom φ) := by
    intro h
    haveI : IsClosedImmersion (Spec.map (CommRingCat.ofHom (algebraMap 𝒪 (𝒪 ⧸ J)))) :=
      IsClosedImmersion.spec_of_surjective _ Ideal.Quotient.mk_surjective
    rw [← cancel_mono (Spec.map (CommRingCat.ofHom (algebraMap 𝒪 (𝒪 ⧸ J)))), Category.assoc, Gl.ζ_over h n,
      ← Spec.map_comp, ← CommRingCat.ofHom_comp]
    congr 2
  obtain ⟨S, hS⟩ := Gl.ζ_cover n
  refine ⟨?_, ?_⟩
  ·
    let 𝒰 : (Gl.Z n).OpenCover := Scheme.Cover.mkOfCovers (S : Set (Matrix.GeneralLinearGroup (Fin 2) K₀))
      (fun _ => Spec (CommRingCat.of (chartERing 𝒪 π r ⧸ I))) (fun h => Gl.ζ h.1 n)
      (fun z => by obtain ⟨h, hh, y, hy⟩ := hS z; exact ⟨⟨h, hh⟩, y, hy⟩) (fun h => Gl.ζ_isOpenImmersion h.1 n)
    refine IsZariskiLocalAtSource.of_openCover (P := @LocallyOfFiniteType) 𝒰 (fun h => ?_)
    show LocallyOfFiniteType (Gl.ζ h.1 n ≫ Gl.zb n)
    rw [hζ, HasRingHomProperty.Spec_iff (P := @LocallyOfFiniteType)]
    exact hφft
  ·
    haveI : CompactSpace (Gl.Z n) := by
      refine ⟨?_⟩
      have : (Set.univ : Set (Gl.Z n)) ⊆ ⋃ h ∈ (S : Set (Matrix.GeneralLinearGroup (Fin 2) K₀)), Set.range (Gl.ζ h n).base := by
        intro z _
        obtain ⟨h, hh, hz⟩ := hS z
        exact Set.mem_biUnion hh hz
      have hc : ∀ h : Matrix.GeneralLinearGroup (Fin 2) K₀, IsCompact (Set.range (Gl.ζ h n).base) := fun h =>
        @isCompact_range _ _ _ _ (PrimeSpectrum.compactSpace : CompactSpace (PrimeSpectrum (chartERing 𝒪 π r ⧸ I))) _
          (Gl.ζ h n).base.hom.continuous
      exact (S.finite_toSet.isCompact_biUnion fun h _ => hc h).of_isClosed_subset isClosed_univ this
    exact (HasAffineProperty.iff_of_isAffine (P := @QuasiCompact)).mpr ‹_›
