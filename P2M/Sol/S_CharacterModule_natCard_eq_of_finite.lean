import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.Instances
import Mathlib.Analysis.Normed.Unbundled.SpectralNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Rat.Star
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.FiniteAbelian.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.PID
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Unbundled.InvariantExtension
import Mathlib.Analysis.Normed.Unbundled.IsPowMulFaithful
import Mathlib.Analysis.Normed.Unbundled.SeminormFromConst
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_CharacterModule_natCard_eq_of_finite

set_option autoImplicit false

namespace P2MPontryagin

open DirectSum

theorem setOf_nsmul_eq_zero_addCircle (n : ℕ) (hn : n ≠ 0) :
    {a : AddCircle (1 : ℚ) | n • a = 0}
      = (AddSubgroup.zmultiples (((1 : ℚ) / n : ℚ) : AddCircle (1 : ℚ)) : Set (AddCircle (1 : ℚ))) := by
  ext a
  simp only [Set.mem_setOf_eq, SetLike.mem_coe, AddSubgroup.mem_zmultiples_iff]
  constructor
  · intro ha
    induction a using QuotientAddGroup.induction_on with
    | H x =>
      have h1 : ((n • x : ℚ) : AddCircle (1 : ℚ)) = 0 := by rw [AddCircle.coe_nsmul]; exact ha
      obtain ⟨k, hk⟩ := (AddCircle.coe_eq_zero_iff (p := (1 : ℚ)) (x := n • x)).1 h1
      refine ⟨k, ?_⟩
      rw [← AddCircle.coe_zsmul]
      congr 1
      rw [zsmul_eq_mul] at hk ⊢
      rw [nsmul_eq_mul, mul_one] at hk
      have hn' : (n : ℚ) ≠ 0 := by exact_mod_cast hn
      field_simp
      linarith
  · rintro ⟨k, rfl⟩
    rw [← natCast_zsmul, smul_smul, mul_comm, ← smul_smul, natCast_zsmul, ← AddCircle.coe_nsmul,
      nsmul_eq_mul]
    have hn' : (n : ℚ) ≠ 0 := by exact_mod_cast hn
    rw [mul_one_div_cancel hn', AddCircle.coe_period, smul_zero]

theorem natCard_nsmul_eq_zero_addCircle (n : ℕ) (hn : n ≠ 0) :
    Nat.card {a : AddCircle (1 : ℚ) // n • a = 0} = n := by
  have h := setOf_nsmul_eq_zero_addCircle n hn
  have : Nat.card {a : AddCircle (1 : ℚ) // n • a = 0}
      = Nat.card (AddSubgroup.zmultiples (((1 : ℚ) / n : ℚ) : AddCircle (1 : ℚ))) := by
    show Nat.card ↥({a : AddCircle (1 : ℚ) | n • a = 0}) = _
    rw [h]; rfl
  rw [this, Nat.card_zmultiples, AddCircle.addOrderOf_period_div (Nat.pos_of_ne_zero hn)]

theorem natCard_zmod_addMonoidHom_addCircle (n : ℕ) (hn : n ≠ 0) :
    Nat.card (ZMod n →+ AddCircle (1 : ℚ)) = n := by
  have e1 : (ZMod n →+ AddCircle (1 : ℚ)) ≃ {f : ℤ →+ AddCircle (1 : ℚ) // f n = 0} := (ZMod.lift n).symm
  have e2 : {f : ℤ →+ AddCircle (1 : ℚ) // f n = 0} ≃ {a : AddCircle (1 : ℚ) // n • a = 0} :=
    Equiv.subtypeEquiv (zmultiplesHom (AddCircle (1 : ℚ))).symm (fun f => by
      have hf : f (n : ℤ) = n • f 1 := by
        rw [show ((n : ℕ) : ℤ) = (n : ℤ) • (1 : ℤ) by simp, map_zsmul, natCast_zsmul]
      simp only [zmultiplesHom_symm_apply, hf])
  rw [Nat.card_congr (e1.trans e2), natCard_nsmul_eq_zero_addCircle n hn]

theorem natCard_characterModule (M : Type*) [AddCommGroup M] [Finite M] :
    Nat.card (CharacterModule M) = Nat.card M := by
  classical
  obtain ⟨ι, hι, n, hn, ⟨e⟩⟩ := AddCommGroup.equiv_directSum_zmod_of_finite' M
  have eC1 : CharacterModule M ≃ CharacterModule (⨁ i, ZMod (n i)) :=
    { toFun := fun φ => φ.comp e.symm.toAddMonoidHom
      invFun := fun ψ => ψ.comp e.toAddMonoidHom
      left_inv := fun φ => by ext x; show φ (e.symm (e x)) = φ x; rw [e.symm_apply_apply]
      right_inv := fun ψ => by ext x; show ψ (e (e.symm x)) = ψ x; rw [e.apply_symm_apply] }
  have eC2 : CharacterModule (⨁ i, ZMod (n i)) ≃ (Π i, ZMod (n i) →+ AddCircle (1 : ℚ)) :=
    (DFinsupp.liftAddHom (β := fun i => ZMod (n i)) (γ := AddCircle (1 : ℚ))).symm.toEquiv
  have eM : M ≃ (Π i, ZMod (n i)) := e.toEquiv.trans (DFinsupp.equivFunOnFintype (β := fun i => ZMod (n i)))
  rw [Nat.card_congr (eC1.trans eC2), Nat.card_congr eM, Nat.card_pi, Nat.card_pi]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [natCard_zmod_addMonoidHom_addCircle (n i) (by have := hn i; omega), Nat.card_zmod]

end P2MPontryagin

theorem solution (M : Type*) [AddCommGroup M] [Finite M] :
    Nat.card (CharacterModule M) = Nat.card M :=
  P2MPontryagin.natCard_characterModule M

end S_CharacterModule_natCard_eq_of_finite
end P2MW

-- merged from Theorems/Thm_CharacterModule_natCard_eq_of_finite.lean
section
theorem CharacterModule.natCard_eq_of_finite (M : Type*) [AddCommGroup M] [Finite M] :
    Nat.card (CharacterModule M) = Nat.card M := by p2m_exact_reverting @_root_.P2MW.S_CharacterModule_natCard_eq_of_finite.solution

end
