import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_PrimeSpectrum_sum_map_mul_map_eq_map_of_forall_comap_add

set_option autoImplicit false

p2m_open "PrimeSpectrum P2MW.S_PrimeSpectrum_sum_map_mul_map_eq_map_of_forall_comap_add.PrimeSpectrum"

namespace PrimeSpectrum
p2m_export "PrimeSpectrum" "asIdeal comap isPrime mem_basicOpen basicOpen_injOn_isIdempotentElem"
p2m_open "PrimeSpectrum"

variable {R : Type*} [CommRing R] {ι : Type*}

private theorem completeOrthogonalIdempotents_unique_of_forall_apply_eq_iff [Fintype ι]
    (f : PrimeSpectrum R → ι) (e e' : ι → R)
    (he : CompleteOrthogonalIdempotents e) (he' : CompleteOrthogonalIdempotents e')
    (hfe : ∀ (i : ι) (x : PrimeSpectrum R), f x = i ↔ e i ∉ x.asIdeal)
    (hfe' : ∀ (i : ι) (x : PrimeSpectrum R), f x = i ↔ e' i ∉ x.asIdeal) : e = e' := by
  funext i
  apply basicOpen_injOn_isIdempotentElem (he.idem i) (he'.idem i)
  ext x
  simp only [SetLike.mem_coe, mem_basicOpen]
  rw [← hfe i x, ← hfe' i x]

private theorem forall_comp_comap_apply_eq_iff {S : Type*} [CommRing S] (φ : R →+* S)
    (f : PrimeSpectrum R → ι) (e : ι → R)
    (hfe : ∀ (i : ι) (x : PrimeSpectrum R), f x = i ↔ e i ∉ x.asIdeal) :
    ∀ (i : ι) (y : PrimeSpectrum S), f (comap φ y) = i ↔ φ (e i) ∉ y.asIdeal :=
  fun i y => by rw [hfe]; rfl

private theorem forall_add_apply_eq_iff [Fintype ι] [AddCommGroup ι]
    (f g : PrimeSpectrum R → ι) (e e' : ι → R)
    (hfe : ∀ (i : ι) (x : PrimeSpectrum R), f x = i ↔ e i ∉ x.asIdeal)
    (hge : ∀ (i : ι) (x : PrimeSpectrum R), g x = i ↔ e' i ∉ x.asIdeal) :
    ∀ (k : ι) (x : PrimeSpectrum R), f x + g x = k ↔ (∑ i, e i * e' (k - i)) ∉ x.asIdeal := by
  classical
  intro k x
  have hf : e (f x) ∉ x.asIdeal := (hfe _ x).mp rfl
  have hg : e' (g x) ∉ x.asIdeal := (hge _ x).mp rfl

  have hterm : ∀ i, i ≠ f x → e i * e' (k - i) ∈ x.asIdeal := by
    intro i hi
    have : e i ∈ x.asIdeal := by
      by_contra h
      exact hi ((hfe i x).mpr h).symm
    exact x.asIdeal.mul_mem_right _ this
  have hsplit : (∑ i, e i * e' (k - i)) ∉ x.asIdeal ↔ e (f x) * e' (k - f x) ∉ x.asIdeal := by
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (f x))]
    have hrest : (∑ i ∈ Finset.univ.erase (f x), e i * e' (k - i)) ∈ x.asIdeal :=
      x.asIdeal.sum_mem fun i hi => hterm i (Finset.ne_of_mem_erase hi)
    constructor
    · intro h hmain
      exact h (x.asIdeal.add_mem hmain hrest)
    · intro h hsum
      exact h (by simpa using x.asIdeal.sub_mem hsum hrest)
  rw [hsplit]
  constructor
  · intro hk
    rw [← hk, add_sub_cancel_left]
    intro hmem
    rcases x.isPrime.mem_or_mem hmem with h | h
    · exact hf h
    · exact hg h
  · intro h
    have h2 : e' (k - f x) ∉ x.asIdeal := fun hm => h (x.asIdeal.mul_mem_left _ hm)
    have : g x = k - f x := (hge _ x).mpr h2
    rw [this, add_sub_cancel]

end PrimeSpectrum

namespace CompleteOrthogonalIdempotents p2m_export "CompleteOrthogonalIdempotents" "map iff_ortho_complete complete" end CompleteOrthogonalIdempotents
namespace CompleteOrthogonalIdempotents
p2m_open_scoped "CompleteOrthogonalIdempotents" in

private theorem _root_.CompleteOrthogonalIdempotents.convolution
    {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [AddCommGroup ι]
    {e e' : ι → R} (he : CompleteOrthogonalIdempotents e) (he' : CompleteOrthogonalIdempotents e') :
    CompleteOrthogonalIdempotents (fun k => ∑ i, e i * e' (k - i)) := by
  classical
  rw [CompleteOrthogonalIdempotents.iff_ortho_complete]
  constructor
  · intro k l hkl
    simp only [Finset.sum_mul_sum]
    refine Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j _ => ?_
    by_cases hij : i = j
    · subst hij
      have hne : k - i ≠ l - i := fun h => hkl (sub_left_injective h)
      calc e i * e' (k - i) * (e i * e' (l - i))
          = e i * e i * (e' (k - i) * e' (l - i)) := by ring
        _ = 0 := by rw [he'.ortho hne, mul_zero]
    · calc e i * e' (k - i) * (e j * e' (l - j))
          = e i * e j * (e' (k - i) * e' (l - j)) := by ring
        _ = 0 := by rw [he.ortho hij, zero_mul]
  · rw [Finset.sum_comm]
    have : ∀ i : ι, ∑ k, e i * e' (k - i) = e i := fun i => by
      rw [← Finset.mul_sum]
      have h : ∑ k, e' (k - i) = ∑ k, e' k :=
        Fintype.sum_equiv (Equiv.subRight i) _ _ (fun k => rfl)
      rw [h, he'.complete, mul_one]
    simp_rw [this, he.complete]

end CompleteOrthogonalIdempotents
p2m_export "" "CompleteOrthogonalIdempotents.convolution"
open _root_.PrimeSpectrum _root_.P2MW.S_PrimeSpectrum_sum_map_mul_map_eq_map_of_forall_comap_add.PrimeSpectrum in

theorem solution
    {R S : Type*} [CommRing R] [CommRing S] {ι : Type*} [Fintype ι] [AddCommGroup ι]
    (φ₁₂ φ₂₃ φ₁₃ : R →+* S) (f : PrimeSpectrum R → ι) (e : ι → R)
    (he : CompleteOrthogonalIdempotents e)
    (hfe : ∀ (i : ι) (x : PrimeSpectrum R), f x = i ↔ e i ∉ x.asIdeal)
    (hf : ∀ y : PrimeSpectrum S, f (comap φ₁₂ y) + f (comap φ₂₃ y) = f (comap φ₁₃ y)) :
    ∀ k : ι, ∑ i, φ₁₂ (e i) * φ₂₃ (e (k - i)) = φ₁₃ (e k) := by
  classical

  have h₁₂ : ∀ (i : ι) (y : PrimeSpectrum S), f (comap φ₁₂ y) = i ↔ (φ₁₂ ∘ e) i ∉ y.asIdeal :=
    fun i y => by rw [hfe]; rfl
  have h₂₃ : ∀ (i : ι) (y : PrimeSpectrum S), f (comap φ₂₃ y) = i ↔ (φ₂₃ ∘ e) i ∉ y.asIdeal :=
    fun i y => by rw [hfe]; rfl
  have h₁₃ : ∀ (i : ι) (y : PrimeSpectrum S), f (comap φ₁₃ y) = i ↔ (φ₁₃ ∘ e) i ∉ y.asIdeal :=
    fun i y => by rw [hfe]; rfl
  have hL : ∀ (k : ι) (y : PrimeSpectrum S),
      f (comap φ₁₃ y) = k ↔ (∑ i, (φ₁₂ ∘ e) i * (φ₂₃ ∘ e) (k - i)) ∉ y.asIdeal := by
    intro k y
    rw [← hf y]
    exact PrimeSpectrum.forall_add_apply_eq_iff _ _ _ _ h₁₂ h₂₃ k y
  have key := PrimeSpectrum.completeOrthogonalIdempotents_unique_of_forall_apply_eq_iff
    (fun y => f (comap φ₁₃ y)) _ _ ((he.map φ₁₂).convolution (he.map φ₂₃)) (he.map φ₁₃) hL h₁₃
  intro k
  exact congrFun key k

end S_PrimeSpectrum_sum_map_mul_map_eq_map_of_forall_comap_add
end P2MW

-- merged from Theorems/Thm_PrimeSpectrum_sum_map_mul_map_eq_map_of_forall_comap_add.lean
section
set_option autoImplicit false

open PrimeSpectrum

theorem PrimeSpectrum.sum_map_mul_map_eq_map_of_forall_comap_add
    {R S : Type*} [CommRing R] [CommRing S] {ι : Type*} [Fintype ι] [AddCommGroup ι]
    (φ₁₂ φ₂₃ φ₁₃ : R →+* S) (f : PrimeSpectrum R → ι) (e : ι → R)
    (he : CompleteOrthogonalIdempotents e)
    (hfe : ∀ (i : ι) (x : PrimeSpectrum R), f x = i ↔ e i ∉ x.asIdeal)
    (hf : ∀ y : PrimeSpectrum S, f (comap φ₁₂ y) + f (comap φ₂₃ y) = f (comap φ₁₃ y)) :
    ∀ k : ι, ∑ i, φ₁₂ (e i) * φ₂₃ (e (k - i)) = φ₁₃ (e k) := by p2m_exact_reverting @_root_.P2MW.S_PrimeSpectrum_sum_map_mul_map_eq_map_of_forall_comap_add.solution

end
