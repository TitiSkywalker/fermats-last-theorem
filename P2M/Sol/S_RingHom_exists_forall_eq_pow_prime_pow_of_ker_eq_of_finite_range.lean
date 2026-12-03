import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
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
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_RingHom_exists_forall_eq_pow_prime_pow_of_ker_eq_of_finite_range

set_option autoImplicit false

namespace AlignAux

theorem range_eq_rootSet {k L : Type} [Field k] [Fintype k] [Field L] (g : k →+* L) :
    Set.range g = {y : L | y ^ Fintype.card k = y} := by
  classical
  set q := Fintype.card k with hq

  have hsub : Set.range g ⊆ {y : L | y ^ q = y} := by
    rintro _ ⟨x, rfl⟩
    show g x ^ q = g x
    rw [← map_pow, FiniteField.pow_card]

  have hfinR : {y : L | y ^ q = y}.Finite := by
    have hne : (Polynomial.X ^ q - Polynomial.X : Polynomial L) ≠ 0 :=
      FiniteField.X_pow_card_sub_X_ne_zero L Fintype.one_lt_card
    refine (Polynomial.X ^ q - Polynomial.X : Polynomial L).rootSet_finite L |>.subset ?_
    intro y hy
    rw [Polynomial.mem_rootSet_of_ne hne]
    simp only [map_sub, map_pow, Polynomial.aeval_X]
    exact sub_eq_zero.mpr hy
  have hcardR : hfinR.toFinset.card ≤ q := by
    have hne : (Polynomial.X ^ q - Polynomial.X : Polynomial L) ≠ 0 :=
      FiniteField.X_pow_card_sub_X_ne_zero L Fintype.one_lt_card
    have h1 : hfinR.toFinset.card ≤ (Polynomial.X ^ q - Polynomial.X : Polynomial L).natDegree := by
      apply Polynomial.card_le_degree_of_subset_roots
      intro y hy
      have hy' : y ∈ hfinR.toFinset := hy
      rw [Set.Finite.mem_toFinset] at hy'
      rw [Polynomial.mem_roots hne, Polynomial.IsRoot, Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X]
      exact sub_eq_zero.mpr hy'
    have h2 : (Polynomial.X ^ q - Polynomial.X : Polynomial L).natDegree = q :=
      FiniteField.X_pow_card_sub_X_natDegree_eq L Fintype.one_lt_card
    omega
  have hcardIm : (Finset.univ.image g).card = q := by
    rw [Finset.card_image_of_injective _ g.injective, Finset.card_univ]
  have himsub : Finset.univ.image g ⊆ hfinR.toFinset := by
    intro y hy
    rw [Set.Finite.mem_toFinset]
    obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hy
    exact hsub ⟨x, rfl⟩
  have heq : Finset.univ.image g = hfinR.toFinset :=
    Finset.eq_of_subset_of_card_le himsub (by rw [hcardIm]; exact hcardR)
  apply Set.Subset.antisymm hsub
  intro y hy
  have : y ∈ hfinR.toFinset := (Set.Finite.mem_toFinset _).mpr hy
  rw [← heq, Finset.mem_image] at this
  obtain ⟨x, -, rfl⟩ := this
  exact ⟨x, rfl⟩

