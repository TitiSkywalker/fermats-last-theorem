module
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Data.Num.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Types.Arithmetic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Topology.Category.TopCat.Monoidal
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_Nat_MacaulayPow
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
namespace P2MW.S_Nat_macaulayPow_lt_macaulayPow_of_lt

set_option autoImplicit false

namespace MacMono

open Nat

def top (d a : ℕ) : ℕ := Nat.findGreatest (fun k => k.choose (d + 1) ≤ a) (a + d + 1)

theorem macaulayPow_succ (d a : ℕ) :
    macaulayPow (d + 1) a = (top d a + 1).choose (d + 2) + macaulayPow d (a - (top d a).choose (d + 1)) := by
  rw [macaulayPow, top]

theorem succ_le_choose (d j : ℕ) : j + 1 ≤ (j + d + 1).choose (d + 1) := by
  induction j with
  | zero => simp
  | succ j ih =>
    have h1 : (j + 1 + d + 1).choose (d + 1) = (j + d + 1).choose d + (j + d + 1).choose (d + 1) := by
      rw [show j + 1 + d + 1 = (j + d + 1) + 1 by ring, Nat.choose_succ_succ]
    have h2 : 1 ≤ (j + d + 1).choose d := Nat.choose_pos (by omega)
    omega

theorem le_bound {d a k : ℕ} (h : k.choose (d + 1) ≤ a) : k ≤ a + d + 1 := by
  by_cases hk : k ≤ d
  · omega
  · obtain ⟨j, rfl⟩ : ∃ j, k = j + d + 1 := ⟨k - (d + 1), by omega⟩
    have := succ_le_choose d j
    omega

theorem choose_le_iff (d a k : ℕ) : k.choose (d + 1) ≤ a ↔ k ≤ top d a := by
  constructor
  · intro h
    exact Nat.le_findGreatest (le_bound h) h
  · intro h
    have hspec : (top d a).choose (d + 1) ≤ a :=
      Nat.findGreatest_spec (P := fun k => k.choose (d + 1) ≤ a) (m := 0) (Nat.zero_le _) (by simp)
    exact (Nat.choose_le_choose (d + 1) h).trans hspec

theorem top_choose_le (d a : ℕ) : (top d a).choose (d + 1) ≤ a := (choose_le_iff d a _).2 le_rfl

theorem lt_succ_top_choose (d a : ℕ) : a < (top d a + 1).choose (d + 1) := by
  by_contra h
  have := (choose_le_iff d a (top d a + 1)).1 (not_lt.1 h)
  omega

theorem top_eq {d a k : ℕ} (h₁ : k.choose (d + 1) ≤ a) (h₂ : a < (k + 1).choose (d + 1)) : top d a = k := by
  have hk : k ≤ top d a := (choose_le_iff d a k).1 h₁
  rcases hk.lt_or_eq with hlt | heq
  · exact absurd ((choose_le_iff d a (k + 1)).2 (by omega)) (not_le.2 h₂)
  · exact heq.symm

theorem top_mono (d : ℕ) {a b : ℕ} (h : a ≤ b) : top d a ≤ top d b :=
  (choose_le_iff d b _).1 ((top_choose_le d a).trans h)

theorem macaulayPow_zero_right (d : ℕ) : macaulayPow d 0 = 0 := by
  induction d with
  | zero => rfl
  | succ d ih =>
    have ht : top d 0 = d := top_eq (by simp) (by simp)
    rw [macaulayPow_succ, ht, Nat.choose_succ_self, Nat.choose_succ_self, Nat.sub_zero, ih]

theorem macaulayPow_succ_choose (d K : ℕ) (hK : d ≤ K) :
    macaulayPow (d + 1) (K.choose (d + 1)) = (K + 1).choose (d + 2) := by
  have ht : top d (K.choose (d + 1)) = K := by
    refine top_eq le_rfl ?_
    rw [Nat.choose_succ_succ']
    have : 0 < K.choose d := Nat.choose_pos hK
    omega
  rw [macaulayPow_succ, ht, Nat.sub_self, macaulayPow_zero_right, Nat.add_zero]

theorem macaulayPow_one (a : ℕ) : macaulayPow 1 a = (a + 1).choose 2 := by
  have ht : top 0 a = a := top_eq (by simp) (by simp)
  rw [macaulayPow_succ, ht]
  simp [macaulayPow]

theorem strictMono_succ (d : ℕ) : ∀ a b : ℕ, a < b → macaulayPow (d + 1) a < macaulayPow (d + 1) b := by
  induction d with
  | zero =>
    intro a b hab
    rw [macaulayPow_one, macaulayPow_one]
    have h1 : (a + 1).choose 2 < (a + 2).choose 2 := by
      rw [show a + 2 = (a + 1) + 1 by ring, Nat.choose_succ_succ (a + 1) 1]
      simp
    exact h1.trans_le (Nat.choose_le_choose 2 (by omega))
  | succ d ih =>
    intro a b hab
    rw [macaulayPow_succ (d + 1) a, macaulayPow_succ (d + 1) b]
    have e1 : d + 1 + 1 = d + 2 := rfl
    have e2 : d + 1 + 2 = d + 3 := rfl
    simp only [e1, e2]
    have hka := top_choose_le (d + 1) a
    have hkb := top_choose_le (d + 1) b
    simp only [e1] at hka hkb
    have hmono : top (d + 1) a ≤ top (d + 1) b := top_mono (d + 1) hab.le
    rcases hmono.lt_or_eq with hlt | heq
    ·
      have hra : a - (top (d + 1) a).choose (d + 2) < (top (d + 1) a).choose (d + 1) := by
        have h2 := lt_succ_top_choose (d + 1) a
        rw [e1, Nat.choose_succ_succ'] at h2
        simp only [e1] at h2
        omega

      have hK : d + 1 ≤ top (d + 1) a := by
        by_contra hK
        rw [Nat.choose_eq_zero_of_lt (show top (d + 1) a < d + 1 by omega)] at hra
        omega
      have hrem : macaulayPow (d + 1) (a - (top (d + 1) a).choose (d + 2)) <
          (top (d + 1) a + 1).choose (d + 2) := by
        have := ih _ _ hra
        rwa [macaulayPow_succ_choose d (top (d + 1) a) (by omega)] at this

      have hpascal : (top (d + 1) a + 1 + 1).choose (d + 2 + 1) =
          (top (d + 1) a + 1).choose (d + 2) + (top (d + 1) a + 1).choose (d + 2 + 1) :=
        Nat.choose_succ_succ' _ _
      have e3 : d + 2 + 1 = d + 3 := rfl
      simp only [e3] at hpascal
      have hle : (top (d + 1) a + 1 + 1).choose (d + 3) ≤ (top (d + 1) b + 1).choose (d + 3) :=
        Nat.choose_le_choose _ (by omega)
      omega
    ·
      have hr : a - (top (d + 1) a).choose (d + 2) < b - (top (d + 1) b).choose (d + 2) := by
        rw [← heq]; omega
      have := ih _ _ hr
      rw [heq] at this ⊢
      omega

theorem macaulayPow_strictMono {d : ℕ} (hd : 1 ≤ d) {a b : ℕ} (h : a < b) :
    macaulayPow d a < macaulayPow d b := by
  obtain ⟨d, rfl⟩ : ∃ e, d = e + 1 := ⟨d - 1, by omega⟩
  exact strictMono_succ d a b h

end MacMono

theorem solution {d : ℕ} (hd : 1 ≤ d) {a b : ℕ} (h : a < b) :
    Nat.macaulayPow d a < Nat.macaulayPow d b :=
  MacMono.macaulayPow_strictMono hd h
