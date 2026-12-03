import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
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
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgHom_natCard_dvd_finrank_of_forall_exists_comp_algEquiv_eq_of_isAlgClosed

set_option autoImplicit false

universe u v

namespace AlgHomog

variable {k : Type u} {B : Type v} [Field k] [CommRing B] [Algebra k B]

noncomputable def kerPt (φ : B →ₐ[k] k) : PrimeSpectrum B :=
  ⟨RingHom.ker φ.toRingHom,
    (RingHom.ker_isMaximal_of_surjective φ.toRingHom (fun c => ⟨algebraMap k B c, by simp⟩)).isPrime⟩

theorem kerPt_asIdeal (φ : B →ₐ[k] k) : (kerPt φ).asIdeal = RingHom.ker φ.toRingHom := rfl

theorem kerPt_injective : Function.Injective (kerPt (k := k) (B := B)) := by
  intro φ ψ h
  have hker : RingHom.ker φ.toRingHom = RingHom.ker ψ.toRingHom := congrArg PrimeSpectrum.asIdeal h
  apply AlgHom.ext
  intro x
  have h1 : x - algebraMap k B (φ x) ∈ RingHom.ker φ.toRingHom := by simp [RingHom.mem_ker]
  rw [hker] at h1
  simp only [RingHom.mem_ker, AlgHom.toRingHom_eq_coe, RingHom.coe_coe, map_sub, AlgHom.commutes] at h1
  exact (sub_eq_zero.1 h1).symm

theorem kerPt_surjective [IsAlgClosed k] [Module.Finite k B] :
    Function.Surjective (kerPt (k := k) (B := B)) := by
  intro p
  haveI : IsArtinianRing B := isArtinian_of_tower k inferInstance
  haveI hmax : p.asIdeal.IsMaximal := (IsArtinianRing.isPrime_iff_isMaximal p.asIdeal).1 p.isPrime
  letI : Field (B ⧸ p.asIdeal) := Ideal.Quotient.field p.asIdeal
  haveI : Module.Finite k (B ⧸ p.asIdeal) :=
    Module.Finite.of_surjective (Ideal.Quotient.mkₐ k p.asIdeal).toLinearMap (Ideal.Quotient.mkₐ_surjective k p.asIdeal)
  haveI : Algebra.IsAlgebraic k (B ⧸ p.asIdeal) := Algebra.IsAlgebraic.of_finite k (B ⧸ p.asIdeal)
  let ψ₀ : (B ⧸ p.asIdeal) →ₐ[k] k := IsAlgClosed.lift
  let φ : B →ₐ[k] k := ψ₀.comp (Ideal.Quotient.mkₐ k p.asIdeal)
  refine ⟨φ, ?_⟩
  apply PrimeSpectrum.ext
  rw [kerPt_asIdeal]
  symm
  refine hmax.eq_of_le ?_ ?_
  · exact (RingHom.ker_isMaximal_of_surjective φ.toRingHom (fun c => ⟨algebraMap k B c, by simp⟩)).ne_top
  · intro x hx
    rw [RingHom.mem_ker]
    change ψ₀ (Ideal.Quotient.mkₐ k p.asIdeal x) = 0
    rw [Ideal.Quotient.mkₐ_eq_mk, Ideal.Quotient.eq_zero_iff_mem.2 hx, map_zero]

