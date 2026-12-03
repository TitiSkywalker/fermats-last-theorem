import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib
import Definitions.Def_AutomorphicForm_Gamma0ExactVolume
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
namespace P2MW.S_FLT_Gamma0FundamentalSet_integral_gammaFundamentalSet_eq_finsum_integral_fd

noncomputable section

open scoped MatrixGroups UpperHalfPlane Modular Pointwise
open UpperHalfPlane MeasureTheory

namespace ModularCurve
namespace GammaTileUnfold

variable {Γ : Subgroup SL(2, ℤ)}

theorem measurableSet_smul_fd (γ : SL(2, ℤ)) : MeasurableSet (γ • (𝒟 : Set ℍ)) :=
  (ModularGroup.isClosed_fd.smul γ).measurableSet

theorem measurePreserving_smul (γ : SL(2, ℤ)) :
    MeasurePreserving (fun w : ℍ => γ • w) volume volume := by
  have hemb : MeasurableEmbedding (fun w : ℍ => γ • w) :=
    (Homeomorph.smul γ (α := ℍ)).measurableEmbedding
  exact ⟨hemb.measurable, by
    ext s hs
    rw [Measure.map_apply hemb.measurable hs, Set.preimage_smul,
      FLT.HyperbolicMeasure.volume_smul_sl2z]⟩

theorem setIntegral_smul_fd {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (γ : SL(2, ℤ)) (f : ℍ → E) :
    ∫ u in γ • (𝒟 : Set ℍ), f u = ∫ w in (𝒟 : Set ℍ), f (γ • w) := by
  rw [← Set.image_smul]
  exact (measurePreserving_smul γ).setIntegral_image_emb
    (Homeomorph.smul γ (α := ℍ)).measurableEmbedding f _

theorem aedisjoint_tiles (hΓ : (-1 : SL(2, ℤ)) ∈ Γ) {q q' : SL(2, ℤ) ⧸ Γ} (hqq' : q ≠ q') :
    AEDisjoint volume ((Quotient.out q)⁻¹ • (𝒟 : Set ℍ)) ((Quotient.out q')⁻¹ • (𝒟 : Set ℍ)) := by
  set a := (Quotient.out q : SL(2, ℤ))
  set b := (Quotient.out q' : SL(2, ℤ))

  have hset : a⁻¹ • (𝒟 : Set ℍ) ∩ b⁻¹ • (𝒟 : Set ℍ) =
      a⁻¹ • ((a * b⁻¹) • (𝒟 : Set ℍ) ∩ 𝒟) := by
    rw [Set.smul_set_inter, ← mul_smul, inv_mul_cancel_left, Set.inter_comm]
  have hne : ∀ ε : SL(2, ℤ), ε ∈ Γ → ε ∈ Subgroup.center SL(2, ℤ) → a * b⁻¹ ≠ ε := by
    intro ε hε hc h
    apply hqq'
    rw [← Quotient.out_eq q, ← Quotient.out_eq q']
    change (QuotientGroup.mk a : SL(2, ℤ) ⧸ Γ) = QuotientGroup.mk b
    rw [QuotientGroup.eq]
    have this : a = ε * b := by rw [← h, inv_mul_cancel_right]
    have hc' : b⁻¹ * ε⁻¹ = ε⁻¹ * b⁻¹ := (Subgroup.mem_center_iff.mp (Subgroup.inv_mem _ hc) b⁻¹)
    rw [this, mul_inv_rev, hc', mul_assoc, inv_mul_cancel, mul_one]
    exact Γ.inv_mem hε
  have h1 : a * b⁻¹ ≠ 1 := hne 1 Γ.one_mem (Subgroup.one_mem _)
  have h2 : a * b⁻¹ ≠ -1 := hne (-1) hΓ (by
    rw [Subgroup.mem_center_iff]; intro g; simp)
  rw [AEDisjoint, hset, FLT.HyperbolicMeasure.volume_smul_sl2z]
  refine measure_mono_null ?_ FLT.Gamma0ExactVolume.volume_fd_diff_fdo
  rintro z ⟨hzγ, hz⟩
  refine ⟨hz, fun hzo => ?_⟩
  rw [Set.mem_smul_set_iff_inv_smul_mem] at hzγ
  rcases ModularGroup.eq_one_or_neg_one_of_mem_fdo_mem_fd hzo hzγ with h | h
  · exact h1 (by rw [← inv_inv (a * b⁻¹), h, inv_one])
  · exact h2 (by rw [← inv_inv (a * b⁻¹), h, inv_neg_one])

end ModularCurve.GammaTileUnfold

open ModularCurve.GammaTileUnfold in

theorem solution
    {Γ : Subgroup SL(2, ℤ)} [Γ.FiniteIndex] (hΓ : (-1 : SL(2, ℤ)) ∈ Γ)
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (f : ℍ → E) (hf : IntegrableOn f (FLT.Gamma0FundamentalSet.gammaFundamentalSet Γ)) :
    ∫ τ in FLT.Gamma0FundamentalSet.gammaFundamentalSet Γ, f τ =
      ∑ᶠ q : SL(2, ℤ) ⧸ Γ, ∫ τ in ModularGroup.fd, f ((Quotient.out q)⁻¹ • τ) := by
  haveI : Fintype (SL(2, ℤ) ⧸ Γ) := Subgroup.fintypeQuotientOfFiniteIndex
  rw [finsum_eq_sum_of_fintype]
  unfold FLT.Gamma0FundamentalSet.gammaFundamentalSet at hf ⊢
  rw [integral_iUnion_ae (fun q => (measurableSet_smul_fd _).nullMeasurableSet)
    (fun q q' h => aedisjoint_tiles hΓ h) hf, tsum_fintype]
  exact Finset.sum_congr rfl fun q _ => setIntegral_smul_fd _ f
