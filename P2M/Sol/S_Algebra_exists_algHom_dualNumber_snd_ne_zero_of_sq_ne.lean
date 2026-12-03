import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.ModuleCat.Projective
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Quotient
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.TrivSqZeroExt.Basic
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
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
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

namespace P2MW.S_Algebra_exists_algHom_dualNumber_snd_ne_zero_of_sq_ne

set_option autoImplicit false

theorem solution
    (Ω : Type*) [Field Ω] (S : Type*) [CommRing S] [Algebra Ω S]
    (𝔪 : Ideal S) [𝔪.IsMaximal] (hres : Function.Surjective (algebraMap Ω (S ⧸ 𝔪)))
    (hne : 𝔪 ^ 2 ≠ 𝔪) :
    ∃ (φ : S →ₐ[Ω] DualNumber Ω) (s : S), TrivSqZeroExt.snd (φ s) ≠ 0 := by
  classical

  haveI : Nontrivial (S ⧸ 𝔪) := Ideal.Quotient.nontrivial_iff.mpr (Ideal.IsMaximal.ne_top ‹_›)
  have hle : 𝔪 ^ 2 ≤ 𝔪 := Ideal.pow_le_self two_ne_zero
  set T := S ⧸ 𝔪 ^ 2
  let πT : S →ₐ[Ω] T := Ideal.Quotient.mkₐ Ω (𝔪 ^ 2)
  let ρ : T →ₐ[Ω] S ⧸ 𝔪 := Ideal.Quotient.factorₐ Ω hle
  have hρ : ∀ s : S, ρ (πT s) = Ideal.Quotient.mk 𝔪 s := fun s => rfl
  have hbij : Function.Bijective (Algebra.ofId Ω (S ⧸ 𝔪)) :=
    ⟨(algebraMap Ω (S ⧸ 𝔪)).injective, hres⟩
  let e : Ω ≃ₐ[Ω] S ⧸ 𝔪 := AlgEquiv.ofBijective (Algebra.ofId Ω (S ⧸ 𝔪)) hbij
  have he : ∀ c : Ω, e c = algebraMap Ω (S ⧸ 𝔪) c := fun c => rfl
  let p : T →ₐ[Ω] Ω := (e.symm : S ⧸ 𝔪 →ₐ[Ω] Ω).comp ρ
  have hp : ∀ t : T, e (p t) = ρ t := fun t => e.apply_symm_apply (ρ t)

  have hker : ∀ t : T, ρ t = 0 ↔ ∃ m ∈ 𝔪, πT m = t := by
    intro t
    obtain ⟨s, rfl⟩ := Ideal.Quotient.mk_surjective (I := 𝔪 ^ 2) t
    constructor
    · intro h0
      refine ⟨s, ?_, rfl⟩
      have : Ideal.Quotient.mk 𝔪 s = 0 := by rw [← hρ]; exact h0
      exact Ideal.Quotient.eq_zero_iff_mem.mp this
    · rintro ⟨m, hm, hms⟩
      have : (πT m : T) = Ideal.Quotient.mk (𝔪 ^ 2) s := hms
      rw [← this, hρ]
      exact Ideal.Quotient.eq_zero_iff_mem.mpr hm
  have hsq : ∀ u v : T, ρ u = 0 → ρ v = 0 → u * v = 0 := by
    intro u v hu hv
    obtain ⟨m, hm, rfl⟩ := (hker u).mp hu
    obtain ⟨m', hm', rfl⟩ := (hker v).mp hv
    rw [← map_mul]
    exact (Ideal.Quotient.eq_zero_iff_mem).mpr (by rw [pow_two]; exact Ideal.mul_mem_mul hm hm')

  have hdec : ∀ t : T, ρ (t - algebraMap Ω T (p t)) = 0 := by
    intro t
    rw [map_sub, AlgHom.commutes, ← he, hp, sub_self]

  have hlt : 𝔪 ^ 2 < 𝔪 := lt_of_le_of_ne hle hne
  obtain ⟨m₀, hm₀, hm₀'⟩ := SetLike.exists_of_lt hlt
  set t₀ : T := πT m₀ with ht₀
  have ht₀ne : t₀ ≠ 0 := fun h0 => hm₀' ((Ideal.Quotient.eq_zero_iff_mem).mp h0)
  have hρt₀ : ρ t₀ = 0 := (hker t₀).mpr ⟨m₀, hm₀, rfl⟩
  have hpt₀ : p t₀ = 0 := by
    apply e.injective
    rw [hp, hρt₀, map_zero]

  let W : Submodule Ω T := Submodule.span Ω {(1 : T)}
  have ht₀W : Submodule.Quotient.mk (p := W) t₀ ≠ 0 := by
    intro h0
    rw [Submodule.Quotient.mk_eq_zero, Submodule.mem_span_singleton] at h0
    obtain ⟨c, hc⟩ := h0
    have : p t₀ = c := by
      rw [← hc, map_smul, map_one, smul_eq_mul, mul_one]
    rw [hpt₀] at this
    rw [← this, zero_smul] at hc
    exact ht₀ne hc.symm
  obtain ⟨ψ, hψ⟩ : ∃ ψ : Module.Dual Ω (T ⧸ W), ψ (Submodule.Quotient.mk t₀) ≠ 0 := by
    by_contra hall
    push Not at hall
    exact ht₀W ((Module.forall_dual_apply_eq_zero_iff Ω _).mp hall)
  let δ : T →ₗ[Ω] Ω := ψ.comp W.mkQ
  have hδ1 : δ 1 = 0 := by
    show ψ (W.mkQ 1) = 0
    rw [Submodule.mkQ_apply, (Submodule.Quotient.mk_eq_zero W).mpr (Submodule.mem_span_singleton_self _), map_zero]
  have hδalg : ∀ c : Ω, δ (algebraMap Ω T c) = 0 := by
    intro c; rw [Algebra.algebraMap_eq_smul_one, map_smul, hδ1, smul_zero]
  have hδt₀ : δ t₀ ≠ 0 := hψ

  have hleib : ∀ x y : T, δ (x * y) = p x * δ y + p y * δ x := by
    intro x y
    set u := x - algebraMap Ω T (p x) with hu
    set v := y - algebraMap Ω T (p y) with hv
    have huv : u * v = 0 := hsq u v (hdec x) (hdec y)
    have hδu : δ u = δ x := by rw [hu, map_sub, hδalg, sub_zero]
    have hδv : δ v = δ y := by rw [hv, map_sub, hδalg, sub_zero]
    have : x * y = algebraMap Ω T (p x * p y) + ((p x) • v + (p y) • u) + u * v := by
      rw [hu, hv, map_mul, Algebra.smul_def, Algebra.smul_def]; ring
    rw [this, huv, add_zero, map_add, hδalg, zero_add, map_add, map_smul, map_smul, hδu, hδv,
      smul_eq_mul, smul_eq_mul]

  let f : T →ₗ[Ω] DualNumber Ω :=
    { toFun := fun t => TrivSqZeroExt.inl (p t) + TrivSqZeroExt.inr (δ t)
      map_add' := fun x y => by
        apply TrivSqZeroExt.ext <;> simp [map_add]
      map_smul' := fun c x => by
        apply TrivSqZeroExt.ext <;> simp [map_smul] }
  have hf : ∀ t, f t = TrivSqZeroExt.inl (p t) + TrivSqZeroExt.inr (δ t) := fun t => rfl
  have hf1 : f 1 = 1 := by
    rw [hf]; apply TrivSqZeroExt.ext <;> simp [hδ1]
  have hfmul : ∀ x y : T, f (x * y) = f x * f y := by
    intro x y
    rw [hf, hf, hf]
    apply TrivSqZeroExt.ext
    · simp [map_mul]
    · simp [hleib, TrivSqZeroExt.snd_mul, smul_eq_mul]
      ring
  let φT : T →ₐ[Ω] DualNumber Ω := AlgHom.ofLinearMap f hf1 hfmul
  refine ⟨φT.comp πT, m₀, ?_⟩
  show TrivSqZeroExt.snd (f t₀) ≠ 0
  rw [hf]
  simpa using hδt₀

end S_Algebra_exists_algHom_dualNumber_snd_ne_zero_of_sq_ne
end P2MW

-- merged from Theorems/Thm_Algebra_exists_algHom_dualNumber_snd_ne_zero_of_sq_ne.lean
section
set_option autoImplicit false

theorem Algebra.exists_algHom_dualNumber_snd_ne_zero_of_sq_ne
    (Ω : Type*) [Field Ω] (S : Type*) [CommRing S] [Algebra Ω S]
    (𝔪 : Ideal S) [𝔪.IsMaximal] (hres : Function.Surjective (algebraMap Ω (S ⧸ 𝔪)))
    (hne : 𝔪 ^ 2 ≠ 𝔪) :
    ∃ (φ : S →ₐ[Ω] DualNumber Ω) (s : S), TrivSqZeroExt.snd (φ s) ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_Algebra_exists_algHom_dualNumber_snd_ne_zero_of_sq_ne.solution

end
