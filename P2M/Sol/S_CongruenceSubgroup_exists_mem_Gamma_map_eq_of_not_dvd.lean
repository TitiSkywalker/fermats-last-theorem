import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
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

namespace P2MW.S_CongruenceSubgroup_exists_mem_Gamma_map_eq_of_not_dvd

set_option autoImplicit false

open scoped MatrixGroups

namespace Ws50RED

def U01 (k : ℤ) : SL(2, ℤ) := ⟨!![1, k; 0, 1], by simp [Matrix.det_fin_two_of]⟩
def U10 (k : ℤ) : SL(2, ℤ) := ⟨!![1, 0; k, 1], by simp [Matrix.det_fin_two_of]⟩

theorem U01_mem_Gamma {N : ℕ} {k : ℤ} (hk : (N : ℤ) ∣ k) : U01 k ∈ CongruenceSubgroup.Gamma N := by
  rw [CongruenceSubgroup.Gamma_mem]
  obtain ⟨t, rfl⟩ := hk
  simp [U01]

theorem U10_mem_Gamma {N : ℕ} {k : ℤ} (hk : (N : ℤ) ∣ k) : U10 k ∈ CongruenceSubgroup.Gamma N := by
  rw [CongruenceSubgroup.Gamma_mem]
  obtain ⟨t, rfl⟩ := hk
  simp [U10]

variable (p : ℕ) [Fact p.Prime]

abbrev red : SL(2, ℤ) →* SL(2, ZMod p) := Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod p))

def u01 (c : ZMod p) : SL(2, ZMod p) := ⟨!![1, c; 0, 1], by simp [Matrix.det_fin_two_of]⟩
def u10 (c : ZMod p) : SL(2, ZMod p) := ⟨!![1, 0; c, 1], by simp [Matrix.det_fin_two_of]⟩

theorem red_U01 (k : ℤ) : red p (U01 k) = u01 p (k : ZMod p) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [red, U01, u01]

theorem red_U10 (k : ℤ) : red p (U10 k) = u10 p (k : ZMod p) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [red, U10, u10]

