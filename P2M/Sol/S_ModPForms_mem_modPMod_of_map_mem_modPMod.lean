import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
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
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_CuspForm_ModPForms
import P2M.Util
namespace P2MW.S_ModPForms_mem_modPMod_of_map_mem_modPMod

set_option autoImplicit false

namespace FltWs24
namespace Descent

variable {K L : Type} [Field K] [Field L]

noncomputable def coeffwise (r : L →+ K) (φ : PowerSeries L) : PowerSeries K :=
  PowerSeries.mk fun n => r (PowerSeries.coeff n φ)

@[scoped simp] theorem coeff_coeffwise (r : L →+ K) (φ : PowerSeries L) (n : ℕ) :
    PowerSeries.coeff n (coeffwise r φ) = r (PowerSeries.coeff n φ) := by
  rw [coeffwise, PowerSeries.coeff_mk]

theorem coeffwise_add (r : L →+ K) (φ ψ : PowerSeries L) :
    coeffwise r (φ + ψ) = coeffwise r φ + coeffwise r ψ := by
  ext n; simp

theorem coeffwise_zero (r : L →+ K) : coeffwise r (0 : PowerSeries L) = 0 := by
  ext n; simp

end FltWs24.Descent
p2m_reactivate "P2MW.S_ModPForms_mem_modPMod_of_map_mem_modPMod.FltWs24 P2MW.S_ModPForms_mem_modPMod_of_map_mem_modPMod.FltWs24.Descent"
p2m_reactivate "P2MW.S_ModPForms_mem_modPMod_of_map_mem_modPMod.FltWs24"

open FltWs24.Descent in
theorem solution
    (N : ℕ) (k : ℤ) (K L : Type) [Field K] [Field L] (i : K →+* L)
    (ψ : PowerSeries K) (h : PowerSeries.map i ψ ∈ ModPForms.modPMod N k L) :
    ψ ∈ ModPForms.modPMod N k K := by

  letI : Algebra K L := i.toAlgebra
  have hi : ∀ c : K, algebraMap K L c = i c := fun _ => rfl
  obtain ⟨r, hr⟩ := LinearMap.exists_leftInverse_of_injective (Algebra.linearMap K L)
    (LinearMap.ker_eq_bot.mpr (by
      intro a b hab
      exact i.injective hab))
  have hri : ∀ c : K, r (i c) = c := fun c => by
    have := LinearMap.congr_fun hr c
    simpa [hi] using this

  have hRmap : ∀ (μ : L) (v : PowerSeries K), coeffwise r.toAddMonoidHom (μ • PowerSeries.map i v) = r μ • v := by
    intro μ v
    ext n
    rw [coeff_coeffwise, LinearMap.toAddMonoidHom_coe, map_smul, PowerSeries.coeff_map, smul_eq_mul, map_smul, smul_eq_mul,
      show μ * i (PowerSeries.coeff n v) = (PowerSeries.coeff n v) • μ by
        rw [Algebra.smul_def, hi, mul_comm],
      map_smul, smul_eq_mul, mul_comm]

  have key : ∀ φ ∈ ModPForms.modPMod N k L, ∀ μ : L, coeffwise r.toAddMonoidHom (μ • φ) ∈ ModPForms.modPMod N k K := by
    intro φ hφ
    unfold ModPForms.modPMod at hφ ⊢
    induction hφ using Submodule.span_induction with
    | mem x hx =>
      intro μ
      obtain ⟨f, a, ha, rfl⟩ := hx
      have hv : (PowerSeries.mk fun n => ((a n : ℤ) : L)) =
          PowerSeries.map i (PowerSeries.mk fun n => ((a n : ℤ) : K)) := by
        ext n
        rw [PowerSeries.coeff_map, PowerSeries.coeff_mk, PowerSeries.coeff_mk, map_intCast]
      rw [hv, hRmap]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨f, a, ha, rfl⟩)
    | zero => intro μ; rw [smul_zero, coeffwise_zero]; exact Submodule.zero_mem _
    | add x y _ _ hx hy =>
      intro μ
      rw [smul_add, coeffwise_add]
      exact Submodule.add_mem _ (hx μ) (hy μ)
    | smul ν x _ hx => intro μ; rw [smul_smul]; exact hx (μ * ν)

  have h1 := key _ h 1
  rw [one_smul] at h1
  have hRψ : coeffwise r.toAddMonoidHom (PowerSeries.map i ψ) = ψ := by
    ext n
    rw [coeff_coeffwise, LinearMap.toAddMonoidHom_coe, PowerSeries.coeff_map, hri]
  rwa [hRψ] at h1
