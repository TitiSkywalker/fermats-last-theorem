import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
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
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.Matrix.DMatrix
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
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

namespace P2MW.S_DualAssembly_injective_gram_of_forall_joint_eigenvector_mul

set_option autoImplicit false

namespace DualAssembly

open scoped TensorProduct

open Module.End in

theorem injective_sq_sub_mul_of_forall_joint_eigenvector
    {K W : Type*} [Field K] [IsAlgClosed K] [AddCommGroup W] [Module K W] [FiniteDimensional K W]
    (c : K) (A B : Module.End K W) (hAB : Commute A B)
    (h : ∀ (v : W) (a b : K), v ≠ 0 → A v = a • v → B v = b • v → a * b ≠ c ^ 2) :
    Function.Injective (c ^ 2 • (1 : Module.End K W) - A * B) := by
  classical
  set S : Module.End K W := c ^ 2 • (1 : Module.End K W) - A * B with hS
  rw [← LinearMap.ker_eq_bot]
  by_contra hker
  have hSA : Commute A S := by
    rw [hS]; exact ((Commute.one_right A).smul_right _).sub_right ((Commute.refl A).mul_right hAB)
  have hSB : Commute B S := by
    rw [hS]; exact ((Commute.one_right B).smul_right _).sub_right (hAB.symm.mul_right (Commute.refl B))
  let U := LinearMap.ker S
  have hUA : Set.MapsTo A U U := fun v hv => by
    show S (A v) = 0
    rw [← Module.End.mul_apply, ← hSA.eq, Module.End.mul_apply, show S v = 0 from hv, map_zero]
  have hUB : Set.MapsTo B U U := fun v hv => by
    show S (B v) = 0
    rw [← Module.End.mul_apply, ← hSB.eq, Module.End.mul_apply, show S v = 0 from hv, map_zero]
  haveI : Nontrivial U := Submodule.nontrivial_iff_ne_bot.2 hker
  let AU : Module.End K U := A.restrict hUA
  let BU : Module.End K U := B.restrict hUB
  have hcommU : Commute AU BU := by
    refine LinearMap.ext fun v => Subtype.ext ?_
    exact LinearMap.congr_fun hAB.eq (v : W)
  obtain ⟨a, ha⟩ := Module.End.exists_eigenvalue AU
  let E := AU.eigenspace a
  have hEB : Set.MapsTo BU E E := by
    have := Module.End.mapsTo_genEigenspace_of_comm hcommU a 1
    simpa using this
  haveI : Nontrivial E := Submodule.nontrivial_iff_ne_bot.2 (Module.End.hasEigenvalue_iff.1 ha)
  obtain ⟨b, hb⟩ := Module.End.exists_eigenvalue (BU.restrict hEB)
  obtain ⟨y, hy⟩ := hb.exists_hasEigenvector
  set w : W := ((y : U) : W) with hw
  have hw0 : w ≠ 0 := by
    intro h0; apply hy.2; ext; exact h0
  have hAw : A w = a • w := by
    have h1 : AU (y : U) = a • (y : U) := Module.End.mem_eigenspace_iff.1 y.2
    exact congrArg Subtype.val h1
  have hBw : B w = b • w := by
    have h2 : BU (y : U) = b • (y : U) := congrArg Subtype.val hy.apply_eq_smul
    exact congrArg Subtype.val h2
  have hSw : S w = 0 := (y : U).2
  have key : S w = (c ^ 2 - a * b) • w := by
    rw [hS, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply, Module.End.mul_apply, hBw, map_smul, hAw]
    module
  have : (c ^ 2 - a * b) • w = 0 := by rw [← key, hSw]
  rcases smul_eq_zero.1 this with h0 | h0
  · exact h w a b hw0 hAw hBw (by linear_combination -h0)
  · exact hw0 h0

