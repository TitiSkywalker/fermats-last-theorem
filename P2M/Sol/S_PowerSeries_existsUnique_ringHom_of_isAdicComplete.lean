import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Pi.Interval
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.RingHom
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PowerSeries.Evaluation
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.MvPowerSeries.Evaluation
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_PowerSeries_existsUnique_ringHom_of_isAdicComplete
set_option autoImplicit false

namespace PowerSeries
p2m_export "PowerSeries" "coe_mul mk trunc eval₂_X coeff_coe coeff_C eval₂_trunc_eq_sum_range eval₂ trunc_trunc_mul_trunc coe_one eval₂_C coe_X ext map C coeff X coe_C coeff_X"
p2m_open "PowerSeries"

variable {A S : Type*} [CommRing A] [CommRing S]

theorem liftOfIsAdicComplete_sum_range_sub_sum_range_mem (J : Ideal S) (θ : A →+* S) (x : S)
    (hx : x ∈ J) (F : PowerSeries A) {m N : ℕ} (h : m ≤ N) :
    (Finset.range N).sum (fun i => θ (PowerSeries.coeff i F) * x ^ i) -
      (Finset.range m).sum (fun i => θ (PowerSeries.coeff i F) * x ^ i) ∈ J ^ m := by
  rw [← Finset.sum_range_add_sum_Ico _ h, add_sub_cancel_left]
  refine Ideal.sum_mem _ fun i hi => ?_
  rw [Finset.mem_Ico] at hi
  exact Ideal.mul_mem_left _ _ (Ideal.pow_le_pow_right hi.1 (Ideal.pow_mem_pow hx i))

