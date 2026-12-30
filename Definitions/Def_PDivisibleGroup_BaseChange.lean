module
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.BialgCat.Basic
import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.ModuleCat.Ext.DimensionShifting
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Action.Option
import Mathlib.Algebra.Group.Action.Sigma
import Mathlib.Algebra.Group.Action.Sum
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Quotient
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.GradedModule
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Modules.Tilde
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Data.BitVec
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.PNat.Factors
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.Nilpotent
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.Basis.MulOpposite
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.DirectSum.Basis
import Mathlib.LinearAlgebra.ExteriorPower.Basis
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.Nonsingular
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Multilinear.FiniteDimensional
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basis
import Mathlib.LinearAlgebra.TensorAlgebra.Basis
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.Units.DirichletTheorem
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Bialgebra.SymmetricAlgebra
import Mathlib.RingTheory.Coalgebra.MulOpposite
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Kaehler.TensorProduct
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Regular.Free
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Nobeling.Induction
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_PDivisibleGroup_Dimension
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

noncomputable section

open scoped TensorProduct
open Coalgebra Bialgebra WithConv

universe u v w

namespace PDivisibleGroup.Hopf

section BaseChange

variable (R : Type u) [CommRing R] (S : Type w) [CommRing S] [Algebra R S]
  (A : Type v) [CommRing A] [Bialgebra R A]

