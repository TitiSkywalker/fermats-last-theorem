import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.MarkovCategory.Positive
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.GradedAlgebra.Noetherian
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.MeasureTheory.Measure.FiniteMeasure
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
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
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_KaehlerDifferential_D_ne_zero_of_forall_pow_ne

set_option autoImplicit false

universe u

open Polynomial IntermediateField

theorem solution
    {k : Type u} [Field k] (p : ℕ) (hp : p.Prime) [ExpChar k p]
    (c : k) (hc : ∀ b : k, b ^ p ≠ c) :
    KaehlerDifferential.D (⊥ : Subfield k) k c ≠ 0 := by
  classical
  haveI : Fact p.Prime := ⟨hp⟩
  have hchark : CharP k p := by
    cases ‹ExpChar k p› with
    | zero => exact absurd hp Nat.not_prime_one
    | prime hprime => assumption
  haveI := hchark

  set 𝒮 : Set (Set k) := {F | (∃ F' : Subfield k, (F' : Set k) = F) ∧ (∀ y : k, y ^ p ∈ F) ∧ c ∉ F} with h𝒮
  set F₀ : Subfield k := (frobenius k p).fieldRange with hF₀
  have hF₀S : (F₀ : Set k) ∈ 𝒮 := by
    refine ⟨⟨F₀, rfl⟩, fun y => ⟨y, frobenius_def p y⟩, ?_⟩
    rintro ⟨b, hb⟩
    exact hc b (by rw [← hb, frobenius_def])
  have hchain : ∀ C ⊆ 𝒮, IsChain (fun x1 x2 => x1 ⊆ x2) C → C.Nonempty → ∃ ub ∈ 𝒮, ∀ s ∈ C, s ⊆ ub := by
    intro C hC hCc hCne

    let T : Set (Subfield k) := {F' | (F' : Set k) ∈ C}
    have hTne : T.Nonempty := by
      obtain ⟨s, hs⟩ := hCne
      obtain ⟨⟨F', rfl⟩, -, -⟩ := hC hs
      exact ⟨F', hs⟩
    have hTdir : DirectedOn (fun x1 x2 => x1 ≤ x2) T := by
      rintro F₁ h₁ F₂ h₂
      rcases hCc.total h₁ h₂ with h | h
      · exact ⟨F₂, h₂, SetLike.coe_subset_coe.mp h, le_rfl⟩
      · exact ⟨F₁, h₁, le_rfl, SetLike.coe_subset_coe.mp h⟩
    have hcoe : ((sSup T : Subfield k) : Set k) = ⋃ s ∈ T, (s : Set k) := Subfield.coe_sSup_of_directedOn hTne hTdir
    refine ⟨(sSup T : Subfield k), ⟨⟨_, rfl⟩, ?_, ?_⟩, ?_⟩
    · intro y
      obtain ⟨F', hF'⟩ := hTne
      obtain ⟨-, hpow, -⟩ := hC hF'
      rw [hcoe]; exact Set.mem_biUnion hF' (hpow y)
    · intro hcm
      rw [hcoe] at hcm
      obtain ⟨F', hF', hcF'⟩ := Set.mem_iUnion₂.mp hcm
      exact (hC hF').2.2 hcF'
    · intro s hs
      obtain ⟨⟨F', rfl⟩, -, -⟩ := hC hs
      rw [hcoe]
      exact Set.subset_biUnion_of_mem (u := fun x : Subfield k => (x : Set k)) hs
  obtain ⟨Fset, -, hFmax⟩ := zorn_subset_nonempty 𝒮 hchain _ hF₀S
  obtain ⟨⟨F, rfl⟩, hFpow, hcF⟩ := hFmax.prop

  have hpF : ((p : ℕ) : F) = 0 :=
    (algebraMap F k).injective (by rw [map_natCast, map_zero, CharP.cast_eq_zero])

  have hpoly : ∀ y : k, (aeval y) (X ^ p - C (⟨y ^ p, hFpow y⟩ : F)) = 0 := by
    intro y; simp [sub_eq_zero]; rfl
  have hmonic : ∀ y : k, (X ^ p - C (⟨y ^ p, hFpow y⟩ : F)).Monic := fun y =>
    (monic_X_pow p).sub_of_left (by rw [degree_X_pow]; exact lt_of_le_of_lt degree_C_le (by exact_mod_cast hp.pos))
  have hint : ∀ y : k, IsIntegral F y := fun y => ⟨_, hmonic y, by rw [← aeval_def]; exact hpoly y⟩
  have hirr : ∀ y : k, y ∉ F → Irreducible (X ^ p - C (⟨y ^ p, hFpow y⟩ : F)) := by
    intro y hy
    rw [X_pow_sub_C_irreducible_iff_of_prime hp]
    intro b hb
    apply hy
    have hb' : ((b : F) : k) ^ p = y ^ p := by
      have := congrArg (fun z : F => (z : k)) hb; simpa using this
    rw [← frobenius_def, ← frobenius_def] at hb'
    rw [← frobenius_inj k p hb']
    exact b.2
  have hmin : ∀ y : k, y ∉ F → minpoly F y = X ^ p - C (⟨y ^ p, hFpow y⟩ : F) := fun y hy =>
    (minpoly.eq_of_irreducible_of_monic (hirr y hy) (hpoly y) (hmonic y)).symm
  have hdeg : ∀ y : k, y ∉ F → Module.finrank F F⟮y⟯ = p := by
    intro y hy
    rw [adjoin.finrank (hint y), hmin y hy, natDegree_X_pow_sub_C]

  have htop : F⟮c⟯ = ⊤ := by
    rw [eq_top_iff]
    intro a _
    by_cases ha : a ∈ F
    · exact (F⟮c⟯).algebraMap_mem ⟨a, ha⟩
    ·
      have hca : c ∈ F⟮a⟯ := by
        by_contra hca
        have hmem : ((F⟮a⟯.toSubfield : Subfield k) : Set k) ∈ 𝒮 := by
          refine ⟨⟨_, rfl⟩, fun y => ?_, hca⟩
          exact (F⟮a⟯).algebraMap_mem ⟨y ^ p, hFpow y⟩
        have hle : (F : Set k) ⊆ ((F⟮a⟯.toSubfield : Subfield k) : Set k) := fun y hy => (F⟮a⟯).algebraMap_mem ⟨y, hy⟩
        have heq := hFmax.eq_of_subset hmem hle
        have : a ∈ (F : Set k) := by rw [heq]; exact mem_adjoin_simple_self F a
        exact ha this
      haveI : FiniteDimensional F F⟮a⟯ := adjoin.finiteDimensional (hint a)
      have hle : F⟮c⟯ ≤ F⟮a⟯ := adjoin_simple_le_iff.mpr hca
      have heq : F⟮c⟯ = F⟮a⟯ := eq_of_le_of_finrank_eq hle (by rw [hdeg c hcF, hdeg a ha])
      rw [heq]; exact mem_adjoin_simple_self F a

  have hDF : KaehlerDifferential.D F k c ≠ 0 := by
    intro h0
    have hall : ∀ x : k, KaehlerDifferential.D F k x = 0 := by
      intro x
      have hx : x ∈ (F⟮c⟯).toSubalgebra := by rw [htop]; exact Algebra.mem_top
      rw [adjoin_simple_toSubalgebra_of_isAlgebraic (hint c).isAlgebraic, Algebra.adjoin_singleton_eq_range_aeval] at hx
      obtain ⟨f, rfl⟩ := hx
      rw [AlgHom.toRingHom_eq_coe, RingHom.coe_coe, Derivation.map_aeval, h0, smul_zero]
    have hsub : Subsingleton Ω[k⁄F] := by
      have htop' := KaehlerDifferential.span_range_derivation F k
      have hbot : (⊤ : Submodule k Ω[k⁄F]) = ⊥ := by
        rw [← htop', Submodule.span_eq_bot]
        rintro _ ⟨x, rfl⟩; exact hall x
      refine ⟨fun a b => ?_⟩
      have ha : a ∈ (⊤ : Submodule k Ω[k⁄F]) := Submodule.mem_top
      have hb : b ∈ (⊤ : Submodule k Ω[k⁄F]) := Submodule.mem_top
      rw [hbot, Submodule.mem_bot] at ha hb
      rw [ha, hb]
    haveI : Algebra.FormallyUnramified F k := ⟨hsub⟩
    have hfr : Module.finrank F k = p := by rw [← IntermediateField.finrank_top', ← htop, hdeg c hcF]
    haveI : Module.Finite F k := Module.finite_of_finrank_pos (by rw [hfr]; exact hp.pos)
    haveI : Algebra.EssFiniteType F k := inferInstance
    haveI := Algebra.FormallyEtale.of_formallyUnramified_of_field F k
    have hsep : Algebra.IsSeparable F k := (Algebra.FormallyEtale.iff_isSeparable F k).mp ‹_›
    have hcsep : IsSeparable F c := Algebra.IsSeparable.isSeparable F c
    rw [IsSeparable, hmin c hcF, Polynomial.Separable] at hcsep
    have hder : derivative (X ^ p - C (⟨c ^ p, hFpow c⟩ : F)) = 0 := by
      rw [derivative_sub, derivative_X_pow, derivative_C, sub_zero, hpF, C_0, zero_mul]
    rw [hder, isCoprime_zero_right] at hcsep
    have h1 := natDegree_eq_zero_of_isUnit hcsep
    rw [natDegree_X_pow_sub_C] at h1
    exact hp.ne_zero h1

  letI : Algebra (⊥ : Subfield k) F := (Subfield.inclusion (bot_le : (⊥ : Subfield k) ≤ F)).toAlgebra
  haveI : IsScalarTower (⊥ : Subfield k) F k := IsScalarTower.of_algebraMap_eq (fun x => rfl)
  intro h0
  apply hDF
  have := KaehlerDifferential.map_D (⊥ : Subfield k) F k k c
  rw [h0, map_zero, Algebra.algebraMap_self, RingHom.id_apply] at this
  exact this.symm

end S_KaehlerDifferential_D_ne_zero_of_forall_pow_ne
end P2MW

-- merged from Theorems/Thm_KaehlerDifferential_D_ne_zero_of_forall_pow_ne.lean
section
set_option autoImplicit false

universe u

theorem KaehlerDifferential.D_ne_zero_of_forall_pow_ne
    {k : Type u} [Field k] (p : ℕ) (hp : p.Prime) [ExpChar k p]
    (c : k) (hc : ∀ b : k, b ^ p ≠ c) :
    KaehlerDifferential.D (⊥ : Subfield k) k c ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_KaehlerDifferential_D_ne_zero_of_forall_pow_ne.solution

end
