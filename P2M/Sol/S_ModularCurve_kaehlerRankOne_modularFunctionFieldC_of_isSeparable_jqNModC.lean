import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Algebra.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.WeakDual
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Pi
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_DivisorClassGroup
import Definitions.Def_ModularCurve_JqCoeff
import Theorems.Thm_ModularCurve_transcendental_jqModC
namespace P2MW.S_ModularCurve_kaehlerRankOne_modularFunctionFieldC_of_isSeparable_jqNModC
open AlgebraicCurve ModularCurve KaehlerDifferential IntermediateField Polynomial TensorProduct Module
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 6400000

noncomputable section

namespace KaehlerBridge

variable (K : Type*) [Field K]

def kaehlerPolynomialBasis : Basis Unit K[X] Ω[K[X]⁄K] :=
  (Basis.singleton Unit K[X]).map (KaehlerDifferential.polynomialEquiv K).symm

scoped instance instFormallyEtalePolynomialRatFunc : Algebra.FormallyEtale K[X] (RatFunc K) :=
  Algebra.FormallyEtale.of_isLocalization (nonZeroDivisors K[X])

def kaehlerRatFuncBasis : Basis Unit (RatFunc K) Ω[(RatFunc K)⁄K] :=
  ((kaehlerPolynomialBasis K).baseChange (RatFunc K)).map
    (KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale K K[X] (RatFunc K))

variable {F : Type*} [Field F] [Algebra K F]

def kaehlerOfRatFuncTowerBasis [Algebra (RatFunc K) F] [IsScalarTower K (RatFunc K) F]
    [Algebra.IsSeparable (RatFunc K) F] : Basis Unit F Ω[F⁄K] :=
  haveI : Algebra.FormallyEtale (RatFunc K) F := Algebra.FormallyEtale.of_isSeparable _ _
  ((kaehlerRatFuncBasis K).baseChange F).map
    (KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale K (RatFunc K) F)

theorem kaehlerRankOne_of_ratFuncTower [Algebra (RatFunc K) F] [IsScalarTower K (RatFunc K) F]
    [Algebra.IsSeparable (RatFunc K) F] :
    Module.Free F Ω[F⁄K] ∧ Module.finrank F Ω[F⁄K] = 1 :=
  ⟨Module.Free.of_basis (kaehlerOfRatFuncTowerBasis K),
    (Module.finrank_eq_card_basis (kaehlerOfRatFuncTowerBasis K)).trans (by simp)⟩

variable {K}

theorem kaehlerRankOne_of_transcendental {x : F} (htr : Transcendental K x)
    (hsep : Algebra.IsSeparable K⟮x⟯ F) :
    Module.Free F Ω[F⁄K] ∧ Module.finrank F Ω[F⁄K] = 1 := by
  haveI := hsep
  let e : RatFunc K ≃ₐ[K] K⟮x⟯ := RatFunc.algEquivOfTranscendental x htr
  letI : Algebra (RatFunc K) F :=
    ((algebraMap K⟮x⟯ F).comp e.toAlgHom.toRingHom).toAlgebra
  have hsq : RingHom.comp (algebraMap (RatFunc K) F)
        (e.symm.toRingEquiv : K⟮x⟯ →+* RatFunc K)
      = RingHom.comp (RingEquiv.refl F : F →+* F) (algebraMap K⟮x⟯ F) := by
    refine RingHom.ext fun a => ?_
    show algebraMap K⟮x⟯ F (e (e.symm a)) = algebraMap K⟮x⟯ F a
    rw [e.apply_symm_apply]
  haveI : IsScalarTower K (RatFunc K) F :=
    IsScalarTower.of_algebraMap_eq fun a => by
      show algebraMap K F a = algebraMap K⟮x⟯ F (e (algebraMap K (RatFunc K) a))
      rw [e.commutes, ← IsScalarTower.algebraMap_apply]
  haveI : Algebra.IsSeparable (RatFunc K) F :=
    Algebra.IsSeparable.of_equiv_equiv e.symm.toRingEquiv (RingEquiv.refl F) hsq
  exact kaehlerRankOne_of_ratFuncTower K

end KaehlerBridge
p2m_reactivate "P2MW.S_ModularCurve_kaehlerRankOne_modularFunctionFieldC_of_isSeparable_jqNModC.KaehlerBridge"

