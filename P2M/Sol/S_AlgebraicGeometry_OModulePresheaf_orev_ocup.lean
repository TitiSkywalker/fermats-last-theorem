import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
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
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_orev_ocup

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace OrevOcupAux

open Opposite

variable {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (CommRingCat.of R)}
variable (K : V.OrderedAffineCover)

abbrev rO {U W : V.Opens} (hle : W ≤ U) (x : Γ(V, U)) : Γ(V, W) := (V.presheaf.map (homOfLE hle).op).hom x

def Aval {m : ℕ} (s : K.OIdx m) {c : ℕ} (u : K.OIdx c) (hu : K.ointer s ≤ K.ointer u)
    (γ : (OModulePresheaf.unit π).ocochain K c) : Γ(V, K.ointer s) :=
  rO hu (γ u)

theorem Aval_congr {m : ℕ} (s : K.OIdx m) {c : ℕ} {u u' : K.OIdx c} (e : u = u') (hu : K.ointer s ≤ K.ointer u)
    (hu' : K.ointer s ≤ K.ointer u') (γ : (OModulePresheaf.unit π).ocochain K c) :
    Aval (π := π) K s u hu γ = Aval K s u' hu' γ := by
  subst e; rfl

theorem ocup_apply_eq {a b c : ℕ} (h : a + b = c) (α : (OModulePresheaf.unit π).ocochain K a)
    (β : (OModulePresheaf.unit π).ocochain K b) (t : K.OIdx c) :
    (OModulePresheaf.unit π).ocup K a b c h α β t =
      Aval K t (K.ofrontFace a b c h t) (K.ointer_le_ointer_ofrontFace a b c h t) α *
        Aval K t (K.obackFace a b c h t) (K.ointer_le_ointer_obackFace a b c h t) β :=
  rfl

theorem res_ocup {m : ℕ} (s : K.OIdx m) {a b c : ℕ} (h : a + b = c) (α : (OModulePresheaf.unit π).ocochain K a)
    (β : (OModulePresheaf.unit π).ocochain K b) (t : K.OIdx c) (ht : K.ointer s ≤ K.ointer t) :
    (OModulePresheaf.unit π).res ht ((OModulePresheaf.unit π).ocup K a b c h α β t) =
      Aval K s (K.ofrontFace a b c h t) (ht.trans (K.ointer_le_ointer_ofrontFace a b c h t)) α *
        Aval K s (K.obackFace a b c h t) (ht.trans (K.ointer_le_ointer_obackFace a b c h t)) β := by
  rw [OModulePresheaf.ocup_apply, (OModulePresheaf.unit π).res_smul, (OModulePresheaf.unit π).res_res]
  simp only [Aval, rO]
  rw [← CommRingCat.comp_apply, ← V.presheaf.map_comp]
  rfl

theorem Aval_orev {m : ℕ} (s : K.OIdx m) {c : ℕ} (u : K.OIdx c) (hu : K.ointer s ≤ K.ointer u)
    (γ : (OModulePresheaf.unit π).ocochain K c) :
    Aval K s u hu ((OModulePresheaf.unit π).orev K c γ) =
      ((-1 : ℤ) ^ (c * (c + 1) / 2)) • Aval K s (u ∘ Fin.rev) (hu.trans (K.ointer_le_ointer_comp_rev u)) γ := by
  simp only [Aval, rO]
  rw [OModulePresheaf.orev_apply]
  change (V.presheaf.map (homOfLE hu).op).hom (((-1 : ℤ) ^ (c * (c + 1) / 2)) •
      (V.presheaf.map (homOfLE (K.ointer_le_ointer_comp_rev u)).op).hom (show Γ(V, _) from γ (u ∘ Fin.rev))) = _
  rw [map_zsmul, ← CommRingCat.comp_apply, ← V.presheaf.map_comp]
  rfl

omit [CommRing R] in

theorem sign_identity (a b : ℕ) :
    (-1 : ℤ) ^ ((a + b) * (a + b + 1) / 2) =
      (-1 : ℤ) ^ (a * b) * ((-1 : ℤ) ^ (b * (b + 1) / 2) * (-1 : ℤ) ^ (a * (a + 1) / 2)) := by
  have ha := Nat.two_mul_div_two_of_even (Nat.even_mul_succ_self a)
  have hb := Nat.two_mul_div_two_of_even (Nat.even_mul_succ_self b)
  have hE : (a + b) * (a + b + 1) / 2 = a * (a + 1) / 2 + b * (b + 1) / 2 + a * b := by
    have : (a + b) * (a + b + 1) = 2 * (a * (a + 1) / 2 + b * (b + 1) / 2 + a * b) := by
      rw [mul_add 2, mul_add 2, ha, hb]; ring
    rw [this, Nat.mul_div_cancel_left _ (by norm_num : 0 < 2)]
  rw [hE, pow_add, pow_add]
  ring

theorem final_ring {S : Type*} [CommRing S] (A B : S) (ea eb en s : ℤ) (h : en = s * (eb * ea)) :
    en • (A * B) = s • ((eb • B) * (ea • A)) := by
  subst h
  simp only [zsmul_eq_mul]
  push_cast
  ring

end OrevOcupAux

open AlgebraicGeometry.OModulePresheaf AlgebraicGeometry.Scheme.OrderedAffineCover OrevOcupAux in
theorem solution
    {R : Type u} [CommRing R] {V : Scheme.{u}} (π : V ⟶ Spec (CommRingCat.of R))
    (K : V.OrderedAffineCover) (a b n : ℕ) (hn : a + b = n)
    (α : (OModulePresheaf.unit π).ocochain K a) (β : (OModulePresheaf.unit π).ocochain K b) :
    (OModulePresheaf.unit π).orev K n ((OModulePresheaf.unit π).ocup K a b n hn α β) =
      ((-1 : ℤ) ^ (a * b)) • (OModulePresheaf.unit π).ocup K b a n (by omega)
        ((OModulePresheaf.unit π).orev K b β) ((OModulePresheaf.unit π).orev K a α) := by
  classical
  subst hn
  have hn' : b + a = a + b := Nat.add_comm b a
  funext t

  have hP : K.ofrontFace a b (a + b) rfl (t ∘ Fin.rev) = (K.obackFace b a (a + b) hn' t) ∘ Fin.rev := by
    funext j
    show t (Fin.rev ⟨j.1, _⟩) = t ⟨b + (Fin.rev j).1, _⟩
    apply congrArg t; apply Fin.ext
    simp only [Fin.val_rev]
    omega
  have hQ : K.obackFace a b (a + b) rfl (t ∘ Fin.rev) = (K.ofrontFace b a (a + b) hn' t) ∘ Fin.rev := by
    funext j
    show t (Fin.rev ⟨a + j.1, _⟩) = t ⟨(Fin.rev j).1, _⟩
    apply congrArg t; apply Fin.ext
    simp only [Fin.val_rev]
    omega
  rw [Pi.smul_apply, orev_apply, res_ocup K t rfl α β (t ∘ Fin.rev) (K.ointer_le_ointer_comp_rev t),
    ocup_apply_eq K hn', Aval_orev, Aval_orev,
    Aval_congr K t hP _ ((K.ointer_le_ointer_obackFace b a (a + b) hn' t).trans (K.ointer_le_ointer_comp_rev _)) α,
    Aval_congr K t hQ _ ((K.ointer_le_ointer_ofrontFace b a (a + b) hn' t).trans (K.ointer_le_ointer_comp_rev _)) β]
  exact final_ring (S := Γ(V, K.ointer t)) _ _ _ _ _ _ (sign_identity a b)
