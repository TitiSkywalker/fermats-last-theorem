import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Category.Quiv
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Hom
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.PathCategory.MorphismProperty
import Mathlib.CategoryTheory.Preadditive.Projective.Preserves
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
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

namespace P2MW.S_Rep_exists_monoidHom_subgroupOf_conj_smul_and_hom_res_apply

set_option autoImplicit false
open CategoryTheory
open scoped Pointwise

namespace Rep
p2m_export "Rep" "subtype ofHom of res ρ"
namespace ConjData
p2m_open "Rep"

open scoped Pointwise

variable {k G : Type} [CommRing k] [Group G] (A : Rep.{0} k G) (H D : Subgroup G) (g : G)

lemma mem_H (x : ↥((MulAut.conj g • H).subgroupOf D)) : g⁻¹ * ((x : ↥D) : G) * g ∈ H := by
  have hx := x.2
  rw [Subgroup.mem_subgroupOf, Subgroup.mem_pointwise_smul_iff_inv_smul_mem, MulAut.smul_def, MulAut.conj_inv_apply] at hx
  exact hx

private def _root_.Rep.ConjData.conj : ↥((MulAut.conj g • H).subgroupOf D) →* ↥H where
  toFun x := ⟨g⁻¹ * ((x : ↥D) : G) * g, mem_H H D g x⟩
  map_one' := Subtype.ext (by change g⁻¹ * ((1 : ↥D) : G) * g = 1; rw [Subgroup.coe_one]; group)
  map_mul' x y := Subtype.ext (by
    change g⁻¹ * ((x * y : ↥D) : G) * g = (g⁻¹ * ((x : ↥D) : G) * g) * (g⁻¹ * ((y : ↥D) : G) * g)
    rw [Subgroup.coe_mul]; group)

p2m_export "Rep.ConjData" "conj"
lemma coe_conj (x : ↥((MulAut.conj g • H).subgroupOf D)) : ((conj H D g x : ↥H) : G) = g⁻¹ * ((x : ↥D) : G) * g := rfl

noncomputable def T : Rep.res (conj H D g) (Rep.res H.subtype A) ⟶ Rep.res ((MulAut.conj g • H).subgroupOf D).subtype (Rep.res D.subtype A) :=
  Rep.ofHom ⟨A.ρ g, fun x => LinearMap.ext fun a => by
    change A.ρ g (A.ρ ((conj H D g x : ↥H) : G) a) = A.ρ ((x : ↥D) : G) (A.ρ g a)
    rw [coe_conj, ← Module.End.mul_apply, ← map_mul, ← Module.End.mul_apply, ← map_mul]
    congr 1
    group⟩

end Rep.ConjData

theorem solution
    {k G : Type} [CommRing k] [Group G] (A : Rep.{0} k G) (H D : Subgroup G) (g : G) :
    ∃ (c : ↥((MulAut.conj g • H).subgroupOf D) →* ↥H)
      (T : Rep.res c (Rep.res H.subtype A) ⟶ Rep.res ((MulAut.conj g • H).subgroupOf D).subtype (Rep.res D.subtype A)),
      (∀ x : ↥((MulAut.conj g • H).subgroupOf D), ((c x : ↥H) : G) = g⁻¹ * ((x : ↥D) : G) * g) ∧
      (∀ a : A, T.hom a = A.ρ g a) :=
  ⟨Rep.ConjData.conj H D g, Rep.ConjData.T A H D g, fun x => rfl, fun a => rfl⟩

end S_Rep_exists_monoidHom_subgroupOf_conj_smul_and_hom_res_apply
end P2MW

-- merged from Theorems/Thm_Rep_exists_monoidHom_subgroupOf_conj_smul_and_hom_res_apply.lean
section
set_option autoImplicit false
open CategoryTheory
open scoped Pointwise

theorem Rep.exists_monoidHom_subgroupOf_conj_smul_and_hom_res_apply
    {k G : Type} [CommRing k] [Group G] (A : Rep.{0} k G) (H D : Subgroup G) (g : G) :
    ∃ (c : ↥((MulAut.conj g • H).subgroupOf D) →* ↥H)
      (T : Rep.res c (Rep.res H.subtype A) ⟶ Rep.res ((MulAut.conj g • H).subgroupOf D).subtype (Rep.res D.subtype A)),
      (∀ x : ↥((MulAut.conj g • H).subgroupOf D), ((c x : ↥H) : G) = g⁻¹ * ((x : ↥D) : G) * g) ∧
      (∀ a : A, T.hom a = A.ρ g a) := by p2m_exact_reverting @_root_.P2MW.S_Rep_exists_monoidHom_subgroupOf_conj_smul_and_hom_res_apply.solution

end
