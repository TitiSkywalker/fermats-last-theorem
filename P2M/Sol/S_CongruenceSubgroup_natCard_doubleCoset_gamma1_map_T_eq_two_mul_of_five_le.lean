import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Sheaves.Presheaf
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Adjunction.Unique
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Matrix.Integer
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.ArithmeticSubgroups
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.Category.TopCat.Opens
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Init
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_CongruenceSubgroup_natCard_doubleCoset_gamma1_map_T_eq_two_mul_of_five_le

set_option autoImplicit false

open scoped MatrixGroups

namespace CuspKit

theorem map_apply (N : ℕ) (γ : SL(2, ℤ)) (i j : Fin 2) :
    (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom (ZMod N)) γ) i j = ((γ i j : ℤ) : ZMod N) := by
  simp [Matrix.SpecialLinearGroup.map_apply_coe]

theorem mem_map_gamma1_iff (N : ℕ) [NeZero N] (g : SL(2, ZMod N)) :
    g ∈ (CongruenceSubgroup.Gamma1 N).map (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom (ZMod N))) ↔
      g 0 0 = 1 ∧ g 1 0 = 0 ∧ g 1 1 = 1 := by
  constructor
  · rintro ⟨γ, hγ, rfl⟩
    rw [SetLike.mem_coe, CongruenceSubgroup.Gamma1_mem] at hγ
    obtain ⟨h00, h11, h10⟩ := hγ
    refine ⟨?_, ?_, ?_⟩ <;> rw [map_apply]
    · exact h00
    · exact h10
    · exact h11
  · rintro ⟨h00, h10, h11⟩
    refine ⟨ModularGroup.T ^ ((g 0 1).val : ℤ), ?_, ?_⟩
    · rw [SetLike.mem_coe, CongruenceSubgroup.Gamma1_mem]
      simp [ModularGroup.coe_T_zpow]
    · ext i j
      rw [map_apply]
      fin_cases i <;> fin_cases j <;> simp [ModularGroup.coe_T_zpow, h00, h10, h11, ZMod.natCast_zmod_val]

theorem mem_map_zpowers_T_iff (N : ℕ) [NeZero N] (g : SL(2, ZMod N)) :
    g ∈ (Subgroup.zpowers ModularGroup.T).map (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom (ZMod N))) ↔
      g 0 0 = 1 ∧ g 1 0 = 0 ∧ g 1 1 = 1 := by
  constructor
  · rintro ⟨γ, hγ, rfl⟩
    rw [SetLike.mem_coe, Subgroup.mem_zpowers_iff] at hγ
    obtain ⟨n, rfl⟩ := hγ
    refine ⟨?_, ?_, ?_⟩ <;> rw [map_apply] <;> simp [ModularGroup.coe_T_zpow]
  · rintro ⟨h00, h10, h11⟩
    refine ⟨ModularGroup.T ^ ((g 0 1).val : ℤ), ?_, ?_⟩
    · rw [SetLike.mem_coe, Subgroup.mem_zpowers_iff]
      exact ⟨_, rfl⟩
    · ext i j
      rw [map_apply]
      fin_cases i <;> fin_cases j <;> simp [ModularGroup.coe_T_zpow, h00, h10, h11, ZMod.natCast_zmod_val]

section Unipotent

variable {R : Type*} [CommRing R]

def uni (s : R) : SL(2, R) := ⟨!![1, s; 0, 1], by simp [Matrix.det_fin_two_of]⟩

@[scoped simp] theorem uni_00 (s : R) : (uni s) 0 0 = 1 := rfl
@[scoped simp] theorem uni_01 (s : R) : (uni s) 0 1 = s := rfl
@[scoped simp] theorem uni_10 (s : R) : (uni s) 1 0 = 0 := rfl
@[scoped simp] theorem uni_11 (s : R) : (uni s) 1 1 = 1 := rfl

end Unipotent

end CuspKit
p2m_reactivate "P2MW.S_CongruenceSubgroup_natCard_doubleCoset_gamma1_map_T_eq_two_mul_of_five_le.CuspKit"

