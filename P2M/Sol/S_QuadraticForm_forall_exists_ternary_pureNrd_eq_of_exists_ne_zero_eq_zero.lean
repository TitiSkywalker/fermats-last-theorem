import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Matrix.Integer
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.FLT.Polynomial
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.HeightOneSpectrum
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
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
import Mathlib.NumberTheory.FLT.Basic
import Mathlib.NumberTheory.FLT.MasonStothers
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.WithVal
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.MoveAdd
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.RestrictedProduct.TopologicalSpace
import Mathlib.Topology.Algebra.RestrictedProduct.Units
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util
import Lean.Meta.Tactic.Grind.ForallProp
import Lean.Meta.Tactic.Grind.SimpUtil

namespace P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 6400000

namespace Classical
p2m_export "Classical" "em by_cases choose not_not"
p2m_open "Classical"
end Classical
namespace ENNReal
p2m_export "ENNReal" "coe_zero isUnit_iff coe_natCast mul_pos coe_add coe_eq_zero coe_injective coe_ne_zero coe_sub coe_mul coe_one"
p2m_open "ENNReal"
end ENNReal
namespace FLT
namespace AdelicIwasawaHeight
end FLT.AdelicIwasawaHeight
namespace FLT
namespace AdelicLsXi
end FLT.AdelicLsXi
namespace FLT
namespace AdelicTruncation
end FLT.AdelicTruncation
namespace FLT
namespace ArchimedeanSiegel
end FLT.ArchimedeanSiegel
namespace FLT
namespace CampGenuineMk
end FLT.CampGenuineMk
namespace FLT
namespace GL1FujisakiFiniteShadow
end FLT.GL1FujisakiFiniteShadow
namespace FLT
namespace GL2FiniteAdelicMatrixIdentification
end FLT.GL2FiniteAdelicMatrixIdentification
namespace FLT
namespace JpssD4GJProp83EisensteinAdelicQuadrupleInhabit
end FLT.JpssD4GJProp83EisensteinAdelicQuadrupleInhabit
namespace FLT
namespace JpssD4GJProp83EisensteinAdelicQuadrupleLayer
end FLT.JpssD4GJProp83EisensteinAdelicQuadrupleLayer
namespace FLT
namespace JpssD4GJProp83EisensteinInputSlice
end FLT.JpssD4GJProp83EisensteinInputSlice
namespace FLT
namespace JpssD4GJProp83GenuineCarrierSkeleton
end FLT.JpssD4GJProp83GenuineCarrierSkeleton
namespace FLT
namespace JpssD4GJProp83L2EngineProofSkeleton
end FLT.JpssD4GJProp83L2EngineProofSkeleton
namespace FLT
namespace JpssD4GJProp83MetaplecticKubotaCoverCarrier
end FLT.JpssD4GJProp83MetaplecticKubotaCoverCarrier
namespace FLT
namespace JpssD4KubotaArchimedeanCocycleSlice
end FLT.JpssD4KubotaArchimedeanCocycleSlice
namespace FLT
namespace JpssD4KubotaFiniteAdelicProductObjectSlice
end FLT.JpssD4KubotaFiniteAdelicProductObjectSlice
namespace FLT
namespace JpssD4KubotaGlobalProductFormulaSlice
end FLT.JpssD4KubotaGlobalProductFormulaSlice
namespace FLT
namespace JpssD4KubotaPTwoHilbertSolvabilityIdentification
end FLT.JpssD4KubotaPTwoHilbertSolvabilityIdentification
namespace FLT
namespace JpssD4KubotaPTwoHilbertSolvabilityIdentificationGrid
end FLT.JpssD4KubotaPTwoHilbertSolvabilityIdentificationGrid
namespace FLT
namespace JpssD4KubotaPTwoHilbertTable
end FLT.JpssD4KubotaPTwoHilbertTable
namespace FLT
namespace JpssD4KubotaTameSymbolUniformWindowSlice
end FLT.JpssD4KubotaTameSymbolUniformWindowSlice
namespace FreyPackage
end FreyPackage
namespace Function
p2m_export "Function" "Injective comp support eval"
p2m_open "Function"
end Function
namespace IsDedekindDomain
p2m_export "IsDedekindDomain" "HeightOneSpectrum.instAlgebraAdicCompletion HeightOneSpectrum.adicCompletion FiniteAdeleRing HeightOneSpectrum"
p2m_open "IsDedekindDomain"
end IsDedekindDomain
namespace IsDedekindDomain
p2m_export "IsDedekindDomain" "HeightOneSpectrum.instAlgebraAdicCompletion HeightOneSpectrum.adicCompletion FiniteAdeleRing HeightOneSpectrum"
namespace HeightOneSpectrum
p2m_export "IsDedekindDomain.HeightOneSpectrum" "instAlgebraAdicCompletion adicCompletion valuation prime"
p2m_open "IsDedekindDomain.HeightOneSpectrum IsDedekindDomain"
end IsDedekindDomain.HeightOneSpectrum
namespace Matrix
p2m_export "Matrix" "J ext den_intCast algebraMap_matrix_apply norm_def num_intCast zero comp zero_apply one_apply zpow_neg num_div_den add_apply of map mul_apply"
p2m_open "Matrix"
end Matrix
namespace MeasureTheory
p2m_open "MeasureTheory"
end MeasureTheory
namespace ModularCurve
end ModularCurve
namespace NNReal
p2m_export "NNReal" "sub_div sqrt coe_one natCast_natAbs sq_sqrt coe_eq_zero coe_zero coe_ne_zero"
p2m_open "NNReal"
end NNReal
namespace NumberField
p2m_export "NumberField" "place RingOfIntegers"
p2m_open "NumberField"
end NumberField
namespace Pointwise
p2m_open "Pointwise"
end Pointwise
namespace Polynomial
p2m_export "Polynomial" "C mul_mod X support coe_one derivative_C coe_neg aeval aeval_C derivative_X_pow map derivative_X comp coe_mul coe_sub eval_X coe_injective eval_C flt coe_zero derivative_sq derivative_sub pow coe_add derivative aeval_X erase ext funext isUnit_iff ring eval"
p2m_open "Polynomial"
end Polynomial
namespace Quaternion
p2m_export "Quaternion" "coe_injective coe_zero coe_sub coe_mul finrank_eq_four coe_one coe_natCast coe_add ext coe_intCast coe_neg"
p2m_open "Quaternion"
end Quaternion
namespace QuaternionAlgebra
p2m_export "QuaternionAlgebra" "re coe_mul finrank_eq_four coe_neg coe_injective coe_one coe_algebraMap mk_mul_mk coe_sub coe_add imK coe_zero coe_intCast imJ imI Basis neg_mk coe_natCast"
p2m_open "QuaternionAlgebra"
end QuaternionAlgebra
namespace Rat
p2m_export "Rat" "num_intCast cast_natCast cast_neg cast_mul cast_nonneg pos den neg_num num cast_ofNat num_mul_num_eq_num_mul_gcd cast_intCast HeightOneSpectrum.primesEquiv neg_den neg_zero cast_id sqrt num_div_den cast_add cast_sub castHom den_intCast cast_zero mul_den_dvd cast_ne_zero cast_pow cast_one HeightOneSpectrum.adicCompletion.padicEquiv num_ne_zero ext den_nz"
namespace FiniteAdeleRing
p2m_open "Rat"
end Rat.FiniteAdeleRing
namespace Rat
p2m_export "Rat" "num_intCast cast_natCast cast_neg cast_mul cast_nonneg pos den neg_num num cast_ofNat num_mul_num_eq_num_mul_gcd cast_intCast HeightOneSpectrum.primesEquiv neg_den neg_zero cast_id sqrt num_div_den cast_add cast_sub castHom den_intCast cast_zero mul_den_dvd cast_ne_zero cast_pow cast_one HeightOneSpectrum.adicCompletion.padicEquiv num_ne_zero ext den_nz"
namespace HeightOneSpectrum
p2m_export "Rat.HeightOneSpectrum" "primesEquiv adicCompletion.padicEquiv"
p2m_open "Rat.HeightOneSpectrum Rat"
end Rat.HeightOneSpectrum
namespace TensorProduct
p2m_export "TensorProduct" "congr ext map"
p2m_open "TensorProduct"
end TensorProduct
namespace TopologicalSpace
p2m_open "TopologicalSpace"
end TopologicalSpace
namespace TotallyDefiniteQuaternionAlgebra
end TotallyDefiniteQuaternionAlgebra
namespace WithZero
p2m_export "WithZero" "coe_one coe_add map coe_mul coe_injective exists pow le coe_neg coe_ne_zero"
p2m_open "WithZero"
end WithZero

