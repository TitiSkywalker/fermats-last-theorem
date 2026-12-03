import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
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
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.Category.Ring.Epi
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Integral
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Shift.Basic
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
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_comp_eq_of_isIntegralHom_of_surjective_of_isAlgClosed

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {M X : Scheme.{u}} (π : M ⟶ X) [IsIntegralHom π] (hsurj : Function.Surjective π.base)
    (k : Type u) [Field k] [IsAlgClosed k] (y : Spec (CommRingCat.of k) ⟶ X) :
    ∃ x : Spec (CommRingCat.of k) ⟶ M, x ≫ π = y := by
  classical
  let F := pullback π y
  let snd : F ⟶ Spec (CommRingCat.of k) := pullback.snd π y
  haveI : IsIntegralHom snd := inferInstance
  haveI : IsAffine F := isAffine_of_isAffineHom snd
  haveI : Surjective π := ⟨hsurj⟩
  haveI hs : Surjective snd := MorphismProperty.pullback_snd _ _ inferInstance

  have hne : Nonempty F := by
    obtain ⟨p⟩ := (inferInstance : Nonempty (PrimeSpectrum k))
    obtain ⟨z, -⟩ := hs.surj p
    exact ⟨z⟩

  let eK := Scheme.ΓSpecIso (CommRingCat.of k)
  let φ : k →+* Γ(F, ⊤) := snd.appTop.hom.comp eK.inv.hom
  letI alg : Algebra k Γ(F, ⊤) := φ.toAlgebra
  have hφint : φ.IsIntegral := by
    have h1 : snd.appTop.hom.IsIntegral := IsIntegralHom.isIntegral_app snd ⊤ (isAffineOpen_top _)
    have h2 : (eK.inv.hom).IsIntegral :=
      RingHom.isIntegral_of_surjective _ eK.symm.commRingCatIsoToRingEquiv.surjective
    exact RingHom.IsIntegral.trans _ _ h2 h1
  haveI : Algebra.IsIntegral k Γ(F, ⊤) := ⟨fun b => hφint b⟩

  haveI : Nontrivial Γ(F, ⊤) := by
    by_contra h
    rw [not_nontrivial_iff_subsingleton] at h
    have : IsEmpty (Spec Γ(F, ⊤)) := by
      change IsEmpty (PrimeSpectrum Γ(F, ⊤))
      infer_instance
    exact this.false (F.isoSpec.hom.base hne.some)

  obtain ⟨𝔪, h𝔪⟩ := Ideal.exists_maximal Γ(F, ⊤)
  letI : Field (Γ(F, ⊤) ⧸ 𝔪) := Ideal.Quotient.field 𝔪
  haveI : Algebra.IsIntegral k (Γ(F, ⊤) ⧸ 𝔪) :=
    Algebra.IsIntegral.of_surjective (Ideal.Quotient.mkₐ k 𝔪) (Ideal.Quotient.mkₐ_surjective k 𝔪)
  haveI : Algebra.IsAlgebraic k (Γ(F, ⊤) ⧸ 𝔪) := Algebra.IsIntegral.isAlgebraic
  let ψ : (Γ(F, ⊤) ⧸ 𝔪) →ₐ[k] k := IsAlgClosed.lift
  let θ : Γ(F, ⊤) →ₐ[k] k := ψ.comp (Ideal.Quotient.mkₐ k 𝔪)
  have hθφ : θ.toRingHom.comp φ = RingHom.id k := by
    ext c; exact θ.commutes c

  let σ : Spec (CommRingCat.of k) ⟶ F := Spec.map (CommRingCat.ofHom θ.toRingHom) ≫ F.isoSpec.inv
  have hσ : σ ≫ snd = 𝟙 _ := by
    have hnat : F.isoSpec.inv ≫ snd = Spec.map snd.appTop ≫ (Spec (CommRingCat.of k)).isoSpec.inv :=
      (Scheme.isoSpec_inv_naturality snd).symm
    simp only [σ, Category.assoc, hnat, Scheme.isoSpec_Spec_inv, ← Spec.map_comp]
    have : eK.inv ≫ snd.appTop ≫ CommRingCat.ofHom θ.toRingHom = 𝟙 _ := by
      ext c
      exact θ.commutes c
    rw [this, Spec.map_id]
  refine ⟨σ ≫ pullback.fst π y, ?_⟩
  rw [Category.assoc, pullback.condition, ← Category.assoc]
  change (σ ≫ snd) ≫ y = y
  rw [hσ, Category.id_comp]

end S_AlgebraicGeometry_exists_comp_eq_of_isIntegralHom_of_surjective_of_isAlgClosed
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_comp_eq_of_isIntegralHom_of_surjective_of_isAlgClosed.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.exists_comp_eq_of_isIntegralHom_of_surjective_of_isAlgClosed
    {M X : Scheme.{u}} (π : M ⟶ X) [IsIntegralHom π] (hsurj : Function.Surjective π.base)
    (k : Type u) [Field k] [IsAlgClosed k] (y : Spec (CommRingCat.of k) ⟶ X) :
    ∃ x : Spec (CommRingCat.of k) ⟶ M, x ≫ π = y := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_comp_eq_of_isIntegralHom_of_surjective_of_isAlgClosed.solution

end
