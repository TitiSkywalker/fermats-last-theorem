import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.Rat.Star
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_ModularCurve_LambdaSeries
import Definitions.Def_ModularCurve_PhiGen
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
namespace P2MW.S_ModularCurve_aeval_lambdaModC_intCoeffs_descent
set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000

noncomputable section

open ModularCurve Polynomial

namespace LambdaE2Sol

section Supp

variable {R : Type*} [CommRing R]

def SuppGE (n : ℤ) (x : LaurentSeries R) : Prop := ∀ k < n, x.coeff k = 0

namespace SuppGE

variable {n a b : ℤ} {x y : LaurentSeries R}

theorem single' (m : ℤ) (r : R) : SuppGE m (HahnSeries.single m r) :=
  fun k hk => HahnSeries.coeff_single_of_ne (ne_of_lt hk)

theorem C' (r : R) : SuppGE 0 (HahnSeries.C r : LaurentSeries R) := single' 0 r

theorem one' : SuppGE 0 (1 : LaurentSeries R) := by
  have h := C' (1 : R)
  rwa [map_one] at h

theorem mul (hx : SuppGE a x) (hy : SuppGE b y) : SuppGE (a + b) (x * y) := by
  intro k hk
  rw [HahnSeries.coeff_mul]
  refine Finset.sum_eq_zero (fun ij hij => ?_)
  rw [Finset.mem_antidiagonal] at hij
  obtain ⟨h1, h2, h3⟩ := hij
  rw [HahnSeries.mem_support] at h1 h2
  have ha : a ≤ ij.1 := not_lt.mp (fun hlt => h1 (hx _ hlt))
  have hb : b ≤ ij.2 := not_lt.mp (fun hlt => h2 (hy _ hlt))
  omega

theorem pow (hx : SuppGE a x) : ∀ m : ℕ, SuppGE (m * a) (x ^ m)
  | 0 => by rw [pow_zero, Nat.cast_zero, zero_mul]; exact one'
  | m + 1 => by rw [pow_succ, Nat.cast_succ, add_mul, one_mul]; exact (pow hx m).mul hx

theorem pow0 (hx : SuppGE 0 x) (m : ℕ) : SuppGE 0 (x ^ m) := by simpa using hx.pow m

theorem qExpand' (hx : SuppGE a x) (N : ℕ) [NeZero N] : SuppGE (N * a) (ModularCurve.qExpand R N x) := by
  intro k hk
  by_cases hd : (N : ℤ) ∣ k
  · obtain ⟨k', rfl⟩ := hd
    rw [qExpand_coeff_mul]
    refine hx k' ?_
    have hN : (0 : ℤ) < N := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne N)
    exact lt_of_mul_lt_mul_left hk hN.le
  · exact qExpand_coeff_of_not_dvd N x hd

theorem laurentMap' (hx : SuppGE a x) {S : Type*} [CommRing S] (f : R →+* S) :
    SuppGE a (ModularCurve.laurentMap f x) :=
  fun k hk => by rw [laurentMap_coeff, hx k hk, map_zero]

theorem ofPowerSeries' (p : PowerSeries R) : SuppGE 0 (HahnSeries.ofPowerSeries ℤ R p) :=
  fun k hk => ofPowerSeries_coeff_of_neg p hk

end SuppGE

theorem coeff_mul_of_suppGE {a b : ℤ} {x y : LaurentSeries R} (hx : SuppGE a x) (hy : SuppGE b y) :
    (x * y).coeff (a + b) = x.coeff a * y.coeff b := by
  rw [HahnSeries.coeff_mul, Finset.sum_eq_single (a, b)]
  · intro ij hij hne
    rw [Finset.mem_antidiagonal] at hij
    obtain ⟨h1, h2, h3⟩ := hij
    rw [HahnSeries.mem_support] at h1 h2
    have ha : a ≤ ij.1 := not_lt.mp (fun hlt => h1 (hx _ hlt))
    have hb : b ≤ ij.2 := not_lt.mp (fun hlt => h2 (hy _ hlt))
    exfalso
    apply hne
    refine Prod.ext ?_ ?_
    · show ij.1 = a
      omega
    · show ij.2 = b
      omega
  · intro hn
    rw [Finset.mem_antidiagonal, not_and, not_and] at hn
    by_cases hxa : x.coeff a = 0
    · rw [hxa, zero_mul]
    by_cases hyb : y.coeff b = 0
    · rw [hyb, mul_zero]
    exact absurd rfl (hn (by rw [HahnSeries.mem_support]; exact hxa) (by rw [HahnSeries.mem_support]; exact hyb))

theorem coeff_pow_of_suppGE_zero {x : LaurentSeries R} (hx : SuppGE 0 x) :
    ∀ m : ℕ, (x ^ m).coeff 0 = (x.coeff 0) ^ m
  | 0 => by
      rw [pow_zero, pow_zero]
      have h : (HahnSeries.C (1 : R) : LaurentSeries R).coeff 0 = 1 := by
        rw [HahnSeries.C_apply, HahnSeries.coeff_single_same]
      rwa [map_one] at h
  | m + 1 => by
      rw [pow_succ, pow_succ, ← coeff_pow_of_suppGE_zero hx m]
      have h := coeff_mul_of_suppGE (hx.pow0 m) hx
      rwa [add_zero] at h

