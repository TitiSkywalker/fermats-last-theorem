import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Bundled
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AddMonoidHom_exists_basis_apply_eq_self_of_map_smul_eq_pow_smul_of_isAlgClosed

set_option autoImplicit false

noncomputable section

open Polynomial Module

universe u v

namespace P2mKcLangSemilinear

variable {p : ℕ} [hp : Fact p.Prime] {k : Type u} [Field k] [IsAlgClosed k] [CharP k p]

omit [CharP k p] in
theorem exists_pthRoot (c : k) : ∃ d : k, d ^ p = c :=
  IsAlgClosed.exists_pow_nat_eq c hp.out.pos

section General

variable {V : Type v} [AddCommGroup V] [Module k V]

def iter (φ : V →+ V) : ℕ → (V →+ V)
  | 0 => AddMonoidHom.id V
  | n + 1 => φ.comp (iter φ n)

theorem iter_zero (φ : V →+ V) (x : V) : iter φ 0 x = x := rfl

def pseq (p : ℕ) (a : ℕ → k) : ℕ → k[X]
  | 0 => C (a 0) * X ^ p
  | i + 1 => pseq p a i ^ p + C (a (i + 1)) * X ^ p

omit hp [IsAlgClosed k] [CharP k p] in
@[scoped simp] theorem pseq_zero (a : ℕ → k) : pseq p a 0 = C (a 0) * X ^ p := rfl

omit hp [IsAlgClosed k] [CharP k p] in
@[scoped simp] theorem pseq_succ (a : ℕ → k) (i : ℕ) :
    pseq p a (i + 1) = pseq p a i ^ p + C (a (i + 1)) * X ^ p := rfl

omit [IsAlgClosed k] [CharP k p] in
theorem X_pow_dvd_pseq (a : ℕ → k) (i : ℕ) : X ^ p ∣ pseq p a i := by
  induction i with
  | zero => exact Dvd.intro_left _ rfl
  | succ i ih => exact dvd_add (dvd_pow ih hp.out.ne_zero) (Dvd.intro_left _ rfl)

