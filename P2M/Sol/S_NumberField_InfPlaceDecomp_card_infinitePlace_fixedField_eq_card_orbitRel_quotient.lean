import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Action.Sigma
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.SimpleGraph.Extremal.Turan
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib
import Definitions.Def_NumberField_ArchimedeanIdeleModule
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
namespace P2MW.S_NumberField_InfPlaceDecomp_card_infinitePlace_fixedField_eq_card_orbitRel_quotient

set_option autoImplicit false
open IsDedekindDomain NumberField

namespace P2mS26C2c

def sigmaOrbitEquiv {G : Type*} [Group G] (H : Subgroup G) {ι : Type*} (X : ι → Type*) [∀ i, MulAction G (X i)] :
    MulAction.orbitRel.Quotient H (Σ i, X i) ≃ Σ i, MulAction.orbitRel.Quotient H (X i) where
  toFun := Quotient.lift (fun x : Σ i, X i => (⟨x.1, (Quotient.mk'' x.2 : MulAction.orbitRel.Quotient H (X x.1))⟩ :
      Σ i, MulAction.orbitRel.Quotient H (X i))) (by
    rintro a ⟨i, x⟩ hab
    obtain ⟨h, rfl⟩ := MulAction.orbitRel_apply.1 hab
    change (⟨i, Quotient.mk'' (h • x)⟩ : Σ i, MulAction.orbitRel.Quotient H (X i)) = ⟨i, Quotient.mk'' x⟩
    exact congrArg (Sigma.mk i) (Quotient.sound' (MulAction.mem_orbit x h)))
  invFun p := Quotient.map' (Sigma.mk p.1) (fun a b hab => by
    obtain ⟨h, rfl⟩ := MulAction.orbitRel_apply.1 hab
    exact MulAction.orbitRel_apply.2 ⟨h, rfl⟩) p.2
  left_inv q := Quotient.inductionOn' q fun x => by rcases x with ⟨i, x⟩; rfl
  right_inv p := by
    rcases p with ⟨i, q⟩
    induction q using Quotient.inductionOn' with
    | h x => rfl

theorem nonempty_orbitQuot_equiv {G : Type*} [Group G] (H : Subgroup G) {α : Type*} [MulAction G α]
    (ω : MulAction.orbitRel.Quotient G α) (a : α) (ha : Quotient.mk'' a = ω) :
    Nonempty (MulAction.orbitRel.Quotient H ω.orbit ≃ MulAction.orbitRel.Quotient H (G ⧸ MulAction.stabilizer G a)) := by
  subst ha
  let e : MulAction.orbitRel.Quotient.orbit (Quotient.mk'' a : MulAction.orbitRel.Quotient G α) ≃ G ⧸ MulAction.stabilizer G a :=
    MulAction.orbitEquivQuotientStabilizer G a
  have hsymm : ∀ (g : G) (q : G ⧸ MulAction.stabilizer G a), e.symm (g • q) = g • e.symm q := by
    intro g q
    induction q using QuotientGroup.induction_on with
    | H b =>
      apply Subtype.ext
      change ((MulAction.orbitEquivQuotientStabilizer G a).symm (g • (b : G ⧸ MulAction.stabilizer G a)) : α) =
        g • ((MulAction.orbitEquivQuotientStabilizer G a).symm (b : G ⧸ MulAction.stabilizer G a) : α)
      rw [MulAction.Quotient.smul_coe, smul_eq_mul, MulAction.orbitEquivQuotientStabilizer_symm_apply,
        MulAction.orbitEquivQuotientStabilizer_symm_apply, mul_smul]
  have hsmul : ∀ (g : G) (x : MulAction.orbitRel.Quotient.orbit (Quotient.mk'' a : MulAction.orbitRel.Quotient G α)),
      e (g • x) = g • e x := by
    intro g x
    apply e.symm.injective
    rw [Equiv.symm_apply_apply, hsymm, Equiv.symm_apply_apply]
  refine ⟨Quotient.congr e fun x y => ?_⟩
  rw [MulAction.orbitRel_apply, MulAction.orbitRel_apply]
  constructor
  · rintro ⟨h, rfl⟩
    exact ⟨h, (hsmul h y).symm⟩
  · rintro ⟨h, hh⟩
    refine ⟨h, e.injective ?_⟩
    rw [← hh]
    exact hsmul h y

end P2mS26C2c

theorem solution (E K : Type) [Field E] [NumberField E]
    [Field K] [NumberField K] [Algebra E K] [IsGalois E K] (H : Subgroup (K ≃ₐ[E] K)) :
    Nat.card (InfinitePlace (IntermediateField.fixedField H)) =
      Nat.card (MulAction.orbitRel.Quotient H
        (Σ v : InfinitePlace E, (K ≃ₐ[E] K) ⧸ NumberField.InfPlaceDecomp.decomp E K (NumberField.ArchIdele.above E K v))) := by
  classical

  set G := K ≃ₐ[E] K
  set F := IntermediateField.fixedField H
  have hH : F.fixingSubgroup = H := IntermediateField.fixingSubgroup_fixedField H

  rw [← Nat.card_congr (NumberField.InfinitePlace.orbitRelEquiv (k := F) (K := K))]

  have horb : ∀ w w' : InfinitePlace K, w' ∈ MulAction.orbit (K ≃ₐ[F] K) w ↔ w' ∈ MulAction.orbit H w := by
    intro w w'
    constructor
    · rintro ⟨τ, rfl⟩
      have hmem : τ.restrictScalars E ∈ H := by
        apply hH.le
        rw [IntermediateField.mem_fixingSubgroup_iff]
        intro x hx
        exact τ.commutes ⟨x, hx⟩
      exact ⟨⟨τ.restrictScalars E, hmem⟩, rfl⟩
    · rintro ⟨h, rfl⟩
      refine ⟨IntermediateField.fixingSubgroupEquiv F ⟨h, hH.ge h.2⟩, ?_⟩
      rfl
  have e2 : Quotient (MulAction.orbitRel (K ≃ₐ[F] K) (InfinitePlace K)) ≃ MulAction.orbitRel.Quotient H (InfinitePlace K) :=
    Quotient.congrRight fun w w' => by
      rw [MulAction.orbitRel_apply, MulAction.orbitRel_apply]
      exact horb w' w
  rw [Nat.card_congr e2]

  rw [Nat.card_congr (MulAction.equivSubgroupOrbits (InfinitePlace K) H), Nat.card_sigma,
    Nat.card_congr (P2mS26C2c.sigmaOrbitEquiv H fun v : InfinitePlace E =>
      G ⧸ NumberField.InfPlaceDecomp.decomp E K (NumberField.ArchIdele.above E K v)), Nat.card_sigma]

  refine Fintype.sum_equiv (NumberField.InfinitePlace.orbitRelEquiv (k := E) (K := K)) _ _ fun ω => ?_
  have hω : Quotient.mk'' (NumberField.ArchIdele.above E K (NumberField.InfinitePlace.orbitRelEquiv ω)) = ω := by
    apply (NumberField.InfinitePlace.orbitRelEquiv (k := E) (K := K)).injective
    rw [NumberField.InfinitePlace.orbitRelEquiv_apply_mk'', NumberField.ArchIdele.comap_above]
  exact Nat.card_congr (P2mS26C2c.nonempty_orbitQuot_equiv H ω _ hω).some
