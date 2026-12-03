import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.StructureGroupoid
import Mathlib.GroupTheory.Schreier
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.ModularForms.SlashActions
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.MoebiusAction
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Monoidal.Mon
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.GroupTheory.Transfer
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
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_CongruenceSubgroup_closure_T_U_neg_one_eq_Gamma0_three

set_option autoImplicit false
set_option linter.unusedVariables false

open Matrix CongruenceSubgroup Subgroup ModularForm UpperHalfPlane
open scoped MatrixGroups ModularForm Manifold Pointwise

namespace A2Gamma0Three

namespace Gamma0Three

scoped instance fact_prime_three_A2 : Fact (Nat.Prime 3) := ⟨by norm_num⟩

def repOfLabel : Option (ZMod 3) → SL(2, ℤ)
  | none => 1
  | some k => ⟨!![0, -1; 1, (k.val : ℤ)], by simp [Matrix.det_fin_two_of]⟩

@[scoped simp] lemma repOfLabel_none : repOfLabel none = 1 := rfl

@[scoped simp] lemma repOfLabel_some_one_zero (k : ZMod 3) : repOfLabel (some k) 1 0 = 1 := rfl

@[scoped simp] lemma repOfLabel_some_one_one (k : ZMod 3) :
    repOfLabel (some k) 1 1 = (k.val : ℤ) := rfl

@[scoped simp] lemma one_apply_one_zero : (1 : SL(2, ℤ)) 1 0 = 0 := rfl

@[scoped simp] lemma one_apply_one_one : (1 : SL(2, ℤ)) 1 1 = 1 := rfl

def transversal : Set SL(2, ℤ) := Set.range repOfLabel

lemma one_mem_transversal : (1 : SL(2, ℤ)) ∈ transversal := ⟨none, rfl⟩

def label (g : SL(2, ℤ)) : Option (ZMod 3) :=
  if (g 1 0 : ZMod 3) = 0 then none
  else some ((g 1 1 : ZMod 3) / (g 1 0 : ZMod 3))

private lemma intCast_val (k : ZMod 3) : (((k.val : ℕ) : ℤ) : ZMod 3) = k := by
  exact_mod_cast ZMod.natCast_rightInverse k

lemma apply_one_one_ne_zero (g : SL(2, ℤ)) (hc : (g 1 0 : ZMod 3) = 0) :
    (g 1 1 : ZMod 3) ≠ 0 := by
  intro hd
  have hdet : (g 0 0 : ℤ) * g 1 1 - g 0 1 * g 1 0 = 1 := by
    have h2 := g.2
    rw [Matrix.det_fin_two] at h2
    exact h2
  have hcast : (g 0 0 : ZMod 3) * (g 1 1 : ZMod 3)
      - (g 0 1 : ZMod 3) * (g 1 0 : ZMod 3) = 1 := by
    have h3 : (((g 0 0 : ℤ) * g 1 1 - g 0 1 * g 1 0 : ℤ) : ZMod 3) = ((1 : ℤ) : ZMod 3) := by
      rw [hdet]
    push_cast at h3
    exact h3
  rw [hc, hd, mul_zero, mul_zero, sub_zero] at hcast
  exact zero_ne_one hcast

private theorem mul_entry (A B : SL(2, ℤ)) (i j : Fin 2) :
    (A * B) i j = A i 0 * B 0 j + A i 1 * B 1 j := by
  show ((A * B : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) i j = _
  rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two]

