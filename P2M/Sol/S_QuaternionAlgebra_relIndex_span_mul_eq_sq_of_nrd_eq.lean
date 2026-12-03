import Batteries.Data.BitVec.Lemmas
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Rat.Star
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib
import Definitions.Def_CerednikDrinfeld_Ribbon
import Definitions.Def_QuaternionAlgebra_ReducedNorm
import Definitions.Def_ModularCurve_ComponentGroup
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
namespace P2MW.S_QuaternionAlgebra_relIndex_span_mul_eq_sq_of_nrd_eq

set_option autoImplicit false

open scoped Quaternion MatrixGroups Pointwise
open QuaternionAlgebra CerednikDrinfeld

namespace IndexNrdAux
set_option maxHeartbeats 16000000 in

theorem det4 {R : Type} [CommRing R] (M : Matrix (Fin 4) (Fin 4) R) :
    M.det = M 0 0 * (M 1 1 * M 2 2 * M 3 3 - M 1 1 * M 2 3 * M 3 2 - M 1 2 * M 2 1 * M 3 3 + M 1 2 * M 2 3 * M 3 1 + M 1 3 * M 2 1 * M 3 2 - M 1 3 * M 2 2 * M 3 1)
          - M 0 1 * (M 1 0 * M 2 2 * M 3 3 - M 1 0 * M 2 3 * M 3 2 - M 1 2 * M 2 0 * M 3 3 + M 1 2 * M 2 3 * M 3 0 + M 1 3 * M 2 0 * M 3 2 - M 1 3 * M 2 2 * M 3 0)
          + M 0 2 * (M 1 0 * M 2 1 * M 3 3 - M 1 0 * M 2 3 * M 3 1 - M 1 1 * M 2 0 * M 3 3 + M 1 1 * M 2 3 * M 3 0 + M 1 3 * M 2 0 * M 3 1 - M 1 3 * M 2 1 * M 3 0)
          - M 0 3 * (M 1 0 * M 2 1 * M 3 2 - M 1 0 * M 2 2 * M 3 1 - M 1 1 * M 2 0 * M 3 2 + M 1 1 * M 2 2 * M 3 0 + M 1 2 * M 2 0 * M 3 1 - M 1 2 * M 2 1 * M 3 0) := by
  rw [Matrix.det_succ_row_zero]
  simp only [Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply]
  simp [Fin.succAbove, Fin.succ, Fin.lt_def]
  ring

set_option maxHeartbeats 6400000 in

theorem det_mulRight (a b : ℚ) (x : ℍ[ℚ, a, b]) :
    LinearMap.det (LinearMap.mulRight ℚ x : ℍ[ℚ, a, b] →ₗ[ℚ] ℍ[ℚ, a, b]) = nrd x ^ 2 := by
  classical
  rw [← LinearMap.det_toMatrix (QuaternionAlgebra.basisOneIJK a 0 b)]
  have hM : LinearMap.toMatrix (basisOneIJK a 0 b) (basisOneIJK a 0 b) (LinearMap.mulRight ℚ x) =
      !![x.re, a * x.imI, b * x.imJ, -(a * b) * x.imK;
         x.imI, x.re, -b * x.imK, b * x.imJ;
         x.imJ, a * x.imK, x.re, -a * x.imI;
         x.imK, x.imJ, -x.imI, x.re] := by
    ext i j
    rw [LinearMap.toMatrix_apply, coe_basisOneIJK_repr]
    fin_cases i <;> fin_cases j <;>
      simp [basisOneIJK, LinearMap.mulRight_apply] <;> ring
  rw [hM, det4]
  simp [nrd]
  ring

theorem mul_star_eq_nrd {a b : ℚ} (x : ℍ[ℚ, a, b]) : x * star x = ((nrd x : ℚ) : ℍ[ℚ, a, b]) := by
  rw [QuaternionAlgebra.mul_star_eq_coe]
  congr 1
  simp [nrd]
  ring

