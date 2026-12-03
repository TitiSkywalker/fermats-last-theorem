import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Field.Instances
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.Computability.Primrec.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.Order.Grade
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Mathlib
import Definitions.Def_Dieudonne_DatumAndHonda
import Definitions.Def_Dieudonne_WittVectorHom
import Definitions.Def_Dieudonne_WittHomColimit
import Definitions.Def_Dieudonne_FontaineHodge
import Definitions.Def_Dieudonne_UnipotentWittCovector
import Definitions.Def_Dieudonne_FontaineFunctor
import Definitions.Def_PDivisibleGroup_Basic
import Definitions.Def_MvFormalGroup_BasicV2
import Definitions.Def_MvFormalGroup_EndRingV2
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_MvFormalGroup_PointsV2
import Definitions.Def_Deformation_SplitCoordinates
import Theorems.Thm_Deformation_FontaineLift_isPadicLimit_wPartialSum_adicEval
import Theorems.Thm_Deformation_PLoc_isPadicLimit_wPartialSum_wSeries_of_eventually_mem_span
import P2M.Sol.S_IsAdicComplete_of_module_finite_free_span_natCast
namespace P2MW.S_Deformation_HondaSystem_map_apply_basis_mem_fontaineHodge_of_cocycle

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000
set_option Elab.async false

universe u v w

namespace Deformation
p2m_export "Deformation" "HondaSystem TruncWitt.map TruncWitt.map_truncate TruncWitt.coeff_map TruncWitt.coeff_shiftLE DieudonneModule DieudonneModule.map fontaineHodge SpecialFibre.reduction_surjective SpecialFibre.ker_reduction_eq_span UnipotentWittCovector UnipotentWittCovector.of UnipotentWittCovector.of_shiftLE UnipotentWittCovector.map UnipotentWittCovector.map_of DieudonneModule.toCovector_map DieudonneModule.toCovector_mem_wKer_iff DieudonneModule.eval DieudonneModule.eval_apply DieudonneModule.eval_of DieudonneModule.eval_convMul DieudonneModule.eval_comp_bialgHom PLoc.invPow PLoc.invPow_mul_algebraMap_pow PLoc.invPow_add PLoc.pSub PLoc.IsPadicLimit PLoc.wPartialSum PLoc.wPartialSum_zero PLoc.wSeries PLoc.wSeries_eq_wPartialSum_of_forall_eq_zero WittGhost.divGhost WittGhost.divGhost_apply UnipotentWittCovector.wUp UnipotentWittCovector.wUp_of_truncate UnipotentWittCovector.wUp_of_zero UnipotentWittCovector.w_map UnipotentWittCovector.w_eq_zero_iff_mem_wKer HondaSystem.fontaineFunctor HondaSystem.fst_sub_wUp_mem_pSub HondaSystem.SplitCoordinates FontaineLift.isPadicLimit_wPartialSum_adicEval PLoc.isPadicLimit_wPartialSum_wSeries_of_eventually_mem_span"
namespace HondaSystem
p2m_export "Deformation.HondaSystem" "mk L fontaineFunctor fst_sub_wUp_mem_pSub SplitCoordinates"
namespace LVe
p2m_open "Deformation.HondaSystem Deformation"

open Function

theorem map_mem_radical_span_natCast {B C : Type*} [CommRing B] [CommRing C] {Φ : Type*} [FunLike Φ B C]
    [RingHomClass Φ B C] (φ : Φ) (p : ℕ) :
    ∀ t ∈ Ideal.span {(p : B)}, φ t ∈ (Ideal.span {(p : C)}).radical := by
  intro t ht
  obtain ⟨t', rfl⟩ := Ideal.mem_span_singleton'.mp ht
  refine Ideal.le_radical ?_
  rw [map_mul, map_natCast]
  exact Ideal.mul_mem_left _ _ (Ideal.mem_span_singleton_self _)

theorem span_natCast_fg {B : Type*} [CommRing B] (p : ℕ) : (Ideal.span {(p : B)}).FG :=
  ⟨{(p : B)}, by simp⟩

theorem divGhost_eq_wPartialSum (p : ℕ) [Fact p.Prime] {ℛ : Type u} [CommRing ℛ] (m : ℕ)
    (X : WittVector p ℛ) :
    WittGhost.divGhost p m X = PLoc.wPartialSum p (fun n => X.coeff (m - n)) (m + 1) := by
  rw [WittGhost.divGhost_apply, WittVector.ghostComponent_apply, aeval_wittPolynomial, map_sum,
    Finset.mul_sum, PLoc.wPartialSum, ← Finset.sum_range_reflect _ (m + 1)]
  refine Finset.sum_congr rfl fun j hj => ?_
  have hj' : j ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
  have e1 : m + 1 - 1 - j = m - j := by omega
  have e2 : m - (m - j) = j := by omega
  have key : PLoc.invPow p ℛ m * algebraMap ℛ (Localization.Away (p : ℛ)) ((p : ℛ) ^ (m - j)) =
      PLoc.invPow p ℛ j := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hj'
    rw [Nat.add_sub_cancel_left, PLoc.invPow_add, mul_assoc, PLoc.invPow_mul_algebraMap_pow, mul_one]
  rw [e1, e2, map_mul, ← mul_assoc, key]

theorem wUp_of_truncate_eq_wPartialSum (p : ℕ) [Fact p.Prime] {ℛ : Type u} [CommRing ℛ] (m : ℕ)
    (X : WittVector p ℛ) :
    UnipotentWittCovector.wUp p ℛ (UnipotentWittCovector.of p ℛ (m + 1) (WittVector.truncate (m + 1) X)) =
      PLoc.wPartialSum p (fun n => X.coeff (m - n)) (m + 1) := by
  rw [UnipotentWittCovector.wUp_of_truncate, divGhost_eq_wPartialSum]

section LiftTo

variable (p : ℕ) [Fact p.Prime] {S : Type*} [CommRing S] [Algebra (ZMod p) S]
variable (Gc : ℕ → Type v) [∀ v, CommRing (Gc v)] [∀ v, Bialgebra (ZMod p) (Gc v)]
variable (sc : ∀ v, Gc (v + 1) →ₐc[ZMod p] Gc v)

variable {p Gc sc}

end LiftTo

theorem wPartialSum_congr (p : ℕ) {ℛ : Type u} [CommRing ℛ] {a b : ℕ → ℛ} {N : ℕ}
    (h : ∀ k, k < N → a k = b k) : PLoc.wPartialSum p a N = PLoc.wPartialSum p b N := by
  unfold PLoc.wPartialSum
  exact Finset.sum_congr rfl fun k hk => by rw [h k (Finset.mem_range.mp hk)]

theorem wUp_of_truncate_mk_eq_wPartialSum (p : ℕ) [Fact p.Prime] {ℛ : Type u} [CommRing ℛ] (n : ℕ)
    (c : ℕ → ℛ) :
    UnipotentWittCovector.wUp p ℛ (UnipotentWittCovector.of p ℛ n
      (WittVector.truncate n (WittVector.mk p fun j => c (n - 1 - j)))) = PLoc.wPartialSum p c n := by
  cases n with
  | zero => rw [UnipotentWittCovector.wUp_of_zero, PLoc.wPartialSum_zero]
  | succ m =>
    rw [wUp_of_truncate_eq_wPartialSum]
    refine wPartialSum_congr p fun k hk => ?_
    show c (m + 1 - 1 - (m - k)) = c k
    congr 1
    omega

