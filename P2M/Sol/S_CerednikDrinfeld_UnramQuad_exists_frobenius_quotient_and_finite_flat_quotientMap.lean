import Mathlib.Algebra.Algebra.Subalgebra.Order
import Mathlib.Algebra.Algebra.Subalgebra.Unitization
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_CerednikDrinfeld_UnramQuad_exists_frobenius_quotient_and_finite_flat_quotientMap

set_option autoImplicit false

namespace F6preAux

section O2

variable {𝒪 : Type} [CommRing 𝒪] {Onr : Type} [CommRing Onr] [Algebra 𝒪 Onr] (Fr : Onr ≃ₐ[𝒪] Onr)

abbrev O2 : Subalgebra 𝒪 Onr :=
  AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)

theorem mem_O2_iff (y : Onr) : y ∈ O2 Fr ↔ Fr (Fr y) = y := by
  simp [AlgHom.mem_equalizer]

theorem fr_mem_O2 {y : Onr} (hy : y ∈ O2 Fr) : Fr y ∈ O2 Fr := by
  rw [mem_O2_iff] at hy ⊢
  rw [hy]

noncomputable def Fr₂ : ↥(O2 Fr) ≃ₐ[𝒪] ↥(O2 Fr) :=
  AlgEquiv.ofAlgHom
    ((Fr : Onr →ₐ[𝒪] Onr).restrictDomain (O2 Fr) |>.codRestrict (O2 Fr) (fun y => fr_mem_O2 Fr y.2))
    ((Fr : Onr →ₐ[𝒪] Onr).restrictDomain (O2 Fr) |>.codRestrict (O2 Fr) (fun y => fr_mem_O2 Fr y.2))
    (by
      ext y
      simp only [AlgHom.coe_comp, Function.comp_apply, AlgHom.coe_codRestrict, AlgHom.coe_id, id_eq]
      exact (mem_O2_iff Fr (y : Onr)).1 y.2)
    (by
      ext y
      simp only [AlgHom.coe_comp, Function.comp_apply, AlgHom.coe_codRestrict, AlgHom.coe_id, id_eq]
      exact (mem_O2_iff Fr (y : Onr)).1 y.2)

@[scoped simp] theorem coe_Fr₂ (y : ↥(O2 Fr)) : ((Fr₂ Fr y : ↥(O2 Fr)) : Onr) = Fr (y : Onr) := rfl

theorem Fr₂_Fr₂ (y : ↥(O2 Fr)) : Fr₂ Fr (Fr₂ Fr y) = y := by
  ext
  simp only [coe_Fr₂]
  exact (mem_O2_iff Fr (y : Onr)).1 y.2

theorem Fr₂_algebraMap (x : 𝒪) : Fr₂ Fr (algebraMap 𝒪 (↥(O2 Fr)) x) = algebraMap 𝒪 (↥(O2 Fr)) x :=
  AlgEquiv.commutes _ x

variable (π : 𝒪)

abbrev lvl (n : ℕ) : Ideal ↥(O2 Fr) := Ideal.span {(algebraMap 𝒪 (↥(O2 Fr)) π) ^ (n + 1)}

theorem lvl_map_Fr₂ (n : ℕ) : lvl Fr π n = (lvl Fr π n).map (Fr₂ Fr : ↥(O2 Fr) →+* ↥(O2 Fr)) := by
  rw [Ideal.map_span, Set.image_singleton]
  have h : (Fr₂ Fr : ↥(O2 Fr) →+* ↥(O2 Fr)) ((algebraMap 𝒪 (↥(O2 Fr)) π) ^ (n + 1)) = (algebraMap 𝒪 (↥(O2 Fr)) π) ^ (n + 1) := by
    rw [map_pow]
    exact congrArg (· ^ (n + 1)) (Fr₂_algebraMap Fr π)
  rw [h]

noncomputable def Fr₂lvl (n : ℕ) : (↥(O2 Fr) ⧸ lvl Fr π n) ≃ₐ[𝒪] (↥(O2 Fr) ⧸ lvl Fr π n) :=
  Ideal.quotientEquivAlg (lvl Fr π n) (lvl Fr π n) (Fr₂ Fr) (lvl_map_Fr₂ Fr π n)

theorem Fr₂lvl_mk (n : ℕ) (y : ↥(O2 Fr)) :
    Fr₂lvl Fr π n (Ideal.Quotient.mk _ y) = Ideal.Quotient.mk _ (Fr₂ Fr y) := by
  simp [Fr₂lvl]

theorem Fr₂lvl_link (n : ℕ) (y y' : ↥(O2 Fr)) (h : (y' : Onr) = Fr (y : Onr)) :
    Fr₂lvl Fr π n (Ideal.Quotient.mk _ y) = Ideal.Quotient.mk _ y' := by
  rw [Fr₂lvl_mk]
  congr 1
  ext
  rw [coe_Fr₂, h]

