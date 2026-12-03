import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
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
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.FintypeCat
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_CommRingCat_isPushout_tensorProduct_tensorProduct

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits
open scoped TensorProduct

theorem solution
    (R : Type u) [CommRing R] (A B C : Type u) [CommRing A] [CommRing B] [CommRing C]
    [Algebra R A] [Algebra R B] [Algebra R C] :
    IsPushout
      (CommRingCat.ofHom (Algebra.TensorProduct.includeRight : B →ₐ[R] A ⊗[R] B).toRingHom)
      (CommRingCat.ofHom (Algebra.TensorProduct.includeLeft : B →ₐ[R] B ⊗[R] C).toRingHom)
      (CommRingCat.ofHom (Algebra.TensorProduct.map (AlgHom.id R A)
        (Algebra.TensorProduct.includeLeft : B →ₐ[R] B ⊗[R] C)).toRingHom)
      (CommRingCat.ofHom (Algebra.TensorProduct.includeRight : B ⊗[R] C →ₐ[R] A ⊗[R] (B ⊗[R] C)).toRingHom) := by
  classical
  letI : Algebra B (A ⊗[R] B) := Algebra.TensorProduct.rightAlgebra
  haveI : IsScalarTower R B (A ⊗[R] B) := Algebra.TensorProduct.right_isScalarTower

  have h0 := CommRingCat.isPushout_tensorProduct B (A ⊗[R] B) (B ⊗[R] C)

  let e1 : (A ⊗[R] B) ⊗[B] (B ⊗[R] C) ≃ₐ[B] (A ⊗[R] B) ⊗[R] C :=
    Algebra.TensorProduct.cancelBaseChange R B B (A ⊗[R] B) C
  let e2 : (A ⊗[R] B) ⊗[R] C ≃ₐ[R] A ⊗[R] (B ⊗[R] C) := Algebra.TensorProduct.assoc R R R A B C
  let e : (A ⊗[R] B) ⊗[B] (B ⊗[R] C) ≃+* A ⊗[R] (B ⊗[R] C) := e1.toRingEquiv.trans e2.toRingEquiv
  have he_left : ∀ (a : A) (b : B), e ((a ⊗ₜ[R] b) ⊗ₜ[B] (1 : B ⊗[R] C)) = a ⊗ₜ[R] (b ⊗ₜ[R] (1 : C)) := by
    intro a b
    show e2 (e1 ((a ⊗ₜ[R] b) ⊗ₜ[B] (1 : B ⊗[R] C))) = _
    rw [Algebra.TensorProduct.one_def, Algebra.TensorProduct.cancelBaseChange_tmul, one_smul, Algebra.TensorProduct.assoc_tmul]
  have he_right : ∀ (b : B) (c : C), e ((1 : A ⊗[R] B) ⊗ₜ[B] (b ⊗ₜ[R] c)) = (1 : A) ⊗ₜ[R] (b ⊗ₜ[R] c) := by
    intro b c
    show e2 (e1 ((1 : A ⊗[R] B) ⊗ₜ[B] (b ⊗ₜ[R] c))) = _
    rw [Algebra.TensorProduct.cancelBaseChange_tmul, Algebra.smul_def, mul_one,
      show algebraMap B (A ⊗[R] B) b = (1 : A) ⊗ₜ[R] b from rfl, Algebra.TensorProduct.assoc_tmul]
  refine IsPushout.of_iso h0 (Iso.refl _) (Iso.refl _) (Iso.refl _) e.toCommRingCatIso ?_ ?_ ?_ ?_
  · simp only [Iso.refl_hom, Category.comp_id, Category.id_comp]
  · simp only [Iso.refl_hom, Category.comp_id, Category.id_comp]
    refine CommRingCat.hom_ext (RingHom.ext fun b => ?_)
    show algebraMap B (B ⊗[R] C) b = b ⊗ₜ[R] (1 : C)
    rfl
  · simp only [Iso.refl_hom, Category.id_comp]
    refine CommRingCat.hom_ext (RingHom.ext fun x => ?_)
    show e (Algebra.TensorProduct.includeLeftRingHom x) = Algebra.TensorProduct.map (AlgHom.id R A) Algebra.TensorProduct.includeLeft x
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul a b =>
      rw [Algebra.TensorProduct.map_tmul, AlgHom.id_apply, Algebra.TensorProduct.includeLeft_apply]
      exact he_left a b
    | add x y hx hy =>
      rw [(Algebra.TensorProduct.includeLeftRingHom).map_add, e.map_add, hx, hy]
      exact (map_add (Algebra.TensorProduct.map (AlgHom.id R A) Algebra.TensorProduct.includeLeft) x y).symm
  · simp only [Iso.refl_hom, Category.id_comp]
    refine CommRingCat.hom_ext (RingHom.ext fun x => ?_)
    show e (Algebra.TensorProduct.includeRight x) = Algebra.TensorProduct.includeRight x
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul b c =>
      rw [Algebra.TensorProduct.includeRight_apply, Algebra.TensorProduct.includeRight_apply]
      exact he_right b c
    | add x y hx hy =>
      rw [map_add (Algebra.TensorProduct.includeRight (R := B) (A := A ⊗[R] B) (B := B ⊗[R] C)) x y, e.map_add, hx, hy,
        map_add (Algebra.TensorProduct.includeRight (R := R) (A := A) (B := B ⊗[R] C)) x y]

end S_CommRingCat_isPushout_tensorProduct_tensorProduct
end P2MW

-- merged from Theorems/Thm_CommRingCat_isPushout_tensorProduct_tensorProduct.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits
open scoped TensorProduct

theorem CommRingCat.isPushout_tensorProduct_tensorProduct
    (R : Type u) [CommRing R] (A B C : Type u) [CommRing A] [CommRing B] [CommRing C]
    [Algebra R A] [Algebra R B] [Algebra R C] :
    IsPushout
      (CommRingCat.ofHom (Algebra.TensorProduct.includeRight : B →ₐ[R] A ⊗[R] B).toRingHom)
      (CommRingCat.ofHom (Algebra.TensorProduct.includeLeft : B →ₐ[R] B ⊗[R] C).toRingHom)
      (CommRingCat.ofHom (Algebra.TensorProduct.map (AlgHom.id R A)
        (Algebra.TensorProduct.includeLeft : B →ₐ[R] B ⊗[R] C)).toRingHom)
      (CommRingCat.ofHom (Algebra.TensorProduct.includeRight : B ⊗[R] C →ₐ[R] A ⊗[R] (B ⊗[R] C)).toRingHom) := by p2m_exact_reverting @_root_.P2MW.S_CommRingCat_isPushout_tensorProduct_tensorProduct.solution

end
