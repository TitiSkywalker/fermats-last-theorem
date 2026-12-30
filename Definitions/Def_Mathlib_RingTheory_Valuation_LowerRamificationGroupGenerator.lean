module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.StructureSheaf
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Subobject.Lattice
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.CliffordAlgebra.Basic
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Nucleus
import Mathlib.Order.Shrink
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Ideal
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Sets.Order
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Data.TreeSet.Raw.Basic
import Std.Http.Data.Headers
import Std.Sat.AIG.Basic
import Std.Sat.CNF.Basic
import Mathlib
public import Definitions.Def_Mathlib_RingTheory_Valuation_LowerRamificationGroupDepth
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsLocalRing

theorem Polynomial.sub_dvd_aeval_sub {A R : Type*} [CommSemiring A] [CommRing R] [Algebra A R]
    (x y : R) (p : Polynomial A) :
    x - y ∣ Polynomial.aeval x p - Polynomial.aeval y p := by
  rw [Polynomial.aeval_def, Polynomial.aeval_def, ← Polynomial.eval_map, ← Polynomial.eval_map]
  exact Polynomial.sub_dvd_eval_sub x y _

theorem AlgHom.sub_dvd_sub_of_mem_adjoin_singleton {A R : Type*} [CommSemiring A] [CommRing R]
    [Algebra A R] (σ : R →ₐ[A] R) {x r : R} (hr : r ∈ Algebra.adjoin A {x}) :
    σ x - x ∣ σ r - r := by
  rw [Algebra.adjoin_singleton_eq_range_aeval, AlgHom.mem_range] at hr
  obtain ⟨p, rfl⟩ := hr
  rw [← Polynomial.aeval_algHom_apply]
  exact Polynomial.sub_dvd_aeval_sub _ _ _

private theorem AlgHom.sub_dvd_sub_of_adjoin_singleton_eq_top {A R : Type*} [CommSemiring A]
    [CommRing R] [Algebra A R] (σ : R →ₐ[A] R) {x : R} (hx : Algebra.adjoin A {x} = ⊤)
    (r : R) : σ x - x ∣ σ r - r :=
  σ.sub_dvd_sub_of_mem_adjoin_singleton (by rw [hx]; exact Algebra.mem_top)

theorem MulSemiringAction.smul_sub_dvd_smul_sub_of_mem_adjoin_singleton
    {A R : Type*} [CommSemiring A] [CommRing R] [Algebra A R]
    {G : Type*} [Monoid G] [MulSemiringAction G R] {σ : G}
    (hfix : ∀ a : A, σ • algebraMap A R a = algebraMap A R a)
    {x r : R} (hr : r ∈ Algebra.adjoin A {x}) :
    σ • x - x ∣ σ • r - r :=
  AlgHom.sub_dvd_sub_of_mem_adjoin_singleton
    { toFun := fun y => σ • y
      map_one' := smul_one σ
      map_mul' := fun y z => smul_mul' σ y z
      map_zero' := smul_zero σ
      map_add' := fun y z => smul_add σ y z
      commutes' := hfix } hr

theorem MulSemiringAction.smul_sub_dvd_smul_sub_of_adjoin_singleton_eq_top
    {A R : Type*} [CommSemiring A] [CommRing R] [Algebra A R]
    {G : Type*} [Monoid G] [MulSemiringAction G R] {σ : G}
    (hfix : ∀ a : A, σ • algebraMap A R a = algebraMap A R a)
    {x : R} (hx : Algebra.adjoin A {x} = ⊤) (r : R) :
    σ • x - x ∣ σ • r - r :=
  MulSemiringAction.smul_sub_dvd_smul_sub_of_mem_adjoin_singleton hfix
    (by rw [hx]; exact Algebra.mem_top)

namespace IsDiscreteValuationRing

variable {R : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
variable {G : Type*} [Group G] [MulSemiringAction G R]
variable {A : Type*} [CommSemiring A] [Algebra A R]

theorem addVal_smul_sub_le_of_adjoin_singleton_eq_top {σ : G}
    (hfix : ∀ a : A, σ • algebraMap A R a = algebraMap A R a)
    {x : R} (hx : Algebra.adjoin A {x} = ⊤) (r : R) :
    addVal R (σ • x - x) ≤ addVal R (σ • r - r) :=
  addVal_le_iff_dvd.mpr
    (MulSemiringAction.smul_sub_dvd_smul_sub_of_adjoin_singleton_eq_top hfix hx r)

theorem ramificationDepth_eq_addVal_of_adjoin_singleton_eq_top {σ : G}
    (hfix : ∀ a : A, σ • algebraMap A R a = algebraMap A R a)
    {x : R} (hx : Algebra.adjoin A {x} = ⊤) :
    ramificationDepth R G σ = addVal R (σ • x - x) := by
  refine le_antisymm ?_ ?_
  · rw [ramificationDepth_def]
    exact iInf_le _ x
  · rw [ramificationDepth_def]
    exact le_iInf fun r => addVal_smul_sub_le_of_adjoin_singleton_eq_top hfix hx r

end IsDiscreteValuationRing

namespace ValuationSubring

variable {K : Type*} {L : Type*} [Field K] [Field L] [Algebra K L]
variable {A : ValuationSubring L} [IsDiscreteValuationRing A]
variable {O : Type*} [CommSemiring O] [Algebra O A]

end ValuationSubring

section Gates

example (p : Polynomial ℤ) :
    (-Polynomial.X - Polynomial.X : Polynomial ℤ) ∣
      (Polynomial.aeval (-Polynomial.X : Polynomial ℤ) p - p) := by
  have h := AlgHom.sub_dvd_sub_of_adjoin_singleton_eq_top
    (Polynomial.aeval (-Polynomial.X : Polynomial ℤ)) Polynomial.adjoin_X p
  rwa [Polynomial.aeval_X] at h

example : ¬ ((Polynomial.aeval (Polynomial.X + 1 : Polynomial ℤ) (Polynomial.X ^ 2 : Polynomial ℤ)
        - Polynomial.X ^ 2) ∣
      (Polynomial.aeval (Polynomial.X + 1 : Polynomial ℤ) (Polynomial.X : Polynomial ℤ)
        - Polynomial.X)) := by
  intro h
  have h1 := Polynomial.eval_dvd (x := (1 : ℤ)) h
  simp only [map_pow, Polynomial.aeval_X, Polynomial.eval_sub, Polynomial.eval_pow,
    Polynomial.eval_add, Polynomial.eval_X, Polynomial.eval_one] at h1
  norm_num at h1

end Gates

