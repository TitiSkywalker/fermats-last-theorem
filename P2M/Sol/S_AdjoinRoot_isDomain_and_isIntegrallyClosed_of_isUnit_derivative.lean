import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AdjoinRoot_isDomain_and_isIntegrallyClosed_of_isUnit_derivative

set_option autoImplicit false

universe u

open Polynomial

namespace NormalAdjoinRoot

variable {R : Type u} [CommRing R] [IsDomain R] [IsIntegrallyClosed R]

theorem irreducible_map (f : R[X]) (hfm : f.Monic) (hfi : Irreducible f) :
    Irreducible (f.map (algebraMap R (FractionRing R))) :=
  (Polynomial.Monic.irreducible_iff_irreducible_map_fraction_map hfm).mp hfi

theorem dvd_of_map_dvd (f : R[X]) (hfm : f.Monic) (p : R[X])
    (h : f.map (algebraMap R (FractionRing R)) ∣ p.map (algebraMap R (FractionRing R))) :
    f ∣ p := by
  have hfKm : (f.map (algebraMap R (FractionRing R))).Monic := hfm.map _
  rw [← modByMonic_eq_zero_iff_dvd hfm]
  have h1 : (p %ₘ f).map (algebraMap R (FractionRing R)) = 0 := by
    rw [Polynomial.map_modByMonic _ hfm, (modByMonic_eq_zero_iff_dvd hfKm).mpr h]
  exact (Polynomial.map_injective _ (IsFractionRing.injective R (FractionRing R))) (by rw [h1, Polynomial.map_zero])

end NormalAdjoinRoot

