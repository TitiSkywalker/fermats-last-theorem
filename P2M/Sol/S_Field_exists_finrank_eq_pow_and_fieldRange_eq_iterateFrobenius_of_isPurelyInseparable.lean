import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.FieldTheory.Relrank
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.GradedAlgebra.Noetherian
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Field_exists_finrank_eq_pow_and_fieldRange_eq_iterateFrobenius_of_isPurelyInseparable

namespace W8OChildA

variable {E : Type*} [Field E] (p : ℕ) [Fact p.Prime] [CharP E p]

noncomputable def En (n : ℕ) : Subfield E := Subfield.map (iterateFrobenius E p n) ⊤

lemma En_zero : En p 0 = (⊤ : Subfield E) := by
  ext x
  simp only [En, iterateFrobenius_zero, Subfield.mem_map, RingHom.id_apply, Subfield.mem_top,
    true_and, exists_eq]

lemma En_succ (n : ℕ) :
    En p (n + 1) = Subfield.map (frobenius E p) (En p n) := by
  rw [En, En, Subfield.map_map, ← iterateFrobenius_one, ← iterateFrobenius_add, Nat.add_comm]

lemma En_one : En p 1 = (frobenius E p).fieldRange := by
  rw [En, iterateFrobenius_one, RingHom.fieldRange_eq_map]

lemma map_frobenius_le (S : Subfield E) :
    Subfield.map (frobenius E p) S ≤ S := by
  rintro _ ⟨x, hx, rfl⟩
  rw [frobenius_def]
  exact pow_mem hx p