theorem coeff_C_zero (r : R) : (HahnSeries.C r : LaurentSeries R).coeff 0 = r := by
  rw [HahnSeries.C_apply, HahnSeries.coeff_single_same]

theorem coeff_one_zero : (1 : LaurentSeries R).coeff 0 = 1 := by
  have h := coeff_C_zero (1 : R); rwa [map_one] at h

end Supp

section Expansions

theorem suppGE_lambdaInt_and_coeff : SuppGE 1 lambdaInt ∧ lambdaInt.coeff 1 = 1 := by

  set A : LaurentSeries ℤ := HahnSeries.ofPowerSeries ℤ ℤ etaProd ^ 8 with hA
  set X : LaurentSeries ℤ := qExpand ℤ 4 (HahnSeries.ofPowerSeries ℤ ℤ etaProd ^ 16) with hX
  set Y : LaurentSeries ℤ := qExpand ℤ 2 (HahnSeries.ofPowerSeries ℤ ℤ dedekindEtaUnitInv) with hY
  have hdef : lambdaInt = HahnSeries.single 1 1 * (A * (X * Y)) := by
    rw [lambdaInt]; simp only [mul_assoc, hA, hX, hY]
  have hE : SuppGE 0 (HahnSeries.ofPowerSeries ℤ ℤ etaProd) := SuppGE.ofPowerSeries' _
  have hE0 : (HahnSeries.ofPowerSeries ℤ ℤ etaProd).coeff 0 = 1 := by
    rw [show (0 : ℤ) = ((0 : ℕ) : ℤ) from rfl, HahnSeries.ofPowerSeries_apply_coeff,
      PowerSeries.coeff_zero_eq_constantCoeff, constantCoeff_etaProd]
  have hAs : SuppGE 0 A := hE.pow0 8
  have hA0 : A.coeff 0 = 1 := by rw [hA, coeff_pow_of_suppGE_zero hE, hE0, one_pow]
  have hXs : SuppGE 0 X := by rw [hX]; simpa using (hE.pow0 16).qExpand' 4
  have hX0 : X.coeff 0 = 1 := by
    have h := qExpand_coeff_mul 4 (HahnSeries.ofPowerSeries ℤ ℤ etaProd ^ 16) 0
    rw [mul_zero] at h
    rw [hX, h, coeff_pow_of_suppGE_zero hE, hE0, one_pow]
  have hD : SuppGE 0 (HahnSeries.ofPowerSeries ℤ ℤ dedekindEtaUnitInv) := SuppGE.ofPowerSeries' _
  have hYs : SuppGE 0 Y := by rw [hY]; simpa using hD.qExpand' 2
  have hY0 : Y.coeff 0 = 1 := by
    have h := qExpand_coeff_mul 2 (HahnSeries.ofPowerSeries ℤ ℤ dedekindEtaUnitInv) 0
    rw [mul_zero] at h
    rw [hY, h, show (0 : ℤ) = ((0 : ℕ) : ℤ) from rfl, HahnSeries.ofPowerSeries_apply_coeff,
      PowerSeries.coeff_zero_eq_constantCoeff, constantCoeff_dedekindEtaUnitInv]
  have hZs : SuppGE 0 (A * (X * Y)) := by simpa using hAs.mul (hXs.mul hYs)
  have hZ0 : (A * (X * Y)).coeff 0 = 1 := by
    have h1 := coeff_mul_of_suppGE hXs hYs
    rw [add_zero] at h1
    have h2 := coeff_mul_of_suppGE hAs (hXs.mul hYs)
    simp only [add_zero] at h2
    rw [h2, h1, hA0, hX0, hY0]; ring
  refine ⟨?_, ?_⟩
  · rw [hdef]
    have h := (SuppGE.single' (R := ℤ) 1 1).mul hZs
    rwa [add_zero] at h
  · rw [hdef]
    have h := coeff_mul_of_suppGE (SuppGE.single' (R := ℤ) 1 1) hZs
    rw [add_zero] at h
    rw [h, HahnSeries.coeff_single_same, hZ0, one_mul]

theorem suppGE_mu : SuppGE 1 (lambdaModC ℚ) :=
  suppGE_lambdaInt_and_coeff.1.laurentMap' _

theorem coeff_mu_one : (lambdaModC ℚ).coeff 1 = 1 := by
  show (laurentMap (Int.castRingHom ℚ) lambdaInt).coeff 1 = 1
  rw [laurentMap_coeff, suppGE_lambdaInt_and_coeff.2, map_one]

end Expansions

section MuPowers

theorem coeff_pow_of_suppGE {R : Type*} [CommRing R] {a : ℤ} {x : LaurentSeries R} (hx : SuppGE a x) :
    ∀ m : ℕ, (x ^ m).coeff (m * a) = (x.coeff a) ^ m
  | 0 => by
      rw [pow_zero, pow_zero, Nat.cast_zero, zero_mul]
      exact coeff_one_zero
  | m + 1 => by
      rw [pow_succ, pow_succ, ← coeff_pow_of_suppGE hx m, Nat.cast_succ, add_mul, one_mul]
      exact coeff_mul_of_suppGE (hx.pow m) hx

theorem suppGE_mu_pow (i : ℕ) : SuppGE (i : ℤ) (lambdaModC ℚ ^ i) := by
  simpa using suppGE_mu.pow i

theorem coeff_mu_pow_self (i : ℕ) : (lambdaModC ℚ ^ i).coeff (i : ℤ) = 1 := by
  have h := coeff_pow_of_suppGE suppGE_mu i
  rw [mul_one] at h
  rw [h, coeff_mu_one, one_pow]

theorem coeff_mu_pow_int (i : ℕ) (n : ℤ) : (lambdaModC ℚ ^ i).coeff n = ((lambdaInt ^ i).coeff n : ℚ) := by
  rw [lambdaModC, ← map_pow, laurentMap_coeff]
  rfl

theorem algebraMap_laurentSeries_eq_single (c : ℚ) :
    algebraMap ℚ (LaurentSeries ℚ) c = HahnSeries.single 0 c := by
  have h1 : algebraMap ℚ (PowerSeries ℚ) c = PowerSeries.C c := by simp
  rw [HahnSeries.algebraMap_apply', h1, HahnSeries.ofPowerSeries_C]
  rfl

theorem coeff_aeval_mu (P : Polynomial ℚ) (k : ℕ) :
    (Polynomial.aeval (lambdaModC ℚ) P).coeff (k : ℤ)
      = ∑ i ∈ Finset.range (P.natDegree + 1), P.coeff i * (lambdaModC ℚ ^ i).coeff (k : ℤ) := by
  rw [Polynomial.aeval_def, Polynomial.eval₂_eq_sum_range, HahnSeries.coeff_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [algebraMap_laurentSeries_eq_single, HahnSeries.coeff_single_zero_mul]

theorem coeff_mu_pow_of_lt {i : ℕ} {k : ℤ} (hk : k < i) : (lambdaModC ℚ ^ i).coeff k = 0 :=
  suppGE_mu_pow i k hk

end MuPowers

theorem ldescent (P : Polynomial ℚ) (hP : PhiGen.IntCoeffs (Polynomial.aeval (lambdaModC ℚ) P)) :
    ∀ k : ℕ, ∃ z : ℤ, P.coeff k = (z : ℚ) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k IH =>
    by_cases hk : P.natDegree < k
    · exact ⟨0, by rw [Polynomial.coeff_eq_zero_of_natDegree_lt hk, Int.cast_zero]⟩
    push_neg at hk
    have hkmem : k ∈ Finset.range (P.natDegree + 1) := Finset.mem_range.mpr (by omega)

    let zP : ℕ → ℤ := fun i => if h : i < k then Classical.choose (IH i h) else 0
    have hzP : ∀ i, i < k → P.coeff i = (zP i : ℚ) := by
      intro i hi
      show P.coeff i = ((if h : i < k then Classical.choose (IH i h) else 0 : ℤ) : ℚ)
      rw [dif_pos hi]
      exact Classical.choose_spec (IH i hi)

    have hterm : ∀ i ∈ (Finset.range (P.natDegree + 1)).erase k,
        P.coeff i * (lambdaModC ℚ ^ i).coeff (k : ℤ) = ((zP i * (lambdaInt ^ i).coeff (k : ℤ) : ℤ) : ℚ) := by
      intro i hi
      rw [Finset.mem_erase] at hi
      rcases lt_or_gt_of_ne hi.1 with hlt | hgt
      · rw [hzP i hlt, coeff_mu_pow_int]; push_cast; ring
      · rw [coeff_mu_pow_of_lt (by exact_mod_cast hgt), mul_zero]
        have : (lambdaInt ^ i).coeff (k : ℤ) = 0 := by
          have h := coeff_mu_pow_int i (k : ℤ)
          rw [coeff_mu_pow_of_lt (by exact_mod_cast hgt)] at h
          exact_mod_cast h.symm
        rw [this, mul_zero, Int.cast_zero]
    obtain ⟨zT, hzT⟩ := hP (k : ℤ)
    have hsum := coeff_aeval_mu P k
    rw [hzT, ← Finset.add_sum_erase _ _ hkmem, coeff_mu_pow_self, mul_one, Finset.sum_congr rfl hterm] at hsum
    refine ⟨zT - ∑ i ∈ (Finset.range (P.natDegree + 1)).erase k, zP i * (lambdaInt ^ i).coeff (k : ℤ), ?_⟩
    push_cast at hsum ⊢
    linarith

end LambdaE2Sol

end

open ModularCurve ModularCurve.PhiGen LambdaE2Sol in
theorem solution (P : Polynomial ℚ)
    (hP : IntCoeffs (Polynomial.aeval (lambdaModC ℚ) P)) (k : ℕ) : ∃ z : ℤ, P.coeff k = (z : ℚ) :=
  LambdaE2Sol.ldescent P hP k
