import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Bundled
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.SumTwoSquares
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.NumberTheory.Zsqrtd.QuadraticReciprocity
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_End_exists_ne_zero_forall_apply_eq_smul_of_dual_comp_eq_smul

set_option autoImplicit false

namespace D1Body

variable {K : Type*} [Field K] {M : Type*} [AddCommGroup M] [Module K M] [FiniteDimensional K M]
  {R : Type*} [CommRing R] (T : R →+* Module.End K M) (a : R →+* K)

noncomputable def N (r : R) : Module.End K M := T r - a r • (1 : Module.End K M)

theorem N_apply (r : R) (x : M) : N T a r x = T r x - a r • x := by
  simp [N]

theorem T_mul_comm (r s : R) : T r * T s = T s * T r := by
  rw [← map_mul, ← map_mul, mul_comm]

theorem T_comm_apply (r s : R) (x : M) : T r (T s x) = T s (T r x) := by
  have h := congrArg (fun f : Module.End K M => f x) (T_mul_comm T r s)
  simpa using h

theorem N_T_comm (r s : R) (x : M) : N T a r (T s x) = T s (N T a r x) := by
  rw [N_apply, N_apply, T_comm_apply T r s x, map_sub, map_smul]

theorem N_pow_T_comm (r s : R) (k : ℕ) (x : M) : (N T a r ^ k) (T s x) = T s ((N T a r ^ k) x) := by
  induction k generalizing x with
  | zero => simp
  | succ k ih => rw [pow_succ, Module.End.mul_apply, Module.End.mul_apply, N_T_comm, ih]

def Stable (W : Submodule K M) : Prop := ∀ r : R, ∀ w ∈ W, T r w ∈ W

theorem N_mem {W : Submodule K M} (hW : Stable T W) (r : R) {w : M} (hw : w ∈ W) : N T a r w ∈ W := by
  rw [N_apply]
  exact W.sub_mem (hW r w hw) (W.smul_mem _ hw)

theorem N_pow_mem {W : Submodule K M} (hW : Stable T W) (r : R) (k : ℕ) {w : M} (hw : w ∈ W) :
    (N T a r ^ k) w ∈ W := by
  induction k generalizing w with
  | zero => simpa using hw
  | succ k ih => rw [pow_succ, Module.End.mul_apply]; exact ih (N_mem T a hW r hw)

theorem coe_restrict_pow_apply (f : Module.End K M) {W : Submodule K M} (hf : ∀ w ∈ W, f w ∈ W) (k : ℕ) (x : W) :
    (((f.restrict hf) ^ k) x : M) = (f ^ k) (x : M) := by
  induction k generalizing x with
  | zero => simp
  | succ k ih => rw [pow_succ, Module.End.mul_apply, ih, pow_succ, Module.End.mul_apply, LinearMap.restrict_apply]

variable (μ : Module.Dual K M) (hco : ∀ r : R, μ ∘ₗ (T r : M →ₗ[K] M) = a r • μ)
include hco

theorem mu_N (r : R) (x : M) : μ (N T a r x) = 0 := by
  have h := congrArg (fun f : Module.Dual K M => f x) (hco r)
  simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.smul_apply, smul_eq_mul] at h
  rw [N_apply, map_sub, map_smul, h, smul_eq_mul, sub_self]

