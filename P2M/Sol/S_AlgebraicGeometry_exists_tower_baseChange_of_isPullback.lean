import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Pullbacks
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.AffineScheme
import Mathlib.AlgebraicGeometry.Gluing
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Cartesian.Over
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
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_tower_baseChange_of_isPullback

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    (𝒪 : Type u) [CommRing 𝒪] (π : 𝒪)
    (X : ℕ → Scheme.{u}) (xb : ∀ n : ℕ, X n ⟶ Spec (CommRingCat.of (𝒪 ⧸ Ideal.span {π ^ (n + 1)})))
    (xt : ∀ n : ℕ, X n ⟶ X (n + 1))
    (hcart : ∀ n : ℕ, IsPullback (xt n) (xb n) (xb (n + 1))
      (Spec.map (CommRingCat.ofHom (Ideal.Quotient.factor (Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow π (Nat.le_succ (n + 1))))))))
    (G : Type u) [Group G] (a : ∀ n : ℕ, G →* Aut (X n))
    (ha_over : ∀ (n : ℕ) (g : G), (a n g).hom ≫ xb n = xb n)
    (ha_xt : ∀ (n : ℕ) (g : G), (a n g).hom ≫ xt n = xt n ≫ (a (n + 1) g).hom)
    (S : Type u) [CommRing S] [Algebra 𝒪 S] :
    ∃ (X' : ℕ → Scheme.{u}) (xb' : ∀ n : ℕ, X' n ⟶ Spec (CommRingCat.of (S ⧸ Ideal.span {(algebraMap 𝒪 S π) ^ (n + 1)})))
      (xt' : ∀ n : ℕ, X' n ⟶ X' (n + 1)) (a' : ∀ n : ℕ, G →* Aut (X' n)) (q : ∀ n : ℕ, X' n ⟶ X n),
      (∀ n : ℕ, IsPullback (q n) (xb' n) (xb n)
        (Spec.map (CommRingCat.ofHom (Ideal.quotientMap (Ideal.span {(algebraMap 𝒪 S π) ^ (n + 1)}) (algebraMap 𝒪 S)
          (by rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, Ideal.mem_comap, map_pow]; exact Ideal.subset_span rfl))))) ∧
      (∀ n : ℕ, IsPullback (xt' n) (xb' n) (xb' (n + 1))
        (Spec.map (CommRingCat.ofHom (Ideal.Quotient.factor
          (Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow (algebraMap 𝒪 S π) (Nat.le_succ (n + 1)))))))) ∧
      (∀ n : ℕ, xt' n ≫ q (n + 1) = q n ≫ xt n) ∧
      (∀ (n : ℕ) (g : G), (a' n g).hom ≫ q n = q n ≫ (a n g).hom) ∧
      (∀ (n : ℕ) (g : G), (a' n g).hom ≫ xb' n = xb' n) ∧
      (∀ (n : ℕ) (g : G), (a' n g).hom ≫ xt' n = xt' n ≫ (a' (n + 1) g).hom) := by

  let fS : ∀ n : ℕ, Spec (CommRingCat.of (S ⧸ Ideal.span {(algebraMap 𝒪 S π) ^ (n + 1)})) ⟶
      Spec (CommRingCat.of (𝒪 ⧸ Ideal.span {π ^ (n + 1)})) := fun n =>
    Spec.map (CommRingCat.ofHom (Ideal.quotientMap (Ideal.span {(algebraMap 𝒪 S π) ^ (n + 1)}) (algebraMap 𝒪 S)
      (by rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, Ideal.mem_comap, map_pow]; exact Ideal.subset_span rfl)))
  let tO : ∀ n : ℕ, Spec (CommRingCat.of (𝒪 ⧸ Ideal.span {π ^ (n + 1)})) ⟶ Spec (CommRingCat.of (𝒪 ⧸ Ideal.span {π ^ (n + 1 + 1)})) :=
    fun n => Spec.map (CommRingCat.ofHom (Ideal.Quotient.factor
      (Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow π (Nat.le_succ (n + 1))))))
  let tS : ∀ n : ℕ, Spec (CommRingCat.of (S ⧸ Ideal.span {(algebraMap 𝒪 S π) ^ (n + 1)})) ⟶
      Spec (CommRingCat.of (S ⧸ Ideal.span {(algebraMap 𝒪 S π) ^ (n + 1 + 1)})) :=
    fun n => Spec.map (CommRingCat.ofHom (Ideal.Quotient.factor
      (Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow (algebraMap 𝒪 S π) (Nat.le_succ (n + 1))))))
  have hsq : ∀ n : ℕ, fS n ≫ tO n = tS n ≫ fS (n + 1) := by
    intro n
    simp only [fS, tO, tS, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
    congr 2
    apply Ideal.Quotient.ringHom_ext
    ext r
    rfl

  let X' : ℕ → Scheme.{u} := fun n => pullback (xb n) (fS n)
  let q : ∀ n : ℕ, X' n ⟶ X n := fun n => pullback.fst (xb n) (fS n)
  let xb' : ∀ n : ℕ, X' n ⟶ Spec (CommRingCat.of (S ⧸ Ideal.span {(algebraMap 𝒪 S π) ^ (n + 1)})) :=
    fun n => pullback.snd (xb n) (fS n)
  have hq : ∀ n : ℕ, IsPullback (q n) (xb' n) (xb n) (fS n) := fun n => IsPullback.of_hasPullback _ _

  have wxt : ∀ n : ℕ, (q n ≫ xt n) ≫ xb (n + 1) = (xb' n ≫ tS n) ≫ fS (n + 1) := by
    intro n
    rw [Category.assoc, (hcart n).w, ← Category.assoc, pullback.condition, Category.assoc, hsq, Category.assoc]
  let xt' : ∀ n : ℕ, X' n ⟶ X' (n + 1) := fun n => pullback.lift (q n ≫ xt n) (xb' n ≫ tS n) (wxt n)
  have hq_xt : ∀ n : ℕ, xt' n ≫ q (n + 1) = q n ≫ xt n := fun n => pullback.lift_fst _ _ _
  have hxt'_snd : ∀ n : ℕ, xt' n ≫ xb' (n + 1) = xb' n ≫ tS n := fun n => pullback.lift_snd _ _ _
  have hcart' : ∀ n : ℕ, IsPullback (xt' n) (xb' n) (xb' (n + 1)) (tS n) := by
    intro n
    have big : IsPullback (q n ≫ xt n) (xb' n) (xb (n + 1)) (fS n ≫ tO n) := (hq n).paste_horiz (hcart n)
    rw [← hq_xt n, hsq n] at big
    exact big.of_right (hxt'_snd n) (hq (n + 1))

  have wa : ∀ (n : ℕ) (g : G), (q n ≫ (a n g).hom) ≫ xb n = xb' n ≫ fS n := by
    intro n g
    rw [Category.assoc, ha_over, pullback.condition]
  let ah : ∀ n : ℕ, G → (X' n ⟶ X' n) := fun n g => pullback.lift (q n ≫ (a n g).hom) (xb' n) (wa n g)
  have ah_fst : ∀ (n : ℕ) (g : G), ah n g ≫ q n = q n ≫ (a n g).hom := fun n g => pullback.lift_fst _ _ _
  have ah_snd : ∀ (n : ℕ) (g : G), ah n g ≫ xb' n = xb' n := fun n g => pullback.lift_snd _ _ _
  have ah_one : ∀ n : ℕ, ah n 1 = 𝟙 _ := by
    intro n
    apply pullback.hom_ext
    · rw [ah_fst, map_one, Category.id_comp]; exact Category.comp_id _
    · rw [ah_snd, Category.id_comp]
  have ah_mul : ∀ (n : ℕ) (g h : G), ah n (g * h) = ah n h ≫ ah n g := by
    intro n g h
    apply pullback.hom_ext
    · rw [ah_fst, Category.assoc, ah_fst, ← Category.assoc, ah_fst, Category.assoc, map_mul]
      rfl
    · rw [ah_snd, Category.assoc, ah_snd, ah_snd]
  let aiso : ∀ n : ℕ, G → Aut (X' n) := fun n g =>
    { hom := ah n g, inv := ah n g⁻¹,
      hom_inv_id := by rw [← ah_mul, inv_mul_cancel, ah_one],
      inv_hom_id := by rw [← ah_mul, mul_inv_cancel, ah_one] }
  let a' : ∀ n : ℕ, G →* Aut (X' n) := fun n =>
    { toFun := aiso n,
      map_one' := by
        apply Iso.ext
        exact ah_one n,
      map_mul' := fun g h => by
        apply Iso.ext
        exact ah_mul n g h }
  have ha'hom : ∀ (n : ℕ) (g : G), (a' n g).hom = ah n g := fun n g => rfl
  refine ⟨X', xb', xt', a', q, hq, hcart', hq_xt, ?_, ?_, ?_⟩
  · intro n g; rw [ha'hom]; exact ah_fst n g
  · intro n g; rw [ha'hom]; exact ah_snd n g
  · intro n g
    rw [ha'hom, ha'hom]
    apply pullback.hom_ext
    · have e1 : (ah n g ≫ xt' n) ≫ q (n + 1) = q n ≫ xt n ≫ (a (n + 1) g).hom := by
        rw [Category.assoc, hq_xt, ← Category.assoc, ah_fst, Category.assoc, ha_xt]
      have e2 : (xt' n ≫ ah (n + 1) g) ≫ q (n + 1) = q n ≫ xt n ≫ (a (n + 1) g).hom := by
        rw [Category.assoc, ah_fst, ← Category.assoc, hq_xt, Category.assoc]
      exact e1.trans e2.symm
    · have e1 : (ah n g ≫ xt' n) ≫ xb' (n + 1) = xb' n ≫ tS n := by
        rw [Category.assoc, hxt'_snd, ← Category.assoc, ah_snd]
      have e2 : (xt' n ≫ ah (n + 1) g) ≫ xb' (n + 1) = xb' n ≫ tS n := by
        rw [Category.assoc, ah_snd, hxt'_snd]
      exact e1.trans e2.symm

end S_AlgebraicGeometry_exists_tower_baseChange_of_isPullback
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_tower_baseChange_of_isPullback.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.exists_tower_baseChange_of_isPullback
    (𝒪 : Type u) [CommRing 𝒪] (π : 𝒪)
    (X : ℕ → Scheme.{u}) (xb : ∀ n : ℕ, X n ⟶ Spec (CommRingCat.of (𝒪 ⧸ Ideal.span {π ^ (n + 1)})))
    (xt : ∀ n : ℕ, X n ⟶ X (n + 1))
    (hcart : ∀ n : ℕ, IsPullback (xt n) (xb n) (xb (n + 1))
      (Spec.map (CommRingCat.ofHom (Ideal.Quotient.factor (Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow π (Nat.le_succ (n + 1))))))))
    (G : Type u) [Group G] (a : ∀ n : ℕ, G →* Aut (X n))
    (ha_over : ∀ (n : ℕ) (g : G), (a n g).hom ≫ xb n = xb n)
    (ha_xt : ∀ (n : ℕ) (g : G), (a n g).hom ≫ xt n = xt n ≫ (a (n + 1) g).hom)
    (S : Type u) [CommRing S] [Algebra 𝒪 S] :
    ∃ (X' : ℕ → Scheme.{u}) (xb' : ∀ n : ℕ, X' n ⟶ Spec (CommRingCat.of (S ⧸ Ideal.span {(algebraMap 𝒪 S π) ^ (n + 1)})))
      (xt' : ∀ n : ℕ, X' n ⟶ X' (n + 1)) (a' : ∀ n : ℕ, G →* Aut (X' n)) (q : ∀ n : ℕ, X' n ⟶ X n),
      (∀ n : ℕ, IsPullback (q n) (xb' n) (xb n)
        (Spec.map (CommRingCat.ofHom (Ideal.quotientMap (Ideal.span {(algebraMap 𝒪 S π) ^ (n + 1)}) (algebraMap 𝒪 S)
          (by rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, Ideal.mem_comap, map_pow]; exact Ideal.subset_span rfl))))) ∧
      (∀ n : ℕ, IsPullback (xt' n) (xb' n) (xb' (n + 1))
        (Spec.map (CommRingCat.ofHom (Ideal.Quotient.factor
          (Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow (algebraMap 𝒪 S π) (Nat.le_succ (n + 1)))))))) ∧
      (∀ n : ℕ, xt' n ≫ q (n + 1) = q n ≫ xt n) ∧
      (∀ (n : ℕ) (g : G), (a' n g).hom ≫ q n = q n ≫ (a n g).hom) ∧
      (∀ (n : ℕ) (g : G), (a' n g).hom ≫ xb' n = xb' n) ∧
      (∀ (n : ℕ) (g : G), (a' n g).hom ≫ xt' n = xt' n ≫ (a' (n + 1) g).hom) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_tower_baseChange_of_isPullback.solution

end