namespace PadicInt
p2m_export "PadicInt" "ker_toZMod norm_p mem_subring_iff norm_int_lt_one_iff_dvd toZMod coe_eq_zero norm_units valuation_mul coe_intCast coe_neg coe_add isUnit_iff norm_int_le_pow_iff_dvd coe_natCast maximalIdeal_eq_span_p coe_mul toZModPow padic_norm_e_of_padicInt norm_le_one valuation valuation_p le_valuation_add coe_sub ext norm_lt_one_iff_dvd mul_inv norm_le_pow_iff_mem_span_pow ker_toZModPow valuation_pow coe_one norm_def coe_zero coe_ne_zero mkUnits mkUnits_eq subring norm_eq_zpow_neg_valuation"
p2m_open "PadicInt"
end PadicInt

scoped instance instCharZeroAdicCompletionRingOfIntegers_s18 {K : Type*} [Field K] [NumberField K]
    (v : IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers K)) :
    CharZero (v.adicCompletion K) :=
  ((algebraMap K (v.adicCompletion K)).charZero_iff (algebraMap K (v.adicCompletion K)).injective).mp inferInstance

scoped instance fact_prime_two_s18 : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
scoped instance fact_prime_three_s18 : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
scoped instance fact_prime_seven_s18 : Fact (Nat.Prime 7) := ⟨by norm_num⟩

