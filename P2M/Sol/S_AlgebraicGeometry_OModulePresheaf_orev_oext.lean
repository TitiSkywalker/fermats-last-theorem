import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Data.Pi.Interval
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechCup
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCochainPullback
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechOrdered
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechReversal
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
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_orev_oext

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace OrevOextAux

open Equiv

theorem sign_revPerm (n : ℕ) :
    Equiv.Perm.sign (Fin.revPerm : Equiv.Perm (Fin (n + 1))) = (-1) ^ (n * (n + 1) / 2) := by
  rw [Equiv.Perm.sign_eq_prod_prod_Iio]
  have hj : ∀ j : Fin (n + 1),
      (∏ i ∈ Finset.Iio j, (if (Fin.revPerm : Equiv.Perm (Fin (n + 1))) i < Fin.revPerm j then (1 : ℤˣ) else -1)) =
        (-1) ^ (j : ℕ) := by
    intro j
    have hij : ∀ i ∈ Finset.Iio j,
        (if (Fin.revPerm : Equiv.Perm (Fin (n + 1))) i < Fin.revPerm j then (1 : ℤˣ) else -1) = -1 := by
      intro i hi
      rw [Finset.mem_Iio] at hi
      rw [if_neg]
      rw [Fin.revPerm_apply, Fin.revPerm_apply, not_lt]
      exact Fin.rev_le_rev.2 hi.le
    rw [Finset.prod_congr rfl hij, Finset.prod_const, Fin.card_Iio]
  rw [Finset.prod_congr rfl (fun j _ => hj j)]
  refine (Finset.prod_pow_eq_pow_sum Finset.univ (fun j : Fin (n + 1) => (j : ℕ)) (-1 : ℤˣ)).trans ?_
  rw [Fin.sum_univ_eq_sum_range (fun j => j) (n + 1), Finset.sum_range_id, Nat.add_sub_cancel, Nat.mul_comm]

theorem negOne_pow_mul_self (m : ℕ) : ((-1 : ℤ) ^ m) * ((-1 : ℤ) ^ m) = 1 := by
  rw [← pow_add, ← two_mul, pow_mul, neg_one_sq, one_pow]

theorem val_negOne_pow (m : ℕ) : (((-1 : ℤˣ) ^ m : ℤˣ) : ℤ) = (-1 : ℤ) ^ m := by
  have h1 : (((-1 : ℤˣ) ^ m : ℤˣ) : ℤ) = ((-1 : ℤˣ) : ℤ) ^ m := Units.val_pow_eq_pow_val _ _
  rw [h1, Units.val_neg, Units.val_one]

variable {ι : Type*} [LinearOrder ι] {n : ℕ}

theorem sort_comp_rev (t : Fin (n + 1) → ι) (hinj : Function.Injective t) :
    Tuple.sort (t ∘ Fin.rev) = Fin.revPerm * Tuple.sort t := by
  symm
  rw [Tuple.eq_sort_iff]
  refine ⟨?_, ?_⟩
  · intro x y hxy
    show t (Fin.rev (Fin.rev (Tuple.sort t x))) ≤ t (Fin.rev (Fin.rev (Tuple.sort t y)))
    rw [Fin.rev_rev, Fin.rev_rev]
    exact Tuple.monotone_sort t hxy
  · intro x y hxy heq
    exact absurd ((Fin.revPerm * Tuple.sort t).injective ((hinj.comp Fin.rev_injective) heq) ▸ hxy) (lt_irrefl _)

theorem sorted_comp_rev (t : Fin (n + 1) → ι) :
    (t ∘ Fin.rev) ∘ Tuple.sort (t ∘ Fin.rev) = t ∘ Tuple.sort t :=
  Tuple.comp_perm_comp_sort_eq_comp_sort (f := t) (σ := Fin.revPerm)

end OrevOextAux

open AlgebraicGeometry.OModulePresheaf AlgebraicGeometry.Scheme.OrderedAffineCover OrevOextAux in
theorem solution
    {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (CommRingCat.of R)}
    (F : OModulePresheaf π) (K : V.OrderedAffineCover) (n : ℕ) (z : F.cochain K n) :
    F.orev K n (F.oext K n z) = F.oext K n z := by
  classical
  funext t
  rw [orev_apply]
  by_cases hinj : Function.Injective t
  · have hinj' : Function.Injective (t ∘ Fin.rev) := hinj.comp Fin.rev_injective
    rw [oext_apply_of_injective _ _ _ _ _ hinj', oext_apply_of_injective _ _ _ _ _ hinj, map_zsmul, smul_smul,
      F.res_res]
    have hS : K.osort (t ∘ Fin.rev) hinj' = K.osort t hinj := Subtype.ext (sorted_comp_rev t)
    have key : ∀ (S S' : K.Idx n), S' = S → ∀ (h : K.ointer t ≤ K.inter S) (h' : K.ointer t ≤ K.inter S'),
        F.res h' (z S') = F.res h (z S) := by
      intro S S' e; subst e; intro h h'; rfl
    rw [key _ _ hS (K.ointer_le_inter_osort t hinj)]
    congr 1
    rw [sort_comp_rev t hinj, Equiv.Perm.sign_mul, sign_revPerm, Units.val_mul, val_negOne_pow, ← mul_assoc,
      negOne_pow_mul_self, one_mul]
  · have hinj' : ¬ Function.Injective (t ∘ Fin.rev) := fun h => hinj (by
      have := h.comp Fin.rev_injective
      rwa [K.comp_rev_comp_rev t] at this)
    rw [oext_apply_of_not_injective _ _ _ _ _ hinj', oext_apply_of_not_injective _ _ _ _ _ hinj, map_zero, smul_zero]
