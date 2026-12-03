import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.MvPolynomial.Ideal
import Mathlib
import Definitions.Def_MvFormalGroup_BasicV2
import Definitions.Def_AlgebraicGeometry_FormalGroupAlongSection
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_IsFormalCoordinates_funext_of_forall_apply_nilEval_eq_of_constantCoeff_eq_zero

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry GoodReductionJacobian

namespace SepSeriesP10

theorem nilEval_mem {R : Type} [CommRing R] {g : ℕ} (B' : Type) [CommRing B'] [Algebra R B'] (J : Ideal B') (m : ℕ)
    (φ : MvPowerSeries (Fin g) R) (hφ : φ.constantCoeff = 0) (s : Fin g → B') (hs : ∀ i, s i ∈ J) :
    MvFormalGroup.nilEval m φ s ∈ J := by
  classical
  rw [← Ideal.Quotient.eq_zero_iff_mem]
  unfold MvFormalGroup.nilEval
  have hs0 : (fun i => (Ideal.Quotient.mkₐ R J) (s i)) = 0 := by
    funext i
    exact (Ideal.Quotient.eq_zero_iff_mem).mpr (hs i)
  have e1 : (Ideal.Quotient.mkₐ R J)
      (MvPolynomial.aeval s (MvPowerSeries.trunc' R (Finsupp.equivFunOnFinite.symm fun _ => m) φ)) =
      MvPolynomial.aeval (fun i => (Ideal.Quotient.mkₐ R J) (s i))
        (MvPowerSeries.trunc' R (Finsupp.equivFunOnFinite.symm fun _ => m) φ) := by
    rw [← MvPolynomial.comp_aeval, AlgHom.comp_apply]
  change (Ideal.Quotient.mkₐ R J) _ = 0
  rw [e1, hs0, MvPolynomial.aeval_zero]
  have : MvPolynomial.constantCoeff (MvPowerSeries.trunc' R (Finsupp.equivFunOnFinite.symm fun _ => m) φ) = 0 := by
    change MvPolynomial.coeff 0 _ = 0
    rw [MvPowerSeries.coeff_trunc', if_pos (show (0 : Fin g →₀ ℕ) ≤ _ from bot_le), MvPowerSeries.coeff_zero_eq_constantCoeff_apply]
    exact hφ
  rw [this, map_zero]

theorem eq_of_forall_nilEval_eq {R : Type} [CommRing R] {g : ℕ} (φ ψ : MvPowerSeries (Fin g) R)
    (hφψ : ∀ (B' : Type) [CommRing B'] [Algebra R B'] (J : Ideal B') (m : ℕ), J ^ (m + 1) = ⊥ →
      ∀ s : Fin g → B', (∀ i, s i ∈ J) → MvFormalGroup.nilEval m φ s = MvFormalGroup.nilEval m ψ s) : φ = ψ := by
  classical
  ext e
  set m : ℕ := e.degree with hm
  let I : Ideal (MvPolynomial (Fin g) R) := MvPolynomial.idealOfVars (Fin g) R ^ (m + 1)
  have hJ : (Ideal.map (Ideal.Quotient.mk I) (MvPolynomial.idealOfVars (Fin g) R)) ^ (m + 1) = ⊥ := by
    rw [← Ideal.map_pow, Ideal.map_quotient_self]
  have hs : ∀ i : Fin g, Ideal.Quotient.mk I (MvPolynomial.X i) ∈
      Ideal.map (Ideal.Quotient.mk I) (MvPolynomial.idealOfVars (Fin g) R) :=
    fun i => Ideal.mem_map_of_mem _ (Ideal.subset_span ⟨i, rfl⟩)
  have key := hφψ (MvPolynomial (Fin g) R ⧸ I) _ m hJ (fun i => Ideal.Quotient.mk I (MvPolynomial.X i)) hs
  have hev : ∀ p : MvPolynomial (Fin g) R,
      MvPolynomial.aeval (fun i => Ideal.Quotient.mk I (MvPolynomial.X i)) p = Ideal.Quotient.mk I p := by
    intro p
    have : MvPolynomial.aeval (R := R) (fun i => Ideal.Quotient.mk I (MvPolynomial.X i)) =
        Ideal.Quotient.mkₐ R I := by
      apply MvPolynomial.algHom_ext
      intro i
      rw [MvPolynomial.aeval_X]
      rfl
    exact congrArg (fun F => F p) this
  unfold MvFormalGroup.nilEval at key
  rw [hev, hev, Ideal.Quotient.eq, MvPolynomial.mem_pow_idealOfVars_iff'] at key
  have hdeg : e.degree < m + 1 := by omega
  have := key e hdeg
  rw [MvPolynomial.coeff_sub, sub_eq_zero, MvPowerSeries.coeff_trunc', MvPowerSeries.coeff_trunc'] at this
  have hle : e ≤ Finsupp.equivFunOnFinite.symm (fun _ : Fin g => m) := by
    rw [Finsupp.le_def]
    intro i
    rw [Finsupp.coe_equivFunOnFinite_symm]
    exact (Finsupp.le_degree i e).trans (le_of_eq hm.symm)
  simpa [hle] using this

end SepSeriesP10

theorem solution
    {B : Type} [CommRing B] {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of B)} (L : RelativeGroupLaw B f)
    {g : ℕ} (F : MvFormalGroup g B) (θ : RelativeGroupLaw.FormalCoordinates f g) (hθ : L.IsFormalCoordinates F θ)
    (I : Ideal B) (σ σ' : Fin g → MvPowerSeries (Fin g) (B ⧸ I))
    (hσ : ∀ i, MvPowerSeries.constantCoeff (σ i) = 0) (hσ' : ∀ i, MvPowerSeries.constantCoeff (σ' i) = 0)
    (h : ∀ (B' : Type) [CommRing B'] [Algebra (B ⧸ I) B'] [Algebra B B'],
      algebraMap B B' = (algebraMap (B ⧸ I) B').comp (Ideal.Quotient.mk I) →
      ∀ (J : Ideal B') (m : ℕ), J ^ (m + 1) = ⊥ → ∀ s : Fin g → B', (∀ i, s i ∈ J) →
        θ B' (fun i => MvFormalGroup.nilEval m (σ i) s) = θ B' (fun i => MvFormalGroup.nilEval m (σ' i) s)) :
    σ = σ' := by
  classical
  funext i
  apply SepSeriesP10.eq_of_forall_nilEval_eq
  intro B' _ _ J m hJ s hs
  letI : Algebra B B' := ((algebraMap (B ⧸ I) B').comp (Ideal.Quotient.mk I)).toAlgebra
  have hc : algebraMap B B' = (algebraMap (B ⧸ I) B').comp (Ideal.Quotient.mk I) := rfl
  have hinj := ((hθ.2 B' J m hJ).2.1)
    (fun i => MvFormalGroup.nilEval m (σ i) s) (fun i => MvFormalGroup.nilEval m (σ' i) s)
    (fun i => SepSeriesP10.nilEval_mem B' J m _ (hσ i) s hs)
    (fun i => SepSeriesP10.nilEval_mem B' J m _ (hσ' i) s hs)
    (h B' hc J m hJ s hs)
  exact congrFun hinj i
