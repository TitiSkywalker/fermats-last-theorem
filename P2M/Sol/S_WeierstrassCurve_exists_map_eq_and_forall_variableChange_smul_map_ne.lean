import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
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

namespace P2MW.S_WeierstrassCurve_exists_map_eq_and_forall_variableChange_smul_map_ne

set_option autoImplicit false

theorem solution
    (k : Type*) [Field k] (E₀ : WeierstrassCurve k) :
    ∃ E₁ : WeierstrassCurve (DualNumber k), E₁.map (TrivSqZeroExt.fstHom k k k).toRingHom = E₀ ∧
      ∀ C : WeierstrassCurve.VariableChange (DualNumber k),
        C.map (TrivSqZeroExt.fstHom k k k).toRingHom = 1 →
          C • (E₀.map (algebraMap k (DualNumber k))) ≠ E₁ := by
  classical

  let L : (Fin 4 → k) →ₗ[k] (Fin 5 → k) :=
    { toFun := fun p => ![2 * p 2 - p 0 * E₀.a₁,
        -(p 2 * E₀.a₁) + 3 * p 1 - 2 * p 0 * E₀.a₂,
        p 1 * E₀.a₁ + 2 * p 3 - 3 * p 0 * E₀.a₃,
        -(p 2 * E₀.a₃) + 2 * p 1 * E₀.a₂ - p 3 * E₀.a₁ - 4 * p 0 * E₀.a₄,
        p 1 * E₀.a₄ - p 3 * E₀.a₃ - 6 * p 0 * E₀.a₆]
      map_add' := by
        intro p p'
        ext i
        fin_cases i <;> simp <;> ring
      map_smul' := by
        intro c p
        ext i
        fin_cases i <;> simp <;> ring }
  have hlt : LinearMap.range L ≠ ⊤ := by
    intro htop
    have h1 : Module.finrank k (LinearMap.range L) ≤ Module.finrank k (Fin 4 → k) := LinearMap.finrank_range_le L
    rw [htop, finrank_top, Module.finrank_fin_fun, Module.finrank_fin_fun] at h1
    omega
  obtain ⟨v, -, hv⟩ := SetLike.exists_of_lt (lt_top_iff_ne_top.mpr hlt)
  have hv' : ∀ p : Fin 4 → k, (![2 * p 2 - p 0 * E₀.a₁,
        -(p 2 * E₀.a₁) + 3 * p 1 - 2 * p 0 * E₀.a₂,
        p 1 * E₀.a₁ + 2 * p 3 - 3 * p 0 * E₀.a₃,
        -(p 2 * E₀.a₃) + 2 * p 1 * E₀.a₂ - p 3 * E₀.a₁ - 4 * p 0 * E₀.a₄,
        p 1 * E₀.a₄ - p 3 * E₀.a₃ - 6 * p 0 * E₀.a₆] : Fin 5 → k) ≠ v := fun p h => hv ⟨p, h⟩
  refine ⟨⟨TrivSqZeroExt.inl E₀.a₁ + TrivSqZeroExt.inr (v 0), TrivSqZeroExt.inl E₀.a₂ + TrivSqZeroExt.inr (v 1),
    TrivSqZeroExt.inl E₀.a₃ + TrivSqZeroExt.inr (v 2), TrivSqZeroExt.inl E₀.a₄ + TrivSqZeroExt.inr (v 3),
    TrivSqZeroExt.inl E₀.a₆ + TrivSqZeroExt.inr (v 4)⟩, ?_, ?_⟩
  · ext <;> simp [WeierstrassCurve.map]
  · intro C hC hCE

    have hu0 : TrivSqZeroExt.fst (C.u : DualNumber k) = 1 := by
      have := congrArg (fun D : WeierstrassCurve.VariableChange k => (D.u : k)) hC
      simp [WeierstrassCurve.VariableChange.map] at this
      exact this
    have hr0 : TrivSqZeroExt.fst C.r = 0 := by
      have := congrArg WeierstrassCurve.VariableChange.r hC
      simp [WeierstrassCurve.VariableChange.map] at this
      exact this
    have hs0 : TrivSqZeroExt.fst C.s = 0 := by
      have := congrArg WeierstrassCurve.VariableChange.s hC
      simp [WeierstrassCurve.VariableChange.map] at this
      exact this
    have ht0 : TrivSqZeroExt.fst C.t = 0 := by
      have := congrArg WeierstrassCurve.VariableChange.t hC
      simp [WeierstrassCurve.VariableChange.map] at this
      exact this

    have hui0 : TrivSqZeroExt.fst (↑C.u⁻¹ : DualNumber k) = 1 := by
      have := congrArg TrivSqZeroExt.fst C.u.mul_inv
      rw [TrivSqZeroExt.fst_mul, hu0, one_mul, TrivSqZeroExt.fst_one] at this
      exact this
    have hui1 : TrivSqZeroExt.snd (↑C.u⁻¹ : DualNumber k) = -TrivSqZeroExt.snd (C.u : DualNumber k) := by
      have := congrArg TrivSqZeroExt.snd C.u.mul_inv
      rw [DualNumber.snd_mul, hu0, hui0, one_mul, mul_one, TrivSqZeroExt.snd_one] at this
      linear_combination this

    have hpow : ∀ n : ℕ, TrivSqZeroExt.fst ((↑C.u⁻¹ : DualNumber k) ^ n) = 1 ∧
        TrivSqZeroExt.snd ((↑C.u⁻¹ : DualNumber k) ^ n) = -(n : k) * TrivSqZeroExt.snd (C.u : DualNumber k) := by
      intro n
      induction n with
      | zero => simp
      | succ n ih =>
        refine ⟨?_, ?_⟩
        · rw [pow_succ, TrivSqZeroExt.fst_mul, ih.1, hui0, one_mul]
        · rw [pow_succ, DualNumber.snd_mul, ih.1, ih.2, hui0, hui1]
          push_cast
          ring

    have hsq : ∀ x : DualNumber k, TrivSqZeroExt.fst x = 0 → x ^ 2 = 0 := by
      intro x hx
      refine TrivSqZeroExt.ext ?_ ?_
      · rw [pow_two, TrivSqZeroExt.fst_mul, hx, mul_zero, TrivSqZeroExt.fst_zero]
      · rw [pow_two, DualNumber.snd_mul, hx, zero_mul, mul_zero, add_zero, TrivSqZeroExt.snd_zero]
    have hr2 : C.r ^ 2 = 0 := hsq _ hr0
    have hs2 : C.s ^ 2 = 0 := hsq _ hs0
    have ht2 : C.t ^ 2 = 0 := hsq _ ht0
    have hr3 : C.r ^ 3 = 0 := by rw [pow_succ, hr2, zero_mul]

    have hf2 : TrivSqZeroExt.fst (2 : DualNumber k) = 2 := TrivSqZeroExt.fst_natCast 2
    have hn2 : TrivSqZeroExt.snd (2 : DualNumber k) = 0 := TrivSqZeroExt.snd_natCast 2
    have hf3 : TrivSqZeroExt.fst (3 : DualNumber k) = 3 := TrivSqZeroExt.fst_natCast 3
    have hn3 : TrivSqZeroExt.snd (3 : DualNumber k) = 0 := TrivSqZeroExt.snd_natCast 3
    have e1 := congrArg (fun W : WeierstrassCurve (DualNumber k) => TrivSqZeroExt.snd W.a₁) hCE
    have e2 := congrArg (fun W : WeierstrassCurve (DualNumber k) => TrivSqZeroExt.snd W.a₂) hCE
    have e3 := congrArg (fun W : WeierstrassCurve (DualNumber k) => TrivSqZeroExt.snd W.a₃) hCE
    have e4 := congrArg (fun W : WeierstrassCurve (DualNumber k) => TrivSqZeroExt.snd W.a₄) hCE
    have e6 := congrArg (fun W : WeierstrassCurve (DualNumber k) => TrivSqZeroExt.snd W.a₆) hCE
    simp only [WeierstrassCurve.variableChange_a₁, WeierstrassCurve.variableChange_a₂,
      WeierstrassCurve.variableChange_a₃, WeierstrassCurve.variableChange_a₄, WeierstrassCurve.variableChange_a₆,
      WeierstrassCurve.map, hr2, hs2, ht2, hr3, DualNumber.snd_mul, TrivSqZeroExt.fst_mul, TrivSqZeroExt.snd_add,
      TrivSqZeroExt.fst_add, TrivSqZeroExt.snd_sub, TrivSqZeroExt.fst_sub, TrivSqZeroExt.snd_inl, TrivSqZeroExt.fst_inl,
      TrivSqZeroExt.snd_inr, TrivSqZeroExt.fst_inr, TrivSqZeroExt.snd_zero, TrivSqZeroExt.fst_zero,
      hu0, hr0, hs0, ht0, hui0, hui1, (hpow 2).1, (hpow 2).2,
      (hpow 3).1, (hpow 3).2, (hpow 4).1, (hpow 4).2, (hpow 6).1, (hpow 6).2, pow_one, hf2, hn2, hf3, hn3,
      TrivSqZeroExt.algebraMap_eq_inl] at e1 e2 e3 e4 e6
    refine hv' ![TrivSqZeroExt.snd (C.u : DualNumber k), TrivSqZeroExt.snd C.r, TrivSqZeroExt.snd C.s,
      TrivSqZeroExt.snd C.t] ?_
    ext i
    fin_cases i
    · simp; linear_combination e1
    · simp; linear_combination e2
    · simp; linear_combination e3
    · simp; linear_combination e4
    · simp; linear_combination e6

end S_WeierstrassCurve_exists_map_eq_and_forall_variableChange_smul_map_ne
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_exists_map_eq_and_forall_variableChange_smul_map_ne.lean
section
set_option autoImplicit false

theorem WeierstrassCurve.exists_map_eq_and_forall_variableChange_smul_map_ne
    (k : Type*) [Field k] (E₀ : WeierstrassCurve k) :
    ∃ E₁ : WeierstrassCurve (DualNumber k), E₁.map (TrivSqZeroExt.fstHom k k k).toRingHom = E₀ ∧
      ∀ C : WeierstrassCurve.VariableChange (DualNumber k),
        C.map (TrivSqZeroExt.fstHom k k k).toRingHom = 1 →
          C • (E₀.map (algebraMap k (DualNumber k))) ≠ E₁ := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_exists_map_eq_and_forall_variableChange_smul_map_ne.solution

end
