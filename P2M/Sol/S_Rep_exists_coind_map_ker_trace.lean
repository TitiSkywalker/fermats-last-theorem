import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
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
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.GroupTheory.Commutator.Finite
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

namespace P2MW.S_Rep_exists_coind_map_ker_trace

set_option autoImplicit false
set_option maxHeartbeats 1600000

universe u

open CategoryTheory

namespace P2mS26R5b

open CategoryTheory

variable {k G : Type u} [CommRing k] [Group G] (U : Subgroup G)

noncomputable def post {X X' : Rep.{u} k G} (f : X ⟶ X') :
    Rep.coind U.subtype (Rep.res U.subtype X) ⟶ Rep.coind U.subtype (Rep.res U.subtype X') :=
  Rep.ofHom (LinearMap.intertwiningMap_of_isIntertwiningMap
    (Representation.coind U.subtype (Rep.res U.subtype X).ρ) (Representation.coind U.subtype (Rep.res U.subtype X').ρ)
    { toFun := fun y => ⟨fun g => f.hom ((y : G → X) g), fun u g => by
        show f.hom ((y : G → X) (U.subtype u * g)) = X'.ρ (U.subtype u) (f.hom ((y : G → X) g))
        rw [y.2 u g]
        exact Rep.hom_comm_apply f _ _⟩
      map_add' := fun y y' => Subtype.ext (funext fun g => by
        show f.hom ((y : G → X) g + (y' : G → X) g) = f.hom ((y : G → X) g) + f.hom ((y' : G → X) g)
        rw [map_add])
      map_smul' := fun c y => Subtype.ext (funext fun g => by
        show f.hom (c • (y : G → X) g) = c • f.hom ((y : G → X) g)
        rw [map_smul]) }
    (fun h y => rfl))

variable [U.FiniteIndex]

lemma trace_post {X X' : Rep.{u} k G} (f : X ⟶ X')
    (τ : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ X) (τ' : Rep.coind U.subtype (Rep.res U.subtype X') ⟶ X')
    (hτ : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X), τ.hom y = ∑ᶠ c : G ⧸ U, X.ρ c.out ((y : G → X) (c.out)⁻¹))
    (hτ' : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X'), τ'.hom y = ∑ᶠ c : G ⧸ U, X'.ρ c.out ((y : G → X') (c.out)⁻¹))
    (Yf : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ Rep.coind U.subtype (Rep.res U.subtype X'))
    (hYf : ∀ (y : Rep.coind U.subtype (Rep.res U.subtype X)) (g : G), ((Yf.hom y : Rep.coind U.subtype (Rep.res U.subtype X')) : G → X') g = f.hom ((y : G → X) g))
    (y : Rep.coind U.subtype (Rep.res U.subtype X)) :
    τ'.hom (Yf.hom y) = f.hom (τ.hom y) := by
  classical
  haveI : Fintype (G ⧸ U) := Fintype.ofFinite _
  rw [hτ', hτ, finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype, map_sum]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [hYf, Rep.hom_comm_apply]

end P2mS26R5b

theorem solution {k G : Type u} [CommRing k] [Group G]
    (U : Subgroup G) [U.FiniteIndex] (φ : G)
    {X X' : Rep.{u} k G} (f : X ⟶ X')
    (ι : X ⟶ Rep.coind U.subtype (Rep.res U.subtype X)) (τ : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ X)
    (ι' : X' ⟶ Rep.coind U.subtype (Rep.res U.subtype X')) (τ' : Rep.coind U.subtype (Rep.res U.subtype X') ⟶ X')
    (hι : ∀ (x : X) (g : G), ((ι.hom x : Rep.coind U.subtype (Rep.res U.subtype X)) : G → X) g = X.ρ g x)
    (hτ : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X), τ.hom y = ∑ᶠ c : G ⧸ U, X.ρ c.out ((y : G → X) (c.out)⁻¹))
    (hι' : ∀ (x : X') (g : G), ((ι'.hom x : Rep.coind U.subtype (Rep.res U.subtype X')) : G → X') g = X'.ρ g x)
    (hτ' : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X'), τ'.hom y = ∑ᶠ c : G ⧸ U, X'.ρ c.out ((y : G → X') (c.out)⁻¹))
    {K K' : Rep.{u} k G} (i : K ⟶ Rep.coind U.subtype (Rep.res U.subtype X)) (E : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ K) (i' : K' ⟶ Rep.coind U.subtype (Rep.res U.subtype X')) (E' : Rep.coind U.subtype (Rep.res U.subtype X') ⟶ K')
    (hi' : Function.Injective i'.hom) (hτi' : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X'), τ'.hom y = 0 ↔ ∃ κ : K', i'.hom κ = y)
    (hE : ∀ (y : Rep.coind U.subtype (Rep.res U.subtype X)) (g : G), ((i.hom (E.hom y) : Rep.coind U.subtype (Rep.res U.subtype X)) : G → X) g = X.ρ φ ((y : G → X) (φ⁻¹ * g)) - (y : G → X) g)
    (hE' : ∀ (y : Rep.coind U.subtype (Rep.res U.subtype X')) (g : G), ((i'.hom (E'.hom y) : Rep.coind U.subtype (Rep.res U.subtype X')) : G → X') g = X'.ρ φ ((y : G → X') (φ⁻¹ * g)) - (y : G → X') g)
    (hτi : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X), τ.hom y = 0 ↔ ∃ κ : K, i.hom κ = y) :
    ∃ (Yf : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ Rep.coind U.subtype (Rep.res U.subtype X')) (Kf : K ⟶ K'),
      (∀ (y : Rep.coind U.subtype (Rep.res U.subtype X)) (g : G), ((Yf.hom y : Rep.coind U.subtype (Rep.res U.subtype X')) : G → X') g = f.hom ((y : G → X) g)) ∧
      Kf ≫ i' = i ≫ Yf ∧ ι ≫ Yf = f ≫ ι' ∧ E ≫ Kf = Yf ≫ E' ∧ τ ≫ f = Yf ≫ τ' := by
  classical
  let Yf := P2mS26R5b.post U f
  have hYf : ∀ (y : Rep.coind U.subtype (Rep.res U.subtype X)) (g : G),
      ((Yf.hom y : Rep.coind U.subtype (Rep.res U.subtype X')) : G → X') g = f.hom ((y : G → X) g) :=
    fun _ _ => rfl
  have hτnat : ∀ y, τ'.hom (Yf.hom y) = f.hom (τ.hom y) := P2mS26R5b.trace_post U f τ τ' hτ hτ' Yf hYf

  have hland : ∀ κ : K, Yf.hom (i.hom κ) ∈ LinearMap.range i'.hom.toLinearMap := by
    intro κ
    obtain ⟨κ', hκ'⟩ := (hτi' _).1 (by rw [hτnat, (hτi _).2 ⟨κ, rfl⟩, map_zero])
    exact ⟨κ', hκ'⟩
  let eI := LinearEquiv.ofInjective i'.hom.toLinearMap hi'
  let KfL : K →ₗ[k] K' :=
    eI.symm.toLinearMap ∘ₗ LinearMap.codRestrict (LinearMap.range i'.hom.toLinearMap) (Yf.hom.toLinearMap ∘ₗ i.hom.toLinearMap) hland
  have hKfL : ∀ κ : K, i'.hom (KfL κ) = Yf.hom (i.hom κ) := by
    intro κ
    have := eI.apply_symm_apply ⟨Yf.hom (i.hom κ), hland κ⟩
    exact congrArg Subtype.val this
  let Kf : K ⟶ K' := Rep.ofHom (KfL.intertwiningMap_of_isIntertwiningMap K.ρ K'.ρ (fun g κ => hi' (by
      show i'.hom (KfL (K.ρ g κ)) = i'.hom (K'.ρ g (KfL κ))
      rw [hKfL, Rep.hom_comm_apply i g κ, Rep.hom_comm_apply Yf g, Rep.hom_comm_apply i' g, hKfL])))
  have hKf : ∀ κ : K, i'.hom (Kf.hom κ) = Yf.hom (i.hom κ) := hKfL
  refine ⟨Yf, Kf, hYf, ?_, ?_, ?_, ?_⟩
  · apply Rep.hom_ext
    exact DFunLike.ext _ _ fun κ => hKf κ
  · apply Rep.hom_ext
    refine DFunLike.ext _ _ fun x => Subtype.ext (funext fun g => ?_)
    show ((Yf.hom (ι.hom x) : Rep.coind U.subtype (Rep.res U.subtype X')) : G → X') g = ((ι'.hom (f.hom x) : Rep.coind U.subtype (Rep.res U.subtype X')) : G → X') g
    rw [hYf, hι, hι', Rep.hom_comm_apply]
  · apply Rep.hom_ext
    refine DFunLike.ext _ _ fun y => ?_
    show Kf.hom (E.hom y) = E'.hom (Yf.hom y)
    apply hi'
    rw [hKf]
    apply Subtype.ext; funext g
    rw [hYf, hE, hE', map_sub, Rep.hom_comm_apply, hYf, hYf]
  · apply Rep.hom_ext
    exact DFunLike.ext _ _ fun y => (hτnat y).symm

end S_Rep_exists_coind_map_ker_trace
end P2MW

-- merged from Theorems/Thm_Rep_exists_coind_map_ker_trace.lean
section
set_option autoImplicit false
universe u
open CategoryTheory
theorem Rep.exists_coind_map_ker_trace {k G : Type u} [CommRing k] [Group G]
    (U : Subgroup G) [U.FiniteIndex] (φ : G)
    {X X' : Rep.{u} k G} (f : X ⟶ X')
    (ι : X ⟶ Rep.coind U.subtype (Rep.res U.subtype X)) (τ : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ X)
    (ι' : X' ⟶ Rep.coind U.subtype (Rep.res U.subtype X')) (τ' : Rep.coind U.subtype (Rep.res U.subtype X') ⟶ X')
    (hι : ∀ (x : X) (g : G), ((ι.hom x : Rep.coind U.subtype (Rep.res U.subtype X)) : G → X) g = X.ρ g x)
    (hτ : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X), τ.hom y = ∑ᶠ c : G ⧸ U, X.ρ c.out ((y : G → X) (c.out)⁻¹))
    (hι' : ∀ (x : X') (g : G), ((ι'.hom x : Rep.coind U.subtype (Rep.res U.subtype X')) : G → X') g = X'.ρ g x)
    (hτ' : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X'), τ'.hom y = ∑ᶠ c : G ⧸ U, X'.ρ c.out ((y : G → X') (c.out)⁻¹))
    {K K' : Rep.{u} k G} (i : K ⟶ Rep.coind U.subtype (Rep.res U.subtype X)) (E : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ K) (i' : K' ⟶ Rep.coind U.subtype (Rep.res U.subtype X')) (E' : Rep.coind U.subtype (Rep.res U.subtype X') ⟶ K')
    (hi' : Function.Injective i'.hom) (hτi' : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X'), τ'.hom y = 0 ↔ ∃ κ : K', i'.hom κ = y)
    (hE : ∀ (y : Rep.coind U.subtype (Rep.res U.subtype X)) (g : G), ((i.hom (E.hom y) : Rep.coind U.subtype (Rep.res U.subtype X)) : G → X) g = X.ρ φ ((y : G → X) (φ⁻¹ * g)) - (y : G → X) g)
    (hE' : ∀ (y : Rep.coind U.subtype (Rep.res U.subtype X')) (g : G), ((i'.hom (E'.hom y) : Rep.coind U.subtype (Rep.res U.subtype X')) : G → X') g = X'.ρ φ ((y : G → X') (φ⁻¹ * g)) - (y : G → X') g)
    (hτi : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X), τ.hom y = 0 ↔ ∃ κ : K, i.hom κ = y) :
    ∃ (Yf : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ Rep.coind U.subtype (Rep.res U.subtype X')) (Kf : K ⟶ K'),
      (∀ (y : Rep.coind U.subtype (Rep.res U.subtype X)) (g : G), ((Yf.hom y : Rep.coind U.subtype (Rep.res U.subtype X')) : G → X') g = f.hom ((y : G → X) g)) ∧
      Kf ≫ i' = i ≫ Yf ∧ ι ≫ Yf = f ≫ ι' ∧ E ≫ Kf = Yf ≫ E' ∧ τ ≫ f = Yf ≫ τ' := by p2m_exact_reverting @_root_.P2MW.S_Rep_exists_coind_map_ker_trace.solution

end