theorem star_mul_eq_nrd {a b : ℚ} (x : ℍ[ℚ, a, b]) : star x * x = ((nrd x : ℚ) : ℍ[ℚ, a, b]) := by
  have := mul_star_eq_nrd (star x)
  rw [star_star] at this
  rw [this]
  congr 1
  simp [nrd]

end IndexNrdAux

open IndexNrdAux in
set_option maxHeartbeats 6400000 in
set_option synthInstance.maxHeartbeats 800000 in
theorem solution
    {a b : ℚ} (A : Submodule ℤ ℍ[ℚ, a, b]) (hAfg : A.FG) (hAspan : Submodule.span ℚ (A : Set ℍ[ℚ, a, b]) = ⊤)
    (x : ℍ[ℚ, a, b]) (hx : ∀ y ∈ A, y * x ∈ A) (n : ℕ) (hn : nrd x = (n : ℚ) ∨ nrd x = -(n : ℚ)) :
    (Submodule.span ℤ ((fun y : ℍ[ℚ, a, b] => y * x) '' (A : Set ℍ[ℚ, a, b]))).toAddSubgroup.relIndex A.toAddSubgroup = n ^ 2 := by
  classical

  let Rx : ℍ[ℚ, a, b] →ₗ[ℚ] ℍ[ℚ, a, b] := LinearMap.mulRight ℚ x
  let RxZ : ℍ[ℚ, a, b] →ₗ[ℤ] ℍ[ℚ, a, b] := Rx.restrictScalars ℤ
  have hRx : ∀ y, RxZ y = y * x := fun _ => rfl
  set L₁ : Submodule ℤ ℍ[ℚ, a, b] := Submodule.span ℤ ((fun y : ℍ[ℚ, a, b] => y * x) '' (A : Set ℍ[ℚ, a, b])) with hL₁
  have hL₁map : L₁ = A.map RxZ := by
    rw [hL₁, show (fun y : ℍ[ℚ, a, b] => y * x) = (RxZ : ℍ[ℚ, a, b] → ℍ[ℚ, a, b]) from rfl, Submodule.span_image,
      Submodule.span_eq]
  have hL₁le : L₁ ≤ A := by
    rw [hL₁map, Submodule.map_le_iff_le_comap]
    intro y hy; exact hx y hy
  have hnrd_sq : nrd x ^ 2 = ((n : ℚ)) ^ 2 := by
    rcases hn with h | h <;> rw [h] <;> ring

  haveI : Module.Finite ℤ ↥A := Module.Finite.iff_fg.mpr hAfg
  haveI hH : NoZeroSMulDivisors ℤ ℍ[ℚ, a, b] := ⟨fun {c y} h => by
    by_cases hc : c = 0
    · exact Or.inl hc
    · right
      have : (c : ℚ) • y = 0 := by rwa [Int.cast_smul_eq_zsmul]
      exact (smul_eq_zero.mp this).resolve_left (by exact_mod_cast hc)⟩
  haveI : Module.IsTorsionFree ℤ ↥A := inferInstance
  haveI : Module.Free ℤ ↥A := Module.free_of_finite_type_torsion_free'

  have hA0 : A ≠ ⊥ := by
    intro h
    have : (Submodule.span ℚ ((⊥ : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b])) = ⊤ := by rw [← h]; exact hAspan
    rw [Submodule.bot_coe, Submodule.span_singleton_eq_bot.mpr rfl] at this
    exact bot_ne_top this
  by_cases hnrd : nrd x = 0
  ·
    have hn0 : n = 0 := by
      rcases hn with h | h
      · exact_mod_cast (h ▸ hnrd : ((n : ℚ)) = 0)
      · have : ((n : ℚ)) = 0 := by rw [hnrd] at h; linarith
        exact_mod_cast this
    subst hn0
    rw [pow_two, mul_zero]

    have hnotsurj : ¬ Function.Surjective Rx := by
      intro hs
      have hinj : Function.Injective Rx := LinearMap.injective_iff_surjective.mpr hs
      have h1 : Rx (star x) = 0 := by
        show star x * x = 0
        rw [star_mul_eq_nrd, hnrd]; simp
      have h2 : star x = 0 := hinj (by rw [h1, map_zero])
      have h3 : x = 0 := by rw [← star_star x, h2, star_zero]
      have h4 : Rx 1 = 0 := by show (1 : ℍ[ℚ, a, b]) * x = 0; rw [h3, mul_zero]
      exact one_ne_zero (hinj (by rw [h4, map_zero]))

    by_contra hne
    have hmem : ∀ y ∈ A, ((L₁.toAddSubgroup.addSubgroupOf A.toAddSubgroup).index : ℤ) • y ∈ L₁ := by
      intro y hy
      have := AddSubgroup.nsmul_index_mem (L₁.toAddSubgroup.addSubgroupOf A.toAddSubgroup) ⟨y, hy⟩
      rw [AddSubgroup.mem_addSubgroupOf] at this
      simpa using this
    set m : ℕ := (L₁.toAddSubgroup.addSubgroupOf A.toAddSubgroup).index with hm
    have hm0 : (m : ℚ) ≠ 0 := by exact_mod_cast hne
    have hspan : Submodule.span ℚ (A : Set ℍ[ℚ, a, b]) ≤ (LinearMap.range Rx) := by
      rw [Submodule.span_le]
      intro y hy
      have hmy : ((m : ℤ)) • y ∈ L₁ := hmem y hy
      rw [hL₁map] at hmy
      obtain ⟨z, hz, hzy⟩ := hmy
      refine ⟨(m : ℚ)⁻¹ • z, ?_⟩
      rw [map_smul]
      show (m : ℚ)⁻¹ • (z * x) = y
      rw [show z * x = ((m : ℤ)) • y from hzy, ← Int.cast_smul_eq_zsmul ℚ, smul_smul]
      simp [hm0]
    rw [hAspan, top_le_iff] at hspan
    exact hnotsurj (LinearMap.range_eq_top.mp hspan)
  ·
    have hinjH : Function.Injective RxZ := by
      intro y z hyz
      have h : (y - z) * x = 0 := by rw [sub_mul]; exact sub_eq_zero.mpr hyz
      have : (y - z) * x * star x = 0 := by rw [h, zero_mul]
      rw [mul_assoc, mul_star_eq_nrd, QuaternionAlgebra.mul_coe_eq_smul, smul_eq_zero] at this
      rcases this with h0 | h0
      · exact absurd h0 hnrd
      · exact sub_eq_zero.mp h0

    let φ : ↥A →ₗ[ℤ] ↥A := RxZ.restrict (p := A) (q := A) (fun y hy => hx y hy)
    let eL : ↥A ≃ₗ[ℤ] ↥L₁ := (Submodule.equivMapOfInjective RxZ hinjH A).trans (LinearEquiv.ofEq _ _ hL₁map.symm)
    have heL : ∀ y : ↥A, ((eL y : ↥L₁) : ℍ[ℚ, a, b]) = (y : ℍ[ℚ, a, b]) * x := fun _ => rfl

    let ι := Fin (Module.finrank ℤ ↥A)
    let bA : Module.Basis ι ℤ ↥A := Module.finBasis ℤ ↥A
    have hA2 : A = AddSubgroup.toIntSubmodule A.toAddSubgroup := by
      rw [Submodule.toIntSubmodule_toAddSubgroup, Submodule.restrictScalars_self]
    have hL2 : L₁ = AddSubgroup.toIntSubmodule L₁.toAddSubgroup := by
      rw [Submodule.toIntSubmodule_toAddSubgroup, Submodule.restrictScalars_self]
    let b₂ : Module.Basis ι ℤ ↥(AddSubgroup.toIntSubmodule A.toAddSubgroup) := bA.map (LinearEquiv.ofEq _ _ hA2)
    let b₁ : Module.Basis ι ℤ ↥(AddSubgroup.toIntSubmodule L₁.toAddSubgroup) := (bA.map eL).map (LinearEquiv.ofEq _ _ hL2)
    rw [AddSubgroup.relIndex_eq_natAbs_det L₁.toAddSubgroup A.toAddSubgroup hL₁le b₁ b₂]

    have hdet1 : b₂.det (fun i => ⟨((b₁ i : ↥(AddSubgroup.toIntSubmodule L₁.toAddSubgroup)) : ℍ[ℚ, a, b]),
        hL₁le (b₁ i).2⟩) = LinearMap.det φ := by
      rw [Module.Basis.det_map]
      have : ((LinearEquiv.ofEq _ _ hA2).symm ∘ fun i => (⟨((b₁ i : ↥(AddSubgroup.toIntSubmodule L₁.toAddSubgroup)) : ℍ[ℚ, a, b]),
          hL₁le (b₁ i).2⟩ : ↥(AddSubgroup.toIntSubmodule A.toAddSubgroup))) = φ ∘ bA := by
        funext i
        apply Subtype.ext
        rfl
      rw [this, Module.Basis.det_comp, Module.Basis.det_self, mul_one]
    rw [hdet1]

    have hli : LinearIndependent ℚ (fun i => ((bA i : ↥A) : ℍ[ℚ, a, b])) := by
      rw [← LinearIndependent.iff_fractionRing ℤ ℚ]
      exact bA.linearIndependent.map' A.subtype (Submodule.ker_subtype A)
    have hsp : ⊤ ≤ Submodule.span ℚ (Set.range fun i => ((bA i : ↥A) : ℍ[ℚ, a, b])) := by
      rw [← hAspan, Submodule.span_le]
      intro y hy
      have : (⟨y, hy⟩ : ↥A) ∈ Submodule.span ℤ (Set.range bA) := by rw [bA.span_eq]; trivial
      have := Submodule.apply_mem_span_image_of_mem_span A.subtype this
      rw [← Set.range_comp] at this
      exact Submodule.span_subset_span ℤ ℚ _ this
    let bQ : Module.Basis ι ℚ ℍ[ℚ, a, b] := Module.Basis.mk hli hsp
    have hbQ : ∀ i, bQ i = ((bA i : ↥A) : ℍ[ℚ, a, b]) := fun i => Module.Basis.mk_apply hli hsp i
    have hmat : LinearMap.toMatrix bQ bQ Rx = (LinearMap.toMatrix bA bA φ).map (fun z : ℤ => (z : ℚ)) := by
      ext i j
      rw [Matrix.map_apply, LinearMap.toMatrix_apply, LinearMap.toMatrix_apply]

      have hsum : Rx (bQ j) = ∑ k, ((bA.repr (φ (bA j)) k : ℤ) : ℚ) • bQ k := by
        have := bA.sum_repr (φ (bA j))
        have h' := congrArg (fun z : ↥A => (z : ℍ[ℚ, a, b])) this
        simp only [Submodule.coe_sum, Submodule.coe_smul_of_tower] at h'
        rw [hbQ]
        show ((bA j : ↥A) : ℍ[ℚ, a, b]) * x = _
        rw [show ((bA j : ↥A) : ℍ[ℚ, a, b]) * x = ((φ (bA j) : ↥A) : ℍ[ℚ, a, b]) from rfl, ← h']
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [hbQ, Int.cast_smul_eq_zsmul]
      rw [hsum, map_sum]
      simp only [map_smul, Module.Basis.repr_self, Finsupp.smul_single, smul_eq_mul, mul_one,
        Finset.sum_apply', Finsupp.single_apply]
      rw [Finset.sum_eq_single_of_mem i (Finset.mem_univ i) (fun k _ hk => if_neg hk), if_pos rfl]
    have hdetQ : ((LinearMap.det φ : ℤ) : ℚ) = nrd x ^ 2 := by
      rw [← det_mulRight, ← LinearMap.det_toMatrix bQ, hmat, ← LinearMap.det_toMatrix bA]
      exact Int.cast_det _
    rw [hnrd_sq] at hdetQ
    have hZ : LinearMap.det φ = ((n : ℤ)) ^ 2 := by exact_mod_cast hdetQ
    rw [hZ, Int.natAbs_pow, Int.natAbs_natCast]
