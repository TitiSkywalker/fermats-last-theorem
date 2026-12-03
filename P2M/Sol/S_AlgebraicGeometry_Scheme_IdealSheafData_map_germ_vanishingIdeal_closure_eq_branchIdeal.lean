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
namespace P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_map_germ_vanishingIdeal_closure_eq_branchIdeal

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

namespace GermVan

variable {X : Scheme.{u}}

theorem vanishingIdeal_closure_ideal_eq (U : X.affineOpens) (ξ : X) (hξ : ξ ∈ (U : X.Opens)) :
    (Scheme.IdealSheafData.vanishingIdeal ⟨closure ({ξ} : Set X), isClosed_closure⟩).ideal U =
      (U.2.primeIdealOf ⟨ξ, hξ⟩).asIdeal := by
  have hU : IsAffineOpen (U : X.Opens) := U.2
  rw [Scheme.IdealSheafData.vanishingIdeal_ideal]

  have hpre : ⇑hU.fromSpec ⁻¹' closure ({ξ} : Set X) = closure {hU.primeIdealOf ⟨ξ, hξ⟩} := by
    rw [hU.fromSpec.isOpenEmbedding.isOpenMap.preimage_closure_eq_closure_preimage hU.fromSpec.continuous]
    congr 1
    ext q
    simp only [Set.mem_preimage, Set.mem_singleton_iff]
    constructor
    · intro hq
      apply hU.fromSpec.isOpenEmbedding.injective
      rw [hq, IsAffineOpen.fromSpec_primeIdealOf]
    · rintro rfl
      exact hU.fromSpec_primeIdealOf ⟨ξ, hξ⟩
  refine (congrArg PrimeSpectrum.vanishingIdeal hpre).trans ?_
  rw [← PrimeSpectrum.zeroLocus_vanishingIdeal_eq_closure, PrimeSpectrum.vanishingIdeal_singleton,
    PrimeSpectrum.vanishingIdeal_zeroLocus_eq_radical]
  exact (hU.primeIdealOf ⟨ξ, hξ⟩).isPrime.radical

theorem map_germ_vanishingIdeal_closure_eq_branchIdeal {ξ x : X} (h : ξ ⤳ x) (U : X.affineOpens) (hx : x ∈ (U : X.Opens)) :
    Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom
        ((Scheme.IdealSheafData.vanishingIdeal ⟨closure ({ξ} : Set X), isClosed_closure⟩).ideal U) =
      Scheme.branchIdeal h := by
  classical
  have hU : IsAffineOpen (U : X.Opens) := U.2
  have hξ : ξ ∈ (U : X.Opens) := h.mem_open U.1.isOpen hx
  rw [vanishingIdeal_closure_ideal_eq U ξ hξ]

  letI algx := X.presheaf.algebra_section_stalk (⟨x, hx⟩ : (U : X.Opens))
  haveI locx := hU.isLocalization_stalk ⟨x, hx⟩

  let R := Γ(X, (U : X.Opens))
  let 𝔮 := hU.primeIdealOf ⟨ξ, hξ⟩
  let S := (X.presheaf.stalkSpecializes h).hom

  have hS : ∀ a : R, S ((X.presheaf.germ (U : X.Opens) x hx).hom a) = (X.presheaf.germ (U : X.Opens) ξ hξ).hom a := by
    intro a
    exact TopCat.Presheaf.germ_stalkSpecializes_apply X.presheaf hx h a

  have hmem : ∀ a : R, (X.presheaf.germ (U : X.Opens) ξ hξ).hom a ∈ IsLocalRing.maximalIdeal (X.presheaf.stalk ξ) ↔
      a ∈ 𝔮.asIdeal := by
    intro a
    letI algξ := X.presheaf.algebra_section_stalk (⟨ξ, hξ⟩ : (U : X.Opens))
    haveI locξ := hU.isLocalization_stalk ⟨ξ, hξ⟩
    exact IsLocalization.AtPrime.to_map_mem_maximal_iff (X.presheaf.stalk ξ) 𝔮.asIdeal a
  apply le_antisymm
  ·
    rw [Ideal.map_le_iff_le_comap]
    intro a ha
    rw [Ideal.mem_comap, Scheme.mem_branchIdeal_iff]
    change S ((X.presheaf.germ (U : X.Opens) x hx).hom a) ∈ _
    rw [hS]
    exact (hmem a).mpr ha
  ·
    intro s hs
    rw [Scheme.mem_branchIdeal_iff] at hs
    obtain ⟨⟨a, t⟩, hat⟩ := IsLocalization.mk'_surjective (hU.primeIdealOf ⟨x, hx⟩).asIdeal.primeCompl s
    simp only at hat
    subst hat

    have hxt : x ∈ X.basicOpen (t : R) := by
      rw [X.mem_basicOpen (t : R) x hx]
      exact IsLocalization.map_units (M := (hU.primeIdealOf ⟨x, hx⟩).asIdeal.primeCompl) (X.presheaf.stalk x) t
    have hξt : ξ ∈ X.basicOpen (t : R) := h.mem_open (X.basicOpen (t : R)).isOpen hxt
    have hunit : IsUnit ((X.presheaf.germ (U : X.Opens) ξ hξ).hom (t : R)) := (X.mem_basicOpen (t : R) ξ hξ).mp hξt

    have hspec : S (IsLocalization.mk' (X.presheaf.stalk x) a t) * (X.presheaf.germ (U : X.Opens) ξ hξ).hom (t : R) =
        (X.presheaf.germ (U : X.Opens) ξ hξ).hom a := by
      rw [← hS (t : R), ← map_mul]
      change S (IsLocalization.mk' (X.presheaf.stalk x) a t * algebraMap R (X.presheaf.stalk x) (t : R)) = _
      rw [IsLocalization.mk'_spec, ← hS a]
      rfl
    have ha : a ∈ 𝔮.asIdeal := by
      rw [← hmem a, ← hspec]
      exact Ideal.mul_mem_right _ _ hs
    rw [IsLocalization.mk'_eq_mul_mk'_one]
    exact Ideal.mul_mem_right _ _ (Ideal.mem_map_of_mem _ ha)

end GermVan

theorem solution
    {X : Scheme.{u}} {ξ x : X} (h : ξ ⤳ x) (U : X.affineOpens) (hx : x ∈ (U : X.Opens)) :
    Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom
        ((Scheme.IdealSheafData.vanishingIdeal ⟨closure {ξ}, isClosed_closure⟩).ideal U) =
      Scheme.branchIdeal h :=
  GermVan.map_germ_vanishingIdeal_closure_eq_branchIdeal h U hx
