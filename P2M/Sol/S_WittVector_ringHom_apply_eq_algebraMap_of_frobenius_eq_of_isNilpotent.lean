import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.Compare
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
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
namespace P2MW.S_WittVector_ringHom_apply_eq_algebraMap_of_frobenius_eq_of_isNilpotent

set_option autoImplicit false

universe u v

open CerednikDrinfeld

namespace X2aSol

variable (p : ℕ) [hp : Fact p.Prime]

theorem exists_algebraMap_eq_of_pow_eq {L : Type} [Field L] [Algebra (ZMod p) L] (x : L) (hx : x ^ p = x) :
    ∃ c : ZMod p, algebraMap (ZMod p) L c = x := by
  classical
  by_contra hcon
  push Not at hcon
  have hp1 : 1 < p := hp.out.one_lt
  set f : Polynomial L := Polynomial.X ^ p - Polynomial.X with hf
  have hdeg : f.natDegree = p := by
    rw [hf, Polynomial.natDegree_sub_eq_left_of_natDegree_lt] <;> simp [hp1]
  have hf0 : f ≠ 0 := by
    intro h; rw [h, Polynomial.natDegree_zero] at hdeg; exact hp.out.ne_zero hdeg.symm
  have hinj : Function.Injective (algebraMap (ZMod p) L) := (algebraMap (ZMod p) L).injective
  let Z : Finset L := insert x ((Finset.univ : Finset (ZMod p)).image (algebraMap (ZMod p) L))
  have hZroots : Z.val ⊆ f.roots := by
    intro y hy
    rw [Finset.mem_val, Finset.mem_insert, Finset.mem_image] at hy
    rw [Polynomial.mem_roots hf0, Polynomial.IsRoot, hf, Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X,
      sub_eq_zero]
    rcases hy with rfl | ⟨c, -, rfl⟩
    · exact hx
    · rw [← map_pow, ZMod.pow_card c]
  have hcard : Z.card = p + 1 := by
    rw [Finset.card_insert_of_notMem, Finset.card_image_of_injective _ hinj, Finset.card_univ, ZMod.card]
    intro hxmem
    obtain ⟨c, -, hc⟩ := Finset.mem_image.mp hxmem
    exact hcon c hc
  have := Polynomial.card_le_degree_of_subset_roots hZroots
  rw [hcard, hdeg] at this
  omega

theorem main {R : Type u} [CommRing R] (hpn : IsNilpotent (p : R)) {A : Type v} [Ring A] [Algebra R A]
    (ρ : Zp2 p →+* A) (j : Zp2 p →+* R) (a : Zp2 p) (ha : WittVector.frobenius a = a) :
    ρ a = algebraMap R A (j a) := by
  classical
  obtain ⟨N, hN⟩ := hpn

  have hc : ∀ n, ∃ c : ZMod p, algebraMap (ZMod p) (GaloisField p 2) c = a.coeff n := fun n =>
    exists_algebraMap_eq_of_pow_eq p (a.coeff n) (by rw [← WittVector.coeff_frobenius_charP, ha])
  choose c hcdef using hc
  have ha' : WittVector.map (algebraMap (ZMod p) (GaloisField p 2)) (WittVector.mk p c) = a := by
    ext n
    rw [WittVector.map_coeff, WittVector.coeff_mk]
    exact hcdef n

  obtain ⟨w, hw⟩ := Ideal.mem_span_singleton'.mp (PadicInt.appr_spec N (WittVector.equiv p (WittVector.mk p c)))
  obtain ⟨m, hm⟩ : ∃ m : ℕ, PadicInt.appr (WittVector.equiv p (WittVector.mk p c)) N = m := ⟨_, rfl⟩
  rw [hm] at hw
  have ha'eq : WittVector.mk p c = (m : WittVector p (ZMod p)) + (p : WittVector p (ZMod p)) ^ N * (WittVector.equiv p).symm w := by
    apply (WittVector.equiv p).injective
    rw [map_add, map_mul, map_pow, map_natCast, map_natCast, RingEquiv.apply_symm_apply]
    linear_combination (-1 : ℤ_[p]) * hw
  have haeq : a = (m : Zp2 p) +
      (p : Zp2 p) ^ N * WittVector.map (algebraMap (ZMod p) (GaloisField p 2)) ((WittVector.equiv p).symm w) := by
    rw [← ha', ha'eq, map_add, map_mul, map_pow, map_natCast, map_natCast]

  have hpA : (p : A) ^ N = 0 := by
    rw [← map_natCast (algebraMap R A), ← map_pow, hN, map_zero]
  rw [haeq]
  simp only [map_add, map_mul, map_pow, map_natCast, hpA, zero_mul, add_zero]

end X2aSol

open CerednikDrinfeld in
theorem solution
    (p : ℕ) [Fact p.Prime] {R : Type u} [CommRing R] (hp : IsNilpotent (p : R))
    {A : Type v} [Ring A] [Algebra R A]
    (ρ : Zp2 p →+* A) (j : Zp2 p →+* R) (a : Zp2 p) (ha : WittVector.frobenius a = a) :
    ρ a = algebraMap R A (j a) :=
  X2aSol.main p hp ρ j a ha