theorem Fr₂lvl_Fr₂lvl (n : ℕ) (z : ↥(O2 Fr) ⧸ lvl Fr π n) : Fr₂lvl Fr π n (Fr₂lvl Fr π n z) = z := by
  obtain ⟨y, rfl⟩ := Ideal.Quotient.mk_surjective z
  rw [Fr₂lvl_mk, Fr₂lvl_mk, Fr₂_Fr₂]

end O2

section Finiteness

variable {𝒪 : Type} [CommRing 𝒪] {Onr : Type} [CommRing Onr] [IsDomain Onr] [Algebra 𝒪 Onr] (Fr : Onr ≃ₐ[𝒪] Onr)
variable (π : 𝒪)

end Finiteness

section LevelBase

variable {𝒪 : Type} [CommRing 𝒪] {Onr : Type} [CommRing Onr] [Algebra 𝒪 Onr] (Fr : Onr ≃ₐ[𝒪] Onr) (π : 𝒪)

theorem base_le_comap (n : ℕ) :
    Ideal.span {π ^ (n + 1)} ≤ (lvl Fr π n).comap (algebraMap 𝒪 ↥(O2 Fr)) := by
  rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, Ideal.mem_comap, map_pow]
  exact Ideal.subset_span rfl

theorem lvl_eq_map (n : ℕ) : lvl Fr π n = (Ideal.span {π ^ (n + 1)}).map (algebraMap 𝒪 ↥(O2 Fr)) := by
  rw [Ideal.map_span, Set.image_singleton, map_pow]

abbrev baseMap (n : ℕ) : (𝒪 ⧸ Ideal.span {π ^ (n + 1)}) →+* (↥(O2 Fr) ⧸ lvl Fr π n) :=
  Ideal.quotientMap (lvl Fr π n) (algebraMap 𝒪 ↥(O2 Fr)) (base_le_comap Fr π n)

theorem baseMap_flat (n : ℕ) [Module.Flat 𝒪 ↥(O2 Fr)] : (baseMap Fr π n).Flat := by
  set J : Ideal 𝒪 := Ideal.span {π ^ (n + 1)}

  have hflat : Module.Flat (𝒪 ⧸ J) (↥(O2 Fr) ⧸ J.map (algebraMap 𝒪 ↥(O2 Fr))) :=
    Module.Flat.of_linearEquiv (Algebra.TensorProduct.quotIdealMapEquivQuotTensor (↥(O2 Fr)) J).toLinearEquiv
  have h1 : (Ideal.quotientMap (J.map (algebraMap 𝒪 ↥(O2 Fr))) (algebraMap 𝒪 ↥(O2 Fr)) Ideal.le_comap_map).Flat := by
    have := (RingHom.flat_algebraMap_iff (R := 𝒪 ⧸ J) (S := ↥(O2 Fr) ⧸ J.map (algebraMap 𝒪 ↥(O2 Fr)))).mpr hflat
    exact this

  let e : (↥(O2 Fr) ⧸ J.map (algebraMap 𝒪 ↥(O2 Fr))) ≃ₐ[𝒪] (↥(O2 Fr) ⧸ lvl Fr π n) :=
    Ideal.quotientEquivAlgOfEq 𝒪 (lvl_eq_map Fr π n).symm
  have hcomp : baseMap Fr π n =
      e.toRingEquiv.toRingHom.comp (Ideal.quotientMap (J.map (algebraMap 𝒪 ↥(O2 Fr))) (algebraMap 𝒪 ↥(O2 Fr)) Ideal.le_comap_map) := by
    apply Ideal.Quotient.ringHom_ext
    ext x
    simp only [RingHom.coe_comp, Function.comp_apply, Ideal.quotientMap_mk]
    change _ = e (Ideal.Quotient.mk _ (algebraMap 𝒪 ↥(O2 Fr) x))
    rw [Ideal.quotientEquivAlgOfEq_mk]
  rw [hcomp]
  exact (RingHom.Flat.comp_iff_of_bijective_left e.bijective).mpr h1

end LevelBase

end F6preAux
p2m_reactivate "P2MW.S_CerednikDrinfeld_UnramQuad_exists_frobenius_quotient_and_finite_flat_quotientMap.F6preAux"

