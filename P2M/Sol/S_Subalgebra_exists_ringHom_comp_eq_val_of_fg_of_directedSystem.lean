import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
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
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Subalgebra_exists_ringHom_comp_eq_val_of_fg_of_directedSystem

set_option autoImplicit false

namespace FECBridge

variable {ι : Type*} [Preorder ι] [Nonempty ι] [IsDirected ι (· ≤ ·)]
    {S : ι → Type*} [∀ i, CommRing (S i)]
    (t : ∀ i j, i ≤ j → (S i →+* S j))
    (ht₂ : ∀ i j k (hij : i ≤ j) (hjk : j ≤ k), (t j k hjk).comp (t i j hij) = t i k (hij.trans hjk))
    {L : Type*} [CommRing L] (c : ∀ i, S i →+* L)
    (hc : ∀ i j (h : i ≤ j), (c j).comp (t i j h) = c i)
    (hcsurj : ∀ x : L, ∃ (i : ι) (y : S i), c i y = x)
    (hcker : ∀ (i : ι) (y z : S i), c i y = c i z → ∃ (j : ι) (h : i ≤ j), t i j h y = t i j h z)

include hc in
theorem c_t_apply {i j : ι} (h : i ≤ j) (y : S i) : c j (t i j h y) = c i y := by
  rw [← RingHom.comp_apply, hc]

include ht₂ in
theorem t_t_apply {i j k : ι} (hij : i ≤ j) (hjk : j ≤ k) (y : S i) :
    t j k hjk (t i j hij y) = t i k (hij.trans hjk) y := by
  rw [← RingHom.comp_apply, ht₂]

include hc in

theorem exists_lift_family (hcsurj : ∀ x : L, ∃ (i : ι) (y : S i), c i y = x)
    {n : ℕ} (x : Fin n → L) :
    ∃ (I : ι) (y : Fin n → S I), ∀ k, c I (y k) = x k := by
  classical
  choose i y hy using fun k => hcsurj (x k)
  obtain ⟨I, hI⟩ := Finset.exists_le (Finset.univ.image i)
  have hiI : ∀ k, i k ≤ I := fun k => hI _ (Finset.mem_image_of_mem _ (Finset.mem_univ _))
  exact ⟨I, fun k => t (i k) I (hiI k) (y k), fun k => by rw [c_t_apply t c hc, hy]⟩

include ht₂ in

theorem exists_forall_t_eq (hcker : ∀ (i : ι) (y z : S i), c i y = c i z → ∃ (j : ι) (h : i ≤ j), t i j h y = t i j h z)
    {I : ι} (s : Finset (S I)) (hs : ∀ r ∈ s, c I r = 0) :
    ∃ (J : ι) (hIJ : I ≤ J), ∀ r ∈ s, t I J hIJ r = 0 := by
  classical
  have key : ∀ r : s, ∃ (j : ι) (h : I ≤ j), t I j h r.1 = 0 := fun r => by
    obtain ⟨j, h, hj⟩ := hcker I r.1 0 (by rw [hs r.1 r.2, map_zero])
    exact ⟨j, h, by rw [hj, map_zero]⟩
  choose j hj hj0 using key
  obtain ⟨J, hJ⟩ := Finset.exists_le (insert I (Finset.univ.image j))
  have hIJ : I ≤ J := hJ I (Finset.mem_insert_self _ _)
  have hjJ : ∀ r, j r ≤ J := fun r => hJ _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_univ _)))
  refine ⟨J, hIJ, fun r hr => ?_⟩
  have := t_t_apply t ht₂ (hj ⟨r, hr⟩) (hjJ ⟨r, hr⟩) r
  rw [hj0 ⟨r, hr⟩, map_zero] at this
  rw [← this]

include ht₂ hc hcsurj hcker in

