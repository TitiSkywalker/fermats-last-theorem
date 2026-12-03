import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_exists_ringEquiv_adicCompletion_quotient_of_mem_minimalPrimes_of_isDomain_adicCompletion

set_option autoImplicit false
set_option maxHeartbeats 3200000

theorem evalA_factorPow {R : Type*} [CommRing R] (I : Ideal R) {m n : ℕ} (hle : m ≤ n) (z : AdicCompletion I R) :
    Ideal.Quotient.factorPow I hle (AdicCompletion.evalₐ I n z) = AdicCompletion.evalₐ I m z := by
  have hn : (I ^ n • ⊤ : Ideal R) ≤ I ^ n := le_of_eq (Ideal.mul_top _)
  have hm : (I ^ m • ⊤ : Ideal R) ≤ I ^ m := le_of_eq (Ideal.mul_top _)
  rw [← AdicCompletion.factor_eval_eq_evalₐ I z hn, ← AdicCompletion.factor_eval_eq_evalₐ I z hm]
  obtain ⟨s, hs⟩ := Ideal.Quotient.mk_surjective (AdicCompletion.eval I R n z)
  have hsm : AdicCompletion.eval I R m z = Ideal.Quotient.mk _ s := by
    have h := AdicCompletion.transitionMap_comp_eval_apply I R hle z
    change AdicCompletion.transitionMap I R hle (AdicCompletion.eval I R n z) = AdicCompletion.eval I R m z at h
    rw [← h, ← hs, AdicCompletion.transitionMap_ideal_mk]
  rw [← hs, hsm]
  change Ideal.Quotient.factorPow I hle (Ideal.Quotient.factor hn (Ideal.Quotient.mk (I ^ n • ⊤) s)) =
    Ideal.Quotient.factor hm (Ideal.Quotient.mk (I ^ m • ⊤) s)
  rw [Ideal.Quotient.factor_mk, Ideal.Quotient.factor_mk]
  simp [Ideal.Quotient.factorPow, Ideal.Quotient.factor_mk]