open F6preAux in
theorem solution
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (Onr : Type) [CommRing Onr] [Algebra 𝒪 Onr] (Fr : Onr ≃ₐ[𝒪] Onr)
    (hfree : Module.Free 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)))
    (hrank : Module.finrank 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) = 2) :
    ∃ Fr₂ : ∀ n : ℕ, (↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) ⧸ Ideal.span {(algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) ^ (n + 1)}) ≃ₐ[𝒪] (↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) ⧸ Ideal.span {(algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) ^ (n + 1)}),

      (∀ (n : ℕ) (y y' : ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr))), (y' : Onr) = Fr (y : Onr) →
        Fr₂ n (Ideal.Quotient.mk _ y) = Ideal.Quotient.mk _ y') ∧

      (∀ (n : ℕ) (x : (↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) ⧸ Ideal.span {(algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) ^ (n + 1)})), Fr₂ n (Fr₂ n x) = x) ∧

      (∀ n : ℕ, (Ideal.quotientMap (Ideal.span {(algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) ^ (n + 1)}) (algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)))
          (by rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, Ideal.mem_comap, map_pow]; exact Ideal.subset_span rfl) :
            𝒪 ⧸ Ideal.span {π ^ (n + 1)} →+* (↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) ⧸ Ideal.span {(algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) ^ (n + 1)})).Finite ∧
        (Ideal.quotientMap (Ideal.span {(algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) ^ (n + 1)}) (algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)))
          (by rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, Ideal.mem_comap, map_pow]; exact Ideal.subset_span rfl) :
            𝒪 ⧸ Ideal.span {π ^ (n + 1)} →+* (↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) ⧸ Ideal.span {(algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) ^ (n + 1)})).Flat) := by
  haveI := hfree

  haveI hfin : Module.Finite 𝒪 ↥(O2 Fr) := by
    rcases subsingleton_or_nontrivial 𝒪 with h𝒪 | h𝒪
    · haveI : Subsingleton ↥(O2 Fr) := Module.subsingleton 𝒪 _
      exact Module.Finite.of_finite
    · exact Module.finite_of_finrank_pos (by rw [hrank]; norm_num)
  haveI hflat : Module.Flat 𝒪 ↥(O2 Fr) := inferInstance
  refine ⟨fun n => Fr₂lvl Fr π n, fun n y y' h => Fr₂lvl_link Fr π n y y' h, fun n x => Fr₂lvl_Fr₂lvl Fr π n x, fun n => ⟨?_, ?_⟩⟩
  ·
    change (baseMap Fr π n).Finite
    letI : Algebra (𝒪 ⧸ Ideal.span {π ^ (n + 1)}) (↥(O2 Fr) ⧸ lvl Fr π n) := (baseMap Fr π n).toAlgebra
    haveI : IsScalarTower 𝒪 (𝒪 ⧸ Ideal.span {π ^ (n + 1)}) (↥(O2 Fr) ⧸ lvl Fr π n) :=
      IsScalarTower.of_algebraMap_eq (fun x => rfl)
    haveI : Module.Finite 𝒪 (↥(O2 Fr) ⧸ lvl Fr π n) := inferInstance
    exact Module.Finite.of_restrictScalars_finite 𝒪 (𝒪 ⧸ Ideal.span {π ^ (n + 1)}) (↥(O2 Fr) ⧸ lvl Fr π n)
  · exact baseMap_flat Fr π n

end S_CerednikDrinfeld_UnramQuad_exists_frobenius_quotient_and_finite_flat_quotientMap
end P2MW

-- merged from Theorems/Thm_CerednikDrinfeld_UnramQuad_exists_frobenius_quotient_and_finite_flat_quotientMap.lean
section
set_option autoImplicit false

theorem CerednikDrinfeld.UnramQuad.exists_frobenius_quotient_and_finite_flat_quotientMap
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (Onr : Type) [CommRing Onr] [Algebra 𝒪 Onr] (Fr : Onr ≃ₐ[𝒪] Onr)
    (hfree : Module.Free 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)))
    (hrank : Module.finrank 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) = 2) :
    ∃ Fr₂ : ∀ n : ℕ, (↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) ⧸ Ideal.span {(algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) ^ (n + 1)}) ≃ₐ[𝒪] (↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) ⧸ Ideal.span {(algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) ^ (n + 1)}),

      (∀ (n : ℕ) (y y' : ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr))), (y' : Onr) = Fr (y : Onr) →
        Fr₂ n (Ideal.Quotient.mk _ y) = Ideal.Quotient.mk _ y') ∧

      (∀ (n : ℕ) (x : (↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) ⧸ Ideal.span {(algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) ^ (n + 1)})), Fr₂ n (Fr₂ n x) = x) ∧

      (∀ n : ℕ, (Ideal.quotientMap (Ideal.span {(algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) ^ (n + 1)}) (algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)))
          (by rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, Ideal.mem_comap, map_pow]; exact Ideal.subset_span rfl) :
            𝒪 ⧸ Ideal.span {π ^ (n + 1)} →+* (↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) ⧸ Ideal.span {(algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) ^ (n + 1)})).Finite ∧
        (Ideal.quotientMap (Ideal.span {(algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) ^ (n + 1)}) (algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)))
          (by rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, Ideal.mem_comap, map_pow]; exact Ideal.subset_span rfl) :
            𝒪 ⧸ Ideal.span {π ^ (n + 1)} →+* (↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) ⧸ Ideal.span {(algebraMap 𝒪 ↥(AlgHom.equalizer ((Fr.trans Fr : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)) π) ^ (n + 1)})).Flat) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_UnramQuad_exists_frobenius_quotient_and_finite_flat_quotientMap.solution

end
