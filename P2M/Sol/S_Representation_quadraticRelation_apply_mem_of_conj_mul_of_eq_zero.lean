import Mathlib.Algebra.Category.Ring.FilteredColimits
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Representation_quadraticRelation_apply_mem_of_conj_mul_of_eq_zero

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000

theorem solution
    {R : Type} [CommRing R] {Y : Type} [AddCommGroup Y] [Module R Y]
    {G : Type} [Group G] {U : Type} [CommGroup U]
    (ρ : G →* Module.End R Y) (t : G → R) (c : G →* Rˣ) (χ : G →* U) (D : U →* Module.End R Y)
    (ht : ∀ g h : G, t (g * h * g⁻¹) = t h)
    (hD : ∀ (u : U) (g : G), D u * ρ g = ρ g * D u)
    (N : Submodule R Y) (hNρ : ∀ (g : G), ∀ y ∈ N, ρ g y ∈ N) (hND : ∀ (u : U), ∀ y ∈ N, D u y ∈ N)
    (H : Subgroup G)
    (hρH : ∀ (g : G), ∀ h ∈ H, ∀ y : Y, ρ (g * h) y - ρ g y ∈ N)
    (htH : ∀ (g : G), ∀ h ∈ H, ∀ y : Y, (t (g * h) - t g) • y ∈ N)
    (hcH : ∀ (g : G), ∀ h ∈ H, ∀ y : Y, (((c (g * h) : Rˣ) : R) - ((c g : Rˣ) : R)) • y ∈ N)
    (hχH : ∀ (g : G), ∀ h ∈ H, χ (g * h) = χ g)
    (τ : G) (hτ : ρ τ * ρ τ - t τ • ρ τ + ((c τ : Rˣ) : R) • D (χ τ) = 0)
    (g : G) (h : G) (hh : h ∈ H) (y : Y) :
    (ρ (g * τ * g⁻¹ * h) * ρ (g * τ * g⁻¹ * h) - t (g * τ * g⁻¹ * h) • ρ (g * τ * g⁻¹ * h)
      + ((c (g * τ * g⁻¹ * h) : Rˣ) : R) • D (χ (g * τ * g⁻¹ * h))) y ∈ N := by
  set s : G := g * τ * g⁻¹ with hs_def
  have hρinv : ∀ z : Y, ρ g⁻¹ (ρ g z) = z := fun z => by
    rw [← Module.End.mul_apply, ← map_mul, inv_mul_cancel, map_one, Module.End.one_apply]
  have hρinv' : ∀ z : Y, ρ g (ρ g⁻¹ z) = z := fun z => by
    rw [← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one, Module.End.one_apply]
  have hcs : c s = c τ := by
    rw [hs_def, map_mul, map_mul, map_inv, mul_inv_cancel_comm]
  have hχs : χ s = χ τ := by
    rw [hs_def, map_mul, map_mul, map_inv, mul_inv_cancel_comm]
  have hts : t s = t τ := ht g τ
  have hDρ : ∀ (u : U) (k : G) (z : Y), D u (ρ k z) = ρ k (D u z) := fun u k z => by
    rw [← Module.End.mul_apply, hD, Module.End.mul_apply]
  have hρs : ∀ z : Y, ρ s z = ρ g (ρ τ (ρ g⁻¹ z)) := fun z => by
    simp only [hs_def, map_mul, Module.End.mul_apply]

  have hEs : ∀ z : Y, ρ s (ρ s z) - t s • ρ s z + ((c s : Rˣ) : R) • D (χ s) z = 0 := by
    intro z
    have h0 := congrArg (fun f : Module.End R Y => ρ g (f (ρ g⁻¹ z))) hτ
    simp only [LinearMap.zero_apply, map_zero, LinearMap.add_apply, LinearMap.sub_apply,
      LinearMap.smul_apply, Module.End.mul_apply, map_add, map_sub, map_smul, ← hDρ, hρinv'] at h0
    simp only [hts, hcs, hχs, hρs, hρinv]
    exact h0

  simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply]
  rw [hχH s h hh]
  have e : ρ (s * h) (ρ (s * h) y) - t (s * h) • ρ (s * h) y
        + ((c (s * h) : Rˣ) : R) • D (χ s) y
      = (ρ (s * h) (ρ (s * h) y - ρ s y) + (ρ (s * h) (ρ s y) - ρ s (ρ s y)))
        - ((t (s * h) - t s) • ρ (s * h) y + t s • (ρ (s * h) y - ρ s y))
        + (((c (s * h) : Rˣ) : R) - ((c s : Rˣ) : R)) • D (χ s) y
        + (ρ s (ρ s y) - t s • ρ s y + ((c s : Rˣ) : R) • D (χ s) y) := by
    simp only [map_sub, sub_smul, smul_sub]
    abel
  rw [e, hEs y, add_zero]
  refine N.add_mem (N.sub_mem (N.add_mem ?_ ?_) (N.add_mem ?_ ?_)) ?_
  · exact hNρ _ _ (hρH s h hh y)
  · exact hρH s h hh (ρ s y)
  · exact htH s h hh (ρ (s * h) y)
  · exact N.smul_mem _ (hρH s h hh y)
  · exact hcH s h hh (D (χ s) y)

end S_Representation_quadraticRelation_apply_mem_of_conj_mul_of_eq_zero
end P2MW

-- merged from Theorems/Thm_Representation_quadraticRelation_apply_mem_of_conj_mul_of_eq_zero.lean
section
set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000

theorem Representation.quadraticRelation_apply_mem_of_conj_mul_of_eq_zero
    {R : Type} [CommRing R] {Y : Type} [AddCommGroup Y] [Module R Y]
    {G : Type} [Group G] {U : Type} [CommGroup U]
    (ρ : G →* Module.End R Y) (t : G → R) (c : G →* Rˣ) (χ : G →* U) (D : U →* Module.End R Y)
    (ht : ∀ g h : G, t (g * h * g⁻¹) = t h)
    (hD : ∀ (u : U) (g : G), D u * ρ g = ρ g * D u)
    (N : Submodule R Y) (hNρ : ∀ (g : G), ∀ y ∈ N, ρ g y ∈ N) (hND : ∀ (u : U), ∀ y ∈ N, D u y ∈ N)
    (H : Subgroup G)
    (hρH : ∀ (g : G), ∀ h ∈ H, ∀ y : Y, ρ (g * h) y - ρ g y ∈ N)
    (htH : ∀ (g : G), ∀ h ∈ H, ∀ y : Y, (t (g * h) - t g) • y ∈ N)
    (hcH : ∀ (g : G), ∀ h ∈ H, ∀ y : Y, (((c (g * h) : Rˣ) : R) - ((c g : Rˣ) : R)) • y ∈ N)
    (hχH : ∀ (g : G), ∀ h ∈ H, χ (g * h) = χ g)
    (τ : G) (hτ : ρ τ * ρ τ - t τ • ρ τ + ((c τ : Rˣ) : R) • D (χ τ) = 0)
    (g : G) (h : G) (hh : h ∈ H) (y : Y) :
    (ρ (g * τ * g⁻¹ * h) * ρ (g * τ * g⁻¹ * h) - t (g * τ * g⁻¹ * h) • ρ (g * τ * g⁻¹ * h)
      + ((c (g * τ * g⁻¹ * h) : Rˣ) : R) • D (χ (g * τ * g⁻¹ * h))) y ∈ N := by p2m_exact_reverting @_root_.P2MW.S_Representation_quadraticRelation_apply_mem_of_conj_mul_of_eq_zero.solution

end