theorem exists_lift {N : ℕ} (hpN : ¬ p ∣ N) (c : ZMod p) : ∃ k : ℤ, (N : ℤ) ∣ k ∧ (k : ZMod p) = c := by
  have hcop : N.Coprime p := (Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd Fact.out).mpr hpN))
  obtain ⟨k, hkN, hkp⟩ := Nat.chineseRemainder hcop 0 c.val
  refine ⟨(k : ℤ), ?_, ?_⟩
  · have : N ∣ k := (Nat.modEq_zero_iff_dvd.mp hkN)
    exact_mod_cast this
  · have h1 : ((k : ℕ) : ZMod p) = ((c.val : ℕ) : ZMod p) := (ZMod.natCast_eq_natCast_iff _ _ _).mpr hkp
    rw [ZMod.natCast_val, ZMod.cast_id', id] at h1
    exact_mod_cast h1

abbrev S (N : ℕ) : Subgroup SL(2, ZMod p) := (CongruenceSubgroup.Gamma N).map (red p)

theorem u01_mem {N : ℕ} (hpN : ¬ p ∣ N) (c : ZMod p) : u01 p c ∈ S p N := by
  obtain ⟨k, hk, hkc⟩ := exists_lift p hpN c
  exact ⟨U01 k, U01_mem_Gamma hk, by rw [red_U01, hkc]⟩

theorem u10_mem {N : ℕ} (hpN : ¬ p ∣ N) (c : ZMod p) : u10 p c ∈ S p N := by
  obtain ⟨k, hk, hkc⟩ := exists_lift p hpN c
  exact ⟨U10 k, U10_mem_Gamma hk, by rw [red_U10, hkc]⟩

def Real' (N : ℕ) (A : Matrix (Fin 2) (Fin 2) (ZMod p)) : Prop := ∃ s ∈ S p N, ((s : SL(2, ZMod p)) : Matrix (Fin 2) (Fin 2) (ZMod p)) = A

theorem real_one (N : ℕ) : Real' p N 1 := ⟨1, Subgroup.one_mem _, rfl⟩

theorem real_mul {N : ℕ} {A B : Matrix (Fin 2) (Fin 2) (ZMod p)} (hA : Real' p N A) (hB : Real' p N B) :
    Real' p N (A * B) := by
  obtain ⟨s, hs, rfl⟩ := hA
  obtain ⟨t, ht, rfl⟩ := hB
  exact ⟨s * t, Subgroup.mul_mem _ hs ht, rfl⟩

theorem real_list_prod {N : ℕ} (L : List (Matrix (Fin 2) (Fin 2) (ZMod p))) (hL : ∀ A ∈ L, Real' p N A) :
    Real' p N L.prod := by
  induction L with
  | nil => exact real_one p N
  | cons A L ih =>
    rw [List.prod_cons]
    exact real_mul p (hL A (List.mem_cons_self ..)) (ih fun B hB => hL B (List.mem_cons_of_mem _ hB))

theorem real_transvection {N : ℕ} (hpN : ¬ p ∣ N) (t : Matrix.TransvectionStruct (Fin 2) (ZMod p)) :
    Real' p N t.toMatrix := by
  obtain ⟨i, j, hij, c⟩ := t
  fin_cases i <;> fin_cases j
  · exact absurd rfl hij
  · refine ⟨u01 p c, u01_mem p hpN c, ?_⟩
    ext a b; fin_cases a <;> fin_cases b <;>
      simp [u01, Matrix.TransvectionStruct.toMatrix, Matrix.transvection, Matrix.single]
  · refine ⟨u10 p c, u10_mem p hpN c, ?_⟩
    ext a b; fin_cases a <;> fin_cases b <;>
      simp [u10, Matrix.TransvectionStruct.toMatrix, Matrix.transvection, Matrix.single]
  · exact absurd rfl hij

theorem real_diag {N : ℕ} (hpN : ¬ p ∣ N) (a : ZMod p) (ha : a ≠ 0) :
    Real' p N (Matrix.diagonal ![a, a⁻¹]) := by
  have h : Matrix.diagonal ![a, a⁻¹] =
      ((u01 p a : SL(2, ZMod p)) : Matrix (Fin 2) (Fin 2) (ZMod p)) * (u10 p (-a⁻¹) : SL(2, ZMod p)) * (u01 p a : SL(2, ZMod p)) *
        ((u01 p (-1) : SL(2, ZMod p)) : Matrix (Fin 2) (Fin 2) (ZMod p)) * (u10 p 1 : SL(2, ZMod p)) * (u01 p (-1) : SL(2, ZMod p)) := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [u01, u10, Matrix.mul_apply, Fin.sum_univ_two, Matrix.diagonal] <;> field_simp <;> ring
  rw [h]
  refine real_mul p (real_mul p (real_mul p (real_mul p (real_mul p ?_ ?_) ?_) ?_) ?_) ?_
  · exact ⟨u01 p a, u01_mem p hpN a, rfl⟩
  · exact ⟨u10 p (-a⁻¹), u10_mem p hpN _, rfl⟩
  · exact ⟨u01 p a, u01_mem p hpN a, rfl⟩
  · exact ⟨u01 p (-1), u01_mem p hpN _, rfl⟩
  · exact ⟨u10 p 1, u10_mem p hpN _, rfl⟩
  · exact ⟨u01 p (-1), u01_mem p hpN _, rfl⟩

theorem S_eq_top {N : ℕ} (hpN : ¬ p ∣ N) : S p N = ⊤ := by
  rw [eq_top_iff]
  intro g _
  obtain ⟨L, L', D, hg⟩ := Matrix.Pivot.exists_list_transvec_mul_diagonal_mul_list_transvec
    ((g : SL(2, ZMod p)) : Matrix (Fin 2) (Fin 2) (ZMod p))

  have hdet : (Matrix.diagonal D).det = 1 := by
    have h := g.prop
    rw [hg, Matrix.det_mul, Matrix.det_mul, Matrix.TransvectionStruct.det_toMatrix_prod,
      Matrix.TransvectionStruct.det_toMatrix_prod, one_mul, mul_one] at h
    exact h
  rw [Matrix.det_diagonal, Fin.prod_univ_two] at hdet
  have ha : D 0 ≠ 0 := left_ne_zero_of_mul_eq_one hdet
  have hD : D = ![D 0, (D 0)⁻¹] := by
    funext i; fin_cases i
    · rfl
    · show D 1 = (D 0)⁻¹
      exact eq_inv_of_mul_eq_one_right hdet
  have hreal : Real' p N ((g : SL(2, ZMod p)) : Matrix (Fin 2) (Fin 2) (ZMod p)) := by
    rw [hg]
    refine real_mul p (real_mul p ?_ ?_) ?_
    · exact real_list_prod p _ fun A hA => by
        obtain ⟨t, _, rfl⟩ := List.mem_map.mp hA
        exact real_transvection p hpN t
    · rw [hD]; exact real_diag p hpN (D 0) ha
    · exact real_list_prod p _ fun A hA => by
        obtain ⟨t, _, rfl⟩ := List.mem_map.mp hA
        exact real_transvection p hpN t
  obtain ⟨s, hs, hsg⟩ := hreal
  have : s = g := Subtype.ext hsg
  rw [← this]; exact hs

end Ws50RED

theorem solution
    (N p : ℕ) [NeZero N] [Fact p.Prime] (hpN : ¬ p ∣ N) :
    (∀ g : SL(2, ZMod p), ∃ γ : SL(2, ℤ), γ ∈ CongruenceSubgroup.Gamma N ∧
        Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod p)) γ = g) ∧
    (∀ γ : SL(2, ℤ), Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod p)) γ = 1 ↔
        γ ∈ CongruenceSubgroup.Gamma p) ∧
    ((-1 : SL(2, ℤ)) ∈ CongruenceSubgroup.Gamma1 N ↔ N ≤ 2) := by
  refine ⟨fun g => ?_, fun γ => CongruenceSubgroup.Gamma_mem'.symm, ?_⟩
  · have h : g ∈ Ws50RED.S p N := by rw [Ws50RED.S_eq_top p hpN]; trivial
    obtain ⟨γ, hγ, hγg⟩ := h
    exact ⟨γ, hγ, hγg⟩
  · rw [CongruenceSubgroup.Gamma1_mem]
    have hN : (N : ℕ) ≠ 0 := NeZero.ne N
    constructor
    · rintro ⟨h, -, -⟩

      have h1 : ((-1 : ℤ) : ZMod N) = 1 := by simpa using h
      have h2 : ((2 : ℤ) : ZMod N) = 0 := by
        have : ((2 : ℤ) : ZMod N) = 1 - ((-1 : ℤ) : ZMod N) := by push_cast; ring
        rw [this, h1, sub_self]
      have h3 : (N : ℤ) ∣ 2 := (ZMod.intCast_zmod_eq_zero_iff_dvd 2 N).mp h2
      have h4 : N ∣ 2 := by exact_mod_cast h3
      exact Nat.le_of_dvd two_pos h4
    · intro hN2
      have hcases : N = 1 ∨ N = 2 := by have := Nat.pos_of_ne_zero hN; omega
      rcases hcases with rfl | rfl <;> simp <;> decide

end S_CongruenceSubgroup_exists_mem_Gamma_map_eq_of_not_dvd
end P2MW

-- merged from Theorems/Thm_CongruenceSubgroup_exists_mem_Gamma_map_eq_of_not_dvd.lean
section
set_option autoImplicit false

open scoped MatrixGroups

theorem CongruenceSubgroup.exists_mem_Gamma_map_eq_of_not_dvd
    (N p : ℕ) [NeZero N] [Fact p.Prime] (hpN : ¬ p ∣ N) :
    (∀ g : SL(2, ZMod p), ∃ γ : SL(2, ℤ), γ ∈ CongruenceSubgroup.Gamma N ∧
        Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod p)) γ = g) ∧
    (∀ γ : SL(2, ℤ), Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod p)) γ = 1 ↔
        γ ∈ CongruenceSubgroup.Gamma p) ∧
    ((-1 : SL(2, ℤ)) ∈ CongruenceSubgroup.Gamma1 N ↔ N ≤ 2) := by p2m_exact_reverting @_root_.P2MW.S_CongruenceSubgroup_exists_mem_Gamma_map_eq_of_not_dvd.solution

end
