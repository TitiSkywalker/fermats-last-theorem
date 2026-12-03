import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Unramified.LocalStructure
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.FormallyUnramified
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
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
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.MorphismProperty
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
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.RingTheory.ZariskisMainTheorem
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_isReduced_of_smooth_of_field
p2m_open "AlgebraicGeometry P2MW.S_AlgebraicGeometry_isReduced_of_smooth_of_field.AlgebraicGeometry CategoryTheory"

universe u

section RingLevel

namespace Algebra p2m_export "Algebra" "EssFiniteType IsSmoothAt.exists_isStandardEtale_mvPolynomial linearMap_apply smoothLocus_eq_univ_iff FormallyEtale.iff_formallyUnramified_and_formallySmooth TensorProduct.includeRight Smooth.finitePresentation algebraMap TensorProduct.lid mem_top FormallyUnramified Smooth.formallySmooth smoothLocus FormallyEtale Smooth IsSmoothAt Etale TensorProduct.includeRight_apply Smooth.comp Etale.formallyEtale FormallyUnramified.isReduced_of_field FinitePresentation" namespace Etale p2m_export "Algebra.Etale" "finitePresentation comp formallyEtale" end Algebra.Etale
namespace Algebra.Etale
p2m_open_scoped "Algebra Algebra.Etale" in
private theorem _root_.Algebra.Etale.isReduced_of_field
    {K B : Type*} [Field K] [CommRing B] [Algebra K B] [Algebra.Etale K B] :
    IsReduced B := by
  haveI : Algebra.FormallyUnramified K B :=
    ((Algebra.FormallyEtale.iff_formallyUnramified_and_formallySmooth).mp
      Algebra.Etale.formallyEtale).1
  haveI : Algebra.EssFiniteType K B := inferInstance
  exact Algebra.FormallyUnramified.isReduced_of_field K B

end Algebra.Etale
p2m_export "" "Algebra.Etale.isReduced_of_field"
p2m_open_scoped "Algebra Algebra.Etale" in
theorem Algebra.Etale.isReduced_of_isDomain
    {R B : Type*} [CommRing R] [IsDomain R] [CommRing B] [Algebra R B] [Algebra.Etale R B] :
    IsReduced B := by
  let K := FractionRing R
  haveI : Algebra.Etale K (TensorProduct R K B) := inferInstance
  haveI : IsReduced (TensorProduct R K B) := Algebra.Etale.isReduced_of_field (K := K)
  have hinj : Function.Injective
      (Algebra.TensorProduct.includeRight : B →ₐ[R] TensorProduct R K B) := by
    have hRK : Function.Injective (Algebra.linearMap R K) := IsFractionRing.injective R K
    have hrT : Function.Injective (LinearMap.rTensor B (Algebra.linearMap R K)) :=
      Module.Flat.rTensor_preserves_injective_linearMap (Algebra.linearMap R K) hRK
    intro b₁ b₂ hb
    have key : ∀ b : B, (Algebra.TensorProduct.includeRight : B →ₐ[R] _) b
        = LinearMap.rTensor B (Algebra.linearMap R K) (1 ⊗ₜ[R] b) := by
      intro b
      simp only [Algebra.TensorProduct.includeRight_apply, LinearMap.rTensor_tmul,
        Algebra.linearMap_apply, map_one]
    rw [key, key] at hb
    simpa using congrArg (TensorProduct.lid R B) (hrT hb)
  exact isReduced_of_injective
    (Algebra.TensorProduct.includeRight : B →ₐ[R] TensorProduct R K B) hinj

