import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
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
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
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
import P2M.Sol.S_Algebra_norm_prod

namespace P2MW.S_Algebra_algebraMap_norm_eq_norm_mul_norm_of_adjoin_eq_top

open scoped TensorProduct

namespace NormSplit

theorem surjective_of_adjoin_eq_top
    {F F₁ F₂ E : Type*} [Field F] [Field F₁] [Field F₂] [Field E]
    [Algebra F F₁] [Algebra F F₂] [Algebra F E] [Algebra F₁ E] [Algebra F₂ E]
    [IsScalarTower F F₁ E] [IsScalarTower F F₂ E]
    (μ : F₂ ⊗[F] F₁ →ₐ[F₂] E)
    (hμ : ∀ (a : F₂) (b : F₁), μ (a ⊗ₜ b) = algebraMap F₂ E a * algebraMap F₁ E b)
    (hgen : Algebra.adjoin F (Set.range (algebraMap F₁ E) ∪ Set.range (algebraMap F₂ E)) = ⊤) :
    Function.Surjective μ := by
  intro z
  have hz : z ∈ Algebra.adjoin F (Set.range (algebraMap F₁ E) ∪ Set.range (algebraMap F₂ E)) :=
    hgen ▸ Algebra.mem_top
  induction hz using Algebra.adjoin_induction with
  | mem x hx =>
    rcases hx with ⟨b, rfl⟩ | ⟨a, rfl⟩
    · exact ⟨1 ⊗ₜ b, by rw [hμ, map_one, one_mul]⟩
    · exact ⟨a ⊗ₜ 1, by rw [hμ, map_one, mul_one]⟩
  | algebraMap r =>
    refine ⟨algebraMap F₂ (F₂ ⊗[F] F₁) (algebraMap F F₂ r), ?_⟩
    rw [AlgHom.commutes, ← IsScalarTower.algebraMap_apply]
  | add x y _ _ hx hy =>
    obtain ⟨p, rfl⟩ := hx
    obtain ⟨q, rfl⟩ := hy
    exact ⟨p + q, map_add μ p q⟩
  | mul x y _ _ hx hy =>
    obtain ⟨p, rfl⟩ := hx
    obtain ⟨q, rfl⟩ := hy
    exact ⟨p * q, map_mul μ p q⟩

end NormSplit

