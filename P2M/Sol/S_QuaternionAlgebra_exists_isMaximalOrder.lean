import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.PNat.Order
import Mathlib.Data.Rat.Star
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_QuaternionAlgebra_Order
import Definitions.Def_QuaternionAlgebra_EichlerOrder
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinDo.For
import Lean.Elab.BuiltinDo.If
import Lean.Elab.BuiltinDo.Jump
import Lean.Elab.BuiltinDo.Let
import Lean.Elab.BuiltinDo.Match
import Lean.Elab.BuiltinDo.MatchExpr
import Lean.Elab.BuiltinDo.Misc
import Lean.Elab.BuiltinDo.Repeat
import Lean.Elab.BuiltinDo.TryCatch
import Lean.Elab.BuiltinEvalCommand
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.DocString
import Lean.Elab.ErrorExplanation
import Lean.Elab.Extra
import Lean.Elab.GenInjective
import Lean.Elab.GuardMsgs
import Lean.Elab.Idbg
import Lean.Elab.Inductive
import Lean.Elab.InfoTrees
import Lean.Elab.InheritDoc
import Lean.Elab.LetRec
import Lean.Elab.Macro
import Lean.Elab.MacroRules
import Lean.Elab.MatchExpr
import Lean.Elab.Mixfix
import Lean.Elab.Print
import Lean.Elab.Quotation
import Lean.Elab.RecommendedSpelling
import Lean.Elab.StructInst
import Lean.Elab.Structure
import Lean.Elab.Tactic.AsAuxLemma
import Lean.Elab.Tactic.BVDecide.BVTrace
import Lean.Elab.Tactic.BVDecide.Normalize
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Rewrite
import Lean.Elab.Tactic.Conv.Unfold
import Lean.Elab.Tactic.Decide
import Lean.Elab.Tactic.DiscrTreeKey
import Lean.Elab.Tactic.Do.Internal.VCGen.Frontend
import Lean.Elab.Tactic.Do.ProofMode.Cases
import Lean.Elab.Tactic.Do.ProofMode.Clear
import Lean.Elab.Tactic.Do.ProofMode.Constructor
import Lean.Elab.Tactic.Do.ProofMode.Delab
import Lean.Elab.Tactic.Do.ProofMode.Exfalso
import Lean.Elab.Tactic.Do.ProofMode.Have
import Lean.Elab.Tactic.Do.ProofMode.LeftRight
import Lean.Elab.Tactic.Do.ProofMode.Refine
import Lean.Elab.Tactic.Do.ProofMode.RenameI
import Lean.Elab.Tactic.Do.ProofMode.Revert
import Lean.Elab.Tactic.Do.ProofMode.Specialize
import Lean.Elab.Tactic.Do.Spec
import Lean.Elab.Tactic.Do.Syntax
import Lean.Elab.Tactic.ExposeNames
import Lean.Elab.Tactic.Generalize
import Lean.Elab.Tactic.Grind.BuiltinTactic
import Lean.Elab.Tactic.Grind.Cbv
import Lean.Elab.Tactic.Grind.DSimp
import Lean.Elab.Tactic.Grind.DSimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Have
import Lean.Elab.Tactic.Grind.Lint
import Lean.Elab.Tactic.Grind.RegisterSymDSimp
import Lean.Elab.Tactic.Grind.RegisterSymSimp
import Lean.Elab.Tactic.Grind.Rewrite
import Lean.Elab.Tactic.Grind.ShowState
import Lean.Elab.Tactic.Grind.SimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Sym
import Lean.Elab.Tactic.Grind.Trace
import Lean.Elab.Tactic.Guard
import Lean.Elab.Tactic.Impossible
import Lean.Elab.Tactic.Injection
import Lean.Elab.Tactic.Match
import Lean.Elab.Tactic.NormCast
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Delta
import Lean.Elab.Tactic.Do.Internal.VCGen.Driver
import Lean.Elab.Tactic.Do.Internal.VCGen.FrameProcAttr
import Lean.Elab.Tactic.Do.ProofMode.Assumption
import Lean.Elab.Tactic.Do.ProofMode.Frame
import Lean.Elab.Tactic.Do.ProofMode.Intro
import Lean.Elab.Tactic.Do.ProofMode.Pure
import Lean.Elab.Tactic.Do.VCGen
import Lean.Elab.Tactic.Do.VCGen.SuggestInvariant
import Lean.Elab.Tactic.Grind.Filter
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
namespace P2MW.S_QuaternionAlgebra_exists_isMaximalOrder

