import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.Noetherian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib
import Definitions.Def_FormalGroup_NSeries
import Definitions.Def_FormalGroup_PointTransport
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
namespace P2MW.S_FormalGroup_exists_lawIso_of_forall_isBaseChange_mk_pow

set_option autoImplicit false

open FormalGroup IsLocalRing

universe u

theorem solution
    {R : Type u} [CommRing R] [IsLocalRing R] [IsAdicComplete (maximalIdeal R) R]
    (F' F : FormalGroup R)
    (F'q Fq : ∀ n : ℕ, FormalGroup (R ⧸ maximalIdeal R ^ (n + 1)))
    (hF' : ∀ n : ℕ, F'.IsBaseChange (Ideal.Quotient.mk (maximalIdeal R ^ (n + 1))) (F'q n))
    (hF : ∀ n : ℕ, F.IsBaseChange (Ideal.Quotient.mk (maximalIdeal R ^ (n + 1))) (Fq n))
    (ψ : ∀ n : ℕ, FormalGroup.LawIso (F'q n) (Fq n))
    (hψ : ∀ n : ℕ, PowerSeries.map (Ideal.Quotient.factorPow (maximalIdeal R) (Nat.le_succ (n + 1)))
      (ψ (n + 1)).series = (ψ n).series) :
    ∃ Ψ : FormalGroup.LawIso F' F, ∀ n : ℕ,
      PowerSeries.map (Ideal.Quotient.mk (maximalIdeal R ^ (n + 1))) Ψ.series = (ψ n).series := by
  classical

  have hIle : ∀ n : ℕ, maximalIdeal R ^ (n + 1) ≤ maximalIdeal R := fun n =>
    Ideal.pow_le_self (Nat.succ_ne_zero n)
  have fac_mk : ∀ (n : ℕ) (r : R), Ideal.Quotient.factorPow (maximalIdeal R) (Nat.le_succ (n + 1))
      (Ideal.Quotient.mk _ r) = Ideal.Quotient.mk _ r := fun n r => Ideal.Quotient.factor_mk _ _

  have hlift : ∀ (n : ℕ) (x : R ⧸ maximalIdeal R ^ (n + 1)), ∃ r : R, Ideal.Quotient.mk _ r = x :=
    fun n x => Ideal.Quotient.mk_surjective x
  choose lift hlift using hlift

  let f : ℕ → ℕ → R := fun m n => Nat.casesOn n 0 fun i => lift i (PowerSeries.coeff m (ψ i).series)
  have f_succ : ∀ m i, f m (i + 1) = lift i (PowerSeries.coeff m (ψ i).series) := fun m i => rfl
  have f_mk : ∀ m i, Ideal.Quotient.mk (maximalIdeal R ^ (i + 1)) (f m (i + 1)) =
      PowerSeries.coeff m (ψ i).series := fun m i => by rw [f_succ, hlift]
  have hcauchy : ∀ m, AdicCompletion.IsAdicCauchy (maximalIdeal R) R (f m) := by
    intro m
    rw [AdicCompletion.isAdicCauchy_iff]
    intro n
    rw [SModEq.sub_mem, smul_eq_mul, Ideal.mul_top]
    cases n with
    | zero => rw [pow_zero, Ideal.one_eq_top]; exact Submodule.mem_top
    | succ i =>
      rw [← Ideal.Quotient.eq, f_mk, ← fac_mk, f_mk, ← PowerSeries.coeff_map, hψ i]
  have hlim : ∀ m, ∃ L : R, ∀ n, f m n ≡ L [SMOD (maximalIdeal R ^ n • ⊤ : Submodule R R)] :=
    fun m => IsPrecomplete.prec inferInstance (hcauchy m)
  choose L hL using hlim
  have hL' : ∀ (m i : ℕ), Ideal.Quotient.mk (maximalIdeal R ^ (i + 1)) (L m) = PowerSeries.coeff m (ψ i).series := by
    intro m i
    have h := hL m (i + 1)
    rw [SModEq.sub_mem, smul_eq_mul, Ideal.mul_top, ← Ideal.Quotient.eq, f_mk] at h
    exact h.symm

  let Ψs : PowerSeries R := PowerSeries.mk (L ·)
  have hΨn : ∀ n : ℕ, PowerSeries.map (Ideal.Quotient.mk (maximalIdeal R ^ (n + 1))) Ψs = (ψ n).series := by
    intro n; ext m; rw [PowerSeries.coeff_map, PowerSeries.coeff_mk, hL']

  have hΨ0 : PowerSeries.constantCoeff Ψs = 0 := by
    refine IsHausdorff.haus (I := maximalIdeal R) inferInstance _ fun n => ?_
    rw [SModEq.sub_mem, sub_zero, smul_eq_mul, Ideal.mul_top]
    cases n with
    | zero => rw [pow_zero, Ideal.one_eq_top]; exact Submodule.mem_top
    | succ i =>
      rw [← Ideal.Quotient.eq_zero_iff_mem, ← PowerSeries.coeff_zero_eq_constantCoeff_apply,
        PowerSeries.coeff_mk, hL', PowerSeries.coeff_zero_eq_constantCoeff_apply]
      exact (ψ i).constantCoeff_series

  have hF's : PowerSeries.HasSubst F'.toPowerSeries := PowerSeries.HasSubst.of_constantCoeff_zero F'.zero_constantCoeff
  have hXi : ∀ i : Fin 2, PowerSeries.HasSubst (MvPowerSeries.X i : MvPowerSeries (Fin 2) R) := fun i =>
    PowerSeries.HasSubst.of_constantCoeff_zero (MvPowerSeries.constantCoeff_X i)
  have hsX : ∀ i : Fin 2, MvPowerSeries.constantCoeff (FormalGroup.LawHom.substX i Ψs) = 0 := by
    intro i; unfold FormalGroup.LawHom.substX
    exact PowerSeries.constantCoeff_subst_eq_zero (MvPowerSeries.constantCoeff_X i) _ hΨ0
  have hS : MvPowerSeries.HasSubst (![FormalGroup.LawHom.substX 0 Ψs, FormalGroup.LawHom.substX 1 Ψs] :
      Fin 2 → MvPowerSeries (Fin 2) R) :=
    MvPowerSeries.hasSubst_of_constantCoeff_zero (Fin.forall_fin_two.mpr ⟨hsX 0, hsX 1⟩)
  have hcomm : PowerSeries.subst F'.toPowerSeries Ψs =
      MvPowerSeries.subst ![FormalGroup.LawHom.substX 0 Ψs, FormalGroup.LawHom.substX 1 Ψs] F.toPowerSeries := by
    ext e
    refine (IsHausdorff.eq_iff_smodEq (I := maximalIdeal R)).mpr fun n => ?_
    rw [SModEq.sub_mem, smul_eq_mul, Ideal.mul_top]
    cases n with
    | zero => rw [pow_zero, Ideal.one_eq_top]; exact Submodule.mem_top
    | succ i =>
      rw [← Ideal.Quotient.eq, ← MvPowerSeries.coeff_map, ← MvPowerSeries.coeff_map]
      congr 1

      have eF' := hF' i
      have eF := hF i
      unfold FormalGroup.IsBaseChange at eF' eF
      have eX : ∀ j : Fin 2, MvPowerSeries.map (Ideal.Quotient.mk (maximalIdeal R ^ (i + 1)))
          (FormalGroup.LawHom.substX j Ψs) = FormalGroup.LawHom.substX j (ψ i).series := by
        intro j; unfold FormalGroup.LawHom.substX
        rw [PowerSeries.map_subst (hXi j), MvPowerSeries.map_X, hΨn]
      rw [PowerSeries.map_subst hF's, ← eF', hΨn, (ψ i).comm, MvPowerSeries.map_subst hS, ← eF]
      congr 1
      funext j
      fin_cases j
      · exact (eX 0).symm
      · exact (eX 1).symm

  have hunit : IsUnit (PowerSeries.coeff 1 Ψs) := by
    by_contra hu
    have hmem : PowerSeries.coeff 1 Ψs ∈ maximalIdeal R ^ (0 + 1) := by
      rw [_root_.zero_add, pow_one]; exact (IsLocalRing.mem_maximalIdeal _).mpr hu
    have h0 : PowerSeries.coeff 1 (ψ 0).series = 0 := by
      rw [← hΨn 0, PowerSeries.coeff_map]; exact Ideal.Quotient.eq_zero_iff_mem.mpr hmem
    have h1 := (ψ 0).isUnit_coeff_one
    rw [h0, isUnit_zero_iff] at h1
    haveI : Nontrivial (R ⧸ maximalIdeal R ^ (0 + 1)) :=
      Ideal.Quotient.nontrivial_iff.mpr fun h => (maximalIdeal.isMaximal R).ne_top (top_le_iff.mp (h ▸ hIle 0))
    exact zero_ne_one h1
  exact ⟨⟨⟨Ψs, hΨ0, hcomm⟩, hunit⟩, hΨn⟩