namespace CuspKit

open Matrix

variable (N : ℕ) [NeZero N]

local notation "GN" => SL(2, ZMod N)
local notation "rN" => (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom (ZMod N)))

theorem map_neg_one : rN (-1 : SL(2, ℤ)) = (-1 : GN) := by
  ext i j
  rw [map_apply]
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.SpecialLinearGroup.coe_neg, Matrix.SpecialLinearGroup.coe_one, Matrix.one_apply]

theorem mem_zpowers_neg_one' {z : GN} (hz : z ∈ Subgroup.zpowers (-1 : GN)) : z = 1 ∨ z = -1 := by
  rw [Subgroup.zpowers_eq_closure] at hz
  induction hz using Subgroup.closure_induction with
  | mem x hx => right; simpa using hx
  | one => left; rfl
  | mul x y _ _ hx hy =>
    rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
    · left; exact one_mul 1
    · right; exact one_mul _
    · right; exact mul_one _
    · left; rw [neg_mul_neg, one_mul]
  | inv x _ hx =>
    rcases hx with rfl | rfl
    · left; exact inv_one
    · right; exact inv_eq_of_mul_eq_one_right (by rw [neg_mul_neg, one_mul])

scoped instance zpowers_neg_one_normal' : (Subgroup.zpowers (-1 : GN)).Normal := by
  refine ⟨fun n hn g => ?_⟩
  rcases mem_zpowers_neg_one' N hn with rfl | rfl
  · rw [mul_one, mul_inv_cancel]; exact Subgroup.one_mem _
  · rw [mul_neg, mul_one, neg_mul, mul_inv_cancel]; exact Subgroup.mem_zpowers _

theorem mem_map_sup_iff (g : GN) :
    g ∈ (Subgroup.zpowers ModularGroup.T ⊔ Subgroup.zpowers (-1 : SL(2, ℤ))).map rN ↔
      ∃ v : GN, v ∈ (Subgroup.zpowers ModularGroup.T).map rN ∧ (g = v ∨ g = -v) := by
  rw [Subgroup.map_sup, show (Subgroup.zpowers (-1 : SL(2, ℤ))).map rN = Subgroup.zpowers (-1 : GN) by
    rw [MonoidHom.map_zpowers, map_neg_one], Subgroup.mem_sup_of_normal_right]
  constructor
  · rintro ⟨v, hv, z, hz, rfl⟩
    refine ⟨v, hv, ?_⟩
    rcases mem_zpowers_neg_one' N hz with rfl | rfl
    · left; exact mul_one v
    · right; rw [mul_neg, mul_one]
  · rintro ⟨v, hv, hg | hg⟩ <;> rw [hg]
    · exact ⟨v, hv, 1, Subgroup.one_mem _, mul_one v⟩
    · exact ⟨v, hv, -1, Subgroup.mem_zpowers _, by rw [mul_neg, mul_one]⟩

theorem unipotent_inv {x : GN} (h : x 0 0 = 1 ∧ x 1 0 = 0 ∧ x 1 1 = 1) :
    (x⁻¹ : GN) 0 0 = 1 ∧ (x⁻¹ : GN) 1 0 = 0 ∧ (x⁻¹ : GN) 1 1 = 1 := by
  obtain ⟨h00, h10, h11⟩ := h
  refine ⟨?_, ?_, ?_⟩ <;>
    simp [Matrix.SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two, h00, h10, h11]