open NormalAdjoinRoot in
theorem solution
    (R : Type u) [CommRing R] [IsDomain R] [IsIntegrallyClosed R]
    (f : R[X]) (hfm : f.Monic) (hfi : Irreducible f)
    (hu : IsUnit (AdjoinRoot.mk f (derivative f))) :
    IsDomain (AdjoinRoot f) ∧ IsIntegrallyClosed (AdjoinRoot f) := by
  classical

  haveI hfact : Fact (Irreducible (f.map (algebraMap R (FractionRing R)))) := ⟨irreducible_map f hfm hfi⟩
  have hfK0 : f.map (algebraMap R (FractionRing R)) ≠ 0 := hfact.out.ne_zero

  have hev : Polynomial.eval₂ ((AdjoinRoot.of (f.map (algebraMap R (FractionRing R)))).comp (algebraMap R (FractionRing R)))
      (AdjoinRoot.root (f.map (algebraMap R (FractionRing R)))) f = 0 := by
    rw [← Polynomial.eval₂_map, AdjoinRoot.eval₂_root]
  let j : AdjoinRoot f →+* AdjoinRoot (f.map (algebraMap R (FractionRing R))) := AdjoinRoot.lift _ _ hev
  have hj_mk : ∀ p : R[X], j (AdjoinRoot.mk f p) =
      AdjoinRoot.mk (f.map (algebraMap R (FractionRing R))) (p.map (algebraMap R (FractionRing R))) := fun p => by
    show AdjoinRoot.lift _ _ hev (AdjoinRoot.mk f p) = _
    rw [AdjoinRoot.lift_mk, ← Polynomial.eval₂_map, ← AdjoinRoot.aeval_eq, ← AdjoinRoot.algebraMap_eq,
      Polynomial.aeval_def]
  have hj_inj : Function.Injective j := by
    rw [injective_iff_map_eq_zero]
    intro w hw
    obtain ⟨p, rfl⟩ := AdjoinRoot.mk_surjective w
    rw [hj_mk, AdjoinRoot.mk_eq_zero] at hw
    exact AdjoinRoot.mk_eq_zero.mpr (dvd_of_map_dvd f hfm p hw)
  haveI hdom : IsDomain (AdjoinRoot f) := Function.Injective.isDomain j hj_inj
  refine ⟨hdom, ?_⟩

  have hj_of : ∀ r : R, j (algebraMap R (AdjoinRoot f) r) = algebraMap R (AdjoinRoot (f.map (algebraMap R (FractionRing R)))) r :=
    fun r => by
      show AdjoinRoot.lift _ _ hev (algebraMap R (AdjoinRoot f) r) = _
      rw [AdjoinRoot.algebraMap_eq, AdjoinRoot.lift_of]
      rfl
  let jA : AdjoinRoot f →ₐ[R] AdjoinRoot (f.map (algebraMap R (FractionRing R))) := { j with commutes' := hj_of }
  have hjA : ∀ w, jA w = j w := fun _ => rfl
  have hj_root : j (AdjoinRoot.root f) = AdjoinRoot.root (f.map (algebraMap R (FractionRing R))) := by
    show AdjoinRoot.lift _ _ hev (AdjoinRoot.root f) = _
    rw [AdjoinRoot.lift_root]

  letI algWL : Algebra (AdjoinRoot f) (AdjoinRoot (f.map (algebraMap R (FractionRing R)))) := j.toAlgebra
  haveI : IsScalarTower R (AdjoinRoot f) (AdjoinRoot (f.map (algebraMap R (FractionRing R)))) :=
    IsScalarTower.of_algebraMap_eq fun r => (hj_of r).symm
  haveI : Module.Finite R (AdjoinRoot f) := (AdjoinRoot.powerBasis' hfm).finite

  have hR0 : ∀ b : R, b ∈ nonZeroDivisors R → algebraMap R (AdjoinRoot f) b ∈ nonZeroDivisors (AdjoinRoot f) := by
    intro b hb
    refine mem_nonZeroDivisors_of_ne_zero fun h0 => nonZeroDivisors.ne_zero hb ?_
    have : j (algebraMap R (AdjoinRoot f) b) = 0 := by rw [h0, map_zero]
    rw [hj_of, IsScalarTower.algebraMap_apply R (FractionRing R) (AdjoinRoot (f.map (algebraMap R (FractionRing R)))),
      AdjoinRoot.algebraMap_eq] at this
    have h1 : algebraMap R (FractionRing R) b = 0 :=
      (AdjoinRoot.of (f.map (algebraMap R (FractionRing R)))).injective (by rw [this, map_zero])
    exact (IsFractionRing.injective R (FractionRing R)) (by rw [h1, map_zero])
  haveI hfrac : IsFractionRing (AdjoinRoot f) (AdjoinRoot (f.map (algebraMap R (FractionRing R)))) := by
    refine ⟨fun s => ?_, fun z => ?_, fun {a b} h => ⟨1, by rw [hj_inj h]⟩⟩
    · exact isUnit_iff_ne_zero.mpr fun h0 => nonZeroDivisors.ne_zero s.2 (hj_inj ((h0.trans (map_zero j).symm : j s.1 = j 0)))
    · obtain ⟨q, rfl⟩ := AdjoinRoot.mk_surjective z
      obtain ⟨b, hb, hbq⟩ := IsLocalization.integerNormalization_spec (nonZeroDivisors R) q
      refine ⟨(AdjoinRoot.mk f (IsLocalization.integerNormalization (nonZeroDivisors R) q),
        ⟨algebraMap R (AdjoinRoot f) b, hR0 b hb⟩), ?_⟩
      show AdjoinRoot.mk _ q * j (algebraMap R (AdjoinRoot f) b) = j (AdjoinRoot.mk f _)
      rw [hj_mk, hbq, hj_of, Algebra.smul_def, map_mul, Polynomial.algebraMap_apply, AdjoinRoot.mk_C,
        IsScalarTower.algebraMap_apply R (FractionRing R) (AdjoinRoot (f.map (algebraMap R (FractionRing R)))),
        AdjoinRoot.algebraMap_eq, mul_comm]

  let pb : PowerBasis (FractionRing R) (AdjoinRoot (f.map (algebraMap R (FractionRing R)))) := AdjoinRoot.powerBasis hfK0
  haveI : FiniteDimensional (FractionRing R) (AdjoinRoot (f.map (algebraMap R (FractionRing R)))) := pb.finite
  have hy : IsIntegral R (AdjoinRoot.root (f.map (algebraMap R (FractionRing R)))) := by
    refine ⟨f, hfm, ?_⟩
    have := hev
    rwa [show ((AdjoinRoot.of (f.map (algebraMap R (FractionRing R)))).comp (algebraMap R (FractionRing R))) =
      algebraMap R (AdjoinRoot (f.map (algebraMap R (FractionRing R)))) from RingHom.ext fun _ => rfl] at this

  have hfKm : (f.map (algebraMap R (FractionRing R))).Monic := hfm.map _
  have hminK : minpoly (FractionRing R) pb.gen = f.map (algebraMap R (FractionRing R)) :=
    AdjoinRoot.minpoly_powerBasis_gen_of_monic hfKm
  have hgen : pb.gen = AdjoinRoot.root (f.map (algebraMap R (FractionRing R))) := AdjoinRoot.powerBasis_gen hfK0
  have hd0 : derivative (f.map (algebraMap R (FractionRing R))) ≠ 0 := by
    intro h0
    apply hu.ne_zero
    apply hj_inj
    rw [hj_mk, ← Polynomial.derivative_map, h0, map_zero, map_zero]
  have hsepK : (f.map (algebraMap R (FractionRing R))).Separable :=
    (Polynomial.separable_iff_derivative_ne_zero hfact.out).mpr hd0
  have hysep : IsSeparable (FractionRing R) pb.gen := by
    rw [IsSeparable, hminK]; exact hsepK
  haveI : Algebra.IsSeparable (FractionRing R) (AdjoinRoot (f.map (algebraMap R (FractionRing R)))) := by
    have htop : IntermediateField.adjoin (FractionRing R) {pb.gen} = ⊤ := by
      rw [hgen]; exact IntermediateField.adjoin_root_eq_top _
    haveI := (IntermediateField.isSeparable_adjoin_simple_iff_isSeparable (FractionRing R) _).mpr hysep
    exact AlgEquiv.Algebra.isSeparable ((IntermediateField.equivOfEq htop).trans IntermediateField.topEquiv)

  refine (isIntegrallyClosed_iff (AdjoinRoot (f.map (algebraMap R (FractionRing R))))).mpr fun {z} hz => ?_
  have hzR : IsIntegral R z := isIntegral_trans z hz
  have hy' : IsIntegral R pb.gen := by rw [hgen]; exact hy
  have hb : ∀ i, IsIntegral R (pb.basis i) := fun i => by rw [pb.coe_basis]; exact hy'.pow _
  have hspan := integralClosure_le_span_dualBasis (A := R) (K := FractionRing R) pb.basis hb
    (show z ∈ Subalgebra.toSubmodule (integralClosure R (AdjoinRoot (f.map (algebraMap R (FractionRing R))))) from hzR)
  rw [← Module.Basis.traceDual_def] at hspan
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun R).mp hspan
  set d := aeval pb.gen (derivative (minpoly (FractionRing R) pb.gen)) with hd
  have hdj : d = j (AdjoinRoot.mk f (derivative f)) := by
    rw [hd, hminK, Polynomial.derivative_map, hj_mk, hgen, AdjoinRoot.aeval_eq]
  have hd0' : d ≠ 0 := by
    rw [hdj]; exact fun h => hu.ne_zero (hj_inj (h.trans (map_zero j).symm))
  have hdz : d * z ∈ Algebra.adjoin R {pb.gen} := by
    rw [← hc, Finset.mul_sum]
    refine Subalgebra.sum_mem _ fun i _ => ?_
    rw [mul_smul_comm, Module.Basis.traceDual_powerBasis_eq pb i, mul_div_cancel₀ _ hd0',
      ← minpolyDiv_eq_of_isIntegrallyClosed (FractionRing R) hy']
    exact Subalgebra.smul_mem _ (coeff_minpolyDiv_mem_adjoin pb.gen i) _

  have hrange : Algebra.adjoin R {pb.gen} = jA.range := by
    rw [hgen, ← hj_root, ← hjA, ← AlgHom.map_adjoin_singleton, AdjoinRoot.adjoinRoot_eq_top, Algebra.map_top]
  rw [hrange] at hdz
  obtain ⟨w, hw⟩ := hdz
  have hw' : j w = d * z := hw
  refine ⟨↑hu.unit⁻¹ * w, ?_⟩
  show j (↑hu.unit⁻¹ * w) = z
  apply mul_left_cancel₀ hd0'
  calc d * j (↑hu.unit⁻¹ * w) = j (AdjoinRoot.mk f (derivative f) * (↑hu.unit⁻¹ * w)) := by rw [hdj, ← map_mul]
    _ = j w := by rw [← mul_assoc, IsUnit.mul_val_inv, one_mul]
    _ = d * z := hw'

end S_AdjoinRoot_isDomain_and_isIntegrallyClosed_of_isUnit_derivative
end P2MW

-- merged from Theorems/Thm_AdjoinRoot_isDomain_and_isIntegrallyClosed_of_isUnit_derivative.lean
section
set_option autoImplicit false

universe u

open Polynomial in

theorem AdjoinRoot.isDomain_and_isIntegrallyClosed_of_isUnit_derivative
    (R : Type u) [CommRing R] [IsDomain R] [IsIntegrallyClosed R]
    (f : R[X]) (hfm : f.Monic) (hfi : Irreducible f)
    (hu : IsUnit (AdjoinRoot.mk f (derivative f))) :
    IsDomain (AdjoinRoot f) ∧ IsIntegrallyClosed (AdjoinRoot f) := by p2m_exact_reverting @_root_.P2MW.S_AdjoinRoot_isDomain_and_isIntegrallyClosed_of_isUnit_derivative.solution

end
