import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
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
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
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
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_HopfAlgebra_exists_basis_tateOort_two

set_option autoImplicit false
set_option linter.unusedVariables false

open scoped TensorProduct
open Coalgebra

universe u v

namespace S17OT2

variable {R : Type u} [CommRing R] {H : Type v} [CommRing H] [HopfAlgebra R H]

theorem exists_basis_one_counit_zero [Module.Finite R H] [Module.Free R H]
    (hrank : Module.finrank R H = 2) :
    ∃ e : Module.Basis (Fin 2) R H, e 0 = 1 ∧ counit (R := R) (e 1) = 0 := by
  haveI : Nontrivial R := by
    by_contra hR
    haveI : Subsingleton R := not_nontrivial_iff_subsingleton.mp hR
    have : Module.finrank R H = 1 := by simp [Module.finrank, rank_subsingleton]
    omega
  let e' : Module.Basis (Fin 2) R H := Module.finBasisOfFinrankEq R H hrank
  set α := e'.repr 1 0 with hα
  set β := e'.repr 1 1 with hβ
  set u := counit (R := R) (e' 0) with hu
  set v := counit (R := R) (e' 1) with hv
  have h1 : (1 : H) = α • e' 0 + β • e' 1 := by
    conv_lhs => rw [← e'.sum_repr 1]
    rw [Fin.sum_univ_two]
  have huv : α * u + β * v = 1 := by
    have := congr(counit (R := R) $h1)
    rw [Bialgebra.counit_one, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at this
    exact this.symm
  set x : H := v • e' 0 - u • e' 1 with hxdef
  have hx : counit (R := R) x = 0 := by
    simp only [hxdef, map_sub, map_smul, smul_eq_mul]
    rw [← hu, ← hv]; ring
  have hli : LinearIndependent R ![(1 : H), x] := by
    rw [LinearIndependent.pair_iff]
    intro s t hst
    rw [h1, hxdef] at hst
    have hst' : (s * α + t * v) • e' 0 + (s * β - t * u) • e' 1 = 0 := by
      rw [← hst]; module
    have key := Fintype.linearIndependent_iff.mp e'.linearIndependent ![s * α + t * v, s * β - t * u]
      (by simpa [Fin.sum_univ_two] using hst')
    have k0 : s * α + t * v = 0 := by simpa using key 0
    have k1 : s * β - t * u = 0 := by simpa using key 1
    constructor
    · linear_combination -s * huv + u * k0 + v * k1
    · linear_combination -t * huv + β * k0 - α * k1
  have he0 : e' 0 = u • (1 : H) + β • x := by
    rw [h1, hxdef]
    linear_combination (norm := module) -huv • e' 0
  have he1 : e' 1 = v • (1 : H) - α • x := by
    rw [h1, hxdef]
    linear_combination (norm := module) -huv • e' 1
  have hsp : ⊤ ≤ Submodule.span R (Set.range ![(1 : H), x]) := by
    rw [← e'.span_eq, Submodule.span_le]
    have h1mem : (1 : H) ∈ Submodule.span R (Set.range ![(1 : H), x]) :=
      Submodule.subset_span ⟨0, rfl⟩
    have hxmem : x ∈ Submodule.span R (Set.range ![(1 : H), x]) :=
      Submodule.subset_span ⟨1, rfl⟩
    have hall : ∀ i : Fin 2, e' i ∈ Submodule.span R (Set.range ![(1 : H), x]) := by
      rw [Fin.forall_fin_two, he0, he1]
      exact ⟨Submodule.add_mem _ (Submodule.smul_mem _ _ h1mem) (Submodule.smul_mem _ _ hxmem),
        Submodule.sub_mem _ (Submodule.smul_mem _ _ h1mem) (Submodule.smul_mem _ _ hxmem)⟩
    rintro _ ⟨i, rfl⟩
    exact hall i
  refine ⟨Module.Basis.mk hli hsp, ?_, ?_⟩
  · simp [Module.Basis.mk_apply]
  · simpa [Module.Basis.mk_apply] using hx

theorem exists_tateOort [Module.Finite R H] [Module.Free R H] (hrank : Module.finrank R H = 2) :
    ∃ (e : Module.Basis (Fin 2) R H) (a b : R),
      e 0 = 1 ∧ a * b = 2 ∧ counit (R := R) (e 1) = 0 ∧ e 1 * e 1 = a • e 1 ∧
      comul (R := R) (e 1) = e 1 ⊗ₜ[R] 1 + 1 ⊗ₜ[R] e 1 - b • (e 1 ⊗ₜ[R] e 1) ∧
      HopfAlgebra.antipode R (e 1) = e 1 := by
  obtain ⟨e, he0, hε⟩ := exists_basis_one_counit_zero (R := R) (H := H) hrank
  set x := e 1 with hxdef

  have hrepr : ∀ h : H, h = e.repr h 0 • (1 : H) + e.repr h 1 • x := fun h => by
    conv_lhs => rw [← e.sum_repr h]
    rw [Fin.sum_univ_two, he0]
  have hr1 : e.repr 1 = Finsupp.single 0 1 := by rw [← he0, e.repr_self]
  have hrx : e.repr x = Finsupp.single 1 1 := by rw [hxdef, e.repr_self]

  set a := e.repr (x * x) 1 with hadef
  have hxx : x * x = a • x := by
    have h := hrepr (x * x)
    have hc : e.repr (x * x) 0 = 0 := by
      have := congr(counit (R := R) $h)
      rw [Bialgebra.counit_mul, map_add, map_smul, map_smul, Bialgebra.counit_one, hε, smul_eq_mul,
        smul_eq_mul, mul_zero, mul_one, mul_zero, add_zero] at this
      exact this.symm
    rw [hc, zero_smul, zero_add] at h
    exact h

  let e2 := e.tensorProduct e
  set c : Fin 2 × Fin 2 → R := fun ij => e2.repr (comul (R := R) x) ij with hcdef
  have hcomul : comul (R := R) x
      = c (0, 0) • ((1 : H) ⊗ₜ[R] (1 : H)) + c (0, 1) • ((1 : H) ⊗ₜ[R] x)
        + c (1, 0) • (x ⊗ₜ[R] (1 : H)) + c (1, 1) • (x ⊗ₜ[R] x) := by
    conv_lhs => rw [← e2.sum_repr (comul (R := R) x)]
    rw [Fintype.sum_prod_type]
    simp only [Fin.sum_univ_two, e2, Module.Basis.tensorProduct_apply, he0, ← hxdef, hcdef]
    abel

  have hA := Coalgebra.rTensor_counit_comul (R := R) x
  rw [hcomul] at hA
  simp only [map_add, map_smul, LinearMap.rTensor_tmul, Bialgebra.counit_one, hε] at hA
  have hA' := congr(TensorProduct.lid R H $hA)
  simp only [map_add, map_smul, TensorProduct.lid_tmul, one_smul, zero_smul, smul_zero, add_zero] at hA'
  have hB := Coalgebra.lTensor_counit_comul (R := R) x
  rw [hcomul] at hB
  simp only [map_add, map_smul, LinearMap.lTensor_tmul, Bialgebra.counit_one, hε] at hB
  have hB' := congr(TensorProduct.rid R H $hB)
  simp only [map_add, map_smul, TensorProduct.rid_tmul, one_smul, zero_smul, smul_zero, add_zero] at hB'
  have c00 : c (0, 0) = 0 := by
    have := congr(e.repr $hA' 0)
    simpa [hr1, hrx] using this
  have c01 : c (0, 1) = 1 := by
    have := congr(e.repr $hA' 1)
    simpa [hr1, hrx] using this
  have c10 : c (1, 0) = 1 := by
    have := congr(e.repr $hB' 1)
    simpa [hr1, hrx, c00] using this
  set d := c (1, 1) with hddef
  have hΔ : comul (R := R) x = x ⊗ₜ[R] 1 + 1 ⊗ₜ[R] x + d • (x ⊗ₜ[R] x) := by
    rw [hcomul, c00, c01, c10, zero_smul, zero_add, one_smul, one_smul]
    abel

  have hsq : (x ⊗ₜ[R] (1 : H) + (1 : H) ⊗ₜ[R] x + d • (x ⊗ₜ[R] x)) * (x ⊗ₜ[R] 1 + 1 ⊗ₜ[R] x + d • (x ⊗ₜ[R] x))
      = a • (x ⊗ₜ[R] (1 : H)) + a • ((1 : H) ⊗ₜ[R] x) + (a * a * d * d + 4 * a * d + 2) • (x ⊗ₜ[R] x) := by
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, Algebra.TensorProduct.tmul_mul_tmul,
      one_mul, mul_one, hxx, TensorProduct.smul_tmul, TensorProduct.tmul_smul, smul_smul]
    module
  have hrel : a * a * d * d + 3 * a * d + 2 = 0 := by
    have hm := Bialgebra.comul_mul (R := R) x x
    rw [hxx, map_smul, hΔ, hsq] at hm
    have := congr(e2.repr $hm (1, 1))
    simp only [map_add, map_smul, Finsupp.coe_add, Finsupp.coe_smul, Pi.add_apply, Pi.smul_apply,
      e2, Module.Basis.tensorProduct_repr_tmul_apply, hr1, hrx, smul_eq_mul] at this
    simp at this
    linear_combination -this

  set s := e.repr (HopfAlgebra.antipode R x) 1 with hsdef
  set t := e.repr (HopfAlgebra.antipode R x) 0 with htdef
  have hS : HopfAlgebra.antipode R x = t • (1 : H) + s • x := hrepr _
  have hax := HopfAlgebra.mul_antipode_rTensor_comul_apply (R := R) x
  rw [hΔ, hε, map_zero] at hax
  simp only [map_add, map_smul, LinearMap.rTensor_tmul, LinearMap.mul'_apply, HopfAlgebra.antipode_one,
    one_mul, mul_one] at hax
  rw [hS] at hax

  have hax' : t • (1 : H) + (s + 1 + d * t + d * s * a) • x = 0 := by
    rw [← hax]
    simp only [add_mul, smul_mul_assoc, one_mul, hxx, smul_smul]
    module
  have ht : t = 0 := by
    have := congr(e.repr $hax' 0)
    simpa [hr1, hrx] using this
  have hs : s * (1 + a * d) = -1 := by
    have := congr(e.repr $hax' 1)
    simp [hr1, hrx, ht] at this
    linear_combination this

  have had : a * d = -2 := by
    linear_combination (a * d + 2) * hs - s * hrel
  have hs1 : s = 1 := by
    linear_combination -hs + s * had
  refine ⟨e, a, -d, he0, ?_, hε, hxx, ?_, ?_⟩
  · linear_combination -had
  · rw [← hxdef, hΔ, neg_smul, sub_neg_eq_add]
  · rw [← hxdef, hS, ht, hs1, zero_smul, zero_add, one_smul]

end S17OT2

theorem solution {R : Type u} [CommRing R] {H : Type v} [CommRing H] [HopfAlgebra R H]
    [Module.Finite R H] [Module.Free R H] (hrank : Module.finrank R H = 2) :
    ∃ (e : Module.Basis (Fin 2) R H) (a b : R),
      e 0 = 1 ∧ a * b = 2 ∧ Coalgebra.counit (R := R) (e 1) = 0 ∧ e 1 * e 1 = a • e 1 ∧
      Coalgebra.comul (R := R) (e 1) = e 1 ⊗ₜ[R] 1 + 1 ⊗ₜ[R] e 1 - b • (e 1 ⊗ₜ[R] e 1) ∧
      HopfAlgebra.antipode R (e 1) = e 1 :=
  S17OT2.exists_tateOort hrank

end S_HopfAlgebra_exists_basis_tateOort_two
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_exists_basis_tateOort_two.lean
section
universe u v
theorem HopfAlgebra.exists_basis_tateOort_two {R : Type u} [CommRing R] {H : Type v} [CommRing H] [HopfAlgebra R H]
    [Module.Finite R H] [Module.Free R H] (hrank : Module.finrank R H = 2) :
    ∃ (e : Module.Basis (Fin 2) R H) (a b : R),
      e 0 = 1 ∧ a * b = 2 ∧ Coalgebra.counit (R := R) (e 1) = 0 ∧ e 1 * e 1 = a • e 1 ∧
      Coalgebra.comul (R := R) (e 1) = e 1 ⊗ₜ[R] 1 + 1 ⊗ₜ[R] e 1 - b • (e 1 ⊗ₜ[R] e 1) ∧
      HopfAlgebra.antipode R (e 1) = e 1 := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_exists_basis_tateOort_two.solution

end
