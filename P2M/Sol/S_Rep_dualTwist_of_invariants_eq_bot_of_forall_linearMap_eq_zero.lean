import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_GroupCohomology_Selmer
import P2M.Util
namespace P2MW.S_Rep_dualTwist_of_invariants_eq_bot_of_forall_linearMap_eq_zero

set_option autoImplicit false

open CategoryTheory

universe u

namespace P2mK4NDualRes

variable {k K : Type u} [Field k] [Field K] [Algebra k K] [FiniteDimensional k K]
  [Algebra.IsSeparable k K]
variable {G : Type u} [Group G]
variable {V : Type u} [AddCommGroup V] [Module K V] [Module k V] [IsScalarTower k K V]
  [FiniteDimensional K V]

noncomputable def traceTransfer : (V →ₗ[K] K) →ₗ[k] (V →ₗ[k] k) where
  toFun lam := (Algebra.trace k K) ∘ₗ (lam.restrictScalars k)
  map_add' _ _ := by ext; simp
  map_smul' _ _ := by ext; simp

omit [FiniteDimensional k K] [Algebra.IsSeparable k K] [FiniteDimensional K V] in
@[scoped simp] theorem traceTransfer_apply (lam : V →ₗ[K] K) (v : V) :
    traceTransfer (k := k) lam v = Algebra.trace k K (lam v) := rfl

omit [FiniteDimensional K V] in
theorem traceTransfer_injective : Function.Injective (traceTransfer (k := k) (K := K) (V := V)) := by
  rw [injective_iff_map_eq_zero]
  intro lam hlam
  apply LinearMap.ext
  intro v
  apply (traceForm_nondegenerate k K).1 (lam v)
  intro y
  rw [Algebra.traceForm_apply]
  have := congrArg (fun f : V →ₗ[k] k => f (y • v)) hlam
  simp only [traceTransfer_apply, map_smul, smul_eq_mul, LinearMap.zero_apply] at this
  rw [mul_comm]
  exact this

theorem traceTransfer_surjective : Function.Surjective (traceTransfer (k := k) (K := K) (V := V)) := by
  haveI : FiniteDimensional k V := Module.Finite.trans K V
  have hdim : Module.finrank k (V →ₗ[K] K) = Module.finrank k (V →ₗ[k] k) := by
    rw [← Module.finrank_mul_finrank k K (V →ₗ[K] K), Subspace.dual_finrank_eq,
      Subspace.dual_finrank_eq, Module.finrank_mul_finrank]
  exact (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim).mp traceTransfer_injective

variable (ρ : Representation K G V) (ρ₀ : Representation k G V)
variable (hρ : ∀ g v, ρ₀ g v = ρ g v)

include hρ

theorem main (χ₀ : G →* kˣ)
    (h : ∀ φ : V →ₗ[K] K,
      (∀ g v, φ (ρ g v) = algebraMap k K ((χ₀ g : kˣ) : k) • φ v) → φ = 0) :
    ((Rep.of ρ₀).dualTwist χ₀).ρ.invariants = ⊥ := by
  rw [Submodule.eq_bot_iff]
  intro f hf
  rw [Representation.mem_invariants] at hf

  have hf' : ∀ g v, (f : V →ₗ[k] k) (ρ₀ g v) = ((χ₀ g : kˣ) : k) • (f : V →ₗ[k] k) v := by
    intro g v
    have h1 := hf g
    rw [Rep.dualTwist_ρ_apply] at h1
    have h2 := congrArg (fun φ : Module.Dual k (Rep.of ρ₀) => φ (ρ₀ g v)) h1
    simp only [LinearMap.smul_apply, LinearMap.coe_comp, Function.comp_apply] at h2
    rw [← h2]
    congr 1
    change (f : V →ₗ[k] k) ((ρ₀ g⁻¹ * ρ₀ g) v) = f v
    rw [← map_mul, inv_mul_cancel, map_one]
    rfl
  obtain ⟨lam, hlam⟩ := traceTransfer_surjective (k := k) (K := K) (V := V) (f : V →ₗ[k] k)
  have hlam' : ∀ v, Algebra.trace k K (lam v) = (f : V →ₗ[k] k) v := fun v => by
    rw [← hlam]; rfl

  have hlamEq : ∀ g, lam ∘ₗ (ρ g) = algebraMap k K ((χ₀ g : kˣ) : k) • lam := by
    intro g
    apply traceTransfer_injective (k := k)
    apply LinearMap.ext
    intro v
    simp only [traceTransfer_apply, LinearMap.coe_comp, Function.comp_apply,
      LinearMap.smul_apply]
    rw [hlam' (ρ g v), ← hρ, hf', ← hlam' v, ← map_smul, ← algebraMap_smul K ((χ₀ g : kˣ) : k) (lam v)]
  have hlam0 : lam = 0 := h lam (fun g v => by
    have := congrArg (fun φ : V →ₗ[K] K => φ v) (hlamEq g)
    simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.smul_apply] at this
    exact this)
  apply LinearMap.ext
  intro v
  change (f : V →ₗ[k] k) v = 0
  rw [← hlam' v, hlam0, LinearMap.zero_apply, map_zero]

end P2mK4NDualRes
p2m_reactivate "P2MW.S_Rep_dualTwist_of_invariants_eq_bot_of_forall_linearMap_eq_zero.P2mK4NDualRes"

theorem solution
    {k K : Type u} [Field k] [Field K] [Algebra k K] [FiniteDimensional k K]
    [Algebra.IsSeparable k K]
    {G : Type u} [Group G]
    {V : Type u} [AddCommGroup V] [Module K V] [Module k V] [IsScalarTower k K V]
    [FiniteDimensional K V]
    (ρ : Representation K G V) (ρ₀ : Representation k G V) (hρ : ∀ g v, ρ₀ g v = ρ g v)
    (χ₀ : G →* kˣ)
    (h : ∀ φ : V →ₗ[K] K,
      (∀ g v, φ (ρ g v) = algebraMap k K ((χ₀ g : kˣ) : k) • φ v) → φ = 0) :
    ((Rep.of ρ₀).dualTwist χ₀).ρ.invariants = ⊥ :=
  P2mK4NDualRes.main ρ ρ₀ hρ χ₀ h