theorem finrank_localization_eq_of_comap (σ : B ≃ₐ[k] B) (P Q : Ideal B) [P.IsPrime] [Q.IsPrime]
    (h : Q = P.comap (σ : B →+* B)) :
    Module.finrank k (Localization.AtPrime Q) = Module.finrank k (Localization.AtPrime P) := by
  have H : Submonoid.map (σ : B ≃+* B).toMonoidHom Q.primeCompl = P.primeCompl := by
    ext b
    simp only [Submonoid.mem_map, Ideal.mem_primeCompl_iff]
    constructor
    · rintro ⟨a, ha, rfl⟩
      rw [h, Ideal.mem_comap] at ha
      exact ha
    · intro hb
      refine ⟨(σ : B ≃+* B).symm b, ?_, by simp⟩
      rw [h, Ideal.mem_comap]
      simpa using hb
  let e : Localization.AtPrime Q ≃+* Localization.AtPrime P :=
    IsLocalization.ringEquivOfRingEquiv (Localization.AtPrime Q) (Localization.AtPrime P) (σ : B ≃+* B) H
  have he : ∀ c : k, e (algebraMap k (Localization.AtPrime Q) c) = algebraMap k (Localization.AtPrime P) c := by
    intro c
    rw [IsScalarTower.algebraMap_apply k B (Localization.AtPrime Q), IsLocalization.ringEquivOfRingEquiv_eq,
      IsScalarTower.algebraMap_apply k B (Localization.AtPrime P)]
    congr 1
    exact σ.commutes c
  exact (AlgEquiv.ofRingEquiv (f := e) he).toLinearEquiv.finrank_eq

end AlgHomog

open AlgHomog in
theorem solution
    (k : Type u) (B : Type v) [Field k] [IsAlgClosed k] [CommRing B] [Algebra k B] [Module.Finite k B]
    (htrans : ∀ φ ψ : B →ₐ[k] k, ∃ σ : B ≃ₐ[k] B, φ.comp (σ : B →ₐ[k] B) = ψ) :
    Nat.card (B →ₐ[k] k) ∣ Module.finrank k B := by
  classical
  haveI : IsArtinianRing B := isArtinian_of_tower k inferInstance
  haveI : Fintype (PrimeSpectrum B) := Fintype.ofFinite _
  have hbij : Function.Bijective (kerPt (k := k) (B := B)) := ⟨kerPt_injective, kerPt_surjective⟩
  rw [Nat.card_eq_of_bijective _ hbij, Nat.card_eq_fintype_card, IsArtinianRing.finrank_eq_sum_primeSpectrum B k]
  by_cases hne : Nonempty (PrimeSpectrum B)
  swap
  · haveI : IsEmpty (PrimeSpectrum B) := not_nonempty_iff.1 hne
    simp
  · obtain ⟨p₀⟩ := hne
    have hall : ∀ p : PrimeSpectrum B,
        Module.finrank k (Localization.AtPrime p.asIdeal) = Module.finrank k (Localization.AtPrime p₀.asIdeal) := by
      intro p
      obtain ⟨φ₀, hφ₀⟩ := kerPt_surjective (k := k) p₀
      obtain ⟨φ, hφ⟩ := kerPt_surjective (k := k) p
      obtain ⟨σ, hσ⟩ := htrans φ₀ φ
      apply finrank_localization_eq_of_comap σ
      rw [← hφ₀, ← hφ, kerPt_asIdeal, kerPt_asIdeal, ← hσ, RingHom.comap_ker]
      rfl
    rw [Finset.sum_congr rfl (fun p _ => hall p), Finset.sum_const, Finset.card_univ, smul_eq_mul]
    exact dvd_mul_right _ _

end S_AlgHom_natCard_dvd_finrank_of_forall_exists_comp_algEquiv_eq_of_isAlgClosed
end P2MW

-- merged from Theorems/Thm_AlgHom_natCard_dvd_finrank_of_forall_exists_comp_algEquiv_eq_of_isAlgClosed.lean
section
set_option autoImplicit false

universe u v

theorem AlgHom.natCard_dvd_finrank_of_forall_exists_comp_algEquiv_eq_of_isAlgClosed
    (k : Type u) (B : Type v) [Field k] [IsAlgClosed k] [CommRing B] [Algebra k B] [Module.Finite k B]
    (htrans : ∀ φ ψ : B →ₐ[k] k, ∃ σ : B ≃ₐ[k] B, φ.comp (σ : B →ₐ[k] B) = ψ) :
    Nat.card (B →ₐ[k] k) ∣ Module.finrank k B := by p2m_exact_reverting @_root_.P2MW.S_AlgHom_natCard_dvd_finrank_of_forall_exists_comp_algEquiv_eq_of_isAlgClosed.solution

end