theorem not_rel_neg (hN : 5 ≤ N) (x a b : GN) (ha : a 0 0 = 1 ∧ a 1 0 = 0 ∧ a 1 1 = 1)
    (hb : b 0 0 = 1 ∧ b 1 0 = 0 ∧ b 1 1 = 1) (h : -x = a * x * b) : False := by

  have hb' := unipotent_inv N hb
  have key : (a : Matrix (Fin 2) (Fin 2) (ZMod N)) = (x : Matrix (Fin 2) (Fin 2) (ZMod N)) * ((-b⁻¹ : GN) : Matrix (Fin 2) (Fin 2) (ZMod N)) *
      ((x⁻¹ : GN) : Matrix (Fin 2) (Fin 2) (ZMod N)) := by
    have h1 : a = (-x) * b⁻¹ * x⁻¹ := by rw [h]; group
    have h2 : (-x) * b⁻¹ * x⁻¹ = x * (-b⁻¹) * x⁻¹ := by rw [neg_mul, mul_neg, neg_mul]
    rw [h1, h2, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul]
  have htr : Matrix.trace (a : Matrix (Fin 2) (Fin 2) (ZMod N)) = Matrix.trace (((-b⁻¹ : GN)) : Matrix (Fin 2) (Fin 2) (ZMod N)) := by
    rw [key, Matrix.mul_assoc, Matrix.trace_mul_comm, Matrix.mul_assoc, ← Matrix.SpecialLinearGroup.coe_mul,
      inv_mul_cancel, Matrix.SpecialLinearGroup.coe_one, Matrix.mul_one]
  rw [Matrix.trace_fin_two, Matrix.trace_fin_two] at htr
  have e1 : (a : Matrix (Fin 2) (Fin 2) (ZMod N)) 0 0 + (a : Matrix (Fin 2) (Fin 2) (ZMod N)) 1 1 = 2 := by
    rw [ha.1, ha.2.2]; norm_num
  have e2 : ((-b⁻¹ : GN) : Matrix (Fin 2) (Fin 2) (ZMod N)) 0 0 + ((-b⁻¹ : GN) : Matrix (Fin 2) (Fin 2) (ZMod N)) 1 1 = -2 := by
    rw [Matrix.SpecialLinearGroup.coe_neg, Matrix.neg_apply, Matrix.neg_apply]
    have := hb'.1; have := hb'.2.2
    show -((b⁻¹ : GN) 0 0) + -((b⁻¹ : GN) 1 1) = -2
    rw [hb'.1, hb'.2.2]; norm_num
  rw [e1, e2] at htr
  have h4 : ((4 : ℕ) : ZMod N) = 0 := by
    have : (2 : ZMod N) + 2 = 0 := by nth_rewrite 2 [htr]; exact add_neg_cancel 2
    exact_mod_cast (show (2 : ZMod N) + 2 = (4 : ℕ) by norm_num) ▸ this
  rw [ZMod.natCast_eq_zero_iff] at h4
  have := Nat.le_of_dvd (by norm_num) h4
  omega

end CuspKit
p2m_reactivate "P2MW.S_CongruenceSubgroup_natCard_doubleCoset_gamma1_map_T_eq_two_mul_of_five_le.CuspKit"

namespace CuspKit

open Matrix

variable (N : ℕ) [NeZero N]

local notation "GN" => SL(2, ZMod N)
local notation "rN" => (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom (ZMod N)))

