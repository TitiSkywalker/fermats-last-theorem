import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicGeometry.Modules.Presheaf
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_exists_isUnit_mul_pow_eq_mul_pow_of_isDiscreteValuationRing_stalk

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

namespace P2mWs30UnitFactor

variable {X : Scheme.{0}}

theorem res_res {U V W : X.Opens} (h₁ : V ≤ U) (h₂ : W ≤ V) (s : Γ(X, U)) :
    X.presheaf.map (homOfLE h₂).op (X.presheaf.map (homOfLE h₁).op s) = X.presheaf.map (homOfLE (h₂.trans h₁)).op s := by
  rw [← CategoryTheory.comp_apply, ← Functor.map_comp]
  rfl

theorem res_gen {U V W : X.Opens} (i : V ⟶ U) (j : W ⟶ V) (s : Γ(X, U)) :
    X.presheaf.map j.op (X.presheaf.map i.op s) = X.presheaf.map (j ≫ i).op s := by
  rw [← CategoryTheory.comp_apply, ← Functor.map_comp]
  rfl

end P2mWs30UnitFactor

open P2mWs30UnitFactor in
theorem solution
    {X : Scheme.{0}} (t : Γ(X, ⊤)) (ξ : X)
    [IsDomain (X.presheaf.stalk ξ)] [IsDiscreteValuationRing (X.presheaf.stalk ξ)]
    (hmax : IsLocalRing.maximalIdeal (X.presheaf.stalk ξ) = Ideal.span {X.presheaf.Γgerm ξ t})
    (W : X.Opens) (hξ : ξ ∈ W) (u : Γ(X, W ⊓ X.basicOpen t)) (hu : IsUnit u) :
    ∃ (W' : X.Opens) (hW' : W' ≤ W) (_ : ξ ∈ W') (a b : ℕ) (v : Γ(X, W')), IsUnit v ∧
      X.presheaf.map (homOfLE (inf_le_inf_right (X.basicOpen t) hW')).op u *
          X.presheaf.map (homOfLE (le_top (a := W' ⊓ X.basicOpen t))).op t ^ a =
        X.presheaf.map (homOfLE (inf_le_left (a := W') (b := X.basicOpen t))).op v *
          X.presheaf.map (homOfLE (le_top (a := W' ⊓ X.basicOpen t))).op t ^ b := by
  classical

  obtain ⟨_, ⟨W₁, hW₁aff, rfl⟩, hξW₁, hW₁W⟩ := X.isBasis_affineOpens.exists_subset_of_mem_open hξ W.isOpen
  set tW : Γ(X, W₁) := X.presheaf.map (homOfLE (le_top (a := W₁))).op t with htW
  have hbo : X.basicOpen tW = W₁ ⊓ X.basicOpen t := by
    rw [htW]; exact X.basicOpen_res t (homOfLE (le_top (a := W₁))).op
  haveI : IsLocalization.Away tW Γ(X, X.basicOpen tW) := hW₁aff.isLocalization_basicOpen tW
  have hle : X.basicOpen tW ≤ W ⊓ X.basicOpen t := by rw [hbo]; exact inf_le_inf_right _ hW₁W
  set u₁ : Γ(X, X.basicOpen tW) := X.presheaf.map (homOfLE hle).op u with hu₁
  have hu₁u : IsUnit u₁ := hu.map _

  obtain ⟨a, c, hca⟩ := IsLocalization.Away.surj tW u₁
  obtain ⟨a', c', hca'⟩ := IsLocalization.Away.surj tW (↑(hu₁u.unit⁻¹) : Γ(X, X.basicOpen tW))
  have hcc' : algebraMap Γ(X, W₁) Γ(X, X.basicOpen tW) (c * c') =
      algebraMap Γ(X, W₁) Γ(X, X.basicOpen tW) (tW ^ (a + a')) := by
    rw [map_mul, ← hca, ← hca', map_pow, pow_add]
    have : u₁ * (↑(hu₁u.unit⁻¹) : Γ(X, X.basicOpen tW)) = 1 := hu₁u.mul_val_inv
    calc u₁ * algebraMap _ _ tW ^ a * (↑(hu₁u.unit⁻¹) * algebraMap _ _ tW ^ a')
        = (u₁ * ↑(hu₁u.unit⁻¹)) * (algebraMap _ _ tW ^ a * algebraMap _ _ tW ^ a') := by ring
      _ = algebraMap _ _ tW ^ a * algebraMap _ _ tW ^ a' := by rw [this, one_mul]
  obtain ⟨⟨_, ⟨N, rfl⟩⟩, hN⟩ := (IsLocalization.eq_iff_exists (Submonoid.powers tW) _).mp hcc'

  let γ := X.presheaf.germ W₁ ξ hξW₁
  set ϖ := X.presheaf.Γgerm ξ t with hϖ
  have hγt : γ tW = ϖ := by
    rw [htW, hϖ]
    exact TopCat.Presheaf.germ_res_apply X.presheaf (homOfLE (le_top (a := W₁))) ξ hξW₁ t
  have hϖ0 : ϖ ≠ 0 := by
    intro h0
    apply IsDiscreteValuationRing.not_a_field (X.presheaf.stalk ξ)
    rw [hmax, h0, Ideal.span_singleton_eq_bot]
  have hirr : Irreducible ϖ := IsDiscreteValuationRing.irreducible_of_span_eq_maximalIdeal ϖ hϖ0 hmax
  have hγcc' : γ c * γ c' = ϖ ^ (a + a') := by
    have h1 := congrArg γ hN
    simp only [map_mul, map_pow, hγt] at h1
    exact mul_left_cancel₀ (pow_ne_zero N hϖ0) h1
  have hγc : γ c ≠ 0 := by
    intro h0
    apply pow_ne_zero (a + a') hϖ0
    rw [← hγcc', h0, zero_mul]
  obtain ⟨b, w, hw⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hγc hirr

  obtain ⟨Uw, hξUw, sw, hsw⟩ := TopCat.Presheaf.germ_exist (x := ξ) X.presheaf (↑w)
  obtain ⟨Uw', iw, hξUw', hswu⟩ := RingedSpace.isUnit_res_of_isUnit_germ X.toLocallyRingedSpace.toRingedSpace Uw sw ξ hξUw
    (by rw [hsw]; exact Units.isUnit w)

  have hgerm : X.presheaf.germ W₁ ξ hξW₁ c =
      X.presheaf.germ (W₁ ⊓ Uw') ξ ⟨hξW₁, hξUw'⟩
        (X.presheaf.map (homOfLE inf_le_right).op (X.presheaf.map iw.op sw) *
          X.presheaf.map (homOfLE inf_le_left).op tW ^ b) := by
    rw [map_mul, map_pow, TopCat.Presheaf.germ_res_apply, TopCat.Presheaf.germ_res_apply,
      TopCat.Presheaf.germ_res_apply]
    change γ c = _ * γ tW ^ b
    rw [hw, hγt]
    congr 1
    exact hsw.symm
  obtain ⟨W₂, hξW₂, i₁, i₂, heq⟩ := TopCat.Presheaf.germ_eq (U := W₁) (V := W₁ ⊓ Uw') X.presheaf ξ hξW₁ ⟨hξW₁, hξUw'⟩ _ _ hgerm

  have hW₂W₁ : W₂ ≤ W₁ := i₁.le
  have hW₂W : W₂ ≤ W := fun x hx => hW₁W (hW₂W₁ hx)
  refine ⟨W₂, hW₂W, hξW₂, a, b,
    X.presheaf.map (homOfLE (i₂.le.trans inf_le_right)).op (X.presheaf.map iw.op sw), ?_, ?_⟩
  · exact hswu.map _
  ·
    have hsub : W₂ ⊓ X.basicOpen t ≤ X.basicOpen tW := by
      rw [hbo]; exact inf_le_inf_right _ hW₂W₁
    have h1 := congrArg (X.presheaf.map (homOfLE hsub).op) hca
    rw [map_mul, map_pow] at h1

    have e1 : X.presheaf.map (homOfLE hsub).op u₁ =
        X.presheaf.map (homOfLE (inf_le_inf_right (X.basicOpen t) hW₂W)).op u := by
      rw [hu₁, res_res]
    have e2 : X.presheaf.map (homOfLE hsub).op (algebraMap Γ(X, W₁) Γ(X, X.basicOpen tW) tW) =
        X.presheaf.map (homOfLE (le_top (a := W₂ ⊓ X.basicOpen t))).op t := by
      show X.presheaf.map (homOfLE hsub).op (X.presheaf.map (homOfLE (X.basicOpen_le tW)).op
        (X.presheaf.map (homOfLE (le_top (a := W₁))).op t)) = _
      rw [res_res, res_res]
    have e3 : X.presheaf.map (homOfLE hsub).op (algebraMap Γ(X, W₁) Γ(X, X.basicOpen tW) c) =
        X.presheaf.map (homOfLE (inf_le_left (a := W₂) (b := X.basicOpen t))).op (X.presheaf.map i₁.op c) := by
      show X.presheaf.map (homOfLE hsub).op (X.presheaf.map (homOfLE (X.basicOpen_le tW)).op c) = _
      rw [res_res, res_gen]
      rfl

    simp only [map_mul, map_pow, res_gen] at heq
    have e4 : X.presheaf.map (i₂ ≫ homOfLE (inf_le_left : W₁ ⊓ Uw' ≤ W₁)).op tW =
        X.presheaf.map (homOfLE (le_top (a := W₂))).op t := by
      show X.presheaf.map _ (X.presheaf.map _ t) = _
      rw [res_gen]
      rfl
    rw [e4] at heq
    rw [e1, e2, e3, heq] at h1
    simp only [map_mul, map_pow, res_gen] at h1 ⊢
    exact h1

end S_AlgebraicGeometry_Scheme_exists_isUnit_mul_pow_eq_mul_pow_of_isDiscreteValuationRing_stalk
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_exists_isUnit_mul_pow_eq_mul_pow_of_isDiscreteValuationRing_stalk.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

theorem AlgebraicGeometry.Scheme.exists_isUnit_mul_pow_eq_mul_pow_of_isDiscreteValuationRing_stalk
    {X : Scheme.{0}} (t : Γ(X, ⊤)) (ξ : X)
    [IsDomain (X.presheaf.stalk ξ)] [IsDiscreteValuationRing (X.presheaf.stalk ξ)]
    (hmax : IsLocalRing.maximalIdeal (X.presheaf.stalk ξ) = Ideal.span {X.presheaf.Γgerm ξ t})
    (W : X.Opens) (hξ : ξ ∈ W) (u : Γ(X, W ⊓ X.basicOpen t)) (hu : IsUnit u) :
    ∃ (W' : X.Opens) (hW' : W' ≤ W) (_ : ξ ∈ W') (a b : ℕ) (v : Γ(X, W')), IsUnit v ∧
      X.presheaf.map (homOfLE (inf_le_inf_right (X.basicOpen t) hW')).op u *
          X.presheaf.map (homOfLE (le_top (a := W' ⊓ X.basicOpen t))).op t ^ a =
        X.presheaf.map (homOfLE (inf_le_left (a := W') (b := X.basicOpen t))).op v *
          X.presheaf.map (homOfLE (le_top (a := W' ⊓ X.basicOpen t))).op t ^ b := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_exists_isUnit_mul_pow_eq_mul_pow_of_isDiscreteValuationRing_stalk.solution

end
