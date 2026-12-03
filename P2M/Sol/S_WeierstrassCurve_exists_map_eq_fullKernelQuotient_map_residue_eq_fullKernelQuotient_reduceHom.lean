import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Data.Pi.Interval
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib
import Definitions.Def_WeierstrassCurve_FullKernelQuotient
import Definitions.Def_WeierstrassCurve_ReduceHom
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
namespace P2MW.S_WeierstrassCurve_exists_map_eq_fullKernelQuotient_map_residue_eq_fullKernelQuotient_reduceHom

set_option autoImplicit false

namespace P2MKcA
namespace WidthB2
namespace VeluReduction

open WeierstrassCurve WeierstrassCurve.Affine IsLocalRing

section MapLemmas

variable {R S : Type*} [CommRing R] [CommRing S] (W : WeierstrassCurve R) (f : R →+* S)

theorem map_veluGx (x y : R) : (W.map f).veluGx (f x) (f y) = f (W.veluGx x y) := by
  simp only [veluGx, WeierstrassCurve.map_a₁, WeierstrassCurve.map_a₂, WeierstrassCurve.map_a₄,
    map_add, map_sub, map_mul, map_pow, map_ofNat]

theorem map_veluGy (x y : R) : (W.map f).veluGy (f x) (f y) = f (W.veluGy x y) := by
  simp only [veluGy, WeierstrassCurve.map_a₁, WeierstrassCurve.map_a₃, map_add, map_mul, map_neg,
    map_ofNat]

theorem map_asymWeight (x y : R) :
    f x * (W.map f).veluGx (f x) (f y) - f y * (W.map f).veluGy (f x) (f y) =
      f (x * W.veluGx x y - y * W.veluGy x y) := by
  rw [map_veluGx, map_veluGy, map_sub, map_mul, map_mul]

theorem map_veluQuotientOfSums (t w : R) :
    (W.veluQuotientOfSums t w).map f = (W.map f).veluQuotientOfSums (f t) (f w) := by
  ext
  · rfl
  · rfl
  · rfl
  · simp only [WeierstrassCurve.map_a₄, veluQuotientOfSums_a₄, map_sub, map_mul, map_ofNat]
  · simp only [WeierstrassCurve.map_a₆, veluQuotientOfSums_a₆, WeierstrassCurve.map_b₂, map_sub,
      map_mul, map_ofNat]

end MapLemmas

section Points

variable {R : Type*} [CommRing R] {V : WeierstrassCurve R}

theorem j_congr {V₁ V₂ : WeierstrassCurve R} (h : V₁ = V₂)
    (i₁ : V₁.IsElliptic) (i₂ : V₂.IsElliptic) :
    @WeierstrassCurve.j R _ V₁ i₁ = @WeierstrassCurve.j R _ V₂ i₂ := by
  subst h
  rfl

end Points

section Main

universe u

variable {L : Type u} [Field L] [DecidableEq L] {A : ValuationSubring L}
  [DecidableEq (ResidueField A)] {W : WeierstrassCurve A} (hΔ : (W.map (residue A)).Δ ≠ 0)

theorem reduceHom_apply (P : (W.map A.subtype).toAffine.Point) :
    reduceHom hΔ P = reducePoint hΔ P := rfl

theorem exists_coords_of_reduceHom_ne_zero (P : (W.map A.subtype).toAffine.Point)
    (hP : reduceHom hΔ P ≠ 0) :
    ∃ xy : A × A, P.coordsOrZero = ((xy.1 : L), (xy.2 : L)) ∧
      (reduceHom hΔ P).coordsOrZero = (residue A xy.1, residue A xy.2) := by
  rcases P with _ | ⟨x, y, h⟩
  · exact absurd (map_zero (reduceHom hΔ)) hP
  · by_cases hx : x ∈ A
    · have hy : y ∈ A := Affine.Y_mem_of_X_mem W h.1 hx
      refine ⟨(⟨x, hx⟩, ⟨y, hy⟩), rfl, ?_⟩
      rw [reduceHom_apply, reducePoint_some_of_mem hΔ h hx]
      rfl
    · exact absurd (by rw [reduceHom_apply, reducePoint_some_of_notMem hΔ h hx]) hP

variable (N : ℕ) (Q : (W.map A.subtype).toAffine.Point) (hQ : addOrderOf (reduceHom hΔ Q) = N)

include hQ