set_option autoImplicit false

namespace Ws50E3

open scoped Quaternion
open Polynomial

variable {a b : ℚ}

def orderSubalgebra {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ) :
    Subalgebra ℤ ℍ[ℚ, a, b] where
  carrier := Λ
  mul_mem' hx hy := hΛ.mul_mem hx hy
  one_mem' := hΛ.one_mem
  add_mem' hx hy := Λ.add_mem hx hy
  zero_mem' := Λ.zero_mem
  algebraMap_mem' z := by
    have : (algebraMap ℤ ℍ[ℚ, a, b] z) = z • (1 : ℍ[ℚ, a, b]) := by
      rw [Algebra.algebraMap_eq_smul_one]
    rw [this]
    exact Λ.smul_mem z hΛ.one_mem

theorem isIntegral_of_mem {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ) {x : ℍ[ℚ, a, b]}
    (hx : x ∈ Λ) : IsIntegral ℤ x :=
  IsIntegral.of_mem_of_fg (orderSubalgebra hΛ) hΛ.fg x hx

theorem aeval_quad (x : ℍ[ℚ, a, b]) (t nn : ℚ) (ht : t = 2 * x.re)
    (hn : nn = x.re ^ 2 - a * x.imI ^ 2 - b * x.imJ ^ 2 + a * b * x.imK ^ 2) :
    aeval x (X ^ 2 - C t * X + C nn) = 0 := by
  have h : aeval x (X ^ 2 - C t * X + C nn) = x ^ 2 - algebraMap ℚ _ t * x + algebraMap ℚ _ nn := by
    simp only [map_add, map_sub, map_mul, map_pow, aeval_X, aeval_C]
  rw [h, QuaternionAlgebra.algebraMap_eq, QuaternionAlgebra.algebraMap_eq, ht, hn]
  ext <;> simp [sq] <;> ring