theorem exists_comp_eq_of_finitePresentation
    (A : Type*) [CommRing A] [Algebra.FinitePresentation ℤ A] (u : A →+* L) :
    ∃ (j : ι) (ψ : A →+* S j), (c j).comp ψ = u := by
  classical
  obtain ⟨n, π, hπ, hker⟩ := (inferInstance : Algebra.FinitePresentation ℤ A).out
  obtain ⟨s, hs⟩ := hker

  obtain ⟨I, y, hy⟩ := exists_lift_family t c hc hcsurj (fun k => u (π (MvPolynomial.X k)))
  let σ : MvPolynomial (Fin n) ℤ →+* S I := MvPolynomial.eval₂Hom (Int.castRingHom (S I)) y
  have hσ : (c I).comp σ = u.comp π.toRingHom := by
    apply MvPolynomial.ringHom_ext
    · intro z; simp [σ]
    · intro k; simp [σ, hy]

  obtain ⟨J, hIJ, hJ⟩ := exists_forall_t_eq t ht₂ c hcker (s.image σ) (by
    intro r hr
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hr
    have : p ∈ RingHom.ker π.toRingHom := hs ▸ Ideal.subset_span hp
    rw [← RingHom.comp_apply, hσ, RingHom.comp_apply, RingHom.mem_ker.1 this, map_zero])
  let σJ : MvPolynomial (Fin n) ℤ →+* S J := (t I J hIJ).comp σ
  have hvan : ∀ p ∈ RingHom.ker π.toRingHom, σJ p = 0 := by
    intro p hp
    rw [← hs] at hp
    refine Submodule.span_induction (p := fun p _ => σJ p = 0) ?_ ?_ ?_ ?_ hp
    · intro r hr; exact hJ _ (Finset.mem_image_of_mem σ hr)
    · exact map_zero _
    · intro a b _ _ ha hb; rw [map_add, ha, hb, add_zero]
    · intro a b _ hb; rw [smul_eq_mul, map_mul, hb, mul_zero]

  let e : (MvPolynomial (Fin n) ℤ ⧸ RingHom.ker π.toRingHom) ≃ₐ[ℤ] A :=
    Ideal.quotientKerAlgEquivOfSurjective hπ
  let ψ : A →+* S J :=
    (Ideal.Quotient.lift (RingHom.ker π.toRingHom) σJ hvan).comp e.symm.toAlgHom.toRingHom
  refine ⟨J, ψ, ?_⟩
  apply RingHom.ext
  intro a
  obtain ⟨p, rfl⟩ := hπ a
  have he : e.symm (π p) = Ideal.Quotient.mk _ p := by
    apply e.injective
    rw [AlgEquiv.apply_symm_apply]
    rfl
  have h1 : ψ (π p) = σJ p := by
    change Ideal.Quotient.lift (RingHom.ker π.toRingHom) σJ hvan (e.symm (π p)) = σJ p
    rw [he, Ideal.Quotient.lift_mk]
  have h2 := congrArg (fun φ : MvPolynomial (Fin n) ℤ →+* L => φ p) hσ
  simp only [RingHom.comp_apply] at h2
  rw [RingHom.comp_apply, h1]
  show c J (t I J hIJ (σ p)) = u (π p)
  rw [c_t_apply t c hc, h2]
  rfl

include ht₂ hcker in

