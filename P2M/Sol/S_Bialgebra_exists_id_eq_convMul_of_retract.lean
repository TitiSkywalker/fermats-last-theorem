import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Bialgebra.Equiv
import P2M.Util
import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent

namespace P2MW.S_Bialgebra_exists_id_eq_convMul_of_retract

set_option autoImplicit false

open scoped TensorProduct

universe u v

theorem solution
    {k : Type u} [CommRing k] {D : Type v} [CommRing D] [Bialgebra k D] [Coalgebra.IsCocomm k D]
    {X : Type v} [CommRing X] [Bialgebra k X] [Coalgebra.IsCocomm k X]
    (r : D →ₐc[k] X) (j : X →ₐc[k] D) (hrj : r.comp j = BialgHom.id k X)
    (e : D →ₗ[k] D) (hrej : (r : D →ₗ[k] X) ∘ₗ e ∘ₗ (j : X →ₗ[k] D) = LinearMap.id)
    (FD : D →ₐ[k] D) (FX : X →ₐ[k] X) (hF : (r : D →ₐ[k] X).comp FD = FX.comp (r : D →ₐ[k] X))
    (VD : D →ₗc[k] D) (VX : X →ₗc[k] X) (hV : (VD : D →ₗ[k] D) ∘ₗ (j : X →ₗ[k] D) = (j : X →ₗ[k] D) ∘ₗ (VX : X →ₗ[k] X))
    (a b : D →ₐc[k] D)
    (he : e = (WithConv.toConv (FD.toLinearMap ∘ₗ (a : D →ₗ[k] D)) *
        WithConv.toConv ((b : D →ₗ[k] D) ∘ₗ (VD : D →ₗ[k] D))).ofConv) :
    ∃ a' b' : X →ₐc[k] X,
      a' = (r.comp a).comp j ∧ b' = (r.comp b).comp j ∧
      (LinearMap.id : X →ₗ[k] X) =
        (WithConv.toConv (FX.toLinearMap ∘ₗ (a' : X →ₗ[k] X)) *
          WithConv.toConv ((b' : X →ₗ[k] X) ∘ₗ (VX : X →ₗ[k] X))).ofConv := by
  refine ⟨(r.comp a).comp j, (r.comp b).comp j, rfl, rfl, ?_⟩
  subst he

  set f : WithConv (D →ₗ[k] D) := WithConv.toConv (FD.toLinearMap ∘ₗ (a : D →ₗ[k] D)) with hf
  set g : WithConv (D →ₗ[k] D) := WithConv.toConv ((b : D →ₗ[k] D) ∘ₗ (VD : D →ₗ[k] D)) with hg

  have hr : (r : D →ₐ[k] X).toLinearMap = (r : D →ₗ[k] X) := rfl
  have hj : (j : X →ₗc[k] D).toLinearMap = (j : X →ₗ[k] D) := rfl
  have hFD : FD.toLinearMap = (FD : D →ₗ[k] D) := rfl

  have h1 : (LinearMap.id : X →ₗ[k] X) = ((r : D →ₗ[k] X) ∘ₗ (f * g).ofConv) ∘ₗ (j : X →ₗ[k] D) := by
    rw [LinearMap.comp_assoc]; exact hrej.symm

  have h2 := LinearMap.algHom_comp_convMul_distrib (r : D →ₐ[k] X) f g
  rw [hr] at h2
  rw [h2] at h1

  have h3 := LinearMap.convMul_comp_coalgHom_distrib
    (WithConv.toConv ((r : D →ₗ[k] X) ∘ₗ f.ofConv)) (WithConv.toConv ((r : D →ₗ[k] X) ∘ₗ g.ofConv))
    (j : X →ₗc[k] D)
  rw [hj] at h3
  rw [h3] at h1

  have hF' : (r : D →ₗ[k] X) ∘ₗ FD.toLinearMap = FX.toLinearMap ∘ₗ (r : D →ₗ[k] X) := by
    have := congrArg AlgHom.toLinearMap hF
    rw [AlgHom.comp_toLinearMap, AlgHom.comp_toLinearMap, hr] at this
    exact this
  have e1 : (WithConv.toConv ((r : D →ₗ[k] X) ∘ₗ f.ofConv)).ofConv ∘ₗ (j : X →ₗ[k] D)
      = FX.toLinearMap ∘ₗ (((r.comp a).comp j : X →ₐc[k] X) : X →ₗ[k] X) := by
    show ((r : D →ₗ[k] X) ∘ₗ (FD.toLinearMap ∘ₗ (a : D →ₗ[k] D))) ∘ₗ (j : X →ₗ[k] D) = _
    rw [← LinearMap.comp_assoc (a : D →ₗ[k] D) FD.toLinearMap (r : D →ₗ[k] X), hF']
    rfl
  have e2 : (WithConv.toConv ((r : D →ₗ[k] X) ∘ₗ g.ofConv)).ofConv ∘ₗ (j : X →ₗ[k] D)
      = (((r.comp b).comp j : X →ₐc[k] X) : X →ₗ[k] X) ∘ₗ (VX : X →ₗ[k] X) := by
    show ((r : D →ₗ[k] X) ∘ₗ ((b : D →ₗ[k] D) ∘ₗ (VD : D →ₗ[k] D))) ∘ₗ (j : X →ₗ[k] D) = _
    rw [LinearMap.comp_assoc, LinearMap.comp_assoc, hV]
    rfl
  rw [e1, e2] at h1
  exact h1

end S_Bialgebra_exists_id_eq_convMul_of_retract
end P2MW

-- merged from Theorems/Thm_Bialgebra_exists_id_eq_convMul_of_retract.lean
section
set_option autoImplicit false

open scoped TensorProduct

universe u v

theorem Bialgebra.exists_id_eq_convMul_of_retract
    {k : Type u} [CommRing k] {D : Type v} [CommRing D] [Bialgebra k D] [Coalgebra.IsCocomm k D]
    {X : Type v} [CommRing X] [Bialgebra k X] [Coalgebra.IsCocomm k X]
    (r : D →ₐc[k] X) (j : X →ₐc[k] D) (hrj : r.comp j = BialgHom.id k X)
    (e : D →ₗ[k] D) (hrej : (r : D →ₗ[k] X) ∘ₗ e ∘ₗ (j : X →ₗ[k] D) = LinearMap.id)
    (FD : D →ₐ[k] D) (FX : X →ₐ[k] X) (hF : (r : D →ₐ[k] X).comp FD = FX.comp (r : D →ₐ[k] X))
    (VD : D →ₗc[k] D) (VX : X →ₗc[k] X) (hV : (VD : D →ₗ[k] D) ∘ₗ (j : X →ₗ[k] D) = (j : X →ₗ[k] D) ∘ₗ (VX : X →ₗ[k] X))
    (a b : D →ₐc[k] D)
    (he : e = (WithConv.toConv (FD.toLinearMap ∘ₗ (a : D →ₗ[k] D)) *
        WithConv.toConv ((b : D →ₗ[k] D) ∘ₗ (VD : D →ₗ[k] D))).ofConv) :
    ∃ a' b' : X →ₐc[k] X,
      a' = (r.comp a).comp j ∧ b' = (r.comp b).comp j ∧
      (LinearMap.id : X →ₗ[k] X) =
        (WithConv.toConv (FX.toLinearMap ∘ₗ (a' : X →ₗ[k] X)) *
          WithConv.toConv ((b' : X →ₗ[k] X) ∘ₗ (VX : X →ₗ[k] X))).ofConv := by p2m_exact_reverting @_root_.P2MW.S_Bialgebra_exists_id_eq_convMul_of_retract.solution

end
