import Definitions.Def_AlgebraicCurve_DivisorClassGroup
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.Polynomial.Derivation
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.Convex
import Mathlib.Data.Nat.Squarefree
import Mathlib.FieldTheory.RatFunc.AsPolynomial
import Mathlib.Geometry.Manifold.Algebra.Structures
import Mathlib.Geometry.Manifold.ContMDiff.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import Mathlib.GroupTheory.ArchimedeanDensely
import Mathlib.LinearAlgebra.Charpoly.BaseChange
import Mathlib.LinearAlgebra.FreeModule.IdealQuotient
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.Order.Partition.Finpartition
import Mathlib.RingTheory.Norm.Transitivity
import Mathlib.RingTheory.TensorProduct.IsBaseChangePi
import Mathlib.Topology.Algebra.Group.ClosedSubgroup
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.ContinuousMap.Ordered
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basis
import Mathlib.LinearAlgebra.TensorAlgebra.Basis
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.LinearAlgebra.FreeAlgebra
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util
namespace P2MW.S_AlgebraicCurve_Place_exists_equiv_comap_eq_and_ord_eq_and_deg_eq_of_ringEquiv

set_option autoImplicit false

open AlgebraicCurve

noncomputable section

namespace PlaceTransport

variable {K K' F F' : Type} [Field K] [Field K'] [Field F] [Field F'] [Algebra K F] [Algebra K' F']

theorem symm_algebraMap (e : K ≃+* K') (φ : F ≃+* F') (hφ : ∀ a : K, φ (algebraMap K F a) = algebraMap K' F' (e a))
    (a' : K') : φ.symm (algebraMap K' F' a') = algebraMap K F (e.symm a') := by
  apply φ.injective
  rw [RingEquiv.apply_symm_apply, hφ, RingEquiv.apply_symm_apply]