theorem nsmul_reduce_ne_zero {k : ℕ} (hk1 : 1 ≤ k) (hk2 : k ≤ N - 1) :
    k • reduceHom hΔ Q ≠ 0 :=
  nsmul_ne_zero_of_lt_addOrderOf (by omega) (by rw [hQ]; omega)

noncomputable def coordA (k : ℕ) : A × A :=
  if hk : 1 ≤ k ∧ k ≤ N - 1 then
    (exists_coords_of_reduceHom_ne_zero hΔ (k • Q)
      (by rw [map_nsmul]; exact nsmul_reduce_ne_zero hΔ N Q hQ hk.1 hk.2)).choose
  else 0

theorem coordA_spec {k : ℕ} (hk1 : 1 ≤ k) (hk2 : k ≤ N - 1) :
    (k • Q).coordsOrZero =
        (((coordA hΔ N Q hQ k).1 : L), ((coordA hΔ N Q hQ k).2 : L)) ∧
      (k • reduceHom hΔ Q).coordsOrZero =
        (residue A (coordA hΔ N Q hQ k).1, residue A (coordA hΔ N Q hQ k).2) := by
  have hk : 1 ≤ k ∧ k ≤ N - 1 := ⟨hk1, hk2⟩
  rw [coordA, dif_pos hk, ← map_nsmul]
  exact (exists_coords_of_reduceHom_ne_zero hΔ (k • Q)
    (by rw [map_nsmul]; exact nsmul_reduce_ne_zero hΔ N Q hQ hk.1 hk.2)).choose_spec

noncomputable def tA : A :=
  ∑ k ∈ Finset.Icc 1 (N - 1), W.veluGx (coordA hΔ N Q hQ k).1 (coordA hΔ N Q hQ k).2

noncomputable def wA : A :=
  ∑ k ∈ Finset.Icc 1 (N - 1),
    ((coordA hΔ N Q hQ k).1 * W.veluGx (coordA hΔ N Q hQ k).1 (coordA hΔ N Q hQ k).2 -
      (coordA hΔ N Q hQ k).2 * W.veluGy (coordA hΔ N Q hQ k).1 (coordA hΔ N Q hQ k).2)

noncomputable def model : WeierstrassCurve A :=
  W.veluQuotientOfSums (tA hΔ N Q hQ) (wA hΔ N Q hQ)

