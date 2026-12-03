import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.CharP.Pi
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.DiscreteValuationRing
import Mathlib.RingTheory.WittVector.Teichmuller
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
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
namespace P2MW.S_CerednikDrinfeld_FormalODModule_isCompl_lieZero_lieOne_map_and_eq_span_image

set_option autoImplicit false

universe u

namespace P2mKcLieBC

open MvFormalGroup CerednikDrinfeld CerednikDrinfeld.FormalODModule Polynomial

variable {p : ℕ} [hp : Fact p.Prime]

theorem linearPart_map {B B' : Type u} [CommRing B] [CommRing B'] (f : B →+* B') (φ : SpecialFormal.Series B) :
    MvFormalGroup.linearPart (φ.map f) = (MvFormalGroup.linearPart φ).map f := by
  ext i k
  rfl

theorem lieAct_map_apply {B B' : Type u} [CommRing B] [CommRing B'] (f : B →+* B') (X : FormalODModule p B)
    (a : Zp2 p) (v : Fin 2 → B) :
    (X.map f).lieAct a (f ∘ v) = f ∘ (X.lieAct a v) := by
  funext i
  show ((MvFormalGroup.linearPart ((X.act a).map f)).mulVec (f ∘ v)) i =
    f ((MvFormalGroup.linearPart (X.act a)).mulVec v i)
  rw [linearPart_map, RingHom.map_mulVec]

theorem mem_lieZero_iff {B : Type u} [CommRing B] (j : Zp2 p →+* B) (X : FormalODModule p B) (v : Fin 2 → B) :
    v ∈ X.lieZero j ↔ ∀ a, X.lieAct a v = j a • v := by
  simp only [FormalODModule.lieZero, Submodule.mem_iInf, LinearMap.mem_ker, LinearMap.sub_apply,
    LinearMap.smul_apply, LinearMap.id_apply, sub_eq_zero]

theorem mem_lieOne_iff {B : Type u} [CommRing B] (j : Zp2 p →+* B) (X : FormalODModule p B) (v : Fin 2 → B) :
    v ∈ X.lieOne j ↔ ∀ a, X.lieAct a v = j (WittVector.frobenius a) • v := by
  simp only [FormalODModule.lieOne, Submodule.mem_iInf, LinearMap.mem_ker, LinearMap.sub_apply,
    LinearMap.smul_apply, LinearMap.id_apply, sub_eq_zero]

theorem exists_pow_ne : ∃ c : GaloisField p 2, c ^ p ≠ c := by
  classical
  by_contra h
  push Not at h
  letI : Fintype (GaloisField p 2) := Fintype.ofFinite _
  have h1 : 1 < p := hp.out.one_lt
  have hne : (X ^ p - X : (GaloisField p 2)[X]) ≠ 0 := FiniteField.X_pow_card_sub_X_ne_zero _ h1
  have hsub : (Finset.univ : Finset (GaloisField p 2)).val ⊆ (X ^ p - X : (GaloisField p 2)[X]).roots := by
    intro c _
    rw [Polynomial.mem_roots hne, Polynomial.IsRoot, eval_sub, eval_pow, eval_X, h c, sub_self]
  have hcard := Polynomial.card_le_degree_of_subset_roots hsub
  rw [FiniteField.X_pow_card_sub_X_natDegree_eq _ h1, Finset.card_univ, Fintype.card_eq_nat_card,
    GaloisField.card p 2 two_ne_zero] at hcard
  have : p < p ^ 2 := by
    rw [pow_two]
    exact lt_mul_of_one_lt_left hp.out.pos h1
  omega

theorem exists_isUnit_frobenius_sub : ∃ a : Zp2 p, IsUnit (WittVector.frobenius a - a) := by
  obtain ⟨c, hc⟩ := exists_pow_ne (p := p)
  refine ⟨WittVector.teichmuller p c, WittVector.isUnit_of_coeff_zero_ne_zero _ ?_⟩
  have h0 : (WittVector.frobenius (WittVector.teichmuller p c) - WittVector.teichmuller p c).coeff 0 =
      c ^ p - c := by
    have := (WittVector.constantCoeff (p := p) (R := GaloisField p 2)).map_sub
      (WittVector.frobenius (WittVector.teichmuller p c)) (WittVector.teichmuller p c)
    simp only [WittVector.constantCoeff_apply] at this
    rw [this, WittVector.coeff_frobenius_charP, WittVector.teichmuller_coeff_zero]
  rw [h0]
  exact sub_ne_zero.mpr hc

section Main

variable {B : Type u} [CommRing B] (j : Zp2 p →+* B) (X : FormalODModule p B)
  {B' : Type u} [CommRing B'] (f : B →+* B')

theorem comp_mem_lieZero {v : Fin 2 → B} (hv : v ∈ X.lieZero j) : ⇑f ∘ v ∈ (X.map f).lieZero (f.comp j) := by
  rw [mem_lieZero_iff]
  intro a
  rw [lieAct_map_apply, (mem_lieZero_iff j X v).mp hv a]
  funext i
  simp only [Function.comp_apply, Pi.smul_apply, smul_eq_mul, map_mul, RingHom.comp_apply]

theorem comp_mem_lieOne {v : Fin 2 → B} (hv : v ∈ X.lieOne j) : ⇑f ∘ v ∈ (X.map f).lieOne (f.comp j) := by
  rw [mem_lieOne_iff]
  intro a
  rw [lieAct_map_apply, (mem_lieOne_iff j X v).mp hv a]
  funext i
  simp only [Function.comp_apply, Pi.smul_apply, smul_eq_mul, map_mul, RingHom.comp_apply]

theorem span_le_lieZero :
    Submodule.span B' ((fun v : Fin 2 → B => ⇑f ∘ v) '' (X.lieZero j : Set (Fin 2 → B))) ≤
      (X.map f).lieZero (f.comp j) := by
  rw [Submodule.span_le]
  rintro _ ⟨v, hv, rfl⟩
  exact comp_mem_lieZero j X f hv

theorem span_le_lieOne :
    Submodule.span B' ((fun v : Fin 2 → B => ⇑f ∘ v) '' (X.lieOne j : Set (Fin 2 → B))) ≤
      (X.map f).lieOne (f.comp j) := by
  rw [Submodule.span_le]
  rintro _ ⟨v, hv, rfl⟩
  exact comp_mem_lieOne j X f hv

theorem disjoint_lie : Disjoint ((X.map f).lieZero (f.comp j)) ((X.map f).lieOne (f.comp j)) := by
  rw [Submodule.disjoint_def]
  intro v h0 h1
  obtain ⟨a, ha⟩ := exists_isUnit_frobenius_sub (p := p)
  have e0 := (mem_lieZero_iff _ _ v).mp h0 a
  have e1 := (mem_lieOne_iff _ _ v).mp h1 a
  have key : ((f.comp j) (WittVector.frobenius a - a)) • v = 0 := by
    rw [map_sub, sub_smul, ← e1, ← e0, sub_self]
  have hu : IsUnit ((f.comp j) (WittVector.frobenius a - a)) := ha.map _
  exact (hu.smul_left_cancel).mp (key.trans (smul_zero _).symm)

theorem sup_span_eq_top (hLie : IsCompl (X.lieZero j) (X.lieOne j)) :
    Submodule.span B' ((fun v : Fin 2 → B => ⇑f ∘ v) '' (X.lieZero j : Set (Fin 2 → B))) ⊔
      Submodule.span B' ((fun v : Fin 2 → B => ⇑f ∘ v) '' (X.lieOne j : Set (Fin 2 → B))) = ⊤ := by
  rw [eq_top_iff]
  intro w _

  have hfv : ∀ v : Fin 2 → B, ⇑f ∘ v ∈
      Submodule.span B' ((fun v : Fin 2 → B => ⇑f ∘ v) '' (X.lieZero j : Set (Fin 2 → B))) ⊔
        Submodule.span B' ((fun v : Fin 2 → B => ⇑f ∘ v) '' (X.lieOne j : Set (Fin 2 → B))) := by
    intro v
    have hv : v ∈ X.lieZero j ⊔ X.lieOne j := by rw [hLie.sup_eq_top]; exact Submodule.mem_top
    obtain ⟨x, hx, y, hy, rfl⟩ := Submodule.mem_sup.mp hv
    have hsum : ⇑f ∘ (x + y) = ⇑f ∘ x + ⇑f ∘ y := by
      funext i; exact f.map_add (x i) (y i)
    rw [hsum]
    exact Submodule.add_mem_sup (Submodule.subset_span ⟨x, hx, rfl⟩) (Submodule.subset_span ⟨y, hy, rfl⟩)

  have hw : w = ∑ i : Fin 2, w i • (⇑f ∘ (Pi.single i (1 : B) : Fin 2 → B)) := by
    funext k
    rw [Finset.sum_apply, Fin.sum_univ_two]
    fin_cases k <;> simp
  rw [hw]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (hfv _)

theorem main (hLie : IsCompl (X.lieZero j) (X.lieOne j)) :
    IsCompl ((X.map f).lieZero (f.comp j)) ((X.map f).lieOne (f.comp j)) ∧
    (X.map f).lieZero (f.comp j) =
      Submodule.span B' ((fun v : Fin 2 → B => ⇑f ∘ v) '' (X.lieZero j : Set (Fin 2 → B))) ∧
    (X.map f).lieOne (f.comp j) =
      Submodule.span B' ((fun v : Fin 2 → B => ⇑f ∘ v) '' (X.lieOne j : Set (Fin 2 → B))) := by
  have hd := disjoint_lie j X f
  have hS₀ := span_le_lieZero j X f
  have hS₁ := span_le_lieOne j X f
  have htop := sup_span_eq_top j X f hLie
  have hcod : Codisjoint ((X.map f).lieZero (f.comp j)) ((X.map f).lieOne (f.comp j)) := by
    rw [codisjoint_iff, eq_top_iff, ← htop]
    exact sup_le_sup hS₀ hS₁
  refine ⟨⟨hd, hcod⟩, le_antisymm ?_ hS₀, le_antisymm ?_ hS₁⟩
  · intro v hv
    have hv' : v ∈ (⊤ : Submodule B' (Fin 2 → B')) := Submodule.mem_top
    rw [← htop] at hv'
    obtain ⟨x, hx, y, hy, rfl⟩ := Submodule.mem_sup.mp hv'
    have hy0 : y ∈ (X.map f).lieZero (f.comp j) := by
      have := Submodule.sub_mem _ hv (hS₀ hx)
      rwa [add_sub_cancel_left] at this
    have : y = 0 := (Submodule.disjoint_def.mp hd) y hy0 (hS₁ hy)
    rw [this, add_zero]
    exact hx
  · intro v hv
    have hv' : v ∈ (⊤ : Submodule B' (Fin 2 → B')) := Submodule.mem_top
    rw [← htop] at hv'
    obtain ⟨x, hx, y, hy, rfl⟩ := Submodule.mem_sup.mp hv'
    have hx1 : x ∈ (X.map f).lieOne (f.comp j) := by
      have := Submodule.sub_mem _ hv (hS₁ hy)
      rwa [add_sub_cancel_right] at this
    have : x = 0 := (Submodule.disjoint_def.mp hd) x (hS₀ hx) hx1
    rw [this, zero_add]
    exact hy

end Main

end P2mKcLieBC

theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type u} [CommRing B]
    (j : CerednikDrinfeld.Zp2 p →+* B) (X : CerednikDrinfeld.FormalODModule p B)
    (hLie : IsCompl (X.lieZero j) (X.lieOne j))
    {B' : Type u} [CommRing B'] (f : B →+* B') :
    IsCompl ((X.map f).lieZero (f.comp j)) ((X.map f).lieOne (f.comp j)) ∧
    (X.map f).lieZero (f.comp j) =
      Submodule.span B' ((fun v : Fin 2 → B => ⇑f ∘ v) '' (X.lieZero j : Set (Fin 2 → B))) ∧
    (X.map f).lieOne (f.comp j) =
      Submodule.span B' ((fun v : Fin 2 → B => ⇑f ∘ v) '' (X.lieOne j : Set (Fin 2 → B))) :=
  P2mKcLieBC.main j X f hLie