def integersEquiv (φ : F ≃+* F') (A : ValuationSubring F) :
    A ≃+* (A.comap φ.symm.toRingHom : ValuationSubring F') where
  toFun x := ⟨φ x, by
    show φ.symm.toRingHom (φ x) ∈ A
    rw [RingEquiv.toRingHom_eq_coe, RingEquiv.coe_toRingHom, RingEquiv.symm_apply_apply]
    exact x.2⟩
  invFun y := ⟨φ.symm y, y.2⟩
  left_inv x := Subtype.ext (φ.symm_apply_apply x)
  right_inv y := Subtype.ext (φ.apply_symm_apply y)
  map_mul' x y := Subtype.ext (map_mul φ _ _)
  map_add' x y := Subtype.ext (map_add φ _ _)

@[scoped simp] theorem coe_integersEquiv_apply (φ : F ≃+* F') (A : ValuationSubring F) (x : A) :
    ((integersEquiv φ A x : (A.comap φ.symm.toRingHom : ValuationSubring F')) : F') = φ x := rfl

private def _root_.PlaceTransport.map (e : K ≃+* K') (φ : F ≃+* F') (hφ : ∀ a : K, φ (algebraMap K F a) = algebraMap K' F' (e a))
    (v : Place K F) : Place K' F' where
  toValuationSubring := v.toValuationSubring.comap φ.symm.toRingHom
  algebraMap_mem' a' := by
    show φ.symm.toRingHom (algebraMap K' F' a') ∈ v.toValuationSubring
    rw [RingEquiv.toRingHom_eq_coe, RingEquiv.coe_toRingHom, symm_algebraMap e φ hφ]
    exact v.algebraMap_mem' _
  ne_top' h := v.ne_top' (by
    rw [eq_top_iff]
    intro f _
    have hf : φ f ∈ (v.toValuationSubring.comap φ.symm.toRingHom : ValuationSubring F') := by
      rw [h]; exact ValuationSubring.mem_top _
    have hf' : φ.symm.toRingHom (φ f) ∈ v.toValuationSubring := hf
    rwa [RingEquiv.toRingHom_eq_coe, RingEquiv.coe_toRingHom, RingEquiv.symm_apply_apply] at hf')
  isPrincipalIdealRing' :=
    IsPrincipalIdealRing.of_surjective (integersEquiv φ v.toValuationSubring : _ ≃+* _)
      (integersEquiv φ v.toValuationSubring).surjective

p2m_export "PlaceTransport" "map"
@[scoped simp] theorem map_toValuationSubring (e : K ≃+* K') (φ : F ≃+* F')
    (hφ : ∀ a : K, φ (algebraMap K F a) = algebraMap K' F' (e a)) (v : Place K F) :
    (map e φ hφ v).toValuationSubring = v.toValuationSubring.comap φ.symm.toRingHom := rfl

theorem mem_map_iff (e : K ≃+* K') (φ : F ≃+* F') (hφ : ∀ a : K, φ (algebraMap K F a) = algebraMap K' F' (e a))
    (v : Place K F) (f' : F') : f' ∈ (map e φ hφ v).toValuationSubring ↔ φ.symm f' ∈ v.toValuationSubring :=
  Iff.rfl

def equiv (e : K ≃+* K') (φ : F ≃+* F') (hφ : ∀ a : K, φ (algebraMap K F a) = algebraMap K' F' (e a)) :
    Place K F ≃ Place K' F' where
  toFun := map e φ hφ
  invFun := map e.symm φ.symm (symm_algebraMap e φ hφ)
  left_inv v := by
    apply Place.ext
    ext f
    show φ.symm.symm.toRingHom f ∈ (map e φ hφ v).toValuationSubring ↔ f ∈ v.toValuationSubring
    rw [mem_map_iff]
    simp
  right_inv w := by
    apply Place.ext
    ext f'
    show φ.symm.toRingHom f' ∈ (map e.symm φ.symm (symm_algebraMap e φ hφ) w).toValuationSubring ↔
      f' ∈ w.toValuationSubring
    rw [mem_map_iff]
    simp

theorem ord_map (e : K ≃+* K') (φ : F ≃+* F') (hφ : ∀ a : K, φ (algebraMap K F a) = algebraMap K' F' (e a))
    (v : Place K F) (f : F) : (map e φ hφ v).ord (φ f) = v.ord f := by
  rcases eq_or_ne f 0 with rfl | hf
  · rw [map_zero, Place.ord_zero, Place.ord_zero]
  obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible v.toValuationSubring
  obtain ⟨u, hu⟩ := v.exists_unit_mul_zpow hf hπ
  set n := v.ord f with hn
  set E := integersEquiv φ v.toValuationSubring with hE
  have hπ' : Irreducible (E π) := (MulEquiv.irreducible_iff E).mpr hπ
  have hu' : IsUnit (E (u : v.toValuationSubring)) := u.isUnit.map E
  have hcoeu : ((hu'.unit.val : (v.toValuationSubring.comap φ.symm.toRingHom : ValuationSubring F')) : F') =
      φ ((u : v.toValuationSubring) : F) := by
    rw [IsUnit.unit_spec]
    rfl
  have hcoeπ : ((E π : (map e φ hφ v).toValuationSubring) : F') = φ (π : F) := rfl
  have key : φ f = ((hu'.unit.val : (v.toValuationSubring.comap φ.symm.toRingHom : ValuationSubring F')) : F')
      * (((E π : (map e φ hφ v).toValuationSubring) : F') ^ n) := by
    rw [hcoeu, hcoeπ, hu, map_mul, map_zpow₀]
  rw [key, (map e φ hφ v).ord_unit_smul_zpow hu'.unit hπ' n]

theorem deg_map (e : K ≃+* K') (φ : F ≃+* F') (hφ : ∀ a : K, φ (algebraMap K F a) = algebraMap K' F' (e a))
    (v : Place K F) : (map e φ hφ v).deg = v.deg := by
  let E := integersEquiv φ v.toValuationSubring
  let j : v.ResidueField ≃+* (map e φ hφ v).ResidueField := IsLocalRing.ResidueField.mapEquiv E
  have hj : ∀ (r : K) (m : v.ResidueField), j (r • m) = e r • j m := by
    intro r m
    rw [Algebra.smul_def, Algebra.smul_def, map_mul]
    congr 1
    rw [IsScalarTower.algebraMap_apply K v.toValuationSubring v.ResidueField,
      IsScalarTower.algebraMap_apply K' (map e φ hφ v).toValuationSubring (map e φ hφ v).ResidueField]
    show IsLocalRing.ResidueField.mapEquiv E (IsLocalRing.residue _ _) = IsLocalRing.residue _ _
    rw [IsLocalRing.ResidueField.mapEquiv_apply, IsLocalRing.ResidueField.map_residue]
    congr 1
    apply Subtype.ext
    show φ ((algebraMap K v.toValuationSubring r : v.toValuationSubring) : F) =
      ((algebraMap K' (map e φ hφ v).toValuationSubring (e r) : (map e φ hφ v).toValuationSubring) : F')
    rw [Place.coe_algebraMap, Place.coe_algebraMap, hφ]
  have h := lift_rank_eq_of_equiv_equiv (e : K → K') j.toAddEquiv e.bijective hj
  simp only [Cardinal.lift_id] at h
  unfold Place.deg Module.finrank
  rw [h]

end PlaceTransport
p2m_reactivate "P2MW.S_AlgebraicCurve_Place_exists_equiv_comap_eq_and_ord_eq_and_deg_eq_of_ringEquiv.PlaceTransport"

end
p2m_reactivate "P2MW.S_AlgebraicCurve_Place_exists_equiv_comap_eq_and_ord_eq_and_deg_eq_of_ringEquiv.PlaceTransport"

theorem solution
    {K K' F F' : Type} [Field K] [Field K'] [Field F] [Field F'] [Algebra K F] [Algebra K' F']
    (e : K ≃+* K') (φ : F ≃+* F') (hφ : ∀ a : K, φ (algebraMap K F a) = algebraMap K' F' (e a)) :
    ∃ Φ : Place K F ≃ Place K' F',
      (∀ v : Place K F, (Φ v).toValuationSubring = v.toValuationSubring.comap φ.symm.toRingHom) ∧
      (∀ (v : Place K F) (f : F), (Φ v).ord (φ f) = v.ord f) ∧
      (∀ v : Place K F, (Φ v).deg = v.deg) :=
  ⟨PlaceTransport.equiv e φ hφ, fun _ => rfl, fun v f => PlaceTransport.ord_map e φ hφ v f,
    fun v => PlaceTransport.deg_map e φ hφ v⟩