theorem solution
    (S : Type) [CommRing S] [IsNoetherianRing S]
    (𝔮 : Ideal S) (h𝔮 : 𝔮 ∈ minimalPrimes S)
    (x : Ideal S) [x.IsMaximal] (hle : 𝔮 ≤ x)
    (hdom : IsDomain (AdicCompletion x S)) :
    ∃ e : AdicCompletion (x.map (Ideal.Quotient.mk 𝔮)) (S ⧸ 𝔮) ≃+* AdicCompletion x S,
      ∀ s : S, e (algebraMap (S ⧸ 𝔮) (AdicCompletion (x.map (Ideal.Quotient.mk 𝔮)) (S ⧸ 𝔮)) (Ideal.Quotient.mk 𝔮 s)) =
        algebraMap S (AdicCompletion x S) s := by
  classical

  haveI := hdom
  have hkerP : ∀ a : S, algebraMap S (AdicCompletion x S) a = 0 ↔ ∀ n : ℕ, a ∈ x ^ n := by
    intro a
    rw [AdicCompletion.ext_iff]
    refine forall_congr' (fun n => ?_)
    rw [show algebraMap S (AdicCompletion x S) a = AdicCompletion.of x S a from rfl, AdicCompletion.of_apply,
      AdicCompletion.val_zero, Pi.zero_apply, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero, Ideal.smul_eq_mul,
      Ideal.mul_top]

  have hPle : ∀ a : S, (∀ n : ℕ, a ∈ x ^ n) → a ∈ 𝔮 := by
    intro a ha
    haveI : IsNoetherianRing (Localization.AtPrime x) := IsLocalization.isNoetherianRing x.primeCompl _ inferInstance
    have hloc : algebraMap S (Localization.AtPrime x) a = 0 := by
      have hmem : algebraMap S (Localization.AtPrime x) a ∈ ⨅ n : ℕ, (IsLocalRing.maximalIdeal (Localization.AtPrime x)) ^ n • (⊤ : Submodule (Localization.AtPrime x) (Localization.AtPrime x)) := by
        rw [Submodule.mem_iInf]; intro n
        rw [Ideal.smul_eq_mul, Ideal.mul_top]
        have : Ideal.map (algebraMap S (Localization.AtPrime x)) (x ^ n) ≤ (IsLocalRing.maximalIdeal (Localization.AtPrime x)) ^ n := by
          rw [Ideal.map_pow, Localization.AtPrime.map_eq_maximalIdeal]
        exact this (Ideal.mem_map_of_mem _ (ha n))
      have hK := Ideal.iInf_pow_smul_eq_bot_of_le_jacobson (M := Localization.AtPrime x) (IsLocalRing.maximalIdeal (Localization.AtPrime x))
        (by rw [IsLocalRing.jacobson_eq_maximalIdeal ⊥ bot_ne_top])
      rw [hK] at hmem
      exact hmem
    obtain ⟨⟨s, hs⟩, hsa⟩ := (IsLocalization.map_eq_zero_iff x.primeCompl (Localization.AtPrime x) a).mp hloc
    have : s * a ∈ 𝔮 := by rw [hsa]; exact zero_mem _
    exact ((h𝔮.1.1).mem_or_mem this).resolve_left (fun h => hs (hle h))

  have hqx : ∀ n : ℕ, 𝔮 ≤ x ^ n := by
    have hPprime : (RingHom.ker (algebraMap S (AdicCompletion x S))).IsPrime := RingHom.ker_isPrime _
    have hPle' : RingHom.ker (algebraMap S (AdicCompletion x S)) ≤ 𝔮 := fun a ha => hPle a ((hkerP a).mp ha)
    have heq : RingHom.ker (algebraMap S (AdicCompletion x S)) = 𝔮 :=
      le_antisymm hPle' (h𝔮.2 ⟨hPprime, bot_le⟩ hPle')
    intro n a ha
    exact (hkerP a).mp (by rw [← RingHom.mem_ker, heq]; exact ha) n

  set mq : S →+* S ⧸ 𝔮 := Ideal.Quotient.mk 𝔮 with hmq
  set xq : Ideal (S ⧸ 𝔮) := x.map (Ideal.Quotient.mk 𝔮) with hxq
  have hpow : ∀ n : ℕ, xq ^ n = (x ^ n).map mq := fun n => by rw [hxq, hmq, Ideal.map_pow]

  have hsup : ∀ n : ℕ, 𝔮 ⊔ x ^ n = x ^ n := fun n => sup_eq_right.mpr (hqx n)
  let τ : ∀ n : ℕ, ((S ⧸ 𝔮) ⧸ xq ^ n) ≃+* (S ⧸ x ^ n) := fun n =>
    (Ideal.quotEquivOfEq (hpow n)).trans ((DoubleQuot.quotQuotEquivQuotSup 𝔮 (x ^ n)).trans (Ideal.quotEquivOfEq (hsup n)))
  have hτ : ∀ (n : ℕ) (s : S), τ n (Ideal.Quotient.mk (xq ^ n) (mq s)) = Ideal.Quotient.mk (x ^ n) s := by
    intro n s
    show Ideal.quotEquivOfEq (hsup n) (DoubleQuot.quotQuotEquivQuotSup 𝔮 (x ^ n) (Ideal.quotEquivOfEq (hpow n) (Ideal.Quotient.mk (xq ^ n) (mq s)))) = _
    rw [Ideal.quotEquivOfEq_mk]
    have : (Ideal.Quotient.mk (Ideal.map mq (x ^ n))) (mq s) = DoubleQuot.quotQuotMk 𝔮 (x ^ n) s := rfl
    rw [this, DoubleQuot.quotQuotEquivQuotSup_quotQuotMk, Ideal.quotEquivOfEq_mk]
  have hτsymm : ∀ (n : ℕ) (s : S), (τ n).symm (Ideal.Quotient.mk (x ^ n) s) = Ideal.Quotient.mk (xq ^ n) (mq s) := by
    intro n s; rw [← hτ n s, RingEquiv.symm_apply_apply]

  have hsurjS : ∀ (n : ℕ) (t : S ⧸ x ^ n), ∃ s : S, Ideal.Quotient.mk (x ^ n) s = t := fun n t => Ideal.Quotient.mk_surjective t
  have hsurjQ : ∀ (n : ℕ) (t : (S ⧸ 𝔮) ⧸ xq ^ n), ∃ s : S, Ideal.Quotient.mk (xq ^ n) (mq s) = t := by
    intro n t
    obtain ⟨t', rfl⟩ := Ideal.Quotient.mk_surjective t
    obtain ⟨s, rfl⟩ := Ideal.Quotient.mk_surjective t'
    exact ⟨s, rfl⟩

  let f : ∀ n : ℕ, AdicCompletion x S →+* (S ⧸ 𝔮) ⧸ xq ^ n := fun n => (τ n).symm.toRingHom.comp (AdicCompletion.evalₐ x n).toRingHom
  have hf : ∀ {m n : ℕ} (hle : m ≤ n), (Ideal.Quotient.factorPow xq hle).comp (f n) = f m := by
    intro m n hle
    ext z
    obtain ⟨s, hs⟩ := hsurjS n (AdicCompletion.evalₐ x n z)
    have hm : AdicCompletion.evalₐ x m z = Ideal.Quotient.mk (x ^ m) s := by
      rw [← evalA_factorPow x hle z, ← hs]; simp [Ideal.Quotient.factorPow, Ideal.Quotient.factor_mk]
    show Ideal.Quotient.factorPow xq hle ((τ n).symm (AdicCompletion.evalₐ x n z)) = (τ m).symm (AdicCompletion.evalₐ x m z)
    rw [← hs, hm, hτsymm, hτsymm]
    simp [Ideal.Quotient.factorPow, Ideal.Quotient.factor_mk]
  let F : AdicCompletion x S →+* AdicCompletion xq (S ⧸ 𝔮) := AdicCompletion.liftRingHom xq f hf
  let g : ∀ n : ℕ, AdicCompletion xq (S ⧸ 𝔮) →+* S ⧸ x ^ n := fun n => (τ n).toRingHom.comp (AdicCompletion.evalₐ xq n).toRingHom
  have hg : ∀ {m n : ℕ} (hle : m ≤ n), (Ideal.Quotient.factorPow x hle).comp (g n) = g m := by
    intro m n hle
    ext z
    obtain ⟨s, hs⟩ := hsurjQ n (AdicCompletion.evalₐ xq n z)
    have hm : AdicCompletion.evalₐ xq m z = Ideal.Quotient.mk (xq ^ m) (mq s) := by
      rw [← evalA_factorPow xq hle z, ← hs]; simp [Ideal.Quotient.factorPow, Ideal.Quotient.factor_mk]
    show Ideal.Quotient.factorPow x hle ((τ n) (AdicCompletion.evalₐ xq n z)) = (τ m) (AdicCompletion.evalₐ xq m z)
    rw [← hs, hm, hτ, hτ]
    simp [Ideal.Quotient.factorPow, Ideal.Quotient.factor_mk]
  let G : AdicCompletion xq (S ⧸ 𝔮) →+* AdicCompletion x S := AdicCompletion.liftRingHom x g hg
  have hFG : ∀ z, F (G z) = z := by
    intro z
    apply AdicCompletion.ext_evalₐ
    intro n
    rw [show F (G z) = AdicCompletion.liftRingHom xq f hf (G z) from rfl, AdicCompletion.evalₐ_liftRingHom]
    show (τ n).symm (AdicCompletion.evalₐ x n (AdicCompletion.liftRingHom x g hg z)) = _
    rw [AdicCompletion.evalₐ_liftRingHom]
    show (τ n).symm ((τ n) (AdicCompletion.evalₐ xq n z)) = _
    rw [RingEquiv.symm_apply_apply]
  have hGF : ∀ z, G (F z) = z := by
    intro z
    apply AdicCompletion.ext_evalₐ
    intro n
    rw [show G (F z) = AdicCompletion.liftRingHom x g hg (F z) from rfl, AdicCompletion.evalₐ_liftRingHom]
    show (τ n) (AdicCompletion.evalₐ xq n (AdicCompletion.liftRingHom xq f hf z)) = _
    rw [AdicCompletion.evalₐ_liftRingHom]
    show (τ n) ((τ n).symm (AdicCompletion.evalₐ x n z)) = _
    rw [RingEquiv.apply_symm_apply]
  let e : AdicCompletion xq (S ⧸ 𝔮) ≃+* AdicCompletion x S := RingEquiv.ofRingHom G F (RingHom.ext hGF) (RingHom.ext hFG)
  refine ⟨e, fun s => ?_⟩

  apply AdicCompletion.ext_evalₐ
  intro n
  show AdicCompletion.evalₐ x n (AdicCompletion.liftRingHom x g hg (algebraMap (S ⧸ 𝔮) _ (mq s))) = _
  rw [AdicCompletion.evalₐ_liftRingHom]
  show (τ n) (AdicCompletion.evalₐ xq n (algebraMap (S ⧸ 𝔮) (AdicCompletion xq (S ⧸ 𝔮)) (mq s))) = AdicCompletion.evalₐ x n (algebraMap S (AdicCompletion x S) s)
  rw [show algebraMap (S ⧸ 𝔮) (AdicCompletion xq (S ⧸ 𝔮)) (mq s) = AdicCompletion.of xq (S ⧸ 𝔮) (mq s) from rfl,
    show algebraMap S (AdicCompletion x S) s = AdicCompletion.of x S s from rfl,
    AdicCompletion.evalₐ_of, AdicCompletion.evalₐ_of, hτ]

