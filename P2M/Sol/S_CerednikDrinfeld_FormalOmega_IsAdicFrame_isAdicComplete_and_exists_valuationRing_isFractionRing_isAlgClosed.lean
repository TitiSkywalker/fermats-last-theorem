import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneFrame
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_isAdicComplete_and_exists_valuationRing_isFractionRing_isAlgClosed

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega CerednikDrinfeld.Omega

theorem B2.main
    {𝒪 : Type} [CommRing 𝒪] {K₀ : Type} [Field K₀] [Algebra 𝒪 K₀] {π : 𝒪}
    {C : Type} [Field C] [Algebra K₀ C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀] [IsAlgClosed C]
    {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K₀ C]
    (ϖ : PseudoUniformizer K₀ C) (hF : IsAdicFrame π ϖ R) :
    IsAdicComplete (Ideal.span {algebraMap 𝒪 R π}) R ∧
      ∃ _ : IsDomain R, ValuationRing R ∧ IsFractionRing R C ∧ IsAlgClosed (FractionRing R) := by
  classical
  have hinj := hF.injective
  haveI hdom : IsDomain R := hinj.isDomain (algebraMap R C)
  refine ⟨hF.complete, hdom, ?_, ?_⟩
  ·
    suffices hpre : PreValuationRing R by
      haveI := hpre; exact ValuationRing.mk
    refine ⟨fun a b => ?_⟩
    by_cases hb : b = 0
    · exact ⟨0, Or.inl (by rw [hb, mul_zero])⟩
    by_cases ha : a = 0
    · exact ⟨0, Or.inr (by rw [ha, mul_zero])⟩
    have hx0 : algebraMap R C a ≠ 0 := (map_ne_zero_iff _ hinj).2 ha
    have hy0 : algebraMap R C b ≠ 0 := (map_ne_zero_iff _ hinj).2 hb
    have hvx : Valued.v (algebraMap R C a) ≠ 0 := (Valuation.ne_zero_iff _).2 hx0
    have hvy : Valued.v (algebraMap R C b) ≠ 0 := (Valuation.ne_zero_iff _).2 hy0
    rcases le_total (Valued.v (algebraMap R C a)) (Valued.v (algebraMap R C b)) with h | h
    ·
      have hle : Valued.v (algebraMap R C a * (algebraMap R C b)⁻¹) ≤ 1 := by
        rw [map_mul, map_inv₀]
        calc Valued.v (algebraMap R C a) * (Valued.v (algebraMap R C b))⁻¹
            ≤ Valued.v (algebraMap R C b) * (Valued.v (algebraMap R C b))⁻¹ := mul_le_mul_left h _
          _ = 1 := mul_inv_cancel₀ hvy
      obtain ⟨c, hc⟩ := (hF.range_eq _).1 hle
      refine ⟨c, Or.inr (hinj ?_)⟩
      rw [map_mul, hc, mul_comm, mul_assoc, inv_mul_cancel₀ hy0, mul_one]
    · have hle : Valued.v (algebraMap R C b * (algebraMap R C a)⁻¹) ≤ 1 := by
        rw [map_mul, map_inv₀]
        calc Valued.v (algebraMap R C b) * (Valued.v (algebraMap R C a))⁻¹
            ≤ Valued.v (algebraMap R C a) * (Valued.v (algebraMap R C a))⁻¹ := mul_le_mul_left h _
          _ = 1 := mul_inv_cancel₀ hvx
      obtain ⟨c, hc⟩ := (hF.range_eq _).1 hle
      refine ⟨c, Or.inl (hinj ?_)⟩
      rw [map_mul, hc, mul_comm, mul_assoc, inv_mul_cancel₀ hx0, mul_one]
  ·
    haveI : FaithfulSMul R C := (faithfulSMul_iff_algebraMap_injective R C).mpr hinj
    have hfrac : IsFractionRing R C := by
      refine IsFractionRing.of_field (R := R) (K := C) fun z => ?_
      by_cases hz : Valued.v z ≤ 1
      · obtain ⟨r, hr⟩ := (hF.range_eq z).1 hz
        exact ⟨r, 1, by rw [map_one, div_one, hr]⟩
      · have hz0 : z ≠ 0 := by
          intro h0; apply hz; rw [h0, map_zero]; exact zero_le_one
        have hle : Valued.v z⁻¹ ≤ 1 := by
          rw [map_inv₀]
          exact inv_le_one_of_one_le₀ (le_of_not_ge hz)
        obtain ⟨r, hr⟩ := (hF.range_eq _).1 hle
        refine ⟨1, r, ?_⟩
        rw [map_one, hr, one_div, inv_inv]
    haveI := hfrac
    refine ⟨hfrac, ?_⟩
    exact IsAlgClosed.of_ringEquiv C (FractionRing R) (FractionRing.algEquiv R C).symm.toRingEquiv

theorem solution
    {𝒪 : Type} [CommRing 𝒪] {K₀ : Type} [Field K₀] [Algebra 𝒪 K₀] {π : 𝒪}
    {C : Type} [Field C] [Algebra K₀ C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀] [IsAlgClosed C]
    {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K₀ C]
    (ϖ : PseudoUniformizer K₀ C) (hF : IsAdicFrame π ϖ R) :
    IsAdicComplete (Ideal.span {algebraMap 𝒪 R π}) R ∧
      ∃ _ : IsDomain R, ValuationRing R ∧ IsFractionRing R C ∧ IsAlgClosed (FractionRing R) :=
  B2.main ϖ hF