theorem liftOfIsAdicComplete_eval₂_sub_eval₂_trunc_mem (J : Ideal S) (θ : A →+* S) (x : S)
    (hx : x ∈ J) (P : Polynomial A) (n : ℕ) :
    Polynomial.eval₂ θ x P - Polynomial.eval₂ θ x (PowerSeries.trunc n (P : PowerSeries A)) ∈ J ^ n := by
  have hN : P.natDegree < max n (P.natDegree + 1) := by omega
  rw [Polynomial.eval₂_eq_sum_range' θ hN, PowerSeries.eval₂_trunc_eq_sum_range]
  simpa only [Polynomial.coeff_coe] using
    liftOfIsAdicComplete_sum_range_sub_sum_range_mem J θ x hx (P : PowerSeries A)
      (le_max_left n (P.natDegree + 1))

noncomputable def liftOfIsAdicCompleteAux (J : Ideal S) (θ : A →+* S) (x : S) (hx : x ∈ J) (n : ℕ) :
    PowerSeries A →+* S ⧸ J ^ n where
  toFun F := Ideal.Quotient.mk (J ^ n) (Polynomial.eval₂ θ x (PowerSeries.trunc n F))
  map_one' := by
    rw [← map_one (Ideal.Quotient.mk (J ^ n)), Ideal.Quotient.eq, ← Polynomial.eval₂_one θ x,
      ← Polynomial.coe_one]
    rw [← neg_mem_iff, neg_sub]
    exact liftOfIsAdicComplete_eval₂_sub_eval₂_trunc_mem J θ x hx 1 n
  map_mul' F G := by
    rw [← map_mul, Ideal.Quotient.eq, ← Polynomial.eval₂_mul, ← PowerSeries.trunc_trunc_mul_trunc,
      ← Polynomial.coe_mul, ← neg_mem_iff, neg_sub]
    exact liftOfIsAdicComplete_eval₂_sub_eval₂_trunc_mem J θ x hx _ n
  map_zero' := by simp
  map_add' F G := by simp [Polynomial.eval₂_add]

theorem liftOfIsAdicCompleteAux_apply (J : Ideal S) (θ : A →+* S) (x : S) (hx : x ∈ J) (n : ℕ)
    (F : PowerSeries A) :
    liftOfIsAdicCompleteAux J θ x hx n F =
      Ideal.Quotient.mk (J ^ n) ((Finset.range n).sum (fun i => θ (PowerSeries.coeff i F) * x ^ i)) := by
  simp [liftOfIsAdicCompleteAux, PowerSeries.eval₂_trunc_eq_sum_range]

theorem liftOfIsAdicCompleteAux_compat (J : Ideal S) (θ : A →+* S) (x : S) (hx : x ∈ J) {m n : ℕ}
    (hle : m ≤ n) :
    (Ideal.Quotient.factorPow J hle).comp (liftOfIsAdicCompleteAux J θ x hx n) =
      liftOfIsAdicCompleteAux J θ x hx m := by
  ext F
  simp only [RingHom.comp_apply, liftOfIsAdicCompleteAux_apply, Ideal.Quotient.factorPow,
    Ideal.Quotient.factor_mk, Ideal.Quotient.eq]
  exact liftOfIsAdicComplete_sum_range_sub_sum_range_mem J θ x hx F hle

end PowerSeries

namespace PowerSeries p2m_export "PowerSeries" "coe_mul mk trunc eval₂_X coeff_coe coeff_C eval₂_trunc_eq_sum_range eval₂ trunc_trunc_mul_trunc coe_one eval₂_C coe_X ext map C coeff X coe_C coeff_X" end PowerSeries
p2m_open_scoped "PowerSeries" in
noncomputable def PowerSeries.liftOfIsAdicComplete {A S : Type*} [CommRing A] [CommRing S]
    (J : Ideal S) [IsAdicComplete J S] (θ : A →+* S) (x : S) (hx : x ∈ J) : PowerSeries A →+* S :=
  IsAdicComplete.liftRingHom J (PowerSeries.liftOfIsAdicCompleteAux J θ x hx)
    (fun hle => PowerSeries.liftOfIsAdicCompleteAux_compat J θ x hx hle)

p2m_open_scoped "PowerSeries" in

theorem PowerSeries.liftOfIsAdicComplete_sub_sum_mem {A S : Type*} [CommRing A] [CommRing S]
    (J : Ideal S) [IsAdicComplete J S] (θ : A →+* S) (x : S) (hx : x ∈ J) (F : PowerSeries A) (n : ℕ) :
    PowerSeries.liftOfIsAdicComplete J θ x hx F -
      (Finset.range n).sum (fun i => θ (PowerSeries.coeff i F) * x ^ i) ∈ J ^ n := by
  rw [← Ideal.Quotient.eq, ← PowerSeries.liftOfIsAdicCompleteAux_apply J θ x hx]
  exact IsAdicComplete.mk_liftRingHom J _ _ n F

namespace PowerSeries
p2m_export "PowerSeries" "coe_mul mk trunc eval₂_X coeff_coe coeff_C eval₂_trunc_eq_sum_range eval₂ trunc_trunc_mul_trunc coe_one eval₂_C coe_X ext map C coeff X coe_C coeff_X"
p2m_open "PowerSeries"

variable {A S : Type*} [CommRing A] [CommRing S]

theorem liftOfIsAdicComplete_eq_of_forall_sub_mem (J : Ideal S) [IsHausdorff J S] {a b : S}
    (h : ∀ n, a - b ∈ J ^ n) : a = b := by
  refine sub_eq_zero.mp (IsHausdorff.haus ‹_› _ fun n => ?_)
  rw [SModEq.zero]
  simpa [smul_eq_mul, Ideal.mul_top] using h n

end PowerSeries

p2m_open_scoped "PowerSeries" in

theorem PowerSeries.eq_liftOfIsAdicComplete {A S : Type*} [CommRing A] [CommRing S]
    (J : Ideal S) [IsAdicComplete J S] (θ : A →+* S) (x : S) (hx : x ∈ J) (φ : PowerSeries A →+* S)
    (hC : ∀ a, φ (PowerSeries.C a) = θ a) (hX : φ PowerSeries.X = x)
    (hcont : ∀ F n, φ F - (Finset.range n).sum (fun i => θ (PowerSeries.coeff i F) * x ^ i) ∈ J ^ n) :
    φ = PowerSeries.liftOfIsAdicComplete J θ x hx := by
  have := And.intro hC hX; clear this
  refine RingHom.ext fun F => PowerSeries.liftOfIsAdicComplete_eq_of_forall_sub_mem J fun n => ?_
  simpa using sub_mem (hcont F n) (PowerSeries.liftOfIsAdicComplete_sub_sum_mem J θ x hx F n)

theorem solution {A S : Type*} [CommRing A] [CommRing S]
    (J : Ideal S) [IsAdicComplete J S] (θ : A →+* S) (x : S) (hx : x ∈ J) :
    ∃! φ : PowerSeries A →+* S,
      ∀ (F : PowerSeries A) (n : ℕ),
        φ F - (Finset.range n).sum (fun i => θ (PowerSeries.coeff i F) * x ^ i) ∈ J ^ n := by
  refine ⟨PowerSeries.liftOfIsAdicComplete J θ x hx, PowerSeries.liftOfIsAdicComplete_sub_sum_mem J θ x hx, ?_⟩
  intro φ hφ
  apply PowerSeries.eq_liftOfIsAdicComplete J θ x hx φ ?_ ?_ hφ
  · intro a
    rw [← sub_eq_zero]
    apply IsHausdorff.haus (inferInstance : IsHausdorff J S)
    intro n
    rw [SModEq.zero, smul_eq_mul, Ideal.mul_top]
    have h := hφ (PowerSeries.C a) (n + 1)
    rw [Finset.sum_range_succ', Finset.sum_eq_zero] at h
    · simpa using Ideal.pow_le_pow_right (Nat.le_succ n) h
    · intro i _
      rw [PowerSeries.coeff_C, if_neg (Nat.succ_ne_zero i), map_zero, zero_mul]
  · rw [← sub_eq_zero]
    apply IsHausdorff.haus (inferInstance : IsHausdorff J S)
    intro n
    rw [SModEq.zero, smul_eq_mul, Ideal.mul_top]
    have h := hφ PowerSeries.X (n + 2)
    rw [Finset.sum_eq_single 1] at h
    · simpa using Ideal.pow_le_pow_right (by omega : n ≤ n + 2) h
    · intro i _ hi
      rw [PowerSeries.coeff_X, if_neg hi, map_zero, zero_mul]
    · intro h1; exfalso; apply h1; simp

end S_PowerSeries_existsUnique_ringHom_of_isAdicComplete
end P2MW

-- merged from Theorems/Thm_PowerSeries_existsUnique_ringHom_of_isAdicComplete.lean
section
theorem PowerSeries.existsUnique_ringHom_of_isAdicComplete {A S : Type*} [CommRing A] [CommRing S]
    (J : Ideal S) [IsAdicComplete J S] (θ : A →+* S) (x : S) (hx : x ∈ J) :
    ∃! φ : PowerSeries A →+* S,
      ∀ (F : PowerSeries A) (n : ℕ),
        φ F - (Finset.range n).sum (fun i => θ (PowerSeries.coeff i F) * x ^ i) ∈ J ^ n := by p2m_exact_reverting @_root_.P2MW.S_PowerSeries_existsUnique_ringHom_of_isAdicComplete.solution

end