theorem injective_block_of_injective_sq_sub_mul'
    {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W]
    (c : R) (hc : ∀ z : W, c • z = 0 → z = 0) (A B : Module.End R W)
    (hinj : Function.Injective (c ^ 2 • (1 : Module.End R W) - A * B)) :
    Function.Injective (fun z : W × W => (c • z.1 + A z.2, B z.1 + c • z.2)) := by
  let G : W × W →ₗ[R] W × W :=
    { toFun := fun z => (c • z.1 + A z.2, B z.1 + c • z.2)
      map_add' := fun z w => by
        simp only [Prod.fst_add, Prod.snd_add, smul_add, map_add, Prod.mk_add_mk]; abel_nf
      map_smul' := fun k z => by
        simp only [Prod.smul_fst, Prod.smul_snd, map_smul, RingHom.id_apply, Prod.smul_mk, smul_add, smul_comm c k] }
  change Function.Injective G
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  rintro ⟨z₀, z₁⟩ hz
  have h0 : c • z₀ + A z₁ = 0 := congrArg Prod.fst hz
  have h1 : B z₀ + c • z₁ = 0 := congrArg Prod.snd hz
  have hz₀ : (c ^ 2 • (1 : Module.End R W) - A * B) z₀ = 0 := by
    have e1 : c • z₁ = -(B z₀) := eq_neg_of_add_eq_zero_right h1
    have e2 : c • (c • z₀) = -(A (c • z₁)) := by rw [map_smul, ← smul_neg, ← eq_neg_of_add_eq_zero_left h0]
    rw [LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply, Module.End.mul_apply, pow_two, mul_smul, e2, e1,
      map_neg, neg_neg, sub_self]
  have hz₀' : z₀ = 0 := hinj (by rw [hz₀, map_zero])
  have hz₁ : z₁ = 0 := by
    rw [hz₀', map_zero, zero_add] at h1
    exact hc z₁ h1
  rw [hz₀', hz₁]
  rfl

theorem injective_of_injective_baseChange {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Module.Free R M]
    (K : Type*) [CommRing K] [Algebra R K] (hK : Function.Injective (algebraMap R K))
    (S : Module.End R M) (h : Function.Injective (S.baseChange K)) : Function.Injective S := by
  classical
  let b := Module.Free.chooseBasis R M

  have hincl : Function.Injective (fun z : M => (1 : K) ⊗ₜ[R] z) := by
    intro z w hzw
    apply b.repr.injective
    ext i
    have := congrArg (fun t => (b.baseChange K).repr t i) hzw
    simp only [Module.Basis.baseChange_repr_tmul] at this
    rw [Algebra.smul_def, Algebra.smul_def, mul_one, mul_one] at this
    exact hK this
  intro z w hzw
  apply hincl
  apply h
  simp only [LinearMap.baseChange_tmul, hzw]

end DualAssembly

open scoped TensorProduct

theorem solution (p : ℕ) [Fact p.Prime]
    {T : Type*} [AddCommGroup T] [Module ℤ_[p] T] [Module.Finite ℤ_[p] T] [Module.Free ℤ_[p] T]
    (K : Type*) [Field K] [IsAlgClosed K] [Algebra ℤ_[p] K] (hK : Function.Injective (algebraMap ℤ_[p] K))
    (c : ℤ_[p]) (hc : c ≠ 0) (A B : Module.End ℤ_[p] T) (hAB : Commute A B)
    (h : ∀ (v : K ⊗[ℤ_[p]] T) (a b : K), v ≠ 0 → A.baseChange K v = a • v → B.baseChange K v = b • v →
      a * b ≠ (algebraMap ℤ_[p] K c) ^ 2) :
    Function.Injective (fun z : T × T => (c • z.1 + A z.2, B z.1 + c • z.2)) := by
  classical

  have hc' : ∀ z : T, c • z = 0 → z = 0 := by
    intro z hz
    let bb := Module.Free.chooseBasis ℤ_[p] T
    apply bb.repr.injective
    ext i
    have := congrArg (fun w => bb.repr w i) hz
    simp only [map_smul, Finsupp.smul_apply, smul_eq_mul, map_zero, Finsupp.zero_apply] at this
    rw [map_zero, Finsupp.zero_apply]
    exact (mul_eq_zero.1 this).resolve_left hc
  apply DualAssembly.injective_block_of_injective_sq_sub_mul' c hc' A B
  apply DualAssembly.injective_of_injective_baseChange K hK
  haveI : FiniteDimensional K (K ⊗[ℤ_[p]] T) := Module.Finite.base_change ℤ_[p] K T
  have hcomm : Commute (A.baseChange K) (B.baseChange K) := by
    show A.baseChange K * B.baseChange K = B.baseChange K * A.baseChange K
    rw [← LinearMap.baseChange_mul, ← LinearMap.baseChange_mul, hAB.eq]
  have hS : (c ^ 2 • (1 : Module.End ℤ_[p] T) - A * B).baseChange K =
      (algebraMap ℤ_[p] K c) ^ 2 • (1 : Module.End K (K ⊗[ℤ_[p]] T)) - A.baseChange K * B.baseChange K := by
    rw [LinearMap.baseChange_sub, LinearMap.baseChange_smul, LinearMap.baseChange_one, LinearMap.baseChange_mul,
      ← algebraMap_smul K (c ^ 2) (1 : Module.End K (K ⊗[ℤ_[p]] T)), map_pow]
  rw [hS]
  exact DualAssembly.injective_sq_sub_mul_of_forall_joint_eigenvector (algebraMap ℤ_[p] K c) (A.baseChange K) (B.baseChange K) hcomm
    (fun v a b hv hA hB => h v a b hv hA hB)

end S_DualAssembly_injective_gram_of_forall_joint_eigenvector_mul
end P2MW

-- merged from Theorems/Thm_DualAssembly_injective_gram_of_forall_joint_eigenvector_mul.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem DualAssembly.injective_gram_of_forall_joint_eigenvector_mul (p : ℕ) [Fact p.Prime]
    {T : Type*} [AddCommGroup T] [Module ℤ_[p] T] [Module.Finite ℤ_[p] T] [Module.Free ℤ_[p] T]
    (K : Type*) [Field K] [IsAlgClosed K] [Algebra ℤ_[p] K] (hK : Function.Injective (algebraMap ℤ_[p] K))
    (c : ℤ_[p]) (hc : c ≠ 0) (A B : Module.End ℤ_[p] T) (hAB : Commute A B)
    (h : ∀ (v : K ⊗[ℤ_[p]] T) (a b : K), v ≠ 0 → A.baseChange K v = a • v → B.baseChange K v = b • v →
      a * b ≠ (algebraMap ℤ_[p] K c) ^ 2) :
    Function.Injective (fun z : T × T => (c • z.1 + A z.2, B z.1 + c • z.2)) := by p2m_exact_reverting @_root_.P2MW.S_DualAssembly_injective_gram_of_forall_joint_eigenvector_mul.solution

end