omit [IsAlgClosed k] [CharP k p] in
theorem coeff_pseq_eq_zero (a : ℕ → k) (i : ℕ) {n : ℕ} (hn : n < p) : (pseq p a i).coeff n = 0 := by
  obtain ⟨q, hq⟩ := X_pow_dvd_pseq (p := p) a i
  rw [hq, coeff_X_pow_mul', if_neg (not_le.mpr hn)]

omit [IsAlgClosed k] [CharP k p] in
theorem natDegree_pseq (a : ℕ → k) (ha : a 0 ≠ 0) (i : ℕ) :
    (pseq p a i).natDegree = p ^ (i + 1) := by
  induction i with
  | zero =>
    rw [pseq_zero, natDegree_C_mul_X_pow p (a 0) ha, zero_add, pow_one]
  | succ i ih =>
    rw [pseq_succ]
    have hdeg : (pseq p a i ^ p).natDegree = p ^ (i + 1 + 1) := by
      rw [natDegree_pow, ih, ← pow_succ']
    rw [natDegree_add_eq_left_of_natDegree_lt, hdeg]
    rw [hdeg]
    calc (C (a (i + 1)) * X ^ p).natDegree ≤ p := natDegree_C_mul_X_pow_le _ _
      _ < p ^ (i + 1 + 1) := by
        have h1 : p ^ 1 < p ^ (i + 1 + 1) := Nat.pow_lt_pow_right hp.out.one_lt (by omega)
        rwa [pow_one] at h1

omit hp [IsAlgClosed k] [CharP k p] in

theorem eval_pseq_succ (a : ℕ → k) (i : ℕ) (s : k) :
    (pseq p a (i + 1)).eval s = ((pseq p a i).eval s) ^ p + a (i + 1) * s ^ p := by
  rw [pseq_succ, eval_add, eval_pow, eval_mul, eval_C, eval_pow, eval_X]

omit hp [IsAlgClosed k] [CharP k p] in
theorem eval_pseq_zero (a : ℕ → k) (s : k) : (pseq p a 0).eval s = a 0 * s ^ p := by
  rw [pseq_zero, eval_mul, eval_C, eval_pow, eval_X]

omit [CharP k p] in

theorem exists_ne_zero_eval_pseq_eq (a : ℕ → k) (ha : a 0 ≠ 0) (m : ℕ) :
    ∃ s : k, s ≠ 0 ∧ (pseq p a m).eval s = s := by
  set Q : k[X] := pseq p a m - X with hQ
  set R : k[X] := divX Q with hR
  have hQ0 : Q.coeff 0 = 0 := by
    rw [hQ, coeff_sub, coeff_pseq_eq_zero a m hp.out.pos, coeff_X_zero, sub_zero]
  have hR0 : R.coeff 0 = -1 := by
    rw [hR, coeff_divX, zero_add, hQ, coeff_sub, coeff_pseq_eq_zero a m hp.out.one_lt, coeff_X_one,
      zero_sub]
  have hQdeg : Q.natDegree = p ^ (m + 1) := by
    rw [hQ, natDegree_sub_eq_left_of_natDegree_lt, natDegree_pseq a ha m]
    rw [natDegree_pseq a ha m, natDegree_X]
    exact Nat.one_lt_pow (Nat.succ_ne_zero m) hp.out.one_lt
  have hRdeg : R.degree ≠ 0 := by
    intro h0
    have h1 : R.natDegree = 0 := natDegree_eq_zero_iff_degree_le_zero.mpr h0.le
    rw [hR, natDegree_divX_eq_natDegree_tsub_one, hQdeg] at h1
    have h2 : 2 ≤ p ^ (m + 1) := by
      calc 2 ≤ p := hp.out.two_le
        _ = p ^ 1 := (pow_one p).symm
        _ ≤ p ^ (m + 1) := Nat.pow_le_pow_right hp.out.pos (by omega)
    omega
  obtain ⟨s, hs⟩ := IsAlgClosed.exists_root R hRdeg
  refine ⟨s, fun hs0 => ?_, ?_⟩
  · rw [hs0, IsRoot.def, ← coeff_zero_eq_eval_zero, hR0] at hs
    exact one_ne_zero (neg_eq_zero.mp hs)
  · have hQs : Q.eval s = 0 := by
      have := congrArg (eval s) (divX_mul_X_add Q)
      rw [eval_add, eval_mul, eval_X, eval_C, hQ0, add_zero] at this
      rw [← this, ← hR, hs.eq_zero]
      exact zero_mul s
    rw [hQ, eval_sub, eval_X] at hQs
    exact sub_eq_zero.mp hQs

section Step1

variable [FiniteDimensional k V] (φ : V →+ V)
  (hφ : ∀ (c : k) (x : V), φ (c • x) = c ^ p • φ x) (hinj : Function.Injective φ)

def orb (φ : V →+ V) (w : V) (M : ℕ) : Fin M → V := fun i => iter φ i w

def Dep (φ : V →+ V) (w : V) (m : ℕ) : Prop := iter φ m w ∈ Submodule.span k (Set.range (orb φ w m))

omit [IsAlgClosed k] [CharP k p] [FiniteDimensional k V] in
theorem orb_succ_eq_snoc (w : V) (M : ℕ) :
    (orb φ w (M + 1) : Fin (M + 1) → V) = Fin.snoc (orb φ w M) (iter φ M w) := by
  funext i
  refine Fin.lastCases ?_ (fun j => ?_) i
  · rw [Fin.snoc_last]
    rfl
  · rw [Fin.snoc_castSucc]
    rfl

omit [IsAlgClosed k] [CharP k p] [FiniteDimensional k V] in

theorem linearIndependent_orb (w : V) (M : ℕ) (h : ∀ m, m < M → ¬ Dep (k := k) φ w m) :
    LinearIndependent k (orb φ w M) := by
  induction M with
  | zero => exact linearIndependent_empty_type
  | succ M ih =>
    rw [orb_succ_eq_snoc, linearIndependent_finSnoc]
    exact ⟨ih fun m hm => h m (Nat.lt_succ_of_lt hm), h M (Nat.lt_succ_self M)⟩

omit [IsAlgClosed k] [CharP k p] in
theorem exists_dep (w : V) : ∃ m, Dep (k := k) φ w m := by
  by_contra hno
  push Not at hno
  have hli := linearIndependent_orb (k := k) φ w (finrank k V + 1) fun m _ => hno m
  have := hli.fintype_card_le_finrank
  rw [Fintype.card_fin] at this
  omega

omit [CharP k p] in
include hφ hinj in

theorem exists_ne_zero_fixed (w : V) (hw : w ≠ 0) : ∃ x : V, x ≠ 0 ∧ φ x = x := by
  classical

  obtain ⟨m', hm, hmin⟩ : ∃ m', Dep (k := k) φ w (m' + 1) ∧ ∀ j, j < m' + 1 → ¬ Dep (k := k) φ w j := by
    let m := Nat.find (exists_dep (k := k) φ w)
    have hm : Dep (k := k) φ w m := Nat.find_spec (exists_dep (k := k) φ w)
    have hmin : ∀ j, j < m → ¬ Dep (k := k) φ w j := fun j hj => Nat.find_min (exists_dep φ w) hj
    obtain ⟨m', hm'⟩ : ∃ m', m = m' + 1 := by
      refine Nat.exists_eq_succ_of_ne_zero fun h0 => hw ?_
      have hm0 : Dep (k := k) φ w 0 := h0 ▸ hm
      rw [Dep, iter_zero] at hm0
      have hempty : Set.range (orb φ w 0) = ∅ := Set.range_eq_empty _
      rw [hempty, Submodule.span_empty] at hm0
      exact (Submodule.mem_bot k).mp hm0
    refine ⟨m', hm' ▸ hm, fun j hj => hmin j ?_⟩
    rw [hm']
    exact hj
  have hli : LinearIndependent k (orb φ w (m' + 1)) := linearIndependent_orb φ w (m' + 1) hmin

  obtain ⟨af, haf⟩ := (Submodule.mem_span_range_iff_exists_fun k).mp hm
  let a : ℕ → k := fun i => if h : i < m' + 1 then af ⟨i, h⟩ else 0
  have ha_apply : ∀ i : Fin (m' + 1), a i = af i := fun i => by
    show (if h : (i : ℕ) < m' + 1 then af ⟨i, h⟩ else 0) = af i
    rw [dif_pos i.isLt]

  have ha0 : a 0 ≠ 0 := by
    intro h0
    apply hmin m' (Nat.lt_succ_self m')

    have hd : ∀ j : Fin m', ∃ d : k, d ^ p = af j.succ := fun j => exists_pthRoot _
    choose d hdp using hd
    have hsum : iter φ (m' + 1) w = φ (∑ j : Fin m', d j • orb φ w m' j) := by
      rw [← haf, map_sum, Fin.sum_univ_succ]
      have h00 : af 0 = 0 := by rw [← ha_apply 0]; exact h0
      rw [h00, zero_smul, zero_add]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [hφ, hdp j]
      rfl
    have heq := hinj hsum
    show iter φ m' w ∈ Submodule.span k (Set.range (orb φ w m'))
    rw [heq]
    exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)

  obtain ⟨s, hs0, hs⟩ := exists_ne_zero_eval_pseq_eq (p := p) a ha0 m'

  let c : Fin (m' + 1) → k := fun i => (pseq p a i).eval s
  refine ⟨∑ i : Fin (m' + 1), c i • orb φ w (m' + 1) i, ?_, ?_⟩
  ·
    intro hzero
    have hall := (Fintype.linearIndependent_iff.mp hli) c hzero (Fin.last m')
    apply hs0
    rw [← hs]
    exact hall
  ·
    rw [map_sum]

    have hstep : ∀ i : Fin (m' + 1), φ (c i • orb φ w (m' + 1) i) = (c i) ^ p • iter φ ((i : ℕ) + 1) w := by
      intro i
      rw [hφ]
      rfl
    simp only [hstep]
    rw [Fin.sum_univ_castSucc]

    have hlast : (c (Fin.last m')) ^ p • iter φ ((Fin.last m' : ℕ) + 1) w =
        ∑ i : Fin (m' + 1), (s ^ p * a i) • orb φ w (m' + 1) i := by
      have hc : c (Fin.last m') = s := hs
      rw [hc, Fin.val_last, ← haf, Finset.smul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [smul_smul, ha_apply]
    rw [hlast, Fin.sum_univ_succ (f := fun i => (s ^ p * a ↑i) • orb φ w (m' + 1) i),
      Fin.sum_univ_succ (f := fun i => c i • orb φ w (m' + 1) i)]

    have hc0 : c 0 = a 0 * s ^ p := eval_pseq_zero (p := p) a s
    have hcsucc : ∀ j : Fin m', c j.succ = (c (Fin.castSucc j)) ^ p + a ((j : ℕ) + 1) * s ^ p :=
      fun j => eval_pseq_succ (p := p) a j s
    have hB : (s ^ p * a ((0 : Fin (m' + 1)) : ℕ)) • orb φ w (m' + 1) 0 = c 0 • orb φ w (m' + 1) 0 := by
      rw [hc0, mul_comm]
      rfl
    have hD : ∑ j : Fin m', c j.succ • orb φ w (m' + 1) j.succ =
        ∑ j : Fin m', c (Fin.castSucc j) ^ p • iter φ ((Fin.castSucc j : ℕ) + 1) w +
          ∑ j : Fin m', (s ^ p * a ((j.succ : Fin (m' + 1)) : ℕ)) • orb φ w (m' + 1) j.succ := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [hcsucc j, add_smul, mul_comm (a _) _]
      rfl
    rw [hB, hD]
    abel

end Step1

end General

theorem exists_basis_aux (n : ℕ) :
    ∀ (V : Type v) [AddCommGroup V] [Module k V] [FiniteDimensional k V],
      finrank k V = n → ∀ (φ : V →+ V), (∀ (c : k) (x : V), φ (c • x) = c ^ p • φ x) →
        Function.Injective φ → ∃ b : Basis (Fin n) k V, ∀ i, φ (b i) = b i := by
  induction n with
  | zero =>
    intro V _ _ _ hV φ _ _
    haveI : Subsingleton V := Module.finrank_zero_iff.mp hV
    exact ⟨Basis.empty V, fun i => i.elim0⟩
  | succ n ih =>
    intro V _ _ _ hV φ hφ hinj
    classical

    obtain ⟨w, hw⟩ : ∃ w : V, w ≠ 0 := by
      by_contra hno
      push Not at hno
      haveI : Subsingleton V := ⟨fun a b => by rw [hno a, hno b]⟩
      rw [Module.finrank_zero_of_subsingleton] at hV
      exact Nat.succ_ne_zero n hV.symm
    obtain ⟨v, hv0, hv⟩ := exists_ne_zero_fixed (k := k) φ hφ hinj w hw

    let S : Submodule k V := k ∙ v
    haveI : RingHomSurjective (frobenius k p) := ⟨surjective_frobenius k p⟩
    let φl : V →ₛₗ[frobenius k p] V :=
      { toFun := φ, map_add' := φ.map_add, map_smul' := fun c x => hφ c x }
    have hφl : ∀ x, φl x = φ x := fun _ => rfl
    have hS : S ≤ S.comap φl := by
      rw [Submodule.span_singleton_le_iff_mem, Submodule.mem_comap, hφl, hv]
      exact Submodule.mem_span_singleton_self v
    let ψl : V ⧸ S →ₛₗ[frobenius k p] V ⧸ S := S.mapQ S φl hS
    have hψmk : ∀ x, ψl (Submodule.Quotient.mk x) = Submodule.Quotient.mk (φ x) := fun x => rfl
    let ψ : V ⧸ S →+ V ⧸ S := ψl.toAddMonoidHom
    have hψ : ∀ (c : k) (y : V ⧸ S), ψ (c • y) = c ^ p • ψ y := fun c y => ψl.map_smulₛₗ c y

    have hψinj : Function.Injective ψ := by
      rw [injective_iff_map_eq_zero]
      intro y hy
      obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective S y
      change ψl (Submodule.Quotient.mk x) = 0 at hy
      rw [hψmk, Submodule.Quotient.mk_eq_zero, Submodule.mem_span_singleton] at hy
      obtain ⟨c, hc⟩ := hy
      obtain ⟨d, rfl⟩ := exists_pthRoot (p := p) c
      have hx : x = d • v := hinj (by rw [hφ, hv, hc])
      rw [Submodule.Quotient.mk_eq_zero, hx]
      exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self v)

    have hdim : finrank k (V ⧸ S) = n := by
      have h1 := Submodule.finrank_quotient_add_finrank S
      rw [finrank_span_singleton hv0, hV] at h1
      omega

    obtain ⟨bq, hbq⟩ := ih (V ⧸ S) hdim ψ hψ hψinj

    have hlift : ∀ i : Fin n, ∃ u : V, Submodule.Quotient.mk u = bq i ∧ φ u = u := by
      intro i
      obtain ⟨w', hw'⟩ := Submodule.Quotient.mk_surjective S (bq i)
      have hdiff : φ w' - w' ∈ S := by
        rw [← Submodule.Quotient.eq S, ← hψmk, hw']
        exact hbq i
      obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp hdiff

      have h1 : (X ^ p - X : k[X]).degree = (p : WithBot ℕ) := by
        rw [degree_sub_eq_left_of_degree_lt, degree_X_pow]
        rw [degree_X_pow, degree_X]
        exact_mod_cast hp.out.one_lt
      have hdeg : (X ^ p - X + C c : k[X]).degree ≠ 0 := by
        rw [degree_add_C (by rw [h1]; exact_mod_cast hp.out.pos), h1]
        exact_mod_cast hp.out.ne_zero
      obtain ⟨t, ht⟩ := IsAlgClosed.exists_root _ hdeg
      rw [IsRoot.def, eval_add, eval_sub, eval_pow, eval_X, eval_C] at ht
      refine ⟨w' + t • v, ?_, ?_⟩
      · rw [← hw', Submodule.Quotient.eq]
        rw [add_sub_cancel_left]
        exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self v)
      · rw [map_add, hφ, hv]
        have hφw : φ w' = w' + c • v := by rw [hc]; abel
        rw [hφw, add_assoc, ← add_smul]
        congr 2

        have : t ^ p - t + c = 0 := ht
        linear_combination this
    choose u hu_mk hu_fix using hlift

    have hli_u : LinearIndependent k u := by
      have hcomp : (S.mkQ : V → V ⧸ S) ∘ u = bq := funext fun i => hu_mk i
      exact LinearIndependent.of_comp S.mkQ (by rw [hcomp]; exact bq.linearIndependent)
    have hv_notin : v ∉ Submodule.span k (Set.range u) := by
      intro hmem
      obtain ⟨cf, hcf⟩ := (Submodule.mem_span_range_iff_exists_fun k).mp hmem
      have himg := congrArg (S.mkQ : V → V ⧸ S) hcf
      simp only [map_sum, map_smul, Submodule.mkQ_apply, hu_mk] at himg
      have hv0' : Submodule.Quotient.mk (p := S) v = 0 :=
        (Submodule.Quotient.mk_eq_zero S).mpr (Submodule.mem_span_singleton_self v)
      rw [hv0'] at himg
      have hall := Fintype.linearIndependent_iff.mp bq.linearIndependent cf himg
      apply hv0
      rw [← hcf]
      exact Finset.sum_eq_zero fun i _ => by rw [hall i, zero_smul]
    have hli : LinearIndependent k (Fin.cons v u : Fin (n + 1) → V) :=
      linearIndependent_finCons.mpr ⟨hli_u, hv_notin⟩
    have hcard : Fintype.card (Fin (n + 1)) = finrank k V := by rw [Fintype.card_fin, hV]
    refine ⟨basisOfLinearIndependentOfCardEqFinrank hli hcard, fun i => ?_⟩
    rw [coe_basisOfLinearIndependentOfCardEqFinrank]
    refine Fin.cases ?_ (fun j => ?_) i
    · rw [Fin.cons_zero, hv]
    · rw [Fin.cons_succ, hu_fix]

end P2mKcLangSemilinear
p2m_reactivate "P2MW.S_AddMonoidHom_exists_basis_apply_eq_self_of_map_smul_eq_pow_smul_of_isAlgClosed.P2mKcLangSemilinear"

theorem solution
    (p : ℕ) [Fact p.Prime] (k : Type u) [Field k] [IsAlgClosed k] [CharP k p]
    (V : Type v) [AddCommGroup V] [Module k V] [FiniteDimensional k V]
    (φ : V →+ V) (hφ : ∀ (c : k) (x : V), φ (c • x) = c ^ p • φ x)
    (hinj : Function.Injective φ) :
    ∃ b : Module.Basis (Fin (Module.finrank k V)) k V, ∀ i, φ (b i) = b i :=
  P2mKcLangSemilinear.exists_basis_aux (p := p) (Module.finrank k V) V rfl φ hφ hinj

end
p2m_reactivate "P2MW.S_AddMonoidHom_exists_basis_apply_eq_self_of_map_smul_eq_pow_smul_of_isAlgClosed.P2mKcLangSemilinear"

end S_AddMonoidHom_exists_basis_apply_eq_self_of_map_smul_eq_pow_smul_of_isAlgClosed
end P2MW

-- merged from Theorems/Thm_AddMonoidHom_exists_basis_apply_eq_self_of_map_smul_eq_pow_smul_of_isAlgClosed.lean
section
set_option autoImplicit false

universe u v

theorem AddMonoidHom.exists_basis_apply_eq_self_of_map_smul_eq_pow_smul_of_isAlgClosed
    (p : ℕ) [Fact p.Prime] (k : Type u) [Field k] [IsAlgClosed k] [CharP k p]
    (V : Type v) [AddCommGroup V] [Module k V] [FiniteDimensional k V]
    (φ : V →+ V) (hφ : ∀ (c : k) (x : V), φ (c • x) = c ^ p • φ x)
    (hinj : Function.Injective φ) :
    ∃ b : Module.Basis (Fin (Module.finrank k V)) k V, ∀ i, φ (b i) = b i := by p2m_exact_reverting @_root_.P2MW.S_AddMonoidHom_exists_basis_apply_eq_self_of_map_smul_eq_pow_smul_of_isAlgClosed.solution

end