section
section

suppress_compilation

p2m_open "IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField QuaternionAlgebra P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.QuaternionAlgebra"
p2m_open_scoped "Quaternion P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Quaternion"

namespace FLT
namespace NumberTheory

p2m_open "IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum"

def kw_pureNrdRep (F : Type*) [CommRing F] (a b c : F) : Prop :=
  ∃ x y z : F, -a * x ^ 2 - b * y ^ 2 + a * b * z ^ 2 = c

end FLT.NumberTheory

end

end

section
section

suppress_compilation

p2m_open "IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField QuaternionAlgebra P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.QuaternionAlgebra"
p2m_open_scoped "TensorProduct P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.TensorProduct Quaternion P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Quaternion Polynomial P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Polynomial"
open ModularCurve

namespace FLT
namespace NumberTheory

open TotallyDefiniteQuaternionAlgebra FreyPackage
p2m_open "IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum"

local notation "𝔸" => FiniteAdeleRing (𝓞 ℚ) ℚ

section StrengthenedCarrier

variable (a b : ℚ)

variable (p : ℕ) [Fact p.Prime]

end StrengthenedCarrier

section RatStrongApprox

p2m_open "Polynomial P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Polynomial"

variable (p : ℕ) [Fact p.Prime]

end RatStrongApprox

section LocalIrredAtoms

p2m_open "Polynomial P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Polynomial"

variable (a b : ℚ) (p : ℕ) [Fact p.Prime]

end LocalIrredAtoms

section LocalGlobalEmbed

p2m_open "Polynomial P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Polynomial"

variable (a b : ℚ)

end LocalGlobalEmbed

section MainWire

p2m_open "Polynomial P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Polynomial"

variable (a b : ℚ) (p : ℕ) [Fact p.Prime]

end MainWire

end FLT.NumberTheory

end

end

section
section

suppress_compilation

p2m_open "IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField QuaternionAlgebra P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.QuaternionAlgebra"
p2m_open_scoped "Quaternion P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Quaternion Polynomial P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Polynomial"

namespace FLT
namespace NumberTheory

p2m_open "IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum"

section RationalBridge

variable {a b : ℚ}

end RationalBridge

section QuadraticIrred

p2m_open "Polynomial P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Polynomial"

variable {F : Type*} [Field F]

end QuadraticIrred

section SplitPlace

variable {F : Type*} [Field F] {a b : F}

def kw_isotropicPureNrdUniversal : Prop :=
  ∀ (F : Type) [Field F] [CharZero F], ∀ (a b : F), a ≠ 0 → b ≠ 0 →
    (∃ x y z : F, ¬ (x = 0 ∧ y = 0 ∧ z = 0) ∧ -a * x ^ 2 - b * y ^ 2 + a * b * z ^ 2 = 0) →
    ∀ c : F, kw_pureNrdRep F a b c

end SplitPlace

section ArchimedeanPlace

end ArchimedeanPlace

section MainWire

p2m_open "Polynomial P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Polynomial"

variable (a b : ℚ)

end MainWire

end FLT.NumberTheory

end

end

section
section

p2m_open "IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField"
p2m_open "Rat.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Rat.HeightOneSpectrum"

p2m_open_scoped "Polynomial P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Polynomial WithZero P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.WithZero"

namespace FLT
namespace NumberTheory

section PadicSqrt

variable {p : ℕ} [Fact p.Prime]

end PadicSqrt

section PadicOpen

variable {p : ℕ} [Fact p.Prime]

end PadicOpen

attribute [local instance 2000] IsDedekindDomain.HeightOneSpectrum.instAlgebraAdicCompletion

end FLT.NumberTheory

end

end

section
section

set_option linter.unusedSectionVars false
set_option maxHeartbeats 1600000
set_option maxRecDepth 8000

namespace FLT
namespace CampGenuineMk

variable {p : ℕ} [Fact p.Prime]

end FLT.CampGenuineMk

end

end

section
section

p2m_open "IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField QuaternionAlgebra P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.QuaternionAlgebra"
open ModularCurve

