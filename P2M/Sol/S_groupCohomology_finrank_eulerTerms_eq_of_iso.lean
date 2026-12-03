import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Functor.Functorial
import Mathlib
import Definitions.Def_GroupCohomology_ContinuousUnramified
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
namespace P2MW.S_groupCohomology_finrank_eulerTerms_eq_of_iso

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
open CategoryTheory Module groupCohomology ExtCitation

local notation "Γ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

namespace P2mS25PSI

section generic

variable {S : Finset Nat.Primes}

variable {k : Type} [CommRing k] {A B : Rep.{0} k Γ} (φ : A ⟶ B)

lemma d₁₂_comp (e : Γ → A) : (d₁₂ B).hom (φ.hom ∘ e) = φ.hom ∘ (d₁₂ A).hom e := by
  funext ⟨g, h⟩
  simp only [d₁₂_hom_apply, Function.comp_apply, map_add, map_sub, Rep.hom_comm_apply]

lemma d₂₃_comp (e : Γ × Γ → A) : (d₂₃ B).hom (φ.hom ∘ e) = φ.hom ∘ (d₂₃ A).hom e := by
  funext ⟨g, h, j⟩
  simp only [d₂₃_hom_apply, Function.comp_apply, map_add, map_sub, Rep.hom_comm_apply]

lemma d₂₃_of_mem_cocycles₂ {b : Γ × Γ → B} (hb : b ∈ cocycles₂ B) : (d₂₃ B).hom b = 0 := LinearMap.mem_ker.1 hb

end generic

section H1api
variable {k : Type} [CommRing k] {A B : Rep.{0} k Γ}

lemma map_hom_H1π_hom (φ : A ⟶ B) (x : cocycles₁ A) :
    (map (MonoidHom.id Γ) φ 1).hom ((H1π A).hom x) = (H1π B).hom (mapCocycles₁ (MonoidHom.id Γ) φ x) :=
  H1π_comp_map_apply (MonoidHom.id Γ) φ x

lemma coe_mapCocycles₁_id (φ : A ⟶ B) (x : cocycles₁ A) :
    (mapCocycles₁ (MonoidHom.id Γ) φ x : Γ → B) = φ.hom ∘ (x : Γ → A) := rfl

end H1api

section functorial
variable (S : Finset Nat.Primes) {k : Type} [CommRing k] {A B : Rep.{0} k Γ} (φ : A ⟶ B)

noncomputable def mapH1S : continuousH1S S A →ₗ[k] continuousH1S S B :=
  ((map (MonoidHom.id Γ) φ 1).hom ∘ₗ (continuousH1S S A).subtype).codRestrict _ fun x => by
    obtain ⟨c, hc, hx⟩ := (mem_continuousH1S_iff S A _).1 x.2
    show (map (MonoidHom.id Γ) φ 1).hom (x : H1 A) ∈ continuousH1S S B
    rw [← hx, map_hom_H1π_hom]
    exact (mem_continuousH1S_iff S B _).2 ⟨_, by rw [coe_mapCocycles₁_id]; exact hc.comp _, rfl⟩

lemma coe_mapH1S (x : continuousH1S S A) : (mapH1S S φ x : H1 B) = (map (MonoidHom.id Γ) φ 1).hom x := rfl

noncomputable def mapZ2S : levelCocyclesS₂ S A →ₗ[k] levelCocyclesS₂ S B :=
  (φ.hom.toLinearMap.compLeft (Γ × Γ)).restrict fun z hz => by
    refine ⟨?_, hz.2.comp φ.hom⟩
    show (d₂₃ B).hom (φ.hom ∘ z) = 0
    rw [d₂₃_comp, d₂₃_of_mem_cocycles₂ hz.1]
    funext x
    exact map_zero φ.hom

lemma coe_mapZ2S (z : levelCocyclesS₂ S A) : (mapZ2S S φ z : Γ × Γ → B) = φ.hom ∘ (z : Γ × Γ → A) := rfl

noncomputable def mapH2S : continuousH2S S A →ₗ[k] continuousH2S S B :=
  Submodule.mapQ _ _ (mapZ2S S φ) fun z hz => by
    simp only [Submodule.mem_comap, Submodule.subtype_apply] at hz ⊢
    obtain ⟨x, hx, hxz⟩ := (mem_levelCoboundariesS₂_iff S A _).1 hz
    exact (mem_levelCoboundariesS₂_iff S B _).2 ⟨φ.hom ∘ x, hx.comp _, by rw [d₁₂_comp, hxz]; rfl⟩

lemma mapH2S_π (z : levelCocyclesS₂ S A) : mapH2S S φ (continuousH2Sπ S A z) = continuousH2Sπ S B (mapZ2S S φ z) :=
  rfl

end functorial

section inv
variable {k : Type} [CommRing k] {H : Type} [Group H]

def invMap {A B : Rep.{0} k H} (φ : A ⟶ B) : A.ρ.invariants →ₗ[k] B.ρ.invariants where
  toFun x := ⟨φ.hom x, fun g => by rw [← Rep.hom_comm_apply, x.2 g]⟩
  map_add' _ _ := Subtype.ext (map_add _ _ _)
  map_smul' _ _ := Subtype.ext (map_smul _ _ _)

