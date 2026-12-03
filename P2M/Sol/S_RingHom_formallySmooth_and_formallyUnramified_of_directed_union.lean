import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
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
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RingHom.Smooth
import Mathlib.RingTheory.RingHom.Unramified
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
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.FinitePresentation
import Mathlib.RingTheory.Smooth.Locus
import Mathlib.Tactic.Algebra.AlgebraNF
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_RingHom_formallySmooth_and_formallyUnramified_of_directed_union

set_option autoImplicit false

set_option maxHeartbeats 12800000 in
set_option synthInstance.maxHeartbeats 1600000 in
theorem solution
    {ι : Type} [Nonempty ι] (r : ι → ι → Prop) (hdir : ∀ i j, ∃ k, r i k ∧ r j k)
    {A S : Type} [CommRing A] [CommRing S]
    (An Sn : ι → Type) [∀ i, CommRing (An i)] [∀ i, CommRing (Sn i)]
    (a : ∀ i, An i →+* A) (s : ∀ i, Sn i →+* S) (hs : ∀ i, Function.Injective (s i))
    (aa : ∀ i j, r i j → (An i →+* An j)) (ss : ∀ i j, r i j → (Sn i →+* Sn j))
    (haa : ∀ i j (h : r i j), (a j).comp (aa i j h) = a i) (hss : ∀ i j (h : r i j), (s j).comp (ss i j h) = s i)
    (hcovA : ∀ x : A, ∃ i y, a i y = x) (hcovS : ∀ x : S, ∃ i y, s i y = x)
    (φn : ∀ i, Polynomial (An i) →+* Sn i)
    (hφs : ∀ i, (φn i).FormallySmooth) (hφu : ∀ i, (φn i).FormallyUnramified)
    (hφn : ∀ i j (h : r i j), (ss i j h).comp (φn i) = (φn j).comp (Polynomial.mapRingHom (aa i j h)))
    (φ : Polynomial A →+* S) (hφ : ∀ i, (s i).comp (φn i) = φ.comp (Polynomial.mapRingHom (a i))) :
    φ.FormallySmooth ∧ φ.FormallyUnramified := by
  classical
  obtain ⟨i₀⟩ := ‹Nonempty ι›

  letI algS : Algebra (Polynomial A) S := φ.toAlgebra
  letI algSn : ∀ i, Algebra (Polynomial (An i)) (Sn i) := fun i => (φn i).toAlgebra
  have hamS : ∀ p : Polynomial A, algebraMap (Polynomial A) S p = φ p := fun p => rfl
  have hamSn : ∀ i (p : Polynomial (An i)), algebraMap (Polynomial (An i)) (Sn i) p = φn i p := fun i p => rfl
  haveI fsSn : ∀ i, Algebra.FormallySmooth (Polynomial (An i)) (Sn i) := fun i => hφs i
  haveI fuSn : ∀ i, Algebra.FormallyUnramified (Polynomial (An i)) (Sn i) := fun i => hφu i
  have hφ' : ∀ i (p : Polynomial (An i)), s i (φn i p) = φ (Polynomial.map (a i) p) := fun i p => by
    have := congrArg (fun f : Polynomial (An i) →+* S => f p) (hφ i); simpa using this
  have hφn' : ∀ i j (h : r i j) (p : Polynomial (An i)), ss i j h (φn i p) = φn j (Polynomial.map (aa i j h) p) :=
    fun i j h p => by have := congrArg (fun f : Polynomial (An i) →+* Sn j => f p) (hφn i j h); simpa using this
  have hss' : ∀ i j (h : r i j) (y : Sn i), s j (ss i j h y) = s i y := fun i j h y => by
    have := congrArg (fun f : Sn i →+* S => f y) (hss i j h); simpa using this
  have haa' : ∀ i j (h : r i j) (p : Polynomial (An i)), Polynomial.map (a j) (Polynomial.map (aa i j h) p) = Polynomial.map (a i) p := by
    intro i j h p
    rw [Polynomial.map_map, haa i j h]

  have hcovP : ∀ p : Polynomial A, ∃ (i : ι) (q : Polynomial (An i)), Polynomial.map (a i) q = p := by
    intro p
    induction p using Polynomial.induction_on' with
    | add p q hp hq =>
      obtain ⟨i, p', hp'⟩ := hp
      obtain ⟨j, q', hq'⟩ := hq
      obtain ⟨k, hik, hjk⟩ := hdir i j
      refine ⟨k, Polynomial.map (aa i k hik) p' + Polynomial.map (aa j k hjk) q', ?_⟩
      rw [Polynomial.map_add, haa', haa', hp', hq']
    | monomial n c =>
      obtain ⟨i, y, hy⟩ := hcovA c
      refine ⟨i, Polynomial.monomial n y, ?_⟩
      rw [Polynomial.map_monomial, hy]

  have main : ∀ (B : Type) [CommRing B] [Algebra (Polynomial A) B] (I : Ideal B) (hI : I ^ 2 = ⊥),
      (∀ g : S →ₐ[Polynomial A] B ⧸ I, ∃ G : S →ₐ[Polynomial A] B, (Ideal.Quotient.mkₐ (Polynomial A) I).comp G = g) ∧
      (∀ g₁ g₂ : S →ₐ[Polynomial A] B, (Ideal.Quotient.mkₐ (Polynomial A) I).comp g₁ = (Ideal.Quotient.mkₐ (Polynomial A) I).comp g₂ → g₁ = g₂) := by
    intro B _ _ I hI
    have hInil : IsNilpotent I := ⟨2, hI⟩

    letI algB : ∀ i, Algebra (Polynomial (An i)) B := fun i =>
      ((algebraMap (Polynomial A) B).comp (Polynomial.mapRingHom (a i))).toAlgebra
    have hamB : ∀ i (p : Polynomial (An i)), algebraMap (Polynomial (An i)) B p = algebraMap (Polynomial A) B (Polynomial.map (a i) p) :=
      fun i p => rfl
    have hamBI : ∀ i (p : Polynomial (An i)), algebraMap (Polynomial (An i)) (B ⧸ I) p =
        Ideal.Quotient.mk I (algebraMap (Polynomial A) B (Polynomial.map (a i) p)) := fun i p => rfl
    have hamBI' : ∀ (p : Polynomial A), algebraMap (Polynomial A) (B ⧸ I) p = Ideal.Quotient.mk I (algebraMap (Polynomial A) B p) :=
      fun p => rfl

    have restrQ : ∀ (g : S →ₐ[Polynomial A] B ⧸ I) (i : ι), ∃ gi : Sn i →ₐ[Polynomial (An i)] B ⧸ I, ∀ y, gi y = g (s i y) := by
      intro g i
      refine ⟨{ toRingHom := g.toRingHom.comp (s i), commutes' := fun p => ?_ }, fun y => rfl⟩
      show g (s i (algebraMap (Polynomial (An i)) (Sn i) p)) = algebraMap (Polynomial (An i)) (B ⧸ I) p
      rw [hamSn, hφ', ← hamS, g.commutes, hamBI', hamBI]
    have restrB : ∀ (g : S →ₐ[Polynomial A] B) (i : ι), ∃ gi : Sn i →ₐ[Polynomial (An i)] B, ∀ y, gi y = g (s i y) := by
      intro g i
      refine ⟨{ toRingHom := g.toRingHom.comp (s i), commutes' := fun p => ?_ }, fun y => rfl⟩
      show g (s i (algebraMap (Polynomial (An i)) (Sn i) p)) = algebraMap (Polynomial (An i)) B p
      rw [hamSn, hφ', ← hamS, g.commutes, hamB]

    have transB : ∀ i j (h : r i j) (G : Sn j →ₐ[Polynomial (An j)] B), ∃ Gi : Sn i →ₐ[Polynomial (An i)] B, ∀ y, Gi y = G (ss i j h y) := by
      intro i j h G
      refine ⟨{ toRingHom := G.toRingHom.comp (ss i j h), commutes' := fun p => ?_ }, fun y => rfl⟩
      show G (ss i j h (algebraMap (Polynomial (An i)) (Sn i) p)) = algebraMap (Polynomial (An i)) B p
      rw [hamSn, hφn', ← hamSn, G.commutes, hamB, hamB, haa']
    constructor
    ·
      intro g

      have hlev : ∀ i, ∃ Gi : Sn i →ₐ[Polynomial (An i)] B, ∀ y, Ideal.Quotient.mk I (Gi y) = g (s i y) := by
        intro i
        obtain ⟨gi, hgi⟩ := restrQ g i
        refine ⟨Algebra.FormallySmooth.lift I hInil gi, fun y => ?_⟩
        rw [Algebra.FormallySmooth.mk_lift, hgi]
      choose Gi hGi using hlev

      have hcompat : ∀ i j (h : r i j) (y : Sn i), Gi j (ss i j h y) = Gi i y := by
        intro i j h
        obtain ⟨Gij, hGij⟩ := transB i j h (Gi j)
        have heq : Gij = Gi i := by
          apply Algebra.FormallyUnramified.lift_unique I hInil
          apply AlgHom.ext; intro y
          show Ideal.Quotient.mk I (Gij y) = Ideal.Quotient.mk I (Gi i y)
          rw [hGij, hGi, hGi, hss']
        intro y; rw [← hGij, heq]

      have hwd : ∀ i j (y : Sn i) (y' : Sn j), s i y = s j y' → Gi i y = Gi j y' := by
        intro i j y y' hyy
        obtain ⟨k, hik, hjk⟩ := hdir i j
        have : ss i k hik y = ss j k hjk y' := hs k (by rw [hss', hss', hyy])
        rw [← hcompat i k hik, ← hcompat j k hjk, this]
      let Gfun : S → B := fun x => Gi (Classical.choose (hcovS x)) (Classical.choose (Classical.choose_spec (hcovS x)))
      have hGfun : ∀ i (y : Sn i), Gfun (s i y) = Gi i y := by
        intro i y
        have h1 := Classical.choose_spec (Classical.choose_spec (hcovS (s i y)))
        exact hwd _ _ _ _ h1
      have hGfun' : ∀ x : S, ∃ i y, s i y = x ∧ Gfun x = Gi i y := by
        intro x
        obtain ⟨i, y, hy⟩ := hcovS x
        exact ⟨i, y, hy, by rw [← hy, hGfun]⟩
      let G : S →ₐ[Polynomial A] B :=
        { toFun := Gfun
          map_one' := by rw [show (1 : S) = s i₀ 1 from (map_one _).symm, hGfun, map_one]
          map_mul' := by
            intro x x'
            obtain ⟨i, y, rfl, hx⟩ := hGfun' x
            obtain ⟨j, y', rfl, hx'⟩ := hGfun' x'
            obtain ⟨k, hik, hjk⟩ := hdir i j
            rw [hx, hx', ← hss' i k hik, ← hss' j k hjk, ← map_mul, hGfun, map_mul, hcompat, hcompat]
          map_zero' := by rw [show (0 : S) = s i₀ 0 from (map_zero _).symm, hGfun, map_zero]
          map_add' := by
            intro x x'
            obtain ⟨i, y, rfl, hx⟩ := hGfun' x
            obtain ⟨j, y', rfl, hx'⟩ := hGfun' x'
            obtain ⟨k, hik, hjk⟩ := hdir i j
            rw [hx, hx', ← hss' i k hik, ← hss' j k hjk, ← map_add, hGfun, map_add, hcompat, hcompat]
          commutes' := by
            intro p
            obtain ⟨i, q, rfl⟩ := hcovP p
            show Gfun (algebraMap (Polynomial A) S (Polynomial.map (a i) q)) = algebraMap (Polynomial A) B (Polynomial.map (a i) q)
            rw [hamS, ← hφ', ← hamSn, hGfun, (Gi i).commutes, hamB] }
      refine ⟨G, ?_⟩
      apply AlgHom.ext; intro x
      obtain ⟨i, y, rfl, hx⟩ := hGfun' x
      show Ideal.Quotient.mk I (Gfun (s i y)) = g (s i y)
      rw [hGfun, hGi]
    ·
      intro g₁ g₂ h12
      apply AlgHom.ext; intro x
      obtain ⟨i, y, rfl⟩ := hcovS x
      obtain ⟨g₁i, hg₁i⟩ := restrB g₁ i
      obtain ⟨g₂i, hg₂i⟩ := restrB g₂ i
      have : g₁i = g₂i := by
        apply Algebra.FormallyUnramified.lift_unique I hInil
        apply AlgHom.ext; intro y'
        show Ideal.Quotient.mk I (g₁i y') = Ideal.Quotient.mk I (g₂i y')
        rw [hg₁i, hg₂i]
        have := congrArg (fun f : S →ₐ[Polynomial A] B ⧸ I => f (s i y')) h12
        simpa using this
      rw [← hg₁i, ← hg₂i, this]
  constructor
  ·
    show Algebra.FormallySmooth (Polynomial A) S
    exact Algebra.FormallySmooth.of_comp_surjective (fun B _ _ I hI g => (main B I hI).1 g)
  ·
    show Algebra.FormallyUnramified (Polynomial A) S
    exact Algebra.FormallyUnramified.iff_comp_injective.mpr (fun B _ _ I hI g₁ g₂ h => (main B I hI).2 g₁ g₂ h)

end S_RingHom_formallySmooth_and_formallyUnramified_of_directed_union
end P2MW

-- merged from Theorems/Thm_RingHom_formallySmooth_and_formallyUnramified_of_directed_union.lean
section
set_option autoImplicit false

theorem RingHom.formallySmooth_and_formallyUnramified_of_directed_union
    {ι : Type} [Nonempty ι] (r : ι → ι → Prop) (hdir : ∀ i j, ∃ k, r i k ∧ r j k)
    {A S : Type} [CommRing A] [CommRing S]
    (An Sn : ι → Type) [∀ i, CommRing (An i)] [∀ i, CommRing (Sn i)]
    (a : ∀ i, An i →+* A) (s : ∀ i, Sn i →+* S) (hs : ∀ i, Function.Injective (s i))
    (aa : ∀ i j, r i j → (An i →+* An j)) (ss : ∀ i j, r i j → (Sn i →+* Sn j))
    (haa : ∀ i j (h : r i j), (a j).comp (aa i j h) = a i) (hss : ∀ i j (h : r i j), (s j).comp (ss i j h) = s i)
    (hcovA : ∀ x : A, ∃ i y, a i y = x) (hcovS : ∀ x : S, ∃ i y, s i y = x)
    (φn : ∀ i, Polynomial (An i) →+* Sn i)
    (hφs : ∀ i, (φn i).FormallySmooth) (hφu : ∀ i, (φn i).FormallyUnramified)
    (hφn : ∀ i j (h : r i j), (ss i j h).comp (φn i) = (φn j).comp (Polynomial.mapRingHom (aa i j h)))
    (φ : Polynomial A →+* S) (hφ : ∀ i, (s i).comp (φn i) = φ.comp (Polynomial.mapRingHom (a i))) :
    φ.FormallySmooth ∧ φ.FormallyUnramified := by p2m_exact_reverting @_root_.P2MW.S_RingHom_formallySmooth_and_formallyUnramified_of_directed_union.solution

end
