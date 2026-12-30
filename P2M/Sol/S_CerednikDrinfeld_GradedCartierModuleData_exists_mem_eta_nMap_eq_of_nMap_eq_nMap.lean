module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Basic
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.StructureGroupoid
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Sheaves.Init
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
public import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_GradedCartierModuleData_exists_mem_eta_nMap_eq_of_nMap_eq_nMap

set_option autoImplicit false

open CerednikDrinfeld

namespace EtaMilnorKit

open CerednikDrinfeld CerednikDrinfeld.GradedCartierModuleData

variable {p : ℕ} [Fact p.Prime] {B : Type} [CommRing B] {j : Zp2 p →+* B} (D : GradedCartierModuleData p B j)

theorem nMk_eq_nMk_iff (a b a' b' : D.M) :
    D.nMk (a, b) = D.nMk (a', b') ↔ ∃ t : D.M, D.verschiebung t = a - a' ∧ -D.varpi t = b - b' := by
  rw [nMk_apply, nMk_apply, Submodule.mkQ_apply, Submodule.mkQ_apply, Submodule.Quotient.eq]
  constructor
  · rintro ⟨m, hm⟩
    rw [nRelMap_apply, Prod.mk_sub_mk, Prod.ext_iff] at hm
    exact ⟨D.ofSigma m, hm.1, by have h__af := hm.2; simp at h__af; exact h__af⟩
  · rintro ⟨t, ht, ht'⟩
    refine ⟨D.toSigma t, ?_⟩
    rw [nRelMap_apply, Prod.mk_sub_mk, Prod.ext_iff]
    exact ⟨ht, by simp at ht' ⊢; exact ht'⟩

theorem nMk_eq_zero_iff (a b : D.M) :
    D.nMk (a, b) = 0 ↔ ∃ t : D.M, D.verschiebung t = a ∧ -D.varpi t = b := by
  rw [show (0 : D.NMod) = D.nMk (0, 0) from (map_zero D.nMk).symm, nMk_eq_nMk_iff]
  simp only [sub_zero]

