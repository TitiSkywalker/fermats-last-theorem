import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.Pi.Interval
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_WeierstrassCurve_OddOrderSummingSet
import Definitions.Def_WeierstrassCurve_EDSEngine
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
import Definitions.Def_Compat_Mathlib430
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
namespace P2MW.S_WeierstrassCurve_prod_X_sub_C_coordsOrZero_nsmul_eq_of_zmultiples_eq
attribute [-instance] WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly
attribute [-simp] compl₂EDSAux_neg_two compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

noncomputable section

open Polynomial WeierstrassCurve

namespace P2MtkGenKernel

universe u

variable {F : Type u} [Field F] [DecidableEq F] (W : WeierstrassCurve F) [W.IsElliptic]
variable {N : ℕ} (Q : W.toAffine.Point)

abbrev xOf (P : W.toAffine.Point) : F := (P.coordsOrZero).1

theorem xOf_neg (P : W.toAffine.Point) : xOf W (-P) = xOf W P := by
  rcases P with _ | ⟨x, y, h⟩
  · rfl
  · rw [Affine.Point.neg_some]; rfl

variable (p : ℕ) [Fact p.Prime]

variable (k : ℕ)

end P2MtkGenKernel

namespace TFormsSym

open Finset

def A (p k : ℕ) : Finset ℕ := (Finset.Icc 1 (p ^ k / 2)).filter (fun a => ¬ p ∣ a)

theorem mem_A {p k a : ℕ} : a ∈ A p k ↔ (1 ≤ a ∧ a ≤ p ^ k / 2) ∧ ¬ p ∣ a := by
  simp [A, Finset.mem_filter, Finset.mem_Icc]

def foldVal {n : ℕ} (t : ZMod n) : ℕ := min t.val (n - t.val)

theorem foldVal_cast_eq {n : ℕ} [NeZero n] (t : ZMod n) :
    ((foldVal t : ℕ) : ZMod n) = t ∨ ((foldVal t : ℕ) : ZMod n) = -t := by
  unfold foldVal
  rcases le_total t.val (n - t.val) with h | h
  · left; rw [min_eq_left h, ZMod.natCast_zmod_val]
  · right; rw [min_eq_right h]
    rcases eq_or_ne t 0 with rfl | ht
    · simp
    · rw [show n - t.val = (-t).val by rw [ZMod.neg_val, if_neg ht], ZMod.natCast_zmod_val]