theorem exists_int_eq_two_mul_re {x : ℍ[ℚ, a, b]} (hx : IsIntegral ℤ x) : ∃ z : ℤ, (z : ℚ) = 2 * x.re := by
  by_cases hsc : x.imI = 0 ∧ x.imJ = 0 ∧ x.imK = 0
  ·
    have hxe : x = algebraMap ℚ ℍ[ℚ, a, b] x.re := by
      ext <;> simp [QuaternionAlgebra.algebraMap_eq, hsc.1, hsc.2.1, hsc.2.2]
    rw [hxe] at hx
    have hinj : Function.Injective (algebraMap ℚ ℍ[ℚ, a, b]) := (algebraMap ℚ ℍ[ℚ, a, b]).injective
    have hre : IsIntegral ℤ x.re := (isIntegral_algebraMap_iff hinj).mp hx
    obtain ⟨y, hy⟩ := IsIntegrallyClosed.isIntegral_iff.mp hre
    refine ⟨2 * y, ?_⟩
    rw [← hy]
    push_cast
    rfl
  ·
    obtain ⟨P, hPm, hPx⟩ := hx
    set t : ℚ := 2 * x.re with ht
    set nn : ℚ := x.re ^ 2 - a * x.imI ^ 2 - b * x.imJ ^ 2 + a * b * x.imK ^ 2 with hnn
    set Q : ℚ[X] := X ^ 2 - C t * X + C nn with hQ
    have hQm : Q.Monic := by
      rw [hQ]
      monicity!
    have hQdeg : Q.degree = 2 := by
      rw [hQ]
      compute_degree!
    have hQx : aeval x Q = 0 := aeval_quad x t nn ht hnn
    set P' : ℚ[X] := P.map (algebraMap ℤ ℚ) with hP'
    have hP'x : aeval x P' = 0 := by
      rw [hP', aeval_map_algebraMap, aeval_def, hPx]

    set R : ℚ[X] := P' %ₘ Q with hR
    have hRx : aeval x R = 0 := by
      have := modByMonic_add_div P' Q
      have h2 : aeval x (P' %ₘ Q + Q * (P' /ₘ Q)) = aeval x P' := by rw [this]
      rw [map_add, map_mul, hQx, zero_mul, add_zero, hP'x] at h2
      exact h2
    have hRdeg : R.degree ≤ 1 := by
      have := degree_modByMonic_lt P' hQm
      rw [hQdeg] at this
      exact Order.le_of_lt_succ this
    have hReq := eq_X_add_C_of_degree_le_one hRdeg
    have hR0 : R = 0 := by
      rw [hReq] at hRx
      simp only [map_add, map_mul, aeval_C, aeval_X] at hRx

      have h1 := congrArg QuaternionAlgebra.imI hRx
      have h2 := congrArg QuaternionAlgebra.imJ hRx
      have h3 := congrArg QuaternionAlgebra.imK hRx
      have h0 := congrArg QuaternionAlgebra.re hRx
      simp [QuaternionAlgebra.algebraMap_eq] at h0 h1 h2 h3
      have hα : R.coeff 1 = 0 := by
        by_contra hα
        apply hsc
        refine ⟨?_, ?_, ?_⟩
        · rcases h1 with h | h
          · exact absurd h hα
          · exact h
        · rcases h2 with h | h
          · exact absurd h hα
          · exact h
        · rcases h3 with h | h
          · exact absurd h hα
          · exact h
      rw [hα] at h0
      simp at h0
      rw [hReq, hα, h0]
      simp
    have hdvd : Q ∣ P.map (algebraMap ℤ ℚ) := by
      rw [← modByMonic_eq_zero_iff_dvd hQm]
      exact hR0
    obtain ⟨g, hg⟩ := IsIntegrallyClosed.eq_map_mul_C_of_dvd (K := ℚ) hPm hdvd
    rw [hQm.leadingCoeff, C_1, mul_one] at hg
    refine ⟨-g.coeff 1, ?_⟩
    have hc : (g.map (algebraMap ℤ ℚ)).coeff 1 = Q.coeff 1 := by rw [hg]
    rw [coeff_map] at hc
    have hQ1 : Q.coeff 1 = -t := by
      rw [hQ]
      simp [coeff_X, coeff_C, coeff_X_pow]
    rw [hQ1] at hc
    push_cast
    have : (algebraMap ℤ ℚ) (g.coeff 1) = ((g.coeff 1 : ℤ) : ℚ) := rfl
    rw [this] at hc
    linarith

theorem exists_int_eq_two_mul_re_of_mem {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ)
    {x : ℍ[ℚ, a, b]} (hx : x ∈ Λ) : ∃ z : ℤ, (z : ℚ) = 2 * x.re :=
  exists_int_eq_two_mul_re (isIntegral_of_mem hΛ hx)

section StdOrder

variable (a b)

def stdOrder : Submodule ℤ ℍ[ℚ, a, b] where
  carrier := {x | ∃ r s t u : ℤ, x = ⟨r, a.den * s, b.den * t, a.den * b.den * u⟩}
  zero_mem' := ⟨0, 0, 0, 0, by ext <;> simp⟩
  add_mem' := by
    rintro _ _ ⟨r, s, t, u, rfl⟩ ⟨r', s', t', u', rfl⟩
    exact ⟨r + r', s + s', t + t', u + u', by ext <;> simp <;> ring⟩
  smul_mem' := by
    rintro c _ ⟨r, s, t, u, rfl⟩
    refine ⟨c * r, c * s, c * t, c * u, ?_⟩
    ext <;> simp [zsmul_eq_mul] <;> ring

variable {a b}

theorem one_mem_stdOrder : (1 : ℍ[ℚ, a, b]) ∈ stdOrder a b :=
  ⟨1, 0, 0, 0, by ext <;> simp⟩

theorem exists_int_mul_den_sq (q : ℚ) : ∃ z : ℤ, (z : ℚ) = q * q.den * q.den := by
  refine ⟨q.num * q.den, ?_⟩
  push_cast
  rw [← Rat.mul_den_eq_num]

theorem mul_mem_stdOrder {x y : ℍ[ℚ, a, b]} (hx : x ∈ stdOrder a b) (hy : y ∈ stdOrder a b) :
    x * y ∈ stdOrder a b := by
  obtain ⟨r, s, t, u, rfl⟩ := hx
  obtain ⟨r', s', t', u', rfl⟩ := hy
  obtain ⟨A, hA⟩ := exists_int_mul_den_sq a
  obtain ⟨B, hB⟩ := exists_int_mul_den_sq b
  refine ⟨r * r' + A * s * s' + B * t * t' - A * B * u * u',
    r * s' + s * r' - B * (t * u' - u * t'),
    r * t' + t * r' + A * (s * u' - u * s'),
    r * u' + s * t' - t * s' + u * r', ?_⟩
  ext <;> simp <;> (try rw [hA]) <;> (try rw [hB]) <;> ring

end StdOrder

theorem isOrder_stdOrder : QuaternionAlgebra.IsOrder (stdOrder a b) where
  one_mem := one_mem_stdOrder
  mul_mem := fun _ _ hx hy => mul_mem_stdOrder hx hy
  spanTop := by
    have hm : (a.den : ℚ) ≠ 0 := by exact_mod_cast a.den_ne_zero
    have hn : (b.den : ℚ) ≠ 0 := by exact_mod_cast b.den_ne_zero
    refine top_unique fun x _ => ?_
    have h1 : (⟨1, 0, 0, 0⟩ : ℍ[ℚ, a, b]) ∈ stdOrder a b := ⟨1, 0, 0, 0, by ext <;> simp⟩
    have hi : (⟨0, a.den, 0, 0⟩ : ℍ[ℚ, a, b]) ∈ stdOrder a b := ⟨0, 1, 0, 0, by ext <;> simp⟩
    have hj : (⟨0, 0, b.den, 0⟩ : ℍ[ℚ, a, b]) ∈ stdOrder a b := ⟨0, 0, 1, 0, by ext <;> simp⟩
    have hk : (⟨0, 0, 0, a.den * b.den⟩ : ℍ[ℚ, a, b]) ∈ stdOrder a b := ⟨0, 0, 0, 1, by ext <;> simp⟩
    have hx : x = x.re • (⟨1, 0, 0, 0⟩ : ℍ[ℚ, a, b]) + (x.imI / a.den) • (⟨0, a.den, 0, 0⟩ : ℍ[ℚ, a, b]) +
        (x.imJ / b.den) • (⟨0, 0, b.den, 0⟩ : ℍ[ℚ, a, b]) +
        (x.imK / (a.den * b.den)) • (⟨0, 0, 0, a.den * b.den⟩ : ℍ[ℚ, a, b]) := by
      ext <;> simp <;> field_simp
    rw [hx]
    refine Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _ ?_ ?_) ?_) ?_ <;>
      exact Submodule.smul_mem _ _ (Submodule.subset_span ‹_›)
  fg := by
    rw [Submodule.fg_def]
    refine ⟨{(⟨1, 0, 0, 0⟩ : ℍ[ℚ, a, b]), (⟨0, a.den, 0, 0⟩ : ℍ[ℚ, a, b]), (⟨0, 0, b.den, 0⟩ : ℍ[ℚ, a, b]),
      (⟨0, 0, 0, a.den * b.den⟩ : ℍ[ℚ, a, b])},
      (((Set.finite_singleton _).insert _).insert _).insert _, ?_⟩
    apply le_antisymm
    · rw [Submodule.span_le]
      intro x hx
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx
      rcases hx with rfl | rfl | rfl | rfl
      · exact ⟨1, 0, 0, 0, by ext <;> simp⟩
      · exact ⟨0, 1, 0, 0, by ext <;> simp⟩
      · exact ⟨0, 0, 1, 0, by ext <;> simp⟩
      · exact ⟨0, 0, 0, 1, by ext <;> simp⟩
    · rintro x ⟨r, s, t, u, rfl⟩
      have hx : (⟨r, a.den * s, b.den * t, a.den * b.den * u⟩ : ℍ[ℚ, a, b]) =
          r • (⟨1, 0, 0, 0⟩ : ℍ[ℚ, a, b]) + s • (⟨0, a.den, 0, 0⟩ : ℍ[ℚ, a, b]) +
          t • (⟨0, 0, b.den, 0⟩ : ℍ[ℚ, a, b]) + u • (⟨0, 0, 0, a.den * b.den⟩ : ℍ[ℚ, a, b]) := by
        ext <;> simp [zsmul_eq_mul] <;> ring
      rw [hx]
      refine Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _ ?_ ?_) ?_) ?_ <;>
        refine Submodule.smul_mem _ _ (Submodule.subset_span ?_) <;> simp

