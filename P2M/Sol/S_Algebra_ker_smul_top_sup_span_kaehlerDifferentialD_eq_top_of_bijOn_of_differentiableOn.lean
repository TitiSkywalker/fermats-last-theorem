import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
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
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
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
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_ker_smul_top_sup_span_kaehlerDifferentialD_eq_top_of_bijOn_of_differentiableOn

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

open Topology Filter

noncomputable section

namespace DtNeZero

section rankone

universe u

variable {R : Type u} [CommRing R] [IsDomain R] {M : Type u} [AddCommGroup M] [Module R M]
  [Module.FinitePresentation R M] [Module.Flat R M]

theorem rankAtStalk_bot (h1 : Module.rank R M = 1) :
    Module.rankAtStalk M (⟨⊥, Ideal.isPrime_bot⟩ : PrimeSpectrum R) = 1 := by
  have hp : (⊥ : Ideal R).primeCompl ≤ nonZeroDivisors R := by
    intro x hx
    exact mem_nonZeroDivisors_of_ne_zero (by simpa [Ideal.primeCompl] using hx)
  unfold Module.rankAtStalk
  apply Module.finrank_eq_of_rank_eq
  rw [IsLocalization.rank_eq (Localization.AtPrime (⊥ : Ideal R)) (⊥ : Ideal R).primeCompl hp,
    IsLocalizedModule.rank_eq (⊥ : Ideal R).primeCompl hp (LocalizedModule.mkLinearMap (⊥ : Ideal R).primeCompl M), h1]
  simp

theorem rankAtStalk_eq_one (h1 : Module.rank R M = 1) (p : PrimeSpectrum R) : Module.rankAtStalk M p = 1 := by
  haveI : PreconnectedSpace (PrimeSpectrum R) :=
    ⟨(IrreducibleSpace.isIrreducible_univ (PrimeSpectrum R)).2.isPreconnected⟩
  rw [Module.isLocallyConstant_rankAtStalk.apply_eq_of_preconnectedSpace p ⟨⊥, Ideal.isPrime_bot⟩]
  exact rankAtStalk_bot h1

