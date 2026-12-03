import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.StructureSheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Stalk
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Sheaves.LocalPredicate
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_exists_span_eq_top_forall_exists_algebraMap_comp_eq_comp_of_bijective_tensorProduct

set_option autoImplicit false

open scoped TensorProduct

universe u

open TensorProduct in
set_option maxHeartbeats 3200000 in
theorem solution
    (𝒪 : Type u) [CommRing 𝒪] (𝒪' : Type u) [CommRing 𝒪'] [Algebra 𝒪 𝒪']
    (G : Type) [Group G] [Finite G] (τ : G →* (𝒪' ≃ₐ[𝒪] 𝒪'))
    (hgal : Function.Bijective fun x : 𝒪' ⊗[𝒪] 𝒪' => fun σ : G =>
      Algebra.TensorProduct.lmul' (S := 𝒪') 𝒪
        (Algebra.TensorProduct.map (AlgHom.id 𝒪 𝒪') ((τ σ : 𝒪' ≃ₐ[𝒪] 𝒪') : 𝒪' →ₐ[𝒪] 𝒪') x))
    (S : Type u) [CommRing S] (s₁ s₂ : 𝒪' →+* S)
    (hs : s₁.comp (algebraMap 𝒪 𝒪') = s₂.comp (algebraMap 𝒪 𝒪')) :
    ∃ (k : ℕ) (r : Fin k → S), Ideal.span (Set.range r) = ⊤ ∧ ∀ i : Fin k, ∃ σ : G,
      (algebraMap S (Localization.Away (r i))).comp s₂ =
        (algebraMap S (Localization.Away (r i))).comp (s₁.comp ((τ σ : 𝒪' ≃ₐ[𝒪] 𝒪') : 𝒪' →+* 𝒪')) := by
  classical
  haveI : Fintype G := Fintype.ofFinite G

  letI algOS : Algebra 𝒪 S := (s₁.comp (algebraMap 𝒪 𝒪')).toAlgebra
  have halgS : ∀ r : 𝒪, algebraMap 𝒪 S r = s₁ (algebraMap 𝒪 𝒪' r) := fun _ => rfl
  let s₁' : 𝒪' →ₐ[𝒪] S := { s₁ with commutes' := fun r => (halgS r).symm }
  have hc₂ : ∀ r : 𝒪, s₂ (algebraMap 𝒪 𝒪' r) = algebraMap 𝒪 S r := fun r => by
    rw [halgS]; exact (RingHom.congr_fun hs r).symm
  let s₂' : 𝒪' →ₐ[𝒪] S := { s₂ with commutes' := hc₂ }

  let Φa : 𝒪' ⊗[𝒪] 𝒪' →ₐ[𝒪] (G → 𝒪') :=
    Pi.algHom 𝒪 _ (fun σ => (Algebra.TensorProduct.lmul' (S := 𝒪') 𝒪).comp
      (Algebra.TensorProduct.map (AlgHom.id 𝒪 𝒪') ((τ σ : 𝒪' ≃ₐ[𝒪] 𝒪') : 𝒪' →ₐ[𝒪] 𝒪')))
  have hΦa : ∀ (x : 𝒪' ⊗[𝒪] 𝒪') (σ : G), Φa x σ =
      Algebra.TensorProduct.lmul' (S := 𝒪') 𝒪 (Algebra.TensorProduct.map (AlgHom.id 𝒪 𝒪') ((τ σ : 𝒪' ≃ₐ[𝒪] 𝒪') : 𝒪' →ₐ[𝒪] 𝒪') x) :=
    fun _ _ => rfl
  have hbij : Function.Bijective Φa := hgal
  let Φe : 𝒪' ⊗[𝒪] 𝒪' ≃ₐ[𝒪] (G → 𝒪') := AlgEquiv.ofBijective Φa hbij
  have hΦe_tmul : ∀ (a b : 𝒪') (σ : G), Φe (a ⊗ₜ b) σ = a * τ σ b := by
    intro a b σ
    show Φa (a ⊗ₜ b) σ = _
    rw [hΦa, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.lmul'_apply_tmul]
    rfl

  let Θ : 𝒪' ⊗[𝒪] 𝒪' →ₐ[𝒪] S := Algebra.TensorProduct.productMap s₁' s₂'
  have hΘ : ∀ a b : 𝒪', Θ (a ⊗ₜ b) = s₁ a * s₂ b := fun a b => Algebra.TensorProduct.productMap_apply_tmul _ _ a b
  let χ : (G → 𝒪') →ₐ[𝒪] S := Θ.comp (Φe.symm : (G → 𝒪') →ₐ[𝒪] 𝒪' ⊗[𝒪] 𝒪')
  have hχΦ : ∀ z, χ (Φe z) = Θ z := fun z => by
    show Θ (Φe.symm (Φe z)) = Θ z
    rw [AlgEquiv.symm_apply_apply]

  let e : G → S := fun σ => χ (Pi.single σ 1)
  have he_mul : ∀ σ σ' : G, σ ≠ σ' → e σ * e σ' = 0 := by
    intro σ σ' hne
    show χ (Pi.single σ 1) * χ (Pi.single σ' 1) = 0
    rw [← map_mul]
    have : (Pi.single σ (1 : 𝒪') : G → 𝒪') * Pi.single σ' 1 = 0 := by
      funext ρ
      rcases eq_or_ne ρ σ with h | h
      · subst h; simp [hne]
      · simp [Pi.single_eq_of_ne h]
    rw [this, map_zero]
  have he_idem : ∀ σ : G, e σ * e σ = e σ := by
    intro σ
    show χ (Pi.single σ 1) * χ (Pi.single σ 1) = χ (Pi.single σ 1)
    rw [← map_mul]
    congr 1
    funext ρ
    rcases eq_or_ne ρ σ with h | h
    · subst h; simp
    · simp [Pi.single_eq_of_ne h]
  have he_sum : ∑ σ : G, e σ = 1 := by
    show ∑ σ : G, χ (Pi.single σ 1) = 1
    have h := Finset.univ_sum_single (1 : G → 𝒪')
    simp only [Pi.one_apply] at h
    rw [← map_sum, h, map_one]

  have hconst : ∀ c : 𝒪', Φe (c ⊗ₜ 1) = fun _ => c := by
    intro c; funext σ; rw [hΦe_tmul, map_one, mul_one]
  have hχ_single : ∀ (σ : G) (c : 𝒪'), χ (Pi.single σ c) = s₁ c * e σ := by
    intro σ c
    have : (Pi.single σ c : G → 𝒪') = Φe (c ⊗ₜ 1) * Pi.single σ 1 := by
      rw [hconst]; funext ρ
      rcases eq_or_ne ρ σ with h | h
      · subst h; simp
      · simp [Pi.single_eq_of_ne h]
    show χ (Pi.single σ c) = s₁ c * χ (Pi.single σ 1)
    rw [this, map_mul, hχΦ, hΘ, map_one, mul_one]
  have hkey : ∀ y : 𝒪', s₂ y = ∑ σ : G, s₁ (τ σ y) * e σ := by
    intro y
    have h1 : s₂ y = Θ (1 ⊗ₜ y) := by rw [hΘ, map_one, one_mul]
    have h2 : Φe ((1 : 𝒪') ⊗ₜ y) = ∑ σ : G, (Pi.single σ (τ σ y) : G → 𝒪') := by
      rw [Finset.univ_sum_single (fun σ => τ σ y)]
      funext σ; rw [hΦe_tmul, one_mul]
    rw [h1, ← hχΦ, h2, map_sum]
    exact Finset.sum_congr rfl fun σ _ => hχ_single σ _

  refine ⟨Fintype.card G, fun i => e ((Fintype.equivFin G).symm i), ?_, ?_⟩
  · rw [Ideal.eq_top_iff_one, ← he_sum]
    refine Ideal.sum_mem _ fun σ _ => Ideal.subset_span ⟨Fintype.equivFin G σ, ?_⟩
    show e ((Fintype.equivFin G).symm (Fintype.equivFin G σ)) = e σ
    rw [Equiv.symm_apply_apply]
  · intro i
    refine ⟨(Fintype.equivFin G).symm i, ?_⟩
    set σ := (Fintype.equivFin G).symm i
    set L := Localization.Away (e σ)
    have hu : IsUnit (algebraMap S L (e σ)) := IsLocalization.Away.algebraMap_isUnit (e σ)
    have h1 : algebraMap S L (e σ) = 1 := by
      obtain ⟨u, hu'⟩ := hu
      have hid : algebraMap S L (e σ) * algebraMap S L (e σ) = algebraMap S L (e σ) := by rw [← map_mul, he_idem]
      rw [← hu'] at hid ⊢
      have := congrArg (fun z => (↑u⁻¹ : L) * z) hid
      simpa [← mul_assoc] using this
    have h0 : ∀ σ' : G, σ' ≠ σ → algebraMap S L (e σ') = 0 := by
      intro σ' hne
      have := congrArg (algebraMap S L) (he_mul σ' σ hne)
      rwa [map_mul, h1, mul_one, map_zero] at this
    apply RingHom.ext
    intro y
    show algebraMap S L (s₂ y) = algebraMap S L (s₁ ((τ σ : 𝒪' ≃ₐ[𝒪] 𝒪') y))
    rw [hkey, map_sum, Finset.sum_eq_single σ]
    · rw [map_mul, h1, mul_one]
    · intro σ' _ hne; rw [map_mul, h0 σ' hne, mul_zero]
    · intro h; exact absurd (Finset.mem_univ σ) h

end S_Algebra_exists_span_eq_top_forall_exists_algebraMap_comp_eq_comp_of_bijective_tensorProduct
end P2MW

-- merged from Theorems/Thm_Algebra_exists_span_eq_top_forall_exists_algebraMap_comp_eq_comp_of_bijective_tensorProduct.lean
section
set_option autoImplicit false

open scoped TensorProduct

universe u

theorem Algebra.exists_span_eq_top_forall_exists_algebraMap_comp_eq_comp_of_bijective_tensorProduct
    (𝒪 : Type u) [CommRing 𝒪] (𝒪' : Type u) [CommRing 𝒪'] [Algebra 𝒪 𝒪']
    (G : Type) [Group G] [Finite G] (τ : G →* (𝒪' ≃ₐ[𝒪] 𝒪'))
    (hgal : Function.Bijective fun x : 𝒪' ⊗[𝒪] 𝒪' => fun σ : G =>
      Algebra.TensorProduct.lmul' (S := 𝒪') 𝒪
        (Algebra.TensorProduct.map (AlgHom.id 𝒪 𝒪') ((τ σ : 𝒪' ≃ₐ[𝒪] 𝒪') : 𝒪' →ₐ[𝒪] 𝒪') x))
    (S : Type u) [CommRing S] (s₁ s₂ : 𝒪' →+* S)
    (hs : s₁.comp (algebraMap 𝒪 𝒪') = s₂.comp (algebraMap 𝒪 𝒪')) :
    ∃ (k : ℕ) (r : Fin k → S), Ideal.span (Set.range r) = ⊤ ∧ ∀ i : Fin k, ∃ σ : G,
      (algebraMap S (Localization.Away (r i))).comp s₂ =
        (algebraMap S (Localization.Away (r i))).comp (s₁.comp ((τ σ : 𝒪' ≃ₐ[𝒪] 𝒪') : 𝒪' →+* 𝒪')) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_exists_span_eq_top_forall_exists_algebraMap_comp_eq_comp_of_bijective_tensorProduct.solution

end