theorem injOn_coords_nsmul :
    ∀ k ∈ Finset.Icc 1 (N - 1), ∀ k' ∈ Finset.Icc 1 (N - 1),
      (k • Q).coordsOrZero = (k' • Q).coordsOrZero → k = k' := by
  intro k hk k' hk' h
  rw [Finset.mem_Icc] at hk hk'
  have hne : k • Q ≠ 0 := fun h0 =>
    nsmul_reduce_ne_zero hΔ N Q hQ hk.1 hk.2 (by rw [← map_nsmul, h0, map_zero])
  have hne' : k' • Q ≠ 0 := fun h0 =>
    nsmul_reduce_ne_zero hΔ N Q hQ hk'.1 hk'.2 (by rw [← map_nsmul, h0, map_zero])
  have heq : k • Q = k' • Q := eq_of_coordsOrZero_eq hne hne' h
  have hred : k • reduceHom hΔ Q = k' • reduceHom hΔ Q := by
    rw [← map_nsmul, ← map_nsmul, heq]
  exact nsmul_injOn_Iio_addOrderOf (by rw [Set.mem_Iio, hQ]; omega)
    (by rw [Set.mem_Iio, hQ]; omega) hred

theorem injOn_coords_nsmul_reduce :
    ∀ k ∈ Finset.Icc 1 (N - 1), ∀ k' ∈ Finset.Icc 1 (N - 1),
      (k • reduceHom hΔ Q).coordsOrZero = (k' • reduceHom hΔ Q).coordsOrZero → k = k' := by
  intro k hk k' hk' h
  rw [Finset.mem_Icc] at hk hk'
  have heq : k • reduceHom hΔ Q = k' • reduceHom hΔ Q :=
    eq_of_coordsOrZero_eq (nsmul_reduce_ne_zero hΔ N Q hQ hk.1 hk.2)
      (nsmul_reduce_ne_zero hΔ N Q hQ hk'.1 hk'.2) h
  exact nsmul_injOn_Iio_addOrderOf (by rw [Set.mem_Iio, hQ]; omega)
    (by rw [Set.mem_Iio, hQ]; omega) heq

theorem sum_veluGx_generic :
    ∑ P ∈ (W.map A.subtype).oddOrderSummingSet Q (N - 1),
        (W.map A.subtype).veluGx P.1 P.2 = A.subtype (tA hΔ N Q hQ) := by
  rw [oddOrderSummingSet, Finset.sum_image (injOn_coords_nsmul hΔ N Q hQ), tA, map_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  rw [Finset.mem_Icc] at hk
  rw [(coordA_spec hΔ N Q hQ hk.1 hk.2).1, ← map_veluGx]
  rfl

theorem sum_asymWeight_generic :
    ∑ P ∈ (W.map A.subtype).oddOrderSummingSet Q (N - 1),
        (P.1 * (W.map A.subtype).veluGx P.1 P.2 - P.2 * (W.map A.subtype).veluGy P.1 P.2) =
      A.subtype (wA hΔ N Q hQ) := by
  rw [oddOrderSummingSet, Finset.sum_image (injOn_coords_nsmul hΔ N Q hQ), wA, map_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  rw [Finset.mem_Icc] at hk
  rw [(coordA_spec hΔ N Q hQ hk.1 hk.2).1, ← map_asymWeight]
  rfl

theorem model_map_subtype :
    (model hΔ N Q hQ).map A.subtype = (W.map A.subtype).fullKernelQuotient Q N := by
  rw [model, map_veluQuotientOfSums, fullKernelQuotient, sum_veluGx_generic,
    sum_asymWeight_generic]

theorem sum_veluGx_special :
    ∑ P ∈ (W.map (residue A)).oddOrderSummingSet (reduceHom hΔ Q) (N - 1),
        (W.map (residue A)).veluGx P.1 P.2 = residue A (tA hΔ N Q hQ) := by
  rw [oddOrderSummingSet, Finset.sum_image (injOn_coords_nsmul_reduce hΔ N Q hQ), tA, map_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  rw [Finset.mem_Icc] at hk
  rw [(coordA_spec hΔ N Q hQ hk.1 hk.2).2, ← map_veluGx]

theorem sum_asymWeight_special :
    ∑ P ∈ (W.map (residue A)).oddOrderSummingSet (reduceHom hΔ Q) (N - 1),
        (P.1 * (W.map (residue A)).veluGx P.1 P.2 -
          P.2 * (W.map (residue A)).veluGy P.1 P.2) = residue A (wA hΔ N Q hQ) := by
  rw [oddOrderSummingSet, Finset.sum_image (injOn_coords_nsmul_reduce hΔ N Q hQ), wA, map_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  rw [Finset.mem_Icc] at hk
  rw [(coordA_spec hΔ N Q hQ hk.1 hk.2).2, ← map_asymWeight]

theorem model_map_residue :
    (model hΔ N Q hQ).map (residue A) =
      (W.map (residue A)).fullKernelQuotient (reduceHom hΔ Q) N := by
  rw [model, map_veluQuotientOfSums, fullKernelQuotient, sum_veluGx_special,
    sum_asymWeight_special]

theorem j_clause (hΔ₀ : ((W.map (residue A)).fullKernelQuotient (reduceHom hΔ Q) N).Δ ≠ 0) :
    ∃ (hΔ' : ((W.map A.subtype).fullKernelQuotient Q N).Δ ≠ 0)
      (hmem : @WeierstrassCurve.j L _ ((W.map A.subtype).fullKernelQuotient Q N)
          ⟨isUnit_iff_ne_zero.mpr hΔ'⟩ ∈ A),
      residue A ⟨_, hmem⟩ =
        @WeierstrassCurve.j (ResidueField A) _
          ((W.map (residue A)).fullKernelQuotient (reduceHom hΔ Q) N)
          ⟨isUnit_iff_ne_zero.mpr hΔ₀⟩ := by

  have hΔm : ((model hΔ N Q hQ).map (residue A)).Δ ≠ 0 := by
    rw [model_map_residue]; exact hΔ₀
  have hunit : IsUnit (model hΔ N Q hQ).Δ := (map_residue_Δ_ne_zero_iff _).mp hΔm
  haveI hell : (model hΔ N Q hQ).IsElliptic := ⟨hunit⟩

  have hΔ' : ((W.map A.subtype).fullKernelQuotient Q N).Δ ≠ 0 := by
    rw [← model_map_subtype hΔ N Q hQ, map_Δ]
    intro h0
    apply hunit.ne_zero
    apply A.subtype_injective
    rw [h0, map_zero]
  refine ⟨hΔ', ?_, ?_⟩
  ·
    rw [j_congr (model_map_subtype hΔ N Q hQ).symm ⟨isUnit_iff_ne_zero.mpr hΔ'⟩ inferInstance,
      map_j]
    exact ((model hΔ N Q hQ).j).2
  ·
    have h1 : (⟨@WeierstrassCurve.j L _ ((W.map A.subtype).fullKernelQuotient Q N)
        ⟨isUnit_iff_ne_zero.mpr hΔ'⟩, by
          rw [j_congr (model_map_subtype hΔ N Q hQ).symm ⟨isUnit_iff_ne_zero.mpr hΔ'⟩
            inferInstance, map_j]
          exact ((model hΔ N Q hQ).j).2⟩ : A) = (model hΔ N Q hQ).j := by
      apply Subtype.ext
      show @WeierstrassCurve.j L _ ((W.map A.subtype).fullKernelQuotient Q N)
        ⟨isUnit_iff_ne_zero.mpr hΔ'⟩ = A.subtype (model hΔ N Q hQ).j
      rw [j_congr (model_map_subtype hΔ N Q hQ).symm ⟨isUnit_iff_ne_zero.mpr hΔ'⟩ inferInstance,
        map_j]
    rw [h1, j_congr (model_map_residue hΔ N Q hQ).symm ⟨isUnit_iff_ne_zero.mpr hΔ₀⟩ inferInstance,
      map_j]

theorem main :
    ∃ W' : WeierstrassCurve A,
      W'.map A.subtype = (W.map A.subtype).fullKernelQuotient Q N ∧
      W'.map (residue A) = (W.map (residue A)).fullKernelQuotient (reduceHom hΔ Q) N ∧
      ∀ hΔ₀ : ((W.map (residue A)).fullKernelQuotient (reduceHom hΔ Q) N).Δ ≠ 0,
        ∃ (hΔ' : ((W.map A.subtype).fullKernelQuotient Q N).Δ ≠ 0)
          (hmem : @WeierstrassCurve.j L _ ((W.map A.subtype).fullKernelQuotient Q N)
              ⟨isUnit_iff_ne_zero.mpr hΔ'⟩ ∈ A),
          residue A ⟨_, hmem⟩ =
            @WeierstrassCurve.j (ResidueField A) _
              ((W.map (residue A)).fullKernelQuotient (reduceHom hΔ Q) N)
              ⟨isUnit_iff_ne_zero.mpr hΔ₀⟩ :=
  ⟨model hΔ N Q hQ, model_map_subtype hΔ N Q hQ, model_map_residue hΔ N Q hQ,
    fun hΔ₀ => j_clause hΔ N Q hQ hΔ₀⟩

end Main

end P2MKcA.WidthB2.VeluReduction

open WeierstrassCurve IsLocalRing

universe u in
theorem solution
    {L : Type u} [Field L] [DecidableEq L] {A : ValuationSubring L} [DecidableEq (ResidueField A)]
    {W : WeierstrassCurve A} (hΔ : (W.map (residue A)).Δ ≠ 0)
    (N : ℕ) (Q : (W.map A.subtype).toAffine.Point) (hQ : addOrderOf (reduceHom hΔ Q) = N) :
    ∃ W' : WeierstrassCurve A,
      W'.map A.subtype = (W.map A.subtype).fullKernelQuotient Q N ∧
      W'.map (residue A) = (W.map (residue A)).fullKernelQuotient (reduceHom hΔ Q) N ∧
      ∀ hΔ₀ : ((W.map (residue A)).fullKernelQuotient (reduceHom hΔ Q) N).Δ ≠ 0,
        ∃ (hΔ' : ((W.map A.subtype).fullKernelQuotient Q N).Δ ≠ 0)
          (hmem : @WeierstrassCurve.j L _ ((W.map A.subtype).fullKernelQuotient Q N)
              ⟨isUnit_iff_ne_zero.mpr hΔ'⟩ ∈ A),
          residue A ⟨_, hmem⟩ =
            @WeierstrassCurve.j (ResidueField A) _
              ((W.map (residue A)).fullKernelQuotient (reduceHom hΔ Q) N)
              ⟨isUnit_iff_ne_zero.mpr hΔ₀⟩ :=
  P2MKcA.WidthB2.VeluReduction.main hΔ N Q hQ
