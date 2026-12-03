import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Quaternion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.FiniteCyclic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_GroupCohomology_TateCohomology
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
namespace P2MW.S_Rep_natCard_kerModRange_eq_natCard_tate_of_addEquiv

set_option autoImplicit false
open CategoryTheory Rep

attribute [local instance 2000] Rep.hV2 Rep.hV1 Submodule.module Representation.Coinvariants.instModule Submodule.Quotient.module

namespace P2mS26G0

variable {G : Type} [Group G] [Fintype G] (A : Rep ℤ G) (g : G) (hg : ∀ x, x ∈ Subgroup.zpowers g)
  {X : Type} [AddCommGroup X] (e : X ≃+ A)
  (d : X →+ X) (hd : ∀ x, e (d x) = A.ρ g (e x) - e x)
  (N : X →+ X) (hN : ∀ x, e (N x) = ∑ i ∈ Finset.range (Nat.card G), A.ρ (g ^ i) (e x))

include hg in

theorem sum_eq_sum_range_pow {M : Type*} [AddCommMonoid M] (f : G → M) :
    ∑ h : G, f h = ∑ i ∈ Finset.range (Nat.card G), f (g ^ i) := by
  classical
  have ho : orderOf g = Nat.card G := orderOf_eq_card_of_forall_mem_zpowers hg
  rw [Finset.sum_range]
  symm
  apply Fintype.sum_bijective (fun i : Fin (Nat.card G) => g ^ (i : ℕ))
  · refine (Fintype.bijective_iff_injective_and_card _).2 ⟨?_, by simp [Nat.card_eq_fintype_card]⟩
    intro i j hij
    apply Fin.ext
    have := pow_inj_mod.1 hij
    rwa [ho, Nat.mod_eq_of_lt i.2, Nat.mod_eq_of_lt j.2] at this
  · intro i
    rfl

include hg hN in
theorem norm_apply (x : X) : A.ρ.norm (e x) = e (N x) := by
  rw [hN]
  change (∑ h : G, A.ρ h) (e x) = _
  rw [LinearMap.sum_apply]
  exact sum_eq_sum_range_pow g hg fun h => A.ρ h (e x)

omit [Fintype G] in
include hg hd in
theorem mem_ker_iff (x : X) : x ∈ d.ker ↔ e x ∈ A.ρ.invariants := by
  rw [AddMonoidHom.mem_ker, A.ρ.mem_invariants_iff_of_forall_mem_zpowers g hg]
  constructor
  · intro h
    have := hd x
    rw [h, map_zero] at this
    exact (sub_eq_zero.1 this.symm)
  · intro h
    apply e.injective
    rw [hd, h, sub_self, map_zero]

noncomputable def psi : d.ker →+ A.tateH0 :=
  AddMonoidHom.mk' (fun x => (LinearMap.range A.ρ.normBar).mkQ (⟨e x.1, (mem_ker_iff A g hg e d hd x.1).1 x.2⟩ : A.ρ.invariants))
    (fun x y => by
      rw [← map_add]
      exact congrArg _ (Subtype.ext (by simp)))

theorem psi_apply (x : d.ker) :
    psi A g hg e d hd x = (LinearMap.range A.ρ.normBar).mkQ (⟨e x.1, (mem_ker_iff A g hg e d hd x.1).1 x.2⟩ : A.ρ.invariants) := rfl

theorem psi_surjective : Function.Surjective (psi A g hg e d hd) := by
  intro y
  obtain ⟨a, rfl⟩ := Submodule.mkQ_surjective _ y
  refine ⟨⟨e.symm a, (mem_ker_iff A g hg e d hd _).2 (by rw [e.apply_symm_apply]; exact a.2)⟩, ?_⟩
  rw [psi_apply]
  exact congrArg _ (Subtype.ext (e.apply_symm_apply a))

