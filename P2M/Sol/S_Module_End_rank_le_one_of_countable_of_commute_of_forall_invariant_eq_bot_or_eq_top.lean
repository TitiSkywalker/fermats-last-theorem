import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basis
import Mathlib.LinearAlgebra.TensorAlgebra.Basis
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.FreeAlgebra
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_End_rank_le_one_of_countable_of_commute_of_forall_invariant_eq_bot_or_eq_top

set_option autoImplicit false

open Polynomial

namespace CountableSchurAux

variable {V : Type*} [AddCommGroup V] [Module ℂ V]

private noncomputable abbrev resolventShift (A : Module.End ℂ V) (μ : ℂ) : Module.End ℂ V :=
  A - algebraMap ℂ (Module.End ℂ V) μ

private theorem resolventShift_comm {A B : Module.End ℂ V} (h : A * B = B * A) (μ : ℂ) :
    resolventShift A μ * B = B * resolventShift A μ := by
  simp only [resolventShift, sub_mul, mul_sub, h, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul,
    mul_smul_comm, mul_one]

private theorem aeval_shift_eq (A : Module.End ℂ V) (μ : ℂ) : aeval A (X - C μ) = resolventShift A μ := by
  simp [resolventShift]

private theorem aeval_prod_injective (A : Module.End ℂ V) (hA : ∀ μ : ℂ, Function.Injective (resolventShift A μ))
    (m : Multiset ℂ) : Function.Injective (aeval A (m.map fun a => X - C a).prod) := by
  induction m using Multiset.induction_on with
  | empty =>
    intro x y hxy
    simpa using hxy
  | cons a m ih =>
    rw [Multiset.map_cons, Multiset.prod_cons, map_mul]
    intro x y hxy
    simp only [Module.End.mul_apply, aeval_shift_eq] at hxy
    exact ih (hA a hxy)

private theorem aeval_injective_of_shifts_injective (A : Module.End ℂ V)
    (hA : ∀ μ : ℂ, Function.Injective (resolventShift A μ)) {q : ℂ[X]} (hq : q ≠ 0) :
    Function.Injective (aeval A q) := by
  have hsplit := C_leadingCoeff_mul_prod_multiset_X_sub_C (IsAlgClosed.card_roots_eq_natDegree (p := q))
  have hl : q.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr hq
  intro x y hxy
  rw [← hsplit, map_mul, aeval_C, Module.End.mul_apply, Module.End.mul_apply] at hxy
  have h1 := smul_right_injective V hl (by simpa only [Module.algebraMap_end_apply] using hxy)
  exact aeval_prod_injective A hA q.roots h1