theorem exists_forall_wSeries_sub_wPartialSum_mem_pSub (p : ℕ) {ℛ : Type u} [CommRing ℛ] (c : ℕ → ℛ)
    (hlim : PLoc.IsPadicLimit p (PLoc.wPartialSum p c) (PLoc.wSeries p c)) :
    ∃ N : ℕ, ∀ n', N ≤ n' → PLoc.wSeries p c - PLoc.wPartialSum p c n' ∈ PLoc.pSub p ℛ := by
  obtain ⟨N, hN⟩ := hlim 1
  refine ⟨N, fun n' hn' => ?_⟩
  rw [← neg_sub]
  exact neg_mem (hN n' hn')

end Deformation.HondaSystem.LVe

namespace Deformation
p2m_export "Deformation" "HondaSystem TruncWitt.map TruncWitt.map_truncate TruncWitt.coeff_map TruncWitt.coeff_shiftLE DieudonneModule DieudonneModule.map fontaineHodge SpecialFibre.reduction_surjective SpecialFibre.ker_reduction_eq_span UnipotentWittCovector UnipotentWittCovector.of UnipotentWittCovector.of_shiftLE UnipotentWittCovector.map UnipotentWittCovector.map_of DieudonneModule.toCovector_map DieudonneModule.toCovector_mem_wKer_iff DieudonneModule.eval DieudonneModule.eval_apply DieudonneModule.eval_of DieudonneModule.eval_convMul DieudonneModule.eval_comp_bialgHom PLoc.invPow PLoc.invPow_mul_algebraMap_pow PLoc.invPow_add PLoc.pSub PLoc.IsPadicLimit PLoc.wPartialSum PLoc.wPartialSum_zero PLoc.wSeries PLoc.wSeries_eq_wPartialSum_of_forall_eq_zero WittGhost.divGhost WittGhost.divGhost_apply UnipotentWittCovector.wUp UnipotentWittCovector.wUp_of_truncate UnipotentWittCovector.wUp_of_zero UnipotentWittCovector.w_map UnipotentWittCovector.w_eq_zero_iff_mem_wKer HondaSystem.fontaineFunctor HondaSystem.fst_sub_wUp_mem_pSub HondaSystem.SplitCoordinates FontaineLift.isPadicLimit_wPartialSum_adicEval PLoc.isPadicLimit_wPartialSum_wSeries_of_eventually_mem_span"
namespace HondaSystem
p2m_export "Deformation.HondaSystem" "mk L fontaineFunctor fst_sub_wUp_mem_pSub SplitCoordinates"
namespace LVe
p2m_open "Deformation.HondaSystem Deformation"

open MvPowerSeries

section AdicEvalNil

variable {R : Type*} [CommRing R] {S : Type*} [CommRing S] [Algebra R S] {σ : Type*}

theorem isTopologicallyNilpotent_of_mem_radical (J : Ideal S) {a : S} (ha : a ∈ J.radical) :
    letI : TopologicalSpace S := J.adicTopology
    IsTopologicallyNilpotent a := by
  letI : TopologicalSpace S := J.adicTopology
  obtain ⟨k, hk⟩ := ha
  show Filter.Tendsto (a ^ ·) Filter.atTop (nhds 0)
  rw [(J.hasBasis_nhds_zero_adic).tendsto_right_iff]
  intro n _
  filter_upwards [Filter.eventually_ge_atTop (k * n)] with m hm
  obtain ⟨r, rfl⟩ : ∃ r, m = k * n + r := ⟨m - k * n, by omega⟩
  rw [pow_add, pow_mul]
  exact SetLike.mem_coe.mpr (Ideal.mul_mem_right _ _ (Ideal.pow_mem_pow hk n))

theorem hasEval_of_mem_radical [Finite σ] (J : Ideal S) {x : σ → S} (hx : ∀ s, x s ∈ J.radical) :
    letI : TopologicalSpace S := J.adicTopology
    MvPowerSeries.HasEval x := by
  letI : TopologicalSpace S := J.adicTopology
  refine ⟨fun s => isTopologicallyNilpotent_of_mem_radical J (hx s), ?_⟩
  rw [Filter.cofinite_eq_bot]
  exact Filter.tendsto_bot

theorem hasSum_adicEval [Finite σ] (J : Ideal S) [IsAdicComplete J S] {x : σ → S}
    (hx : ∀ s, x s ∈ J.radical) (f : MvPowerSeries σ R) :
    letI : TopologicalSpace S := J.adicTopology
    HasSum (fun e : σ →₀ ℕ => algebraMap R S (coeff e f) * e.prod fun s n => x s ^ n)
      (MvFormalGroup.adicEval J x f) := by
  letI : UniformSpace R := ⊥
  letI : WithIdeal S := ⟨J⟩
  haveI : CompleteSpace S :=
    ((IsAdic.isAdicComplete_iff (show IsAdic J from rfl)).mp ‹IsAdicComplete J S›).1
  haveI : T2Space S :=
    ((IsAdic.isAdicComplete_iff (show IsAdic J from rfl)).mp ‹IsAdicComplete J S›).2
  exact MvPowerSeries.hasSum_eval₂ continuous_of_discreteTopology (hasEval_of_mem_radical J hx) f

end AdicEvalNil

section AdicEvalMisc

variable {R : Type*} [CommRing R] {S : Type*} [CommRing S] [Algebra R S]

end AdicEvalMisc

end Deformation.HondaSystem.LVe

namespace Deformation
p2m_export "Deformation" "HondaSystem TruncWitt.map TruncWitt.map_truncate TruncWitt.coeff_map TruncWitt.coeff_shiftLE DieudonneModule DieudonneModule.map fontaineHodge SpecialFibre.reduction_surjective SpecialFibre.ker_reduction_eq_span UnipotentWittCovector UnipotentWittCovector.of UnipotentWittCovector.of_shiftLE UnipotentWittCovector.map UnipotentWittCovector.map_of DieudonneModule.toCovector_map DieudonneModule.toCovector_mem_wKer_iff DieudonneModule.eval DieudonneModule.eval_apply DieudonneModule.eval_of DieudonneModule.eval_convMul DieudonneModule.eval_comp_bialgHom PLoc.invPow PLoc.invPow_mul_algebraMap_pow PLoc.invPow_add PLoc.pSub PLoc.IsPadicLimit PLoc.wPartialSum PLoc.wPartialSum_zero PLoc.wSeries PLoc.wSeries_eq_wPartialSum_of_forall_eq_zero WittGhost.divGhost WittGhost.divGhost_apply UnipotentWittCovector.wUp UnipotentWittCovector.wUp_of_truncate UnipotentWittCovector.wUp_of_zero UnipotentWittCovector.w_map UnipotentWittCovector.w_eq_zero_iff_mem_wKer HondaSystem.fontaineFunctor HondaSystem.fst_sub_wUp_mem_pSub HondaSystem.SplitCoordinates FontaineLift.isPadicLimit_wPartialSum_adicEval PLoc.isPadicLimit_wPartialSum_wSeries_of_eventually_mem_span"
namespace HondaSystem
p2m_export "Deformation.HondaSystem" "mk L fontaineFunctor fst_sub_wUp_mem_pSub SplitCoordinates"
namespace LVe
p2m_open "Deformation.HondaSystem Deformation"

open MvPowerSeries