end S_Ideal_exists_ringEquiv_adicCompletion_quotient_of_mem_minimalPrimes_of_isDomain_adicCompletion
end P2MW

-- merged from Theorems/Thm_Ideal_exists_ringEquiv_adicCompletion_quotient_of_mem_minimalPrimes_of_isDomain_adicCompletion.lean
section
set_option autoImplicit false

theorem Ideal.exists_ringEquiv_adicCompletion_quotient_of_mem_minimalPrimes_of_isDomain_adicCompletion
    (S : Type) [CommRing S] [IsNoetherianRing S]
    (𝔮 : Ideal S) (h𝔮 : 𝔮 ∈ minimalPrimes S)
    (x : Ideal S) [x.IsMaximal] (hle : 𝔮 ≤ x)
    (hdom : IsDomain (AdicCompletion x S)) :
    ∃ e : AdicCompletion (x.map (Ideal.Quotient.mk 𝔮)) (S ⧸ 𝔮) ≃+* AdicCompletion x S,
      ∀ s : S, e (algebraMap (S ⧸ 𝔮) (AdicCompletion (x.map (Ideal.Quotient.mk 𝔮)) (S ⧸ 𝔮)) (Ideal.Quotient.mk 𝔮 s)) =
        algebraMap S (AdicCompletion x S) s := by p2m_exact_reverting @_root_.P2MW.S_Ideal_exists_ringEquiv_adicCompletion_quotient_of_mem_minimalPrimes_of_isDomain_adicCompletion.solution

end
