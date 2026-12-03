import Definitions.Def_AutomorphicForm_AdelicLsXi
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.WithZero
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Module.Synonym
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LaurentSeries
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Definitions.Def_NumberField_AdelicHaar
import Mathlib
import Definitions.Def_NumberField_AdelicLevel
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
namespace P2MW.S_NumberField_AdelicLevel_valued_apply_mul_diagOne_inv_mul_diagOne_mul_le_of_valued_eq

set_option autoImplicit false

open NumberField NumberField.AdelicLevel IsDedekindDomain AutomorphicForm

theorem solution
    (K : Type) [Field K] [NumberField K] (h κ : AdelicGL2 (𝓞 K) K) (hh : glFin (𝓞 K) K h = 1)
    (hκ : glFin (𝓞 K) K κ ∈ finiteIntegralGL2 (𝓞 K) K)
    (t₀ t₁ : (AdeleRing (𝓞 K) K)ˣ) (a₀ a₁ : HeightOneSpectrum (𝓞 K) → ℤ)
    (ht₀ : ∀ v : HeightOneSpectrum (𝓞 K), Valued.v (((t₀ : AdeleRing (𝓞 K) K)).2 v) =
      ((Multiplicative.ofAdd (a₀ v) : Multiplicative ℤ) : WithZero (Multiplicative ℤ)))
    (ht₁ : ∀ v : HeightOneSpectrum (𝓞 K), Valued.v (((t₁ : AdeleRing (𝓞 K) K)).2 v) =
      ((Multiplicative.ofAdd (a₁ v) : Multiplicative ℤ) : WithZero (Multiplicative ℤ)))
    (v : HeightOneSpectrum (𝓞 K)) (i j : Fin 2) :
    Valued.v (((((h * ((diagOne t₀)⁻¹ * (diagOne t₁ * κ)) : AdelicGL2 (𝓞 K) K) :
        Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j)).2 v) ≤
      ((Multiplicative.ofAdd (((a₀ v).natAbs + (a₁ v).natAbs : ℕ) : ℤ) : Multiplicative ℤ) : WithZero (Multiplicative ℤ)) ∧
    Valued.v ((((((h * ((diagOne t₀)⁻¹ * (diagOne t₁ * κ)))⁻¹ : AdelicGL2 (𝓞 K) K) :
        Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j)).2 v) ≤
      ((Multiplicative.ofAdd (((a₀ v).natAbs + (a₁ v).natAbs : ℕ) : ℤ) : Multiplicative ℤ) : WithZero (Multiplicative ℤ)) := by

  set F : AdelicGL2 (𝓞 K) K →* GL (Fin 2) (v.adicCompletion K) :=
    (finComponent (𝓞 K) K v).comp (glFin (𝓞 K) K) with hFdef
  have hF : ∀ (g : AdelicGL2 (𝓞 K) K) (i j : Fin 2),
      ((F g : GL (Fin 2) (v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) i j =
        (((g : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j)).2 v := fun _ _ _ => rfl
  set B : WithZero (Multiplicative ℤ) :=
    ((Multiplicative.ofAdd (((a₀ v).natAbs + (a₁ v).natAbs : ℕ) : ℤ) : Multiplicative ℤ) : WithZero (Multiplicative ℤ)) with hB
  have hFh : F h = 1 := by
    show finComponent (𝓞 K) K v (glFin (𝓞 K) K h) = 1
    rw [hh, map_one]
  obtain ⟨hκi, hκi'⟩ := (mem_finiteIntegralGL2_iff).mp hκ
  have hκ1 : ∀ i j, Valued.v (((F κ : GL (Fin 2) (v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) i j) ≤ 1 :=
    fun i j => by rw [hF]; exact valued_apply_le_one (hκi i j) v
  have hκ1' : ∀ i j, Valued.v ((((F κ)⁻¹ : GL (Fin 2) (v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) i j) ≤ 1 :=
    fun i j => by rw [← map_inv, hF]; exact valued_apply_le_one (hκi' i j) v

  set dv : (v.adicCompletion K) := (((t₀⁻¹ * t₁ : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K)).2 v with hdv
  set dv' : (v.adicCompletion K) := (((t₁⁻¹ * t₀ : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K)).2 v with hdv'
  have hval_inv : ∀ (t : (AdeleRing (𝓞 K) K)ˣ) (z : ℤ), Valued.v (((t : AdeleRing (𝓞 K) K)).2 v) =
      ((Multiplicative.ofAdd z : Multiplicative ℤ) : WithZero (Multiplicative ℤ)) →
      Valued.v ((((t⁻¹ : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K)).2 v) =
        ((Multiplicative.ofAdd (-z) : Multiplicative ℤ) : WithZero (Multiplicative ℤ)) := by
    intro t z ht
    have hmul : Valued.v ((((t⁻¹ : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K)).2 v) * Valued.v (((t : AdeleRing (𝓞 K) K)).2 v) = 1 := by
      rw [← map_mul]
      have : ((((t⁻¹ : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K)).2 v) * (((t : AdeleRing (𝓞 K) K)).2 v) = 1 :=
        congrArg (fun x : AdeleRing (𝓞 K) K => x.2 v) (Units.inv_mul t)
      rw [this, map_one]
    rw [ht] at hmul
    have hne : ((Multiplicative.ofAdd z : Multiplicative ℤ) : WithZero (Multiplicative ℤ)) ≠ 0 := WithZero.coe_ne_zero
    calc Valued.v ((((t⁻¹ : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K)).2 v)
        = Valued.v ((((t⁻¹ : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K)).2 v) *
            ((Multiplicative.ofAdd z : Multiplicative ℤ) : WithZero (Multiplicative ℤ)) *
            (((Multiplicative.ofAdd z : Multiplicative ℤ) : WithZero (Multiplicative ℤ)))⁻¹ := by
              rw [mul_inv_cancel_right₀ hne]
      _ = ((Multiplicative.ofAdd (-z) : Multiplicative ℤ) : WithZero (Multiplicative ℤ)) := by
              rw [hmul, one_mul, ← WithZero.coe_inv, ofAdd_neg]
  have hle_abs : ∀ z : ℤ, ((Multiplicative.ofAdd z : Multiplicative ℤ) : WithZero (Multiplicative ℤ)) ≤
      ((Multiplicative.ofAdd (z.natAbs : ℤ) : Multiplicative ℤ) : WithZero (Multiplicative ℤ)) := fun z =>
    WithZero.coe_le_coe.mpr (Multiplicative.ofAdd_le.mpr (Int.le_natAbs))
  have hdvB : Valued.v dv ≤ B := by
    rw [hdv, Units.val_mul, show ∀ a b : AdeleRing (𝓞 K) K, (a * b).2 v = a.2 v * b.2 v from fun _ _ => rfl, map_mul,
      hval_inv t₀ (a₀ v) (ht₀ v), ht₁ v, ← WithZero.coe_mul, ← ofAdd_add, hB]
    refine WithZero.coe_le_coe.mpr (Multiplicative.ofAdd_le.mpr ?_)
    omega
  have hdv'B : Valued.v dv' ≤ B := by
    rw [hdv', Units.val_mul, show ∀ a b : AdeleRing (𝓞 K) K, (a * b).2 v = a.2 v * b.2 v from fun _ _ => rfl, map_mul,
      hval_inv t₁ (a₁ v) (ht₁ v), ht₀ v, ← WithZero.coe_mul, ← ofAdd_add, hB]
    refine WithZero.coe_le_coe.mpr (Multiplicative.ofAdd_le.mpr ?_)
    omega
  have hB1 : 1 ≤ B := by
    rw [hB, ← WithZero.coe_one, WithZero.coe_le_coe, ← ofAdd_zero, Multiplicative.ofAdd_le]; positivity

  have hdiag : ∀ (t : (AdeleRing (𝓞 K) K)ˣ) (i j : Fin 2),
      ((F (diagOne t) : GL (Fin 2) (v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) i j =
        if i = j then (if i = 0 then ((t : AdeleRing (𝓞 K) K)).2 v else 1) else 0 := by
    intro t i j
    rw [hF, diagOne_coe_apply]
    fin_cases i <;> fin_cases j <;> simp <;> rfl
  have hd_eq : F ((diagOne t₀)⁻¹ * diagOne t₁) = F (diagOne (t₀⁻¹ * t₁)) := by
    symm; congr 1; rw [map_mul, map_inv]
  have hd'_eq : F ((diagOne t₁)⁻¹ * diagOne t₀) = F (diagOne (t₁⁻¹ * t₀)) := by
    symm; congr 1; rw [map_mul, map_inv]
  have hdB : ∀ i j, Valued.v (((F ((diagOne t₀)⁻¹ * diagOne t₁) : GL (Fin 2) (v.adicCompletion K)) :
      Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) i j) ≤ B := by
    intro i j
    rw [hd_eq, hdiag]
    split_ifs
    · exact hdvB
    · rw [map_one]; exact hB1
    · rw [map_zero]; exact zero_le'
  have hd'B : ∀ i j, Valued.v (((F ((diagOne t₁)⁻¹ * diagOne t₀) : GL (Fin 2) (v.adicCompletion K)) :
      Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) i j) ≤ B := by
    intro i j
    rw [hd'_eq, hdiag]
    split_ifs
    · exact hdv'B
    · rw [map_one]; exact hB1
    · rw [map_zero]; exact zero_le'

  have hprod : ∀ (P Q : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) (x y : WithZero (Multiplicative ℤ)),
      (∀ i j, Valued.v (P i j) ≤ x) → (∀ i j, Valued.v (Q i j) ≤ y) → ∀ i j, Valued.v ((P * Q) i j) ≤ x * y := by
    intro P Q x y hP hQ i j
    rw [Matrix.mul_apply, Fin.sum_univ_two]
    refine (Valuation.map_add _ _ _).trans (max_le ?_ ?_) <;> rw [map_mul]
    · exact mul_le_mul' (hP i 0) (hQ 0 j)
    · exact mul_le_mul' (hP i 1) (hQ 1 j)
  constructor
  · have he : F (h * ((diagOne t₀)⁻¹ * (diagOne t₁ * κ))) = F ((diagOne t₀)⁻¹ * diagOne t₁) * F κ := by
      rw [map_mul, hFh, one_mul, ← mul_assoc, map_mul]
    rw [← hF, he, Units.val_mul]
    have := hprod _ _ B 1 hdB hκ1 i j
    rwa [mul_one] at this
  · have he : F ((h * ((diagOne t₀)⁻¹ * (diagOne t₁ * κ)))⁻¹) = (F κ)⁻¹ * F ((diagOne t₁)⁻¹ * diagOne t₀) := by
      rw [map_inv, map_mul, hFh, one_mul, ← mul_assoc, map_mul, mul_inv_rev, map_mul, map_inv, map_mul, map_inv,
        mul_inv_rev, inv_inv]
    rw [← hF, he, Units.val_mul]
    have := hprod _ _ 1 B hκ1' hd'B i j
    rwa [one_mul] at this