theorem exists_generator_mod (h1 : Module.rank R M = 1) (𝔪 : Ideal R) [h𝔪 : 𝔪.IsMaximal] :
    ∃ m₀ : M, ∀ m : M, m ∈ Submodule.span R {m₀} ⊔ 𝔪 • (⊤ : Submodule R M) := by
  classical
  let p : PrimeSpectrum R := ⟨𝔪, h𝔪.isPrime⟩

  haveI hfree : Module.Free (Localization.AtPrime 𝔪) (LocalizedModule 𝔪.primeCompl M) := by
    have := (Module.freeLocus_eq_univ (R := R) (M := M)).symm ▸ Set.mem_univ p
    exact Module.mem_freeLocus.mp this
  have hrk : Module.finrank (Localization.AtPrime 𝔪) (LocalizedModule 𝔪.primeCompl M) = 1 :=
    rankAtStalk_eq_one h1 p

  let b := Module.Free.chooseBasis (Localization.AtPrime 𝔪) (LocalizedModule 𝔪.primeCompl M)
  have hcard : Fintype.card (Module.Free.ChooseBasisIndex (Localization.AtPrime 𝔪)
      (LocalizedModule 𝔪.primeCompl M)) = 1 := by
    rw [← Module.finrank_eq_card_chooseBasisIndex, hrk]
  obtain ⟨i₀, hi₀⟩ := Fintype.card_eq_one_iff.mp hcard
  have hgen : ∀ x : LocalizedModule 𝔪.primeCompl M, ∃ c : Localization.AtPrime 𝔪, x = c • b i₀ := by
    intro x
    refine ⟨b.repr x i₀, ?_⟩
    conv_lhs => rw [← b.sum_repr x]
    rw [Fintype.sum_eq_single i₀ (fun j hj => absurd (hi₀ j) hj)]

  obtain ⟨⟨m₀, s₀⟩, hms⟩ : ∃ ms : M × 𝔪.primeCompl, LocalizedModule.mk ms.1 ms.2 = b i₀ := by
    induction b i₀ using LocalizedModule.induction_on with
    | h m s => exact ⟨⟨m, s⟩, rfl⟩
  refine ⟨m₀, fun m => ?_⟩

  obtain ⟨c, hc⟩ := hgen (LocalizedModule.mk m 1)
  obtain ⟨r, u, rfl⟩ : ∃ (r : R) (u : 𝔪.primeCompl), c = Localization.mk r u := by
    induction c using Localization.induction_on with
    | H y => exact ⟨y.1, y.2, rfl⟩
  rw [← hms, LocalizedModule.mk_smul_mk, LocalizedModule.mk_eq] at hc
  obtain ⟨v, hv⟩ := hc

  have hv' : ((v : R) * (u * s₀ : 𝔪.primeCompl)) • m = ((v : R) * r) • m₀ := by
    simpa [Submonoid.smul_def, smul_smul, mul_assoc] using hv
  set w : R := (v : R) * (u * s₀ : 𝔪.primeCompl) with hw
  have hwn : w ∉ 𝔪 := (𝔪.primeCompl.mul_mem v.2 (u * s₀).2)
  obtain ⟨y, i, hi, hyi⟩ := h𝔪.exists_inv hwn

  have hm : m = (y * ((v : R) * r)) • m₀ + i • m := by
    calc m = (y * w + i) • m := by rw [hyi, one_smul]
      _ = y • (w • m) + i • m := by rw [add_smul, mul_smul]
      _ = y • (((v : R) * r) • m₀) + i • m := by rw [hw, hv']
      _ = (y * ((v : R) * r)) • m₀ + i • m := by rw [← mul_smul]
  rw [hm]
  exact Submodule.add_mem_sup (Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self m₀))
    (Submodule.smul_mem_smul hi Submodule.mem_top)

end rankone

section main