private theorem inv_entries (A : SL(2, ℤ)) :
    A⁻¹ 0 0 = A 1 1 ∧ A⁻¹ 0 1 = -A 0 1 ∧ A⁻¹ 1 0 = -A 1 0 ∧ A⁻¹ 1 1 = A 0 0 := by
  have h : ((A⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
      !![A 1 1, -A 0 1; -A 1 0, A 0 0] := by
    rw [Matrix.SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [h]

lemma mul_inv_apply_one_zero (g h : SL(2, ℤ)) :
    (g * h⁻¹) 1 0 = g 1 0 * h 1 1 - g 1 1 * h 1 0 := by
  rw [mul_entry, (inv_entries h).1, (inv_entries h).2.2.1]
  ring

theorem mul_inv_mem_iff (g h : SL(2, ℤ)) :
    g * h⁻¹ ∈ Gamma0 3 ↔
      (g 1 0 : ZMod 3) * (h 1 1 : ZMod 3) = (g 1 1 : ZMod 3) * (h 1 0 : ZMod 3) := by
  rw [Gamma0_mem, mul_inv_apply_one_zero]
  push_cast
  exact sub_eq_zero

theorem mul_inv_repOfLabel_mem_iff (g : SL(2, ℤ)) (l : Option (ZMod 3)) :
    g * (repOfLabel l)⁻¹ ∈ Gamma0 3 ↔ l = label g := by
  rw [mul_inv_mem_iff]
  unfold label
  cases l with
  | none =>
    rw [repOfLabel_none, one_apply_one_one, one_apply_one_zero, Int.cast_one, mul_one,
      Int.cast_zero, mul_zero]
    by_cases hc : (g 1 0 : ZMod 3) = 0
    · rw [if_pos hc]
      exact iff_of_true hc rfl
    · rw [if_neg hc]
      exact iff_of_false hc (by simp)
  | some k =>
    rw [repOfLabel_some_one_one, repOfLabel_some_one_zero, Int.cast_one, mul_one,
      intCast_val]
    by_cases hc : (g 1 0 : ZMod 3) = 0
    · rw [if_pos hc]
      refine iff_of_false (fun hcontra => ?_) (by simp)
      rw [hc, zero_mul] at hcontra
      exact apply_one_one_ne_zero g hc hcontra.symm
    · rw [if_neg hc, Option.some_inj, eq_div_iff hc]
      constructor <;> intro h <;> linear_combination h

theorem isComplement_transversal :
    IsComplement (Gamma0 3 : Set SL(2, ℤ)) transversal := by
  rw [isComplement_iff_existsUnique_mul_inv_mem]
  intro g
  refine ⟨⟨repOfLabel (label g), ⟨label g, rfl⟩⟩, ?_, ?_⟩
  · exact (mul_inv_repOfLabel_mem_iff g (label g)).mpr rfl
  · rintro ⟨x, l, rfl⟩ ht
    exact Subtype.ext (congrArg repOfLabel ((mul_inv_repOfLabel_mem_iff g l).mp ht))

lemma coe_toRightFun (g : SL(2, ℤ)) :
    (isComplement_transversal.toRightFun g : SL(2, ℤ)) = repOfLabel (label g) := by
  have huniq := isComplement_iff_existsUnique_mul_inv_mem.mp isComplement_transversal g
  have h1 : g * ((isComplement_transversal.toRightFun g : SL(2, ℤ)))⁻¹
      ∈ (Gamma0 3 : Set SL(2, ℤ)) :=
    isComplement_transversal.mul_inv_toRightFun_mem g
  have h2 : g * (((⟨repOfLabel (label g), ⟨label g, rfl⟩⟩ : transversal) : SL(2, ℤ)))⁻¹
      ∈ (Gamma0 3 : Set SL(2, ℤ)) :=
    (mul_inv_repOfLabel_mem_iff g (label g)).mpr rfl
  exact congrArg Subtype.val (huniq.unique h1 h2)

def schreierGen (l : Option (ZMod 3)) (s : SL(2, ℤ)) : SL(2, ℤ) :=
  repOfLabel l * s * (repOfLabel (label (repOfLabel l * s)))⁻¹

theorem schreierGen_mem (l : Option (ZMod 3)) (s : SL(2, ℤ)) :
    schreierGen l s ∈ Gamma0 3 :=
  (mul_inv_repOfLabel_mem_iff (repOfLabel l * s) (label (repOfLabel l * s))).mpr rfl

def schreierGens : Set SL(2, ℤ) :=
  {x | ∃ l : Option (ZMod 3),
    x = schreierGen l ModularGroup.S ∨ x = schreierGen l ModularGroup.T}

theorem closure_schreierGens : Subgroup.closure schreierGens = Gamma0 3 := by
  refine le_antisymm ((Subgroup.closure_le _).mpr ?_) ?_
  · rintro x ⟨l, rfl | rfl⟩ <;> exact schreierGen_mem _ _
  · rw [← Subgroup.closure_mul_image_eq isComplement_transversal one_mem_transversal
      SpecialLinearGroup.SL2Z_generators]
    refine Subgroup.closure_mono ?_
    rintro x ⟨g, hg, rfl⟩
    rw [Set.mem_mul] at hg
    obtain ⟨r, hr, s, hs, rfl⟩ := hg
    obtain ⟨l, rfl⟩ := hr
    simp only [coe_toRightFun]
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hs
    rcases hs with rfl | rfl
    · exact ⟨l, Or.inl rfl⟩
    · exact ⟨l, Or.inr rfl⟩

end Gamma0Three
p2m_reactivate "P2MW.S_CongruenceSubgroup_closure_T_U_neg_one_eq_Gamma0_three.A2Gamma0Three.Gamma0Three"

def U₃ : SL(2, ℤ) := ⟨!![1, 0; -3, 1], by simp [Matrix.det_fin_two_of]⟩

@[scoped simp] lemma U₃_one_zero : U₃ 1 0 = -3 := rfl
@[scoped simp] lemma U₃_one_one : U₃ 1 1 = 1 := rfl

lemma T_mem_gamma0_three : ModularGroup.T ∈ Gamma0 3 := by
  rw [Gamma0_mem]; decide

lemma U₃_mem_gamma0_three : U₃ ∈ Gamma0 3 := by
  rw [Gamma0_mem]; decide

lemma neg_one_mem_gamma0_three : (-1 : SL(2, ℤ)) ∈ Gamma0 3 := by
  rw [Gamma0_mem]; decide

def gens : Set SL(2, ℤ) := {ModularGroup.T, U₃, -1}

lemma gens_subset_gamma0_three : gens ⊆ (Gamma0 3 : Subgroup SL(2, ℤ)) := by
  rintro x (rfl | rfl | rfl)
  · exact T_mem_gamma0_three
  · exact U₃_mem_gamma0_three
  · exact neg_one_mem_gamma0_three

namespace Gamma0Three

private lemma schreierGen_eq_one :
    schreierGen (some 0) ModularGroup.T = 1 ∧ schreierGen (some 1) ModularGroup.T = 1 ∧
    schreierGen none ModularGroup.S = 1 := by decide +kernel

private lemma schreierGen_none_T : schreierGen none ModularGroup.T = ModularGroup.T := by
  decide

private lemma schreierGen_two_T : schreierGen (some 2) ModularGroup.T = U₃ := by decide +kernel

private lemma schreierGen_zero_S : schreierGen (some 0) ModularGroup.S = -1 := by decide

private lemma schreierGen_one_S :
    schreierGen (some 1) ModularGroup.S = ModularGroup.T⁻¹ * U₃⁻¹ := by decide +kernel

private lemma schreierGen_two_S :
    schreierGen (some 2) ModularGroup.S = -1 * (U₃ * ModularGroup.T) := by decide +kernel

lemma schreierGens_subset_closure_gens :
    schreierGens ⊆ (Subgroup.closure gens : Set SL(2, ℤ)) := by
  have hT : ModularGroup.T ∈ Subgroup.closure gens :=
    Subgroup.subset_closure (Or.inl rfl)
  have hU : U₃ ∈ Subgroup.closure gens :=
    Subgroup.subset_closure (Or.inr (Or.inl rfl))
  have hneg : (-1 : SL(2, ℤ)) ∈ Subgroup.closure gens :=
    Subgroup.subset_closure (Or.inr (Or.inr rfl))
  have hcases : ∀ j : ZMod 3, j = 0 ∨ j = 1 ∨ j = 2 := by decide
  rintro x ⟨l, rfl | rfl⟩
  ·
    rcases l with _ | k
    · rw [schreierGen_eq_one.2.2]; exact one_mem _
    · rcases hcases k with rfl | rfl | rfl
      · rw [schreierGen_zero_S]; exact hneg
      · rw [schreierGen_one_S]; exact mul_mem (inv_mem hT) (inv_mem hU)
      · rw [schreierGen_two_S]; exact mul_mem hneg (mul_mem hU hT)
  ·
    rcases l with _ | k
    · rw [schreierGen_none_T]; exact hT
    · rcases hcases k with rfl | rfl | rfl
      · rw [schreierGen_eq_one.1]; exact one_mem _
      · rw [schreierGen_eq_one.2.1]; exact one_mem _
      · rw [schreierGen_two_T]; exact hU

end Gamma0Three
p2m_reactivate "P2MW.S_CongruenceSubgroup_closure_T_U_neg_one_eq_Gamma0_three.A2Gamma0Three.Gamma0Three"

theorem closure_T_U_neg_one_eq : Subgroup.closure gens = Gamma0 3 := by
  refine le_antisymm ((Subgroup.closure_le _).mpr gens_subset_gamma0_three) ?_
  rw [← Gamma0Three.closure_schreierGens]
  exact (Subgroup.closure_le _).mpr Gamma0Three.schreierGens_subset_closure_gens

end A2Gamma0Three
p2m_reactivate "P2MW.S_CongruenceSubgroup_closure_T_U_neg_one_eq_Gamma0_three.A2Gamma0Three.Gamma0Three P2MW.S_CongruenceSubgroup_closure_T_U_neg_one_eq_Gamma0_three.A2Gamma0Three"

open scoped MatrixGroups in
theorem solution (U : SL(2, ℤ)) (hU : (U : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; -3, 1]) :
    Subgroup.closure ({ModularGroup.T, U, -1} : Set SL(2, ℤ)) = CongruenceSubgroup.Gamma0 3 := by
  have hU' : U = A2Gamma0Three.U₃ := Subtype.ext hU
  subst hU'
  exact A2Gamma0Three.closure_T_U_neg_one_eq

end S_CongruenceSubgroup_closure_T_U_neg_one_eq_Gamma0_three
end P2MW

-- merged from Theorems/Thm_CongruenceSubgroup_closure_T_U_neg_one_eq_Gamma0_three.lean
section
open scoped MatrixGroups in

theorem CongruenceSubgroup.closure_T_U_neg_one_eq_Gamma0_three (U : SL(2, ℤ))
    (hU : (U : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; -3, 1]) :
    Subgroup.closure ({ModularGroup.T, U, -1} : Set SL(2, ℤ)) = CongruenceSubgroup.Gamma0 3 := by p2m_exact_reverting @_root_.P2MW.S_CongruenceSubgroup_closure_T_U_neg_one_eq_Gamma0_three.solution

end