private theorem linearIndependent_of_shifts_bijective (A : Module.End ℂ V)
    (hA : ∀ μ : ℂ, Function.Injective (resolventShift A μ)) {v : V} (hv : v ≠ 0) (w : ℂ → V)
    (hw : ∀ μ : ℂ, resolventShift A μ (w μ) = v) : LinearIndependent ℂ w := by
  rw [linearIndependent_iff']
  intro s g hrel μ₀ hμ₀

  set Q : ℂ → ℂ[X] := fun μ => ∏ ν ∈ s.erase μ, (X - C ν) with hQ
  set P : ℂ[X] := ∏ ν ∈ s, (X - C ν) with hP
  have hPQ : ∀ μ ∈ s, aeval A P = aeval A (Q μ) * resolventShift A μ := by
    intro μ hμ
    rw [hP, hQ, ← Finset.prod_erase_mul s _ hμ, map_mul, aeval_shift_eq]
  set q : ℂ[X] := ∑ μ ∈ s, g μ • Q μ with hq
  have hqv : aeval A q v = 0 := by
    have h := congrArg (aeval A P) hrel
    rw [map_sum, map_zero] at h
    rw [← h, hq, map_sum, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun μ hμ => ?_
    simp only [map_smul, LinearMap.smul_apply, hPQ μ hμ, Module.End.mul_apply, hw μ]
  have hq0 : q = 0 := by
    by_contra hne
    exact hv ((aeval_injective_of_shifts_injective A hA hne) (by rw [hqv, map_zero]))

  have hev : eval μ₀ q = g μ₀ * ∏ ν ∈ s.erase μ₀, (μ₀ - ν) := by
    have hterm : ∀ μ, eval μ₀ (g μ • Q μ) = g μ * ∏ ν ∈ s.erase μ, (μ₀ - ν) := by
      intro μ
      simp only [hQ, eval_smul, eval_prod, eval_sub, eval_X, eval_C, smul_eq_mul]
    rw [hq, eval_finsetSum, Finset.sum_eq_single μ₀]
    · exact hterm μ₀
    · intro μ hμ hne
      rw [hterm μ, Finset.prod_eq_zero (Finset.mem_erase.mpr ⟨Ne.symm hne, hμ₀⟩) (sub_self μ₀), mul_zero]
    · intro h
      exact absurd hμ₀ h
  have hprod : (∏ ν ∈ s.erase μ₀, (μ₀ - ν)) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun ν hν => sub_ne_zero.mpr (Finset.ne_of_mem_erase hν).symm
  rw [hq0, eval_zero] at hev
  rcases mul_eq_zero.mp hev.symm with h | h
  · exact h
  · exact absurd h hprod

private theorem exists_eq_algebraMap_of_irreducible (hV : Module.rank ℂ V ≤ Cardinal.aleph0) (𝒜 : Set (Module.End ℂ V))
    (hcomm : ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, A * B = B * A)
    (hirr : ∀ W : Submodule ℂ V, (∀ A ∈ 𝒜, ∀ x ∈ W, A x ∈ W) → W = ⊥ ∨ W = ⊤) {A : Module.End ℂ V}
    (hA : A ∈ 𝒜) : ∃ μ : ℂ, A = algebraMap ℂ (Module.End ℂ V) μ := by

  have hker : ∀ μ : ℂ, LinearMap.ker (resolventShift A μ) = ⊥ ∨ LinearMap.ker (resolventShift A μ) = ⊤ := by
    intro μ
    refine hirr _ fun B hB x hx => ?_
    rw [LinearMap.mem_ker] at hx ⊢
    rw [← Module.End.mul_apply, resolventShift_comm (hcomm A hA B hB) μ, Module.End.mul_apply, hx, map_zero]
  have hrange : ∀ μ : ℂ, LinearMap.range (resolventShift A μ) = ⊥ ∨ LinearMap.range (resolventShift A μ) = ⊤ := by
    intro μ
    refine hirr _ fun B hB x hx => ?_
    obtain ⟨y, rfl⟩ := LinearMap.mem_range.mp hx
    rw [← Module.End.mul_apply, ← resolventShift_comm (hcomm A hA B hB) μ, Module.End.mul_apply]
    exact LinearMap.mem_range_self _ _
  by_cases hscalar : ∃ μ : ℂ, LinearMap.ker (resolventShift A μ) = ⊤ ∨ LinearMap.range (resolventShift A μ) = ⊥
  · obtain ⟨μ, h | h⟩ := hscalar
    · refine ⟨μ, ?_⟩
      have h0 : resolventShift A μ = 0 := LinearMap.ker_eq_top.mp h
      exact sub_eq_zero.mp h0
    · refine ⟨μ, ?_⟩
      have h0 : resolventShift A μ = 0 := LinearMap.range_eq_bot.mp h
      exact sub_eq_zero.mp h0

  exfalso
  push Not at hscalar
  have hbij : ∀ μ : ℂ, Function.Bijective (resolventShift A μ) := by
    intro μ
    obtain ⟨h1, h2⟩ := hscalar μ
    exact ⟨LinearMap.ker_eq_bot.mp ((hker μ).resolve_right h1),
      LinearMap.range_eq_top.mp ((hrange μ).resolve_left h2)⟩

  obtain ⟨v, hv⟩ : ∃ v : V, v ≠ 0 := by
    by_contra hall
    push Not at hall
    apply (hscalar 0).1
    rw [LinearMap.ker_eq_top]
    ext x
    simp only [hall x, map_zero]
  choose w hw using fun μ : ℂ => (hbij μ).2 v
  have hli : LinearIndependent ℂ w := linearIndependent_of_shifts_bijective A (fun μ => (hbij μ).1) hv w hw
  have hcard := hli.cardinal_lift_le_rank
  rw [Cardinal.mk_complex] at hcard
  have hle := hcard.trans (Cardinal.lift_le.mpr hV)
  rw [Cardinal.lift_continuum, Cardinal.lift_aleph0] at hle
  exact absurd hle (not_le.mpr Cardinal.aleph0_lt_continuum)

end CountableSchurAux

open CountableSchurAux in

theorem solution
    {V : Type*} [AddCommGroup V] [Module ℂ V]
    (hV : Module.rank ℂ V ≤ Cardinal.aleph0)
    (𝒜 : Set (Module.End ℂ V))
    (hcomm : ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, A * B = B * A)
    (hirr : ∀ W : Submodule ℂ V, (∀ A ∈ 𝒜, ∀ x ∈ W, A x ∈ W) → W = ⊥ ∨ W = ⊤) :
    Module.rank ℂ V ≤ 1 := by
  classical
  have hsc : ∀ A ∈ 𝒜, ∃ μ : ℂ, A = algebraMap ℂ (Module.End ℂ V) μ :=
    fun A hA => exists_eq_algebraMap_of_irreducible hV 𝒜 hcomm hirr hA

  have hinv : ∀ W : Submodule ℂ V, W = ⊥ ∨ W = ⊤ := by
    intro W
    refine hirr W fun A hA x hx => ?_
    obtain ⟨μ, rfl⟩ := hsc A hA
    rw [Module.algebraMap_end_apply]
    exact W.smul_mem μ hx
  rw [rank_le_one_iff]
  by_cases htriv : ∀ v : V, v = 0
  · exact ⟨0, fun v => ⟨0, by rw [htriv v, smul_zero]⟩⟩
  push Not at htriv
  obtain ⟨v₀, hv₀⟩ := htriv
  refine ⟨v₀, fun v => ?_⟩
  have hspan : Submodule.span ℂ {v₀} = ⊤ := by
    rcases hinv (Submodule.span ℂ {v₀}) with h | h
    · exact absurd (Submodule.span_singleton_eq_bot.mp h) hv₀
    · exact h
  have hv : v ∈ Submodule.span ℂ {v₀} := by rw [hspan]; exact Submodule.mem_top
  exact Submodule.mem_span_singleton.mp hv

end S_Module_End_rank_le_one_of_countable_of_commute_of_forall_invariant_eq_bot_or_eq_top
end P2MW

-- merged from Theorems/Thm_Module_End_rank_le_one_of_countable_of_commute_of_forall_invariant_eq_bot_or_eq_top.lean
section
set_option autoImplicit false

theorem Module.End.rank_le_one_of_countable_of_commute_of_forall_invariant_eq_bot_or_eq_top
    {V : Type*} [AddCommGroup V] [Module ℂ V]
    (hV : Module.rank ℂ V ≤ Cardinal.aleph0)
    (𝒜 : Set (Module.End ℂ V))
    (hcomm : ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, A * B = B * A)
    (hirr : ∀ W : Submodule ℂ V, (∀ A ∈ 𝒜, ∀ x ∈ W, A x ∈ W) → W = ⊥ ∨ W = ⊤) :
    Module.rank ℂ V ≤ 1 := by p2m_exact_reverting @_root_.P2MW.S_Module_End_rank_le_one_of_countable_of_commute_of_forall_invariant_eq_bot_or_eq_top.solution

end
