import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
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
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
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

namespace P2MW.S_CerednikDrinfeld_exists_forall_apply_eq_apply_frobenius_zpow_of_fixed

set_option autoImplicit false

namespace CrossLegFix

theorem finiteField_hom_eq_frob_pow {F k : Type} [Field F] [Finite F] [Field k] (p : ℕ) [Fact p.Prime] [CharP F p] [CharP k p]
    (σ τ : F →+* k) : ∃ j : ℕ, ∀ x : F, τ x = σ x ^ p ^ j := by
  letI : Algebra (ZMod p) F := ZMod.algebra F p
  letI : Algebra (ZMod p) k := ZMod.algebra k p
  have lift : ∀ f : F →+* k, ∃ f' : F →ₐ[ZMod p] k, ∀ x, f' x = f x := fun f =>
    ⟨{ toRingHom := f, commutes' := fun a => by
        have h := RingHom.ext_zmod (f.comp (algebraMap (ZMod p) F)) (algebraMap (ZMod p) k)
        exact RingHom.congr_fun h a }, fun _ => rfl⟩
  obtain ⟨σ', hσ'⟩ := lift σ
  obtain ⟨τ', hτ'⟩ := lift τ
  haveI : Module.Finite (ZMod p) F := Module.Finite.of_finite
  have hbij := FiniteField.bijective_frobeniusAlgHom_pow (ZMod p) F
  have hinj : Function.Injective
      (fun m : Fin (Module.finrank (ZMod p) F) => σ'.comp (FiniteField.frobeniusAlgHom (ZMod p) F ^ (m : ℕ))) := by
    intro i j h
    apply hbij.1
    apply AlgHom.ext
    intro x
    have := congrArg (fun g : F →ₐ[ZMod p] k => g x) h
    simp only [AlgHom.comp_apply] at this
    exact (σ' : F →+* k).injective this
  have hcard : Nat.card (F →ₐ[ZMod p] k) ≤ Nat.card (Fin (Module.finrank (ZMod p) F)) := by
    rw [Nat.card_eq_fintype_card (α := Fin _), Fintype.card_fin]
    exact card_algHom_le_finrank (ZMod p) F k
  obtain ⟨m, hm⟩ := (hinj.bijective_of_nat_card_le hcard).2 τ'
  refine ⟨(m : ℕ), fun x => ?_⟩
  have := congrArg (fun g : F →ₐ[ZMod p] k => g x) hm
  simp only [AlgHom.comp_apply, AlgHom.coe_pow, FiniteField.coe_frobeniusAlgHom, pow_iterate, ZMod.card] at this
  rw [← hτ', ← this, ← hσ', map_pow]

end CrossLegFix

open CrossLegFix in
theorem solution
    {r : ℕ} [Fact r.Prime]
    (𝒪 : Type) [CommRing 𝒪] [IsDomain 𝒪] [CharZero 𝒪] (π : 𝒪) (hπ : Irreducible π)
    (hres : Nat.card (𝒪 ⧸ Ideal.span {π}) = r) (hunr : Ideal.span {((r : ℕ) : 𝒪)} = Ideal.span {π})
    (Onr : Type) [CommRing Onr] [IsDomain Onr] [CharZero Onr] [Algebra 𝒪 Onr] (Fr : Onr ≃ₐ[𝒪] Onr)
    (hOnr_complete : IsAdicComplete (Ideal.span {algebraMap 𝒪 Onr π}) Onr)
    (hOnr_max : (Ideal.span {algebraMap 𝒪 Onr π}).IsMaximal)
    (hOnr_alg : ∀ x : Onr, ∃ p : Polynomial 𝒪, p.Monic ∧ Polynomial.aeval x p ∈ Ideal.span {algebraMap 𝒪 Onr π})
    (hOnr_closed : ∀ p : Polynomial Onr, p.Monic → 0 < p.natDegree → ∃ x : Onr, Polynomial.eval x p ∈ Ideal.span {algebraMap 𝒪 Onr π})
    (hFr : ∀ x : Onr, Fr x - x ^ r ∈ Ideal.span {algebraMap 𝒪 Onr π})
    (k : Type) [Field k] [Algebra 𝒪 k] (hk : IsNilpotent (algebraMap 𝒪 k π))
    (ψ ψ' : Onr →ₐ[𝒪] k) (d : ℤ) (hd : d ≠ 0) :
    ∃ j : ℤ, ∀ y : Onr, (Fr ^ d) y = y → ψ' y = ψ ((Fr ^ j) y) := by
  classical

  have hπk : algebraMap 𝒪 k π = 0 := hk.eq_zero
  have hrk : ((r : ℕ) : k) = 0 := by
    have hmem : ((r : ℕ) : 𝒪) ∈ Ideal.span {π} := hunr ▸ Ideal.mem_span_singleton_self _
    obtain ⟨c, hc⟩ := Ideal.mem_span_singleton'.mp hmem
    rw [← map_natCast (algebraMap 𝒪 k), ← hc, map_mul, hπk, mul_zero]
  haveI : CharP k r := (CharP.charP_iff_prime_eq_zero (Fact.out : r.Prime)).mpr hrk

  have hkill : ∀ (φ : Onr →ₐ[𝒪] k) (y : Onr), y ∈ Ideal.span {algebraMap 𝒪 Onr π} → φ y = 0 := by
    intro φ y hy
    obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.mp hy
    rw [map_mul, AlgHom.commutes, hπk, mul_zero]
  have hfrob : ∀ (φ : Onr →ₐ[𝒪] k) (y : Onr), φ (Fr y) = φ y ^ r := by
    intro φ y
    have := hkill φ _ (hFr y)
    rwa [map_sub, map_pow, sub_eq_zero] at this
  have hfrobn : ∀ (φ : Onr →ₐ[𝒪] k) (n : ℕ) (y : Onr), φ ((Fr ^ n) y) = φ y ^ r ^ n := by
    intro φ n
    induction n with
    | zero => intro y; simp
    | succ n ih => intro y; rw [pow_succ', AlgEquiv.mul_apply, hfrob, ih, ← pow_mul, ← pow_succ]

  have hker : ∀ (φ φ' : Onr →ₐ[𝒪] k) (y : Onr), φ y = 0 → φ' y = 0 := by
    intro φ φ' y hy
    by_cases hmem : y ∈ Ideal.span {algebraMap 𝒪 Onr π}
    · exact hkill φ' y hmem
    · exfalso
      obtain ⟨z, w, hw, hzw⟩ := hOnr_max.exists_inv hmem
      have h1 := hkill φ w hw
      have h2 := congrArg φ hzw
      rw [map_add, map_mul, hy, h1, map_one] at h2
      simp at h2

  obtain ⟨n, hn0, hfixn⟩ : ∃ n : ℕ, 0 < n ∧ ∀ y : Onr, (Fr ^ d) y = y → (Fr ^ n) y = y := by
    refine ⟨d.natAbs, Int.natAbs_pos.mpr hd, fun y hy => ?_⟩
    rcases Int.natAbs_eq d with h | h
    · have e : (Fr ^ d) = Fr ^ d.natAbs := by
        conv_lhs => rw [h]
        rw [zpow_natCast]
      rw [← e]; exact hy
    · have e : (Fr ^ d) = (Fr ^ d.natAbs)⁻¹ := by
        conv_lhs => rw [h]
        rw [zpow_neg, zpow_natCast]
      rw [e] at hy
      have := congrArg (Fr ^ d.natAbs) hy
      rw [← AlgEquiv.mul_apply, mul_inv_cancel, AlgEquiv.one_apply] at this
      exact this.symm
  let A : Subalgebra 𝒪 Onr := AlgHom.equalizer ((Fr ^ d : Onr ≃ₐ[𝒪] Onr) : Onr →ₐ[𝒪] Onr) (AlgHom.id 𝒪 Onr)
  have hA : ∀ y : Onr, y ∈ A ↔ (Fr ^ d) y = y := fun y => Iff.rfl
  let σ : ↥A →+* k := (ψ : Onr →+* k).comp (A.val : ↥A →+* Onr)
  let τ : ↥A →+* k := (ψ' : Onr →+* k).comp (A.val : ↥A →+* Onr)
  have hσ : ∀ a : ↥A, σ a = ψ (a : Onr) := fun _ => rfl
  have hτ : ∀ a : ↥A, τ a = ψ' (a : Onr) := fun _ => rfl

  let I : Ideal ↥A := RingHom.ker σ
  have hIτ : ∀ a : ↥A, a ∈ I → τ a = 0 := fun a ha => by
    rw [hτ]; exact hker ψ ψ' a (by rw [← hσ]; exact ha)
  have hroot : ∀ a : ↥A, σ a ^ r ^ n = σ a := by
    intro a
    rw [hσ, ← hfrobn ψ n, hfixn a.1 ((hA a.1).mp a.2)]
  haveI hIprime : I.IsPrime := RingHom.ker_isPrime σ
  have hlift_inj : Function.Injective (Ideal.Quotient.lift I σ (fun a ha => ha)) := by
    rw [RingHom.injective_iff_ker_eq_bot, RingHom.ker_eq_bot_iff_eq_zero]
    intro x hx
    obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective x
    rw [Ideal.Quotient.lift_mk] at hx
    exact Ideal.Quotient.eq_zero_iff_mem.mpr hx
  haveI hfinQ : Finite (↥A ⧸ I) := by
    let S : Set k := {x : k | x ^ r ^ n = x}
    have hSfin : S.Finite := by
      have h1 : 1 < r ^ n := Nat.one_lt_pow hn0.ne' (Fact.out : r.Prime).one_lt
      have hne : (Polynomial.X ^ (r ^ n) - Polynomial.X : Polynomial k) ≠ 0 :=
        FiniteField.X_pow_card_sub_X_ne_zero k h1
      refine ((Polynomial.X ^ (r ^ n) - Polynomial.X : Polynomial k).roots.toFinset.finite_toSet).subset ?_
      intro x hx
      have hx' : x ^ r ^ n = x := hx
      simp only [Finset.mem_coe, Multiset.mem_toFinset, Polynomial.mem_roots hne, Polynomial.IsRoot,
        Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X, hx', sub_self]
    haveI : Finite ↥S := hSfin.to_subtype
    refine Finite.of_injective (fun x : ↥A ⧸ I => (⟨Ideal.Quotient.lift I σ (fun a ha => ha) x, ?_⟩ : ↥S)) ?_
    · obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective x
      show Ideal.Quotient.lift I σ _ (Ideal.Quotient.mk I a) ∈ S
      rw [Ideal.Quotient.lift_mk]; exact hroot a
    · intro x y hxy
      exact hlift_inj (congrArg Subtype.val hxy)
  haveI : IsDomain (↥A ⧸ I) := Ideal.Quotient.isDomain I
  haveI hImax : I.IsMaximal := Ideal.Quotient.maximal_of_isField I (Finite.isField_of_domain (↥A ⧸ I))
  letI : Field (↥A ⧸ I) := Ideal.Quotient.field I
  let σbar : ↥A ⧸ I →+* k := Ideal.Quotient.lift I σ (fun a ha => ha)
  let τbar : ↥A ⧸ I →+* k := Ideal.Quotient.lift I τ hIτ
  haveI : CharP (↥A ⧸ I) r := by
    apply (CharP.charP_iff_prime_eq_zero (Fact.out : r.Prime)).mpr
    apply hlift_inj
    rw [map_natCast, map_zero, hrk]

  obtain ⟨j, hj⟩ := finiteField_hom_eq_frob_pow r σbar τbar
  refine ⟨(j : ℤ), fun y hy => ?_⟩
  have := hj (Ideal.Quotient.mk I ⟨y, (hA y).mpr hy⟩)
  rw [show τbar (Ideal.Quotient.mk I ⟨y, (hA y).mpr hy⟩) = ψ' y from Ideal.Quotient.lift_mk I τ hIτ,
    show σbar (Ideal.Quotient.mk I ⟨y, (hA y).mpr hy⟩) = ψ y from Ideal.Quotient.lift_mk I σ _] at this
  rw [this, zpow_natCast, hfrobn]

end S_CerednikDrinfeld_exists_forall_apply_eq_apply_frobenius_zpow_of_fixed
end P2MW

-- merged from Theorems/Thm_CerednikDrinfeld_exists_forall_apply_eq_apply_frobenius_zpow_of_fixed.lean
section
set_option autoImplicit false

theorem CerednikDrinfeld.exists_forall_apply_eq_apply_frobenius_zpow_of_fixed
    {r : ℕ} [Fact r.Prime]
    (𝒪 : Type) [CommRing 𝒪] [IsDomain 𝒪] [CharZero 𝒪] (π : 𝒪) (hπ : Irreducible π)
    (hres : Nat.card (𝒪 ⧸ Ideal.span {π}) = r) (hunr : Ideal.span {((r : ℕ) : 𝒪)} = Ideal.span {π})
    (Onr : Type) [CommRing Onr] [IsDomain Onr] [CharZero Onr] [Algebra 𝒪 Onr] (Fr : Onr ≃ₐ[𝒪] Onr)
    (hOnr_complete : IsAdicComplete (Ideal.span {algebraMap 𝒪 Onr π}) Onr)
    (hOnr_max : (Ideal.span {algebraMap 𝒪 Onr π}).IsMaximal)
    (hOnr_alg : ∀ x : Onr, ∃ p : Polynomial 𝒪, p.Monic ∧ Polynomial.aeval x p ∈ Ideal.span {algebraMap 𝒪 Onr π})
    (hOnr_closed : ∀ p : Polynomial Onr, p.Monic → 0 < p.natDegree → ∃ x : Onr, Polynomial.eval x p ∈ Ideal.span {algebraMap 𝒪 Onr π})
    (hFr : ∀ x : Onr, Fr x - x ^ r ∈ Ideal.span {algebraMap 𝒪 Onr π})
    (k : Type) [Field k] [Algebra 𝒪 k] (hk : IsNilpotent (algebraMap 𝒪 k π))
    (ψ ψ' : Onr →ₐ[𝒪] k) (d : ℤ) (hd : d ≠ 0) :
    ∃ j : ℤ, ∀ y : Onr, (Fr ^ d) y = y → ψ' y = ψ ((Fr ^ j) y) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_exists_forall_apply_eq_apply_frobenius_zpow_of_fixed.solution

end
