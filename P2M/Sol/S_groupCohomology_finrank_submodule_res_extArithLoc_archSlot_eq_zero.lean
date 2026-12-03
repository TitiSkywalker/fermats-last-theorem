import Definitions.Def_ExtEndgame_ProductionDatum
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.EffectiveEpi.Comp
import Mathlib.CategoryTheory.ExtremalEpi
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.FiniteCyclic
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
namespace P2MW.S_groupCohomology_finrank_submodule_res_extArithLoc_archSlot_eq_zero

set_option autoImplicit false
open CategoryTheory Module groupCohomology ExtCitation

universe u

section EngineC1

open Rep.FiniteCyclicGroup

variable {k : Type u} [Field k]

private theorem twnumInf_aux_finrank_h1_add_finrank
    {G : Type u} [CommGroup G] [Fintype G] (A : Rep k G) (g : G)
    (hg : ∀ x, x ∈ Subgroup.zpowers g) [FiniteDimensional k A] :
    finrank k (groupCohomology A 1) + finrank k A
      = finrank k (LinearMap.ker A.norm.hom.toLinearMap)
        + finrank k A.ρ.invariants := by
  classical

  let πlin := ConcreteCategory.hom (groupCohomologyπOdd A g hg 1 odd_one)
  have hπsurj : Function.Surjective πlin := by
    rw [← ModuleCat.epi_iff_surjective]
    infer_instance

  have hπker : LinearMap.ker πlin =
      Submodule.comap (LinearMap.ker A.norm.hom.toLinearMap).subtype
        (LinearMap.range (A.applyAsHom g - 𝟙 A).hom.toLinearMap) := by
    ext x
    have h__af := groupCohomologyπOdd_eq_zero_iff A g hg 1 odd_one x
    simp [LinearMap.mem_ker] at h__af
    exact h__af

  have hrange_le : LinearMap.range (A.applyAsHom g - 𝟙 A).hom.toLinearMap
      ≤ LinearMap.ker A.norm.hom.toLinearMap := by
    rintro _ ⟨x, rfl⟩
    simp only [LinearMap.mem_ker]
    have hbridge : (A.applyAsHom g - 𝟙 A).hom.toLinearMap x = A.ρ g x - x := by
      simp [Rep.sub_hom, Rep.applyAsHom]
    rw [hbridge]
    show Representation.norm A.ρ (A.ρ g x - x) = 0
    rw [map_sub, Representation.norm_self_apply, sub_self]
  have h2 : finrank k (LinearMap.ker πlin) =
      finrank k (LinearMap.range (A.applyAsHom g - 𝟙 A).hom.toLinearMap) := by
    rw [hπker]
    exact (Submodule.comapSubtypeEquivOfLe hrange_le).finrank_eq
  have h1 : finrank k (LinearMap.range πlin) + finrank k (LinearMap.ker πlin)
      = finrank k (LinearMap.ker A.norm.hom.toLinearMap) :=
    LinearMap.finrank_range_add_finrank_ker _
  have h1' : finrank k (LinearMap.range πlin) = finrank k (groupCohomology A 1) := by
    rw [LinearMap.range_eq_top.2 hπsurj]
    exact finrank_top k _
  have h3 : finrank k (LinearMap.range (A.applyAsHom g - 𝟙 A).hom.toLinearMap)
      + finrank k (LinearMap.ker (A.applyAsHom g - 𝟙 A).hom.toLinearMap)
      = finrank k A :=
    LinearMap.finrank_range_add_finrank_ker _
  have h4 : LinearMap.ker (A.applyAsHom g - 𝟙 A).hom.toLinearMap = A.ρ.invariants := by
    ext x
    rw [Representation.mem_invariants_iff_of_forall_mem_zpowers A.ρ g hg x]
    have hbridge : (A.applyAsHom g - 𝟙 A).hom.toLinearMap x = A.ρ g x - x := by
      simp [Rep.sub_hom, Rep.applyAsHom]
    simp [LinearMap.mem_ker, hbridge, sub_eq_zero]
  rw [← h1', ← h4]
  omega

private theorem twnumInf_finrank_h1_eq_zero_of_card_ne_zero
    {G : Type u} [CommGroup G] [Fintype G] (A : Rep k G) (g : G)
    (hg : ∀ x, x ∈ Subgroup.zpowers g) [FiniteDimensional k A]
    (hcard : (Fintype.card G : k) ≠ 0) :
    finrank k (groupCohomology A 1) = 0 := by
  have hB := twnumInf_aux_finrank_h1_add_finrank A g hg

  have hrangeN : LinearMap.range A.norm.hom.toLinearMap = A.ρ.invariants := by
    apply le_antisymm
    · rintro _ ⟨x, rfl⟩
      intro h
      exact Representation.self_norm_apply A.ρ h x
    · intro x hx
      refine ⟨(Fintype.card G : k)⁻¹ • x, ?_⟩
      have hNx : Representation.norm A.ρ x = (Fintype.card G : k) • x := by
        show (∑ h : G, A.ρ h) x = (Fintype.card G : k) • x
        rw [LinearMap.sum_apply]
        rw [Finset.sum_congr rfl fun h _ => hx h]
        simp [Finset.card_univ, Nat.cast_smul_eq_nsmul]
      show Representation.norm A.ρ ((Fintype.card G : k)⁻¹ • x) = x
      rw [map_smul, hNx, smul_smul, inv_mul_cancel₀ hcard, one_smul]
  have hrn : finrank k (LinearMap.range A.norm.hom.toLinearMap)
      + finrank k (LinearMap.ker A.norm.hom.toLinearMap) = finrank k A :=
    LinearMap.finrank_range_add_finrank_ker _
  rw [hrangeN] at hrn
  omega

end EngineC1

private theorem twnumInf_archSlot_H1_finrank_zero
    {p : ℕ} [Fact p.Prime] (hp2 : p ≠ 2) (S : Finset Nat.Primes)
    (M : Rep (ZMod p) (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    [FiniteDimensional (ZMod p) M] (u : Unit) :
    finrank (ZMod p) (H1 (Rep.res (extArithLoc S (Sum.inl u)) M)) = 0 := by
  classical

  have hfin : IsOfFinOrder complexConjugation :=
    isOfFinOrder_iff_pow_eq_one.mpr ⟨2, two_pos, complexConjugation_sq⟩
  letI instFT : Fintype (extArithLocalGroups S (Sum.inl u)) :=
    Fintype.ofEquiv (Fin (orderOf complexConjugation))
      (finEquivZPowers hfin :
        Fin (orderOf complexConjugation) ≃ extArithLocalGroups S (Sum.inl u))
  haveI : IsMulCommutative (extArithLocalGroups S (Sum.inl u)) :=
    (inferInstance : IsMulCommutative ↥(Subgroup.zpowers complexConjugation))
  letI instCG : CommGroup (extArithLocalGroups S (Sum.inl u)) :=
    { (inferInstance : Group (extArithLocalGroups S (Sum.inl u))) with
      mul_comm := fun a b => IsMulCommutative.is_comm.comm a b }
  haveI : FiniteDimensional (ZMod p) (Rep.res (extArithLoc S (Sum.inl u)) M) :=
    ‹FiniteDimensional (ZMod p) M›

  let g : extArithLocalGroups S (Sum.inl u) :=
    (⟨complexConjugation, Subgroup.mem_zpowers complexConjugation⟩ :
      ↥(Subgroup.zpowers complexConjugation))
  have hg : ∀ x : extArithLocalGroups S (Sum.inl u), x ∈ Subgroup.zpowers g := by
    intro x

    obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp
      (Subtype.property (show ↥(Subgroup.zpowers complexConjugation) from x))
    exact Subgroup.mem_zpowers_iff.mpr
      ⟨n, Subtype.ext ((Subgroup.coe_zpow (Subgroup.zpowers complexConjugation)
        (show ↥(Subgroup.zpowers complexConjugation) from g) n).trans hn)⟩

  have hcard : (Fintype.card (extArithLocalGroups S (Sum.inl u)) : ZMod p) ≠ 0 := by
    have hc : Fintype.card (extArithLocalGroups S (Sum.inl u)) = orderOf complexConjugation :=
      (@Fintype.card_congr (Fin (orderOf complexConjugation)) (extArithLocalGroups S (Sum.inl u))
        _ instFT (finEquivZPowers hfin)).symm.trans (Fintype.card_fin _)
    rw [hc]
    have hdvd : orderOf complexConjugation ∣ 2 := orderOf_dvd_of_pow_eq_one complexConjugation_sq
    rcases (Nat.dvd_prime Nat.prime_two).mp hdvd with h1 | h2
    · rw [h1, Nat.cast_one]; exact one_ne_zero
    · rw [h2]
      intro h
      have hp' : p ∣ 2 := (ZMod.natCast_eq_zero_iff 2 p).mp (by exact_mod_cast h)
      exact hp2 ((Nat.prime_dvd_prime_iff_eq Fact.out Nat.prime_two).mp hp')
  exact twnumInf_finrank_h1_eq_zero_of_card_ne_zero
    (Rep.res (extArithLoc S (Sum.inl u)) M) g hg hcard

theorem solution
    {p : ℕ} [Fact p.Prime] (hp2 : p ≠ 2) (S : Finset Nat.Primes)
    (M : Rep (ZMod p) (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    [FiniteDimensional (ZMod p) M] (u : Unit)
    (N : Submodule (ZMod p) (H1 (Rep.res (extArithLoc S (Sum.inl u)) M))) :
    finrank (ZMod p) N = 0 := by
  have h0 := twnumInf_archSlot_H1_finrank_zero hp2 S M u

  have hfin : IsOfFinOrder complexConjugation :=
    isOfFinOrder_iff_pow_eq_one.mpr ⟨2, two_pos, complexConjugation_sq⟩
  haveI : Finite (extArithLocalGroups S (Sum.inl u)) :=
    Finite.of_equiv (Fin (orderOf complexConjugation))
      (finEquivZPowers hfin :
        Fin (orderOf complexConjugation) ≃ extArithLocalGroups S (Sum.inl u))
  haveI : FiniteDimensional (ZMod p) (Rep.res (extArithLoc S (Sum.inl u)) M) :=
    ‹FiniteDimensional (ZMod p) M›
  haveI : Module.Finite (ZMod p) (H1 (Rep.res (extArithLoc S (Sum.inl u)) M)) :=
    Module.Finite.of_surjective (H1π (Rep.res (extArithLoc S (Sum.inl u)) M)).hom
      ((ModuleCat.epi_iff_surjective _).mp inferInstance)
  have hle := Submodule.finrank_le N
  omega