theorem map_A_mul_unit_eq {α : Type*} (p k : ℕ) (hp : p.Prime) [NeZero (p ^ k)]
    (s : ZMod (p ^ k)) (hs : IsUnit s) (G : ZMod (p ^ k) → α) (hG : ∀ t, G (-t) = G t) :
    Multiset.map (fun a : ℕ => G ((a : ZMod (p ^ k)) * s)) (A p k).val =
      Multiset.map (fun a : ℕ => G (a : ZMod (p ^ k))) (A p k).val := by
  classical

  set σ : ℕ → ℕ := fun a => foldVal ((a : ZMod (p ^ k)) * s) with hσ
  have hGσ : ∀ a, G ((σ a : ℕ) : ZMod (p ^ k)) = G ((a : ZMod (p ^ k)) * s) := by
    intro a
    rcases foldVal_cast_eq ((a : ZMod (p ^ k)) * s) with h | h
    · rw [hσ]; simp only []; rw [h]
    · rw [hσ]; simp only []; rw [h, hG]
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · have : A p 0 = ∅ := by
      ext a
      constructor
      · intro ha
        obtain ⟨⟨h1, h2⟩, -⟩ := mem_A.mp ha
        rw [pow_zero] at h2
        omega
      · simp
    simp [this]
  have hn1 : 1 < p ^ k := Nat.one_lt_pow hk.ne' hp.one_lt
  haveI : Fact (1 < p ^ k) := ⟨hn1⟩
  have hunit_iff : ∀ a : ℕ, IsUnit (a : ZMod (p ^ k)) ↔ ¬ p ∣ a := by
    intro a
    rw [ZMod.isUnit_iff_coprime, Nat.coprime_pow_right_iff hk, Nat.coprime_comm, hp.coprime_iff_not_dvd]
  have hs0 : s ≠ 0 := hs.ne_zero

  have hval_lt : ∀ t : ZMod (p ^ k), t.val < p ^ k := fun t => ZMod.val_lt t
  have hfold_mem : ∀ t : ZMod (p ^ k), IsUnit t → foldVal t ∈ A p k := by
    intro t ht
    have ht0 : t ≠ 0 := ht.ne_zero
    have hv0 : t.val ≠ 0 := (ZMod.val_ne_zero t).mpr ht0
    have hvlt := hval_lt t
    rw [mem_A]
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · unfold foldVal; exact le_min (Nat.one_le_iff_ne_zero.mpr hv0) (by omega)
    · unfold foldVal
      rcases le_total t.val (p ^ k - t.val) with h | h
      · rw [min_eq_left h]; omega
      · rw [min_eq_right h]; omega
    · rw [← hunit_iff]
      rcases foldVal_cast_eq t with h | h
      · rw [h]; exact ht
      · rw [h]; exact ht.neg
  have hmemA : ∀ a ∈ A p k, σ a ∈ A p k := by
    intro a ha
    apply hfold_mem
    exact ((hunit_iff a).mpr (mem_A.mp ha).2).mul hs

  have hcast_inj : ∀ a b : ℕ, a ∈ A p k → b ∈ A p k →
      ((a : ZMod (p ^ k)) = b ∨ (a : ZMod (p ^ k)) = -b) → a = b := by
    intro a b ha hb h
    obtain ⟨⟨ha1, ha2⟩, -⟩ := mem_A.mp ha
    obtain ⟨⟨hb1, hb2⟩, -⟩ := mem_A.mp hb
    have halt : a < p ^ k := by omega
    have hblt : b < p ^ k := by omega
    rcases h with h | h
    · have := (ZMod.natCast_eq_natCast_iff' a b (p ^ k)).mp h
      rwa [Nat.mod_eq_of_lt halt, Nat.mod_eq_of_lt hblt] at this
    · have hab : ((a + b : ℕ) : ZMod (p ^ k)) = 0 := by push_cast; rw [h, neg_add_cancel]
      rw [ZMod.natCast_eq_zero_iff] at hab
      obtain ⟨c, hc⟩ := hab
      rcases Nat.eq_zero_or_pos c with rfl | hc0
      · omega
      · have : a + b ≥ p ^ k := by nlinarith
        omega
  have hinj : Set.InjOn σ (A p k) := by
    intro a ha b hb hab
    apply hcast_inj a b ha hb
    have hσa := foldVal_cast_eq ((a : ZMod (p ^ k)) * s)
    have hσb := foldVal_cast_eq ((b : ZMod (p ^ k)) * s)
    have e : ((σ a : ℕ) : ZMod (p ^ k)) = ((σ b : ℕ) : ZMod (p ^ k)) := by rw [hab]
    simp only [hσ] at e hσa hσb
    have key : (a : ZMod (p ^ k)) * s = b * s ∨ (a : ZMod (p ^ k)) * s = -(b * s) := by
      rcases hσa with ha' | ha' <;> rcases hσb with hb' | hb'
      · left; rw [← ha', ← hb', e]
      · right; rw [← ha', ← hb', e]
      · right; rw [← neg_neg ((a : ZMod (p ^ k)) * s), ← ha', e, hb']
      · left; rw [← neg_neg ((a : ZMod (p ^ k)) * s), ← ha', e, hb', neg_neg]
    rcases key with h | h
    · left; exact hs.mul_right_cancel h
    · right; rw [← neg_mul] at h; exact hs.mul_right_cancel h
  have himage : (A p k).image σ = A p k :=
    Finset.eq_of_subset_of_card_le (Finset.image_subset_iff.mpr hmemA)
      (by rw [Finset.card_image_of_injOn hinj])
  calc Multiset.map (fun a : ℕ => G ((a : ZMod (p ^ k)) * s)) (A p k).val
      = Multiset.map (fun a : ℕ => G ((σ a : ℕ) : ZMod (p ^ k))) (A p k).val :=
        Multiset.map_congr rfl (fun a _ => (hGσ a).symm)
    _ = Multiset.map (fun b : ℕ => G (b : ZMod (p ^ k))) (Multiset.map σ (A p k).val) := by
        rw [Multiset.map_map]; rfl
    _ = Multiset.map (fun b : ℕ => G (b : ZMod (p ^ k))) ((A p k).image σ).val := by
        rw [Finset.image_val_of_injOn hinj]
    _ = Multiset.map (fun a : ℕ => G (a : ZMod (p ^ k))) (A p k).val := by rw [himage]

end TFormsSym

namespace H34Delta

open Polynomial WeierstrassCurve

universe u

variable {F : Type u} [Field F] [DecidableEq F] (W : WeierstrassCurve F) [W.IsElliptic]

def fac (Q : W.toAffine.Point) (n : ℕ) (t : ZMod n) : F[X] := X - C (P2MtkGenKernel.xOf W (t.val • Q))

theorem fac_neg (Q : W.toAffine.Point) (n : ℕ) [NeZero n] (hQn : n • Q = 0) (t : ZMod n) :
    fac W Q n (-t) = fac W Q n t := by
  unfold fac
  rcases eq_or_ne t 0 with rfl | ht
  · simp
  · rw [ZMod.neg_val, if_neg ht]
    have : (n - t.val) • Q = -(t.val • Q) := by
      rw [eq_neg_iff_add_eq_zero, ← add_nsmul, Nat.sub_add_cancel (ZMod.val_lt t).le, hQn]
    rw [this, P2MtkGenKernel.xOf_neg]

theorem fac_natCast (Q : W.toAffine.Point) (n : ℕ) [NeZero n] (hQn : n • Q = 0) (a : ℕ) :
    fac W Q n (a : ZMod n) = X - C (P2MtkGenKernel.xOf W (a • Q)) := by
  unfold fac
  rw [ZMod.val_natCast]
  congr 2
  conv_rhs => rw [← Nat.mod_add_div a n, add_nsmul, mul_comm, mul_nsmul', hQn, nsmul_zero, add_zero]

end H34Delta

universe u

open Polynomial in
theorem solution
    {F : Type u} [Field F] [DecidableEq F] (W : WeierstrassCurve F) [W.IsElliptic]
    (p k : ℕ) [Fact p.Prime] (hpk : p ^ k ≠ 2)
    (Q Q' : W.toAffine.Point) (hQ : addOrderOf Q = p ^ k) (hQ' : addOrderOf Q' = p ^ k)
    (hQQ' : AddSubgroup.zmultiples Q = AddSubgroup.zmultiples Q') :
    ∏ a ∈ (Finset.Icc 1 (p ^ k / 2)).filter (fun a => ¬ p ∣ a), (X - C ((a • Q).coordsOrZero).1) =
      ∏ a ∈ (Finset.Icc 1 (p ^ k / 2)).filter (fun a => ¬ p ∣ a), (X - C ((a • Q').coordsOrZero).1) := by
  classical
  have hp : p.Prime := Fact.out
  haveI hnz : NeZero (p ^ k) := ⟨pow_ne_zero _ hp.ne_zero⟩
  rcases Nat.eq_zero_or_pos k with rfl | hk
  ·
    have : (Finset.Icc 1 (p ^ 0 / 2)).filter (fun a => ¬ p ∣ a) = ∅ := by
      ext a; simp only [Finset.mem_filter, Finset.mem_Icc, pow_zero, Finset.notMem_empty, iff_false, not_and]; omega
    rw [this, Finset.prod_empty, Finset.prod_empty]
  have hQn : (p ^ k) • Q = 0 := by rw [← hQ]; exact addOrderOf_nsmul_eq_zero Q

  have hmem : Q' ∈ AddSubgroup.zmultiples Q := by rw [hQQ']; exact AddSubgroup.mem_zmultiples Q'
  obtain ⟨m', hm'⟩ := AddSubgroup.mem_zmultiples_iff.mp hmem
  have hnZ : ((p ^ k : ℕ) : ℤ) ≠ 0 := by exact_mod_cast (NeZero.ne (p ^ k))
  set m : ℕ := (m' % ((p ^ k : ℕ) : ℤ)).toNat with hm
  have hmcast : ((m : ℕ) : ℤ) = m' % ((p ^ k : ℕ) : ℤ) := by
    rw [hm, Int.toNat_of_nonneg (Int.emod_nonneg _ hnZ)]
  have hQ'm : Q' = m • Q := by
    rw [← hm', ← natCast_zsmul, hmcast, ← hQ, mod_addOrderOf_zsmul]
  have hpm : ¬ p ∣ m := by
    intro hdvd
    have hkill : (p ^ (k - 1)) • Q' = 0 := by
      rw [hQ'm, ← mul_nsmul']
      obtain ⟨c, hc⟩ := hdvd
      rw [hc, show p ^ (k - 1) * (p * c) = p ^ k * c by
        rw [← mul_assoc, ← pow_succ, Nat.sub_add_cancel hk], mul_comm, mul_nsmul', hQn, nsmul_zero]
    have h1 : p ^ k ∣ p ^ (k - 1) := by rw [← hQ']; exact addOrderOf_dvd_of_nsmul_eq_zero hkill
    have h2 := Nat.le_of_dvd (pow_pos hp.pos _) h1
    have h3 : p ^ (k - 1) < p ^ k := Nat.pow_lt_pow_right hp.one_lt (by omega)
    omega
  have hunit : IsUnit ((m : ℕ) : ZMod (p ^ k)) := by
    rw [ZMod.isUnit_iff_coprime, Nat.coprime_pow_right_iff hk, Nat.coprime_comm, hp.coprime_iff_not_dvd]
    exact hpm

  have hL : ∀ a : ℕ, X - C ((a • Q).coordsOrZero).1 = H34Delta.fac W Q (p ^ k) (a : ZMod (p ^ k)) := by
    intro a; rw [H34Delta.fac_natCast W Q (p ^ k) hQn a]
  have hR : ∀ a : ℕ, X - C ((a • Q').coordsOrZero).1 =
      H34Delta.fac W Q (p ^ k) ((a : ZMod (p ^ k)) * ((m : ℕ) : ZMod (p ^ k))) := by
    intro a
    rw [← Nat.cast_mul, H34Delta.fac_natCast W Q (p ^ k) hQn (a * m), hQ'm, mul_nsmul']
  simp_rw [hL, hR]
  rw [Finset.prod_eq_multiset_prod, Finset.prod_eq_multiset_prod]
  congr 1
  exact (TFormsSym.map_A_mul_unit_eq p k hp ((m : ℕ) : ZMod (p ^ k)) hunit
    (H34Delta.fac W Q (p ^ k)) (H34Delta.fac_neg W Q (p ^ k) hQn)).symm