theorem core
    (Sc : Type) [CommRing Sc] [IsDomain Sc] [Algebra ℂ Sc] [Algebra.FiniteType ℂ Sc]
    (hSc : Algebra.Smooth ℂ Sc) (hΩ : Module.rank Sc (KaehlerDifferential ℂ Sc) = 1)
    (t : Sc) (σ₀ : Sc →ₐ[ℂ] ℂ) (r : ℝ) (𝒰 : Set (Sc →ₐ[ℂ] ℂ)) (hr : 0 < r) (hσ₀ : σ₀ ∈ 𝒰)
    (hbij : Set.BijOn (fun σ : Sc →ₐ[ℂ] ℂ => σ t) 𝒰 (Metric.ball (σ₀ t) r))
    (hhol : ∀ s : Sc, ∃ F : ℂ → ℂ, DifferentiableOn ℂ F (Metric.ball (σ₀ t) r) ∧ ∀ σ ∈ 𝒰, σ s = F (σ t))
    (σ₁ : Sc →ₐ[ℂ] ℂ) (hσ₁ : σ₁ ∈ 𝒰) :
    (RingHom.ker σ₁.toRingHom) • (⊤ : Submodule Sc (KaehlerDifferential ℂ Sc)) ⊔
        Submodule.span Sc {KaehlerDifferential.D ℂ Sc t} = ⊤ := by
  classical

  haveI : Algebra.FormallySmooth ℂ Sc := hSc.formallySmooth
  haveI : IsNoetherianRing Sc := Algebra.FiniteType.isNoetherianRing ℂ Sc
  haveI : Module.Finite Sc (KaehlerDifferential ℂ Sc) := inferInstance
  haveI : Module.FinitePresentation Sc (KaehlerDifferential ℂ Sc) := Module.finitePresentation_of_projective _ _
  set 𝔪 : Ideal Sc := RingHom.ker σ₁.toRingHom with h𝔪def
  haveI h𝔪 : 𝔪.IsMaximal :=
    RingHom.ker_isMaximal_of_surjective σ₁.toRingHom (fun c => ⟨algebraMap ℂ Sc c, σ₁.commutes c⟩)

  obtain ⟨m₀, hm₀⟩ := exists_generator_mod (R := Sc) (M := KaehlerDifferential ℂ Sc) hΩ 𝔪

  set z₁ : ℂ := σ₁ t with hz₁def
  have hz₁ : z₁ ∈ Metric.ball (σ₀ t) r := hbij.mapsTo hσ₁
  have hnhds : Metric.ball (σ₀ t) r ∈ 𝓝 z₁ := Metric.isOpen_ball.mem_nhds hz₁
  choose F hF using hhol
  have hFd : ∀ s, DifferentiableAt ℂ (F s) z₁ := fun s => (hF s).1.differentiableAt hnhds
  have hFval : ∀ s, F s z₁ = σ₁ s := fun s => ((hF s).2 σ₁ hσ₁).symm

  have honball : ∀ {g g' : ℂ → ℂ}, (∀ σ ∈ 𝒰, g (σ t) = g' (σ t)) → g =ᶠ[𝓝 z₁] g' := by
    intro g g' h
    refine Filter.eventuallyEq_of_mem hnhds (fun z hz => ?_)
    obtain ⟨σ, hσ, rfl⟩ := hbij.surjOn hz
    exact h σ hσ
  set d : Sc → ℂ := fun s => deriv (F s) z₁ with hddef
  have hd_mul : ∀ a b : Sc, d (a * b) = σ₁ a * d b + σ₁ b * d a := by
    intro a b
    have heq : F (a * b) =ᶠ[𝓝 z₁] (fun z => F a z * F b z) :=
      honball (fun σ hσ => by rw [← (hF _).2 σ hσ, ← (hF a).2 σ hσ, ← (hF b).2 σ hσ, map_mul])
    show deriv (F (a * b)) z₁ = _
    rw [heq.deriv_eq, deriv_fun_mul (hFd a) (hFd b), hFval, hFval]
    ring
  have hd_add : ∀ a b : Sc, d (a + b) = d a + d b := by
    intro a b
    have heq : F (a + b) =ᶠ[𝓝 z₁] (fun z => F a z + F b z) :=
      honball (fun σ hσ => by rw [← (hF _).2 σ hσ, ← (hF a).2 σ hσ, ← (hF b).2 σ hσ, map_add])
    show deriv (F (a + b)) z₁ = _
    rw [heq.deriv_eq, deriv_fun_add (hFd a) (hFd b)]
  have hd_smul : ∀ (c : ℂ) (a : Sc), d (c • a) = c * d a := by
    intro c a
    have heq : F (c • a) =ᶠ[𝓝 z₁] (fun z => c * F a z) :=
      honball (fun σ hσ => by rw [← (hF _).2 σ hσ, ← (hF a).2 σ hσ, map_smul, smul_eq_mul])
    show deriv (F (c • a)) z₁ = _
    rw [heq.deriv_eq, deriv_const_mul c (hFd a)]
  have hd_t : d t = 1 := by
    have heq : F t =ᶠ[𝓝 z₁] (fun z => z) := honball (fun σ hσ => by rw [← (hF t).2 σ hσ])
    show deriv (F t) z₁ = 1
    rw [heq.deriv_eq, deriv_id'']

  set ι : ℂ →+* Sc ⧸ 𝔪 := (Ideal.Quotient.mk 𝔪).comp (algebraMap ℂ Sc) with hιdef
  have hmk : ∀ s : Sc, Ideal.Quotient.mk 𝔪 s = ι (σ₁ s) := by
    intro s
    show Ideal.Quotient.mk 𝔪 s = Ideal.Quotient.mk 𝔪 (algebraMap ℂ Sc (σ₁ s))
    rw [Ideal.Quotient.eq]
    show s - algebraMap ℂ Sc (σ₁ s) ∈ RingHom.ker σ₁.toRingHom
    rw [RingHom.mem_ker]
    simp
  have hsmulC : ∀ (c : ℂ) (q : Sc ⧸ 𝔪), c • q = ι c * q := by
    intro c q
    rw [Algebra.smul_def]
    congr 1
  have hsmulS : ∀ (a : Sc) (q : Sc ⧸ 𝔪), a • q = Ideal.Quotient.mk 𝔪 a * q := by
    intro a q
    rw [Algebra.smul_def, Ideal.Quotient.algebraMap_eq]
  let Dpt : Derivation ℂ Sc (Sc ⧸ 𝔪) :=
    { toFun := fun s => ι (d s)
      map_add' := fun a b => by simp only [hd_add, map_add]
      map_smul' := fun c a => by simp only [hd_smul, map_mul, RingHom.id_apply, hsmulC]
      map_one_eq_zero' := by
        show ι (d 1) = 0
        have h : d 1 = d 1 + d 1 := by simpa using hd_mul 1 1
        have : d 1 = 0 := by linear_combination -h
        rw [this, map_zero]
      leibniz' := fun a b => by
        show ι (d (a * b)) = a • ι (d b) + b • ι (d a)
        rw [hsmulS, hsmulS, hmk a, hmk b, hd_mul, map_add, map_mul, map_mul] }
  set lam : KaehlerDifferential ℂ Sc →ₗ[Sc] Sc ⧸ 𝔪 := Dpt.liftKaehlerDifferential with hlamdef
  have hlam_t : lam (KaehlerDifferential.D ℂ Sc t) = 1 := by
    rw [hlamdef, Derivation.liftKaehlerDifferential_comp_D]
    show ι (d t) = 1
    rw [hd_t, map_one]
  have hlam_smul : ∀ n ∈ 𝔪 • (⊤ : Submodule Sc (KaehlerDifferential ℂ Sc)), lam n = 0 := by
    intro n hn
    refine Submodule.smul_induction_on hn (fun a ha ω _ => ?_) (fun x y hx hy => ?_)
    · rw [map_smul, hsmulS, Ideal.Quotient.eq_zero_iff_mem.mpr ha, zero_mul]
    · rw [map_add, hx, hy, add_zero]

  obtain ⟨y, hy, n, hn, hsum⟩ := Submodule.mem_sup.mp (hm₀ (KaehlerDifferential.D ℂ Sc t))
  obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hy

  have hkey : Ideal.Quotient.mk 𝔪 a * lam m₀ = 1 := by
    have := congrArg lam hsum
    rw [map_add, map_smul, hsmulS, hlam_smul n hn, add_zero, hlam_t] at this
    exact this
  have ha : a ∉ 𝔪 := by
    intro ha
    rw [Ideal.Quotient.eq_zero_iff_mem.mpr ha, zero_mul] at hkey
    exact zero_ne_one hkey
  obtain ⟨yv, i, hi, hyi⟩ := h𝔪.exists_inv ha
  have hm₀mem : m₀ ∈ Submodule.span Sc {KaehlerDifferential.D ℂ Sc t} ⊔ 𝔪 • (⊤ : Submodule Sc _) := by
    have hm : m₀ = yv • (KaehlerDifferential.D ℂ Sc t - n) + i • m₀ := by
      have h1 : a • m₀ = KaehlerDifferential.D ℂ Sc t - n := by rw [← hsum]; abel
      calc m₀ = (yv * a + i) • m₀ := by rw [hyi, one_smul]
        _ = yv • (a • m₀) + i • m₀ := by rw [add_smul, mul_smul]
        _ = yv • (KaehlerDifferential.D ℂ Sc t - n) + i • m₀ := by rw [h1]
    rw [hm]
    refine Submodule.add_mem _ ?_ (Submodule.mem_sup_right (Submodule.smul_mem_smul hi Submodule.mem_top))
    rw [smul_sub]
    exact Submodule.sub_mem _ (Submodule.mem_sup_left (Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)))
      (Submodule.mem_sup_right (Submodule.smul_mem _ _ hn))
  have hle : Submodule.span Sc {m₀} ⊔ 𝔪 • (⊤ : Submodule Sc (KaehlerDifferential ℂ Sc)) ≤
      Submodule.span Sc {KaehlerDifferential.D ℂ Sc t} ⊔ 𝔪 • (⊤ : Submodule Sc (KaehlerDifferential ℂ Sc)) :=
    sup_le (by rw [Submodule.span_singleton_le_iff_mem]; exact hm₀mem) le_sup_right
  rw [eq_top_iff, sup_comm]
  intro ω _
  exact hle (hm₀ ω)