theorem nMap_phi {B' : Type} [CommRing B'] {j' : Zp2 p →+* B'} (D' : GradedCartierModuleData p B' j')
    (f : D.M →+ D'.M) (hV : ∀ m, f (D.verschiebung m) = D'.verschiebung (f m))
    (hP : ∀ m, f (D.varpi m) = D'.varpi (f m))
    (L : D.M →+ D.NMod) (hL : ∀ x : D.M, L (D.verschiebung x) = D.nMk (D.varpi x, 0))
    (L' : D'.M →+ D'.NMod) (hL' : ∀ x : D'.M, L' (D'.verschiebung x) = D'.nMk (D'.varpi x, 0))
    (hLL' : ∀ m, L' (f m) = D.nMap D' f hV hP (L m)) (z : D.NMod) :
    D.nMap D' f hV hP (D.phi L hL z) = D'.phi L' hL' (D.nMap D' f hV hP z) := by
  obtain ⟨⟨x, x'⟩, rfl⟩ := D.nMk_surjective z
  rw [phi_nMk, map_add, nMap_nMk, nMap_nMk, phi_nMk, hLL', map_zero]

end EtaMilnorKit

open EtaMilnorKit CerednikDrinfeld.GradedCartierModuleData

theorem solution
    (p : ℕ) [Fact p.Prime]
    {B B₀ B₁ B₀₁ : Type} [CommRing B] [CommRing B₀] [CommRing B₁] [CommRing B₀₁]
    {j : Zp2 p →+* B} {j₀ : Zp2 p →+* B₀} {j₁ : Zp2 p →+* B₁} {j₀₁ : Zp2 p →+* B₀₁}
    (D : GradedCartierModuleData p B j) (D₀ : GradedCartierModuleData p B₀ j₀)
    (D₁ : GradedCartierModuleData p B₁ j₁) (D₀₁ : GradedCartierModuleData p B₀₁ j₀₁)
    (f₀ : D.M →+ D₀.M) (f₁ : D.M →+ D₁.M) (g₀ : D₀.M →+ D₀₁.M) (g₁ : D₁.M →+ D₀₁.M)
    (hf₀V : ∀ m, f₀ (D.verschiebung m) = D₀.verschiebung (f₀ m)) (hf₀P : ∀ m, f₀ (D.varpi m) = D₀.varpi (f₀ m))
    (hf₁V : ∀ m, f₁ (D.verschiebung m) = D₁.verschiebung (f₁ m)) (hf₁P : ∀ m, f₁ (D.varpi m) = D₁.varpi (f₁ m))
    (hg₀V : ∀ m, g₀ (D₀.verschiebung m) = D₀₁.verschiebung (g₀ m)) (hg₀P : ∀ m, g₀ (D₀.varpi m) = D₀₁.varpi (g₀ m))
    (hg₁V : ∀ m, g₁ (D₁.verschiebung m) = D₀₁.verschiebung (g₁ m)) (hg₁P : ∀ m, g₁ (D₁.varpi m) = D₀₁.varpi (g₁ m))
    (hsq : ∀ m, g₀ (f₀ m) = g₁ (f₁ m))
    (hinj : ∀ m : D.M, f₀ m = 0 → f₁ m = 0 → m = 0)
    (hglue : ∀ (m₀ : D₀.M) (m₁ : D₁.M), g₀ m₀ = g₁ m₁ → ∃ m : D.M, f₀ m = m₀ ∧ f₁ m = m₁)
    (hg₀s : Function.Surjective g₀)
    (hV₀₁ : Function.Injective D₀₁.verschiebung)
    (L : D.M →+ D.NMod) (hL : D.IsCartierLMap L)
    (L₀ : D₀.M →+ D₀.NMod) (hL₀ : D₀.IsCartierLMap L₀)
    (L₁ : D₁.M →+ D₁.NMod) (hL₁ : D₁.IsCartierLMap L₁)
    (hLL₀ : ∀ m, L₀ (f₀ m) = D.nMap D₀ f₀ hf₀V hf₀P (L m))
    (hLL₁ : ∀ m, L₁ (f₁ m) = D.nMap D₁ f₁ hf₁V hf₁P (L m))
    (z₀ : D₀.NMod) (hz₀ : z₀ ∈ D₀.eta L₀ hL₀.map_verschiebung)
    (z₁ : D₁.NMod) (hz₁ : z₁ ∈ D₁.eta L₁ hL₁.map_verschiebung)
    (hcompat : D₀.nMap D₀₁ g₀ hg₀V hg₀P z₀ = D₁.nMap D₀₁ g₁ hg₁V hg₁P z₁) :
    ∃ z ∈ D.eta L hL.map_verschiebung,
      D.nMap D₀ f₀ hf₀V hf₀P z = z₀ ∧ D.nMap D₁ f₁ hf₁V hf₁P z = z₁ := by
  classical
  obtain ⟨⟨a₀, b₀⟩, rfl⟩ := D₀.nMk_surjective z₀
  obtain ⟨⟨a₁, b₁⟩, rfl⟩ := D₁.nMk_surjective z₁

  rw [nMap_nMk, nMap_nMk, nMk_eq_nMk_iff] at hcompat
  obtain ⟨t, ht, ht'⟩ := hcompat
  obtain ⟨t₀, rfl⟩ := hg₀s t

  set a₀' : D₀.M := a₀ - D₀.verschiebung t₀ with ha₀'
  set b₀' : D₀.M := b₀ + D₀.varpi t₀ with hb₀'
  have hz₀' : D₀.nMk (a₀', b₀') = D₀.nMk (a₀, b₀) := by
    rw [nMk_eq_nMk_iff]
    exact ⟨-t₀, by rw [map_neg, ha₀']; abel, by rw [map_neg, neg_neg, hb₀']; abel⟩
  have hga : g₀ a₀' = g₁ a₁ := by
    rw [ha₀', map_sub, hg₀V, ht]; abel
  have hgb : g₀ b₀' = g₁ b₁ := by
    rw [hb₀', map_add, hg₀P]
    have : g₀ b₀ - g₁ b₁ = -D₀₁.varpi (g₀ t₀) := ht'.symm
    calc g₀ b₀ + D₀₁.varpi (g₀ t₀) = (g₀ b₀ - g₁ b₁) + D₀₁.varpi (g₀ t₀) + g₁ b₁ := by abel
      _ = g₁ b₁ := by rw [this]; abel

  obtain ⟨a, hfa₀, hfa₁⟩ := hglue a₀' a₁ hga
  obtain ⟨b, hfb₀, hfb₁⟩ := hglue b₀' b₁ hgb
  refine ⟨D.nMk (a, b), ?_, ?_, ?_⟩
  ·
    rw [mem_eta_iff]
    rw [mem_eta_iff] at hz₀ hz₁
    obtain ⟨⟨c, d⟩, hcd⟩ := D.nMk_surjective (D.phi L hL.map_verschiebung (D.nMk (a, b)) - D.nMk (a, b))
    have hw₀ : D.nMap D₀ f₀ hf₀V hf₀P (D.nMk (c, d)) = 0 := by
      rw [hcd, map_sub, nMap_phi D D₀ f₀ hf₀V hf₀P L hL.map_verschiebung L₀ hL₀.map_verschiebung hLL₀,
        nMap_nMk, hfa₀, hfb₀, hz₀', hz₀, sub_self]
    have hw₁ : D.nMap D₁ f₁ hf₁V hf₁P (D.nMk (c, d)) = 0 := by
      rw [hcd, map_sub, nMap_phi D D₁ f₁ hf₁V hf₁P L hL.map_verschiebung L₁ hL₁.map_verschiebung hLL₁,
        nMap_nMk, hfa₁, hfb₁, hz₁, sub_self]
    rw [nMap_nMk, nMk_eq_zero_iff] at hw₀ hw₁
    obtain ⟨s₀, hs₀, hs₀'⟩ := hw₀
    obtain ⟨s₁, hs₁, hs₁'⟩ := hw₁
    have hgs : g₀ s₀ = g₁ s₁ := by
      apply hV₀₁
      rw [← hg₀V, ← hg₁V, hs₀, hs₁, hsq]
    obtain ⟨s, hs0, hs1⟩ := hglue s₀ s₁ hgs
    have hc : D.verschiebung s = c := by
      rw [← sub_eq_zero]
      apply hinj
      · rw [map_sub, hf₀V, hs0, hs₀, sub_self]
      · rw [map_sub, hf₁V, hs1, hs₁, sub_self]
    have hd : -D.varpi s = d := by
      rw [← sub_eq_zero]
      apply hinj
      · rw [map_sub, map_neg, hf₀P, hs0, hs₀', sub_self]
      · rw [map_sub, map_neg, hf₁P, hs1, hs₁', sub_self]
    have hw : D.nMk (c, d) = 0 := by
      rw [← hc, ← hd]; exact D.nMk_verschiebung_neg_varpi s
    rw [hw] at hcd
    exact (sub_eq_zero.mp hcd.symm)
  · rw [nMap_nMk, hfa₀, hfb₀, hz₀']
  · rw [nMap_nMk, hfa₁, hfb₁]
