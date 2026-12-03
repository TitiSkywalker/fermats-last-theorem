import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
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
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Etale.Finite
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Norm.RelNorm
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Data.Fintype.Units
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.ClassGroup
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Frobenius
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.Int
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_LanglandsTunnell_ArtinCoreCTM
import Theorems.Thm_HeckeCharacter_coe_fadContentHom_projFin_unitsMap_algebraMap
namespace P2MW.S_HeckeCharacter_fracRelNormUnit_fadContentHom_projFin_unitsMap_algebraMap

set_option autoImplicit false

open NumberField IsDedekindDomain Deep.NTSupply HeckeCharacter LanglandsTunnell.P2.Artin
open scoped nonZeroDivisors

namespace PrincNormAux

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

scoped instance liesOver_placeUnder' (w : HeightOneSpectrum (𝓞 L)) :
    w.asIdeal.LiesOver (placeUnder' K L w).asIdeal := ⟨rfl⟩

theorem relNorm_eq_finprod (J : Ideal (𝓞 L)) (hJ : J ≠ ⊥) :
    Ideal.relNorm (𝓞 K) J = ∏ᶠ w : HeightOneSpectrum (𝓞 L),
      ((placeUnder' K L w).asIdeal ^ ((placeUnder' K L w).asIdeal.inertiaDeg' w.asIdeal)) ^
        (Associates.mk w.asIdeal).count (Associates.mk J).factors := by
  have hJ0 : J ≠ 0 := by rwa [Ne, Submodule.zero_eq_bot]
  conv_lhs => rw [← Ideal.finprod_heightOneSpectrum_factorization hJ0]
  rw [map_finprod (Ideal.relNorm (𝓞 K)) (Ideal.hasFiniteMulSupport hJ0)]
  refine finprod_congr fun w => ?_
  haveI := w.isMaximal
  haveI := (placeUnder' K L w).isMaximal
  rw [IsDedekindDomain.HeightOneSpectrum.maxPowDividing, map_pow,
    Ideal.relNorm_eq_pow_of_isMaximal w.asIdeal (placeUnder' K L w).asIdeal,
    Ideal.inertiaDeg'_eq_inertiaDeg (placeUnder' K L w).asIdeal w.asIdeal]

theorem coe_fracRelNormUnit_eq_coe_relNorm (J : (FractionalIdeal ((𝓞 L)⁰) L)ˣ) (I : Ideal (𝓞 L)) (hI : I ≠ ⊥)
    (hJ : (J : FractionalIdeal ((𝓞 L)⁰) L) = (I : FractionalIdeal ((𝓞 L)⁰) L)) :
    ((fracRelNormUnit K L J : (FractionalIdeal ((𝓞 K)⁰) K)ˣ) : FractionalIdeal ((𝓞 K)⁰) K) =
      ((Ideal.relNorm (𝓞 K) I : Ideal (𝓞 K)) : FractionalIdeal ((𝓞 K)⁰) K) := by
  have hI0 : I ≠ 0 := by rwa [Ne, Submodule.zero_eq_bot]
  show ((∏ᶠ w : HeightOneSpectrum (𝓞 L),
      (primeUnit K (placeUnder' K L w) ^ ((placeUnder' K L w).asIdeal.inertiaDeg' w.asIdeal)) ^
        FractionalIdeal.count L w (J : FractionalIdeal ((𝓞 L)⁰) L) : (FractionalIdeal ((𝓞 K)⁰) K)ˣ) :
      FractionalIdeal ((𝓞 K)⁰) K) = _
  rw [hJ, relNorm_eq_finprod K L I hI]
  have hmap := MonoidHom.map_finprod (Units.coeHom (FractionalIdeal ((𝓞 K)⁰) K))
    (hasFiniteMulSupport_raySymbol_factors L
      (fun w => primeUnit K (placeUnder' K L w) ^ ((placeUnder' K L w).asIdeal.inertiaDeg' w.asIdeal))
      (I : FractionalIdeal ((𝓞 L)⁰) L))
  simp only [Units.coeHom_apply] at hmap
  rw [hmap, FractionalIdeal.coeIdeal_finprod ((𝓞 K)⁰) K le_rfl]
  refine finprod_congr fun w => ?_
  rw [FractionalIdeal.count_coe L w hI0, zpow_natCast, Units.val_pow_eq_pow_val,
    Units.val_pow_eq_pow_val, primeUnit_val, FractionalIdeal.coeIdeal_pow, FractionalIdeal.coeIdeal_pow]

end PrincNormAux
p2m_reactivate "P2MW.S_HeckeCharacter_fracRelNormUnit_fadContentHom_projFin_unitsMap_algebraMap.PrincNormAux"

open PrincNormAux in
theorem solution
    (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] (β : Lˣ) :
    fracRelNormUnit K L
        (fadContentHom L (projFin L (Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L) β))) =
      fadContentHom K (projFin K
        (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) (Units.map (Algebra.norm K : L →* K) β))) := by
  set G : Lˣ →* (FractionalIdeal ((𝓞 K)⁰) K)ˣ := (fracRelNormUnit K L).comp ((fadContentHom L).comp
    ((projFin L).comp (Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L)))) with hG
  set H : Lˣ →* (FractionalIdeal ((𝓞 K)⁰) K)ˣ := (fadContentHom K).comp ((projFin K).comp
    ((Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K)).comp (Units.map (Algebra.norm K : L →* K)))) with hH
  change G β = H β

  have key : ∀ (b : 𝓞 L) (hb : (b : L) ≠ 0), G (Units.mk0 (b : L) hb) = H (Units.mk0 (b : L) hb) := by
    intro b hb
    rw [hG, hH]
    simp only [MonoidHom.comp_apply]
    have hb' : b ≠ 0 := fun h => hb (by rw [h]; rfl)
    have hb0 : (Ideal.span {b} : Ideal (𝓞 L)) ≠ ⊥ := by
      rw [Ne, Ideal.span_singleton_eq_bot]; exact hb'
    apply Units.ext
    have hL : ((fadContentHom L (projFin L (Units.map (algebraMap L (AdeleRing (𝓞 L) L) : L →* AdeleRing (𝓞 L) L)
        (Units.mk0 (b : L) hb))) : (FractionalIdeal ((𝓞 L)⁰) L)ˣ) : FractionalIdeal ((𝓞 L)⁰) L) =
        ((Ideal.span {b} : Ideal (𝓞 L)) : FractionalIdeal ((𝓞 L)⁰) L) := by
      rw [HeckeCharacter.coe_fadContentHom_projFin_unitsMap_algebraMap, FractionalIdeal.coeIdeal_span_singleton]
      rfl
    rw [coe_fracRelNormUnit_eq_coe_relNorm K L _ (Ideal.span {b}) hb0 hL,
      HeckeCharacter.coe_fadContentHom_projFin_unitsMap_algebraMap, Ideal.relNorm_singleton,
      FractionalIdeal.coeIdeal_span_singleton, Units.coe_map, Units.val_mk0,
      Algebra.algebraMap_intNorm (K := K) (L := L)]

  obtain ⟨b, c, hc, hbc⟩ := IsFractionRing.div_surjective (A := 𝓞 L) (β : L)
  have hc0 : ((c : 𝓞 L) : L) ≠ 0 := by
    have : (c : 𝓞 L) ≠ 0 := nonZeroDivisors.ne_zero hc
    exact fun h => this (by exact_mod_cast h)
  have hb0 : ((b : 𝓞 L) : L) ≠ 0 := by
    intro h
    apply β.ne_zero
    rw [← hbc]
    change (b : L) / (c : L) = 0
    rw [h, zero_div]
  have hβ : β = Units.mk0 (b : L) hb0 / Units.mk0 (c : L) hc0 := by
    apply Units.ext
    rw [Units.val_div_eq_div_val, Units.val_mk0, Units.val_mk0]
    exact hbc.symm
  rw [hβ, map_div, map_div, key, key]
