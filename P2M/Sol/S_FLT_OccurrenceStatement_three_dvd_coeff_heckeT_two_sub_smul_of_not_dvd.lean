import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_FormalHecke_Eigensystem
import Definitions.Def_ModularForm_EisensteinChiNegThree
import Definitions.Def_CuspForm_IntegralLattice
import Definitions.Def_PowerSeries_FormalHeckeOperators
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
namespace P2MW.S_FLT_OccurrenceStatement_three_dvd_coeff_heckeT_two_sub_smul_of_not_dvd

open EisensteinWeightOne

namespace LaneB

lemma coeff_e1Chi3In {R : Type*} [CommRing R] (j : ℕ) :
    PowerSeries.coeff j (e1Chi3In R) = if j = 0 then 1 else ((6 * sigmaChi j : ℤ) : R) := by
  simp only [e1Chi3In, e1Chi3, PowerSeries.coeff_map, PowerSeries.coeff_mk]
  split_ifs <;> simp

theorem three_dvd_coeff_mul_e1Chi3In_sub {R : Type*} [CommRing R] (g : PowerSeries R) (n : ℕ) :
    (3 : R) ∣ PowerSeries.coeff n (g * e1Chi3In R) - PowerSeries.coeff n g := by
  classical
  rw [PowerSeries.coeff_mul]
  have hmem : (n, 0) ∈ Finset.HasAntidiagonal.antidiagonal n := by simp
  rw [← Finset.add_sum_erase _ _ hmem, coeff_e1Chi3In, if_pos rfl, mul_one, add_sub_cancel_left]
  refine Finset.dvd_sum fun ij hij => ?_
  obtain ⟨hne, hanti⟩ := Finset.mem_erase.mp hij
  have hj : ij.2 ≠ 0 := by
    intro h0
    apply hne
    have : ij.1 = n := by simpa [h0] using Finset.HasAntidiagonal.mem_antidiagonal.mp hanti
    exact Prod.ext this h0
  rw [coeff_e1Chi3In, if_neg hj]
  refine Dvd.dvd.mul_left ?_ _
  refine ⟨((2 * sigmaChi ij.2 : ℤ) : R), ?_⟩
  push_cast
  ring

theorem three_dvd_coeff_bridgeProduct_sub {R : Type*} [CommRing R] (a : ℕ → R) (m : ℕ) :
    (3 : R) ∣ PowerSeries.coeff m (bridgeProduct a) - a m := by
  have h := three_dvd_coeff_mul_e1Chi3In_sub (PowerSeries.mk a) m
  rwa [PowerSeries.coeff_mk] at h

theorem three_dvd_natCast_sub_chiNegThree_cast (R : Type*) [CommRing R] (ℓ : ℕ) :
    (3 : R) ∣ (ℓ : R) - ((chiNegThree ℓ : ℤ) : R) := by
  have h : (3 : ℤ) ∣ (ℓ : ℤ) - chiNegThree ℓ := by
    simp only [chiNegThree]
    split_ifs <;> omega
  obtain ⟨c, hc⟩ := h
  refine ⟨(c : R), ?_⟩
  have h := congrArg (fun z : ℤ => (z : R)) hc
  push_cast at h
  convert h using 2

theorem three_dvd_coeff_heckeT_two_sub_residual {R : Type*} [CommRing R] (a : ℕ → R)
    {ℓ : ℕ} (eℓ : R)
    (hrec : ∀ n : ℕ, a (ℓ * n) + eℓ * (if ℓ ∣ n then a (n / ℓ) else 0) = a ℓ * a n)
    (n : ℕ) :
    (3 : R) ∣ (PowerSeries.coeff n (PowerSeries.heckeT ℓ 2 (bridgeProduct a))
        - a ℓ * PowerSeries.coeff n (bridgeProduct a))
      - ((ℓ : R) - eℓ) * (if ℓ ∣ n then a (n / ℓ) else 0) := by
  have hA : ∀ m : ℕ, (3 : R) ∣ PowerSeries.coeff m (bridgeProduct a) - a m :=
    three_dvd_coeff_bridgeProduct_sub a
  have hD : (3 : R) ∣ (if ℓ ∣ n then PowerSeries.coeff (n / ℓ) (bridgeProduct a) else 0)
      - (if ℓ ∣ n then a (n / ℓ) else 0) := by
    split
    · exact hA (n / ℓ)
    · simp
  have hkey : (PowerSeries.coeff n (PowerSeries.heckeT ℓ 2 (bridgeProduct a))
        - a ℓ * PowerSeries.coeff n (bridgeProduct a))
      - ((ℓ : R) - eℓ) * (if ℓ ∣ n then a (n / ℓ) else 0)
      = (PowerSeries.coeff (ℓ * n) (bridgeProduct a) - a (ℓ * n))
        + (ℓ : R) * ((if ℓ ∣ n then PowerSeries.coeff (n / ℓ) (bridgeProduct a) else 0)
            - (if ℓ ∣ n then a (n / ℓ) else 0))
        - a ℓ * (PowerSeries.coeff n (bridgeProduct a) - a n) := by
    rw [PowerSeries.coeff_heckeT]
    rw [show (2 : ℕ) - 1 = 1 from rfl, pow_one]
    linear_combination hrec n
  rw [hkey]
  exact dvd_sub (dvd_add (hA (ℓ * n)) (hD.mul_left (ℓ : R))) ((hA n).mul_left (a ℓ))

end LaneB

theorem solution {R : Type*} [CommRing R] {N : ℕ} {a : ℕ → R}
    (heig : FormalHecke.IsEigensystem
      (fun ℓ => if ℓ ∣ N then 0 else ((chiNegThree ℓ : ℤ) : R)) a)
    {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓN : ¬ ℓ ∣ N) (n : ℕ) :
    (3 : R) ∣ PowerSeries.coeff n
      (PowerSeries.heckeT ℓ 2 (bridgeProduct a) - a ℓ • bridgeProduct a) := by
  have hrec : ∀ m : ℕ,
      a (ℓ * m) + ((chiNegThree ℓ : ℤ) : R) * (if ℓ ∣ m then a (m / ℓ) else 0) = a ℓ * a m := by
    simpa only [if_neg hℓN] using heig.2 ℓ hℓ
  have h1 := LaneB.three_dvd_coeff_heckeT_two_sub_residual a ((chiNegThree ℓ : ℤ) : R) hrec n
  have h2 : (3 : R) ∣ ((ℓ : R) - ((chiNegThree ℓ : ℤ) : R)) * (if ℓ ∣ n then a (n / ℓ) else 0) :=
    (LaneB.three_dvd_natCast_sub_chiNegThree_cast R ℓ).mul_right _
  have hmul : (3 : R) ∣ PowerSeries.coeff n (PowerSeries.heckeT ℓ 2 (bridgeProduct a))
      - a ℓ * PowerSeries.coeff n (bridgeProduct a) := by
    have := dvd_add h1 h2
    simpa using this
  have hsm : PowerSeries.coeff n (a ℓ • bridgeProduct a) = a ℓ * PowerSeries.coeff n (bridgeProduct a) := by
    rw [map_smul, smul_eq_mul]
  rw [map_sub, hsm]
  exact hmul