def bound (a b : ℚ) : Submodule ℤ ℍ[ℚ, a, b] :=
  Submodule.span ℤ {⟨2⁻¹, 0, 0, 0⟩, ⟨0, (2 * a * a.den)⁻¹, 0, 0⟩, ⟨0, 0, (2 * b * b.den)⁻¹, 0⟩,
    ⟨0, 0, 0, (2 * a * b * a.den * b.den)⁻¹⟩}

theorem fg_bound : (bound a b).FG :=
  Submodule.fg_span (Set.toFinite _)

theorem le_bound_of_isOrder (ha : a ≠ 0) (hb : b ≠ 0) {Λ : Submodule ℤ ℍ[ℚ, a, b]}
    (hΛ : QuaternionAlgebra.IsOrder Λ) (h0 : stdOrder a b ≤ Λ) : Λ ≤ bound a b := by
  have hm : (a.den : ℚ) ≠ 0 := by exact_mod_cast a.den_ne_zero
  have hn : (b.den : ℚ) ≠ 0 := by exact_mod_cast b.den_ne_zero
  intro x hx
  have hi : (⟨0, a.den, 0, 0⟩ : ℍ[ℚ, a, b]) ∈ Λ := h0 ⟨0, 1, 0, 0, by ext <;> simp⟩
  have hj : (⟨0, 0, b.den, 0⟩ : ℍ[ℚ, a, b]) ∈ Λ := h0 ⟨0, 0, 1, 0, by ext <;> simp⟩
  have hk : (⟨0, 0, 0, a.den * b.den⟩ : ℍ[ℚ, a, b]) ∈ Λ := h0 ⟨0, 0, 0, 1, by ext <;> simp⟩
  obtain ⟨z₀, hz₀⟩ := exists_int_eq_two_mul_re_of_mem hΛ hx
  obtain ⟨z₁, hz₁⟩ := exists_int_eq_two_mul_re_of_mem hΛ (hΛ.mul_mem hx hi)
  obtain ⟨z₂, hz₂⟩ := exists_int_eq_two_mul_re_of_mem hΛ (hΛ.mul_mem hx hj)
  obtain ⟨z₃, hz₃⟩ := exists_int_eq_two_mul_re_of_mem hΛ (hΛ.mul_mem hx hk)
  simp at hz₁ hz₂ hz₃

  have hxe : x = z₀ • (⟨2⁻¹, 0, 0, 0⟩ : ℍ[ℚ, a, b]) + z₁ • (⟨0, (2 * a * a.den)⁻¹, 0, 0⟩ : ℍ[ℚ, a, b]) +
      z₂ • (⟨0, 0, (2 * b * b.den)⁻¹, 0⟩ : ℍ[ℚ, a, b]) +
      (-z₃) • (⟨0, 0, 0, (2 * a * b * a.den * b.den)⁻¹⟩ : ℍ[ℚ, a, b]) := by
    ext <;> simp [zsmul_eq_mul] <;> push_cast <;> simp only [hz₀, hz₁, hz₂, hz₃] <;> field_simp <;> ring
  rw [hxe]
  refine Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _ ?_ ?_) ?_) ?_ <;>
    refine Submodule.smul_mem _ _ (Submodule.subset_span ?_) <;> simp