noncomputable def invEquiv {A B : Rep.{0} k H} (e : A ≅ B) : A.ρ.invariants ≃ₗ[k] B.ρ.invariants :=
  { invMap e.hom with
    invFun := invMap e.inv
    left_inv := fun x => Subtype.ext (by
      show e.inv.hom (e.hom.hom x) = x
      have h : (e.hom ≫ e.inv).hom x = (𝟙 A : A ⟶ A).hom x := by rw [e.hom_inv_id]
      exact h)
    right_inv := fun x => Subtype.ext (by
      show e.hom.hom (e.inv.hom x) = x
      have h : (e.inv ≫ e.hom).hom x = (𝟙 B : B ⟶ B).hom x := by rw [e.inv_hom_id]
      exact h) }

end inv

end P2mS25PSI

open P2mS25PSI in
set_option maxHeartbeats 6400000 in
theorem solution
    {p : ℕ} [Fact p.Prime] (S : Finset Nat.Primes)
    (M N : Rep.{0} (ZMod p) (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (e : M ≅ N) :
    finrank (ZMod p) M.ρ.invariants = finrank (ZMod p) N.ρ.invariants ∧
    finrank (ZMod p) (continuousH1S S M) = finrank (ZMod p) (continuousH1S S N) ∧
    finrank (ZMod p) (continuousH2S S M) = finrank (ZMod p) (continuousH2S S N) ∧
    finrank (ZMod p) (Rep.res (extArithLoc S (Sum.inl ())) M).ρ.invariants
      = finrank (ZMod p) (Rep.res (extArithLoc S (Sum.inl ())) N).ρ.invariants ∧
    finrank (ZMod p) M = finrank (ZMod p) N := by
  classical
  have hid : ∀ (x : M), e.inv.hom (e.hom.hom x) = x := fun x => by
    have h : (e.hom ≫ e.inv).hom x = (𝟙 M : M ⟶ M).hom x := by rw [e.hom_inv_id]
    exact h
  have hid' : ∀ (y : N), e.hom.hom (e.inv.hom y) = y := fun y => by
    have h : (e.inv ≫ e.hom).hom y = (𝟙 N : N ⟶ N).hom y := by rw [e.inv_hom_id]
    exact h
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  ·
    exact (invEquiv e).finrank_eq
  ·
    have h1 : ∀ x : H1 M, (map (MonoidHom.id Γ) e.inv 1).hom ((map (MonoidHom.id Γ) e.hom 1).hom x) = x := by
      intro x
      have hc : map (MonoidHom.id Γ) e.hom 1 ≫ map (MonoidHom.id Γ) e.inv 1 = 𝟙 _ := by
        rw [← map_id_comp, e.hom_inv_id, map_id]
      exact congrArg (fun f : H1 M ⟶ H1 M => f.hom x) hc
    have h2 : ∀ y : H1 N, (map (MonoidHom.id Γ) e.hom 1).hom ((map (MonoidHom.id Γ) e.inv 1).hom y) = y := by
      intro y
      have hc : map (MonoidHom.id Γ) e.inv 1 ≫ map (MonoidHom.id Γ) e.hom 1 = 𝟙 _ := by
        rw [← map_id_comp, e.inv_hom_id, map_id]
      exact congrArg (fun f : H1 N ⟶ H1 N => f.hom y) hc
    let E : continuousH1S S M ≃ₗ[ZMod p] continuousH1S S N :=
      { mapH1S S e.hom with
        invFun := mapH1S S e.inv
        left_inv := fun x => Subtype.ext (by rw [LinearMap.toFun_eq_coe, coe_mapH1S, coe_mapH1S]; exact h1 x)
        right_inv := fun y => Subtype.ext (by rw [LinearMap.toFun_eq_coe, coe_mapH1S, coe_mapH1S]; exact h2 y) }
    exact E.finrank_eq
  ·
    have hz : ∀ z : levelCocyclesS₂ S M, mapZ2S S e.inv (mapZ2S S e.hom z) = z := fun z =>
      Subtype.ext (funext fun st => by rw [coe_mapZ2S, Function.comp_apply, coe_mapZ2S, Function.comp_apply, hid])
    have hz' : ∀ z : levelCocyclesS₂ S N, mapZ2S S e.hom (mapZ2S S e.inv z) = z := fun z =>
      Subtype.ext (funext fun st => by rw [coe_mapZ2S, Function.comp_apply, coe_mapZ2S, Function.comp_apply, hid'])
    have hsurjM : Function.Surjective (continuousH2Sπ S M) := Submodule.Quotient.mk_surjective _
    have hsurjN : Function.Surjective (continuousH2Sπ S N) := Submodule.Quotient.mk_surjective _
    let E : continuousH2S S M ≃ₗ[ZMod p] continuousH2S S N :=
      { mapH2S S e.hom with
        invFun := mapH2S S e.inv
        left_inv := fun x => by
          obtain ⟨z, rfl⟩ := hsurjM x
          show mapH2S S e.inv (mapH2S S e.hom (continuousH2Sπ S M z)) = continuousH2Sπ S M z
          rw [mapH2S_π, mapH2S_π, hz]
        right_inv := fun y => by
          obtain ⟨z, rfl⟩ := hsurjN y
          show mapH2S S e.hom (mapH2S S e.inv (continuousH2Sπ S N z)) = continuousH2Sπ S N z
          rw [mapH2S_π, mapH2S_π, hz'] }
    exact E.finrank_eq
  ·
    exact (invEquiv ((Rep.resFunctor (extArithLoc S (Sum.inl ()))).mapIso e)).finrank_eq
  ·
    let E : M ≃ₗ[ZMod p] N :=
      { e.hom.hom.toLinearMap with
        invFun := e.inv.hom
        left_inv := hid
        right_inv := hid' }
    exact E.finrank_eq