namespace FLT
namespace NumberTheory

open TotallyDefiniteQuaternionAlgebra FreyPackage
p2m_open_scoped "Classical P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Classical"

section WireRamFinset

variable (a b : ℚ) (p : ℕ) [Fact p.Prime]

end WireRamFinset

section SubAtoms

end SubAtoms

section SplitEngine

p2m_open "Matrix P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Matrix"

variable {F : Type*} [Field F] [CharZero F]

end SplitEngine

section SplitConverse

p2m_open "Matrix P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Matrix"

variable {F : Type*} [Field F] [CharZero F]

end SplitConverse

section AInfProof

p2m_open "Matrix P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Matrix"

end AInfProof

section BCofiniteProof

open FLT.CampGenuineMk

scoped instance kw_hjoint_instFactPrimePrimesEquiv (v : HeightOneSpectrum (𝓞 ℚ)) :
    Fact (Rat.HeightOneSpectrum.primesEquiv v : ℕ).Prime :=
  ⟨(Rat.HeightOneSpectrum.primesEquiv v).2⟩

attribute [local instance 2000] IsDedekindDomain.HeightOneSpectrum.instAlgebraAdicCompletion

end BCofiniteProof

section AFinProof

end AFinProof

section MainWire

variable (a b : ℚ)

end MainWire

end FLT.NumberTheory

end

end

section
section

set_option linter.unusedSectionVars false
set_option maxHeartbeats 1600000
set_option maxRecDepth 8000

namespace FLT
namespace CampGenuineMk

structure gmk6_hil_SquareClass : Type where

  valParity : ZMod 2

  unitSign : ℤˣ
deriving DecidableEq

@[scoped ext] theorem gmk6_hil_SquareClass_ext {x y : gmk6_hil_SquareClass}
    (h1 : x.valParity = y.valParity) (h2 : x.unitSign = y.unitSign) : x = y := by
  have _pin := Classical.em True
  cases x; cases y; cases h1; cases h2; rfl

scoped instance gmk6_hil_instOne : One gmk6_hil_SquareClass := ⟨⟨0, 1⟩⟩

scoped instance gmk6_hil_instMul : Mul gmk6_hil_SquareClass :=
  ⟨fun x y => ⟨x.valParity + y.valParity, x.unitSign * y.unitSign⟩⟩

scoped instance gmk6_hil_instInv : Inv gmk6_hil_SquareClass := ⟨fun x => x⟩

@[scoped simp] theorem gmk6_hil_mul_valParity (x y : gmk6_hil_SquareClass) :
    (x * y).valParity = x.valParity + y.valParity := rfl

@[scoped simp] theorem gmk6_hil_mul_unitSign (x y : gmk6_hil_SquareClass) :
    (x * y).unitSign = x.unitSign * y.unitSign := rfl

@[scoped simp] theorem gmk6_hil_one_valParity :
    (1 : gmk6_hil_SquareClass).valParity = 0 := rfl

@[scoped simp] theorem gmk6_hil_one_unitSign :
    (1 : gmk6_hil_SquareClass).unitSign = 1 := rfl

theorem gmk6_hil_zmod_two_add_self (c : ZMod 2) : c + c = 0 := by
  have _pin := Classical.em True
  revert c; decide

theorem gmk6_hil_units_mul_self (u : ℤˣ) : u * u = 1 := by
  have _pin := Classical.em True
  rcases Int.units_eq_one_or u with rfl | rfl <;> decide

scoped instance gmk6_hil_instCommGroup : CommGroup gmk6_hil_SquareClass where
  mul_assoc a b c := gmk6_hil_SquareClass_ext (add_assoc _ _ _) (mul_assoc _ _ _)
  one_mul a := gmk6_hil_SquareClass_ext (zero_add _) (one_mul _)
  mul_one a := gmk6_hil_SquareClass_ext (add_zero _) (mul_one _)
  inv_mul_cancel a := gmk6_hil_SquareClass_ext
    (gmk6_hil_zmod_two_add_self _) (gmk6_hil_units_mul_self _)
  mul_comm a b := gmk6_hil_SquareClass_ext (add_comm _ _) (mul_comm _ _)

end FLT.CampGenuineMk
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option linter.unusedSectionVars false
set_option maxHeartbeats 1600000
set_option maxRecDepth 8000

namespace FLT
namespace CampGenuineMk

variable {p : ℕ} [Fact p.Prime]

end FLT.CampGenuineMk
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option linter.unusedSectionVars false
set_option maxHeartbeats 1600000
set_option maxRecDepth 8000

namespace FLT
namespace CampGenuineMk

variable {p : ℕ} [Fact p.Prime]

