import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IntermediateField_finrank_adjoin_range_le_finrank_of_transcendental
set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option synthInstance.maxHeartbeats 1600000

open scoped TensorProduct Polynomial
open IntermediateField

universe u

noncomputable section

namespace DBResdeg

variable {𝔽 : Type u} [Field 𝔽] {k : Type u} [Field k] [Algebra 𝔽 k]
  {κ : Type u} [Field κ] [Algebra 𝔽 κ] [Algebra 𝔽[X] κ] [IsScalarTower 𝔽 𝔽[X] κ]
  {Ω : Type u} [Field Ω] [Algebra k Ω] [Algebra 𝔽 Ω] [IsScalarTower 𝔽 k Ω]
  (ρ : κ →ₐ[𝔽] Ω)

theorem rho_mem_adjoin (c : ↥(IntermediateField.adjoin 𝔽 ({algebraMap 𝔽[X] κ Polynomial.X} : Set κ))) :
    ρ (c : κ) ∈ IntermediateField.adjoin k ({ρ (algebraMap 𝔽[X] κ Polynomial.X)} : Set Ω) := by
  have h1 : ρ (c : κ) ∈ (IntermediateField.adjoin 𝔽 ({algebraMap 𝔽[X] κ Polynomial.X} : Set κ)).map ρ := ⟨c, c.2, rfl⟩
  rw [IntermediateField.adjoin_map, Set.image_singleton] at h1
  exact (IntermediateField.adjoin_le_iff (T := (IntermediateField.adjoin k
    ({ρ (algebraMap 𝔽[X] κ Polynomial.X)} : Set Ω)).restrictScalars 𝔽)).mpr
      (by simpa using IntermediateField.mem_adjoin_simple_self k (ρ (algebraMap 𝔽[X] κ Polynomial.X))) h1

