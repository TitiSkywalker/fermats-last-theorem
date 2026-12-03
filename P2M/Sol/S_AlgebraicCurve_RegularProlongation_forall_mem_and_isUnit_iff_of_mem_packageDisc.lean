import Definitions.Def_AlgebraicCurve_PlaceEvaluation
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.RingHom.Smooth
import Mathlib.RingTheory.RingHom.Unramified
import Definitions.Def_AlgebraicCurve_ConstantReduction
import Definitions.Def_AlgebraicCurve_RegularProlongation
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
namespace P2MW.S_AlgebraicCurve_RegularProlongation_forall_mem_and_isUnit_iff_of_mem_packageDisc

set_option autoImplicit false

open AlgebraicCurve IsLocalRing CategoryTheory AlgebraicGeometry

theorem solution
    {L : Type} [Field L] [IsAlgClosed L] (A : ValuationSubring L)
    {F : Type} [Field F] [Algebra L F]
    {Fbar : Type} [Field Fbar] [Algebra (ResidueField ↥A) Fbar]
    (R : RegularProlongation A F Fbar) (Q : Place (ResidueField ↥A) Fbar)
    (S : Subring F) (φT : Polynomial ↥A →+* ↥S) (χ₀ : ↥S →+* ResidueField ↥A) (Dp : Set (Place L F))
    (hpk :
            (∀ a : ↥A, algebraMap L F (a : L) ∈ S) ∧
            (φT).FormallySmooth ∧ (φT).FormallyUnramified ∧
            (∀ a : ↥A, ((φT (Polynomial.C a) : ↥(S)) : F) = algebraMap L F (a : L)) ∧
            (∀ a : ↥A, χ₀ (φT (Polynomial.C a)) = IsLocalRing.residue ↥A a) ∧
            χ₀ (φT Polynomial.X) = 0 ∧
            (∀ c : ↥A, IsLocalRing.residue ↥A c = 0 →
              ∃! χ : ↥(S) →+* ↥A, (∀ a : ↥A, χ (φT (Polynomial.C a)) = a) ∧
                (∀ f : ↥(S), IsLocalRing.residue ↥A (χ f) = χ₀ f) ∧ χ (φT Polynomial.X) = c) ∧
            (∀ f : ↥(S), ∃ hR : (f : F) ∈ R.integers, ∃ hm : R.residue ⟨(f : F), hR⟩ ∈ Q.toValuationSubring,
              IsLocalRing.residue ↥Q.toValuationSubring ⟨R.residue ⟨(f : F), hR⟩, hm⟩ =
                algebraMap (ResidueField ↥A) Q.ResidueField (χ₀ f)) ∧
            (∃ hR : ((φT Polynomial.X : ↥(S)) : F) ∈ R.integers,
              Q.ord (R.residue ⟨((φT Polynomial.X : ↥(S)) : F), hR⟩) = 1) ∧
            (∀ P, P ∈ Dp ↔ (P.IsRational ∧ (∀ f : ↥(S), (f : F) ∈ P.toValuationSubring ∧ P.evalAt (f : F) ∈ A) ∧
              (∀ f : ↥(S), A.valuation (P.evalAt (f : F)) < 1 ↔ χ₀ f = 0))) ∧
            (∀ χ : ↥(S) →+* ↥A, (∀ a : ↥A, χ (φT (Polynomial.C a)) = a) →
              (∀ f : ↥(S), IsLocalRing.residue ↥A (χ f) = χ₀ f) →
              ∃! P, P ∈ Dp ∧ ∀ f : ↥(S), P.evalAt (f : F) = ((χ f : ↥A) : L)) ∧
            (∀ P ∈ Dp, ∀ f : F, f ∈ P.toValuationSubring ↔
              ∃ g h : ↥(S), P.evalAt (h : F) ≠ 0 ∧ f * (h : F) = (g : F)) ∧
            (∀ f : F, f ≠ 0 → (∀ P ∈ Dp, P.ord f = 0) →
              ∃ (c : L) (u : (↥(S))ˣ), c ≠ 0 ∧ algebraMap L F c * f = ((u : ↥(S)) : F)) ∧
            (∀ f : F, f ∈ R.integers → (∀ P ∈ Dp, f ∈ P.toValuationSubring) → f ∈ S))
    (P : Place L F) (hP : P ∈ Dp) :
    ∀ f : F, f ∈ S → f ∈ P.toValuationSubring ∧ ∃ h : P.evalAt f ∈ A,
      (IsUnit (⟨P.evalAt f, h⟩ : ↥A) ↔ ∃ g ∈ S, f * g = 1) := by
  classical
  obtain ⟨hA_S, -, -, hC, hχC, -, -, -, -, hDp, -, -, h13, -⟩ := hpk
  obtain ⟨hPrat, hreg, hval⟩ := (hDp P).mp hP
  intro f hfS
  set fS : ↥S := ⟨f, hfS⟩ with hfSdef
  have hfreg : f ∈ P.toValuationSubring := (hreg fS).1
  have hfA : P.evalAt f ∈ A := (hreg fS).2
  refine ⟨hfreg, hfA, ?_⟩

  have hunit_iff : IsUnit (⟨P.evalAt f, hfA⟩ : ↥A) ↔ χ₀ fS ≠ 0 := by
    rw [ValuationSubring.valuation_eq_one_iff]
    constructor
    · intro h1 h0
      have hlt := (hval fS).mpr h0
      have : A.valuation (P.evalAt f) = 1 := h1
      rw [this] at hlt
      exact lt_irrefl _ hlt
    · intro hn
      exact le_antisymm (A.valuation_le_one ⟨P.evalAt f, hfA⟩) (not_lt.mp (fun hlt => hn ((hval fS).mp hlt)))
  rw [hunit_iff]
  constructor
  ·
    intro hχ
    have hf0 : f ≠ 0 := by
      intro h0
      apply hχ
      have : fS = 0 := Subtype.ext h0
      rw [this, map_zero]

    have hord : ∀ P' ∈ Dp, P'.ord f = 0 := by
      intro P' hP'
      obtain ⟨hP'rat, hreg', hval'⟩ := (hDp P').mp hP'
      have hfreg' : f ∈ P'.toValuationSubring := (hreg' fS).1
      have hfA' : P'.evalAt f ∈ A := (hreg' fS).2
      have hne : P'.evalAt f ≠ 0 := by
        intro h0
        apply hχ
        apply (hval' fS).mp
        show A.valuation (P'.evalAt f) < 1
        rw [h0, map_zero]; exact zero_lt_one
      have hres : IsLocalRing.residue P'.toValuationSubring ⟨f, hfreg'⟩ ≠ 0 := by
        rw [← P'.algebraMap_evalAt hP'rat hfreg']
        exact (map_ne_zero _).mpr hne
      have hu : IsUnit (⟨f, hfreg'⟩ : P'.toValuationSubring) := (IsLocalRing.residue_ne_zero_iff_isUnit _).mp hres
      have h0 := P'.ord_coe_unit hu.unit
      rwa [IsUnit.unit_spec] at h0
    obtain ⟨c, u, hc0, hcu⟩ := h13 f hf0 hord

    have hcA : c ∈ A := by
      by_contra hcA
      have hc'A : c⁻¹ ∈ A := (A.mem_or_inv_mem c).resolve_left hcA
      have hnu : ¬ IsUnit (⟨c⁻¹, hc'A⟩ : ↥A) := by
        intro hu
        obtain ⟨w, hw⟩ := hu
        apply hcA
        have h1 : ((w⁻¹ : (↥A)ˣ) : ↥A) * (w : ↥A) = 1 := Units.inv_mul w
        have h2 : (((w⁻¹ : (↥A)ˣ) : ↥A) : L) * c⁻¹ = 1 := by
          have := congrArg (fun x : ↥A => (x : L)) h1
          simpa [hw] using this
        have h3 : (((w⁻¹ : (↥A)ˣ) : ↥A) : L) = c := (mul_inv_eq_one₀ hc0).mp h2
        rw [← h3]; exact ((w⁻¹ : (↥A)ˣ) : ↥A).2
      have hres0 : IsLocalRing.residue ↥A ⟨c⁻¹, hc'A⟩ = 0 := by
        rw [IsLocalRing.residue_eq_zero_iff]
        exact (IsLocalRing.mem_maximalIdeal _).mpr hnu
      apply hχ

      have hfeq : fS = φT (Polynomial.C ⟨c⁻¹, hc'A⟩) * (u : ↥S) := by
        apply Subtype.ext
        show f = ((φT (Polynomial.C ⟨c⁻¹, hc'A⟩) : ↥S) : F) * ((u : ↥S) : F)
        rw [hC, ← hcu, ← mul_assoc, ← map_mul]
        show f = algebraMap L F (c⁻¹ * c) * f
        rw [inv_mul_cancel₀ hc0, map_one, one_mul]
      rw [hfeq, map_mul, hχC, hres0, zero_mul]

    refine ⟨((φT (Polynomial.C ⟨c, hcA⟩) : ↥S) : F) * (((u⁻¹ : (↥S)ˣ) : ↥S) : F), ?_, ?_⟩
    · exact S.mul_mem (φT (Polynomial.C ⟨c, hcA⟩)).2 ((u⁻¹ : (↥S)ˣ) : ↥S).2
    · rw [hC, ← mul_assoc, mul_comm f, hcu]
      rw [← Subring.coe_mul, Units.mul_inv, Subring.coe_one]
  ·
    rintro ⟨g, hgS, hfg⟩ h0
    have : fS * ⟨g, hgS⟩ = 1 := Subtype.ext hfg
    have h1 := congrArg χ₀ this
    rw [map_mul, map_one, h0, zero_mul] at h1
    exact zero_ne_one h1
