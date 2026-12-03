import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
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

namespace P2MW.S_AddMonoidHom_natCard_le_pow_finrank_of_apply_eq_self_of_map_pow_smul

set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace EigenCartierCount

variable {K : Type*} [Field K] (p : ℕ) [Fact p.Prime] [CharP K p] [PerfectField K]

scoped instance instPerfectRing : PerfectRing K p := PerfectField.toPerfectRing p

noncomputable abbrev ρ : K ≃+* K := (frobeniusEquiv K p).symm

lemma ρ_pow (c : K) : (ρ (K := K) p c) ^ p = c := by
  show frobenius K p ((frobeniusEquiv K p).symm c) = c
  exact frobenius_apply_frobeniusEquiv_symm K p c

lemma ρ_eq_of_pow_eq (c : K) (hc : c ^ p = c) : ρ (K := K) p c = c := by
  apply (frobeniusEquiv K p).injective
  show frobeniusEquiv K p ((frobeniusEquiv K p).symm c) = frobeniusEquiv K p c
  rw [RingEquiv.apply_symm_apply, frobeniusEquiv_apply, frobenius_def, hc]

lemma ρ_castHom (k : ZMod p) : ρ (K := K) p (ZMod.castHom (dvd_refl p) K k) = ZMod.castHom (dvd_refl p) K k := by
  apply ρ_eq_of_pow_eq
  rw [← map_pow, ZMod.pow_card]

lemma semi_K {F M : Type*} [Field F] [Algebra K F] [AddCommGroup M] [Module F M] [Module K M]
    [IsScalarTower K F M] (C : M →+ M) (hsemi : ∀ (f : F) (m : M), C (f ^ p • m) = f • C m)
    (c : K) (m : M) : C (c • m) = ρ (K := K) p c • C m := by
  have h1 : c • m = (algebraMap K F (ρ (K := K) p c)) ^ p • m := by
    rw [← map_pow, ρ_pow, algebraMap_smul]
  rw [h1, hsemi, algebraMap_smul]

