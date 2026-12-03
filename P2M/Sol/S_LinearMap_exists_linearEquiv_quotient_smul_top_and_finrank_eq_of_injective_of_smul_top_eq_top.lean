import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.ENatToNat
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LinearMap_exists_linearEquiv_quotient_smul_top_and_finrank_eq_of_injective_of_smul_top_eq_top

set_option autoImplicit false

namespace KernelCoinvariants

variable {R : Type*} [CommRing R]

theorem smul_top_le_comap {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
    (I : Ideal R) (u : M →ₗ[R] N) : (I • ⊤ : Submodule R M) ≤ (I • ⊤ : Submodule R N).comap u := by
  rw [← Submodule.map_le_iff_le_comap, Submodule.map_smul'']
  exact Submodule.smul_mono le_rfl le_top

theorem mk_smul_eq_mk {M : Type*} [AddCommGroup M] [Module R M] (I : Ideal R) {r : R} (hr : r - 1 ∈ I) (x : M) :
    Submodule.Quotient.mk (p := (I • ⊤ : Submodule R M)) (r • x) = Submodule.Quotient.mk x := by
  rw [Submodule.Quotient.eq]
  have : r • x - x = (r - 1) • x := by rw [sub_smul, one_smul]
  rw [this]
  exact Submodule.smul_mem_smul hr Submodule.mem_top

theorem exists_linearEquiv (𝔪 : Ideal R)
    {Y L C : Type*} [AddCommGroup Y] [Module R Y] [AddCommGroup L] [Module R L] [AddCommGroup C] [Module R C]
    (f : Y →ₗ[R] L) (g : L →ₗ[R] C) (hf : Function.Injective f) (hfg : LinearMap.range f = LinearMap.ker g)
    [Module.Finite R C] (hC : (𝔪 • ⊤ : Submodule R C) = ⊤) :
    ∃ e : (Y ⧸ (𝔪 • ⊤ : Submodule R Y)) ≃ₗ[R] (L ⧸ (𝔪 • ⊤ : Submodule R L)),
      ∀ y : Y, e (Submodule.Quotient.mk y) = Submodule.Quotient.mk (f y) := by

  obtain ⟨r, hr1, hrC⟩ := Submodule.exists_sub_one_mem_and_smul_eq_zero_of_fg_of_le_smul 𝔪 (⊤ : Submodule R C)
    Module.Finite.fg_top (by rw [hC])

  have hrange : ∀ l : L, r • l ∈ LinearMap.range f := by
    intro l
    rw [hfg, LinearMap.mem_ker, map_smul]
    exact hrC _ Submodule.mem_top

  let e := LinearEquiv.ofInjective f hf
  let h : L →ₗ[R] Y :=
    e.symm.toLinearMap.comp (LinearMap.codRestrict (LinearMap.range f) (r • LinearMap.id) (fun l => hrange l))
  have hfh : ∀ l : L, f (h l) = r • l := by
    intro l
    show f (e.symm ⟨r • l, hrange l⟩) = r • l
    have := LinearEquiv.ofInjective_apply f (h := hf) (e.symm ⟨r • l, hrange l⟩)
    rw [LinearEquiv.apply_symm_apply] at this
    exact this.symm
  have hhf : ∀ y : Y, h (f y) = r • y := by
    intro y
    apply hf
    rw [hfh, map_smul]

  let φ : (Y ⧸ (𝔪 • ⊤ : Submodule R Y)) →ₗ[R] (L ⧸ (𝔪 • ⊤ : Submodule R L)) :=
    Submodule.mapQ _ _ f (smul_top_le_comap 𝔪 f)
  let ψ : (L ⧸ (𝔪 • ⊤ : Submodule R L)) →ₗ[R] (Y ⧸ (𝔪 • ⊤ : Submodule R Y)) :=
    Submodule.mapQ _ _ h (smul_top_le_comap 𝔪 h)
  have h1 : ψ.comp φ = LinearMap.id := by
    apply Submodule.linearMap_qext
    ext y
    show ψ (φ (Submodule.Quotient.mk y)) = Submodule.Quotient.mk y
    rw [Submodule.mapQ_apply, Submodule.mapQ_apply, hhf, mk_smul_eq_mk 𝔪 hr1]
  have h2 : φ.comp ψ = LinearMap.id := by
    apply Submodule.linearMap_qext
    ext l
    show φ (ψ (Submodule.Quotient.mk l)) = Submodule.Quotient.mk l
    rw [Submodule.mapQ_apply, Submodule.mapQ_apply, hfh, mk_smul_eq_mk 𝔪 hr1]
  exact ⟨LinearEquiv.ofLinear φ ψ h2 h1, fun y => rfl⟩

end KernelCoinvariants

open KernelCoinvariants in

theorem solution
    {R : Type*} [CommRing R] (𝔪 : Ideal R)
    {Y L : Type*} [AddCommGroup Y] [Module R Y] [AddCommGroup L] [Module R L]
    (f : Y →ₗ[R] L) (hf : Function.Injective f)
    [Module.Finite R (L ⧸ LinearMap.range f)]
    (hC : (𝔪 • ⊤ : Submodule R (L ⧸ LinearMap.range f)) = ⊤) :
    (∃ e : (Y ⧸ (𝔪 • ⊤ : Submodule R Y)) ≃ₗ[R] (L ⧸ (𝔪 • ⊤ : Submodule R L)),
        ∀ y : Y, e (Submodule.Quotient.mk y) = Submodule.Quotient.mk (f y)) ∧
    Module.finrank (R ⧸ 𝔪) (Y ⧸ (𝔪 • ⊤ : Submodule R Y)) = Module.finrank (R ⧸ 𝔪) (L ⧸ (𝔪 • ⊤ : Submodule R L)) := by
  obtain ⟨e, he⟩ := exists_linearEquiv 𝔪 f (LinearMap.range f).mkQ hf (Submodule.ker_mkQ _).symm hC
  exact ⟨⟨e, he⟩, (e.extendScalarsOfSurjective (Ideal.Quotient.mk_surjective (I := 𝔪))).finrank_eq⟩

end S_LinearMap_exists_linearEquiv_quotient_smul_top_and_finrank_eq_of_injective_of_smul_top_eq_top
end P2MW

-- merged from Theorems/Thm_LinearMap_exists_linearEquiv_quotient_smul_top_and_finrank_eq_of_injective_of_smul_top_eq_top.lean
section
set_option autoImplicit false

theorem LinearMap.exists_linearEquiv_quotient_smul_top_and_finrank_eq_of_injective_of_smul_top_eq_top
    {R : Type*} [CommRing R] (𝔪 : Ideal R)
    {Y L : Type*} [AddCommGroup Y] [Module R Y] [AddCommGroup L] [Module R L]
    (f : Y →ₗ[R] L) (hf : Function.Injective f)
    [Module.Finite R (L ⧸ LinearMap.range f)]
    (hC : (𝔪 • ⊤ : Submodule R (L ⧸ LinearMap.range f)) = ⊤) :
    (∃ e : (Y ⧸ (𝔪 • ⊤ : Submodule R Y)) ≃ₗ[R] (L ⧸ (𝔪 • ⊤ : Submodule R L)),
        ∀ y : Y, e (Submodule.Quotient.mk y) = Submodule.Quotient.mk (f y)) ∧
    Module.finrank (R ⧸ 𝔪) (Y ⧸ (𝔪 • ⊤ : Submodule R Y)) = Module.finrank (R ⧸ 𝔪) (L ⧸ (𝔪 • ⊤ : Submodule R L)) := by p2m_exact_reverting @_root_.P2MW.S_LinearMap_exists_linearEquiv_quotient_smul_top_and_finrank_eq_of_injective_of_smul_top_eq_top.solution

end
