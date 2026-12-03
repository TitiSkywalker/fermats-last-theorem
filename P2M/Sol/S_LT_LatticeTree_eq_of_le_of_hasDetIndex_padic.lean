import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.TotallySplit
import Mathlib
import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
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
namespace P2MW.S_LT_LatticeTree_eq_of_le_of_hasDetIndex_padic

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega LT.LatticeTree

open scoped PadicInt Padic

namespace B28QBCA
open LT.LatticeTree

theorem isInteger_entries_of_latticeMap_le (p : ℕ) [Fact p.Prime]
    (h : Matrix.GeneralLinearGroup (Fin 2) ℚ_[p])
    (hle : latticeMap h (stdLattice ℤ_[p] ℚ_[p]) ≤ stdLattice ℤ_[p] ℚ_[p]) (i j : Fin 2) :
    IsLocalization.IsInteger ℤ_[p] ((h : Matrix (Fin 2) (Fin 2) ℚ_[p]) i j) := by
  have hmem : (Matrix.mulVec (h : Matrix (Fin 2) (Fin 2) ℚ_[p]) (Pi.single j 1 : Fin 2 → ℚ_[p])) ∈ stdLattice ℤ_[p] ℚ_[p] :=
    hle (mulVec_mem_latticeMap (single_one_mem_stdLattice ℤ_[p] ℚ_[p] j))
  have := (mem_stdLattice ℤ_[p] ℚ_[p]).mp hmem i
  rwa [Matrix.mulVec_single_one] at this

end B28QBCA

open B28QBCA in
theorem solution
    (p : ℕ) [Fact p.Prime] (N N' : Submodule ℤ_[p] (Fin 2 → ℚ_[p])) (hle : N ≤ N') (e : ℤ)
    (hN : HasDetIndex (K := ℚ_[p]) (p : ℤ_[p]) N e) (hN' : HasDetIndex (K := ℚ_[p]) (p : ℤ_[p]) N' e) :
    N = N' := by
  classical
  obtain ⟨g, hg, u, hu⟩ := hN
  obtain ⟨g', hg', u', hu'⟩ := hN'
  set h : Matrix.GeneralLinearGroup (Fin 2) ℚ_[p] := g'⁻¹ * g with hh

  have hhle : latticeMap h (stdLattice ℤ_[p] ℚ_[p]) ≤ stdLattice ℤ_[p] ℚ_[p] := by
    have := latticeMap_mono g'⁻¹ (hg.symm ▸ hg'.symm ▸ hle : latticeMap g (stdLattice ℤ_[p] ℚ_[p]) ≤
      latticeMap g' (stdLattice ℤ_[p] ℚ_[p]))
    rwa [latticeMap_inv_latticeMap, ← latticeMap_mul] at this

  have hint := isInteger_entries_of_latticeMap_le p h hhle
  choose h₀f hh₀f using hint
  set h₀ : Matrix (Fin 2) (Fin 2) ℤ_[p] := Matrix.of h₀f with hh₀
  have hmap : h₀.map (algebraMap ℤ_[p] ℚ_[p]) = (h : Matrix (Fin 2) (Fin 2) ℚ_[p]) := by
    ext i j
    simp only [Matrix.map_apply, hh₀, Matrix.of_apply]
    exact hh₀f i j

  have hp0 : (algebraMap ℤ_[p] ℚ_[p] (p : ℤ_[p])) ≠ 0 := by
    rw [map_natCast]; exact_mod_cast (Fact.out : p.Prime).ne_zero
  have hdet : algebraMap ℤ_[p] ℚ_[p] h₀.det = algebraMap ℤ_[p] ℚ_[p] (u * u'⁻¹ : ℤ_[p]ˣ) := by
    rw [RingHom.map_det, RingHom.mapMatrix_apply, hmap]
    have e1 : ((h : Matrix (Fin 2) (Fin 2) ℚ_[p])).det =
        ((Matrix.GeneralLinearGroup.det g : ℚ_[p]ˣ) : ℚ_[p]) *
          (((Matrix.GeneralLinearGroup.det g' : ℚ_[p]ˣ) : ℚ_[p]))⁻¹ := by
      rw [hh, Units.val_mul, Matrix.det_mul, Matrix.coe_units_inv, Matrix.det_nonsing_inv,
        Ring.inverse_eq_inv', mul_comm]
      rfl
    rw [e1, hu, hu', Units.val_mul, map_mul, map_units_inv]
    have hu'0 : algebraMap ℤ_[p] ℚ_[p] (u' : ℤ_[p]) ≠ 0 :=
      (IsFractionRing.injective ℤ_[p] ℚ_[p]).ne_iff.mpr (Units.ne_zero u') |>.trans_eq (map_zero _) |> fun h => by
        intro h0; exact (Units.ne_zero u') ((IsFractionRing.injective ℤ_[p] ℚ_[p]) (h0.trans (map_zero _).symm))
    have hpe : (algebraMap ℤ_[p] ℚ_[p] (p : ℤ_[p])) ^ e ≠ 0 := zpow_ne_zero e hp0
    field_simp
  have hdetu : IsUnit h₀.det := by
    have hinj : Function.Injective (algebraMap ℤ_[p] ℚ_[p]) := IsFractionRing.injective ℤ_[p] ℚ_[p]
    rw [hinj hdet]
    exact Units.isUnit _

  have hrange : h ∈ (Matrix.GeneralLinearGroup.map (n := Fin 2) (algebraMap ℤ_[p] ℚ_[p])).range := by
    obtain ⟨hu0, hhu0⟩ := (Matrix.isUnit_iff_isUnit_det h₀).mpr hdetu
    refine ⟨hu0, ?_⟩
    apply Units.ext
    rw [← hmap, ← hhu0]
    rfl
  have hfix : latticeMap h (stdLattice ℤ_[p] ℚ_[p]) = stdLattice ℤ_[p] ℚ_[p] :=
    (latticeMap_stdLattice_eq_iff_mem_range h).mpr hrange
  calc N = latticeMap g (stdLattice ℤ_[p] ℚ_[p]) := hg.symm
    _ = latticeMap (g' * h) (stdLattice ℤ_[p] ℚ_[p]) := by rw [hh, mul_inv_cancel_left]
    _ = latticeMap g' (latticeMap h (stdLattice ℤ_[p] ℚ_[p])) := latticeMap_mul _ _ _
    _ = N' := by rw [hfix, hg']