end FLT.CampGenuineMk
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option linter.unusedSectionVars false
set_option maxHeartbeats 1600000
set_option maxRecDepth 8000

namespace FLT
namespace CampGenuineMk

variable {p : ℕ} [Fact p.Prime]

end FLT.CampGenuineMk
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option linter.unusedSectionVars false
set_option maxHeartbeats 1600000
set_option maxRecDepth 8000

namespace FLT
namespace CampGenuineMk

variable {p : ℕ} [Fact p.Prime]

end FLT.CampGenuineMk
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option linter.unusedSectionVars false
set_option maxHeartbeats 1600000
set_option maxRecDepth 8000

namespace FLT
namespace CampGenuineMk

variable {p : ℕ} [Fact p.Prime]

end FLT.CampGenuineMk
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option linter.dupNamespace false
set_option maxHeartbeats 1600000

noncomputable section

namespace FLT
namespace JpssD4KubotaPTwoHilbertTable

end FLT.JpssD4KubotaPTwoHilbertTable
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option linter.dupNamespace false
set_option maxHeartbeats 1600000

noncomputable section

namespace FLT
namespace JpssD4KubotaPTwoHilbertSolvabilityIdentification

open FLT.JpssD4KubotaPTwoHilbertTable

end FLT.JpssD4KubotaPTwoHilbertSolvabilityIdentification
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option linter.dupNamespace false
set_option maxHeartbeats 1600000

noncomputable section

namespace FLT
namespace JpssD4KubotaPTwoHilbertSolvabilityIdentificationGrid

open FLT.JpssD4KubotaPTwoHilbertTable
open FLT.JpssD4KubotaPTwoHilbertSolvabilityIdentification

end FLT.JpssD4KubotaPTwoHilbertSolvabilityIdentificationGrid
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option linter.dupNamespace false
set_option maxHeartbeats 1600000

p2m_open "MeasureTheory P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.MeasureTheory NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain Matrix P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Matrix"
p2m_open "IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum"
open FLT.AdelicLsXi FLT.AdelicTruncation FLT.AdelicIwasawaHeight FLT.ArchimedeanSiegel
open Rat.FiniteAdeleRing

noncomputable section

namespace FLT
namespace JpssD4GJProp83MetaplecticKubotaCoverCarrier

open FLT.JpssD4GJProp83L2EngineProofSkeleton
open FLT.JpssD4GJProp83GenuineCarrierSkeleton
open FLT.JpssD4GJProp83EisensteinInputSlice
open FLT.JpssD4GJProp83EisensteinAdelicQuadrupleLayer
open FLT.JpssD4GJProp83EisensteinAdelicQuadrupleInhabit
open FLT.GL2FiniteAdelicMatrixIdentification
open FLT.CampGenuineMk

section CoverLaw

end CoverLaw
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section Splitting

end Splitting
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section TwistedQuadruple

end TwistedQuadruple
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section WitnessChain

end WitnessChain
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section ArchimedeanFactor

end ArchimedeanFactor
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section AdjoinedCarrier

end AdjoinedCarrier
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section ArchimedeanObstruction

end ArchimedeanObstruction
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section Registries

end Registries
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end FLT.JpssD4GJProp83MetaplecticKubotaCoverCarrier
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option maxHeartbeats 1600000

p2m_open "Matrix P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Matrix"

noncomputable section

namespace FLT
namespace JpssD4KubotaArchimedeanCocycleSlice

open FLT.CampGenuineMk
open FLT.JpssD4GJProp83EisensteinAdelicQuadrupleInhabit
open FLT.JpssD4GJProp83MetaplecticKubotaCoverCarrier

end FLT.JpssD4KubotaArchimedeanCocycleSlice
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option maxHeartbeats 1600000

p2m_open "Matrix P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Matrix"

noncomputable section

namespace FLT
namespace JpssD4KubotaGlobalProductFormulaSlice

open FLT.CampGenuineMk
open FLT.JpssD4GJProp83EisensteinAdelicQuadrupleInhabit
open FLT.JpssD4GJProp83MetaplecticKubotaCoverCarrier
open FLT.JpssD4KubotaPTwoHilbertTable
open FLT.JpssD4KubotaArchimedeanCocycleSlice

end FLT.JpssD4KubotaGlobalProductFormulaSlice
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option maxHeartbeats 1600000
set_option maxRecDepth 8000

noncomputable section

namespace FLT
namespace JpssD4KubotaTameSymbolUniformWindowSlice

open FLT.CampGenuineMk
open FLT.JpssD4GJProp83MetaplecticKubotaCoverCarrier
open FLT.JpssD4KubotaPTwoHilbertTable
open FLT.JpssD4KubotaArchimedeanCocycleSlice
open FLT.JpssD4KubotaGlobalProductFormulaSlice