lemma exists_castHom_eq_of_ρ_eq (c : K) (hc : ρ (K := K) p c = c) :
    ∃ k : ZMod p, ZMod.castHom (dvd_refl p) K k = c := by
  classical
  have hcp : c ^ p = c := by
    conv_lhs => rw [← hc]
    exact ρ_pow p c
  let f : Polynomial K := Polynomial.X ^ p - Polynomial.X
  have hp1 : 1 < p := (Fact.out : p.Prime).one_lt
  have hf0 : f ≠ 0 := FiniteField.X_pow_card_sub_X_ne_zero K hp1
  have hdeg : f.natDegree = p := FiniteField.X_pow_card_sub_X_natDegree_eq K hp1
  have hroot : ∀ x : K, x ^ p = x → x ∈ f.roots := by
    intro x hx
    rw [Polynomial.mem_roots hf0, Polynomial.IsRoot, Polynomial.eval_sub, Polynomial.eval_pow,
      Polynomial.eval_X, hx, sub_self]
  let ι' : ZMod p →+* K := ZMod.castHom (dvd_refl p) K
  have hinj : Function.Injective ι' := ZMod.castHom_injective K
  have himg : ∀ k : ZMod p, ι' k ∈ f.roots := fun k => hroot _ (by rw [← map_pow, ZMod.pow_card])
  by_contra hne
  push Not at hne
  have hcmem : c ∈ f.roots := hroot c hcp
  have hsub : insert c (Finset.univ.image ι') ⊆ f.roots.toFinset := by
    intro x hx
    rw [Finset.mem_insert] at hx
    rw [Multiset.mem_toFinset]
    rcases hx with rfl | hx
    · exact hcmem
    · obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 hx
      exact himg k
  have hnotin : c ∉ Finset.univ.image ι' := by
    intro hx
    obtain ⟨k, -, hk⟩ := Finset.mem_image.1 hx
    exact hne k hk
  have hcard1 : (insert c (Finset.univ.image ι')).card = p + 1 := by
    rw [Finset.card_insert_of_notMem hnotin, Finset.card_image_of_injective _ hinj, Finset.card_univ,
      ZMod.card]
  have hcard2 : f.roots.toFinset.card ≤ p := by
    calc f.roots.toFinset.card ≤ Multiset.card f.roots := Multiset.toFinset_card_le _
      _ ≤ f.natDegree := Polynomial.card_roots' f
      _ = p := hdeg
  have := Finset.card_le_card hsub
  omega

end EigenCartierCount
p2m_reactivate "P2MW.S_AddMonoidHom_natCard_le_pow_finrank_of_apply_eq_self_of_map_pow_smul.EigenCartierCount"

open EigenCartierCount in
theorem solution
    {K F M : Type*} [Field K] [Field F] [Algebra K F] [AddCommGroup M] [Module F M]
    [Module K M] [IsScalarTower K F M]
    (p : ℕ) [Fact p.Prime] [CharP K p] [PerfectField K]
    (C : M →+ M) (hsemi : ∀ (f : F) (m : M), C (f ^ p • m) = f • C m)
    (W : Submodule K M) [FiniteDimensional K W]
    {G : Type*} [AddCommGroup G] (φ : G →+ M) (hφ : Function.Injective φ)
    (hfix : ∀ g : G, C (φ g) = φ g) (hW : ∀ g : G, φ g ∈ W) :
    Finite G ∧ Nat.card G ≤ p ^ Module.finrank K W := by
  classical
  set d := Module.finrank K W with hd

  letI instZ : Module (ZMod p) M := Module.compHom M (ZMod.castHom (dvd_refl p) K)
  have hzsmul : ∀ (k : ZMod p) (m : M), (k • m : M) = (ZMod.castHom (dvd_refl p) K k) • m :=
    fun _ _ => rfl

  let U : Submodule (ZMod p) M :=
    { carrier := {m | m ∈ W ∧ C m = m}
      add_mem' := fun {a b} ha hb => ⟨W.add_mem ha.1 hb.1, by rw [map_add, ha.2, hb.2]⟩
      zero_mem' := ⟨W.zero_mem, by rw [map_zero]⟩
      smul_mem' := fun k {m} hm => by
        refine ⟨?_, ?_⟩
        · rw [hzsmul]; exact W.smul_mem _ hm.1
        · rw [hzsmul, semi_K p C hsemi, hm.2, ρ_castHom] }
  have hUmem : ∀ x : U, (x : M) ∈ W ∧ C (x : M) = (x : M) := fun x => x.2

  have key : ∀ (s : Finset U) (t : Finset s) (c : s → K),
      (∀ i, i ∉ t → c i = 0) → (∑ i, c i • ((i : U) : M)) = 0 → (∃ i, c i ≠ 0) →
      ∃ k : s → ZMod p, (∑ i, k i • (i : U)) = 0 ∧ ∃ i, k i ≠ 0 := by
    intro s t
    induction t using Finset.strongInduction with
    | H t ih =>
      intro c hsupp hrel hne
      obtain ⟨i₀, hi₀⟩ := hne
      have hi₀t : i₀ ∈ t := by
        by_contra h
        exact hi₀ (hsupp i₀ h)

      let c' : s → K := fun i => (c i₀)⁻¹ * c i
      have hc'₀ : c' i₀ = 1 := inv_mul_cancel₀ hi₀
      have hc'supp : ∀ i, i ∉ t → c' i = 0 := fun i hi => by
        show (c i₀)⁻¹ * c i = 0
        rw [hsupp i hi, mul_zero]
      have hc'rel : (∑ i, c' i • ((i : U) : M)) = 0 := by
        have : (∑ i, c' i • ((i : U) : M)) = (c i₀)⁻¹ • ∑ i, c i • ((i : U) : M) := by
          rw [Finset.smul_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [smul_smul]
        rw [this, hrel, smul_zero]

      have hCrel : (∑ i, ρ (K := K) p (c' i) • ((i : U) : M)) = 0 := by
        have h := congrArg C hc'rel
        rw [map_zero, map_sum] at h
        rw [← h]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [semi_K p C hsemi, (hUmem (i : U)).2]

      let c'' : s → K := fun i => c' i - ρ (K := K) p (c' i)
      have hc''rel : (∑ i, c'' i • ((i : U) : M)) = 0 := by
        show (∑ i, (c' i - ρ (K := K) p (c' i)) • ((i : U) : M)) = 0
        simp only [sub_smul, Finset.sum_sub_distrib, hc'rel, hCrel, sub_zero]
      have hc''₀ : c'' i₀ = 0 := by
        show c' i₀ - ρ (K := K) p (c' i₀) = 0
        rw [hc'₀, map_one, sub_self]
      have hc''supp : ∀ i, i ∉ t.erase i₀ → c'' i = 0 := by
        intro i hi
        by_cases hii : i = i₀
        · rw [hii]; exact hc''₀
        · have hit : i ∉ t := fun h => hi (Finset.mem_erase.2 ⟨hii, h⟩)
          show c' i - ρ (K := K) p (c' i) = 0
          rw [hc'supp i hit, map_zero, sub_self]
      by_cases hall : ∀ i, c'' i = 0
      ·
        have hfix' : ∀ i, ∃ k : ZMod p, ZMod.castHom (dvd_refl p) K k = c' i := by
          intro i
          apply exists_castHom_eq_of_ρ_eq p
          have h0 : c' i - ρ (K := K) p (c' i) = 0 := hall i
          exact (sub_eq_zero.1 h0).symm
        choose k hk using hfix'
        refine ⟨k, ?_, ⟨i₀, ?_⟩⟩
        · apply Subtype.ext
          rw [Submodule.coe_sum, Submodule.coe_zero]
          have : ∀ i : s, ((k i • (i : U) : U) : M) = c' i • ((i : U) : M) := fun i => by
            rw [Submodule.coe_smul, hzsmul, hk]
          simp only [this]
          exact hc'rel
        · intro h0
          have h1 := hk i₀
          rw [h0, map_zero, hc'₀] at h1
          exact zero_ne_one h1
      · push Not at hall
        exact ih (t.erase i₀) (Finset.erase_ssubset hi₀t) c'' hc''supp hc''rel hall

  have hcardle : ∀ s : Finset U, LinearIndependent (ZMod p) (fun i : s => (i : U)) → s.card ≤ d := by
    intro s hs
    let v : s → W := fun i => ⟨((i : U) : M), (hUmem (i : U)).1⟩
    have hv : LinearIndependent K v := by
      rw [Fintype.linearIndependent_iff]
      intro c hc
      by_contra hne
      push Not at hne
      obtain ⟨i, hi⟩ := hne
      have hrel : (∑ i, c i • ((i : U) : M)) = 0 := by
        have h := congrArg (Submodule.subtype W) hc
        rw [map_sum, map_zero] at h
        simpa [v] using h
      obtain ⟨k, hk, j, hj⟩ := key s Finset.univ c (fun i h => absurd (Finset.mem_univ i) h) hrel ⟨i, hi⟩
      exact hj ((Fintype.linearIndependent_iff.1 hs) k hk j)
    have h := hv.fintype_card_le_finrank
    simpa using h
  have hrank : Module.rank (ZMod p) U ≤ d := rank_le hcardle
  haveI : Module.Finite (ZMod p) U :=
    (Module.rank_lt_aleph0_iff).1 (lt_of_le_of_lt hrank (Cardinal.natCast_lt_aleph0 (n := d)))
  have hfinrank : Module.finrank (ZMod p) U ≤ d := Module.finrank_le_of_rank_le hrank
  have hcardU : Nat.card U ≤ p ^ d := by
    rw [Module.natCard_eq_pow_finrank (K := ZMod p), Nat.card_eq_fintype_card, ZMod.card]
    exact Nat.pow_le_pow_right (Fact.out : p.Prime).pos hfinrank
  haveI : Finite U := Module.finite_of_finite (ZMod p)

  let ψ : G → U := fun g => ⟨φ g, hW g, hfix g⟩
  have hψ : Function.Injective ψ := fun a b h => hφ (congrArg (fun x : U => (x : M)) h)
  exact ⟨Finite.of_injective ψ hψ, (Nat.card_le_card_of_injective ψ hψ).trans hcardU⟩

end S_AddMonoidHom_natCard_le_pow_finrank_of_apply_eq_self_of_map_pow_smul
end P2MW

-- merged from Theorems/Thm_AddMonoidHom_natCard_le_pow_finrank_of_apply_eq_self_of_map_pow_smul.lean
section
set_option autoImplicit false

theorem AddMonoidHom.natCard_le_pow_finrank_of_apply_eq_self_of_map_pow_smul
    {K F M : Type*} [Field K] [Field F] [Algebra K F] [AddCommGroup M] [Module F M]
    [Module K M] [IsScalarTower K F M]
    (p : ℕ) [Fact p.Prime] [CharP K p] [PerfectField K]
    (C : M →+ M) (hsemi : ∀ (f : F) (m : M), C (f ^ p • m) = f • C m)
    (W : Submodule K M) [FiniteDimensional K W]
    {G : Type*} [AddCommGroup G] (φ : G →+ M) (hφ : Function.Injective φ)
    (hfix : ∀ g : G, C (φ g) = φ g) (hW : ∀ g : G, φ g ∈ W) :
    Finite G ∧ Nat.card G ≤ p ^ Module.finrank K W := by p2m_exact_reverting @_root_.P2MW.S_AddMonoidHom_natCard_le_pow_finrank_of_apply_eq_self_of_map_pow_smul.solution

end
