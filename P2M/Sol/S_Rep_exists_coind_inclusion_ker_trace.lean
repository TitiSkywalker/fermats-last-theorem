import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Category.Quiv
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.CategoryTheory.PathCategory.MorphismProperty
import Mathlib.CategoryTheory.Preadditive.Projective.Preserves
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Rep_exists_coind_inclusion_ker_trace

set_option autoImplicit false
set_option maxHeartbeats 1600000

universe u

open CategoryTheory

theorem solution {k G : Type u} [CommRing k] [Group G]
    (U U' : Subgroup G) [U.FiniteIndex] [U'.FiniteIndex] (hUU' : U' ≤ U) (φ : G)
    (X : Rep.{u} k G)
    (ι : X ⟶ Rep.coind U.subtype (Rep.res U.subtype X)) (τ : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ X)
    (ι' : X ⟶ Rep.coind U'.subtype (Rep.res U'.subtype X)) (τ' : Rep.coind U'.subtype (Rep.res U'.subtype X) ⟶ X)
    (hι : ∀ (x : X) (g : G), ((ι.hom x : Rep.coind U.subtype (Rep.res U.subtype X)) : G → X) g = X.ρ g x)
    (hτ : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X), τ.hom y = ∑ᶠ c : G ⧸ U, X.ρ c.out ((y : G → X) (c.out)⁻¹))
    (hι' : ∀ (x : X) (g : G), ((ι'.hom x : Rep.coind U'.subtype (Rep.res U'.subtype X)) : G → X) g = X.ρ g x)
    (hτ' : ∀ y : Rep.coind U'.subtype (Rep.res U'.subtype X), τ'.hom y = ∑ᶠ c : G ⧸ U', X.ρ c.out ((y : G → X) (c.out)⁻¹))
    {K K' : Rep.{u} k G} (i : K ⟶ Rep.coind U.subtype (Rep.res U.subtype X)) (E : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ K) (i' : K' ⟶ Rep.coind U'.subtype (Rep.res U'.subtype X)) (E' : Rep.coind U'.subtype (Rep.res U'.subtype X) ⟶ K')
    (hτi : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X), τ.hom y = 0 ↔ ∃ κ : K, i.hom κ = y)
    (hi' : Function.Injective i'.hom) (hτi' : ∀ y : Rep.coind U'.subtype (Rep.res U'.subtype X), τ'.hom y = 0 ↔ ∃ κ : K', i'.hom κ = y)
    (hE : ∀ (y : Rep.coind U.subtype (Rep.res U.subtype X)) (g : G), ((i.hom (E.hom y) : Rep.coind U.subtype (Rep.res U.subtype X)) : G → X) g = X.ρ φ ((y : G → X) (φ⁻¹ * g)) - (y : G → X) g)
    (hE' : ∀ (y : Rep.coind U'.subtype (Rep.res U'.subtype X)) (g : G), ((i'.hom (E'.hom y) : Rep.coind U'.subtype (Rep.res U'.subtype X)) : G → X) g = X.ρ φ ((y : G → X) (φ⁻¹ * g)) - (y : G → X) g) :
    ∃ (j : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ Rep.coind U'.subtype (Rep.res U'.subtype X)) (jK : K ⟶ K'),
      (∀ (y : Rep.coind U.subtype (Rep.res U.subtype X)) (g : G), ((j.hom y : Rep.coind U'.subtype (Rep.res U'.subtype X)) : G → X) g = (y : G → X) g) ∧
      jK ≫ i' = i ≫ j ∧ ι ≫ j = ι' ∧ E ≫ jK = j ≫ E' ∧ j ≫ τ' = (U'.relIndex U : k) • τ := by
  classical

  have hmemj : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X),
      ((y : G → X) : G → X) ∈ Representation.coindV U'.subtype (Rep.res U'.subtype X).ρ :=
    fun y u' g => y.2 ⟨(u' : G), hUU' u'.2⟩ g
  let jlin : Rep.coind U.subtype (Rep.res U.subtype X) →ₗ[k] Rep.coind U'.subtype (Rep.res U'.subtype X) :=
    { toFun := fun y => ⟨(y : G → X), hmemj y⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  let j : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ Rep.coind U'.subtype (Rep.res U'.subtype X) :=
    Rep.ofHom (jlin.intertwiningMap_of_isIntertwiningMap (Rep.coind U.subtype (Rep.res U.subtype X)).ρ
      (Rep.coind U'.subtype (Rep.res U'.subtype X)).ρ (fun g y => rfl))
  have hj : ∀ (y : Rep.coind U.subtype (Rep.res U.subtype X)) (g : G),
      ((j.hom y : Rep.coind U'.subtype (Rep.res U'.subtype X)) : G → X) g = (y : G → X) g := fun _ _ => rfl

  haveI : Fintype (G ⧸ U) := Fintype.ofFinite _
  haveI : Fintype (G ⧸ U') := Fintype.ofFinite _
  have hrel : U'.relIndex U ≠ 0 := fun h0 =>
    (Subgroup.FiniteIndex.index_ne_zero (H := U')) (by rw [← Subgroup.relIndex_mul_index hUU', h0, zero_mul])
  haveI : (U'.subgroupOf U).FiniteIndex := ⟨hrel⟩
  haveI : Fintype (U ⧸ U'.subgroupOf U) := Fintype.ofFinite _
  have hcardT : Fintype.card (U ⧸ U'.subgroupOf U) = U'.relIndex U := by
    rw [Fintype.card_eq_nat_card, ← Subgroup.index_eq_card]
    rfl

  have hsum : ∀ (F : G → X), (∀ (g u : G), u ∈ U → F (g * u) = F g) →
      ∑ᶠ c : G ⧸ U', F c.out = (U'.relIndex U) • ∑ᶠ c : G ⧸ U, F c.out := by
    intro F hF

    let Fb : G ⧸ U → X := fun c => Quotient.liftOn' c F (fun a b h => by
      rw [QuotientGroup.leftRel_apply] at h
      have : b = a * (a⁻¹ * b) := by group
      rw [this, hF a _ h])
    have hFb : ∀ g : G, Fb (QuotientGroup.mk g) = F g := fun _ => rfl
    have houtU : ∀ c : G ⧸ U, F c.out = Fb c := by
      intro c
      conv_rhs => rw [← QuotientGroup.out_eq' c]
      rfl
    let eq := Subgroup.quotientEquivProdOfLE hUU'
    have houtU' : ∀ c : G ⧸ U', F c.out = Fb (eq c).1 := by
      intro c
      have h1 : (eq c).1 = QuotientGroup.mk c.out := by
        conv_lhs => rw [← QuotientGroup.out_eq' c]
        rfl
      rw [h1]
      rfl
    rw [finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype]
    simp_rw [houtU, houtU']
    rw [Fintype.sum_equiv eq (fun c => Fb (eq c).1) (fun x => Fb x.1) (fun _ => rfl), Fintype.sum_prod_type]
    simp only [Finset.sum_const, Finset.card_univ, hcardT]
    rw [Finset.smul_sum]
  have htr : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X), τ'.hom (j.hom y) = (U'.relIndex U : k) • τ.hom y := by
    intro y
    rw [hτ', hτ, Nat.cast_smul_eq_nsmul]
    refine hsum (fun g => X.ρ g ((y : G → X) g⁻¹)) (fun g u hu => ?_)
    show X.ρ (g * u) ((y : G → X) (g * u)⁻¹) = X.ρ g ((y : G → X) g⁻¹)
    have hy := y.2 ⟨u⁻¹, U.inv_mem hu⟩ g⁻¹
    have hy' : (y : G → X) (u⁻¹ * g⁻¹) = X.ρ u⁻¹ ((y : G → X) g⁻¹) := hy
    rw [mul_inv_rev, hy', ← Module.End.mul_apply, ← map_mul, mul_assoc, mul_inv_cancel, mul_one]

  have hrange : ∀ κ : K, ∃ κ' : K', i'.hom κ' = j.hom (i.hom κ) := by
    intro κ
    apply (hτi' _).1
    rw [htr, (hτi _).2 ⟨κ, rfl⟩, smul_zero]
  choose lift hlift using hrange
  have hlift_add : ∀ a b : K, lift (a + b) = lift a + lift b := by
    intro a b
    apply hi'
    rw [map_add, hlift, hlift, hlift, map_add, map_add]
  have hlift_smul : ∀ (c : k) (a : K), lift (c • a) = c • lift a := by
    intro c a
    apply hi'
    rw [map_smul, hlift, hlift, map_smul, map_smul]
  let jKlin : K →ₗ[k] K' := { toFun := lift, map_add' := hlift_add, map_smul' := hlift_smul }
  have hjKeq : ∀ (g : G) (κ : K), jKlin (K.ρ g κ) = K'.ρ g (jKlin κ) := by
    intro g κ
    apply hi'
    show i'.hom (lift (K.ρ g κ)) = i'.hom (K'.ρ g (lift κ))
    rw [hlift, Rep.hom_comm_apply, Rep.hom_comm_apply, Rep.hom_comm_apply, hlift]
  let jK : K ⟶ K' := Rep.ofHom (jKlin.intertwiningMap_of_isIntertwiningMap K.ρ K'.ρ hjKeq)
  have hjK : ∀ κ : K, i'.hom (jK.hom κ) = j.hom (i.hom κ) := fun κ => hlift κ

  refine ⟨j, jK, hj, ?_, ?_, ?_, ?_⟩
  · rw [Rep.hom_ext_iff, Representation.IntertwiningMap.ext_iff]
    apply LinearMap.ext
    intro κ
    exact hjK κ
  · rw [Rep.hom_ext_iff, Representation.IntertwiningMap.ext_iff]
    apply LinearMap.ext
    intro x
    apply Subtype.ext
    funext g
    show ((ι.hom x : Rep.coind U.subtype (Rep.res U.subtype X)) : G → X) g = ((ι'.hom x : Rep.coind U'.subtype (Rep.res U'.subtype X)) : G → X) g
    rw [hι, hι']
  · rw [Rep.hom_ext_iff, Representation.IntertwiningMap.ext_iff]
    apply LinearMap.ext
    intro y
    apply hi'
    show i'.hom (jK.hom (E.hom y)) = i'.hom (E'.hom (j.hom y))
    rw [hjK]
    apply Subtype.ext
    funext g
    show ((i.hom (E.hom y) : Rep.coind U.subtype (Rep.res U.subtype X)) : G → X) g = ((i'.hom (E'.hom (j.hom y)) : Rep.coind U'.subtype (Rep.res U'.subtype X)) : G → X) g
    rw [hE, hE']
    rfl
  · rw [Rep.hom_ext_iff, Representation.IntertwiningMap.ext_iff]
    apply LinearMap.ext
    intro y
    exact htr y

end S_Rep_exists_coind_inclusion_ker_trace
end P2MW

-- merged from Theorems/Thm_Rep_exists_coind_inclusion_ker_trace.lean
section
set_option autoImplicit false

universe u

open CategoryTheory
theorem Rep.exists_coind_inclusion_ker_trace {k G : Type u} [CommRing k] [Group G]
    (U U' : Subgroup G) [U.FiniteIndex] [U'.FiniteIndex] (hUU' : U' ≤ U) (φ : G)
    (X : Rep.{u} k G)
    (ι : X ⟶ Rep.coind U.subtype (Rep.res U.subtype X)) (τ : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ X)
    (ι' : X ⟶ Rep.coind U'.subtype (Rep.res U'.subtype X)) (τ' : Rep.coind U'.subtype (Rep.res U'.subtype X) ⟶ X)
    (hι : ∀ (x : X) (g : G), ((ι.hom x : Rep.coind U.subtype (Rep.res U.subtype X)) : G → X) g = X.ρ g x)
    (hτ : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X), τ.hom y = ∑ᶠ c : G ⧸ U, X.ρ c.out ((y : G → X) (c.out)⁻¹))
    (hι' : ∀ (x : X) (g : G), ((ι'.hom x : Rep.coind U'.subtype (Rep.res U'.subtype X)) : G → X) g = X.ρ g x)
    (hτ' : ∀ y : Rep.coind U'.subtype (Rep.res U'.subtype X), τ'.hom y = ∑ᶠ c : G ⧸ U', X.ρ c.out ((y : G → X) (c.out)⁻¹))
    {K K' : Rep.{u} k G} (i : K ⟶ Rep.coind U.subtype (Rep.res U.subtype X)) (E : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ K) (i' : K' ⟶ Rep.coind U'.subtype (Rep.res U'.subtype X)) (E' : Rep.coind U'.subtype (Rep.res U'.subtype X) ⟶ K')
    (hτi : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X), τ.hom y = 0 ↔ ∃ κ : K, i.hom κ = y)
    (hi' : Function.Injective i'.hom) (hτi' : ∀ y : Rep.coind U'.subtype (Rep.res U'.subtype X), τ'.hom y = 0 ↔ ∃ κ : K', i'.hom κ = y)
    (hE : ∀ (y : Rep.coind U.subtype (Rep.res U.subtype X)) (g : G), ((i.hom (E.hom y) : Rep.coind U.subtype (Rep.res U.subtype X)) : G → X) g = X.ρ φ ((y : G → X) (φ⁻¹ * g)) - (y : G → X) g)
    (hE' : ∀ (y : Rep.coind U'.subtype (Rep.res U'.subtype X)) (g : G), ((i'.hom (E'.hom y) : Rep.coind U'.subtype (Rep.res U'.subtype X)) : G → X) g = X.ρ φ ((y : G → X) (φ⁻¹ * g)) - (y : G → X) g) :
    ∃ (j : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ Rep.coind U'.subtype (Rep.res U'.subtype X)) (jK : K ⟶ K'),
      (∀ (y : Rep.coind U.subtype (Rep.res U.subtype X)) (g : G), ((j.hom y : Rep.coind U'.subtype (Rep.res U'.subtype X)) : G → X) g = (y : G → X) g) ∧
      jK ≫ i' = i ≫ j ∧ ι ≫ j = ι' ∧ E ≫ jK = j ≫ E' ∧ j ≫ τ' = (U'.relIndex U : k) • τ := by p2m_exact_reverting @_root_.P2MW.S_Rep_exists_coind_inclusion_ker_trace.solution

end
