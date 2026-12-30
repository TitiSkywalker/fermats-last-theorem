module
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.GroupTheory.PushoutI
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.LocallyConstant.Algebra
import Std.Time.DateTime.WallTime
import Mathlib
import Definitions.Def_ModularCurve_WeierstrassLevelCarrier
public import Definitions.Def_ModularCurve_WeierstrassGamma0Sqf
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_IsTwoKernel_exists_moduleFinite_represents

set_option autoImplicit false

universe u

open Polynomial

theorem solution
    {B : Type u} [CommRing B] (W : WeierstrassCurve B) (h2 : IsUnit ((2 : ℕ) : B)) :
    ∃ (C : Type u) (_ : CommRing C) (_ : Algebra B C) (_ : Module.Finite B C) (hᵤ : Polynomial C)
      (_ : (W.map (algebraMap B C)).IsTwoKernel hᵤ),
      ∀ (T : Type u) [CommRing T] (φ : B →+* T) (h : Polynomial T),
        (W.map φ).IsTwoKernel h ↔
          ∃! ψ : C →+* T, ψ.comp (algebraMap B C) = φ ∧ hᵤ.map ψ = h := by
  classical

  have h4 : IsUnit ((4 : B)) := by
    have h22 := h2.mul h2
    have : ((2 : ℕ) : B) * ((2 : ℕ) : B) = 4 := by norm_num
    rwa [this] at h22
  obtain ⟨w, hw⟩ : ∃ w : B, w * 4 = 1 := h4.exists_left_inv
  have hwC : C w * C (4 : B) = 1 := by rw [← C_mul, hw, C_1]
  let p₂ : B[X] := C w * C W.b₂ * X ^ 2 + C w * C (2 * W.b₄) * X + C w * C W.b₆
  let F : B[X] := X ^ 3 + p₂
  have hFdef : C w * W.Ψ₂Sq = F := by
    simp only [F, WeierstrassCurve.Ψ₂Sq]
    linear_combination (X ^ 3 : B[X]) * hwC
  have hΨF : W.Ψ₂Sq = C (4 : B) * F := by
    rw [← hFdef, ← mul_assoc, mul_comm (C (4:B)), hwC, one_mul]
  have hp₂ : p₂.degree < 3 := by
    have : p₂.degree ≤ 2 := by
      simp only [p₂]
      rw [show C w * C W.b₂ * X ^ 2 + C w * C (2 * W.b₄) * X + C w * C W.b₆ =
          C (w * W.b₂) * X ^ 2 + C (w * (2 * W.b₄)) * X + C (w * W.b₆) by simp only [C_mul]]
      exact degree_quadratic_le
    exact lt_of_le_of_lt this (by exact_mod_cast (show (2 : ℕ) < 3 by norm_num))
  have hFm : F.Monic := monic_X_pow_add hp₂

  refine ⟨AdjoinRoot F, inferInstance, inferInstance, hFm.finite_adjoinRoot, X - C (AdjoinRoot.root F), ?_, ?_⟩
  ·
    refine ⟨natDegree_X_sub_C_le _, by simp [coeff_C], ?_⟩
    rw [WeierstrassCurve.map_Ψ₂Sq, dvd_iff_isRoot, hΨF, Polynomial.map_mul, map_C, IsRoot, eval_mul,
      AdjoinRoot.algebraMap_eq, (AdjoinRoot.isRoot_root F), mul_zero]
  ·
    intro T _ φ h
    constructor
    · intro hh

      have hh1 := hh.natDegree_le
      have hh2 := hh.coeff_eq_one
      set r : T := - h.coeff 0 with hr
      have hhr : h = X - C r := by
        rw [eq_X_add_C_of_natDegree_le_one hh1, hh2, C_1, one_mul, hr, C_neg, sub_neg_eq_add]

      have hroot : F.eval₂ φ r = 0 := by
        have hd := hh.dvd_Ψ₂Sq
        rw [WeierstrassCurve.map_Ψ₂Sq, hhr, dvd_iff_isRoot, IsRoot] at hd
        rw [eval₂_eq_eval_map]
        have : F.map φ = C (φ w) * (W.Ψ₂Sq.map φ) := by rw [← hFdef, Polynomial.map_mul, map_C]
        rw [this, eval_mul, hd, mul_zero]
      refine ⟨AdjoinRoot.lift φ r hroot, ⟨?_, ?_⟩, ?_⟩
      · ext b
        simp [AdjoinRoot.algebraMap_eq]
      · rw [Polynomial.map_sub, map_X, map_C, AdjoinRoot.lift_root, hhr]
      · rintro ψ ⟨hψc, hψh⟩
        have hψr : ψ (AdjoinRoot.root F) = r := by
          rw [Polynomial.map_sub, map_X, map_C, hhr, sub_right_inj, C_inj] at hψh
          exact hψh
        letI : Algebra B T := φ.toAlgebra
        let g₁ : AdjoinRoot F →ₐ[B] T :=
          { toRingHom := ψ, commutes' := fun b => by
              show ψ (algebraMap B (AdjoinRoot F) b) = φ b
              rw [← RingHom.comp_apply, hψc] }
        let g₂ : AdjoinRoot F →ₐ[B] T :=
          { toRingHom := AdjoinRoot.lift φ r hroot, commutes' := fun b => by
              show AdjoinRoot.lift φ r hroot (algebraMap B (AdjoinRoot F) b) = φ b
              rw [AdjoinRoot.algebraMap_eq]; exact AdjoinRoot.lift_of hroot }
        have : g₁ = g₂ := AdjoinRoot.algHom_ext (by
          show ψ (AdjoinRoot.root F) = AdjoinRoot.lift φ r hroot (AdjoinRoot.root F)
          rw [hψr, AdjoinRoot.lift_root])
        exact congrArg AlgHom.toRingHom this
    · rintro ⟨ψ, ⟨hψc, hψh⟩, -⟩
      rw [← hψc, ← hψh, ← WeierstrassCurve.map_map]
      refine WeierstrassCurve.IsTwoKernel.map _ ψ ⟨natDegree_X_sub_C_le _, by simp [coeff_C], ?_⟩
      rw [WeierstrassCurve.map_Ψ₂Sq, dvd_iff_isRoot, hΨF, Polynomial.map_mul, map_C, IsRoot, eval_mul,
        AdjoinRoot.algebraMap_eq, (AdjoinRoot.isRoot_root F), mul_zero]
