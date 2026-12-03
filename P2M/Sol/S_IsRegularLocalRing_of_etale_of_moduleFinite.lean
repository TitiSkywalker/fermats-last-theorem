import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.Order.Category.BddLat
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsRegularLocalRing_of_etale_of_moduleFinite

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 6400000

open IsLocalRing Polynomial

open scoped TensorProduct

universe u v

namespace KFRDDim

open Order

variable {A : Type u} {B : Type v} [CommRing A] [CommRing B] [Algebra A B] [Algebra.IsIntegral A B]

noncomputable def contract (q : PrimeSpectrum B) : PrimeSpectrum A :=
  ⟨q.asIdeal.comap (algebraMap A B), inferInstance⟩

theorem contract_strictMono : StrictMono (contract (A := A) (B := B)) := by
  intro p q hpq
  have hlt : p.asIdeal < q.asIdeal := (PrimeSpectrum.asIdeal_lt_asIdeal p q).mpr hpq
  haveI := p.isPrime
  have := Ideal.IsIntegral.comap_lt_comap (R := A) hlt
  exact (PrimeSpectrum.asIdeal_lt_asIdeal _ _).mp this

theorem le_dim : ringKrullDim B ≤ ringKrullDim A :=
  krullDim_le_of_strictMono _ contract_strictMono

