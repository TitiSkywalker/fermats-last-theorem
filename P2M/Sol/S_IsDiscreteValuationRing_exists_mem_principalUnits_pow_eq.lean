module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.RingQuot
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.Noetherian
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_LocalRing_PrincipalUnits
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsDiscreteValuationRing_exists_mem_principalUnits_pow_eq

set_option autoImplicit false
open IsLocalRing

namespace Ws26U8

theorem exists_add_pow_succ_eq_quadratic {R : Type*} [CommRing R] (a h : R) (n : ℕ) :
    ∃ d : R, (a + h) ^ (n + 1) = a ^ (n + 1) + (n + 1 : R) * a ^ n * h + h ^ 2 * d := by
  induction n with
  | zero => exact ⟨0, by ring⟩
  | succ n ih =>
    obtain ⟨d, hd⟩ := ih
    refine ⟨(n + 1 : R) * a ^ n + d * (a + h), ?_⟩
    rw [pow_succ, hd]
    push_cast
    ring

end Ws26U8

open IsLocalRing Ws26U8 in
theorem solution {R : Type*} [CommRing R] [IsDomain R]
    [IsDiscreteValuationRing R] [IsAdicComplete (IsLocalRing.maximalIdeal R) R]
    {n : ℕ} (hn : 0 < n) {e : ℕ} (hne : Ideal.span {(n : R)} = IsLocalRing.maximalIdeal R ^ e)
    {k : ℕ} (hk : e < k) {w : Rˣ} (hw : w ∈ principalUnits R (k + e)) :
    ∃ u ∈ principalUnits R k, u ^ n = w := by
  set I := IsLocalRing.maximalIdeal R with hI
  obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible R
  have hπ0 : π ≠ 0 := hπ.ne_zero
  have hmax : I = Ideal.span {π} := hπ.maximalIdeal_eq
  have hpow : ∀ n : ℕ, I ^ n = Ideal.span {π ^ n} := fun n => by rw [hmax, Ideal.span_singleton_pow]

  have hne' := hne
  rw [hpow, Ideal.span_singleton_eq_span_singleton] at hne'
  obtain ⟨c, hc⟩ := hne'.symm
  obtain ⟨l, hl⟩ : ∃ l : ℕ, n = l + 1 := ⟨n - 1, (Nat.succ_pred_eq_of_pos hn).symm⟩

  have unit_of : ∀ a : R, a - 1 ∈ I ^ k → IsUnit a := fun a ha => by
    have ha' : a - 1 ∈ I := Ideal.pow_le_self (by omega) ha
    have h := isUnit_one_sub_self_of_mem_nonunits (-(a - 1)) (I.neg_mem ha')
    rwa [sub_neg_eq_add, add_sub_cancel] at h

  have step : ∀ (M : ℕ) (a : R), k ≤ M → a - 1 ∈ I ^ k → a ^ n - w ∈ I ^ (M + e) →
      ∃ b : R, b - a ∈ I ^ M ∧ b - 1 ∈ I ^ k ∧ b ^ n - w ∈ I ^ (2 * M) := by
    intro M a hkM ha1 haw
    have ha_unit : IsUnit a := unit_of a ha1
    obtain ⟨t, ht⟩ : π ^ (M + e) ∣ a ^ n - w := by rw [← Ideal.mem_span_singleton, ← hpow]; exact haw
    have hq : IsUnit ((c : R) * a ^ l) := c.isUnit.mul (ha_unit.pow l)
    obtain ⟨q', hq'⟩ := hq.exists_right_inv
    set h : R := -(π ^ M * t * q') with hh
    have hhM : h ∈ I ^ M := by
      rw [hpow, Ideal.mem_span_singleton, hh]
      exact (dvd_mul_right _ _).mul_right _ |>.neg_right
    refine ⟨a + h, by rwa [add_sub_cancel_left], ?_, ?_⟩
    · rw [add_sub_right_comm]
      exact Ideal.add_mem _ ha1 (Ideal.pow_le_pow_right hkM hhM)
    · obtain ⟨d, hd⟩ := exists_add_pow_succ_eq_quadratic a h l
      have hlin : a ^ n + (n : R) * a ^ l * h - w = 0 := by
        have e1 : a ^ n = w + π ^ (M + e) * t := by rw [← ht]; ring
        rw [e1, ← hc, hh, pow_add]
        linear_combination (-(π ^ M * π ^ e * t)) * hq'
      have hkey : (a + h) ^ n - w = h ^ 2 * d := by
        rw [hl, hd, ← hl]
        have : ((l : R) + 1) = (n : R) := by rw [hl]; push_cast; ring
        rw [this]
        linear_combination hlin
      rw [hkey, two_mul, pow_add, pow_two]
      exact Ideal.mul_mem_right _ _ (Ideal.mul_mem_mul hhM hhM)

  let S := {q : R × ℕ // k ≤ q.2 ∧ q.1 - 1 ∈ I ^ k ∧ q.1 ^ n - (w : R) ∈ I ^ (q.2 + e)}
  have next : ∀ s : S, ∃ s' : S, s'.1.2 = 2 * s.1.2 - e ∧ s'.1.1 - s.1.1 ∈ I ^ s.1.2 := by
    rintro ⟨⟨a, M⟩, hkM, ha1, haw⟩
    obtain ⟨b, hba, hb1, hbw⟩ := step M a hkM ha1 haw
    have h2M : 2 * M - e + e = 2 * M := by omega
    exact ⟨⟨(b, 2 * M - e), by dsimp only; omega, hb1, by rw [h2M]; exact hbw⟩, rfl, hba⟩
  choose nxt hnxt_M hnxt_sub using next
  have hw0 : (1 : R) ^ n - (w : R) ∈ I ^ (k + e) := by
    rw [one_pow, ← neg_sub]; exact (I ^ (k + e)).neg_mem hw
  let s0 : S := ⟨((1 : R), k), le_rfl, by simp, hw0⟩
  let seq : ℕ → S := fun m => nxt^[m] s0
  have seq_succ : ∀ m, seq (m + 1) = nxt (seq m) := fun m => Function.iterate_succ_apply' nxt m s0
  set f : ℕ → R := fun m => (seq m).1.1 with hf
  set Mx : ℕ → ℕ := fun m => (seq m).1.2 with hMx
  have hM : ∀ m, k + m ≤ Mx m := by
    intro m
    induction m with
    | zero => show k + 0 ≤ k; omega
    | succ m ih =>
      have h1 : Mx (m + 1) = 2 * Mx m - e := by
        show (seq (m + 1)).1.2 = 2 * (seq m).1.2 - e; rw [seq_succ]; exact hnxt_M _
      omega
  have hsub : ∀ m, f (m + 1) - f m ∈ I ^ m := by
    intro m
    have h1 : f (m + 1) - f m ∈ I ^ Mx m := by
      show (seq (m + 1)).1.1 - (seq m).1.1 ∈ I ^ (seq m).1.2; rw [seq_succ]; exact hnxt_sub _
    exact Ideal.pow_le_pow_right ((Nat.le_add_left m k).trans (hM m)) h1
  have hcauchy : ∀ m l, m ≤ l → f l - f m ∈ I ^ m := by
    intro m l hml
    induction l, hml using Nat.le_induction with
    | base => rw [sub_self]; exact Ideal.zero_mem _
    | succ l hml ih =>
      have : f (l + 1) - f m = (f (l + 1) - f l) + (f l - f m) := by ring
      rw [this]
      exact Ideal.add_mem _ (Ideal.pow_le_pow_right hml (hsub l)) ih

  have hprec : ∀ {m l : ℕ}, m ≤ l → f m ≡ f l [SMOD I ^ m • (⊤ : Submodule R R)] := by
    intro m l hml
    rw [SModEq.sub_mem, smul_eq_mul, Ideal.mul_top, ← neg_sub]
    exact (I ^ m).neg_mem (hcauchy m l hml)
  have hpc : IsPrecomplete I R := by rw [hI]; infer_instance
  obtain ⟨L, hL⟩ := IsPrecomplete.prec hpc hprec
  have hL' : ∀ m, f m - L ∈ I ^ m := fun m => by
    have := hL m; rwa [SModEq.sub_mem, smul_eq_mul, Ideal.mul_top] at this

  have hL1 : L - 1 ∈ I ^ k := by
    have h1 : f k - 1 ∈ I ^ k := (seq k).2.2.1
    have : L - 1 = (f k - 1) - (f k - L) := by ring
    rw [this]; exact Ideal.sub_mem _ h1 (hL' k)

  have hLp : L ^ n - w = 0 := by
    have hhd : IsHausdorff I R := by rw [hI]; infer_instance
    refine IsHausdorff.haus hhd _ fun m => ?_
    rw [SModEq.sub_mem, sub_zero, smul_eq_mul, Ideal.mul_top]
    have h1 : (f m) ^ n - w ∈ I ^ m :=
      Ideal.pow_le_pow_right ((Nat.le_add_left m k).trans ((hM m).trans (Nat.le_add_right _ e))) (seq m).2.2.2
    have h2 : L ^ n - (f m) ^ n ∈ I ^ m := by
      obtain ⟨r, hr⟩ := sub_dvd_pow_sub_pow L (f m) n
      rw [hr, ← neg_sub, neg_mul]
      exact (I ^ m).neg_mem (Ideal.mul_mem_right _ _ (hL' m))
    have : L ^ n - w = (L ^ n - (f m) ^ n) + ((f m) ^ n - w) := by ring
    rw [this]; exact Ideal.add_mem _ h2 h1

  have hLu : IsUnit L := unit_of L hL1
  refine ⟨hLu.unit, by rw [mem_principalUnits_iff, IsUnit.unit_spec]; exact hL1, ?_⟩
  ext
  rw [Units.val_pow_eq_pow_val, IsUnit.unit_spec]
  exact sub_eq_zero.mp hLp