theorem natCast_mem_nonZeroDivisors {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) (hp : (p : 𝓞) ∈ nonZeroDivisors 𝓞)
    (R : Type*) [CommRing R] [Algebra 𝓞 R] [Module.Free 𝓞 R] : (p : R) ∈ nonZeroDivisors R := by
  rw [mem_nonZeroDivisors_iff_right]
  intro x hx
  set b := Module.Free.chooseBasis 𝓞 R
  have hpx : (p : 𝓞) • x = 0 := by
    rw [Algebra.smul_def, map_natCast, mul_comm]
    exact hx
  have hrepr : b.repr x = 0 := by
    ext i
    have hi := congrArg (fun y => b.repr y i) hpx
    simp only [map_smul, map_zero, Finsupp.smul_apply, Finsupp.zero_apply, smul_eq_mul] at hi
    exact (mem_nonZeroDivisors_iff_right.1 hp) _ (by rw [mul_comm]; exact hi)
  exact b.repr.map_eq_zero_iff.1 hrepr

theorem map_mem_span_natCast' {B C : Type*} [CommRing B] [CommRing C] {Φ : Type*} [FunLike Φ B C]
    [RingHomClass Φ B C] (φ : Φ) (p : ℕ) {t : B} (ht : t ∈ Ideal.span {(p : B)}) :
    φ t ∈ Ideal.span {(p : C)} := by
  obtain ⟨s, rfl⟩ := Ideal.mem_span_singleton'.1 ht
  rw [map_mul, map_natCast]
  exact Ideal.mul_mem_left _ _ (Ideal.mem_span_singleton_self _)

theorem map_mem_radical_of_mem_radical {B C : Type*} [CommRing B] [CommRing C] {Φ : Type*} [FunLike Φ B C]
    [RingHomClass Φ B C] (φ : Φ) (p : ℕ) {t : B} (ht : t ∈ (Ideal.span {(p : B)}).radical) :
    φ t ∈ (Ideal.span {(p : C)}).radical := by
  obtain ⟨n, hn⟩ := ht
  exact ⟨n, by rw [← map_pow]; exact map_mem_span_natCast' φ p hn⟩

section AdicEvalZero

variable {R : Type*} [CommRing R] {S : Type*} [CommRing S] [Algebra R S] {σ : Type*}

theorem adicEval_zero_eq_zero [Fintype σ] (J : Ideal S) [IsAdicComplete J S] {f : MvPowerSeries σ R}
    (hf : MvPowerSeries.constantCoeff f = 0) : MvFormalGroup.adicEval J (fun _ : σ => (0 : S)) f = 0 := by
  letI : TopologicalSpace S := J.adicTopology
  letI : UniformSpace R := ⊥
  letI : WithIdeal S := ⟨J⟩
  haveI : T2Space S :=
    ((IsAdic.isAdicComplete_iff (show IsAdic J from rfl)).mp ‹IsAdicComplete J S›).2
  have h := hasSum_adicEval (R := R) J (x := fun _ : σ => (0 : S)) (fun _ => Ideal.zero_mem _) f
  have hzero : (fun e : σ →₀ ℕ => algebraMap R S (coeff e f) * e.prod fun s n => (0 : S) ^ n) = 0 := by
    funext e
    by_cases he : e = 0
    · subst he
      rw [Pi.zero_apply, MvPowerSeries.coeff_zero_eq_constantCoeff_apply, hf, map_zero, zero_mul]
    · obtain ⟨s, hs⟩ : ∃ s, e s ≠ 0 := by
        by_contra hcon
        push Not at hcon
        exact he (Finsupp.ext hcon)
      rw [Pi.zero_apply, Finsupp.prod, Finset.prod_eq_zero (Finsupp.mem_support_iff.2 hs) (zero_pow hs),
        mul_zero]
  rw [hzero] at h
  exact h.unique hasSum_zero

end AdicEvalZero

end Deformation.HondaSystem.LVe

namespace Deformation
p2m_export "Deformation" "HondaSystem TruncWitt.map TruncWitt.map_truncate TruncWitt.coeff_map TruncWitt.coeff_shiftLE DieudonneModule DieudonneModule.map fontaineHodge SpecialFibre.reduction_surjective SpecialFibre.ker_reduction_eq_span UnipotentWittCovector UnipotentWittCovector.of UnipotentWittCovector.of_shiftLE UnipotentWittCovector.map UnipotentWittCovector.map_of DieudonneModule.toCovector_map DieudonneModule.toCovector_mem_wKer_iff DieudonneModule.eval DieudonneModule.eval_apply DieudonneModule.eval_of DieudonneModule.eval_convMul DieudonneModule.eval_comp_bialgHom PLoc.invPow PLoc.invPow_mul_algebraMap_pow PLoc.invPow_add PLoc.pSub PLoc.IsPadicLimit PLoc.wPartialSum PLoc.wPartialSum_zero PLoc.wSeries PLoc.wSeries_eq_wPartialSum_of_forall_eq_zero WittGhost.divGhost WittGhost.divGhost_apply UnipotentWittCovector.wUp UnipotentWittCovector.wUp_of_truncate UnipotentWittCovector.wUp_of_zero UnipotentWittCovector.w_map UnipotentWittCovector.w_eq_zero_iff_mem_wKer HondaSystem.fontaineFunctor HondaSystem.fst_sub_wUp_mem_pSub HondaSystem.SplitCoordinates FontaineLift.isPadicLimit_wPartialSum_adicEval PLoc.isPadicLimit_wPartialSum_wSeries_of_eventually_mem_span"
namespace HondaSystem
p2m_export "Deformation.HondaSystem" "mk L fontaineFunctor fst_sub_wUp_mem_pSub SplitCoordinates"
namespace LVe
p2m_open "Deformation.HondaSystem Deformation"

open scoped TensorProduct
open Function

section Tensor

variable {R : Type*} [CommSemiring R] {A B C A' B' : Type*} [Semiring A] [Algebra R A] [Semiring B] [Algebra R B]
  [Semiring A'] [Algebra R A'] [Semiring B'] [Algebra R B'] [CommSemiring C] [Algebra R C]