theorem solution
    {F F₁ F₂ Z Z' : Type*} [Field F] [Field F₁] [Field F₂] [Field Z] [Field Z']
    [Algebra F F₁] [Algebra F F₂]
    [Algebra F Z] [Algebra F₁ Z] [Algebra F₂ Z] [IsScalarTower F F₁ Z] [IsScalarTower F F₂ Z]
    [Algebra F Z'] [Algebra F₁ Z'] [Algebra F₂ Z'] [IsScalarTower F F₁ Z'] [IsScalarTower F F₂ Z']
    [FiniteDimensional F F₁] [FiniteDimensional F F₂]
    [FiniteDimensional F₁ Z] [FiniteDimensional F₁ Z']
    (hgen : Algebra.adjoin F (Set.range (algebraMap F₁ Z) ∪ Set.range (algebraMap F₂ Z)) = ⊤)
    (hgen' : Algebra.adjoin F (Set.range (algebraMap F₁ Z') ∪ Set.range (algebraMap F₂ Z')) = ⊤)
    (hdeg : Module.finrank F₁ Z + Module.finrank F₁ Z' = Module.finrank F F₂)
    (hne : ∃ (a : F₂) (b : F₁), algebraMap F₂ Z' a = algebraMap F₁ Z' b ∧
      algebraMap F₂ Z a ≠ algebraMap F₁ Z b)
    (g : F₁) :
    algebraMap F F₂ (Algebra.norm F g)
      = Algebra.norm F₂ (algebraMap F₁ Z g) * Algebra.norm F₂ (algebraMap F₁ Z' g) := by
  classical

  haveI : FiniteDimensional F Z := Module.Finite.trans F₁ Z
  haveI : FiniteDimensional F Z' := Module.Finite.trans F₁ Z'
  haveI : FiniteDimensional F₂ Z := Module.Finite.of_restrictScalars_finite F F₂ Z
  haveI : FiniteDimensional F₂ Z' := Module.Finite.of_restrictScalars_finite F F₂ Z'

  have hdeg₂ : Module.finrank F₂ Z + Module.finrank F₂ Z' = Module.finrank F F₁ := by
    have hZ := Module.finrank_mul_finrank F F₁ Z
    have hZ₂ := Module.finrank_mul_finrank F F₂ Z
    have hZ' := Module.finrank_mul_finrank F F₁ Z'
    have hZ'₂ := Module.finrank_mul_finrank F F₂ Z'
    have h2 : 0 < Module.finrank F F₂ := Module.finrank_pos
    have key : (Module.finrank F₂ Z + Module.finrank F₂ Z') * Module.finrank F F₂
        = Module.finrank F F₁ * Module.finrank F F₂ := by
      calc (Module.finrank F₂ Z + Module.finrank F₂ Z') * Module.finrank F F₂
          = Module.finrank F Z + Module.finrank F Z' := by rw [add_mul, mul_comm, hZ₂, mul_comm, hZ'₂]
        _ = Module.finrank F F₁ * (Module.finrank F₁ Z + Module.finrank F₁ Z') := by
            rw [mul_add, hZ, hZ']
        _ = Module.finrank F F₁ * Module.finrank F F₂ := by rw [hdeg]
    exact Nat.eq_of_mul_eq_mul_right h2 key

  let m : (F₂ ⊗[F] F₁) →ₐ[F₂] Z := Algebra.TensorProduct.lift (Algebra.ofId F₂ Z)
    (IsScalarTower.toAlgHom F F₁ Z) (fun _ _ => Commute.all _ _)
  let m' : (F₂ ⊗[F] F₁) →ₐ[F₂] Z' := Algebra.TensorProduct.lift (Algebra.ofId F₂ Z')
    (IsScalarTower.toAlgHom F F₁ Z') (fun _ _ => Commute.all _ _)
  have hm : ∀ (a : F₂) (b : F₁), m (a ⊗ₜ b) = algebraMap F₂ Z a * algebraMap F₁ Z b := fun a b =>
    Algebra.TensorProduct.lift_tmul _ _ _ a b
  have hm' : ∀ (a : F₂) (b : F₁), m' (a ⊗ₜ b) = algebraMap F₂ Z' a * algebraMap F₁ Z' b := fun a b =>
    Algebra.TensorProduct.lift_tmul _ _ _ a b

  have hsurj : Function.Surjective m := NormSplit.surjective_of_adjoin_eq_top m hm hgen
  have hsurj' : Function.Surjective m' := NormSplit.surjective_of_adjoin_eq_top m' hm' hgen'

  have hI : (RingHom.ker m).IsMaximal := RingHom.ker_isMaximal_of_surjective m hsurj
  have hJ : (RingHom.ker m').IsMaximal := RingHom.ker_isMaximal_of_surjective m' hsurj'
  have hIJ : RingHom.ker m ≠ RingHom.ker m' := by
    obtain ⟨a, b, hab', hab⟩ := hne
    intro h
    have hx : (a ⊗ₜ (1 : F₁) - (1 : F₂) ⊗ₜ b : (F₂ ⊗[F] F₁)) ∈ RingHom.ker m' := by
      rw [RingHom.mem_ker, map_sub, hm', hm', map_one, map_one, mul_one, one_mul, hab', sub_self]
    rw [← h, RingHom.mem_ker, map_sub, hm, hm, map_one, map_one, mul_one, one_mul, sub_eq_zero] at hx
    exact hab hx
  have hsup : RingHom.ker m ⊔ RingHom.ker m' = ⊤ := Ideal.IsMaximal.coprime_of_ne hI hJ hIJ

  let e : (F₂ ⊗[F] F₁) →ₐ[F₂] Z × Z' := m.prod m'
  have he : ∀ x, e x = (m x, m' x) := fun x => rfl
  have hesurj : Function.Surjective e := by
    rintro ⟨z, z'⟩
    obtain ⟨p, rfl⟩ := hsurj z
    obtain ⟨q, rfl⟩ := hsurj' z'
    have h1 : (1 : (F₂ ⊗[F] F₁)) ∈ RingHom.ker m ⊔ RingHom.ker m' := hsup ▸ Submodule.mem_top
    obtain ⟨i, hi, j, hj, hij⟩ := Submodule.mem_sup.mp h1
    refine ⟨p * j + q * i, ?_⟩
    rw [RingHom.mem_ker] at hi hj
    have hmj : m j = 1 := by
      have := congrArg m hij; rw [map_add, hi, zero_add, map_one] at this; exact this
    have hm'i : m' i = 1 := by
      have := congrArg m' hij; rw [map_add, hj, add_zero, map_one] at this; exact this
    rw [he, Prod.mk.injEq, map_add, map_add, map_mul, map_mul, map_mul, map_mul, hi, hj, hmj, hm'i]
    constructor <;> ring

  have hdim : Module.finrank F₂ (F₂ ⊗[F] F₁) = Module.finrank F₂ (Z × Z') := by
    rw [Module.finrank_prod, hdeg₂, Module.finrank_baseChange]
  have heinj : Function.Injective e :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim (f := e.toLinearMap)).mpr hesurj
  let ε : (F₂ ⊗[F] F₁) ≃ₐ[F₂] Z × Z' := AlgEquiv.ofBijective e ⟨heinj, hesurj⟩
  have hε : ε (1 ⊗ₜ g) = (algebraMap F₁ Z g, algebraMap F₁ Z' g) := by
    show e (1 ⊗ₜ g) = _
    rw [he, hm, hm', map_one, map_one, one_mul, one_mul]

  have hN1 : Algebra.norm F₂ ((1 : F₂) ⊗ₜ[F] g : (F₂ ⊗[F] F₁))
      = Algebra.norm F₂ (algebraMap F₁ Z g) * Algebra.norm F₂ (algebraMap F₁ Z' g) := by
    rw [← Algebra.norm_eq_of_algEquiv ε, hε, Algebra.norm_prod]
  have hN2 : Algebra.norm F₂ ((1 : F₂) ⊗ₜ[F] g : (F₂ ⊗[F] F₁)) = algebraMap F F₂ (Algebra.norm F g) := by
    rw [Algebra.norm_apply, Algebra.norm_apply, ← LinearMap.det_baseChange (A := F₂)]
    congr 1
    refine TensorProduct.AlgebraTensorModule.ext fun a b => ?_
    rw [LinearMap.baseChange_tmul]
    show ((1 : F₂) ⊗ₜ[F] g) * (a ⊗ₜ[F] b) = a ⊗ₜ[F] (g * b)
    rw [Algebra.TensorProduct.tmul_mul_tmul, one_mul]
  rw [← hN2, hN1]

end S_Algebra_algebraMap_norm_eq_norm_mul_norm_of_adjoin_eq_top
end P2MW

-- merged from Theorems/Thm_Algebra_algebraMap_norm_eq_norm_mul_norm_of_adjoin_eq_top.lean
section
theorem Algebra.algebraMap_norm_eq_norm_mul_norm_of_adjoin_eq_top
    {F F₁ F₂ Z Z' : Type*} [Field F] [Field F₁] [Field F₂] [Field Z] [Field Z']
    [Algebra F F₁] [Algebra F F₂]
    [Algebra F Z] [Algebra F₁ Z] [Algebra F₂ Z] [IsScalarTower F F₁ Z] [IsScalarTower F F₂ Z]
    [Algebra F Z'] [Algebra F₁ Z'] [Algebra F₂ Z'] [IsScalarTower F F₁ Z'] [IsScalarTower F F₂ Z']
    [FiniteDimensional F F₁] [FiniteDimensional F F₂]
    [FiniteDimensional F₁ Z] [FiniteDimensional F₁ Z']
    (hgen : Algebra.adjoin F (Set.range (algebraMap F₁ Z) ∪ Set.range (algebraMap F₂ Z)) = ⊤)
    (hgen' : Algebra.adjoin F (Set.range (algebraMap F₁ Z') ∪ Set.range (algebraMap F₂ Z')) = ⊤)
    (hdeg : Module.finrank F₁ Z + Module.finrank F₁ Z' = Module.finrank F F₂)
    (hne : ∃ (a : F₂) (b : F₁), algebraMap F₂ Z' a = algebraMap F₁ Z' b ∧
      algebraMap F₂ Z a ≠ algebraMap F₁ Z b)
    (g : F₁) :
    algebraMap F F₂ (Algebra.norm F g)
      = Algebra.norm F₂ (algebraMap F₁ Z g) * Algebra.norm F₂ (algebraMap F₁ Z' g) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_algebraMap_norm_eq_norm_mul_norm_of_adjoin_eq_top.solution

end
