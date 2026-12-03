import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Cyclotomic.Gal
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.NumberField.Ideal.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Frobenius
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.Data.Fintype.Units
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.ClassGroup
import Mathlib.RingTheory.Coalgebra.Convolution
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
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_LanglandsTunnell_NormClass
import P2M.Util

namespace P2MW.S_NumberField_ncard_primesOver_eq_finrank_of_isCyclotomicExtension_of_absNorm_modEq_one

set_option autoImplicit false

namespace P2mCycloSplit

open NumberField Polynomial IsDedekindDomain

set_option linter.unusedSectionVars false

variable {K L : Type} [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

theorem algEquiv_eq_of_apply_eq (m : ℕ) [NeZero m] [IsCyclotomicExtension {m} K L] {ζ : L}
    (hζ : IsPrimitiveRoot ζ m) {σ τ : L ≃ₐ[K] L} (h : σ ζ = τ ζ) : σ = τ := by
  apply hζ.autToPow_injective K
  have hσ := hζ.autToPow_spec K σ
  have hτ := hζ.autToPow_spec K τ
  have hpow : ζ ^ ((hζ.autToPow K σ : ZMod m)).val = ζ ^ ((hζ.autToPow K τ : ZMod m)).val := by
    rw [hσ, hτ, h]
  have hval := hζ.pow_inj (ZMod.val_lt _) (ZMod.val_lt _) hpow
  exact Units.ext (ZMod.val_injective m hval)

theorem card_le_of_forall_pow_eq {F : Type*} [Field F] [Fintype F] {q : ℕ} (hq : 1 < q)
    (h : ∀ y : F, y ^ q = y) : Fintype.card F ≤ q := by
  classical
  set P : F[X] := X ^ q - X with hP
  have hP0 : P ≠ 0 := FiniteField.X_pow_card_sub_X_ne_zero F hq
  have hdeg : P.natDegree = q := FiniteField.X_pow_card_sub_X_natDegree_eq F hq
  have hsub : (Finset.univ : Finset F).val ≤ P.roots := by
    rw [Multiset.le_iff_subset (Finset.univ : Finset F).nodup]
    intro y _
    rw [mem_roots hP0, IsRoot, hP, eval_sub, eval_pow, eval_X, h y, sub_self]
  calc Fintype.card F = Multiset.card (Finset.univ : Finset F).val := rfl
    _ ≤ Multiset.card P.roots := Multiset.card_le_card hsub
    _ ≤ P.natDegree := card_roots' P
    _ = q := hdeg

theorem eq_of_pow_eq_one_of_sub_mem (m : ℕ) [NeZero m] {w : Ideal (𝓞 L)} (hN1 : Ideal.absNorm w ≠ 1)
    (hNcop : (Ideal.absNorm w).Coprime m) {x y : 𝓞 L} (hx : x ^ m = 1) (hy : y ^ m = 1)
    (hxy : x - y ∈ w) : x = y := by
  have hinj := Ideal.rootsOfUnityMapQuot_injective (I := w) m hN1 hNcop
  set x' : rootsOfUnity m (𝓞 L) := rootsOfUnity.mkOfPowEq x hx with hx'
  set y' : rootsOfUnity m (𝓞 L) := rootsOfUnity.mkOfPowEq y hy with hy'
  have hval : ((x' : (𝓞 L)ˣ) : 𝓞 L) = x := rfl
  have hval' : ((y' : (𝓞 L)ˣ) : 𝓞 L) = y := rfl
  have heq : Ideal.rootsOfUnityMapQuot w m x' = Ideal.rootsOfUnityMapQuot w m y' := by
    apply Units.ext
    have h1 : ((Ideal.rootsOfUnityMapQuot w m x' : (𝓞 L ⧸ w)ˣ) : 𝓞 L ⧸ w) =
        Ideal.Quotient.mk w x := by
      rw [show x' = ⟨(x' : (𝓞 L)ˣ), x'.2⟩ from rfl, Ideal.rootsOfUnityMapQuot_apply, hval]
    have h2 : ((Ideal.rootsOfUnityMapQuot w m y' : (𝓞 L ⧸ w)ˣ) : 𝓞 L ⧸ w) =
        Ideal.Quotient.mk w y := by
      rw [show y' = ⟨(y' : (𝓞 L)ˣ), y'.2⟩ from rfl, Ideal.rootsOfUnityMapQuot_apply, hval']
    rw [h1, h2, Ideal.Quotient.eq]
    exact hxy
  have := hinj heq
  rw [← hval, ← hval', this]

theorem main (m : ℕ) [NeZero m] [IsCyclotomicExtension {m} K L]
    (v : Ideal (𝓞 K)) [hvmax : v.IsMaximal] (hcop : (Ideal.absNorm v).Coprime m)
    (h1 : (Ideal.absNorm v : ZMod m) = 1) :
    (v.primesOver (𝓞 L)).ncard = Module.finrank K L ∧
      ∀ w : Ideal (𝓞 L), w ∈ v.primesOver (𝓞 L) → Ideal.absNorm w = Ideal.absNorm v := by
  classical
  haveI : IsGalois K L := IsCyclotomicExtension.isGalois {m} K L
  haveI : IsGaloisGroup (L ≃ₐ[K] L) (𝓞 K) (𝓞 L) :=
    IsGaloisGroup.of_isFractionRing (L ≃ₐ[K] L) (𝓞 K) (𝓞 L) K L
  obtain ⟨ζ, hζ⟩ := IsCyclotomicExtension.exists_isPrimitiveRoot K L (Set.mem_singleton m)
    (NeZero.ne m)
  set ζ' : 𝓞 L := hζ.toInteger with hζ'def
  have hζ' : IsPrimitiveRoot ζ' m := hζ.toInteger_isPrimitiveRoot
  set q : ℕ := Ideal.absNorm v with hqdef

  have hvbot : v ≠ ⊥ := (v.bot_lt_of_maximal (RingOfIntegers.not_isField K)).ne'
  have hq1 : q ≠ 1 := by
    rw [hqdef, Ne, Ideal.absNorm_eq_one_iff]
    exact hvmax.ne_top
  have hq0 : q ≠ 0 := by
    rw [hqdef, Ne, Ideal.absNorm_eq_zero_iff]
    exact hvbot
  have hq2 : 1 < q := by omega
  have hcardv : Nat.card (𝓞 K ⧸ v) = q := by
    rw [hqdef, Ideal.absNorm_apply, Submodule.cardQuot_apply]
  have hqv : (q : 𝓞 K) ∈ v := by rw [hqdef]; exact Ideal.absNorm_mem v

  have hmv : (m : 𝓞 K) ∉ v := by
    intro hm
    apply hvmax.ne_top
    rw [Ideal.eq_top_iff_one]
    have hg := Nat.gcd_eq_gcd_ab q m
    rw [Nat.Coprime.gcd_eq_one hcop] at hg
    have h1' : (1 : 𝓞 K) = (q : 𝓞 K) * (Nat.gcdA q m : 𝓞 K) + (m : 𝓞 K) * (Nat.gcdB q m : 𝓞 K) := by
      have := congrArg (fun z : ℤ => (z : 𝓞 K)) hg
      push_cast at this
      exact this
    rw [h1']
    exact v.add_mem (v.mul_mem_right _ hqv) (v.mul_mem_right _ hm)

  have hζ'q : ζ' ^ q = ζ' := by
    have hmod : q % m = 1 % m := (ZMod.natCast_eq_natCast_iff' q 1 m).mp (by rw [Nat.cast_one]; exact h1)
    rw [← pow_mod_orderOf ζ' q, ← hζ'.eq_orderOf, hmod, hζ'.eq_orderOf, pow_mod_orderOf, pow_one]

  have hw_facts : ∀ w : Ideal (𝓞 L), w ∈ v.primesOver (𝓞 L) →
      w.IsMaximal ∧ (m : 𝓞 L) ∉ w ∧ Ideal.absNorm w ≠ 1 ∧ (Ideal.absNorm w).Coprime m := by
    intro w hw
    obtain ⟨hwp, hwo⟩ := hw
    have hwbot : w ≠ ⊥ := Ideal.ne_bot_of_liesOver_of_ne_bot hvbot w
    have hwmax : w.IsMaximal := hwp.isMaximal hwbot
    have hmw : (m : 𝓞 L) ∉ w := by
      intro hm
      apply hmv
      have : algebraMap (𝓞 K) (𝓞 L) (m : 𝓞 K) ∈ w := by rwa [map_natCast]
      rw [← Ideal.mem_comap] at this
      have hunder : w.under (𝓞 K) = v := (hwo.over).symm
      rw [← hunder]
      exact this
    have hN1 : Ideal.absNorm w ≠ 1 := by
      rw [Ne, Ideal.absNorm_eq_one_iff]
      exact hwmax.ne_top
    have hNcop : (Ideal.absNorm w).Coprime m := by
      have h := LanglandsTunnell.P2.Artin.absNorm_coprime_of_not_dvd L m ⟨w, hwp, hwbot⟩ (by
        intro hdvd
        apply hmw
        have hle : Ideal.span {(m : 𝓞 L)} ≤ w := Ideal.le_of_dvd hdvd
        exact hle (Ideal.mem_span_singleton_self _))
      exact h
    exact ⟨hwmax, hmw, hN1, hNcop⟩

  have hkey : ∀ w : Ideal (𝓞 L), w ∈ v.primesOver (𝓞 L) →
      Nat.card (Ideal.inertia (L ≃ₐ[K] L) w) = 1 ∧ Nat.card (𝓞 L ⧸ w) = q := by
    intro w hw
    obtain ⟨hwmax, hmw, hN1, hNcop⟩ := hw_facts w hw
    haveI : w.IsMaximal := hwmax
    haveI : w.LiesOver v := hw.2
    have hunder : w.under (𝓞 K) = v := (hw.2.over).symm
    constructor
    ·
      rw [Nat.card_eq_one_iff_unique]
      refine ⟨⟨fun a b => ?_⟩, ⟨1⟩⟩
      have hmem : ∀ σ : Ideal.inertia (L ≃ₐ[K] L) w, (σ : L ≃ₐ[K] L) = 1 := by
        intro σ
        have hσ : ∀ x : 𝓞 L, (σ : L ≃ₐ[K] L) • x - x ∈ w := AddSubgroup.mem_inertia.mp σ.2
        have hfix : (σ : L ≃ₐ[K] L) • ζ' = ζ' := by
          apply eq_of_pow_eq_one_of_sub_mem m hN1 hNcop _ hζ'.pow_eq_one (hσ ζ')
          rw [← smul_pow', hζ'.pow_eq_one, smul_one]
        have hfixL : (σ : L ≃ₐ[K] L) ζ = ζ := by
          have h := congrArg (fun x : 𝓞 L => (x : L)) hfix
          simp [hζ'def, hζ.coe_toInteger] at h
          exact h
        exact algEquiv_eq_of_apply_eq m hζ (by rw [hfixL, AlgEquiv.one_apply])
      exact Subtype.ext ((hmem a).trans (hmem b).symm)
    ·
      set φ : L ≃ₐ[K] L := arithFrobAt (𝓞 K) (L ≃ₐ[K] L) w with hφdef
      have hφ : IsArithFrobAt (𝓞 K) φ w := IsArithFrobAt.arithFrobAt (𝓞 K) (L ≃ₐ[K] L) w
      have hcardK : Nat.card (𝓞 K ⧸ w.under (𝓞 K)) = q := by rw [hunder, hcardv]
      have hφζ' : φ • ζ' = ζ' := by
        have h := AlgHom.IsArithFrobAt.apply_of_pow_eq_one hφ hζ'.pow_eq_one hmw
        rw [hcardK, hζ'q] at h
        exact h
      have hφζ : φ ζ = ζ := by
        have h := congrArg (fun x : 𝓞 L => (x : L)) hφζ'
        simp [hζ'def, hζ.coe_toInteger] at h
        exact h
      have hφ1 : φ = 1 := algEquiv_eq_of_apply_eq m hζ (by rw [hφζ, AlgEquiv.one_apply])
      have hpow : ∀ y : 𝓞 L ⧸ w, y ^ q = y := by
        intro y
        obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective y
        have hx := hφ x
        rw [hcardK, hφ1] at hx
        have hx' : x - x ^ q ∈ w := by
          have h1x : (MulSemiringAction.toAlgHom (𝓞 K) (𝓞 L) (1 : L ≃ₐ[K] L)) x = x := one_smul _ x
          rwa [h1x] at hx
        rw [← map_pow, eq_comm, Ideal.Quotient.eq]
        exact hx'
      letI : Field (𝓞 L ⧸ w) := Ideal.Quotient.field w
      letI : Fintype (𝓞 L ⧸ w) := Fintype.ofFinite _
      have hle : Fintype.card (𝓞 L ⧸ w) ≤ q := card_le_of_forall_pow_eq hq2 hpow

      letI : Field (𝓞 K ⧸ v) := Ideal.Quotient.field v
      have hpowf : Nat.card (𝓞 L ⧸ w) = q ^ Module.finrank (𝓞 K ⧸ v) (𝓞 L ⧸ w) := by
        rw [Module.natCard_eq_pow_finrank (K := 𝓞 K ⧸ v), hcardv]
      have hfpos : 0 < Module.finrank (𝓞 K ⧸ v) (𝓞 L ⧸ w) := Module.finrank_pos
      have hcardw : Nat.card (𝓞 L ⧸ w) = Fintype.card (𝓞 L ⧸ w) := Nat.card_eq_fintype_card
      have hf1 : Module.finrank (𝓞 K ⧸ v) (𝓞 L ⧸ w) = 1 := by
        by_contra hf
        have hf2 : 2 ≤ Module.finrank (𝓞 K ⧸ v) (𝓞 L ⧸ w) := by omega
        have : q ^ 2 ≤ q := by
          calc q ^ 2 ≤ q ^ Module.finrank (𝓞 K ⧸ v) (𝓞 L ⧸ w) :=
                Nat.pow_le_pow_right (by omega) hf2
            _ = Fintype.card (𝓞 L ⧸ w) := by rw [← hpowf, hcardw]
            _ ≤ q := hle
        nlinarith
      rw [hpowf, hf1, pow_one]
  constructor
  ·
    obtain ⟨w₀, hw₀⟩ := (v.nonempty_primesOver (S := 𝓞 L))
    have hw₀' : (w₀ : Ideal (𝓞 L)) ∈ v.primesOver (𝓞 L) := hw₀
    obtain ⟨hwmax, hmw, hN1, hNcop⟩ := hw_facts w₀ hw₀'
    haveI : (w₀ : Ideal (𝓞 L)).IsMaximal := hwmax
    haveI : (w₀ : Ideal (𝓞 L)).LiesOver v := hw₀'.2
    letI : Field (𝓞 L ⧸ (w₀ : Ideal (𝓞 L))) := Ideal.Quotient.field _
    letI : Field (𝓞 K ⧸ v) := Ideal.Quotient.field v
    have hid := Ideal.ncard_primesOver_mul_card_inertia_mul_finrank (G := L ≃ₐ[K] L) v (w₀ : Ideal (𝓞 L))
    obtain ⟨hin, hcw⟩ := hkey w₀ hw₀'
    have hf1 : Module.finrank (𝓞 K ⧸ v) (𝓞 L ⧸ (w₀ : Ideal (𝓞 L))) = 1 := by
      have hpowf : Nat.card (𝓞 L ⧸ (w₀ : Ideal (𝓞 L))) =
          q ^ Module.finrank (𝓞 K ⧸ v) (𝓞 L ⧸ (w₀ : Ideal (𝓞 L))) := by
        rw [Module.natCard_eq_pow_finrank (K := 𝓞 K ⧸ v), hcardv]
      rw [hcw] at hpowf
      have h' : q ^ 1 = q ^ Module.finrank (𝓞 K ⧸ v) (𝓞 L ⧸ (w₀ : Ideal (𝓞 L))) := by
        rw [pow_one]; exact hpowf
      exact (Nat.pow_right_injective hq2 h').symm
    rw [hin, ← Ideal.inertiaDeg'_eq_inertiaDeg v (w₀ : Ideal (𝓞 L)), Ideal.inertiaDeg'_algebraMap, hf1,
      mul_one, mul_one, IsGalois.card_aut_eq_finrank] at hid
    exact hid
  · intro w hw
    obtain ⟨-, hcw⟩ := hkey w hw
    rw [Ideal.absNorm_apply, Submodule.cardQuot_apply, hcw]

end P2mCycloSplit

open NumberField in
theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (m : ℕ) [NeZero m] [IsCyclotomicExtension {m} K L]
    (v : Ideal (𝓞 K)) [v.IsMaximal] (hcop : (Ideal.absNorm v).Coprime m)
    (h1 : (Ideal.absNorm v : ZMod m) = 1) :
    (v.primesOver (𝓞 L)).ncard = Module.finrank K L ∧
      ∀ w : Ideal (𝓞 L), w ∈ v.primesOver (𝓞 L) → Ideal.absNorm w = Ideal.absNorm v :=
  P2mCycloSplit.main m v hcop h1

end S_NumberField_ncard_primesOver_eq_finrank_of_isCyclotomicExtension_of_absNorm_modEq_one
end P2MW

-- merged from Theorems/Thm_NumberField_ncard_primesOver_eq_finrank_of_isCyclotomicExtension_of_absNorm_modEq_one.lean
section
attribute [-instance] Deep.NTSupply.instNormalRayClassSubgroup

set_option autoImplicit false

open NumberField

theorem NumberField.ncard_primesOver_eq_finrank_of_isCyclotomicExtension_of_absNorm_modEq_one
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (m : ℕ) [NeZero m] [IsCyclotomicExtension {m} K L]
    (v : Ideal (𝓞 K)) [v.IsMaximal] (hcop : (Ideal.absNorm v).Coprime m)
    (h1 : (Ideal.absNorm v : ZMod m) = 1) :
    (v.primesOver (𝓞 L)).ncard = Module.finrank K L ∧
      ∀ w : Ideal (𝓞 L), w ∈ v.primesOver (𝓞 L) → Ideal.absNorm w = Ideal.absNorm v := by p2m_exact_reverting @_root_.P2MW.S_NumberField_ncard_primesOver_eq_finrank_of_isCyclotomicExtension_of_absNorm_modEq_one.solution

end