open KaehlerBridge in
theorem solution (K : Type*) [Field K] (N : ℕ) [NeZero N]
    (hsep : IsSeparable (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K)))
      (jqNModC K N)) :
    Module.Free (modularFunctionFieldC K N) Ω[(modularFunctionFieldC K N)⁄K]
      ∧ Module.finrank (modularFunctionFieldC K N) Ω[(modularFunctionFieldC K N)⁄K] = 1 := by
  set F := modularFunctionFieldC K N with hF
  let jF : F := ⟨jqModC K, jqModC_mem K N⟩
  let jNF : F := ⟨jqNModC K N, jqNModC_mem K N⟩
  have htr : Transcendental K jF := by
    intro halg
    exact (transcendental_jqModC K) (halg.algHom (IsScalarTower.toAlgHom K F (LaurentSeries K)))
  have hsepAlg : Algebra.IsSeparable (K⟮jF⟯ : IntermediateField K F) F := by
    let L := LaurentSeries K
    let φ : F →ₐ[K] L := IsScalarTower.toAlgHom K F L
    have hφ : Function.Injective φ := Subtype.val_injective

    have hsepF : IsSeparable (K⟮jF⟯ : IntermediateField K F) jNF := by
      have hmap : (K⟮jF⟯ : IntermediateField K F).toSubalgebra.map φ
          = (K⟮jqModC K⟯ : IntermediateField K L).toSubalgebra := by
        rw [← IntermediateField.toSubalgebra_map, IntermediateField.adjoin_map,
          Set.image_singleton]
        rfl
      let eMI := (K⟮jF⟯ : IntermediateField K F).toSubalgebra.equivMapOfInjective φ hφ
      let eOE := Subalgebra.equivOfEq _ _ hmap
      let e : (K⟮jqModC K⟯ : IntermediateField K L) ≃ₐ[K] (K⟮jF⟯ : IntermediateField K F) :=
        (eMI.trans eOE).symm
      have hcompat : ∀ a, φ ↑(e a) = (a : L) := fun a => by
        have step : eMI (e a) = eOE.symm a := eMI.apply_symm_apply (eOE.symm a)
        calc φ ↑(e a)
            = ↑(eMI (e a)) := (Subalgebra.coe_equivMapOfInjective_apply _ _ hφ _).symm
          _ = ↑(eOE.symm a) := by rw [step]
          _ = (a : L) := rfl
      refine (Polynomial.Separable.map hsep (f := e.toRingEquiv.toRingHom)).of_dvd (minpoly.dvd _ jNF ?_)
      have key : (φ : ↥F →+* L)
          (Polynomial.aeval jNF
            ((minpoly ↥K⟮jqModC K⟯ (jqNModC K N)).map
              e.toRingEquiv.toRingHom)) = 0 := by
        rw [Polynomial.aeval_def, Polynomial.eval₂_map, Polynomial.hom_eval₂]
        have hrh : ((φ : ↥F →+* L).comp ((algebraMap ↥K⟮jF⟯ ↥F).comp
              e.toRingEquiv.toRingHom))
            = algebraMap ↥K⟮jqModC K⟯ L :=
          RingHom.ext fun a => hcompat a
        rw [hrh]; exact minpoly.aeval _ _
      exact hφ (by rw [map_zero]; exact key)

    have hgen : (K⟮jF⟯ : IntermediateField K F)⟮jNF⟯
        = (⊤ : IntermediateField (K⟮jF⟯ : IntermediateField K F) F) := by
      have hadj2 : IntermediateField.adjoin K ({jF, jNF} : Set F) = ⊤ := by
        have hmap2 : (IntermediateField.adjoin K ({jF, jNF} : Set F)).map φ = F := by
          rw [IntermediateField.adjoin_map, Set.image_insert_eq, Set.image_singleton]
          rfl
        rw [eq_top_iff]; intro y _
        have hy : (y : L) ∈ (IntermediateField.adjoin K ({jF, jNF} : Set F)).map φ := by
          rw [hmap2]; exact y.2
        obtain ⟨w, hw, hφw⟩ := (IntermediateField.mem_map _).mp hy
        exact (hφ (show φ w = φ y from hφw) : w = y) ▸ hw
      have hset : ({jF, jNF} : Set F) = {jF} ∪ {jNF} := Set.insert_eq _ _
      rw [hset, ← IntermediateField.adjoin_adjoin_left] at hadj2
      haveI : IsScalarTower K (K⟮jF⟯ : IntermediateField K F) F := by infer_instance
      exact IntermediateField.restrictScalars_injective K
        (hadj2.trans (IntermediateField.restrictScalars_top (K := K)).symm)

    haveI hadj : Algebra.IsSeparable (K⟮jF⟯ : IntermediateField K F)
        ((K⟮jF⟯ : IntermediateField K F)⟮jNF⟯) :=
      (IntermediateField.isSeparable_adjoin_simple_iff_isSeparable _ _).mpr hsepF
    haveI htop : Algebra.IsSeparable (K⟮jF⟯ : IntermediateField K F)
        (⊤ : IntermediateField (K⟮jF⟯ : IntermediateField K F) F) := hgen ▸ hadj
    exact AlgEquiv.Algebra.isSeparable
      (IntermediateField.topEquiv (F := (K⟮jF⟯ : IntermediateField K F)) (E := F))
  exact kaehlerRankOne_of_transcendental htr hsepAlg
