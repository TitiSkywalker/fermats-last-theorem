import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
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
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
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
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_card_algHom_le_finsum_finrank_quotient

set_option maxHeartbeats 800000
set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u v

open IsLocalRing

namespace DepthFreeEmbCount

variable {Ô : Type u} [CommRing Ô] [IsDomain Ô] [IsDiscreteValuationRing Ô]
variable {C : Type*} [Field C] [Algebra Ô C]

theorem card_algHom_le_finrank (T : Type*) [CommRing T] [Algebra Ô T] [Module.Free Ô T] [Module.Finite Ô T]
    (Φ : Finset (T →ₐ[Ô] C)) : Φ.card ≤ Module.finrank Ô T := by
  classical
  letI := Module.Free.ChooseBasisIndex.fintype Ô T
  let b := Module.Free.chooseBasis Ô T

  have hli : LinearIndependent C (fun φ : Φ => fun i => (φ : T →ₐ[Ô] C) (b i)) := by
    have h0 : LinearIndependent C (fun φ : Φ => ((φ : T →ₐ[Ô] C) : T → C)) := by
      have h := (linearIndependent_monoidHom T C).comp (fun φ : Φ => (φ : T →ₐ[Ô] C).toMonoidHom) (by
        intro φ ψ h
        apply Subtype.ext
        apply AlgHom.ext
        intro t
        exact DFunLike.congr_fun h t)
      exact h
    rw [linearIndependent_iff'] at h0 ⊢
    intro s g hg φ hφ
    apply h0 s g _ φ hφ
    ext t
    have hgi : ∀ i, ∑ ψ ∈ s, g ψ * (ψ : T →ₐ[Ô] C) (b i) = 0 := fun i => by
      have := congr_fun hg i
      simpa only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] using this
    have ht : ∀ ψ : T →ₐ[Ô] C, ψ t = ∑ i, algebraMap Ô C (b.repr t i) * ψ (b i) := by
      intro ψ
      conv_lhs => rw [← b.sum_repr t]
      rw [map_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [map_smul, Algebra.smul_def]
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
    simp_rw [ht, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun i _ => ?_
    have : ∑ ψ ∈ s, g ψ * (algebraMap Ô C (b.repr t i) * (ψ : T →ₐ[Ô] C) (b i))
        = algebraMap Ô C (b.repr t i) * ∑ ψ ∈ s, g ψ * (ψ : T →ₐ[Ô] C) (b i) := by
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun ψ _ => ?_; ring
    rw [this, hgi i, mul_zero]
  have hcard := hli.fintype_card_le_finrank
  rw [Fintype.card_coe, Module.finrank_fintype_fun_eq_card] at hcard
  rw [Module.finrank_eq_card_chooseBasisIndex]
  exact hcard

section Kernel

variable {S : Type u} [CommRing S] [Algebra Ô S]

theorem comap_ker_eq_bot (hinj : Function.Injective (algebraMap Ô C)) (φ : S →ₐ[Ô] C) :
    (RingHom.ker φ.toRingHom).comap (algebraMap Ô S) = ⊥ := by
  rw [eq_bot_iff]
  intro a ha
  rw [Ideal.mem_comap, RingHom.mem_ker, AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom, AlgHom.commutes] at ha
  rw [Ideal.mem_bot]
  exact hinj (ha.trans (map_zero _).symm)

theorem algebraMap_quotient_ker_injective (hinj : Function.Injective (algebraMap Ô C))
    (φ : S →ₐ[Ô] C) : Function.Injective (algebraMap Ô (S ⧸ RingHom.ker φ.toRingHom)) := by
  rw [injective_iff_map_eq_zero]
  intro a ha
  rw [IsScalarTower.algebraMap_apply Ô S (S ⧸ RingHom.ker φ.toRingHom), Ideal.Quotient.algebraMap_eq,
    Ideal.Quotient.eq_zero_iff_mem] at ha
  have : a ∈ (RingHom.ker φ.toRingHom).comap (algebraMap Ô S) := ha
  rwa [comap_ker_eq_bot hinj φ, Ideal.mem_bot] at this

theorem ker_mem_minimalPrimes [Module.Finite Ô S] (hinj : Function.Injective (algebraMap Ô C))
    (φ : S →ₐ[Ô] C) : RingHom.ker φ.toRingHom ∈ minimalPrimes S := by
  set P := RingHom.ker φ.toRingHom with hP
  haveI hPp : P.IsPrime := RingHom.ker_isPrime _
  refine ⟨⟨hPp, bot_le⟩, ?_⟩
  rintro q ⟨hq, -⟩ hqP
  haveI := hq
  have hPq : (P.map (Ideal.Quotient.mk q)).IsPrime :=
    Ideal.map_isPrime_of_surjective Ideal.Quotient.mk_surjective (by rwa [Ideal.mk_ker])
  have hcomap : (P.map (Ideal.Quotient.mk q)).comap (algebraMap Ô (S ⧸ q)) = ⊥ := by
    rw [IsScalarTower.algebraMap_eq Ô S (S ⧸ q), Ideal.Quotient.algebraMap_eq, ← Ideal.comap_comap,
      Ideal.comap_map_of_surjective _ Ideal.Quotient.mk_surjective, ← RingHom.ker_eq_comap_bot, Ideal.mk_ker,
      sup_eq_left.mpr hqP]
    exact comap_ker_eq_bot hinj φ
  have h0 : P.map (Ideal.Quotient.mk q) = ⊥ := Ideal.eq_bot_of_comap_eq_bot hcomap
  intro s hs
  have : Ideal.Quotient.mk q s ∈ P.map (Ideal.Quotient.mk q) := Ideal.mem_map_of_mem _ hs
  rw [h0, Ideal.mem_bot, Ideal.Quotient.eq_zero_iff_mem] at this
  exact this

end Kernel

section Count

theorem card_filter_ker_eq_le {S : Type u} [CommRing S] [Algebra Ô S] [Module.Finite Ô S]
    (Φ : Finset (S →ₐ[Ô] C)) (𝔓 : Ideal S) [𝔓.IsPrime] (hinj : Function.Injective (algebraMap Ô (S ⧸ 𝔓))) :
    (Φ.filter (fun φ => RingHom.ker φ.toRingHom = 𝔓)).card ≤ Module.finrank Ô (S ⧸ 𝔓) := by
  classical
  haveI : Module.IsTorsionFree Ô (S ⧸ 𝔓) := (Module.isTorsionFree_iff_algebraMap_injective).mpr hinj
  haveI : Module.Free Ô (S ⧸ 𝔓) := Module.free_of_finite_type_torsion_free'

  set F := Φ.filter (fun φ => RingHom.ker φ.toRingHom = 𝔓) with hF
  have hlift : ∀ φ ∈ F, ∀ a ∈ 𝔓, (φ : S →ₐ[Ô] C) a = 0 := by
    intro φ hφ a ha
    rw [hF, Finset.mem_filter] at hφ
    rw [← hφ.2] at ha
    exact ha
  let L : F → ((S ⧸ 𝔓) →ₐ[Ô] C) := fun φ => Ideal.Quotient.liftₐ 𝔓 (φ : S →ₐ[Ô] C) (hlift φ φ.2)
  have hL : Function.Injective L := by
    intro φ ψ h
    apply Subtype.ext
    apply AlgHom.ext
    intro s
    have := DFunLike.congr_fun h (Ideal.Quotient.mk 𝔓 s)
    simpa [L, Ideal.Quotient.liftₐ_apply, Ideal.Quotient.lift_mk] using this
  have h1 := card_algHom_le_finrank (Ô := Ô) (C := C) (S ⧸ 𝔓) (Finset.univ.image L)
  rw [Finset.card_image_of_injective _ hL, Finset.card_univ, Fintype.card_coe] at h1
  exact h1

end Count

end DepthFreeEmbCount

theorem solution
    {Ô : Type u} [CommRing Ô] [IsDomain Ô] [IsDiscreteValuationRing Ô]
    (ϖ : Ô) (hϖ0 : ϖ ≠ 0)
    (S : Type u) [CommRing S] [Algebra Ô S] [Module.Finite Ô S]
    (C : Type v) [Field C] [Algebra Ô C] (hinj : Function.Injective (algebraMap Ô C))
    (Φ : Finset (S →ₐ[Ô] C)) :
    (Φ.card : ℕ∞) ≤
      ∑ᶠ (𝔓 : PrimeSpectrum S) (_ : 𝔓.asIdeal ∈ minimalPrimes S ∧ algebraMap Ô S ϖ ∉ 𝔓.asIdeal),
        (Module.finrank Ô (S ⧸ 𝔓.asIdeal) : ℕ∞) := by
  classical
  have hCϖ : algebraMap Ô C ϖ ≠ 0 := fun h => hϖ0 (hinj (h.trans (map_zero _).symm))
  haveI : IsNoetherianRing S := isNoetherian_of_tower Ô (inferInstance : IsNoetherian Ô S)
  set cond : PrimeSpectrum S → Prop := fun 𝔓 => 𝔓.asIdeal ∈ minimalPrimes S ∧ algebraMap Ô S ϖ ∉ 𝔓.asIdeal with hcond
  have hQfin : {𝔓 : PrimeSpectrum S | cond 𝔓}.Finite := by
    have hmin : {𝔓 : PrimeSpectrum S | 𝔓.asIdeal ∈ minimalPrimes S}.Finite :=
      (minimalPrimes.finite_of_isNoetherianRing S).preimage (fun a _ b _ h => PrimeSpectrum.ext h)
    exact hmin.subset fun 𝔓 h => h.1
  change (Φ.card : ℕ∞) ≤ ∑ᶠ 𝔓 ∈ {𝔓 : PrimeSpectrum S | cond 𝔓}, (Module.finrank Ô (S ⧸ 𝔓.asIdeal) : ℕ∞)
  rw [finsum_mem_eq_finite_toFinset_sum _ hQfin, ← Nat.cast_sum, Nat.cast_le]
  let κ : (S →ₐ[Ô] C) → PrimeSpectrum S := fun φ => ⟨RingHom.ker φ.toRingHom, RingHom.ker_isPrime _⟩
  have hκcond : ∀ φ ∈ Φ, cond (κ φ) := by
    intro φ _
    refine ⟨DepthFreeEmbCount.ker_mem_minimalPrimes hinj φ, ?_⟩
    change algebraMap Ô S ϖ ∉ RingHom.ker φ.toRingHom
    rw [RingHom.mem_ker, AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom, AlgHom.commutes]
    exact hCϖ
  calc Φ.card = ∑ 𝔓 ∈ Φ.image κ, (Φ.filter (fun φ => κ φ = 𝔓)).card := Finset.card_eq_sum_card_image κ Φ
    _ ≤ ∑ 𝔓 ∈ Φ.image κ, Module.finrank Ô (S ⧸ 𝔓.asIdeal) := by
      refine Finset.sum_le_sum fun 𝔓 h𝔓 => ?_
      obtain ⟨φ₀, hφ₀, rfl⟩ := Finset.mem_image.mp h𝔓
      have hfilt : Φ.filter (fun φ => κ φ = κ φ₀) = Φ.filter (fun φ => RingHom.ker φ.toRingHom = (κ φ₀).asIdeal) :=
        Finset.filter_congr fun φ _ => PrimeSpectrum.ext_iff
      rw [hfilt]
      haveI : (κ φ₀).asIdeal.IsPrime := (κ φ₀).isPrime
      exact DepthFreeEmbCount.card_filter_ker_eq_le Φ (κ φ₀).asIdeal
        (DepthFreeEmbCount.algebraMap_quotient_ker_injective hinj φ₀)
    _ ≤ ∑ 𝔓 ∈ hQfin.toFinset, Module.finrank Ô (S ⧸ 𝔓.asIdeal) := by
      refine Finset.sum_le_sum_of_subset fun 𝔓 h𝔓 => ?_
      obtain ⟨φ₀, hφ₀, rfl⟩ := Finset.mem_image.mp h𝔓
      rw [Set.Finite.mem_toFinset]
      exact hκcond φ₀ hφ₀

end S_Algebra_card_algHom_le_finsum_finrank_quotient
end P2MW

-- merged from Theorems/Thm_Algebra_card_algHom_le_finsum_finrank_quotient.lean
section
set_option autoImplicit false

universe u v

open IsLocalRing

theorem Algebra.card_algHom_le_finsum_finrank_quotient
    {Ô : Type u} [CommRing Ô] [IsDomain Ô] [IsDiscreteValuationRing Ô]
    (ϖ : Ô) (hϖ0 : ϖ ≠ 0)
    (S : Type u) [CommRing S] [Algebra Ô S] [Module.Finite Ô S]
    (C : Type v) [Field C] [Algebra Ô C] (hinj : Function.Injective (algebraMap Ô C))
    (Φ : Finset (S →ₐ[Ô] C)) :
    (Φ.card : ℕ∞) ≤
      ∑ᶠ (𝔓 : PrimeSpectrum S) (_ : 𝔓.asIdeal ∈ minimalPrimes S ∧ algebraMap Ô S ϖ ∉ 𝔓.asIdeal),
        (Module.finrank Ô (S ⧸ 𝔓.asIdeal) : ℕ∞) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_card_algHom_le_finsum_finrank_quotient.solution

end