theorem finrank_le_card
    (hfin : FiniteDimensional ↥(IntermediateField.adjoin 𝔽 ({algebraMap 𝔽[X] κ Polynomial.X} : Set κ)) κ)
    {ιy : Type*} [Fintype ιy]
    (y : Module.Basis ιy ↥(IntermediateField.adjoin 𝔽 ({algebraMap 𝔽[X] κ Polynomial.X} : Set κ)) κ) :
    Module.finrank ↥(IntermediateField.adjoin k ({⟨ρ (algebraMap 𝔽[X] κ Polynomial.X),
          IntermediateField.subset_adjoin k (Set.range ρ) ⟨_, rfl⟩⟩} : Set ↥(IntermediateField.adjoin k (Set.range ρ))))
        ↥(IntermediateField.adjoin k (Set.range ρ)) ≤ Fintype.card ιy := by
  classical
  haveI := hfin
  let x : κ := algebraMap 𝔽[X] κ Polynomial.X
  let t : Ω := ρ x
  let L₀ : IntermediateField 𝔽 κ := IntermediateField.adjoin 𝔽 ({x} : Set κ)
  let Kt : IntermediateField k Ω := IntermediateField.adjoin k ({t} : Set Ω)
  let E : IntermediateField k Ω := IntermediateField.adjoin k (Set.range ρ)
  have htE : t ∈ E := IntermediateField.subset_adjoin k (Set.range ρ) ⟨_, rfl⟩
  let tE : ↥E := ⟨t, htE⟩
  let K'' : IntermediateField k ↥E := IntermediateField.adjoin k ({tE} : Set ↥E)
  have hKtE : Kt ≤ E := IntermediateField.adjoin_simple_le_iff.mpr htE
  let M := ↥(IntermediateField.extendScalars hKtE)

  let S : Submodule ↥Kt Ω := Submodule.span ↥Kt (Set.range fun j => ρ (y j))

  have hA1 : ∀ z : κ, ρ z ∈ S := fun z => by
    rw [← y.linearCombination_repr z, Finsupp.linearCombination_apply, map_finsuppSum]
    refine Submodule.sum_mem _ fun j _ => ?_
    have : ρ ((y.repr z j) • y j) = (⟨ρ (y.repr z j : κ), rho_mem_adjoin ρ _⟩ : ↥Kt) • ρ (y j) := by
      change ρ ((y.repr z j : κ) * y j) = ρ (y.repr z j : κ) * ρ (y j)
      rw [map_mul]
    show ρ ((y.repr z j) • y j) ∈ S
    rw [this]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)

  let φ : ↥L₀ →+* ↥Kt := (ρ.toRingHom.comp (algebraMap ↥L₀ κ)).codRestrict Kt fun c => rho_mem_adjoin ρ c
  have hφ : (algebraMap ↥Kt Ω).comp φ = ρ.toRingHom.comp (algebraMap ↥L₀ κ) := RingHom.ext fun c => rfl
  have halg : ∀ w ∈ Set.range ρ, IsAlgebraic ↥Kt w := by
    rintro _ ⟨z, rfl⟩
    have hz : IsIntegral ↥L₀ z := Algebra.IsIntegral.isIntegral z
    refine IsIntegral.isAlgebraic ⟨(minpoly ↥L₀ z).map φ, (minpoly.monic hz).map φ, ?_⟩
    rw [Polynomial.eval₂_map, hφ]
    have h := Polynomial.hom_eval₂ (minpoly ↥L₀ z) (algebraMap ↥L₀ κ) ρ.toRingHom z
    rw [← Polynomial.aeval_def, minpoly.aeval, map_zero] at h
    exact h.symm

  have hA2 : ∀ w ∈ (E : Set Ω), w ∈ S := by
    intro w hw
    have h1 : E ≤ (IntermediateField.adjoin ↥Kt (Set.range ρ)).restrictScalars k :=
      IntermediateField.adjoin_le_iff.mpr (IntermediateField.subset_adjoin ↥Kt (Set.range ρ))
    have h2 : w ∈ (IntermediateField.adjoin ↥Kt (Set.range ρ)).toSubalgebra := h1 hw
    rw [IntermediateField.adjoin_toSubalgebra_of_isAlgebraic halg] at h2
    have h3 : w ∈ Subalgebra.toSubmodule (Algebra.adjoin ↥Kt (Set.range ρ)) := h2
    rw [Algebra.adjoin_eq_span] at h3
    have h4 : Submodule.span ↥Kt (Submonoid.closure (Set.range ρ) : Set Ω) ≤ S := by
      rw [Submodule.span_le]
      intro w hw
      have hw' : w ∈ MonoidHom.mrange ρ.toRingHom.toMonoidHom :=
        (Submonoid.closure_le.mpr fun _ h => h) hw
      obtain ⟨z, rfl⟩ := MonoidHom.mem_mrange.mp hw'
      exact hA1 z
    exact h4 h3

  let σ' : ↥K'' ≃+* ↥Kt :=
    ((IntermediateField.liftAlgEquiv K'').trans (IntermediateField.equivOfEq (IntermediateField.lift_adjoin_simple k E tE))).toRingEquiv
  let jE : ↥E ≃+* M :=
    { toFun := fun v => ⟨v.1, v.2⟩
      invFun := fun v => ⟨v.1, v.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_mul' := fun _ _ => rfl
      map_add' := fun _ _ => rfl }
  have hc : (algebraMap ↥Kt M).comp σ'.toRingHom = jE.toRingHom.comp (algebraMap ↥K'' ↥E) :=
    RingHom.ext fun c => Subtype.ext rfl
  have hfinrank : Module.finrank ↥K'' ↥E = Module.finrank ↥Kt M := Algebra.finrank_eq_of_equiv_equiv σ' jE hc

  let yM : ιy → M := fun j => ⟨ρ (y j), (IntermediateField.subset_adjoin k (Set.range ρ) ⟨_, rfl⟩ : ρ (y j) ∈ E)⟩
  have hval : Function.Injective (IntermediateField.extendScalars hKtE).val.toLinearMap := Subtype.val_injective
  have hspan : ⊤ ≤ Submodule.span ↥Kt (Set.range yM) := by
    intro v _
    rw [← Submodule.apply_mem_span_image_iff_mem_span hval, ← Set.range_comp]
    exact hA2 v.1 v.2
  have h := finrank_range_le_card (R := ↥Kt) yM
  have hs : Submodule.span ↥Kt (Set.range yM) = ⊤ := eq_top_iff.mpr hspan
  simp only [Set.finrank] at h
  rw [hs, finrank_top] at h
  rw [hfinrank]
  exact h

end DBResdeg

open DBResdeg in

theorem solution
    (𝔽 : Type u) [Field 𝔽] (k : Type u) [Field k] [Algebra 𝔽 k]
    (κ : Type u) [Field κ] [Algebra 𝔽 κ] [Algebra 𝔽[X] κ] [IsScalarTower 𝔽 𝔽[X] κ]
    (hfin : FiniteDimensional ↥(IntermediateField.adjoin 𝔽 ({algebraMap 𝔽[X] κ Polynomial.X} : Set κ)) κ)
    (Ω : Type u) [Field Ω] [Algebra k Ω] [Algebra 𝔽 Ω] [IsScalarTower 𝔽 k Ω]
    (ρ : κ →ₐ[𝔽] Ω) (htr : Transcendental k (ρ (algebraMap 𝔽[X] κ Polynomial.X))) :
    Module.finrank ↥(IntermediateField.adjoin k ({⟨ρ (algebraMap 𝔽[X] κ Polynomial.X),
          IntermediateField.subset_adjoin k (Set.range ρ) ⟨_, rfl⟩⟩} : Set ↥(IntermediateField.adjoin k (Set.range ρ))))
        ↥(IntermediateField.adjoin k (Set.range ρ)) ≤
      Module.finrank ↥(IntermediateField.adjoin 𝔽 ({algebraMap 𝔽[X] κ Polynomial.X} : Set κ)) κ := by
  haveI := hfin
  have h := DBResdeg.finrank_le_card (k := k) ρ hfin
    (Module.finBasis ↥(IntermediateField.adjoin 𝔽 ({algebraMap 𝔽[X] κ Polynomial.X} : Set κ)) κ)
  rwa [Fintype.card_fin] at h

end

end S_IntermediateField_finrank_adjoin_range_le_finrank_of_transcendental
end P2MW

-- merged from Theorems/Thm_IntermediateField_finrank_adjoin_range_le_finrank_of_transcendental.lean
section
set_option autoImplicit false

open scoped Polynomial

universe u

theorem IntermediateField.finrank_adjoin_range_le_finrank_of_transcendental
    (𝔽 : Type u) [Field 𝔽] (k : Type u) [Field k] [Algebra 𝔽 k]
    (κ : Type u) [Field κ] [Algebra 𝔽 κ] [Algebra 𝔽[X] κ] [IsScalarTower 𝔽 𝔽[X] κ]
    (hfin : FiniteDimensional ↥(IntermediateField.adjoin 𝔽 ({algebraMap 𝔽[X] κ Polynomial.X} : Set κ)) κ)
    (Ω : Type u) [Field Ω] [Algebra k Ω] [Algebra 𝔽 Ω] [IsScalarTower 𝔽 k Ω]
    (ρ : κ →ₐ[𝔽] Ω) (htr : Transcendental k (ρ (algebraMap 𝔽[X] κ Polynomial.X))) :
    Module.finrank ↥(IntermediateField.adjoin k ({⟨ρ (algebraMap 𝔽[X] κ Polynomial.X),
          IntermediateField.subset_adjoin k (Set.range ρ) ⟨_, rfl⟩⟩} : Set ↥(IntermediateField.adjoin k (Set.range ρ))))
        ↥(IntermediateField.adjoin k (Set.range ρ)) ≤
      Module.finrank ↥(IntermediateField.adjoin 𝔽 ({algebraMap 𝔽[X] κ Polynomial.X} : Set κ)) κ := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_finrank_adjoin_range_le_finrank_of_transcendental.solution

end