theorem natCard_halving (hN : 5 ≤ N) :
    Nat.card (DoubleCoset.Quotient (((CongruenceSubgroup.Gamma1 N).map rN : Subgroup GN) : Set GN)
        (((Subgroup.zpowers ModularGroup.T).map rN : Subgroup GN) : Set GN)) =
      2 * Nat.card (DoubleCoset.Quotient (((CongruenceSubgroup.Gamma1 N).map rN : Subgroup GN) : Set GN)
        (((Subgroup.zpowers ModularGroup.T ⊔ Subgroup.zpowers (-1 : SL(2, ℤ))).map rN : Subgroup GN) : Set GN)) := by
  classical
  set U : Subgroup GN := (CongruenceSubgroup.Gamma1 N).map rN with hUdef
  set V : Subgroup GN := (Subgroup.zpowers ModularGroup.T).map rN with hVdef
  set PV : Subgroup GN := (Subgroup.zpowers ModularGroup.T ⊔ Subgroup.zpowers (-1 : SL(2, ℤ))).map rN with hPVdef
  have hU : ∀ g : GN, g ∈ U ↔ g 0 0 = 1 ∧ g 1 0 = 0 ∧ g 1 1 = 1 := fun g => mem_map_gamma1_iff N g
  have hV : ∀ g : GN, g ∈ V ↔ g 0 0 = 1 ∧ g 1 0 = 0 ∧ g 1 1 = 1 := fun g => mem_map_zpowers_T_iff N g
  have hPV : ∀ g : GN, g ∈ PV ↔ ∃ v : GN, v ∈ V ∧ (g = v ∨ g = -v) := fun g => mem_map_sup_iff N g
  have hVPV : V ≤ PV := Subgroup.map_mono le_sup_left
  have hnegPV : (-1 : GN) ∈ PV := (hPV _).mpr ⟨1, V.one_mem, Or.inr rfl⟩

  let π : DoubleCoset.Quotient (U : Set GN) (V : Set GN) → DoubleCoset.Quotient (U : Set GN) (PV : Set GN) :=
    Quotient.map' id (fun x y h => by
      obtain ⟨a, ha, b, hb, rfl⟩ := DoubleCoset.rel_iff.mp h
      exact DoubleCoset.rel_iff.mpr ⟨a, ha, b, hVPV hb, rfl⟩)
  let σ : DoubleCoset.Quotient (U : Set GN) (V : Set GN) → DoubleCoset.Quotient (U : Set GN) (V : Set GN) :=
    Quotient.map' (fun g : GN => -g) (fun x y h => by
      obtain ⟨a, ha, b, hb, rfl⟩ := DoubleCoset.rel_iff.mp h
      exact DoubleCoset.rel_iff.mpr ⟨a, ha, b, hb, by rw [mul_neg, neg_mul]⟩)
  have hπ : ∀ g : GN, π (Quotient.mk _ g) = Quotient.mk _ g := fun _ => rfl
  have hσ : ∀ g : GN, σ (Quotient.mk _ g) = Quotient.mk _ (-g) := fun _ => rfl
  have hπσ : ∀ x, π (σ x) = π x := by
    intro x
    induction x using Quotient.inductionOn with
    | h g =>
    rw [hσ, hπ, hπ]
    apply Quotient.sound
    exact DoubleCoset.rel_iff.mpr ⟨1, U.one_mem, -1, hnegPV, by rw [one_mul, mul_neg, mul_one, neg_neg]⟩
  have hσne : ∀ x, σ x ≠ x := by
    intro x
    induction x using Quotient.inductionOn with
    | h g =>
    rw [hσ]
    intro h
    obtain ⟨a, ha, b, hb, hg⟩ := DoubleCoset.rel_iff.mp (Quotient.exact h)

    apply not_rel_neg N hN g a b ((hU a).mp ha) ((hV b).mp hb)
    have : -g = -(a * -g * b) := by rw [← hg]
    rw [this, mul_neg, neg_mul, neg_neg]

  have hfib : ∀ x y, π x = π y ↔ (y = x ∨ y = σ x) := by
    intro x y
    induction x using Quotient.inductionOn with
    | h gx =>
    induction y using Quotient.inductionOn with
    | h gy =>
    constructor
    · intro h
      rw [hπ, hπ] at h
      obtain ⟨a, ha, b, hb, hgy⟩ := DoubleCoset.rel_iff.mp (Quotient.exact h)
      obtain ⟨v, hv, hbv | hbv⟩ := (hPV b).mp hb
      · left
        apply Quotient.sound
        refine DoubleCoset.rel_iff.mpr ⟨a⁻¹, U.inv_mem ha, v⁻¹, V.inv_mem hv, ?_⟩
        rw [hgy, hbv]; group
      · right
        rw [hσ]
        apply Quotient.sound
        refine DoubleCoset.rel_iff.mpr ⟨a⁻¹, U.inv_mem ha, v⁻¹, V.inv_mem hv, ?_⟩
        have e : a⁻¹ * (a * gx * v) * v⁻¹ = gx := by group
        rw [hgy, hbv, mul_neg, mul_neg, neg_mul, e]
    · rintro (h | h)
      · exact (congrArg π h).symm
      · exact ((congrArg π h).trans (hπσ _)).symm

  haveI : Finite (DoubleCoset.Quotient (U : Set GN) (V : Set GN)) := Quotient.finite _
  haveI : Finite (DoubleCoset.Quotient (U : Set GN) (PV : Set GN)) := Quotient.finite _
  haveI := Fintype.ofFinite (DoubleCoset.Quotient (U : Set GN) (PV : Set GN))
  have hcard : ∀ y, Nat.card {x // π x = y} = 2 := by
    intro y
    induction y using Quotient.inductionOn with
    | h g =>
    rw [Nat.card_eq_two_iff]
    refine ⟨⟨Quotient.mk _ g, hπ g⟩, ⟨σ (Quotient.mk _ g), by rw [hπσ, hπ]⟩, fun h => hσne (Quotient.mk _ g) (congrArg Subtype.val h).symm, ?_⟩
    rw [Set.eq_univ_iff_forall]
    rintro ⟨x, hx⟩
    rw [← hπ g] at hx
    rcases (hfib _ _).mp hx.symm with h | h
    · exact Or.inl (Subtype.ext h)
    · exact Or.inr (Subtype.ext h)
  rw [← Nat.card_congr (Equiv.sigmaFiberEquiv π), Nat.card_sigma, Finset.sum_congr rfl (fun y _ => hcard y),
    Finset.sum_const, Finset.card_univ, smul_eq_mul, mul_comm, Nat.card_eq_fintype_card]

end CuspKit
p2m_reactivate "P2MW.S_CongruenceSubgroup_natCard_doubleCoset_gamma1_map_T_eq_two_mul_of_five_le.CuspKit"

theorem solution
    (N : ℕ) [NeZero N] (hN : 5 ≤ N) :
    Nat.card (DoubleCoset.Quotient (((CongruenceSubgroup.Gamma1 N).map (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom (ZMod N)))) : Set SL(2, ZMod N)) (((Subgroup.zpowers ModularGroup.T).map (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom (ZMod N)))) : Set SL(2, ZMod N))) =
      2 * Nat.card (DoubleCoset.Quotient (((CongruenceSubgroup.Gamma1 N).map (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom (ZMod N)))) : Set SL(2, ZMod N)) (((Subgroup.zpowers ModularGroup.T ⊔ Subgroup.zpowers (-1 : SL(2, ℤ))).map (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom (ZMod N)))) : Set SL(2, ZMod N))) :=
  CuspKit.natCard_halving N hN

