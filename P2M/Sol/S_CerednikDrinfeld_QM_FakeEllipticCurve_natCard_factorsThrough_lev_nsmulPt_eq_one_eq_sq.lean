import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Tactic.Polynomial.Basic
import Mathlib
import Definitions.Def_CerednikDrinfeld_QMModuli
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_natCard_factorsThrough_lev_nsmulPt_eq_one_eq_sq

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian CerednikDrinfeld CerednikDrinfeld.QM
open scoped Quaternion

namespace LevelDCount

theorem natCard_nsmul_eq_zero_zmod (N d : ℕ) (hN : N ≠ 0) (hd : d ∣ N) :
    Nat.card {x : ZMod N // d • x = 0} = d := by
  obtain ⟨m, hm⟩ := hd
  have hd0 : d ≠ 0 := by rintro rfl; exact hN (by rw [hm, zero_mul])
  have hm0 : m ≠ 0 := by rintro rfl; exact hN (by rw [hm, mul_zero])
  haveI : NeZero N := ⟨hN⟩

  have key : ∀ x : ZMod N, d • x = 0 ↔ x ∈ AddSubgroup.zmultiples ((m : ℕ) : ZMod N) := by
    intro x
    constructor
    · intro hx
      have hx' : ((d * x.val : ℕ) : ZMod N) = 0 := by
        rw [Nat.cast_mul, ZMod.natCast_zmod_val, ← nsmul_eq_mul]; exact hx
      rw [ZMod.natCast_eq_zero_iff] at hx'
      have hx'' : d * m ∣ d * x.val := by rw [← hm]; exact hx'
      obtain ⟨q, hq⟩ := Nat.dvd_of_mul_dvd_mul_left (Nat.pos_of_ne_zero hd0) hx''
      refine AddSubgroup.mem_zmultiples_iff.mpr ⟨q, ?_⟩
      rw [← ZMod.natCast_zmod_val x, hq, Nat.cast_mul, zsmul_eq_mul, mul_comm]
      push_cast
      ring
    · intro hx
      obtain ⟨q, rfl⟩ := AddSubgroup.mem_zmultiples_iff.mp hx
      rw [smul_comm, nsmul_eq_mul, ← Nat.cast_mul, ← hm, ZMod.natCast_self, smul_zero]
  have e : {x : ZMod N // d • x = 0} ≃ ↥(AddSubgroup.zmultiples ((m : ℕ) : ZMod N)) :=
    Equiv.subtypeEquivRight key
  rw [Nat.card_congr e, Nat.card_zmultiples, ZMod.addOrderOf_coe m hN, hm, Nat.gcd_mul_left_left,
    Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hm0)]

theorem natCard_nsmul_eq_zero_zmod_prod (N d : ℕ) (hN : N ≠ 0) (hd : d ∣ N) :
    Nat.card {x : ZMod N × ZMod N // d • x = 0} = d ^ 2 := by
  have e : {x : ZMod N × ZMod N // d • x = 0} ≃ {x : ZMod N // d • x = 0} × {x : ZMod N // d • x = 0} :=
    (Equiv.subtypeEquivRight (fun x => by rw [Prod.ext_iff, Prod.smul_fst, Prod.smul_snd]; rfl)).trans
      (Equiv.subtypeProdEquivProd (p := fun x : ZMod N => d • x = 0) (q := fun x : ZMod N => d • x = 0))
  rw [Nat.card_congr e, Nat.card_prod, natCard_nsmul_eq_zero_zmod N d hN hd, pow_two]

end LevelDCount

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ} {L : Type u} [CommRing L] (E : FakeEllipticCurve Λ N L)
    (k : Type u) [Field k] [IsAlgClosed k] (sk : L →+* k) (hN : (N : k) ≠ 0) (d : ℕ) (hd : d ∣ N) :
    Nat.card {P : SchemeHomOver (geomPoint k sk) E.f //
      FactorsThrough E.lev P ∧ nsmulPt E.L (geomPoint k sk) d P = E.L.one (geomPoint k sk)} = d ^ 2 := by
  have hN0 : N ≠ 0 := fun h => hN (by rw [h, Nat.cast_zero])
  obtain ⟨e, he⟩ := E.lev_fibre k sk hN
  letI := E.L.pointGroup (geomPoint k sk)

  have he0 : (e 0).1 = E.L.one (geomPoint k sk) := by
    have h := he 0 0
    rw [add_zero] at h
    have h2 : (e 0).1 * (e 0).1 = (e 0).1 * 1 := by rw [mul_one]; exact h.symm
    exact mul_left_cancel h2

  have hens : ∀ (n : ℕ) (x : ZMod N × ZMod N), (e (n • x)).1 = nsmulPt E.L (geomPoint k sk) n (e x).1 := by
    intro n x
    induction n with
    | zero => rw [zero_smul, he0]; rfl
    | succ n ih =>
      rw [succ_nsmul, he, ih]; rfl

  have eq1 : {P : SchemeHomOver (geomPoint k sk) E.f //
      FactorsThrough E.lev P ∧ nsmulPt E.L (geomPoint k sk) d P = E.L.one (geomPoint k sk)} ≃
      {Q : {P : SchemeHomOver (geomPoint k sk) E.f // FactorsThrough E.lev P} //
        nsmulPt E.L (geomPoint k sk) d Q.1 = E.L.one (geomPoint k sk)} :=
    (Equiv.subtypeSubtypeEquivSubtypeInter (fun P : SchemeHomOver (geomPoint k sk) E.f => FactorsThrough E.lev P)
      (fun P => nsmulPt E.L (geomPoint k sk) d P = E.L.one (geomPoint k sk))).symm
  have eq2 : {Q : {P : SchemeHomOver (geomPoint k sk) E.f // FactorsThrough E.lev P} //
        nsmulPt E.L (geomPoint k sk) d Q.1 = E.L.one (geomPoint k sk)} ≃ {x : ZMod N × ZMod N // d • x = 0} := by
    refine (e.subtypeEquiv (p := fun x : ZMod N × ZMod N => d • x = 0) (fun x => ?_)).symm
    show d • x = 0 ↔ nsmulPt E.L (geomPoint k sk) d (e x).1 = E.L.one (geomPoint k sk)
    rw [← hens, ← he0]
    constructor
    · intro h; rw [h]
    · intro h; exact e.injective (Subtype.ext h)
  rw [Nat.card_congr (eq1.trans eq2)]
  exact LevelDCount.natCard_nsmul_eq_zero_zmod_prod N d hN0 hd