lemma En_exponent_le (S : Subfield E) [IsPurelyInseparable S E]
    [FiniteDimensional S E] :
    En p (IsPurelyInseparable.exponent S E) ≤ S := by
  rintro _ ⟨x, -, rfl⟩
  rw [iterateFrobenius_def]
  obtain ⟨y, hy⟩ := RingHom.mem_range.1 (IsPurelyInseparable.exponent_def' S p x)
  rw [← hy]
  exact y.2

lemma le_En_one (hp : Module.finrank (frobenius E p).fieldRange E = p)
    (S : Subfield E) [IsPurelyInseparable S E] [FiniteDimensional S E] (hS : S ≠ ⊤) :
    S ≤ En p 1 := by
  have hprime : p.Prime := Fact.out
  have hE1top : (En (E := E) p 1).relfinrank ⊤ = p := by
    rw [Subfield.relfinrank_top_right, En_one]; exact hp
  have hmul := Subfield.relfinrank_mul_relfinrank
    (le_sup_left : En p 1 ≤ En p 1 ⊔ S) (le_top : En p 1 ⊔ S ≤ ⊤)
  rw [hE1top] at hmul
  have hdvd : (En p 1 ⊔ S).relfinrank ⊤ ∣ p := Dvd.intro_left _ hmul
  rcases (Nat.dvd_prime hprime).1 hdvd with h1 | h2
  ·
    exfalso
    have htop : (⊤ : Subfield E) ≤ En p 1 ⊔ S := Subfield.relfinrank_eq_one_iff.1 h1
    have key : ∀ n : ℕ, (⊤ : Subfield E) ≤ En p n ⊔ S := by
      intro n
      induction n with
      | zero => rw [En_zero]; exact le_sup_left
      | succ n ih =>
        have hmono : Subfield.map (frobenius E p) ⊤ ≤
            Subfield.map (frobenius E p) (En p n ⊔ S) :=
          (Subfield.gc_map_comap (frobenius E p)).monotone_l ih
        rw [Subfield.map_sup, ← En_succ] at hmono
        have hE1 : En p 1 ≤ En p (n + 1) ⊔ S := by
          rw [En_one, RingHom.fieldRange_eq_map]
          exact hmono.trans (sup_le_sup_left (map_frobenius_le p S) _)
        exact htop.trans (sup_le hE1 le_sup_right)
    have hle : (⊤ : Subfield E) ≤ S :=
      (key (IsPurelyInseparable.exponent S E)).trans (sup_le (En_exponent_le p S) le_rfl)
    exact hS (top_le_iff.1 hle)
  · rw [h2] at hmul
    have h1 : (En p 1).relfinrank (En p 1 ⊔ S) = 1 := by
      have : (En p 1).relfinrank (En p 1 ⊔ S) * p = 1 * p := by rw [hmul, one_mul]
      exact Nat.eq_of_mul_eq_mul_right hprime.pos this
    exact le_sup_right.trans (Subfield.relfinrank_eq_one_iff.1 h1)

theorem core (hp : Module.finrank (frobenius E p).fieldRange E = p) :
    ∀ (d : ℕ) (S : Subfield E), IsPurelyInseparable S E → FiniteDimensional S E →
      Module.finrank S E = d → ∃ r : ℕ, d = p ^ r ∧ S = En p r := by
  have hprime : p.Prime := Fact.out
  intro d
  induction d using Nat.strong_induction_on with
  | _ d ih =>
  intro S hPI hFD hd
  by_cases hS : S = ⊤
  · subst hS
    refine ⟨0, ?_, (En_zero p).symm⟩
    rw [← hd, pow_zero, ← Subfield.relfinrank_top_right, Subfield.relfinrank_self]
  · have hle : S ≤ En p 1 := le_En_one p hp S hS
    obtain ⟨S₁, hS₁⟩ : ∃ S₁ : Subfield E, S₁ = Subfield.comap (frobenius E p) S := ⟨_, rfl⟩
    have hmap : Subfield.map (frobenius E p) S₁ = S := by
      rw [hS₁]
      apply Subfield.map_comap_eq_self
      rw [← En_one]; exact hle

    have hrel : Module.finrank S E = Module.finrank S₁ E * p := by
      rw [← Subfield.relfinrank_top_right, ← Subfield.relfinrank_top_right,
        ← Subfield.relfinrank_mul_relfinrank hle le_top]
      congr 1
      · rw [En, iterateFrobenius_one, ← hmap, Subfield.relfinrank_map_map]
      · rw [Subfield.relfinrank_top_right, En_one]; exact hp
    have hpos : 0 < Module.finrank S E := Module.finrank_pos
    have hpos₁ : 0 < Module.finrank S₁ E := by
      rcases Nat.eq_zero_or_pos (Module.finrank S₁ E) with h | h
      · rw [h, zero_mul] at hrel; omega
      · exact h
    haveI : FiniteDimensional S₁ E := Module.finite_of_finrank_pos hpos₁
    haveI : IsPurelyInseparable S₁ E := by
      rw [isPurelyInseparable_iff_pow_mem S₁ p]
      intro x
      obtain ⟨n, hn⟩ := IsPurelyInseparable.pow_mem S p x
      obtain ⟨y, hy⟩ := RingHom.mem_range.1 hn
      have hmem : x ^ p ^ (n + 1) ∈ S₁ := by
        rw [hS₁, Subfield.mem_comap, frobenius_def, pow_succ, pow_mul, ← hy]
        exact pow_mem (pow_mem y.2 _) _
      exact ⟨n + 1, RingHom.mem_range.2 ⟨⟨_, hmem⟩, rfl⟩⟩
    have hlt : Module.finrank S₁ E < d := by
      rw [← hd, hrel]
      have := (Nat.mul_lt_mul_left hpos₁).2 hprime.one_lt
      rwa [mul_one] at this
    obtain ⟨r, hr, hS₁r⟩ := ih _ hlt S₁ ‹_› ‹_› rfl
    refine ⟨r + 1, ?_, ?_⟩
    · rw [← hd, hrel, hr, pow_succ]
    · rw [← hmap, hS₁r, En_succ]

theorem main {M E : Type*} [Field M] [Field E] [Algebra M E] [FiniteDimensional M E]
    [IsPurelyInseparable M E] (p : ℕ) [Fact p.Prime] [CharP E p]
    (hp : Module.finrank (frobenius E p).fieldRange E = p) :
    ∃ r : ℕ, Module.finrank M E = p ^ r ∧
      (algebraMap M E).fieldRange = (iterateFrobenius E p r).fieldRange := by
  haveI : CharP M p := (Algebra.charP_iff M E p).2 inferInstance
  have hfr : Module.finrank M E = Module.finrank (algebraMap M E).fieldRange E := by
    refine Algebra.finrank_eq_of_equiv_equiv
      (RingHom.rangeRestrictFieldEquiv (algebraMap M E)) (RingEquiv.refl E) ?_
    ext x; rfl
  haveI : FiniteDimensional (algebraMap M E).fieldRange E :=
    Module.finite_of_finrank_pos (hfr ▸ Module.finrank_pos)
  haveI : IsPurelyInseparable (algebraMap M E).fieldRange E := by
    rw [isPurelyInseparable_iff_pow_mem (algebraMap M E).fieldRange p]
    intro x
    obtain ⟨n, hn⟩ := IsPurelyInseparable.pow_mem M p x
    obtain ⟨y, hy⟩ := RingHom.mem_range.1 hn
    exact ⟨n, RingHom.mem_range.2 ⟨⟨x ^ p ^ n, RingHom.mem_fieldRange.2 ⟨y, hy⟩⟩, rfl⟩⟩
  obtain ⟨r, hr, hR⟩ := core p hp _ (algebraMap M E).fieldRange ‹_› ‹_› rfl
  exact ⟨r, hfr.trans hr, hR.trans (by rw [En, RingHom.fieldRange_eq_map])⟩

end W8OChildA

theorem solution
    {M E : Type*} [Field M] [Field E] [Algebra M E] [FiniteDimensional M E]
    [IsPurelyInseparable M E] (p : ℕ) [Fact p.Prime] [CharP E p]
    (hp : Module.finrank (frobenius E p).fieldRange E = p) :
    ∃ r : ℕ, Module.finrank M E = p ^ r ∧
      (algebraMap M E).fieldRange = (iterateFrobenius E p r).fieldRange :=
  W8OChildA.main p hp

end S_Field_exists_finrank_eq_pow_and_fieldRange_eq_iterateFrobenius_of_isPurelyInseparable
end P2MW

-- merged from Theorems/Thm_Field_exists_finrank_eq_pow_and_fieldRange_eq_iterateFrobenius_of_isPurelyInseparable.lean
section
theorem Field.exists_finrank_eq_pow_and_fieldRange_eq_iterateFrobenius_of_isPurelyInseparable
    {M E : Type*} [Field M] [Field E] [Algebra M E] [FiniteDimensional M E]
    [IsPurelyInseparable M E] (p : ℕ) [Fact p.Prime] [CharP E p]
    (hp : Module.finrank (frobenius E p).fieldRange E = p) :
    ∃ r : ℕ, Module.finrank M E = p ^ r ∧
      (algebraMap M E).fieldRange = (iterateFrobenius E p r).fieldRange := by p2m_exact_reverting @_root_.P2MW.S_Field_exists_finrank_eq_pow_and_fieldRange_eq_iterateFrobenius_of_isPurelyInseparable.solution

end