end S_CongruenceSubgroup_natCard_doubleCoset_gamma1_map_T_eq_two_mul_of_five_le
end P2MW

-- merged from Theorems/Thm_CongruenceSubgroup_natCard_doubleCoset_gamma1_map_T_eq_two_mul_of_five_le.lean
section
set_option autoImplicit false

open scoped MatrixGroups

theorem CongruenceSubgroup.natCard_doubleCoset_gamma1_map_T_eq_two_mul_of_five_le
    (N : ℕ) [NeZero N] (hN : 5 ≤ N) :
    Nat.card (DoubleCoset.Quotient (((CongruenceSubgroup.Gamma1 N).map (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom (ZMod N)))) : Set SL(2, ZMod N)) (((Subgroup.zpowers ModularGroup.T).map (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom (ZMod N)))) : Set SL(2, ZMod N))) =
      2 * Nat.card (DoubleCoset.Quotient (((CongruenceSubgroup.Gamma1 N).map (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom (ZMod N)))) : Set SL(2, ZMod N)) (((Subgroup.zpowers ModularGroup.T ⊔ Subgroup.zpowers (-1 : SL(2, ℤ))).map (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom (ZMod N)))) : Set SL(2, ZMod N))) := by p2m_exact_reverting @_root_.P2MW.S_CongruenceSubgroup_natCard_doubleCoset_gamma1_map_T_eq_two_mul_of_five_le.solution

end
