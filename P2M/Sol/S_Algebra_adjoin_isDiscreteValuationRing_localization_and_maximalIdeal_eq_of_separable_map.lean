import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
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
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_adjoin_isDiscreteValuationRing_localization_and_maximalIdeal_eq_of_separable_map

set_option autoImplicit false
set_option maxHeartbeats 800000

namespace ConstExtCore

open Polynomial IsLocalRing

theorem isDiscreteValuationRing_localization_of_surjective_aeval
    {O : Type*} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    {D : Type*} [CommRing D] [IsDomain D] [Algebra O D]
    (hinjD : Function.Injective (algebraMap O D))
    (e : D) (hgen : Function.Surjective (Polynomial.aeval (R := O) e))
    (f : O[X]) (hf : f.Monic) (hfe : aeval e f = 0) (hsep : (f.map (residue O)).Separable)
    (P : Ideal D) [P.IsPrime] (hP : (maximalIdeal O).map (algebraMap O D) ≤ P) :
    IsDiscreteValuationRing (Localization.AtPrime P) ∧
      maximalIdeal (Localization.AtPrime P) =
        ((maximalIdeal O).map (algebraMap O D)).map (algebraMap D (Localization.AtPrime P)) := by
  classical
  obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible O
  have h𝔪 : maximalIdeal O = Ideal.span {π} := (IsDiscreteValuationRing.irreducible_iff_uniformizer π).mp hπ
  set 𝔪D : Ideal D := (maximalIdeal O).map (algebraMap O D) with h𝔪D
  have h𝔪D_span : 𝔪D = Ideal.span {algebraMap O D π} := by
    rw [h𝔪D, h𝔪, Ideal.map_span, Set.image_singleton]

  haveI : IsNoetherianRing D := isNoetherianRing_of_surjective O[X] D (Polynomial.aeval e).toRingHom hgen

  set red : O[X] →+* (ResidueField O)[X] := Polynomial.mapRingHom (residue O) with hred
  have hred_surj : Function.Surjective red := Polynomial.map_surjective _ residue_surjective
  have hker𝔪 : ∀ p ∈ RingHom.ker red, aeval e p ∈ 𝔪D := by
    intro p hp
    rw [RingHom.mem_ker] at hp
    rw [Polynomial.aeval_eq_sum_range]
    refine Ideal.sum_mem _ fun i _ => ?_
    have hc : p.coeff i ∈ maximalIdeal O := by
      rw [← residue_eq_zero_iff]
      have := congrArg (fun r : (ResidueField O)[X] => r.coeff i) hp
      simpa only [hred, Polynomial.coe_mapRingHom, Polynomial.coeff_map, Polynomial.coeff_zero] using this
    rw [Algebra.smul_def]
    exact Ideal.mul_mem_right _ _ (Ideal.mem_map_of_mem _ hc)

  set Q : Ideal O[X] := P.comap (Polynomial.aeval e).toRingHom with hQ
  haveI hQp : Q.IsPrime := Ideal.comap_isPrime _ _
  have hmemQ : ∀ p : O[X], p ∈ Q ↔ aeval e p ∈ P := fun p => Iff.rfl
  have hker : RingHom.ker red ≤ Q := fun p hp => (hmemQ p).mpr (hP (hker𝔪 p hp))

  set Qb : Ideal (ResidueField O)[X] := Q.map red with hQb
  haveI hQbp : Qb.IsPrime := Ideal.map_isPrime_of_surjective hred_surj hker
  have hfQ : f ∈ Q := by rw [hmemQ, hfe]; exact P.zero_mem
  have hfb0 : red f ≠ 0 := (hf.map (residue O)).ne_zero
  have hfbQ : red f ∈ Qb := Ideal.mem_map_of_mem red hfQ
  have hQb0 : Qb ≠ ⊥ := by
    intro h
    rw [h, Ideal.mem_bot] at hfbQ
    exact hfb0 hfbQ
  obtain ⟨g, hg⟩ := (IsPrincipalIdealRing.principal Qb).principal
  have hg' : Qb = Ideal.span {g} := hg
  have hg0 : g ≠ 0 := by
    intro h
    apply hQb0
    rw [hg', h, Ideal.span_singleton_eq_bot]
  have hgprime : Prime g := (Ideal.span_singleton_prime hg0).mp (hg' ▸ hQbp)

  have hgf : g ∣ red f := by rw [← Ideal.mem_span_singleton, ← hg']; exact hfbQ
  obtain ⟨h, hfgh⟩ := hgf
  have hgh : ¬ g ∣ h := by
    intro hdvd
    have hsq : Squarefree (red f) := hsep.squarefree
    have hgg : g * g ∣ red f := by rw [hfgh]; exact mul_dvd_mul_left g hdvd
    exact hgprime.not_unit (hsq g hgg)
  have hhQ : h ∉ Qb := by
    intro hh
    rw [hg', Ideal.mem_span_singleton] at hh
    exact hgh hh
  obtain ⟨H, hH⟩ := hred_surj h
  have hHQ : H ∉ Q := by
    intro hHQ'
    exact hhQ (hH ▸ Ideal.mem_map_of_mem red hHQ')
  have hHP : aeval e H ∉ P := fun h' => hHQ ((hmemQ H).mpr h')

  have hclaim : ∀ x ∈ P, aeval e H * x ∈ 𝔪D := by
    intro x hx
    obtain ⟨p, rfl⟩ := hgen x
    have hpQ : p ∈ Q := (hmemQ p).mpr hx
    have hpb : red p ∈ Qb := Ideal.mem_map_of_mem red hpQ
    rw [hg', Ideal.mem_span_singleton] at hpb
    obtain ⟨c, hc⟩ := hpb
    obtain ⟨C, rfl⟩ := hred_surj c
    have hk : H * p - f * C ∈ RingHom.ker red := by
      rw [RingHom.mem_ker, map_sub, map_mul, map_mul, hH, hc, hfgh]
      ring
    have hm := hker𝔪 _ hk
    rwa [map_sub, map_mul, map_mul, hfe, zero_mul, sub_zero] at hm

  have hmaxP : maximalIdeal (Localization.AtPrime P) = P.map (algebraMap D (Localization.AtPrime P)) :=
    (Localization.AtPrime.map_eq_maximalIdeal).symm
  have hB : maximalIdeal (Localization.AtPrime P) = 𝔪D.map (algebraMap D (Localization.AtPrime P)) := by
    apply le_antisymm
    · rw [hmaxP, Ideal.map_le_iff_le_comap]
      intro x hx
      rw [Ideal.mem_comap]
      have hu : IsUnit (algebraMap D (Localization.AtPrime P) (aeval e H)) :=
        IsLocalization.map_units (Localization.AtPrime P) (⟨aeval e H, hHP⟩ : P.primeCompl)
      have hm : algebraMap D (Localization.AtPrime P) (aeval e H * x) ∈
          𝔪D.map (algebraMap D (Localization.AtPrime P)) := Ideal.mem_map_of_mem _ (hclaim x hx)
      rw [map_mul] at hm
      exact (Ideal.unit_mul_mem_iff_mem _ hu).mp hm
    · rw [hmaxP]
      exact Ideal.map_mono hP

  haveI : IsNoetherianRing (Localization.AtPrime P) :=
    IsLocalization.isNoetherianRing P.primeCompl (Localization.AtPrime P) inferInstance
  have hπD0 : algebraMap O D π ≠ 0 := fun h0 => hπ.ne_zero (hinjD (by rw [h0, map_zero]))
  have hinjDL : Function.Injective (algebraMap D (Localization.AtPrime P)) :=
    IsLocalization.injective (Localization.AtPrime P) P.primeCompl_le_nonZeroDivisors
  have hπL0 : algebraMap D (Localization.AtPrime P) (algebraMap O D π) ≠ 0 :=
    fun h0 => hπD0 (hinjDL (by rw [h0, map_zero]))
  have hmaxL : maximalIdeal (Localization.AtPrime P) =
      Ideal.span {algebraMap D (Localization.AtPrime P) (algebraMap O D π)} := by
    rw [hB, h𝔪D_span, Ideal.map_span, Set.image_singleton]
  have hnf : ¬ IsField (Localization.AtPrime P) := by
    intro hF
    rw [IsLocalRing.isField_iff_maximalIdeal_eq, hmaxL, Ideal.span_singleton_eq_bot] at hF
    exact hπL0 hF
  have hprinc : (maximalIdeal (Localization.AtPrime P)).IsPrincipal := by
    rw [hmaxL]
    exact ⟨⟨_, rfl⟩⟩
  exact ⟨((IsDiscreteValuationRing.TFAE (Localization.AtPrime P) hnf).out 0 4).mpr hprinc, hB⟩

end ConstExtCore

theorem solution
    {O M : Type*} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O] [CommRing M] [IsDomain M] [Algebra O M]
    (hinj : Function.Injective (algebraMap O M))
    (e : M) (f : Polynomial O) (hf : f.Monic) (hfe : Polynomial.aeval e f = 0)
    (hsep : (f.map (IsLocalRing.residue O)).Separable)
    (P : Ideal ↥(Algebra.adjoin O ({e} : Set M))) [P.IsPrime]
    (hP : (IsLocalRing.maximalIdeal O).map (algebraMap O ↥(Algebra.adjoin O ({e} : Set M))) ≤ P) :
    IsDiscreteValuationRing (Localization.AtPrime P) ∧
      IsLocalRing.maximalIdeal (Localization.AtPrime P) =
        ((IsLocalRing.maximalIdeal O).map (algebraMap O ↥(Algebra.adjoin O ({e} : Set M)))).map
          (algebraMap ↥(Algebra.adjoin O ({e} : Set M)) (Localization.AtPrime P)) := by
  have hinjD : Function.Injective (algebraMap O ↥(Algebra.adjoin O ({e} : Set M))) := by
    intro a b h
    apply hinj
    have := congrArg (Subtype.val : ↥(Algebra.adjoin O ({e} : Set M)) → M) h
    simpa only [Subalgebra.coe_algebraMap] using this
  let e' : ↥(Algebra.adjoin O ({e} : Set M)) := ⟨e, Algebra.subset_adjoin (Set.mem_singleton e)⟩
  have hval : ∀ p : Polynomial O,
      ((Polynomial.aeval e' p : ↥(Algebra.adjoin O ({e} : Set M))) : M) = Polynomial.aeval e p := by
    intro p
    exact (Polynomial.aeval_algHom_apply (Algebra.adjoin O ({e} : Set M)).val e' p).symm
  have hgen : Function.Surjective (Polynomial.aeval (R := O) e') := by
    intro x
    have hx : (x : M) ∈ (Polynomial.aeval (R := O) e).range := by
      rw [← Algebra.adjoin_singleton_eq_range_aeval]; exact x.2
    obtain ⟨p, hp⟩ := hx
    exact ⟨p, Subtype.ext (by rw [hval]; exact hp)⟩
  have hfe' : Polynomial.aeval e' f = 0 := Subtype.ext (by rw [hval, hfe]; rfl)
  exact ConstExtCore.isDiscreteValuationRing_localization_of_surjective_aeval hinjD e' hgen f hf hfe' hsep P hP

end S_Algebra_adjoin_isDiscreteValuationRing_localization_and_maximalIdeal_eq_of_separable_map
end P2MW

-- merged from Theorems/Thm_Algebra_adjoin_isDiscreteValuationRing_localization_and_maximalIdeal_eq_of_separable_map.lean
section
set_option autoImplicit false

theorem Algebra.adjoin.isDiscreteValuationRing_localization_and_maximalIdeal_eq_of_separable_map
    {O M : Type*} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O] [CommRing M] [IsDomain M] [Algebra O M]
    (hinj : Function.Injective (algebraMap O M))
    (e : M) (f : Polynomial O) (hf : f.Monic) (hfe : Polynomial.aeval e f = 0)
    (hsep : (f.map (IsLocalRing.residue O)).Separable)
    (P : Ideal ↥(Algebra.adjoin O ({e} : Set M))) [P.IsPrime]
    (hP : (IsLocalRing.maximalIdeal O).map (algebraMap O ↥(Algebra.adjoin O ({e} : Set M))) ≤ P) :
    IsDiscreteValuationRing (Localization.AtPrime P) ∧
      IsLocalRing.maximalIdeal (Localization.AtPrime P) =
        ((IsLocalRing.maximalIdeal O).map (algebraMap O ↥(Algebra.adjoin O ({e} : Set M)))).map
          (algebraMap ↥(Algebra.adjoin O ({e} : Set M)) (Localization.AtPrime P)) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_adjoin_isDiscreteValuationRing_localization_and_maximalIdeal_eq_of_separable_map.solution

end