end main

end DtNeZero

end

theorem solution
    (Sc : Type) [CommRing Sc] [IsDomain Sc] [Algebra ℂ Sc] [Algebra.FiniteType ℂ Sc]
    (hSc : Algebra.Smooth ℂ Sc) (hΩ : Module.rank Sc (KaehlerDifferential ℂ Sc) = 1)
    (t : Sc) (σ₀ : Sc →ₐ[ℂ] ℂ) (r : ℝ) (𝒰 : Set (Sc →ₐ[ℂ] ℂ)) (hr : 0 < r) (hσ₀ : σ₀ ∈ 𝒰)
    (hbij : Set.BijOn (fun σ : Sc →ₐ[ℂ] ℂ => σ t) 𝒰 (Metric.ball (σ₀ t) r))
    (hhol : ∀ s : Sc, ∃ F : ℂ → ℂ, DifferentiableOn ℂ F (Metric.ball (σ₀ t) r) ∧ ∀ σ ∈ 𝒰, σ s = F (σ t)) :
    ∀ σ ∈ 𝒰, (RingHom.ker σ.toRingHom) • (⊤ : Submodule Sc (KaehlerDifferential ℂ Sc)) ⊔
        Submodule.span Sc {KaehlerDifferential.D ℂ Sc t} = ⊤ :=
  fun σ hσ => DtNeZero.core Sc hSc hΩ t σ₀ r 𝒰 hr hσ₀ hbij hhol σ hσ

