import Mathlib.Algebra.Algebra.Subalgebra.Centralizer
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Quotient
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_flat_quotient_tensor_stalk_of_flat_pullback_snd_specMap_quotientMk

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry
open scoped TensorProduct

universe u

namespace TruncStalk

theorem flat_tensor_sections
    {R : Type u} [CommRing R] (J : Ideal R) {Z : Scheme.{u}} (f : Z ⟶ Spec (CommRingCat.of R))
    [Flat (pullback.snd f (Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk J))))]
    {U : Z.Opens} (hU : IsAffineOpen U) :
    letI : Algebra R ↑Γ(Z, U) := (((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appLE ⊤ U le_top).hom).toAlgebra
    Module.Flat (R ⧸ J) ((R ⧸ J) ⊗[R] ↑Γ(Z, U)) := by
  letI algS : Algebra R ↑Γ(Z, U) := (((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appLE ⊤ U le_top).hom).toAlgebra
  set T := R ⧸ J with hT
  set ι : Spec (CommRingCat.of (R ⧸ J)) ⟶ Spec (CommRingCat.of R) := Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk J)) with hι

  haveI : Flat (pullback.snd (hU.fromSpec ≫ f) ι) := by
    rw [← pullbackRightPullbackFstIso_inv_snd_snd f ι hU.fromSpec]
    infer_instance

  have hident : hU.fromSpec ≫ f = Spec.map (CommRingCat.ofHom (algebraMap R ↑Γ(Z, U))) := by
    have h := IsAffineOpen.SpecMap_appLE_fromSpec f (U := ⊤) (isAffineOpen_top (Spec (CommRingCat.of R))) hU le_top
    rw [IsAffineOpen.fromSpec_top, Scheme.isoSpec_Spec_inv, ← Spec.map_comp] at h
    rw [← h]
    rfl
  haveI hflat2 : Flat (pullback.snd (Spec.map (CommRingCat.ofHom (algebraMap R ↑Γ(Z, U))))
      (Spec.map (CommRingCat.ofHom (algebraMap R T)))) := by
    rw [← hident]; exact this

  haveI : Flat (Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight (R := R) (A := ↑Γ(Z, U)) (B := T) : T →+* ↑Γ(Z, U) ⊗[R] T))) := by
    rw [← pullbackSpecIso_inv_snd R (↑Γ(Z, U)) T]
    infer_instance
  have hR : (Algebra.TensorProduct.includeRight (R := R) (A := ↑Γ(Z, U)) (B := T) : T →+* ↑Γ(Z, U) ⊗[R] T).Flat :=
    (Flat.SpecMap_iff).mp this

  have hL : (Algebra.TensorProduct.includeLeftRingHom (R := R) (A := T) (B := ↑Γ(Z, U))).Flat := by
    have hcomp : (Algebra.TensorProduct.includeLeftRingHom (R := R) (A := T) (B := ↑Γ(Z, U))) =
        (Algebra.TensorProduct.comm R (↑Γ(Z, U)) T).toRingHom.comp
          (Algebra.TensorProduct.includeRight (R := R) (A := ↑Γ(Z, U)) (B := T) : T →+* ↑Γ(Z, U) ⊗[R] T) := by
      ext t
      simp [Algebra.TensorProduct.includeLeftRingHom, Algebra.TensorProduct.includeRight_apply]
    rw [hcomp]
    exact RingHom.Flat.comp hR (RingHom.Flat.of_bijective (Algebra.TensorProduct.comm R (↑Γ(Z, U)) T).bijective)
  have halg : algebraMap T (T ⊗[R] ↑Γ(Z, U)) = Algebra.TensorProduct.includeLeftRingHom := by
    ext t; rfl
  rw [← RingHom.flat_algebraMap_iff, halg]
  exact hL

end TruncStalk

