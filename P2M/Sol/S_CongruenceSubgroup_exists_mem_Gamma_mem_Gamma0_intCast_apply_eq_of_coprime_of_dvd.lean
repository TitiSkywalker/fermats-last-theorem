import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.CharP.Pi
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Seq.Defs
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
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
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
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
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Sol.S_ModularCurve_surjective_specialLinearGroup_map_zmod

namespace P2MW.S_CongruenceSubgroup_exists_mem_Gamma_mem_Gamma0_intCast_apply_eq_of_coprime_of_dvd

set_option autoImplicit false

open scoped MatrixGroups

namespace P2MtkDiamondLift

theorem crt_fst {m n : ℕ} (h : m.Coprime n) (x : ZMod (m * n)) :
    (ZMod.chineseRemainder h x).1 = ZMod.castHom (dvd_mul_right m n) (ZMod m) x := by
  show (ZMod.castHom (show m.lcm n ∣ m * n by simp [Nat.lcm_dvd_iff]) (ZMod m × ZMod n) x).1 = _
  rw [ZMod.castHom_apply, ZMod.castHom_apply, Prod.fst_zmod_cast]

theorem crt_snd {m n : ℕ} (h : m.Coprime n) (x : ZMod (m * n)) :
    (ZMod.chineseRemainder h x).2 = ZMod.castHom (dvd_mul_left n m) (ZMod n) x := by
  show (ZMod.castHom (show m.lcm n ∣ m * n by simp [Nat.lcm_dvd_iff]) (ZMod m × ZMod n) x).2 = _
  rw [ZMod.castHom_apply, ZMod.castHom_apply, Prod.snd_zmod_cast]

end P2MtkDiamondLift

theorem solution
    (q M' : ℕ) [NeZero q] [NeZero M'] (hqM' : Nat.Coprime q M') (ℓ : ℕ) (hℓ : ℓ ∣ M') (d : (ZMod ℓ)ˣ) :
    ∃ γ : SL(2, ℤ), γ ∈ CongruenceSubgroup.Gamma q ∧ γ ∈ CongruenceSubgroup.Gamma0 M' ∧
      ((γ 1 1 : ℤ) : ZMod ℓ) = (d : ZMod ℓ) := by
  classical
  haveI : NeZero (q * M') := ⟨mul_ne_zero (NeZero.ne q) (NeZero.ne M')⟩

  obtain ⟨u, hu⟩ := ZMod.unitsMap_surjective (n := ℓ) hℓ d

  set e := ZMod.chineseRemainder hqM' with he
  set w : ZMod (q * M') := e.symm (1, (u : ZMod M')) with hw
  set w' : ZMod (q * M') := e.symm (1, ((u⁻¹ : (ZMod M')ˣ) : ZMod M')) with hw'
  have hww' : w' * w = 1 := by
    apply e.injective
    rw [map_mul, hw, hw', e.apply_symm_apply, e.apply_symm_apply, map_one, Prod.mk_mul_mk, one_mul,
      Units.inv_mul, Prod.mk_one_one]

  let X : SL(2, ZMod (q * M')) := ⟨!![w', 0; 0, w], by rw [Matrix.det_fin_two_of]; simp [hww']⟩
  obtain ⟨γ, hγ⟩ := ModularCurve.surjective_specialLinearGroup_map_zmod (q * M') X
  have hent : ∀ i j : Fin 2, ((γ i j : ℤ) : ZMod (q * M')) = X i j := by
    intro i j
    have := congrArg (fun Y : SL(2, ZMod (q * M')) => Y i j) hγ
    simpa using this
  have e00 : ((γ 0 0 : ℤ) : ZMod (q * M')) = w' := hent 0 0
  have e01 : ((γ 0 1 : ℤ) : ZMod (q * M')) = 0 := hent 0 1
  have e10 : ((γ 1 0 : ℤ) : ZMod (q * M')) = 0 := hent 1 0
  have e11 : ((γ 1 1 : ℤ) : ZMod (q * M')) = w := hent 1 1

  have castq : ∀ (x : ℤ) (y : ZMod (q * M')), ((x : ℤ) : ZMod (q * M')) = y →
      ((x : ℤ) : ZMod q) = (e y).1 := by
    intro x y hxy
    rw [P2MtkDiamondLift.crt_fst, ← hxy, map_intCast]
  have castM : ∀ (x : ℤ) (y : ZMod (q * M')), ((x : ℤ) : ZMod (q * M')) = y →
      ((x : ℤ) : ZMod M') = (e y).2 := by
    intro x y hxy
    rw [P2MtkDiamondLift.crt_snd, ← hxy, map_intCast]
  have hw1 : (e w).1 = 1 := by rw [hw, e.apply_symm_apply]
  have hw'1 : (e w').1 = 1 := by rw [hw', e.apply_symm_apply]
  have hw2 : (e w).2 = (u : ZMod M') := by rw [hw, e.apply_symm_apply]
  refine ⟨γ, ?_, ?_, ?_⟩
  · rw [CongruenceSubgroup.Gamma_mem]
    refine ⟨?_, ?_, ?_, ?_⟩
    · have := castq _ _ e00; rw [hw'1] at this; exact_mod_cast this
    · have := castq _ _ e01; rw [map_zero, Prod.fst_zero] at this; exact_mod_cast this
    · have := castq _ _ e10; rw [map_zero, Prod.fst_zero] at this; exact_mod_cast this
    · have := castq _ _ e11; rw [hw1] at this; exact_mod_cast this
  · rw [CongruenceSubgroup.Gamma0_mem]
    have := castM _ _ e10; rw [map_zero, Prod.snd_zero] at this; exact_mod_cast this
  · have hM : ((γ 1 1 : ℤ) : ZMod M') = (u : ZMod M') := by rw [castM _ _ e11, hw2]
    have := congrArg (ZMod.castHom hℓ (ZMod ℓ)) hM
    rw [map_intCast] at this
    rw [this, ← hu, ZMod.unitsMap_def]
    simp

end S_CongruenceSubgroup_exists_mem_Gamma_mem_Gamma0_intCast_apply_eq_of_coprime_of_dvd
end P2MW

-- merged from Theorems/Thm_CongruenceSubgroup_exists_mem_Gamma_mem_Gamma0_intCast_apply_eq_of_coprime_of_dvd.lean
section
set_option autoImplicit false

open scoped MatrixGroups

theorem CongruenceSubgroup.exists_mem_Gamma_mem_Gamma0_intCast_apply_eq_of_coprime_of_dvd
    (q M' : ℕ) [NeZero q] [NeZero M'] (hqM' : Nat.Coprime q M') (ℓ : ℕ) (hℓ : ℓ ∣ M') (d : (ZMod ℓ)ˣ) :
    ∃ γ : SL(2, ℤ), γ ∈ CongruenceSubgroup.Gamma q ∧ γ ∈ CongruenceSubgroup.Gamma0 M' ∧
      ((γ 1 1 : ℤ) : ZMod ℓ) = (d : ZMod ℓ) := by p2m_exact_reverting @_root_.P2MW.S_CongruenceSubgroup_exists_mem_Gamma_mem_Gamma0_intCast_apply_eq_of_coprime_of_dvd.solution

end
