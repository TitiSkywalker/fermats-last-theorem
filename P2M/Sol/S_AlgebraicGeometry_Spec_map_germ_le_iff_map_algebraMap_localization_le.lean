import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Spec_map_germ_le_iff_map_algebraMap_localization_le

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory

theorem g3c_map_le_map_iff_of_bijective {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S)
    (hφ : Function.Bijective φ) (a b : Ideal R) : a.map φ ≤ b.map φ ↔ a ≤ b := by
  refine ⟨fun h => ?_, fun h => Ideal.map_mono h⟩
  have := Ideal.comap_mono (f := φ) h
  rwa [Ideal.comap_map_of_bijective φ hφ, Ideal.comap_map_of_bijective φ hφ] at this

theorem solution
    (A : Type u) [CommRing A] (𝔭 : Ideal A) [𝔭.IsPrime]
    (J K : Ideal ((Spec (CommRingCat.of A)).presheaf.obj (Opposite.op ⊤))) :
    Ideal.map ((Spec (CommRingCat.of A)).presheaf.germ ⊤ (⟨𝔭, inferInstance⟩ : PrimeSpectrum A) trivial).hom J ≤
        Ideal.map ((Spec (CommRingCat.of A)).presheaf.germ ⊤ (⟨𝔭, inferInstance⟩ : PrimeSpectrum A) trivial).hom K ↔
      Ideal.map ((algebraMap A (Localization.AtPrime 𝔭)).comp (Scheme.ΓSpecIso (CommRingCat.of A)).hom.hom) J ≤
        Ideal.map ((algebraMap A (Localization.AtPrime 𝔭)).comp (Scheme.ΓSpecIso (CommRingCat.of A)).hom.hom) K := by
  set x : PrimeSpectrum A := ⟨𝔭, inferInstance⟩ with hx

  let S : Type u := (Spec (CommRingCat.of A)).presheaf.stalk x
  letI instAlg : Algebra A S := StructureSheaf.stalkAlgebra (R := A) x
  haveI : IsLocalization.AtPrime S 𝔭 := StructureSheaf.IsLocalization.to_stalk A x
  let θ : S ≃ₐ[A] Localization.AtPrime 𝔭 := IsLocalization.algEquiv 𝔭.primeCompl S (Localization.AtPrime 𝔭)

  letI instΓ : Algebra A ((Spec (CommRingCat.of A)).presheaf.obj (Opposite.op ⊤)) :=
    StructureSheaf.openAlgebra (R := A) (Opposite.op ⊤)
  let γ : ((Spec (CommRingCat.of A)).presheaf.obj (Opposite.op ⊤)) →+* S := ((Spec (CommRingCat.of A)).presheaf.germ ⊤ x trivial).hom
  have hγ : ∀ a : A, γ (algebraMap A _ a) = algebraMap A S a := by
    intro a
    have h := StructureSheaf.algebraMap_germ (R := A) ⊤ x trivial
    have := congrArg (fun φ => (CommRingCat.Hom.hom φ) a) h
    exact this

  have hinv : ∀ s : (Spec (CommRingCat.of A)).presheaf.obj (Opposite.op ⊤),
      (Scheme.ΓSpecIso (CommRingCat.of A)).inv.hom ((Scheme.ΓSpecIso (CommRingCat.of A)).hom.hom s) = s := fun s =>
    congrArg (fun φ => (CommRingCat.Hom.hom φ) s) (Scheme.ΓSpecIso (CommRingCat.of A)).hom_inv_id

  have hcomp : (θ : S →+* Localization.AtPrime 𝔭).comp
        ((Spec (CommRingCat.of A)).presheaf.germ ⊤ x trivial).hom =
      (algebraMap A (Localization.AtPrime 𝔭)).comp (Scheme.ΓSpecIso (CommRingCat.of A)).hom.hom := by
    apply RingHom.ext
    intro s
    show θ (γ s) = algebraMap A (Localization.AtPrime 𝔭) ((Scheme.ΓSpecIso (CommRingCat.of A)).hom.hom s)
    have e : ∀ a : A, (algebraMap A ((Spec (CommRingCat.of A)).presheaf.obj (Opposite.op ⊤)) a) =
        (Scheme.ΓSpecIso (CommRingCat.of A)).inv.hom a := fun a => rfl
    have h2 : γ s = algebraMap A S ((Scheme.ΓSpecIso (CommRingCat.of A)).hom.hom s) := by
      rw [← hγ, e, hinv]
    rw [h2]
    exact θ.commutes _
  have hθ : Function.Bijective (θ : S →+* Localization.AtPrime 𝔭) := θ.bijective
  have e1 : ∀ L : Ideal ((Spec (CommRingCat.of A)).presheaf.obj (Opposite.op ⊤)),
      Ideal.map (θ : S →+* Localization.AtPrime 𝔭) (Ideal.map ((Spec (CommRingCat.of A)).presheaf.germ ⊤ x trivial).hom L) =
        Ideal.map ((algebraMap A (Localization.AtPrime 𝔭)).comp (Scheme.ΓSpecIso (CommRingCat.of A)).hom.hom) L := by
    intro L
    rw [← hcomp]
    exact Ideal.map_map _ _
  refine (g3c_map_le_map_iff_of_bijective (θ : S →+* Localization.AtPrime 𝔭) hθ _ _).symm.trans ?_
  rw [e1, e1]

end S_AlgebraicGeometry_Spec_map_germ_le_iff_map_algebraMap_localization_le
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Spec_map_germ_le_iff_map_algebraMap_localization_le.lean
section
set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory

theorem AlgebraicGeometry.Spec.map_germ_le_iff_map_algebraMap_localization_le
    (A : Type u) [CommRing A] (𝔭 : Ideal A) [𝔭.IsPrime]
    (J K : Ideal ((Spec (CommRingCat.of A)).presheaf.obj (Opposite.op ⊤))) :
    Ideal.map ((Spec (CommRingCat.of A)).presheaf.germ ⊤ (⟨𝔭, inferInstance⟩ : PrimeSpectrum A) trivial).hom J ≤
        Ideal.map ((Spec (CommRingCat.of A)).presheaf.germ ⊤ (⟨𝔭, inferInstance⟩ : PrimeSpectrum A) trivial).hom K ↔
      Ideal.map ((algebraMap A (Localization.AtPrime 𝔭)).comp (Scheme.ΓSpecIso (CommRingCat.of A)).hom.hom) J ≤
        Ideal.map ((algebraMap A (Localization.AtPrime 𝔭)).comp (Scheme.ΓSpecIso (CommRingCat.of A)).hom.hom) K := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Spec_map_germ_le_iff_map_algebraMap_localization_le.solution

end