theorem exists_lift (hinj : Function.Injective (algebraMap A B)) :
    ∀ (n : ℕ) (p : LTSeries (PrimeSpectrum A)), p.length = n →
      ∃ q : LTSeries (PrimeSpectrum B), q.length = n ∧
        q.last.asIdeal.comap (algebraMap A B) = p.last.asIdeal := by
  intro n
  induction n with
  | zero =>
    intro p hp
    haveI := p.last.isPrime
    have hbot : (⊥ : Ideal B).comap (algebraMap A B) ≤ p.last.asIdeal := by
      rw [← RingHom.ker_eq_comap_bot, (RingHom.injective_iff_ker_eq_bot _).mp hinj]
      exact bot_le
    obtain ⟨Q, -, hQp, hQ⟩ := Ideal.exists_ideal_over_prime_of_isIntegral p.last.asIdeal ⊥ hbot
    exact ⟨RelSeries.singleton _ ⟨Q, hQp⟩, rfl, by simpa using hQ⟩
  | succ n ih =>
    intro p hp
    have hpos : p.length ≠ 0 := by omega
    obtain ⟨q', hq'len, hq'⟩ := ih p.eraseLast (by simp [hp])
    have hrel : p.eraseLast.last < p.last := RelSeries.eraseLast_last_rel_last p hpos
    have hrelI : p.eraseLast.last.asIdeal < p.last.asIdeal := (PrimeSpectrum.asIdeal_lt_asIdeal _ _).mpr hrel
    haveI := p.last.isPrime
    haveI := q'.last.isPrime
    have hle : q'.last.asIdeal.comap (algebraMap A B) ≤ p.last.asIdeal := by
      rw [hq']; exact hrelI.le
    obtain ⟨Q, hQge, hQp, hQ⟩ := Ideal.exists_ideal_over_prime_of_isIntegral p.last.asIdeal q'.last.asIdeal hle
    have hlt : q'.last < ⟨Q, hQp⟩ := by
      rw [← PrimeSpectrum.asIdeal_lt_asIdeal]
      refine lt_of_le_of_ne hQge ?_
      intro heq
      apply hrelI.ne
      rw [← hq', ← hQ]
      exact congrArg _ heq
    refine ⟨q'.snoc ⟨Q, hQp⟩ hlt, by simp [hq'len], ?_⟩
    simpa using hQ

theorem dim_le (hinj : Function.Injective (algebraMap A B)) : ringKrullDim A ≤ ringKrullDim B := by
  unfold ringKrullDim krullDim
  refine iSup_le fun p => ?_
  obtain ⟨q, hq, -⟩ := exists_lift hinj p.length p rfl
  exact le_iSup_of_le q (by rw [hq])

end KFRDDim

namespace KFRD

variable {R : Type*} [CommRing R] {X : Type*} [AddCommGroup X] [Module R X]

theorem length_quot_eq_add (S E : Submodule R X) (h : S ≤ E) :
    Module.length R (X ⧸ S) = Module.length R (↥E ⧸ S.comap E.subtype) + Module.length R (X ⧸ E) := by
  let φ : ↥E →ₗ[R] X ⧸ S := S.mkQ.comp E.subtype
  have hker : LinearMap.ker φ = S.comap E.subtype := by
    rw [LinearMap.ker_comp, Submodule.ker_mkQ]
  have hrange : LinearMap.range φ = E.map S.mkQ := by
    rw [LinearMap.range_comp, Submodule.range_subtype]
  have e1 : (↥E ⧸ S.comap E.subtype) ≃ₗ[R] ↥(E.map S.mkQ) :=
    (Submodule.quotEquivOfEq _ _ hker.symm).trans (φ.quotKerEquivRange.trans (LinearEquiv.ofEq _ _ hrange))
  have e2 : ((X ⧸ S) ⧸ E.map S.mkQ) ≃ₗ[R] X ⧸ E := Submodule.quotientQuotientEquivQuotient S E h
  rw [Module.length_eq_add_of_exact (E.map S.mkQ).subtype (E.map S.mkQ).mkQ (Submodule.subtype_injective _)
    (Submodule.mkQ_surjective _) (LinearMap.exact_subtype_mkQ _), e1.length_eq, e2.length_eq]

theorem length_quotient_maximalIdeal_sq (R : Type*) [CommRing R] [IsLocalRing R] [IsNoetherianRing R] :
    Module.length R (R ⧸ maximalIdeal R ^ 2) = 1 + ((maximalIdeal R).spanFinrank : ℕ∞) := by
  rw [length_quot_eq_add (X := R) (maximalIdeal R ^ 2) (maximalIdeal R) (Ideal.pow_le_self two_ne_zero), add_comm]
  congr 1
  · haveI : IsSimpleModule R (R ⧸ maximalIdeal R) :=
      isSimpleModule_iff_isCoatom.mpr (Ideal.isMaximal_def.mp (maximalIdeal.isMaximal R))
    exact Module.length_eq_one R _
  ·
    have hker : Submodule.comap (maximalIdeal R).subtype (maximalIdeal R ^ 2) =
        ((maximalIdeal R) • ⊤ : Submodule R ↥(maximalIdeal R)) := by
      ext x
      rw [Submodule.mem_comap, Submodule.subtype_apply, ← Ideal.toCotangent_eq_zero]
      exact Submodule.Quotient.mk_eq_zero _
    let e : (↥(maximalIdeal R) ⧸ Submodule.comap (maximalIdeal R).subtype (maximalIdeal R ^ 2)) ≃ₗ[R] CotangentSpace R :=
      Submodule.quotEquivOfEq _ _ hker
    rw [e.length_eq, Module.length_eq_of_surjective (S := R) (R := ResidueField R) (M := CotangentSpace R)
      IsLocalRing.residue_surjective, Module.length_eq_finrank, ← spanFinrank_maximalIdeal_eq_finrank_cotangentSpace]

theorem core (B : Type u) [CommRing B] [IsLocalRing B] [IsNoetherianRing B]
    (B' : Type v) [CommRing B'] [IsLocalRing B'] [IsNoetherianRing B'] [Algebra B B'] [Module.Finite B B'] [FaithfulSMul B B']
    [Algebra.Etale B B'] :
    (maximalIdeal B).spanFinrank = (maximalIdeal B').spanFinrank ∧ ringKrullDim B = ringKrullDim B' := by
  classical
  haveI : Algebra.IsIntegral B B' := inferInstance
  haveI hloc : IsLocalHom (algebraMap B B') := by
    constructor
    intro x hx
    by_contra hnu
    have hxm : x ∈ maximalIdeal B := (IsLocalRing.mem_maximalIdeal _).mpr hnu
    have hcomax : ((maximalIdeal B').comap (algebraMap B B')).IsMaximal :=
      Ideal.isMaximal_comap_of_isIntegral_of_isMaximal (maximalIdeal B')
    have heq : (maximalIdeal B').comap (algebraMap B B') = maximalIdeal B := IsLocalRing.eq_maximalIdeal hcomax
    have : algebraMap B B' x ∈ maximalIdeal B' := by rw [← Ideal.mem_comap, heq]; exact hxm
    exact (IsLocalRing.mem_maximalIdeal _).mp this hx
  have hm : (maximalIdeal B).map (algebraMap B B') = maximalIdeal B' := Algebra.FormallyUnramified.map_maximalIdeal
  constructor
  ·
    have h1 := IsLocalRing.length_baseChange B B' (B ⧸ maximalIdeal B ^ 2)
    have h2 : Module.length B' (B' ⧸ (maximalIdeal B).map (algebraMap B B')) = 1 := by
      rw [hm]
      haveI : IsSimpleModule B' (B' ⧸ maximalIdeal B') :=
        isSimpleModule_iff_isCoatom.mpr (Ideal.isMaximal_def.mp (maximalIdeal.isMaximal B'))
      exact Module.length_eq_one B' _
    have e := (Algebra.TensorProduct.quotIdealMapEquivTensorQuot (A := B) B' (maximalIdeal B ^ 2)).toLinearEquiv
    rw [h2, mul_one, ← e.length_eq, Ideal.map_pow, hm, length_quotient_maximalIdeal_sq, length_quotient_maximalIdeal_sq] at h1
    have h4 : ((maximalIdeal B').spanFinrank : ℕ∞) = (maximalIdeal B).spanFinrank :=
      ENat.add_right_injective_of_ne_top ENat.one_ne_top h1
    exact_mod_cast h4.symm
  · exact le_antisymm (KFRDDim.dim_le (FaithfulSMul.algebraMap_injective B B')) KFRDDim.le_dim

end KFRD

theorem solution
    (B : Type*) [CommRing B] [IsLocalRing B] [IsNoetherianRing B]
    (B' : Type*) [CommRing B'] [IsLocalRing B'] [Algebra B B'] [Module.Finite B B'] [FaithfulSMul B B']
    [Algebra.Etale B B'] [IsRegularLocalRing B'] : IsRegularLocalRing B := by
  haveI : IsNoetherianRing B' := inferInstance
  obtain ⟨hsf, hd⟩ := KFRD.core B B'
  apply IsRegularLocalRing.of_spanFinrank_maximalIdeal_le
  rw [hsf, hd]
  exact le_of_eq ((isRegularLocalRing_iff B').mp inferInstance)

end S_IsRegularLocalRing_of_etale_of_moduleFinite
end P2MW

-- merged from Theorems/Thm_IsRegularLocalRing_of_etale_of_moduleFinite.lean
section
set_option autoImplicit false

open IsLocalRing Polynomial

open scoped TensorProduct

theorem IsRegularLocalRing.of_etale_of_moduleFinite
    (B : Type*) [CommRing B] [IsLocalRing B] [IsNoetherianRing B]
    (B' : Type*) [CommRing B'] [IsLocalRing B'] [Algebra B B'] [Module.Finite B B'] [FaithfulSMul B B']
    [Algebra.Etale B B'] [IsRegularLocalRing B'] : IsRegularLocalRing B := by p2m_exact_reverting @_root_.P2MW.S_IsRegularLocalRing_of_etale_of_moduleFinite.solution

end