theorem mu_N_pow (r : R) {k : ℕ} (hk : 0 < k) (x : M) : μ ((N T a r ^ k) x) = 0 := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
  rw [pow_succ', Module.End.mul_apply, mu_N T a μ hco]

omit hco in

theorem exists_of_nilpotent : ∀ (n : ℕ) (W : Submodule K M), Module.finrank K W = n → W ≠ ⊥ → Stable T W →
    (∀ r : R, ∃ k : ℕ, ∀ w ∈ W, (N T a r ^ k) w = 0) →
    ∃ m ∈ W, m ≠ 0 ∧ ∀ r : R, T r m = a r • m := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro W hWn hWbot hW hnil
  classical
  by_cases hall : ∀ r : R, ∀ w ∈ W, N T a r w = 0
  · obtain ⟨w, hw, hw0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hWbot
    refine ⟨w, hw, hw0, fun r => ?_⟩
    have h := hall r w hw
    rw [N_apply, sub_eq_zero] at h
    exact h
  · push Not at hall
    obtain ⟨r, w, hw, hNw⟩ := hall

    set W' : Submodule K M := W ⊓ LinearMap.ker (N T a r) with hW'
    have hW'le : W' ≤ W := inf_le_left
    have hW'st : Stable T W' := by
      intro s x hx
      refine ⟨hW s x hx.1, ?_⟩
      show T s x ∈ LinearMap.ker (N T a r)
      rw [LinearMap.mem_ker, N_T_comm, (LinearMap.mem_ker.mp hx.2), map_zero]

    obtain ⟨k, hk⟩ := hnil r
    have hP : ∃ j, (N T a r ^ j) w = 0 := ⟨k, hk w hw⟩
    set j := Nat.find hP with hj
    have hjspec : (N T a r ^ j) w = 0 := Nat.find_spec hP
    have hw0 : w ≠ 0 := fun h => hNw (by rw [h, map_zero])
    have hj0 : j ≠ 0 := by
      intro h0
      rw [h0, pow_zero, Module.End.one_apply] at hjspec
      exact hw0 hjspec
    obtain ⟨j', hj'⟩ := Nat.exists_eq_succ_of_ne_zero hj0
    have hv0 : (N T a r ^ j') w ≠ 0 := Nat.find_min hP (by rw [← hj, hj']; exact Nat.lt_succ_self j')
    have hvker : N T a r ((N T a r ^ j') w) = 0 := by
      rw [← Module.End.mul_apply, ← pow_succ', ← Nat.succ_eq_add_one, ← hj', hjspec]
    have hvW' : (N T a r ^ j') w ∈ W' := ⟨N_pow_mem T a hW r j' hw, LinearMap.mem_ker.mpr hvker⟩
    have hW'bot : W' ≠ ⊥ := fun h => hv0 ((Submodule.mem_bot K).mp (h ▸ hvW'))

    have hlt : W' < W := lt_of_le_of_ne hW'le fun h => hNw (LinearMap.mem_ker.mp (h.symm ▸ hw : w ∈ W').2)
    have hdim : Module.finrank K W' < n := hWn ▸ Submodule.finrank_lt_finrank_of_lt hlt
    obtain ⟨m, hmW', hm0, hm⟩ := ih _ hdim W' rfl hW'bot hW'st
      (fun s => by obtain ⟨k, hk⟩ := hnil s; exact ⟨k, fun w hw => hk w (hW'le hw)⟩)
    exact ⟨m, hW'le hmW', hm0, hm⟩

theorem exists_of_mu_ne : ∀ (n : ℕ) (W : Submodule K M), Module.finrank K W = n → Stable T W →
    (∃ w ∈ W, μ w ≠ 0) → ∃ m ∈ W, m ≠ 0 ∧ ∀ r : R, T r m = a r • m := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro W hWn hW hμW
  classical
  by_cases hnil : ∀ r : R, ∃ k : ℕ, ∀ w ∈ W, (N T a r ^ k) w = 0
  · obtain ⟨w, hw, hμw⟩ := hμW
    have hWbot : W ≠ ⊥ := by
      rintro rfl
      rw [Submodule.mem_bot] at hw
      rw [hw, map_zero] at hμw
      exact hμw rfl
    exact exists_of_nilpotent T a n W hWn hWbot hW hnil
  · push Not at hnil
    obtain ⟨r, hr⟩ := hnil

    set f : Module.End K W := (N T a r).restrict (fun w hw => N_mem T a hW r hw) with hf
    obtain ⟨n₀, hn₀⟩ := Filter.eventually_atTop.mp (LinearMap.eventually_isCompl_ker_pow_range_pow f)
    set k := max n₀ 1 with hk
    have hkpos : 0 < k := lt_of_lt_of_le Nat.one_pos (le_max_right _ _)
    have hcompl : IsCompl (LinearMap.ker (f ^ k)) (LinearMap.range (f ^ k)) := hn₀ k (le_max_left _ _)

    set W₁ : Submodule K M := (LinearMap.ker (f ^ k)).map W.subtype with hW₁
    have hW₁le : W₁ ≤ W := by
      rintro _ ⟨x, -, rfl⟩
      exact x.2
    have hmemW₁ : ∀ {w : M} (hw : w ∈ W), w ∈ W₁ ↔ (N T a r ^ k) w = 0 := by
      intro w hw
      constructor
      · rintro ⟨x, hx, hxw⟩
        rw [SetLike.mem_coe, LinearMap.mem_ker] at hx
        have e := congrArg (fun y : W => (y : M)) hx
        rw [hf, coe_restrict_pow_apply, ZeroMemClass.coe_zero] at e
        rwa [show (x : M) = w from hxw] at e
      · intro h0
        refine ⟨⟨w, hw⟩, ?_, rfl⟩
        rw [SetLike.mem_coe, LinearMap.mem_ker]
        apply Subtype.ext
        rw [hf, coe_restrict_pow_apply, ZeroMemClass.coe_zero]
        exact h0

    have hW₁st : Stable T W₁ := by
      intro s w hw
      have hwW : w ∈ W := hW₁le hw
      rw [hmemW₁ (hW s w hwW), N_pow_T_comm, (hmemW₁ hwW).mp hw, map_zero]

    have hμW₁ : ∃ w ∈ W₁, μ w ≠ 0 := by
      by_contra hcon
      push Not at hcon
      obtain ⟨w, hw, hμw⟩ := hμW
      apply hμw
      have htop : (⟨w, hw⟩ : W) ∈ LinearMap.ker (f ^ k) ⊔ LinearMap.range (f ^ k) := by
        rw [hcompl.sup_eq_top]; exact Submodule.mem_top
      obtain ⟨u, hu, v, hv, huv⟩ := Submodule.mem_sup.mp htop
      obtain ⟨z, rfl⟩ := LinearMap.mem_range.mp hv
      have hwsum : w = (u : M) + (((f ^ k) z : W) : M) := by
        have := congrArg (fun y : W => (y : M)) huv
        simpa using this.symm
      have hu0 : μ (u : M) = 0 := hcon _ ⟨u, hu, rfl⟩
      rw [hwsum, map_add, hu0, hf, coe_restrict_pow_apply, mu_N_pow T a μ hco r hkpos, add_zero]

    have hW₁ne : W₁ ≠ W := by
      intro h
      obtain ⟨w, hw, hne⟩ := hr k
      exact hne ((hmemW₁ hw).mp (h.symm ▸ hw))
    have hlt : W₁ < W := lt_of_le_of_ne hW₁le hW₁ne
    have hdim : Module.finrank K W₁ < n := hWn ▸ Submodule.finrank_lt_finrank_of_lt hlt
    obtain ⟨m, hmW₁, hm0, hm⟩ := ih _ hdim W₁ rfl hW₁st hμW₁
    exact ⟨m, hW₁le hmW₁, hm0, hm⟩

end D1Body

open D1Body in
theorem solution
    {K : Type*} [Field K] {M : Type*} [AddCommGroup M] [Module K M] [FiniteDimensional K M]
    {R : Type*} [CommRing R] (T : R →+* Module.End K M) (a : R →+* K)
    (μ : Module.Dual K M) (hμ : μ ≠ 0) (hco : ∀ r : R, μ ∘ₗ (T r : M →ₗ[K] M) = a r • μ) :
    ∃ m : M, m ≠ 0 ∧ ∀ r : R, T r m = a r • m := by
  have hμtop : ∃ w ∈ (⊤ : Submodule K M), μ w ≠ 0 := by
    by_contra hcon
    push Not at hcon
    exact hμ (LinearMap.ext fun x => hcon x Submodule.mem_top)
  obtain ⟨m, -, hm0, hm⟩ := exists_of_mu_ne T a μ hco _ ⊤ rfl (fun _ _ _ => Submodule.mem_top) hμtop
  exact ⟨m, hm0, hm⟩

end S_Module_End_exists_ne_zero_forall_apply_eq_smul_of_dual_comp_eq_smul
end P2MW

-- merged from Theorems/Thm_Module_End_exists_ne_zero_forall_apply_eq_smul_of_dual_comp_eq_smul.lean
section
set_option autoImplicit false

theorem Module.End.exists_ne_zero_forall_apply_eq_smul_of_dual_comp_eq_smul
    {K : Type*} [Field K] {M : Type*} [AddCommGroup M] [Module K M] [FiniteDimensional K M]
    {R : Type*} [CommRing R] (T : R →+* Module.End K M) (a : R →+* K)
    (μ : Module.Dual K M) (hμ : μ ≠ 0) (hco : ∀ r : R, μ ∘ₗ (T r : M →ₗ[K] M) = a r • μ) :
    ∃ m : M, m ≠ 0 ∧ ∀ r : R, T r m = a r • m := by p2m_exact_reverting @_root_.P2MW.S_Module_End_exists_ne_zero_forall_apply_eq_smul_of_dual_comp_eq_smul.solution

end