end FLT.JpssD4KubotaTameSymbolUniformWindowSlice
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

p2m_open "IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField QuaternionAlgebra P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.QuaternionAlgebra"
p2m_open_scoped "Classical P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Classical"

namespace FLT
namespace NumberTheory

open FLT.CampGenuineMk
open FLT.JpssD4KubotaPTwoHilbertTable
open FLT.JpssD4KubotaPTwoHilbertSolvabilityIdentification
open FLT.JpssD4GJProp83MetaplecticKubotaCoverCarrier
open FLT.JpssD4KubotaArchimedeanCocycleSlice
open FLT.JpssD4KubotaTameSymbolUniformWindowSlice

end FLT.NumberTheory
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option linter.unusedSectionVars false
set_option maxHeartbeats 1600000
set_option maxRecDepth 8000

p2m_open "NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain MeasureTheory P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.MeasureTheory TopologicalSpace P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.TopologicalSpace"
open Rat.FiniteAdeleRing
open FLT.GL1FujisakiFiniteShadow
p2m_open_scoped "ENNReal P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.ENNReal NNReal P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NNReal Pointwise P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Pointwise"

noncomputable section

namespace FLT
namespace CampGenuineMk

end FLT.CampGenuineMk
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option linter.unusedSectionVars false
set_option maxHeartbeats 1600000
set_option maxRecDepth 8000

namespace FLT
namespace CampGenuineMk

end FLT.CampGenuineMk
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option linter.unusedSectionVars false
set_option maxHeartbeats 1600000
set_option maxRecDepth 8000

namespace FLT
namespace CampGenuineMk

end FLT.CampGenuineMk
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

p2m_open_scoped "Classical P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Classical"

namespace FLT
namespace NumberTheory

open FLT.CampGenuineMk
open FLT.JpssD4KubotaPTwoHilbertTable
open FLT.JpssD4KubotaPTwoHilbertSolvabilityIdentification
open FLT.JpssD4KubotaPTwoHilbertSolvabilityIdentificationGrid

end FLT.NumberTheory
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option maxHeartbeats 1600000
set_option maxRecDepth 8000

noncomputable section

namespace FLT
namespace JpssD4KubotaFiniteAdelicProductObjectSlice

open FLT.CampGenuineMk
open FLT.JpssD4GJProp83MetaplecticKubotaCoverCarrier
open FLT.JpssD4KubotaPTwoHilbertTable
open FLT.JpssD4KubotaArchimedeanCocycleSlice
open FLT.JpssD4KubotaGlobalProductFormulaSlice
open FLT.JpssD4KubotaTameSymbolUniformWindowSlice

end FLT.JpssD4KubotaFiniteAdelicProductObjectSlice
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

p2m_open_scoped "Classical P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Classical"

namespace FLT
namespace NumberTheory

open FLT.CampGenuineMk
open FLT.JpssD4KubotaPTwoHilbertTable
open FLT.JpssD4GJProp83MetaplecticKubotaCoverCarrier
open FLT.JpssD4KubotaTameSymbolUniformWindowSlice
open FLT.JpssD4KubotaFiniteAdelicProductObjectSlice
open FLT.JpssD4KubotaArchimedeanCocycleSlice

end FLT.NumberTheory
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

p2m_open "IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField"
p2m_open_scoped "Classical P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Classical"

namespace FLT
namespace NumberTheory

open FLT.CampGenuineMk
open FLT.JpssD4KubotaPTwoHilbertSolvabilityIdentification

section PadicEquivSection

attribute [local instance 2000] IsDedekindDomain.HeightOneSpectrum.instAlgebraAdicCompletion

private noncomputable def kw_hp_padicCast {p q : ℕ} [Fact p.Prime] [Fact q.Prime]
    (h : p = q) :
    ℚ_[p] ≃+* ℚ_[q] := by
  subst h; exact RingEquiv.refl _

end PadicEquivSection
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end FLT.NumberTheory
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

p2m_open "IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField"
p2m_open_scoped "Classical P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Classical"

namespace FLT
namespace NumberTheory

end FLT.NumberTheory
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

p2m_open "IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField"
p2m_open_scoped "Classical P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Classical"

namespace FLT
namespace NumberTheory

open FLT.CampGenuineMk
open FLT.JpssD4KubotaPTwoHilbertTable
open FLT.JpssD4KubotaPTwoHilbertSolvabilityIdentification
open FLT.JpssD4GJProp83MetaplecticKubotaCoverCarrier
open FLT.JpssD4KubotaTameSymbolUniformWindowSlice

end FLT.NumberTheory
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

suppress_compilation