include hN in
theorem ker_psi : (psi A g hg e d hd).ker = N.range.addSubgroupOf d.ker := by
  ext x
  rw [AddMonoidHom.mem_ker, AddSubgroup.mem_addSubgroupOf, psi_apply, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero,
    LinearMap.mem_range, AddMonoidHom.mem_range]
  constructor
  · rintro ⟨c, hc⟩
    obtain ⟨w, rfl⟩ := Representation.Coinvariants.mk_surjective _ c
    refine ⟨e.symm w, e.injective ?_⟩
    rw [← norm_apply A g hg e N hN, e.apply_symm_apply]
    have := congrArg Subtype.val hc
    rwa [Representation.normBar_mk, Representation.coe_normToInvariants_apply] at this
  · rintro ⟨x', hx'⟩
    refine ⟨Representation.Coinvariants.mk _ (e x'), Subtype.ext ?_⟩
    rw [Representation.normBar_mk, Representation.coe_normToInvariants_apply, norm_apply A g hg e N hN, hx']

include hg hN in
theorem mk_mem_ker_normBar (x : N.ker) : Representation.Coinvariants.mk A.ρ (e x.1) ∈ LinearMap.ker A.ρ.normBar := by
  rw [LinearMap.mem_ker, Representation.normBar_mk]
  apply Subtype.ext
  rw [Representation.coe_normToInvariants_apply, norm_apply A g hg e N hN, (AddMonoidHom.mem_ker).1 x.2, map_zero]
  rfl

noncomputable def chi : N.ker →+ A.tateHneg1 :=
  AddMonoidHom.mk' (fun x => ⟨Representation.Coinvariants.mk A.ρ (e x.1), mk_mem_ker_normBar A g hg e N hN x⟩)
    (fun x y => Subtype.ext (by
      change Representation.Coinvariants.mk A.ρ (e (x.1 + y.1)) =
        Representation.Coinvariants.mk A.ρ (e x.1) + Representation.Coinvariants.mk A.ρ (e y.1)
      rw [map_add, map_add]))

theorem coe_chi_apply (x : N.ker) : (chi A g hg e N hN x : A.ρ.Coinvariants) = Representation.Coinvariants.mk A.ρ (e x.1) := rfl

theorem chi_surjective : Function.Surjective (chi A g hg e N hN) := by
  intro y
  obtain ⟨v, hv⟩ := Representation.Coinvariants.mk_surjective _ (y : A.ρ.Coinvariants)
  have hNv : A.ρ.norm v = 0 := by
    have h := y.2
    rw [LinearMap.mem_ker, ← hv, Representation.normBar_mk] at h
    have := congrArg Subtype.val h
    rwa [Representation.coe_normToInvariants_apply] at this
  refine ⟨⟨e.symm v, (AddMonoidHom.mem_ker).2 (e.injective ?_)⟩, Subtype.ext ?_⟩
  · rw [← norm_apply A g hg e N hN, e.apply_symm_apply, hNv, map_zero]
  · rw [coe_chi_apply, ← hv]
    exact congrArg _ (e.apply_symm_apply v)

include hd in
theorem ker_chi : (chi A g hg e N hN).ker = d.range.addSubgroupOf N.ker := by
  ext x
  rw [AddMonoidHom.mem_ker, AddSubgroup.mem_addSubgroupOf, AddMonoidHom.mem_range]
  constructor
  · intro hx
    have h0 : Representation.Coinvariants.mk A.ρ (e x.1) = 0 := by
      have := congrArg Subtype.val hx
      rwa [coe_chi_apply] at this
    rw [Representation.Coinvariants.mk_eq_zero, Representation.FiniteCyclicGroup.coinvariantsKer_eq_range A.ρ g hg,
      LinearMap.mem_range] at h0
    obtain ⟨w, hw⟩ := h0
    refine ⟨e.symm w, e.injective ?_⟩
    rw [hd, e.apply_symm_apply, ← hw, LinearMap.sub_apply, LinearMap.id_apply]
  · rintro ⟨x', hx'⟩
    apply Subtype.ext
    rw [coe_chi_apply]
    change Representation.Coinvariants.mk A.ρ (e x.1) = 0
    rw [← hx', Representation.Coinvariants.mk_eq_zero, Representation.FiniteCyclicGroup.coinvariantsKer_eq_range A.ρ g hg,
      LinearMap.mem_range]
    exact ⟨e x', by rw [LinearMap.sub_apply, LinearMap.id_apply, hd]⟩

end P2mS26G0

theorem solution {G : Type} [Group G] [Fintype G] (A : Rep ℤ G)
    (g : G) (hg : ∀ x, x ∈ Subgroup.zpowers g)
    {X : Type} [AddCommGroup X] (e : X ≃+ A)
    (d : X →+ X) (hd : ∀ x, e (d x) = A.ρ g (e x) - e x)
    (N : X →+ X) (hN : ∀ x, e (N x) = ∑ i ∈ Finset.range (Nat.card G), A.ρ (g ^ i) (e x)) :
    Nat.card (↥d.ker ⧸ N.range.addSubgroupOf d.ker) = Nat.card A.tateH0 ∧
      Nat.card (↥N.ker ⧸ d.range.addSubgroupOf N.ker) = Nat.card A.tateHneg1 := by
  constructor
  · rw [← Nat.card_congr (QuotientAddGroup.quotientKerEquivOfSurjective _ (P2mS26G0.psi_surjective A g hg e d hd)).toEquiv,
      P2mS26G0.ker_psi A g hg e d hd N hN]
  · rw [← Nat.card_congr (QuotientAddGroup.quotientKerEquivOfSurjective _ (P2mS26G0.chi_surjective A g hg e N hN)).toEquiv,
      P2mS26G0.ker_chi A g hg e d hd N hN]