theorem eq_lift_comp_includeLeft_includeRight (h : A ⊗[R] B →ₐ[R] C) :
    h = Algebra.TensorProduct.lift (h.comp Algebra.TensorProduct.includeLeft)
      (h.comp Algebra.TensorProduct.includeRight) (fun _ _ => Commute.all _ _) := by
  refine AlgHom.ext fun t => ?_
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | tmul a b =>
    rw [Algebra.TensorProduct.lift_tmul, AlgHom.comp_apply, AlgHom.comp_apply,
      Algebra.TensorProduct.includeLeft_apply, Algebra.TensorProduct.includeRight_apply, ← map_mul,
      Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
  | add x y hx hy => rw [map_add, map_add, hx, hy]

theorem lift_map_apply (f : A' →ₐ[R] C) (e : B' →ₐ[R] C) (φ : A →ₐ[R] A') (ψ : B →ₐ[R] B') (t : A ⊗[R] B) :
    Algebra.TensorProduct.lift f e (fun _ _ => Commute.all _ _) (Algebra.TensorProduct.map φ ψ t) =
      Algebra.TensorProduct.lift (f.comp φ) (e.comp ψ) (fun _ _ => Commute.all _ _) t := by
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | tmul a b => rw [Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.lift_tmul,
      Algebra.TensorProduct.lift_tmul, AlgHom.comp_apply, AlgHom.comp_apply]
  | add x y hx hy => rw [map_add, map_add, map_add, hx, hy]

end Tensor

section EvalSplit

variable (p : ℕ) [Fact p.Prime] {G Gc Ge S : Type*} [CommRing G] [Bialgebra (ZMod p) G]
  [CommRing Gc] [Bialgebra (ZMod p) Gc] [CommRing Ge] [Bialgebra (ZMod p) Ge] [CommRing S] [Algebra (ZMod p) S]

theorem lift_comp_eq_convMul (Θ : G →ₐc[ZMod p] Gc ⊗[ZMod p] Ge) (qc : G →ₐc[ZMod p] Gc) (πe : G →ₐc[ZMod p] Ge)
    (hΘ : ∀ b, Θ b = Algebra.TensorProduct.map (qc : G →ₐ[ZMod p] Gc) (πe : G →ₐ[ZMod p] Ge)
      (Coalgebra.comul (R := ZMod p) b))
    (f : Gc →ₐ[ZMod p] S) (e : Ge →ₐ[ZMod p] S) :
    (Algebra.TensorProduct.lift f e (fun _ _ => Commute.all _ _)).comp (Θ : G →ₐ[ZMod p] Gc ⊗[ZMod p] Ge) =
      (WithConv.toConv (f.comp (qc : G →ₐ[ZMod p] Gc)) * WithConv.toConv (e.comp (πe : G →ₐ[ZMod p] Ge))).ofConv := by
  refine AlgHom.ext fun b => ?_
  change Algebra.TensorProduct.lift f e (fun _ _ => Commute.all _ _) (Θ b) =
    (WithConv.toConv (f.comp (qc : G →ₐ[ZMod p] Gc)) * WithConv.toConv (e.comp (πe : G →ₐ[ZMod p] Ge))) b
  rw [hΘ b, AlgHom.convMul_apply, lift_map_apply]

theorem eval_lift_comp_eq_add (Θ : G →ₐc[ZMod p] Gc ⊗[ZMod p] Ge) (qc : G →ₐc[ZMod p] Gc) (πe : G →ₐc[ZMod p] Ge)
    (hΘ : ∀ b, Θ b = Algebra.TensorProduct.map (qc : G →ₐ[ZMod p] Gc) (πe : G →ₐ[ZMod p] Ge)
      (Coalgebra.comul (R := ZMod p) b))
    (f : Gc →ₐ[ZMod p] S) (e : Ge →ₐ[ZMod p] S) :
    Deformation.DieudonneModule.eval (ZMod p) p
        ((Algebra.TensorProduct.lift f e (fun _ _ => Commute.all _ _)).comp (Θ : G →ₐ[ZMod p] Gc ⊗[ZMod p] Ge)) =
      Deformation.DieudonneModule.eval (ZMod p) p (f.comp (qc : G →ₐ[ZMod p] Gc)) +
        Deformation.DieudonneModule.eval (ZMod p) p (e.comp (πe : G →ₐ[ZMod p] Ge)) := by
  rw [lift_comp_eq_convMul p Θ qc πe hΘ f e]
  exact AddMonoidHom.ext fun z => Deformation.DieudonneModule.eval_convMul _ _ z

end EvalSplit

end Deformation.HondaSystem.LVe

namespace Deformation
p2m_export "Deformation" "HondaSystem TruncWitt.map TruncWitt.map_truncate TruncWitt.coeff_map TruncWitt.coeff_shiftLE DieudonneModule DieudonneModule.map fontaineHodge SpecialFibre.reduction_surjective SpecialFibre.ker_reduction_eq_span UnipotentWittCovector UnipotentWittCovector.of UnipotentWittCovector.of_shiftLE UnipotentWittCovector.map UnipotentWittCovector.map_of DieudonneModule.toCovector_map DieudonneModule.toCovector_mem_wKer_iff DieudonneModule.eval DieudonneModule.eval_apply DieudonneModule.eval_of DieudonneModule.eval_convMul DieudonneModule.eval_comp_bialgHom PLoc.invPow PLoc.invPow_mul_algebraMap_pow PLoc.invPow_add PLoc.pSub PLoc.IsPadicLimit PLoc.wPartialSum PLoc.wPartialSum_zero PLoc.wSeries PLoc.wSeries_eq_wPartialSum_of_forall_eq_zero WittGhost.divGhost WittGhost.divGhost_apply UnipotentWittCovector.wUp UnipotentWittCovector.wUp_of_truncate UnipotentWittCovector.wUp_of_zero UnipotentWittCovector.w_map UnipotentWittCovector.w_eq_zero_iff_mem_wKer HondaSystem.fontaineFunctor HondaSystem.fst_sub_wUp_mem_pSub HondaSystem.SplitCoordinates FontaineLift.isPadicLimit_wPartialSum_adicEval PLoc.isPadicLimit_wPartialSum_wSeries_of_eventually_mem_span"
namespace HondaSystem
p2m_export "Deformation.HondaSystem" "mk L fontaineFunctor fst_sub_wUp_mem_pSub SplitCoordinates"
namespace LVe
p2m_open "Deformation.HondaSystem Deformation"

p2m_open "Deformation P2MW.S_Deformation_HondaSystem_map_apply_basis_mem_fontaineHodge_of_cocycle.Deformation Deformation.PLoc"

theorem exists_forall_wSeries_sub_wPartialSum_mem_pSub_of_forall_mem (p : ℕ) [Fact p.Prime]
    {g : Type u} [CommRing g] [IsAdicComplete (Ideal.span {(p : g)}) g]
    (c : ℕ → g) (n : ℕ) (hc : ∀ k, n ≤ k → c k ∈ Ideal.span {(p : g)}) :
    ∃ N : ℕ, ∀ n', N ≤ n' → wSeries p c - wPartialSum p c n' ∈ pSub p g := by
  obtain ⟨N, hN⟩ := Deformation.PLoc.isPadicLimit_wPartialSum_wSeries_of_eventually_mem_span p g c ⟨n, hc⟩ 1
  refine ⟨N, fun n' hn' => ?_⟩
  rw [← neg_sub]
  exact neg_mem (hN n' hn')

end Deformation.HondaSystem.LVe

namespace Deformation
p2m_export "Deformation" "HondaSystem TruncWitt.map TruncWitt.map_truncate TruncWitt.coeff_map TruncWitt.coeff_shiftLE DieudonneModule DieudonneModule.map fontaineHodge SpecialFibre.reduction_surjective SpecialFibre.ker_reduction_eq_span UnipotentWittCovector UnipotentWittCovector.of UnipotentWittCovector.of_shiftLE UnipotentWittCovector.map UnipotentWittCovector.map_of DieudonneModule.toCovector_map DieudonneModule.toCovector_mem_wKer_iff DieudonneModule.eval DieudonneModule.eval_apply DieudonneModule.eval_of DieudonneModule.eval_convMul DieudonneModule.eval_comp_bialgHom PLoc.invPow PLoc.invPow_mul_algebraMap_pow PLoc.invPow_add PLoc.pSub PLoc.IsPadicLimit PLoc.wPartialSum PLoc.wPartialSum_zero PLoc.wSeries PLoc.wSeries_eq_wPartialSum_of_forall_eq_zero WittGhost.divGhost WittGhost.divGhost_apply UnipotentWittCovector.wUp UnipotentWittCovector.wUp_of_truncate UnipotentWittCovector.wUp_of_zero UnipotentWittCovector.w_map UnipotentWittCovector.w_eq_zero_iff_mem_wKer HondaSystem.fontaineFunctor HondaSystem.fst_sub_wUp_mem_pSub HondaSystem.SplitCoordinates FontaineLift.isPadicLimit_wPartialSum_adicEval PLoc.isPadicLimit_wPartialSum_wSeries_of_eventually_mem_span"
namespace HondaSystem
p2m_export "Deformation.HondaSystem" "mk L fontaineFunctor fst_sub_wUp_mem_pSub SplitCoordinates"
namespace LVe
p2m_open "Deformation.HondaSystem Deformation"

p2m_open "Deformation P2MW.S_Deformation_HondaSystem_map_apply_basis_mem_fontaineHodge_of_cocycle.Deformation"

theorem exists_covector_lift (p : ℕ) [Fact p.Prime] {g : Type u} [CommRing g] {S : Type*} [CommRing S]
    (red : g →+* S) {B : Type*} [CommRing B] (f : B →+* S) {n : ℕ} (u : TruncatedWittVector p n B)
    (c : ℕ → g) (hc_lt : ∀ (k : ℕ) (hk : k < n), red (c k) = f (u.coeff ⟨n - 1 - k, by omega⟩))
    (hc_ge : ∀ k, n ≤ k → red (c k) = 0) (N : ℕ) :
    ∃ Z : UnipotentWittCovector p g,
      UnipotentWittCovector.map p red Z = UnipotentWittCovector.of p S n (TruncWitt.map f u) ∧
      UnipotentWittCovector.wUp p g Z = PLoc.wPartialSum p c (n + N) := by
  set n' := n + N with hn'
  set Xw : WittVector p g := WittVector.mk p fun j => c (n' - 1 - j) with hXw
  refine ⟨UnipotentWittCovector.of p g n' (WittVector.truncate n' Xw), ?_,
    wUp_of_truncate_mk_eq_wPartialSum p n' c⟩
  have hle : n ≤ n' := Nat.le_add_right n N
  rw [UnipotentWittCovector.map_of, TruncWitt.map_truncate, ← UnipotentWittCovector.of_shiftLE hle]
  congr 1
  refine TruncatedWittVector.ext fun i => ?_
  rw [WittVector.coeff_truncate, WittVector.map_coeff, TruncWitt.coeff_shiftLE]
  split_ifs with hi
  · rw [TruncWitt.coeff_map]
    have hk : n' - 1 - (i : ℕ) < n := by omega
    rw [show Xw.coeff i = c (n' - 1 - i) from rfl, hc_lt _ hk]
    congr 2
    exact Fin.ext (by simp only; omega)
  · exact hc_ge _ (by omega)

end Deformation.HondaSystem.LVe

open scoped TensorProduct
open MvPowerSeries _root_.Deformation _root_.P2MW.S_Deformation_HondaSystem_map_apply_basis_mem_fontaineHodge_of_cocycle.Deformation Deformation.HondaSystem.LVe in
theorem solution
    {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) [Fact p.Prime] (hp : (p : 𝓞) ∈ nonZeroDivisors 𝓞)
    [Algebra 𝓞 (ZMod p)] (hker : RingHom.ker (algebraMap 𝓞 (ZMod p)) = Ideal.span {(p : 𝓞)})
    [IsAdicComplete (Ideal.span {(p : 𝓞)}) 𝓞]
    (r : ℕ) (H₁ : Deformation.HondaSystem (p : 𝓞) (Fin r → 𝓞))
    (G : ℕ → Type v) [∀ v, CommRing (G v)] [∀ v, HopfAlgebra (ZMod p) (G v)]
    [∀ v, Coalgebra.IsCocomm (ZMod p) (G v)] [∀ v, Module.Finite (ZMod p) (G v)]
    (s : ∀ v, G (v + 1) →ₐc[ZMod p] G v)
    (π : ∀ v, (Fin r → 𝓞) →+ Deformation.DieudonneModule (ZMod p) p (G v))

    (𝒮 : Deformation.HondaSystem.SplitCoordinates p r H₁ G s π) (h𝒮 : 𝒮.Lawful)
    (Φ : MvFormalGroup 𝒮.d 𝓞) [Φ.IsComm]
    (c₂ : ∀ v, Fin 𝒮.d → 𝒮.Et v ⊗[𝓞] 𝒮.Et v)
    (hc₂p : ∀ v i, c₂ v i ∈ Ideal.span {(p : 𝒮.Et v ⊗[𝓞] 𝒮.Et v)})
    (hLOGA :
      (∀ (g : Type u) [CommRing g] [Algebra 𝓞 g], (p : g) ∈ nonZeroDivisors g →
        IsAdicComplete (Ideal.span {(p : g)}) g → ∀ (v : ℕ) (f f' : 𝒮.Et v →ₐ[𝓞] g) (x x' : Fin 𝒮.d → g),
          (∀ j, x j ∈ (Ideal.span {(p : g)}).radical) → (∀ j, x' j ∈ (Ideal.span {(p : g)}).radical) → ∀ i : Fin 𝒮.d,
          Deformation.PLoc.wSeries p (fun n => MvFormalGroup.adicEval (Ideal.span {(p : g)})
              (fun i => MvFormalGroup.adicEval (Ideal.span {(p : g)}) (Sum.elim (x) ((fun i => MvFormalGroup.adicEval (Ideal.span {(p : g)}) (Sum.elim (x') ((fun j => Algebra.TensorProduct.lift f f' (fun _ _ => Commute.all _ _) (c₂ v j)))) (Φ.toPowerSeries i)))) (Φ.toPowerSeries i)) (𝒮.a i n)) +
            Deformation.PLoc.wSeries p (fun k => ((Algebra.TensorProduct.lift f f' (fun _ _ => Commute.all _ _)).comp (Bialgebra.comulAlgHom 𝓞 (𝒮.Et v))) (𝒮.ĉ i k v)) =
          (Deformation.PLoc.wSeries p (fun n => MvFormalGroup.adicEval (Ideal.span {(p : g)}) x (𝒮.a i n)) +
              Deformation.PLoc.wSeries p (fun k => f (𝒮.ĉ i k v))) +
            (Deformation.PLoc.wSeries p (fun n => MvFormalGroup.adicEval (Ideal.span {(p : g)}) x' (𝒮.a i n)) +
              Deformation.PLoc.wSeries p (fun k => f' (𝒮.ĉ i k v)))))

    (v : ℕ) (Lv : Type u) [CommRing Lv] [HopfAlgebra 𝓞 Lv] [Module.Free 𝓞 Lv] [Module.Finite 𝓞 Lv]
    (ιv : 𝒮.Et v →ₐc[𝓞] Lv) (Ψv : MvPowerSeries (Fin 𝒮.d) 𝓞 →ₐ[𝓞] Lv)
    (hΨrad : ∀ i, Ψv (X i) ∈ (Ideal.span {(p : Lv)}).radical)
    (hΨeval : ∀ F, Ψv F = MvFormalGroup.adicEval (Ideal.span {(p : Lv)}) (fun i => Ψv (X i)) F)
    (hΨε : ∀ i, Coalgebra.counit (R := 𝓞) (Ψv (X i)) = 0)
    (hcomul : ∀ i, Coalgebra.comul (R := 𝓞) (Ψv (X i)) =
        MvFormalGroup.adicEval (Ideal.span {(p : Lv ⊗[𝓞] Lv)})
          (Sum.elim (fun j => Ψv (X j) ⊗ₜ[𝓞] (1 : Lv))
            (fun j => MvFormalGroup.adicEval (Ideal.span {(p : Lv ⊗[𝓞] Lv)})
              (Sum.elim (fun j => (1 : Lv) ⊗ₜ[𝓞] Ψv (X j))
                (fun j => Algebra.TensorProduct.map (ιv : 𝒮.Et v →ₐ[𝓞] Lv) (ιv : 𝒮.Et v →ₐ[𝓞] Lv)
                  (c₂ v j)))
              (Φ.toPowerSeries j)))
          (Φ.toPowerSeries i))
    (hkill : PDivisibleGroup.Hopf.nsmulAlgHom 𝓞 Lv (p ^ v) =
        (Algebra.ofId 𝓞 Lv).comp (Bialgebra.counitAlgHom 𝓞 Lv))

    (ee : 𝒮.Gc v ⊗[ZMod p] 𝒮.Ge v →ₐc[ZMod p] ZMod p ⊗[𝓞] Lv)
    (heeκ : ∀ F : MvPowerSeries (Fin 𝒮.d) 𝓞,
        ee (𝒮.κ v (F.map (algebraMap 𝓞 (ZMod p))) ⊗ₜ[ZMod p] (1 : 𝒮.Ge v)) = (1 : ZMod p) ⊗ₜ[𝓞] Ψv F)
    (heeθ : ∀ y : 𝒮.Et v,
        ee ((1 : 𝒮.Gc v) ⊗ₜ[ZMod p] 𝒮.θe v ((1 : ZMod p) ⊗ₜ[𝓞] y)) = (1 : ZMod p) ⊗ₜ[𝓞] ιv y)
    (i : Fin 𝒮.d) :
    Deformation.DieudonneModule.map (ZMod p) p
        ((ee.comp (𝒮.Θ v)) : G v →ₐc[ZMod p] ZMod p ⊗[𝓞] Lv)
        (π v ((𝒮.α i : H₁.L) : Fin r → 𝓞)) ∈
      Deformation.fontaineHodge (ZMod p) p
        (Algebra.TensorProduct.includeRight : Lv →ₐ[𝓞] ZMod p ⊗[𝓞] Lv).toRingHom := by
  classical

  haveI hLc : IsAdicComplete (Ideal.span {(p : Lv)}) Lv :=
    IsAdicComplete.of_module_finite_free_span_natCast (𝓞 := 𝓞) p Lv
  haveI hLLc : IsAdicComplete (Ideal.span {(p : Lv ⊗[𝓞] Lv)}) (Lv ⊗[𝓞] Lv) :=
    IsAdicComplete.of_module_finite_free_span_natCast (𝓞 := 𝓞) p (Lv ⊗[𝓞] Lv)
  have hpL : (p : Lv) ∈ nonZeroDivisors Lv := natCast_mem_nonZeroDivisors p hp Lv
  have hk : Function.Surjective (algebraMap 𝓞 (ZMod p)) := ZMod.ringHom_surjective _
  set redL : Lv →+* ZMod p ⊗[𝓞] Lv :=
    (Algebra.TensorProduct.includeRight : Lv →ₐ[𝓞] ZMod p ⊗[𝓞] Lv).toRingHom with hredL
  have hred_surj : Function.Surjective redL := SpecialFibre.reduction_surjective hk
  have hred_ker : RingHom.ker redL = Ideal.span {(p : Lv)} := SpecialFibre.ker_reduction_eq_span hk hker

  have hQrad : ∀ (Q : Lv →ₐ[𝓞] Lv) (j : Fin 𝒮.d), Q (Ψv (X j)) ∈ (Ideal.span {(p : Lv)}).radical :=
    fun Q j => map_mem_radical_of_mem_radical Q p (hΨrad j)

  have hconv_x : ∀ (Q Q' : Lv →ₐ[𝓞] Lv) (j : Fin 𝒮.d),
      (WithConv.toConv Q * WithConv.toConv Q').ofConv (Ψv (X j)) =
        MvFormalGroup.adicEval (Ideal.span {(p : Lv)})
          (Sum.elim (fun j => Q (Ψv (X j)))
            (fun j => MvFormalGroup.adicEval (Ideal.span {(p : Lv)})
              (Sum.elim (fun j => Q' (Ψv (X j)))
                (fun j => Algebra.TensorProduct.lift (Q.comp (ιv : 𝒮.Et v →ₐ[𝓞] Lv))
                  (Q'.comp (ιv : 𝒮.Et v →ₐ[𝓞] Lv)) (fun _ _ => Commute.all _ _) (c₂ v j)))
              (Φ.toPowerSeries j)))
          (Φ.toPowerSeries j) := by
    intro Q Q' j
    have hin : ∀ t, Sum.elim (fun j => (1 : Lv) ⊗ₜ[𝓞] Ψv (X j))
        (fun j => Algebra.TensorProduct.map (ιv : 𝒮.Et v →ₐ[𝓞] Lv) (ιv : 𝒮.Et v →ₐ[𝓞] Lv) (c₂ v j)) t ∈
          (Ideal.span {(p : Lv ⊗[𝓞] Lv)}).radical := by
      rintro (j | j)
      · exact map_mem_radical_of_mem_radical
          (Algebra.TensorProduct.includeRight : Lv →ₐ[𝓞] Lv ⊗[𝓞] Lv) p (hΨrad j)
      · exact Ideal.le_radical (map_mem_span_natCast' _ p (hc₂p v j))
    have hout : ∀ t, Sum.elim (fun j => Ψv (X j) ⊗ₜ[𝓞] (1 : Lv))
        (fun j => MvFormalGroup.adicEval (Ideal.span {(p : Lv ⊗[𝓞] Lv)})
          (Sum.elim (fun j => (1 : Lv) ⊗ₜ[𝓞] Ψv (X j))
            (fun j => Algebra.TensorProduct.map (ιv : 𝒮.Et v →ₐ[𝓞] Lv) (ιv : 𝒮.Et v →ₐ[𝓞] Lv) (c₂ v j)))
          (Φ.toPowerSeries j)) t ∈ (Ideal.span {(p : Lv ⊗[𝓞] Lv)}).radical := by
      rintro (j | j)
      · exact map_mem_radical_of_mem_radical
          (Algebra.TensorProduct.includeLeft : Lv →ₐ[𝓞] Lv ⊗[𝓞] Lv) p (hΨrad j)
      · exact MvFormalGroup.adicEval_mem_radical _ hin (Φ.constantCoeff_eq_zero j)
    rw [AlgHom.convMul_apply]
    change Algebra.TensorProduct.lift Q Q' (fun _ _ => Commute.all _ _) (Coalgebra.comul (R := 𝓞) (Ψv (X j))) = _
    rw [hcomul j, MvFormalGroup.map_adicEval (Ideal.span {(p : Lv ⊗[𝓞] Lv)}) (Ideal.span {(p : Lv)})
      (Algebra.TensorProduct.lift Q Q' (fun _ _ => Commute.all _ _)) (span_natCast_fg p)
      (map_mem_radical_span_natCast _ p) hout]
    congr 1
    funext t
    rcases t with j | j
    · simp only [Sum.elim_inl]
      rw [Algebra.TensorProduct.lift_tmul, map_one, mul_one]
    · simp only [Sum.elim_inr]
      rw [MvFormalGroup.map_adicEval (Ideal.span {(p : Lv ⊗[𝓞] Lv)}) (Ideal.span {(p : Lv)})
        (Algebra.TensorProduct.lift Q Q' (fun _ _ => Commute.all _ _)) (span_natCast_fg p)
        (map_mem_radical_span_natCast _ p) hin]
      congr 1
      funext t'
      rcases t' with j' | j'
      · simp only [Sum.elim_inl]
        rw [Algebra.TensorProduct.lift_tmul, map_one, one_mul]
      · simp only [Sum.elim_inr]
        exact lift_map_apply Q Q' _ _ (c₂ v j')

  have hconv_y : ∀ (Q Q' : Lv →ₐ[𝓞] Lv) (t : 𝒮.Et v),
      ((WithConv.toConv Q * WithConv.toConv Q').ofConv.comp (ιv : 𝒮.Et v →ₐ[𝓞] Lv)) t =
        ((Algebra.TensorProduct.lift (Q.comp (ιv : 𝒮.Et v →ₐ[𝓞] Lv)) (Q'.comp (ιv : 𝒮.Et v →ₐ[𝓞] Lv))
          (fun _ _ => Commute.all _ _)).comp (Bialgebra.comulAlgHom 𝓞 (𝒮.Et v))) t := by
    intro Q Q' t
    rw [AlgHom.comp_apply, AlgHom.convMul_apply, AlgHom.comp_apply]
    change Algebra.TensorProduct.lift Q Q' (fun _ _ => Commute.all _ _) (Coalgebra.comul (R := 𝓞) (ιv t)) =
      Algebra.TensorProduct.lift (Q.comp (ιv : 𝒮.Et v →ₐ[𝓞] Lv)) (Q'.comp (ιv : 𝒮.Et v →ₐ[𝓞] Lv))
        (fun _ _ => Commute.all _ _) (Coalgebra.comul (R := 𝓞) t)
    rw [← CoalgHomClass.map_comp_comul_apply ιv t]
    generalize Coalgebra.comul (R := 𝓞) t = z
    induction z using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | tmul a b =>
      rw [TensorProduct.map_tmul, Algebra.TensorProduct.lift_tmul, Algebra.TensorProduct.lift_tmul]
      rfl
    | add x y hx hy => rw [map_add, map_add, map_add, hx, hy]

  set ξ : (Lv →ₐ[𝓞] Lv) → Localization.Away (p : Lv) := fun Q =>
    PLoc.wSeries p (fun n => MvFormalGroup.adicEval (Ideal.span {(p : Lv)}) (fun j => Q (Ψv (X j))) (𝒮.a i n)) +
      PLoc.wSeries p (fun k => (Q.comp (ιv : 𝒮.Et v →ₐ[𝓞] Lv)) (𝒮.ĉ i k v)) with hξ

  have hξmul : ∀ Q Q' : Lv →ₐ[𝓞] Lv, ξ (WithConv.toConv Q * WithConv.toConv Q').ofConv = ξ Q + ξ Q' := by
    intro Q Q'
    have h := hLOGA Lv hpL hLc v (Q.comp (ιv : 𝒮.Et v →ₐ[𝓞] Lv)) (Q'.comp (ιv : 𝒮.Et v →ₐ[𝓞] Lv))
      (fun j => Q (Ψv (X j))) (fun j => Q' (Ψv (X j))) (hQrad Q) (hQrad Q') i
    have e1 : (fun n => MvFormalGroup.adicEval (Ideal.span {(p : Lv)})
        (fun j => (WithConv.toConv Q * WithConv.toConv Q').ofConv (Ψv (X j))) (𝒮.a i n)) =
        (fun n => MvFormalGroup.adicEval (Ideal.span {(p : Lv)})
          (fun i => MvFormalGroup.adicEval (Ideal.span {(p : Lv)})
            (Sum.elim (fun j => Q (Ψv (X j)))
              (fun i => MvFormalGroup.adicEval (Ideal.span {(p : Lv)})
                (Sum.elim (fun j => Q' (Ψv (X j)))
                  (fun j => Algebra.TensorProduct.lift (Q.comp (ιv : 𝒮.Et v →ₐ[𝓞] Lv))
                    (Q'.comp (ιv : 𝒮.Et v →ₐ[𝓞] Lv)) (fun _ _ => Commute.all _ _) (c₂ v j)))
                (Φ.toPowerSeries i))) (Φ.toPowerSeries i)) (𝒮.a i n)) := by
      funext n
      congr 1
      funext j
      exact hconv_x Q Q' j
    have e2 : (fun k => ((WithConv.toConv Q * WithConv.toConv Q').ofConv.comp (ιv : 𝒮.Et v →ₐ[𝓞] Lv))
        (𝒮.ĉ i k v)) = (fun k => ((Algebra.TensorProduct.lift (Q.comp (ιv : 𝒮.Et v →ₐ[𝓞] Lv))
          (Q'.comp (ιv : 𝒮.Et v →ₐ[𝓞] Lv)) (fun _ _ => Commute.all _ _)).comp
            (Bialgebra.comulAlgHom 𝓞 (𝒮.Et v))) (𝒮.ĉ i k v)) :=
      funext fun k => hconv_y Q Q' _
    simp only [hξ]
    rw [e1, e2]
    exact h

  have hξone : ξ ((Algebra.ofId 𝓞 Lv).comp (Bialgebra.counitAlgHom 𝓞 Lv)) = 0 := by
    have hx0 : (fun j => ((Algebra.ofId 𝓞 Lv).comp (Bialgebra.counitAlgHom 𝓞 Lv)) (Ψv (X j))) =
        fun _ => (0 : Lv) := by
      funext j
      rw [AlgHom.comp_apply, Bialgebra.counitAlgHom_apply, hΨε, map_zero]
    have hy0 : (fun k => (((Algebra.ofId 𝓞 Lv).comp (Bialgebra.counitAlgHom 𝓞 Lv)).comp
        (ιv : 𝒮.Et v →ₐ[𝓞] Lv)) (𝒮.ĉ i k v)) = fun _ => (0 : Lv) := by
      funext k
      rw [AlgHom.comp_apply, AlgHom.comp_apply, Bialgebra.counitAlgHom_apply]
      change algebraMap 𝓞 Lv (Coalgebra.counit (R := 𝓞) (ιv (𝒮.ĉ i k v))) = 0
      rw [CoalgHomClass.counit_comp_apply, h𝒮.counit_ĉ, map_zero]
    have ha0 : (fun n => MvFormalGroup.adicEval (Ideal.span {(p : Lv)}) (fun _ : Fin 𝒮.d => (0 : Lv)) (𝒮.a i n)) =
        fun _ => (0 : Lv) :=
      funext fun n => adicEval_zero_eq_zero _ (h𝒮.constantCoeff_a i n)
    simp only [hξ]
    rw [hx0, hy0, ha0, PLoc.wSeries_eq_wPartialSum_of_forall_eq_zero p hpL (N := 0) (fun _ _ => rfl),
      PLoc.wPartialSum_zero, add_zero]

  have hξn : ∀ n : ℕ, ξ (PDivisibleGroup.Hopf.nsmulAlgHom 𝓞 Lv n) = n • ξ (AlgHom.id 𝓞 Lv) := by
    intro n
    induction n with
    | zero => rw [PDivisibleGroup.Hopf.nsmulAlgHom_zero, hξone, zero_smul]
    | succ n ih => rw [PDivisibleGroup.Hopf.nsmulAlgHom_succ, hξmul, ih, succ_nsmul]
  have hξid : ξ (AlgHom.id 𝓞 Lv) = 0 := by
    have h := hξn (p ^ v)
    rw [hkill, hξone] at h
    calc ξ (AlgHom.id 𝓞 Lv)
        = (PLoc.invPow p Lv v * algebraMap Lv (Localization.Away (p : Lv)) ((p : Lv) ^ v)) *
            ξ (AlgHom.id 𝓞 Lv) := by rw [PLoc.invPow_mul_algebraMap_pow, one_mul]
      _ = PLoc.invPow p Lv v * ((p ^ v : ℕ) • ξ (AlgHom.id 𝓞 Lv)) := by
          rw [nsmul_eq_mul, mul_assoc, Nat.cast_pow, map_pow, map_natCast]
      _ = 0 := by rw [← h, mul_zero]

  set fL : 𝒮.Gc v →ₐ[ZMod p] ZMod p ⊗[𝓞] Lv :=
    (ee : 𝒮.Gc v ⊗[ZMod p] 𝒮.Ge v →ₐ[ZMod p] ZMod p ⊗[𝓞] Lv).comp Algebra.TensorProduct.includeLeft with hfL
  set eL : 𝒮.Ge v →ₐ[ZMod p] ZMod p ⊗[𝓞] Lv :=
    (ee : 𝒮.Gc v ⊗[ZMod p] 𝒮.Ge v →ₐ[ZMod p] ZMod p ⊗[𝓞] Lv).comp Algebra.TensorProduct.includeRight with heL
  have hee : (ee : 𝒮.Gc v ⊗[ZMod p] 𝒮.Ge v →ₐ[ZMod p] ZMod p ⊗[𝓞] Lv) =
      Algebra.TensorProduct.lift fL eL (fun _ _ => Commute.all _ _) :=
    eq_lift_comp_includeLeft_includeRight _

  have hsplit : Deformation.DieudonneModule.eval (ZMod p) p
      ((ee.comp (𝒮.Θ v) : G v →ₐc[ZMod p] ZMod p ⊗[𝓞] Lv) : G v →ₐ[ZMod p] ZMod p ⊗[𝓞] Lv)
        (π v ((𝒮.α i : H₁.L) : Fin r → 𝓞)) =
      Deformation.DieudonneModule.eval (ZMod p) p fL
          (Deformation.DieudonneModule.map (ZMod p) p (𝒮.qc v) (π v ((𝒮.α i : H₁.L) : Fin r → 𝓞))) +
        Deformation.DieudonneModule.eval (ZMod p) p eL
          (Deformation.DieudonneModule.map (ZMod p) p (𝒮.πe v) (π v ((𝒮.α i : H₁.L) : Fin r → 𝓞))) := by
    change Deformation.DieudonneModule.eval (ZMod p) p
      ((ee : 𝒮.Gc v ⊗[ZMod p] 𝒮.Ge v →ₐ[ZMod p] ZMod p ⊗[𝓞] Lv).comp
        (𝒮.Θ v : G v →ₐ[ZMod p] 𝒮.Gc v ⊗[ZMod p] 𝒮.Ge v)) _ = _
    rw [hee, eval_lift_comp_eq_add p (𝒮.Θ v) (𝒮.qc v) (𝒮.πe v) (h𝒮.Θ_apply v), AddMonoidHom.add_apply,
      Deformation.DieudonneModule.eval_comp_bialgHom, Deformation.DieudonneModule.eval_comp_bialgHom]

  rw [← Deformation.DieudonneModule.toCovector_mem_wKer_iff hpL hred_ker.le hred_surj,
    Deformation.DieudonneModule.toCovector_map, ← Deformation.DieudonneModule.eval_apply]
  refine (UnipotentWittCovector.w_eq_zero_iff_mem_wKer p redL hpL hred_ker.le hred_surj _).1 ?_

  obtain ⟨n, u, hu, hcoef, hzero⟩ := h𝒮.realisation_conn v i
  obtain ⟨n', u', hu', hcoef', hzero'⟩ := h𝒮.realisation_etale v i
  set c : ℕ → Lv := fun k => MvFormalGroup.adicEval (Ideal.span {(p : Lv)}) (fun j => Ψv (X j)) (𝒮.a i k) with hc
  set c' : ℕ → Lv := fun k => ιv (𝒮.ĉ i k v) with hc'
  have hredc : ∀ k, redL (c k) = fL (𝒮.κ v (𝒮.abar i k)) := fun k => by
    rw [hc]
    simp only
    rw [← hΨeval, ← h𝒮.a_map]
    exact (heeκ (𝒮.a i k)).symm
  have hredc' : ∀ k, redL (c' k) = eL (𝒮.θe v ((1 : ZMod p) ⊗ₜ[𝓞] 𝒮.ĉ i k v)) := fun k =>
    (heeθ _).symm
  obtain ⟨N, hN⟩ := exists_forall_wSeries_sub_wPartialSum_mem_pSub p c
    (Deformation.FontaineLift.isPadicLimit_wPartialSum_adicEval p (𝒮.a i) (h𝒮.constantCoeff_a i) Lv
      (fun j => Ψv (X j)) hΨrad)
  have hc'mem : ∀ k, n' ≤ k → c' k ∈ Ideal.span {(p : Lv)} := fun k hk => by
    rw [← hred_ker, RingHom.mem_ker, hredc', hzero' k hk, map_zero]
  obtain ⟨N', hN'⟩ := exists_forall_wSeries_sub_wPartialSum_mem_pSub_of_forall_mem p c' n' hc'mem
  obtain ⟨Zc, hZc1, hZc2⟩ := exists_covector_lift p redL fL.toRingHom
    (u : TruncatedWittVector p n (𝒮.Gc v)) c
    (fun k hk => by rw [hredc, hcoef k hk]; rfl) (fun k hk => by rw [hredc, hzero k hk, map_zero]) N
  obtain ⟨Ze, hZe1, hZe2⟩ := exists_covector_lift p redL eL.toRingHom
    (u' : TruncatedWittVector p n' (𝒮.Ge v)) c'
    (fun k hk => by rw [hredc', hcoef' k hk]; rfl) (fun k hk => by rw [hredc', hzero' k hk, map_zero]) N'
  have hZ : UnipotentWittCovector.map p redL (Zc + Ze) =
      Deformation.DieudonneModule.eval (ZMod p) p
        ((ee.comp (𝒮.Θ v) : G v →ₐc[ZMod p] ZMod p ⊗[𝓞] Lv) : G v →ₐ[ZMod p] ZMod p ⊗[𝓞] Lv)
        (π v ((𝒮.α i : H₁.L) : Fin r → 𝓞)) := by
    rw [map_add, hZc1, hZe1, hsplit, ← hu, ← hu', Deformation.DieudonneModule.eval_of,
      Deformation.DieudonneModule.eval_of]
  rw [← hZ, UnipotentWittCovector.w_map p redL hred_ker.le, Submodule.Quotient.mk_eq_zero, map_add, hZc2, hZe2]

  have hξid' : PLoc.wSeries p c + PLoc.wSeries p c' = 0 := hξid
  have e : PLoc.wPartialSum p c (n + N) + PLoc.wPartialSum p c' (n' + N') =
      -((PLoc.wSeries p c - PLoc.wPartialSum p c (n + N)) +
        (PLoc.wSeries p c' - PLoc.wPartialSum p c' (n' + N'))) + (PLoc.wSeries p c + PLoc.wSeries p c') := by
    abel
  rw [e, hξid', add_zero]
  exact neg_mem (add_mem (hN _ (Nat.le_add_left _ _)) (hN' _ (Nat.le_add_left _ _)))