theorem exists_pow_of_two_embeddings {k L : Type} [Field k] [Fintype k] [Field L] (p : ℕ) [Fact p.Prime] [CharP k p]
    (g₁ g₂ : k →+* L) : ∃ j : ℕ, ∀ x : k, g₂ x = g₁ x ^ p ^ j := by
  classical

  have hrange : Set.range g₂ = Set.range g₁ := by rw [range_eq_rootSet, range_eq_rootSet]

  let e₁ : k ≃+* g₁.range := RingEquiv.ofBijective g₁.rangeRestrict
    ⟨fun x y h => g₁.injective (congrArg Subtype.val h), g₁.rangeRestrict_surjective⟩
  have hmem : ∀ x, g₂ x ∈ g₁.range := fun x => by
    have : g₂ x ∈ Set.range g₁ := hrange ▸ ⟨x, rfl⟩
    obtain ⟨y, hy⟩ := this
    exact ⟨y, hy⟩
  let g₂' : k →+* g₁.range := g₂.codRestrict g₁.range hmem
  let τ : k →+* k := e₁.symm.toRingHom.comp g₂'
  have hτ : ∀ x, g₁ (τ x) = g₂ x := by
    intro x
    have h1 : (e₁ (e₁.symm (g₂' x)) : L) = g₂' x := by rw [RingEquiv.apply_symm_apply]
    exact h1

  letI : Algebra (ZMod p) k := ZMod.algebra k p
  have hcomm : ∀ a : ZMod p, τ (algebraMap (ZMod p) k a) = algebraMap (ZMod p) k a := fun a =>
    RingHom.congr_fun (Subsingleton.elim (τ.comp (algebraMap (ZMod p) k)) (algebraMap (ZMod p) k)) a
  let τa : k →ₐ[ZMod p] k := { toRingHom := τ, commutes' := hcomm }
  obtain ⟨⟨n, hn⟩, hτn⟩ := (FiniteField.bijective_frobeniusAlgHom_pow (ZMod p) k).2 τa
  refine ⟨n, fun x => ?_⟩
  have hx : τ x = x ^ p ^ n := by
    have := congrArg (fun f : k →ₐ[ZMod p] k => f x) hτn
    simp only [AlgHom.coe_pow, FiniteField.coe_frobeniusAlgHom, pow_iterate, ZMod.card] at this
    exact this.symm
  rw [← hτ, hx, map_pow]

end AlignAux

theorem solution
    {T L : Type} [CommRing T] [Field L] (p : ℕ) [Fact p.Prime] [CharP L p]
    (f₁ f₂ : T →+* L) (hker : RingHom.ker f₁ = RingHom.ker f₂)
    (hfin : (Set.range f₁).Finite) :
    ∃ j : ℕ, ∀ t : T, f₂ t = f₁ t ^ p ^ j := by
  classical

  set I := RingHom.ker f₁ with hI
  haveI : I.IsPrime := RingHom.ker_isPrime f₁
  haveI : IsDomain (T ⧸ I) := Ideal.Quotient.isDomain I

  haveI : _root_.Finite (T ⧸ I) := by
    have e := RingHom.quotientKerEquivRange f₁
    haveI : _root_.Finite f₁.range := by
      have : (f₁.range : Set L).Finite := by rw [RingHom.coe_range]; exact hfin
      exact this.to_subtype
    exact _root_.Finite.of_equiv _ e.symm.toEquiv
  letI : Fintype (T ⧸ I) := Fintype.ofFinite _
  haveI : I.IsMaximal := Ideal.Quotient.maximal_of_isField I (Finite.isDomain_to_isField (T ⧸ I))
  letI : Field (T ⧸ I) := Ideal.Quotient.field I

  let g₁ : T ⧸ I →+* L := Ideal.Quotient.lift I f₁ (fun a ha => ha)
  let g₂ : T ⧸ I →+* L := Ideal.Quotient.lift I f₂ (fun a ha => by
    have : a ∈ RingHom.ker f₂ := hker ▸ ha
    exact this)
  haveI : CharP (T ⧸ I) p := (RingHom.charP_iff_charP g₁ p).mpr inferInstance
  obtain ⟨j, hj⟩ := AlignAux.exists_pow_of_two_embeddings p g₁ g₂
  refine ⟨j, fun t => ?_⟩
  have h1 : f₁ t = g₁ (Ideal.Quotient.mk I t) := (Ideal.Quotient.lift_mk I f₁ _).symm
  have h2 : f₂ t = g₂ (Ideal.Quotient.mk I t) := (Ideal.Quotient.lift_mk I f₂ _).symm
  rw [h1, h2, hj]

end S_RingHom_exists_forall_eq_pow_prime_pow_of_ker_eq_of_finite_range
end P2MW

-- merged from Theorems/Thm_RingHom_exists_forall_eq_pow_prime_pow_of_ker_eq_of_finite_range.lean
section
set_option autoImplicit false
theorem RingHom.exists_forall_eq_pow_prime_pow_of_ker_eq_of_finite_range
    {T L : Type} [CommRing T] [Field L] (p : ℕ) [Fact p.Prime] [CharP L p]
    (f₁ f₂ : T →+* L) (hker : RingHom.ker f₁ = RingHom.ker f₂)
    (hfin : (Set.range f₁).Finite) :
    ∃ j : ℕ, ∀ t : T, f₂ t = f₁ t ^ p ^ j := by p2m_exact_reverting @_root_.P2MW.S_RingHom_exists_forall_eq_pow_prime_pow_of_ker_eq_of_finite_range.solution

end
