import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Flat.Equalizer
import Mathlib.RingTheory.Frobenius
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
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
import Mathlib.CategoryTheory.Monoidal.Types.Basic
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_TensorProduct_injective_map_fixedPoints_val_and_range_eq_of_flat

set_option autoImplicit false

open TensorProduct

theorem solution
    (B A T : Type*) [CommRing B] [CommRing A] [Algebra B A] [CommRing T] [Algebra B T]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G A] [SMulCommClass G B A] [Module.Flat B T] :
    Function.Injective (Algebra.TensorProduct.map (AlgHom.id T T) (FixedPoints.subalgebra B A G).val) ∧
    Set.range (Algebra.TensorProduct.map (AlgHom.id T T) (FixedPoints.subalgebra B A G).val) =
      {x : T ⊗[B] A | ∀ g : G,
        Algebra.TensorProduct.map (AlgHom.id T T) (MulSemiringAction.toAlgHom B A g) x = x} := by
  classical
  haveI : Fintype G := Fintype.ofFinite G

  let act : A →ₐ[B] (G → A) := Pi.algHom B (fun _ : G => A) (fun g => MulSemiringAction.toAlgHom B A g)
  let diag : A →ₐ[B] (G → A) := Pi.algHom B (fun _ : G => A) (fun _ => AlgHom.id B A)
  have heq : FixedPoints.subalgebra B A G = AlgHom.equalizer act diag := by
    ext a
    simp only [AlgHom.mem_equalizer, act, diag, Pi.algHom_apply, MulSemiringAction.toAlgHom_apply,
      AlgHom.id_apply, funext_iff]
    rfl
  rw [heq]

  let e := AlgHom.tensorEqualizerEquiv T T act diag
  have hfac : ∀ x, Algebra.TensorProduct.map (AlgHom.id T T) (AlgHom.equalizer act diag).val x = (e x : T ⊗[B] (A)) := by
    intro x
    rw [AlgHom.tensorEqualizerEquiv_apply, AlgHom.coe_tensorEqualizer]

  let p := Algebra.TensorProduct.piRight B T T (fun _ : G => A)
  have h1 : ∀ (x : T ⊗[B] A) (g : G), p (Algebra.TensorProduct.map (AlgHom.id T T) act x) g =
      Algebra.TensorProduct.map (AlgHom.id T T) (MulSemiringAction.toAlgHom B A g) x := by
    intro x g
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul t a => simp [p, act, Algebra.TensorProduct.piRight_tmul]
    | add x y hx hy => simp only [map_add, Pi.add_apply, hx, hy]
  have h2 : ∀ (x : T ⊗[B] A) (g : G), p (Algebra.TensorProduct.map (AlgHom.id T T) diag x) g = x := by
    intro x g
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul t a => simp [p, diag, Algebra.TensorProduct.piRight_tmul]
    | add x y hx hy => simp only [map_add, Pi.add_apply, hx, hy]
  have key : ∀ x : T ⊗[B] A,
      x ∈ AlgHom.equalizer (Algebra.TensorProduct.map (AlgHom.id T T) act)
        (Algebra.TensorProduct.map (AlgHom.id T T) diag) ↔
      ∀ g : G, Algebra.TensorProduct.map (AlgHom.id T T) (MulSemiringAction.toAlgHom B A g) x = x := by
    intro x
    rw [AlgHom.mem_equalizer, ← p.injective.eq_iff, funext_iff]
    exact forall_congr' fun g => by rw [h1, h2]
  refine ⟨?_, ?_⟩
  · intro x y hxy
    rw [hfac, hfac] at hxy
    exact e.injective (Subtype.ext hxy)
  · ext z
    simp only [Set.mem_range, Set.mem_setOf_eq]
    constructor
    · rintro ⟨x, rfl⟩
      rw [hfac]
      exact (key _).1 (e x).2
    · intro hz
      refine ⟨e.symm ⟨z, (key z).2 hz⟩, ?_⟩
      rw [hfac, AlgEquiv.apply_symm_apply]

end S_Algebra_TensorProduct_injective_map_fixedPoints_val_and_range_eq_of_flat
end P2MW

-- merged from Theorems/Thm_Algebra_TensorProduct_injective_map_fixedPoints_val_and_range_eq_of_flat.lean
section
set_option autoImplicit false

open TensorProduct

theorem Algebra.TensorProduct.injective_map_fixedPoints_val_and_range_eq_of_flat
    (B A T : Type*) [CommRing B] [CommRing A] [Algebra B A] [CommRing T] [Algebra B T]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G A] [SMulCommClass G B A] [Module.Flat B T] :
    Function.Injective (Algebra.TensorProduct.map (AlgHom.id T T) (FixedPoints.subalgebra B A G).val) ∧
    Set.range (Algebra.TensorProduct.map (AlgHom.id T T) (FixedPoints.subalgebra B A G).val) =
      {x : T ⊗[B] A | ∀ g : G,
        Algebra.TensorProduct.map (AlgHom.id T T) (MulSemiringAction.toAlgHom B A g) x = x} := by p2m_exact_reverting @_root_.P2MW.S_Algebra_TensorProduct_injective_map_fixedPoints_val_and_range_eq_of_flat.solution

end