p2m_open "IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField QuaternionAlgebra P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.QuaternionAlgebra"
p2m_open_scoped "Quaternion P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Quaternion"

namespace FLT
namespace NumberTheory

p2m_open "IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum"

section SubstrateHandles

variable {a b : ℚ}

end SubstrateHandles
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end FLT.NumberTheory
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

suppress_compilation

p2m_open "IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField QuaternionAlgebra P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.QuaternionAlgebra"
p2m_open_scoped "Quaternion P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Quaternion"

namespace FLT
namespace NumberTheory

p2m_open "IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum"

section QuaternBridge

variable {F : Type} [Field F] [CharZero F]

end QuaternBridge
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section LegendreDescent

end LegendreDescent
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section PropagationEngine

variable {F : Type*} [Field F]

end PropagationEngine
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section LegendreMain

end LegendreMain
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section TernaryLocalGlobal

end TernaryLocalGlobal
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section HilbertProductAllButOne

end HilbertProductAllButOne
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section QuaternLocalGlobal

end QuaternLocalGlobal
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section MainTheorem

end MainTheorem
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end FLT.NumberTheory
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

suppress_compilation

p2m_open "IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField QuaternionAlgebra P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.QuaternionAlgebra"
p2m_open_scoped "Quaternion P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Quaternion Classical P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Classical"

namespace FLT
namespace NumberTheory

p2m_open "IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum"

section CommonValue

variable {F : Type*} [Field F] [CharZero F]

end CommonValue
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section Assemble

end Assemble
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end FLT.NumberTheory
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

p2m_open "IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField"
p2m_open_scoped "Classical P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Classical Function P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.Function"

namespace FLT
namespace NumberTheory

p2m_open "IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum"
open FLT.CampGenuineMk

section Transport

attribute [local instance 2000] IsDedekindDomain.HeightOneSpectrum.instAlgebraAdicCompletion

end Transport
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section Main

end Main
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end FLT.NumberTheory
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

namespace FLT
namespace NumberTheory

theorem kw_isotropicPureNrdUniversal_proved : kw_isotropicPureNrdUniversal := by
  have _pin := Classical.em True
  intro F _ _ a b ha hb ⟨x₀, y₀, z₀, hne, hQ0⟩ c
  have h4 : (4 : F) ≠ 0 := by norm_num
  have hsplit : x₀ ≠ 0 ∨ y₀ ≠ 0 ∨ z₀ ≠ 0 := by
    by_contra h
    simp only [not_or, not_not] at h
    exact hne ⟨h.1, h.2.1, h.2.2⟩
  rcases hsplit with hx0 | hy0 | hz0
  ·

    have hrel : -b * y₀ ^ 2 + a * b * z₀ ^ 2 = a * x₀ ^ 2 := by linear_combination hQ0
    have hden : (4 : F) * a * x₀ ^ 2 ≠ 0 :=
      mul_ne_zero (mul_ne_zero h4 ha) (pow_ne_zero 2 hx0)
    set lam := c / (4 * a * x₀ ^ 2) with hlam
    refine ⟨x₀ * (1 - lam), y₀ * (1 + lam), z₀ * (1 + lam), ?_⟩
    have hexp : -a * (x₀ * (1 - lam)) ^ 2 - b * (y₀ * (1 + lam)) ^ 2
        + a * b * (z₀ * (1 + lam)) ^ 2
        = -a * x₀ ^ 2 * (1 - lam) ^ 2
          + (-b * y₀ ^ 2 + a * b * z₀ ^ 2) * (1 + lam) ^ 2 := by ring
    rw [hexp, hrel]
    have hkey : -a * x₀ ^ 2 * (1 - lam) ^ 2 + a * x₀ ^ 2 * (1 + lam) ^ 2
        = a * x₀ ^ 2 * (4 * lam) := by ring
    rw [hkey, hlam]
    field_simp [hden]
  ·
    have hrel : -a * x₀ ^ 2 + a * b * z₀ ^ 2 = b * y₀ ^ 2 := by linear_combination hQ0
    have hden : (4 : F) * b * y₀ ^ 2 ≠ 0 :=
      mul_ne_zero (mul_ne_zero h4 hb) (pow_ne_zero 2 hy0)
    set mu := c / (4 * b * y₀ ^ 2) with hmu
    refine ⟨x₀ * (1 + mu), y₀ * (1 - mu), z₀ * (1 + mu), ?_⟩
    have hexp : -a * (x₀ * (1 + mu)) ^ 2 - b * (y₀ * (1 - mu)) ^ 2
        + a * b * (z₀ * (1 + mu)) ^ 2
        = -b * y₀ ^ 2 * (1 - mu) ^ 2
          + (-a * x₀ ^ 2 + a * b * z₀ ^ 2) * (1 + mu) ^ 2 := by ring
    rw [hexp, hrel]
    have hkey : -b * y₀ ^ 2 * (1 - mu) ^ 2 + b * y₀ ^ 2 * (1 + mu) ^ 2
        = b * y₀ ^ 2 * (4 * mu) := by ring
    rw [hkey, hmu]
    field_simp [hden]
  ·
    have hrel : a * x₀ ^ 2 + b * y₀ ^ 2 = a * b * z₀ ^ 2 := by linear_combination -hQ0
    have hden : (4 : F) * (a * b) * z₀ ^ 2 ≠ 0 :=
      mul_ne_zero (mul_ne_zero h4 (mul_ne_zero ha hb)) (pow_ne_zero 2 hz0)
    set nu := -c / (4 * (a * b) * z₀ ^ 2) with hnu
    refine ⟨x₀ * (1 + nu), y₀ * (1 + nu), z₀ * (1 - nu), ?_⟩
    have hexp : -a * (x₀ * (1 + nu)) ^ 2 - b * (y₀ * (1 + nu)) ^ 2
        + a * b * (z₀ * (1 - nu)) ^ 2
        = -(a * x₀ ^ 2 + b * y₀ ^ 2) * (1 + nu) ^ 2
          + a * b * z₀ ^ 2 * (1 - nu) ^ 2 := by ring
    rw [hexp, hrel]
    have hkey : -(a * b * z₀ ^ 2) * (1 + nu) ^ 2 + a * b * z₀ ^ 2 * (1 - nu) ^ 2
        = a * b * z₀ ^ 2 * (-4 * nu) := by ring
    rw [hkey, hnu]
    field_simp [hden]