theorem nsmulAlgHom_baseChange_tmul (n : ℕ) (s : S) (a : A) :
    nsmulAlgHom S (S ⊗[R] A) n (s ⊗ₜ[R] a) = s ⊗ₜ[R] nsmulAlgHom R A n a := by
  induction n generalizing s a with
  | zero =>
    rw [nsmulAlgHom_zero_apply, nsmulAlgHom_zero_apply, TensorProduct.counit_tmul,
      CommSemiring.counit_apply, Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_self,
      RingHom.id_apply, Algebra.algebraMap_eq_smul_one]
    rw [TensorProduct.smul_tmul]
  | succ n ih =>
    rw [nsmulAlgHom_succ, nsmulAlgHom_succ]
    change (toConv (nsmulAlgHom S (S ⊗[R] A) n) * toConv (AlgHom.id S (S ⊗[R] A))) (s ⊗ₜ[R] a) =
      s ⊗ₜ[R] (toConv (nsmulAlgHom R A n) * toConv (AlgHom.id R A)) a
    rw [AlgHom.convMul_apply, AlgHom.convMul_apply, TensorProduct.comul_tmul,
      CommSemiring.comul_apply]
    obtain ⟨ι, t, f, g, hrep⟩ :=
      (⟨_, _, _, _, (Coalgebra.Repr.arbitrary R a).eq⟩ :
        ∃ (ι : Type v) (t : Finset ι) (f g : ι → A), ∑ i ∈ t, f i ⊗ₜ[R] g i = comul (R := R) a)
    rw [← hrep, TensorProduct.tmul_sum, map_sum, map_sum, map_sum, TensorProduct.tmul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [TensorProduct.AlgebraTensorModule.tensorTensorTensorComm_tmul, Algebra.TensorProduct.lift_tmul,
      Algebra.TensorProduct.lift_tmul]
    change nsmulAlgHom S (S ⊗[R] A) n ((1 : S) ⊗ₜ[R] f i) * (s ⊗ₜ[R] g i) =
      s ⊗ₜ[R] (nsmulAlgHom R A n (f i) * g i)
    rw [ih, Algebra.TensorProduct.tmul_mul_tmul, one_mul]

theorem counit_baseChange_eq (x : S ⊗[R] A) :
    counit (R := S) x =
      Algebra.TensorProduct.rid R S S
        (Algebra.TensorProduct.map (AlgHom.id S S) (counitAlgHom R A) x) := by
  induction x using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | tmul s a =>
    rw [TensorProduct.counit_tmul, CommSemiring.counit_apply, Algebra.TensorProduct.map_tmul,
      Algebra.TensorProduct.rid_tmul]
    rfl
  | add x y hx hy => rw [map_add, hx, hy, map_add, map_add]

theorem augIdeal_baseChange :
    augIdeal S (S ⊗[R] A) =
      (augIdeal R A).map (Algebra.TensorProduct.includeRight : A →ₐ[R] S ⊗[R] A) := by
  have hsurj : Function.Surjective (counitAlgHom R A) := fun r =>
    ⟨algebraMap R A r, by rw [Bialgebra.counitAlgHom_apply, counit_algebraMap]⟩
  have hker := Algebra.TensorProduct.lTensor_ker (A := S) (counitAlgHom R A) hsurj
  change RingHom.ker (counitAlgHom S (S ⊗[R] A)) = (RingHom.ker (counitAlgHom R A)).map _
  rw [← hker]
  ext x
  rw [RingHom.mem_ker, RingHom.mem_ker, Bialgebra.counitAlgHom_apply, counit_baseChange_eq]
  have hmaps : Algebra.TensorProduct.map (AlgHom.id S S) (counitAlgHom R A) x =
      Algebra.TensorProduct.map (AlgHom.id R S) (counitAlgHom R A) x := by
    induction x using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | tmul s a => rfl
    | add x y hx hy => rw [map_add, map_add, hx, hy]
  rw [← hmaps]
  exact (Algebra.TensorProduct.rid R S S).map_eq_zero_iff

theorem torsionIdeal_baseChange (n : ℕ) :
    torsionIdeal S (S ⊗[R] A) n =
      (torsionIdeal R A n).map (Algebra.TensorProduct.includeRight : A →ₐ[R] S ⊗[R] A) := by
  rw [torsionIdeal, torsionIdeal, augIdeal_baseChange]
  change ((augIdeal R A).map (Algebra.TensorProduct.includeRight : A →ₐ[R] S ⊗[R] A).toRingHom).map
      (nsmulAlgHom S (S ⊗[R] A) n).toRingHom =
    ((augIdeal R A).map (nsmulAlgHom R A n).toRingHom).map
      (Algebra.TensorProduct.includeRight : A →ₐ[R] S ⊗[R] A).toRingHom
  rw [Ideal.map_map, Ideal.map_map]
  congr 1
  refine RingHom.ext fun a => ?_
  change nsmulAlgHom S (S ⊗[R] A) n ((1 : S) ⊗ₜ[R] a) = (1 : S) ⊗ₜ[R] nsmulAlgHom R A n a
  exact nsmulAlgHom_baseChange_tmul R S A n 1 a

end BaseChange

end PDivisibleGroup.Hopf

namespace PDivisibleGroup

variable {R : Type} [CommRing R] {p h : ℕ} (G : PDivisibleGroup R p h)
  (S : Type) [CommRing S] [Algebra R S]

theorem ker_map_transition (v : ℕ) :
    RingHom.ker (Bialgebra.TensorProduct.map (BialgHom.id S S) (G.transition v)) =
      (RingHom.ker (G.transition v)).map
        (Algebra.TensorProduct.includeRight : G.level (v + 1) →ₐ[R] S ⊗[R] G.level (v + 1)) := by
  have hker : RingHom.ker (Algebra.TensorProduct.map (AlgHom.id R S) (G.transitionAlgHom v)) =
      (RingHom.ker (G.transition v)).map
        (Algebra.TensorProduct.includeRight : G.level (v + 1) →ₐ[R] S ⊗[R] G.level (v + 1)) :=
    Algebra.TensorProduct.lTensor_ker (A := S) (G.transitionAlgHom v) (G.transition_surjective v)
  rw [← hker]
  ext x
  rw [RingHom.mem_ker, RingHom.mem_ker]
  have hmaps : Bialgebra.TensorProduct.map (BialgHom.id S S) (G.transition v) x =
      Algebra.TensorProduct.map (AlgHom.id R S) (G.transitionAlgHom v) x := by
    induction x using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | tmul s a => rfl
    | add x y hx hy => rw [map_add, map_add, hx, hy]
  rw [hmaps]

variable [Nontrivial S]

def baseChange : PDivisibleGroup S p h where
  level v := S ⊗[R] G.level v
  transition v := Bialgebra.TensorProduct.map (BialgHom.id S S) (G.transition v)
  transition_surjective v :=
    Algebra.TensorProduct.map_surjective (AlgHom.id S S) (G.transitionAlgHom v)
      Function.surjective_id (G.transition_surjective v)
  finrank_level v := by
    haveI : Nontrivial R := (algebraMap R S).domain_nontrivial
    rw [Module.finrank_baseChange, G.finrank_level]
  ker_transition v := by
    rw [ker_map_transition, G.ker_transition, Hopf.torsionIdeal_baseChange]

@[simp] theorem baseChange_level (v : ℕ) : (G.baseChange S).level v = (S ⊗[R] G.level v) := rfl

@[simp] theorem baseChange_transition_tmul (v : ℕ) (s : S) (a : G.level (v + 1)) :
    (G.baseChange S).transition v (s ⊗ₜ[R] a) = s ⊗ₜ[R] G.transition v a := rfl

omit [Nontrivial S] in
theorem augIdeal_le_comap_includeRight (v : ℕ) :
    G.augIdeal v ≤ (Hopf.augIdeal S (S ⊗[R] G.level v)).comap
      (Algebra.TensorProduct.includeRight : G.level v →ₐ[R] S ⊗[R] G.level v) := by
  rw [Hopf.augIdeal_baseChange R S (G.level v)]
  exact Ideal.le_comap_map

omit [Nontrivial S] in

def cotangentToBaseChange (v : ℕ) :
    G.Cotangent v →ₗ[R] (Hopf.augIdeal S (S ⊗[R] G.level v)).Cotangent :=
  Ideal.mapCotangent (G.augIdeal v) (Hopf.augIdeal S (S ⊗[R] G.level v))
    (Algebra.TensorProduct.includeRight : G.level v →ₐ[R] S ⊗[R] G.level v)
    (G.augIdeal_le_comap_includeRight S v)

omit [Nontrivial S] in
@[simp] theorem cotangentToBaseChange_toCotangent (v : ℕ) (x : G.augIdeal v) :
    G.cotangentToBaseChange S v ((G.augIdeal v).toCotangent x) =
      (Hopf.augIdeal S (S ⊗[R] G.level v)).toCotangent
        ⟨(1 : S) ⊗ₜ[R] (x : G.level v), G.augIdeal_le_comap_includeRight S v x.2⟩ := rfl

omit [Nontrivial S] in

def cotangentBaseChange (v : ℕ) :
    S ⊗[R] G.Cotangent v →ₗ[S] (Hopf.augIdeal S (S ⊗[R] G.level v)).Cotangent :=
  (G.cotangentToBaseChange S v).liftBaseChange S

omit [Nontrivial S] in
@[simp] theorem cotangentBaseChange_tmul (v : ℕ) (s : S) (y : G.Cotangent v) :
    G.cotangentBaseChange S v (s ⊗ₜ[R] y) = s • G.cotangentToBaseChange S v y := by
  rw [cotangentBaseChange, LinearMap.liftBaseChange_tmul]

end PDivisibleGroup

end