namespace Algebra p2m_export "Algebra" "EssFiniteType IsSmoothAt.exists_isStandardEtale_mvPolynomial linearMap_apply smoothLocus_eq_univ_iff FormallyEtale.iff_formallyUnramified_and_formallySmooth TensorProduct.includeRight Smooth.finitePresentation algebraMap TensorProduct.lid mem_top FormallyUnramified Smooth.formallySmooth smoothLocus FormallyEtale Smooth IsSmoothAt Etale TensorProduct.includeRight_apply Smooth.comp Etale.formallyEtale FormallyUnramified.isReduced_of_field FinitePresentation" namespace Smooth p2m_export "Algebra.Smooth" "finitePresentation formallySmooth comp" end Algebra.Smooth
namespace Algebra.Smooth
p2m_open_scoped "Algebra Algebra.Smooth" in
private theorem _root_.Algebra.Smooth.isReduced_of_field
    {K A : Type*} [Field K] [CommRing A] [Algebra K A] [Algebra.Smooth K A] :
    IsReduced A := by
  haveI hfp : Algebra.FinitePresentation K A := Algebra.Smooth.finitePresentation
  constructor
  intro a ha

  set J : Ideal A := (Ideal.span {a}).annihilator with hJ
  suffices h1 : (1 : A) ∈ J by
    have := (Submodule.mem_annihilator_span_singleton a 1).mp h1
    simpa using this
  by_contra h1
  have hJne : J ≠ ⊤ := fun h => h1 (h ▸ Submodule.mem_top)
  obtain ⟨m, hm, hsub⟩ := Ideal.exists_le_maximal J hJne
  haveI : m.IsPrime := hm.isPrime
  have hsa : Algebra.IsSmoothAt K m := by
    have : (⟨m, hm.isPrime⟩ : PrimeSpectrum A) ∈ Algebra.smoothLocus K A := by
      rw [(Algebra.smoothLocus_eq_univ_iff).mpr Algebra.Smooth.formallySmooth]; trivial
    exact this
  haveI := hsa
  obtain ⟨f, hfm, n, _, hST, hse⟩ :=
    Algebra.IsSmoothAt.exists_isStandardEtale_mvPolynomial (R := K) (S := A) (p := m)
  haveI : Algebra.Etale (MvPolynomial (Fin n) K) (Localization.Away f) := inferInstance
  haveI hAf : IsReduced (Localization.Away f) :=
    Algebra.Etale.isReduced_of_isDomain (R := MvPolynomial (Fin n) K)
  have hzero : algebraMap A (Localization.Away f) a = 0 :=
    (ha.map (algebraMap A (Localization.Away f))).eq_zero
  obtain ⟨⟨_, k, rfl⟩, hk⟩ := (IsLocalization.map_eq_zero_iff (Submonoid.powers f) _ a).mp hzero
  have hfk : f ^ k ∈ J := by
    rw [hJ, Submodule.mem_annihilator_span_singleton]
    rw [smul_eq_mul, hk]
  exact hfm (hm.isPrime.mem_of_pow_mem k (hsub hfk))

end Algebra.Smooth
p2m_export "" "Algebra.Smooth.isReduced_of_field"
end RingLevel

section SchemeLevel

private theorem ringHomSmooth_appTop {K : Type u} [Field K] {X : Scheme.{u}}
    [IsAffine X] (g : X ⟶ Spec (CommRingCat.of K)) [Smooth g] :
    RingHom.Smooth ((g.appTop).hom.comp ((Scheme.ΓSpecIso (CommRingCat.of K)).inv.hom)) := by
  exact RingHom.Smooth.comp
    (RingHom.Smooth.of_bijective
      ((Scheme.ΓSpecIso (CommRingCat.of K)).symm.commRingCatIsoToRingEquiv.bijective))
    (HasRingHomProperty.appTop (P := @Smooth) g ‹Smooth g›)

namespace AlgebraicGeometry p2m_export "AlgebraicGeometry" "IsAffine Spec Scheme Smooth IsReduced.of_openCover Flat IsReduced Etale HasRingHomProperty.appTop FormallyUnramified isReduced_of_isAffine_isReduced HasRingHomProperty Scheme.ΓSpecIso" end AlgebraicGeometry
p2m_open_scoped "AlgebraicGeometry" in

theorem AlgebraicGeometry.isReduced_of_smooth_of_field
    {K : Type u} [Field K] {X : Scheme.{u}} (sX : X ⟶ Spec (.of K)) [Smooth sX] :
    IsReduced X := by
  haveI : ∀ i, IsReduced (X.affineCover.X i) := fun i => by
    let U := X.affineCover.X i
    let g : U ⟶ Spec (CommRingCat.of K) := X.affineCover.f i ≫ sX
    haveI : IsAffine U := inferInstance
    haveI : Smooth g := inferInstance
    have hψ := ringHomSmooth_appTop g
    letI : Algebra K Γ(U, ⊤) :=
      ((g.appTop).hom.comp ((Scheme.ΓSpecIso (CommRingCat.of K)).inv.hom)).toAlgebra
    haveI hsm : Algebra.Smooth K Γ(U, ⊤) := hψ
    haveI : _root_.IsReduced ↑Γ(U, ⊤) := Algebra.Smooth.isReduced_of_field (K := K)
    exact isReduced_of_isAffine_isReduced U
  exact IsReduced.of_openCover X X.affineCover

end SchemeLevel

theorem solution {K : Type u} [Field K] {X : Scheme.{u}} (sX : X ⟶ Spec (.of K)) [Smooth sX] :
    IsReduced X :=
  AlgebraicGeometry.isReduced_of_smooth_of_field sX

end S_AlgebraicGeometry_isReduced_of_smooth_of_field
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isReduced_of_smooth_of_field.lean
section
open AlgebraicGeometry CategoryTheory CategoryTheory.Limits

universe u
theorem AlgebraicGeometry.isReduced_of_smooth_of_field
    {K : Type u} [Field K] {X : Scheme.{u}} (sX : X ⟶ Spec (.of K)) [Smooth sX] :
    IsReduced X := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isReduced_of_smooth_of_field.solution

end