theorem exists_isMaximalOrder (ha : a ≠ 0) (hb : b ≠ 0) :
    ∃ Λ : Submodule ℤ ℍ[ℚ, a, b], QuaternionAlgebra.IsMaximalOrder Λ := by
  set D := bound a b with hD
  haveI : Module.Finite ℤ D := Module.Finite.iff_fg.mpr fg_bound
  haveI : IsNoetherian ℤ D := inferInstance

  set S : Set (Submodule ℤ D) :=
    {P | QuaternionAlgebra.IsOrder (P.map D.subtype) ∧ stdOrder a b ≤ P.map D.subtype} with hS
  have h0D : stdOrder a b ≤ D := le_bound_of_isOrder ha hb isOrder_stdOrder le_rfl
  have hmap0 : (Submodule.comap D.subtype (stdOrder a b)).map D.subtype = stdOrder a b := by
    rw [Submodule.map_comap_subtype, inf_eq_right.mpr h0D]
  have hne : S.Nonempty :=
    ⟨Submodule.comap D.subtype (stdOrder a b), by rw [hmap0]; exact isOrder_stdOrder,
      le_of_eq hmap0.symm⟩
  obtain ⟨P, hPS, hPmax⟩ := set_has_maximal_iff_noetherian.mpr inferInstance S hne
  refine ⟨P.map D.subtype, hPS.1, fun Λ' hΛ' hle => ?_⟩
  have h0' : stdOrder a b ≤ Λ' := hPS.2.trans hle
  have hΛ'D : Λ' ≤ D := le_bound_of_isOrder ha hb hΛ' h0'
  have hmap' : (Submodule.comap D.subtype Λ').map D.subtype = Λ' := by
    rw [Submodule.map_comap_subtype, inf_eq_right.mpr hΛ'D]
  have hP'S : Submodule.comap D.subtype Λ' ∈ S :=
    ⟨by rw [hmap']; exact hΛ', h0'.trans (le_of_eq hmap'.symm)⟩
  have hPle : P ≤ Submodule.comap D.subtype Λ' := Submodule.map_le_iff_le_comap.mp hle
  have hEq : Submodule.comap D.subtype Λ' = P := by
    by_contra hne'
    exact hPmax _ hP'S (lt_of_le_of_ne hPle (Ne.symm hne'))
  rw [← hmap', hEq]

end Ws50E3

open scoped TensorProduct Quaternion
open IsDedekindDomain NumberField

theorem solution (a b : ℚ) (ha : a ≠ 0) (hb : b ≠ 0) :
    ∃ Λ : Submodule ℤ ℍ[ℚ, a, b], QuaternionAlgebra.IsMaximalOrder Λ := by
  exact Ws50E3.exists_isMaximalOrder ha hb