end S_Algebra_ker_smul_top_sup_span_kaehlerDifferentialD_eq_top_of_bijOn_of_differentiableOn
end P2MW

-- merged from Theorems/Thm_Algebra_ker_smul_top_sup_span_kaehlerDifferentialD_eq_top_of_bijOn_of_differentiableOn.lean
section
set_option autoImplicit false

open Topology

theorem Algebra.ker_smul_top_sup_span_kaehlerDifferentialD_eq_top_of_bijOn_of_differentiableOn
    (Sc : Type) [CommRing Sc] [IsDomain Sc] [Algebra ℂ Sc] [Algebra.FiniteType ℂ Sc]
    (hSc : Algebra.Smooth ℂ Sc) (hΩ : Module.rank Sc (KaehlerDifferential ℂ Sc) = 1)
    (t : Sc) (σ₀ : Sc →ₐ[ℂ] ℂ) (r : ℝ) (𝒰 : Set (Sc →ₐ[ℂ] ℂ)) (hr : 0 < r) (hσ₀ : σ₀ ∈ 𝒰)
    (hbij : Set.BijOn (fun σ : Sc →ₐ[ℂ] ℂ => σ t) 𝒰 (Metric.ball (σ₀ t) r))
    (hhol : ∀ s : Sc, ∃ F : ℂ → ℂ, DifferentiableOn ℂ F (Metric.ball (σ₀ t) r) ∧ ∀ σ ∈ 𝒰, σ s = F (σ t)) :
    ∀ σ ∈ 𝒰, (RingHom.ker σ.toRingHom) • (⊤ : Submodule Sc (KaehlerDifferential ℂ Sc)) ⊔
        Submodule.span Sc {KaehlerDifferential.D ℂ Sc t} = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_Algebra_ker_smul_top_sup_span_kaehlerDifferentialD_eq_top_of_bijOn_of_differentiableOn.solution

end