open TruncStalk in
theorem solution
    {R : Type u} [CommRing R] (J : Ideal R) {Z : Scheme.{u}} (f : Z ⟶ Spec (CommRingCat.of R))
    [Flat (pullback.snd f (Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk J))))] (z : ↥Z) :
    letI : Algebra R ↑(Z.presheaf.stalk z) :=
      (((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appTop ≫ Z.presheaf.germ ⊤ z trivial).hom).toAlgebra
    Module.Flat (R ⧸ J) ((R ⧸ J) ⊗[R] ↑(Z.presheaf.stalk z)) := by
  classical
  letI algz : Algebra R ↑(Z.presheaf.stalk z) :=
    (((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appTop ≫ Z.presheaf.germ ⊤ z trivial).hom).toAlgebra

  obtain ⟨_, ⟨U, hU, rfl⟩, hzU, -⟩ := Z.isBasis_affineOpens.exists_subset_of_mem_open (Set.mem_univ z) isOpen_univ
  letI algS : Algebra R ↑Γ(Z, U) := (((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appLE ⊤ U le_top).hom).toAlgebra
  letI aU : Algebra ↑Γ(Z, U) ↑(Z.presheaf.stalk z) := Z.presheaf.algebra_section_stalk ⟨z, hzU⟩
  haveI hloc : IsLocalization.AtPrime ↑(Z.presheaf.stalk z) (hU.primeIdealOf ⟨z, hzU⟩).asIdeal :=
    hU.isLocalization_stalk ⟨z, hzU⟩
  haveI : IsScalarTower R ↑Γ(Z, U) ↑(Z.presheaf.stalk z) := by
    refine IsScalarTower.of_algebraMap_eq (fun r => ?_)
    change (Z.presheaf.germ ⊤ z trivial).hom ((f.app ⊤).hom (((Scheme.ΓSpecIso (CommRingCat.of R)).inv).hom r)) =
      (Z.presheaf.germ U z hzU).hom ((Z.presheaf.map (homOfLE (le_top : U ≤ f ⁻¹ᵁ ⊤)).op).hom
        ((f.app ⊤).hom (((Scheme.ΓSpecIso (CommRingCat.of R)).inv).hom r)))
    exact (TopCat.Presheaf.germ_res_apply Z.presheaf (homOfLE (le_top : U ≤ f ⁻¹ᵁ ⊤)) z hzU _).symm

  letI algB : Algebra ((R ⧸ J) ⊗[R] ↑Γ(Z, U)) ((R ⧸ J) ⊗[R] ↑(Z.presheaf.stalk z)) :=
    (Algebra.TensorProduct.map (AlgHom.id R (R ⧸ J)) (IsScalarTower.toAlgHom R ↑Γ(Z, U) ↑(Z.presheaf.stalk z))).toAlgebra
  haveI hst : IsScalarTower (R ⧸ J) ((R ⧸ J) ⊗[R] ↑Γ(Z, U)) ((R ⧸ J) ⊗[R] ↑(Z.presheaf.stalk z)) :=
    @IsScalarTower.of_algebraMap_eq (R ⧸ J) ((R ⧸ J) ⊗[R] ↑Γ(Z, U)) ((R ⧸ J) ⊗[R] ↑(Z.presheaf.stalk z)) _ _ _ _ algB _
      (fun x => by simp [algB, RingHom.algebraMap_toAlgebra, Algebra.TensorProduct.algebraMap_apply])
  haveI hlocT : IsLocalization (((hU.primeIdealOf ⟨z, hzU⟩).asIdeal.primeCompl).map (Algebra.TensorProduct.includeRight (R := R) (A := R ⧸ J))) ((R ⧸ J) ⊗[R] ↑(Z.presheaf.stalk z)) :=
    IsLocalization.tensorProduct_tensorProduct_right R (R ⧸ J) (hU.primeIdealOf ⟨z, hzU⟩).asIdeal.primeCompl ↑(Z.presheaf.stalk z)
      (by ext; simp [RingHom.algebraMap_toAlgebra])
  have h1 : Module.Flat ((R ⧸ J) ⊗[R] ↑Γ(Z, U)) ((R ⧸ J) ⊗[R] ↑(Z.presheaf.stalk z)) :=
    IsLocalization.flat _ (((hU.primeIdealOf ⟨z, hzU⟩).asIdeal.primeCompl).map (Algebra.TensorProduct.includeRight (R := R) (A := R ⧸ J)))
  have h2 : Module.Flat (R ⧸ J) ((R ⧸ J) ⊗[R] ↑Γ(Z, U)) := flat_tensor_sections J f hU
  exact Module.Flat.trans (R ⧸ J) ((R ⧸ J) ⊗[R] ↑Γ(Z, U)) ((R ⧸ J) ⊗[R] ↑(Z.presheaf.stalk z))

end S_AlgebraicGeometry_flat_quotient_tensor_stalk_of_flat_pullback_snd_specMap_quotientMk
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_flat_quotient_tensor_stalk_of_flat_pullback_snd_specMap_quotientMk.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry
open scoped TensorProduct

universe u

theorem AlgebraicGeometry.flat_quotient_tensor_stalk_of_flat_pullback_snd_specMap_quotientMk
    {R : Type u} [CommRing R] (J : Ideal R) {Z : Scheme.{u}} (f : Z ⟶ Spec (CommRingCat.of R))
    [Flat (pullback.snd f (Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk J))))] (z : ↥Z) :
    letI : Algebra R ↑(Z.presheaf.stalk z) :=
      (((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appTop ≫ Z.presheaf.germ ⊤ z trivial).hom).toAlgebra
    Module.Flat (R ⧸ J) ((R ⧸ J) ⊗[R] ↑(Z.presheaf.stalk z)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_flat_quotient_tensor_stalk_of_flat_pullback_snd_specMap_quotientMk.solution

end
