import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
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
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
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
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_exists_span_pair_sup_maximalIdeal_smul_top_eq_top_of_isCompl_of_involution

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace TilouineArgument

open Submodule

variable {R : Type*} [CommRing R] [IsLocalRing R]
  {V : Type*} [AddCommGroup V] [Module R V]

theorem eq_top_or_eq_top_of_sup_eq_top {I J : Ideal R} (h : I ⊔ J = ⊤) : I = ⊤ ∨ J = ⊤ := by
  by_contra hIJ
  push Not at hIJ
  have hle : I ⊔ J ≤ IsLocalRing.maximalIdeal R :=
    sup_le (IsLocalRing.le_maximalIdeal hIJ.1) (IsLocalRing.le_maximalIdeal hIJ.2)
  rw [h, top_le_iff] at hle
  exact (IsLocalRing.maximalIdeal.isMaximal R).ne_top hle

theorem core (X Y : Submodule R V) (hXY : IsCompl X Y) (φ : ↥X ≃ₗ[R] R)
    (hY : ∀ W₁ W₂ : Submodule R ↥Y, IsCompl W₁ W₂ → W₁ = ⊥ ∨ W₂ = ⊥)
    (E F : Submodule R V) (hEF : IsCompl E F)
    (hbal : Nonempty
      (↥(E.map (IsLocalRing.maximalIdeal R • (⊤ : Submodule R V)).mkQ) ≃ₗ[R]
        ↥(F.map (IsLocalRing.maximalIdeal R • (⊤ : Submodule R V)).mkQ)))
    (hE : Submodule.map (φ.toLinearMap ∘ₗ X.projectionOnto Y hXY) E = ⊤) :
    ∃ v w : V, Submodule.span R {v, w} ⊔ IsLocalRing.maximalIdeal R • (⊤ : Submodule R V) = ⊤ := by
  set 𝔪 : Ideal R := IsLocalRing.maximalIdeal R with h𝔪
  set π : V →ₗ[R] R := φ.toLinearMap ∘ₗ X.projectionOnto Y hXY with hπ

  have hπY : ∀ y ∈ Y, π y = 0 := fun y hy => by
    simp only [hπ, LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply,
      Submodule.projectionOnto_apply_of_mem_right hXY hy, map_zero]
  have hkerπ : ∀ v : V, π v = 0 → v ∈ Y := fun v hv => by
    have : X.projectionOnto Y hXY v = 0 := by
      apply φ.injective
      rw [map_zero]
      exact hv
    exact (Submodule.projectionOnto_apply_eq_zero_iff hXY).mp this

  obtain ⟨v₀, hv₀E, hv₀⟩ : ∃ v₀ ∈ E, π v₀ = 1 := by
    have h1 : (1 : R) ∈ Submodule.map π E := by rw [hE]; exact Submodule.mem_top
    obtain ⟨v₀, hv₀E, hv₀⟩ := Submodule.mem_map.mp h1
    exact ⟨v₀, hv₀E, hv₀⟩

  have hA : ∀ v : V, v - π v • v₀ ∈ Y := fun v => by
    apply hkerπ
    rw [map_sub, map_smul, hv₀, smul_eq_mul, mul_one, sub_self]

  set R' : Submodule R V := Submodule.span R {v₀} with hR'
  have hR'E : R' ≤ E := by
    rw [hR', Submodule.span_singleton_le_iff_mem]; exact hv₀E
  have hπR' : ∀ r ∈ R', r = π r • v₀ := fun r hr => by
    obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hr
    rw [map_smul, hv₀, smul_eq_mul, mul_one]
  have hR'Y : IsCompl Y R' := by
    refine IsCompl.of_eq ?_ ?_
    · rw [Submodule.eq_bot_iff]
      intro r hr
      obtain ⟨hrY, hrR'⟩ := Submodule.mem_inf.mp hr
      rw [hπR' r hrR', hπY r hrY, zero_smul]
    · rw [Submodule.eq_top_iff']
      intro v
      rw [Submodule.mem_sup]
      refine ⟨v - π v • v₀, hA v, π v • v₀, ?_, sub_add_cancel _ _⟩
      exact Submodule.smul_mem _ _ (Submodule.subset_span rfl)

  set q : V →ₗ[R] ↥Y := Y.projectionOnto R' hR'Y with hq
  have hqY : ∀ y : ↥Y, q y = y := fun y => Submodule.projectionOnto_apply_left hR'Y y
  have hqR' : ∀ r ∈ R', q r = 0 := fun r hr => Submodule.projectionOnto_apply_of_mem_right hR'Y hr
  have hqker : ∀ v : V, q v = 0 → v ∈ R' := fun v hv =>
    (Submodule.projectionOnto_apply_eq_zero_iff hR'Y).mp hv

  set W : Submodule R V := E ⊓ Y with hW

  have hEdec : ∀ e ∈ E, ∃ a : R, ∃ w ∈ W, e = a • v₀ + w := fun e he => by
    refine ⟨π e, e - π e • v₀, ?_, ?_⟩
    · exact Submodule.mem_inf.mpr ⟨E.sub_mem he (E.smul_mem _ hv₀E), hA e⟩
    · rw [add_sub_cancel]

  have hcompl : IsCompl (Submodule.map q W) (Submodule.map q F) := by
    refine IsCompl.of_eq ?_ ?_
    · rw [Submodule.eq_bot_iff]
      intro y hy
      obtain ⟨hyW, hyF⟩ := Submodule.mem_inf.mp hy
      obtain ⟨w, hw, hwy⟩ := Submodule.mem_map.mp hyW
      obtain ⟨f, hf, hfy⟩ := Submodule.mem_map.mp hyF

      have hwf : w - f ∈ R' := hqker _ (by rw [map_sub, hwy, hfy, sub_self])
      have hfE : f ∈ E := by
        have : w - (w - f) = f := sub_sub_cancel w f
        rw [← this]
        exact E.sub_mem (Submodule.mem_inf.mp hw).1 (hR'E hwf)
      have hf0 : f = 0 := by
        have : f ∈ E ⊓ F := Submodule.mem_inf.mpr ⟨hfE, hf⟩
        rwa [hEF.inf_eq_bot, Submodule.mem_bot] at this
      rw [← hfy, hf0, map_zero]
    · rw [Submodule.eq_top_iff']
      intro y

      have hy : (y : V) ∈ E ⊔ F := by rw [hEF.sup_eq_top]; exact Submodule.mem_top
      obtain ⟨e, he, f, hf, hef⟩ := Submodule.mem_sup.mp hy
      obtain ⟨a, w, hw, rfl⟩ := hEdec e he
      rw [Submodule.mem_sup]
      refine ⟨q w, Submodule.mem_map_of_mem hw, q f, Submodule.mem_map_of_mem hf, ?_⟩
      have : q (y : V) = q w + q f := by
        rw [← hef, map_add, map_add, hqR' _ (Submodule.smul_mem _ _ (Submodule.subset_span rfl)),
          zero_add]
      rw [← this, hqY]

  rcases hY _ _ hcompl with hqW | hqF
  ·

    have hW0 : ∀ w ∈ W, w = 0 := fun w hw => by
      have hqw : q w = 0 := by
        have : q w ∈ Submodule.map q W := Submodule.mem_map_of_mem hw
        rwa [hqW, Submodule.mem_bot] at this
      have hwR' : w ∈ R' := hqker w hqw
      have : w ∈ Y ⊓ R' := Submodule.mem_inf.mpr ⟨(Submodule.mem_inf.mp hw).2, hwR'⟩
      rwa [hR'Y.inf_eq_bot, Submodule.mem_bot] at this
    have hEgen : ∀ e ∈ E, ∃ a : R, e = a • v₀ := fun e he => by
      obtain ⟨a, w, hw, rfl⟩ := hEdec e he
      exact ⟨a, by rw [hW0 w hw, add_zero]⟩
    obtain ⟨ψ⟩ := hbal
    set N : Submodule R V := 𝔪 • (⊤ : Submodule R V) with hN

    let e₀ : ↥(E.map N.mkQ) := ⟨N.mkQ v₀, Submodule.mem_map_of_mem hv₀E⟩
    obtain ⟨w₀, hw₀F, hw₀⟩ := Submodule.mem_map.mp (ψ e₀).2
    refine ⟨v₀, w₀, ?_⟩
    rw [Submodule.eq_top_iff']
    intro v
    have hv : v ∈ E ⊔ F := by rw [hEF.sup_eq_top]; exact Submodule.mem_top
    obtain ⟨e, he, f, hf, rfl⟩ := Submodule.mem_sup.mp hv
    obtain ⟨a, rfl⟩ := hEgen e he

    have hEcyc : ∀ z : ↥(E.map N.mkQ), ∃ b : R, z = b • e₀ := fun z => by
      obtain ⟨e', he', hz⟩ := Submodule.mem_map.mp z.2
      obtain ⟨b, rfl⟩ := hEgen e' he'
      refine ⟨b, Subtype.ext ?_⟩
      rw [Submodule.coe_smul, ← hz, map_smul]

    have hfclass : ∃ b : R, f - b • w₀ ∈ N := by
      let fbar : ↥(F.map N.mkQ) := ⟨N.mkQ f, Submodule.mem_map_of_mem hf⟩
      obtain ⟨b, hb⟩ := hEcyc (ψ.symm fbar)
      refine ⟨b, ?_⟩
      have h1 : fbar = b • ψ e₀ := by
        rw [← map_smul, ← hb, LinearEquiv.apply_symm_apply]
      have h2 : N.mkQ f = b • N.mkQ w₀ := by
        have := congrArg Subtype.val h1
        rw [Submodule.coe_smul] at this
        rw [hw₀]
        exact this
      rw [← Submodule.Quotient.mk_eq_zero, ← Submodule.mkQ_apply, map_sub, map_smul, h2, sub_self]
    obtain ⟨b, hb⟩ := hfclass
    rw [Submodule.mem_sup]
    refine ⟨a • v₀ + b • w₀, ?_, f - b • w₀, hb, by abel⟩
    exact Submodule.mem_span_pair.mpr ⟨a, b, rfl⟩
  ·

    exfalso
    have hF0 : F = ⊥ := by
      rw [Submodule.eq_bot_iff]
      intro f hf
      have hqf : q f = 0 := by
        have : q f ∈ Submodule.map q F := Submodule.mem_map_of_mem hf
        rwa [hqF, Submodule.mem_bot] at this
      have hfE : f ∈ E := hR'E (hqker f hqf)
      have : f ∈ E ⊓ F := Submodule.mem_inf.mpr ⟨hfE, hf⟩
      rwa [hEF.inf_eq_bot, Submodule.mem_bot] at this
    obtain ⟨ψ⟩ := hbal
    set N : Submodule R V := 𝔪 • (⊤ : Submodule R V) with hN

    have hsub : Subsingleton ↥(F.map N.mkQ) := by
      refine ⟨fun x y => Subtype.ext ?_⟩
      obtain ⟨x', hx', hx⟩ := Submodule.mem_map.mp x.2
      obtain ⟨y', hy', hy⟩ := Submodule.mem_map.mp y.2
      rw [hF0, Submodule.mem_bot] at hx' hy'
      rw [← hx, ← hy, hx', hy']
    have hcl : (⟨N.mkQ v₀, Submodule.mem_map_of_mem hv₀E⟩ : ↥(E.map N.mkQ)) = 0 := by
      apply ψ.injective
      exact Subsingleton.elim _ _
    have hv₀𝔪 : v₀ ∈ N := by
      have hval : N.mkQ v₀ = 0 := congrArg Subtype.val hcl
      rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero] at hval
      exact hval

    have hπ𝔪 : π v₀ ∈ 𝔪 • (⊤ : Submodule R R) := by
      have h1 : π v₀ ∈ Submodule.map π N := Submodule.mem_map_of_mem hv₀𝔪
      rw [hN, Submodule.map_smul''] at h1
      exact Submodule.smul_mono le_rfl (le_top (a := Submodule.map π ⊤)) h1
    rw [hv₀, Ideal.smul_eq_mul, Ideal.mul_top] at hπ𝔪
    exact (IsLocalRing.maximalIdeal.isMaximal R).ne_top ((Ideal.eq_top_iff_one _).mpr hπ𝔪)

theorem isCompl_ker_sub_ker_add (h2 : IsUnit (2 : R)) (τ : V →ₗ[R] V) (hτ : τ ∘ₗ τ = LinearMap.id) :
    IsCompl (LinearMap.ker (τ - LinearMap.id)) (LinearMap.ker (τ + LinearMap.id)) := by
  obtain ⟨u, hu⟩ := h2
  have hττ : ∀ v, τ (τ v) = v := fun v => by
    have := LinearMap.congr_fun hτ v
    simpa using this
  refine IsCompl.of_eq ?_ ?_
  · rw [Submodule.eq_bot_iff]
    intro v hv
    obtain ⟨h1, h2'⟩ := Submodule.mem_inf.mp hv
    rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.id_apply, sub_eq_zero] at h1
    rw [LinearMap.mem_ker, LinearMap.add_apply, LinearMap.id_apply, h1] at h2'

    have h2v : (2 : R) • v = 0 := by rw [two_smul]; exact h2'
    have : (↑u⁻¹ * (2 : R)) • v = 0 := by rw [mul_smul, h2v, smul_zero]
    rwa [← hu, Units.inv_mul, one_smul] at this
  · rw [Submodule.eq_top_iff']
    intro v
    rw [Submodule.mem_sup]
    refine ⟨(↑u⁻¹ : R) • (v + τ v), ?_, (↑u⁻¹ : R) • (v - τ v), ?_, ?_⟩
    · rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.id_apply, map_smul, map_add, hττ,
        add_comm (τ v) v, sub_self]
    · rw [LinearMap.mem_ker, LinearMap.add_apply, LinearMap.id_apply, map_smul, map_sub, hττ,
        ← smul_add, sub_add_sub_cancel', sub_self, smul_zero]
    · rw [← smul_add, add_add_sub_cancel, ← two_smul R v, smul_smul, ← hu, Units.inv_mul, one_smul]

theorem main (h2 : IsUnit (2 : R)) (τ : V →ₗ[R] V) (hτ : τ ∘ₗ τ = LinearMap.id)
    (X Y : Submodule R V) (hXY : IsCompl X Y) (hX : Nonempty (↥X ≃ₗ[R] R))
    (hY : ∀ W₁ W₂ : Submodule R ↥Y, IsCompl W₁ W₂ → W₁ = ⊥ ∨ W₂ = ⊥)
    (hbal : Nonempty
      (↥((LinearMap.ker (τ - LinearMap.id)).map (IsLocalRing.maximalIdeal R • (⊤ : Submodule R V)).mkQ) ≃ₗ[R]
        ↥((LinearMap.ker (τ + LinearMap.id)).map (IsLocalRing.maximalIdeal R • (⊤ : Submodule R V)).mkQ))) :
    ∃ v w : V, Submodule.span R {v, w} ⊔ IsLocalRing.maximalIdeal R • (⊤ : Submodule R V) = ⊤ := by
  obtain ⟨φ⟩ := hX
  set π : V →ₗ[R] R := φ.toLinearMap ∘ₗ X.projectionOnto Y hXY with hπ
  have hEF := isCompl_ker_sub_ker_add h2 τ hτ

  have hsurj : Submodule.map π ⊤ = ⊤ := by
    rw [Submodule.map_top, LinearMap.range_eq_top]
    intro a
    refine ⟨(φ.symm a : ↥X), ?_⟩
    simp only [hπ, LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply,
      Submodule.projectionOnto_apply_left, LinearEquiv.apply_symm_apply]
  have hsup : Submodule.map π (LinearMap.ker (τ - LinearMap.id)) ⊔
      Submodule.map π (LinearMap.ker (τ + LinearMap.id)) = ⊤ := by
    rw [← Submodule.map_sup, hEF.sup_eq_top, hsurj]
  rcases eq_top_or_eq_top_of_sup_eq_top hsup with hp | hm
  · exact core X Y hXY φ hY _ _ hEF hbal hp
  · obtain ⟨ψ⟩ := hbal
    exact core X Y hXY φ hY _ _ hEF.symm ⟨ψ.symm⟩ hm

end TilouineArgument

theorem solution
    {R : Type*} [CommRing R] [IsLocalRing R] (h2 : IsUnit (2 : R))
    {V : Type*} [AddCommGroup V] [Module R V]
    (τ : V →ₗ[R] V) (hτ : τ ∘ₗ τ = LinearMap.id)
    (X Y : Submodule R V) (hXY : IsCompl X Y) (hX : Nonempty (↥X ≃ₗ[R] R))
    (hY : ∀ W₁ W₂ : Submodule R ↥Y, IsCompl W₁ W₂ → W₁ = ⊥ ∨ W₂ = ⊥)
    (hbal : Nonempty
      (↥((LinearMap.ker (τ - LinearMap.id)).map (IsLocalRing.maximalIdeal R • (⊤ : Submodule R V)).mkQ) ≃ₗ[R]
        ↥((LinearMap.ker (τ + LinearMap.id)).map (IsLocalRing.maximalIdeal R • (⊤ : Submodule R V)).mkQ))) :
    ∃ v w : V, Submodule.span R {v, w} ⊔ IsLocalRing.maximalIdeal R • (⊤ : Submodule R V) = ⊤ :=
  TilouineArgument.main h2 τ hτ X Y hXY hX hY hbal

end S_IsLocalRing_exists_span_pair_sup_maximalIdeal_smul_top_eq_top_of_isCompl_of_involution
end P2MW

-- merged from Theorems/Thm_IsLocalRing_exists_span_pair_sup_maximalIdeal_smul_top_eq_top_of_isCompl_of_involution.lean
section
set_option autoImplicit false

theorem IsLocalRing.exists_span_pair_sup_maximalIdeal_smul_top_eq_top_of_isCompl_of_involution
    {R : Type*} [CommRing R] [IsLocalRing R] (h2 : IsUnit (2 : R))
    {V : Type*} [AddCommGroup V] [Module R V]
    (τ : V →ₗ[R] V) (hτ : τ ∘ₗ τ = LinearMap.id)
    (X Y : Submodule R V) (hXY : IsCompl X Y) (hX : Nonempty (↥X ≃ₗ[R] R))
    (hY : ∀ W₁ W₂ : Submodule R ↥Y, IsCompl W₁ W₂ → W₁ = ⊥ ∨ W₂ = ⊥)
    (hbal : Nonempty
      (↥((LinearMap.ker (τ - LinearMap.id)).map (IsLocalRing.maximalIdeal R • (⊤ : Submodule R V)).mkQ) ≃ₗ[R]
        ↥((LinearMap.ker (τ + LinearMap.id)).map (IsLocalRing.maximalIdeal R • (⊤ : Submodule R V)).mkQ))) :
    ∃ v w : V, Submodule.span R {v, w} ⊔ IsLocalRing.maximalIdeal R • (⊤ : Submodule R V) = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_exists_span_pair_sup_maximalIdeal_smul_top_eq_top_of_isCompl_of_involution.solution

end