theorem exists_comp_eq_comp_of_finiteType
    (A : Type*) [CommRing A] [Algebra.FiniteType ℤ A] {i : ι} (ψ ψ' : A →+* S i)
    (h : (c i).comp ψ = (c i).comp ψ') :
    ∃ (j : ι) (hij : i ≤ j), (t i j hij).comp ψ = (t i j hij).comp ψ' := by
  classical
  obtain ⟨s, hs⟩ := (inferInstance : Algebra.FiniteType ℤ A).out
  have key : ∀ a : s, ∃ (j : ι) (hij : i ≤ j), t i j hij (ψ a.1) = t i j hij (ψ' a.1) := fun a =>
    hcker i _ _ (by rw [← RingHom.comp_apply, h, RingHom.comp_apply])
  choose j hij hj using key
  obtain ⟨J, hJ⟩ := Finset.exists_le (insert i (Finset.univ.image j))
  have hiJ : i ≤ J := hJ i (Finset.mem_insert_self _ _)
  have hjJ : ∀ a, j a ≤ J := fun a => hJ _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_univ _)))
  refine ⟨J, hiJ, ?_⟩
  have hgen : ∀ a ∈ (s : Set A), ((t i J hiJ).comp ψ) a = ((t i J hiJ).comp ψ') a := by
    intro a ha
    simp only [RingHom.comp_apply]
    rw [← t_t_apply t ht₂ (hij ⟨a, ha⟩) (hjJ ⟨a, ha⟩), ← t_t_apply t ht₂ (hij ⟨a, ha⟩) (hjJ ⟨a, ha⟩), hj ⟨a, ha⟩]

  have heq : ((t i J hiJ).comp ψ).toIntAlgHom = ((t i J hiJ).comp ψ').toIntAlgHom := by
    apply AlgHom.ext_of_adjoin_eq_top hs
    intro a ha
    exact hgen a ha
  exact congrArg AlgHom.toRingHom heq

end FECBridge

open FECBridge in
theorem solution
    (ι : Type) [Preorder ι] [Nonempty ι] [IsDirected ι (· ≤ ·)]
    (S : ι → Type) [∀ i, CommRing (S i)]
    (t : ∀ i j, i ≤ j → (S i →+* S j))
    (ht₁ : ∀ i (h : i ≤ i), t i i h = RingHom.id (S i))
    (ht₂ : ∀ i j k (hij : i ≤ j) (hjk : j ≤ k), (t j k hjk).comp (t i j hij) = t i k (hij.trans hjk))
    (L : Type) [CommRing L] (c : ∀ i, S i →+* L)
    (hc : ∀ i j (h : i ≤ j), (c j).comp (t i j h) = c i)
    (hcsurj : ∀ x : L, ∃ (i : ι) (y : S i), c i y = x)
    (hcker : ∀ (i : ι) (y z : S i), c i y = c i z → ∃ (j : ι) (h : i ≤ j), t i j h y = t i j h z)
    (T : Subalgebra ℤ L) (hT : T.FG) :
    (∀ i₀ : ι, ∃ (j : ι) (_ : i₀ ≤ j) (ψ : ↥T →+* S j), (c j).comp ψ = T.val.toRingHom) ∧
    (∀ (i : ι) (ψ ψ' : ↥T →+* S i), (c i).comp ψ = (c i).comp ψ' →
        ∃ (j : ι) (h : i ≤ j), (t i j h).comp ψ = (t i j h).comp ψ') := by
  have hft : Algebra.FiniteType ℤ ↥T := (Subalgebra.fg_iff_finiteType T).1 hT
  have hfp : Algebra.FinitePresentation ℤ ↥T := (Algebra.FinitePresentation.of_finiteType).1 hft

  have hinst : (Subalgebra.algebra T : Algebra ℤ ↥T) = Ring.toIntAlgebra ↥T := Subsingleton.elim _ _
  haveI : @Algebra.FiniteType ℤ ↥T _ _ (Ring.toIntAlgebra _) := hinst ▸ hft
  haveI : @Algebra.FinitePresentation ℤ ↥T _ _ (Ring.toIntAlgebra _) := hinst ▸ hfp
  refine ⟨fun i₀ => ?_, fun i ψ ψ' h => ?_⟩
  · obtain ⟨j, ψ, hψ⟩ := exists_comp_eq_of_finitePresentation t ht₂ c hc hcsurj hcker ↥T T.val.toRingHom
    obtain ⟨J, h0, hj⟩ := directed_of (· ≤ ·) i₀ j
    refine ⟨J, h0, (t j J hj).comp ψ, ?_⟩
    rw [← RingHom.comp_assoc, hc, hψ]
  · exact exists_comp_eq_comp_of_finiteType t ht₂ c hcker ↥T ψ ψ' h

end S_Subalgebra_exists_ringHom_comp_eq_val_of_fg_of_directedSystem
end P2MW

-- merged from Theorems/Thm_Subalgebra_exists_ringHom_comp_eq_val_of_fg_of_directedSystem.lean
section
set_option autoImplicit false
theorem Subalgebra.exists_ringHom_comp_eq_val_of_fg_of_directedSystem
    (ι : Type) [Preorder ι] [Nonempty ι] [IsDirected ι (· ≤ ·)]
    (S : ι → Type) [∀ i, CommRing (S i)]
    (t : ∀ i j, i ≤ j → (S i →+* S j))
    (ht₁ : ∀ i (h : i ≤ i), t i i h = RingHom.id (S i))
    (ht₂ : ∀ i j k (hij : i ≤ j) (hjk : j ≤ k), (t j k hjk).comp (t i j hij) = t i k (hij.trans hjk))
    (L : Type) [CommRing L] (c : ∀ i, S i →+* L)
    (hc : ∀ i j (h : i ≤ j), (c j).comp (t i j h) = c i)
    (hcsurj : ∀ x : L, ∃ (i : ι) (y : S i), c i y = x)
    (hcker : ∀ (i : ι) (y z : S i), c i y = c i z → ∃ (j : ι) (h : i ≤ j), t i j h y = t i j h z)
    (T : Subalgebra ℤ L) (hT : T.FG) :
    (∀ i₀ : ι, ∃ (j : ι) (_ : i₀ ≤ j) (ψ : ↥T →+* S j), (c j).comp ψ = T.val.toRingHom) ∧
    (∀ (i : ι) (ψ ψ' : ↥T →+* S i), (c i).comp ψ = (c i).comp ψ' →
        ∃ (j : ι) (h : i ≤ j), (t i j h).comp ψ = (t i j h).comp ψ') := by p2m_exact_reverting @_root_.P2MW.S_Subalgebra_exists_ringHom_comp_eq_val_of_fg_of_directedSystem.solution

end
