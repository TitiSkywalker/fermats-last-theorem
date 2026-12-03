import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Hom
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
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

namespace P2MW.S_LinearMap_BilinForm_orthogonal_le_sup_of_restrict_nondegenerate_of_forall_sub_mem_sup

set_option autoImplicit false

theorem solution
    {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    {Γ : Type*} [Group Γ] (ρ : Representation K Γ V) (χ : Γ →* Kˣ)
    (I : Subgroup Γ)
    (e : LinearMap.BilinForm K V)
    (hrefl : ∀ a b : V, e a b = 0 → e b a = 0)
    (hnondeg : ∀ a : V, (∀ b : V, e a b = 0) → a = 0)
    (hequiv : ∀ (γ : Γ) (a b : V), e (ρ γ a) (ρ γ b) = ((χ γ : Kˣ) : K) * e a b)
    (Vt Vo : Submodule K V)
    (hVt : ∀ γ ∈ I, ∀ x ∈ Vt, ρ γ x ∈ Vt)
    (hVo : ∀ γ ∈ I, ∀ y ∈ Vo, ρ γ y ∈ Vo)
    (hISO : ∀ x ∈ Vt, ∀ y ∈ Vo, e x y = 0)
    (hCUT : ∀ τ ∈ I, ∀ v : V, ρ τ v - v ∈ Vt ⊔ Vo)
    (hOLD : ∀ y ∈ Vo, (∀ y' ∈ Vo, e y y' = 0) → y = 0)
    (hCYC : ∃ τ₀ ∈ I, χ τ₀ ≠ 1) :
    e.orthogonal Vt ≤ Vt ⊔ Vo := by
  classical
  have hNd : e.Nondegenerate :=
    ⟨hnondeg, fun b hb => hnondeg b fun a => hrefl _ _ (hb a)⟩
  have hRf : e.IsRefl := hrefl

  have hρinv : ∀ (γ : Γ) (v : V), ρ γ (ρ γ⁻¹ v) = v := fun γ v => by
    have h : ρ γ * ρ γ⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
    simpa using LinearMap.congr_fun h v

  have hWI : ∀ τ ∈ I, ∀ w ∈ Vt ⊔ Vo, ρ τ w ∈ Vt ⊔ Vo := by
    intro τ hτ w hw
    obtain ⟨x, hx, y, hy, rfl⟩ := Submodule.mem_sup.1 hw
    rw [map_add]
    exact Submodule.add_mem_sup (hVt τ hτ x hx) (hVo τ hτ y hy)

  have hSI : ∀ τ ∈ I, ∀ a ∈ e.orthogonal (Vt ⊔ Vo), ρ τ a ∈ e.orthogonal (Vt ⊔ Vo) := by
    intro τ hτ a ha
    rw [LinearMap.BilinForm.mem_orthogonal_iff] at ha ⊢
    intro n hn
    have hn' : ρ τ⁻¹ n ∈ Vt ⊔ Vo := hWI τ⁻¹ (I.inv_mem hτ) n hn
    have h0 := LinearMap.BilinForm.isOrtho_def.1 (ha _ hn')
    rw [← hρinv τ n, hequiv, h0, mul_zero]

  obtain ⟨τ₀, hτ₀I, hτ₀⟩ := hCYC
  have hSS : ∀ a ∈ e.orthogonal (Vt ⊔ Vo), ∀ b ∈ e.orthogonal (Vt ⊔ Vo), e a b = 0 := by
    intro a ha b hb
    have ha' : ρ τ₀ a ∈ e.orthogonal (Vt ⊔ Vo) := hSI τ₀ hτ₀I a ha
    have hwa : ρ τ₀ a - a ∈ Vt ⊔ Vo := hCUT τ₀ hτ₀I a
    have hwb : ρ τ₀ b - b ∈ Vt ⊔ Vo := hCUT τ₀ hτ₀I b
    have hz1 : e (ρ τ₀ a) (ρ τ₀ b - b) = 0 :=
      hrefl _ _ (LinearMap.BilinForm.isOrtho_def.1 ((LinearMap.BilinForm.mem_orthogonal_iff.1 ha') _ hwb))
    have hz2 : e (ρ τ₀ a - a) b = 0 :=
      LinearMap.BilinForm.isOrtho_def.1 ((LinearMap.BilinForm.mem_orthogonal_iff.1 hb) _ hwa)
    have h1 : e (ρ τ₀ a) (ρ τ₀ b) = e a b := by
      have eq1 : ρ τ₀ a = a + (ρ τ₀ a - a) := by abel
      have eq2 : ρ τ₀ b = b + (ρ τ₀ b - b) := by abel
      calc e (ρ τ₀ a) (ρ τ₀ b) = e (ρ τ₀ a) (b + (ρ τ₀ b - b)) := by rw [← eq2]
        _ = e (ρ τ₀ a) b + e (ρ τ₀ a) (ρ τ₀ b - b) := by rw [map_add]
        _ = e (ρ τ₀ a) b := by rw [hz1, add_zero]
        _ = e (a + (ρ τ₀ a - a)) b := by rw [← eq1]
        _ = e a b + e (ρ τ₀ a - a) b := by rw [map_add, LinearMap.add_apply]
        _ = e a b := by rw [hz2, add_zero]
    rw [hequiv] at h1
    have hne : ((χ τ₀ : Kˣ) : K) - 1 ≠ 0 := by
      rw [sub_ne_zero]
      exact fun h => hτ₀ (Units.ext (h.trans Units.val_one.symm))
    have h2 : (((χ τ₀ : Kˣ) : K) - 1) * e a b = 0 := by rw [sub_mul, one_mul, h1, sub_self]
    exact (mul_eq_zero.1 h2).resolve_left hne

  have hSW : e.orthogonal (Vt ⊔ Vo) ≤ Vt ⊔ Vo := by
    intro a ha
    have h : a ∈ e.orthogonal (e.orthogonal (Vt ⊔ Vo)) := by
      rw [LinearMap.BilinForm.mem_orthogonal_iff]
      intro n hn
      exact LinearMap.BilinForm.isOrtho_def.2 (hSS n hn a ha)
    rwa [LinearMap.BilinForm.orthogonal_orthogonal hNd hRf] at h

  have hOLD' : (e.restrict Vo).Nondegenerate := by
    refine ⟨fun y hy => ?_, fun y hy => ?_⟩
    · exact Submodule.coe_eq_zero.mp (hOLD y y.2 fun y' hy' => by simpa using hy ⟨y', hy'⟩)
    · exact Submodule.coe_eq_zero.mp
        (hOLD y y.2 fun y' hy' => hrefl _ _ (by simpa using hy ⟨y', hy'⟩))
  have hcompl : IsCompl Vo (e.orthogonal Vo) :=
    LinearMap.BilinForm.isCompl_orthogonal_of_restrict_nondegenerate hRf hOLD'

  intro v hv
  rw [LinearMap.BilinForm.mem_orthogonal_iff] at hv
  have hv' : v ∈ Vo ⊔ e.orthogonal Vo := by
    rw [hcompl.sup_eq_top]; exact Submodule.mem_top
  obtain ⟨y₀, hy₀, s, hs, rfl⟩ := Submodule.mem_sup.1 hv'
  have hsS : s ∈ e.orthogonal (Vt ⊔ Vo) := by
    rw [LinearMap.BilinForm.mem_orthogonal_iff]
    intro n hn
    obtain ⟨x, hx, y, hy, rfl⟩ := Submodule.mem_sup.1 hn
    rw [map_add, LinearMap.add_apply]
    have h1 : e x s = 0 := by
      have h := LinearMap.BilinForm.isOrtho_def.1 (hv x hx)
      rwa [map_add, hISO x hx y₀ hy₀, zero_add] at h
    have h2 : e y s = 0 :=
      LinearMap.BilinForm.isOrtho_def.1 ((LinearMap.BilinForm.mem_orthogonal_iff.1 hs) y hy)
    rw [h1, h2, add_zero]
  exact Submodule.add_mem _ (Submodule.mem_sup_right hy₀) (hSW hsS)

end S_LinearMap_BilinForm_orthogonal_le_sup_of_restrict_nondegenerate_of_forall_sub_mem_sup
end P2MW

-- merged from Theorems/Thm_LinearMap_BilinForm_orthogonal_le_sup_of_restrict_nondegenerate_of_forall_sub_mem_sup.lean
section
set_option autoImplicit false

theorem LinearMap.BilinForm.orthogonal_le_sup_of_restrict_nondegenerate_of_forall_sub_mem_sup
    {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    {Γ : Type*} [Group Γ] (ρ : Representation K Γ V) (χ : Γ →* Kˣ)
    (I : Subgroup Γ)
    (e : LinearMap.BilinForm K V)
    (hrefl : ∀ a b : V, e a b = 0 → e b a = 0)
    (hnondeg : ∀ a : V, (∀ b : V, e a b = 0) → a = 0)
    (hequiv : ∀ (γ : Γ) (a b : V), e (ρ γ a) (ρ γ b) = ((χ γ : Kˣ) : K) * e a b)
    (Vt Vo : Submodule K V)
    (hVt : ∀ γ ∈ I, ∀ x ∈ Vt, ρ γ x ∈ Vt)
    (hVo : ∀ γ ∈ I, ∀ y ∈ Vo, ρ γ y ∈ Vo)
    (hISO : ∀ x ∈ Vt, ∀ y ∈ Vo, e x y = 0)
    (hCUT : ∀ τ ∈ I, ∀ v : V, ρ τ v - v ∈ Vt ⊔ Vo)
    (hOLD : ∀ y ∈ Vo, (∀ y' ∈ Vo, e y y' = 0) → y = 0)
    (hCYC : ∃ τ₀ ∈ I, χ τ₀ ≠ 1) :
    e.orthogonal Vt ≤ Vt ⊔ Vo := by p2m_exact_reverting @_root_.P2MW.S_LinearMap_BilinForm_orthogonal_le_sup_of_restrict_nondegenerate_of_forall_sub_mem_sup.solution

end