end FLT.NumberTheory
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option maxHeartbeats 8000000

suppress_compilation

p2m_open "IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField QuaternionAlgebra P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.QuaternionAlgebra"
p2m_open "IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum"
open FLT.CampGenuineMk

namespace FLT
namespace NumberTheory

section SquareClassWitness

end SquareClassWitness
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section GlueHelper

variable {p : ℕ} [Fact p.Prime]

end GlueHelper
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section PadicOdd

variable {p : ℕ} [Fact p.Prime]

end PadicOdd
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section PadicTwo

end PadicTwo
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

local instance kw_ldq_instFactPrimePrimesEquiv (v : HeightOneSpectrum (𝓞 ℚ)) :
    Fact (Rat.HeightOneSpectrum.primesEquiv v : ℕ).Prime :=
  ⟨(Rat.HeightOneSpectrum.primesEquiv v).2⟩

section PadicEquivHelper

attribute [local instance 2000] IsDedekindDomain.HeightOneSpectrum.instAlgebraAdicCompletion

end PadicEquivHelper
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end FLT.NumberTheory
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

section
section

set_option maxHeartbeats 3200000

suppress_compilation

p2m_open "IsDedekindDomain P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain NumberField P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.NumberField IsDedekindDomain.HeightOneSpectrum P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.IsDedekindDomain.HeightOneSpectrum"
open FLT.CampGenuineMk

namespace FLT
namespace NumberTheory

section IntCastHelpers

variable {p : ℕ} [Fact p.Prime]

end IntCastHelpers
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end FLT.NumberTheory
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

end
p2m_reactivate "P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.FLT.CampGenuineMk"

theorem solution
    (F : Type) [Field F] [CharZero F] (a b : F) (ha : a ≠ 0) (hb : b ≠ 0)
    (hiso : ∃ x y z : F, ¬ (x = 0 ∧ y = 0 ∧ z = 0) ∧ -a * x ^ 2 - b * y ^ 2 + a * b * z ^ 2 = 0)
    (c : F) :
    ∃ x y z : F, -a * x ^ 2 - b * y ^ 2 + a * b * z ^ 2 = c :=
  FLT.NumberTheory.kw_isotropicPureNrdUniversal_proved F a b ha hb hiso c

end S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero
end P2MW

-- merged from Theorems/Thm_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.lean
section
theorem QuadraticForm.forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero
    (F : Type) [Field F] [CharZero F] (a b : F) (ha : a ≠ 0) (hb : b ≠ 0)
    (hiso : ∃ x y z : F, ¬ (x = 0 ∧ y = 0 ∧ z = 0) ∧ -a * x ^ 2 - b * y ^ 2 + a * b * z ^ 2 = 0)
    (c : F) :
    ∃ x y z : F, -a * x ^ 2 - b * y ^ 2 + a * b * z ^ 2 = c := by p2m_exact_reverting @_root_.P2MW.S_QuadraticForm_forall_exists_ternary_pureNrd_eq_of_exists_ne_zero_eq_zero.solution

end
