module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.StructureGroupoid
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Lists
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
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Sheaves.Init
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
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
namespace P2MW.S_CerednikDrinfeld_GradedCartierModuleData_IsCanonicalLMap_exists_comp_eq_nMap_comp_of_bijective

set_option autoImplicit false

noncomputable section

namespace P2mIsoL

open CerednikDrinfeld CerednikDrinfeld.GradedCartierModuleData

variable {p : ℕ} [Fact p.Prime] {B : Type} [CommRing B] {j : Zp2 p →+* B}

theorem nMap_smul (D D' : GradedCartierModuleData p B j) (f : D.M →+ D'.M)
    (hW : ∀ (w : WittVector p B) (x : D.M), f (w • x) = w • f x)
    (hV : ∀ x, f (D.verschiebung x) = D'.verschiebung (f x))
    (hPi : ∀ x, f (D.varpi x) = D'.varpi (f x)) (w : WittVector p B) (z : D.NMod) :
    D.nMap D' f hV hPi (w • z) = w • D.nMap D' f hV hPi z := by
  obtain ⟨⟨m, m'⟩, rfl⟩ := D.nMk_surjective z
  rw [smul_nMk, nMap_nMk, nMap_nMk, smul_nMk, hW, hW]

theorem nMap_nMap {B'' : Type} [CommRing B''] {j'' : Zp2 p →+* B''}
    (D₁ : GradedCartierModuleData p B'' j'') (D D' : GradedCartierModuleData p B j)
    (g : D₁.M →+ D.M) (hgV : ∀ x, g (D₁.verschiebung x) = D.verschiebung (g x))
    (hgPi : ∀ x, g (D₁.varpi x) = D.varpi (g x))
    (f : D.M →+ D'.M) (hV : ∀ x, f (D.verschiebung x) = D'.verschiebung (f x))
    (hPi : ∀ x, f (D.varpi x) = D'.varpi (f x))
    (hcV : ∀ x, (f.comp g) (D₁.verschiebung x) = D'.verschiebung ((f.comp g) x))
    (hcPi : ∀ x, (f.comp g) (D₁.varpi x) = D'.varpi ((f.comp g) x)) (z : D₁.NMod) :
    D.nMap D' f hV hPi (D₁.nMap D g hgV hgPi z) = D₁.nMap D' (f.comp g) hcV hcPi z := by
  obtain ⟨⟨m, m'⟩, rfl⟩ := D₁.nMk_surjective z
  rw [nMap_nMk, nMap_nMk, nMap_nMk]
  rfl

theorem isHomogeneousVBasis_of_bijective (D D' : GradedCartierModuleData p B j) (f : D.M →+ D'.M)
    (hf : Function.Bijective f)
    (hW : ∀ (w : WittVector p B) (x : D.M), f (w • x) = w • f x)
    (hV : ∀ x, f (D.verschiebung x) = D'.verschiebung (f x))
    (hpc : ∀ (i : Fin 2) (x : D.M), x ∈ D.piece i → f x ∈ D'.piece i)
    (γ : Fin 2 → D.M) (hγ : D.IsHomogeneousVBasis γ) :
    D'.IsHomogeneousVBasis (fun i => f (γ i)) := by
  refine ⟨fun i => hpc i _ (hγ.1 i), fun x' => ?_⟩
  obtain ⟨x, rfl⟩ := hf.2 x'
  obtain ⟨cy, hcy, huniq⟩ := hγ.2 x
  have hform : ∀ (c : Fin 2 → B) (y : D.M),
      f ((∑ i : Fin 2, WittVector.teichmuller p (c i) • γ i) + D.verschiebung y) =
        (∑ i : Fin 2, WittVector.teichmuller p (c i) • f (γ i)) + D'.verschiebung (f y) := by
    intro c y
    rw [map_add, map_sum, hV]
    congr 1
    exact Finset.sum_congr rfl fun i _ => hW _ _
  refine ⟨(cy.1, f cy.2), ?_, ?_⟩
  · show f x = (∑ i : Fin 2, WittVector.teichmuller p (cy.1 i) • f (γ i)) + D'.verschiebung (f cy.2)
    rw [← hform, ← hcy]
  · rintro ⟨c, y'⟩ h
    obtain ⟨y, rfl⟩ := hf.2 y'
    have hx : x = (∑ i : Fin 2, WittVector.teichmuller p (c i) • γ i) + D.verschiebung y := by
      apply hf.1
      rw [hform]; exact h
    have := huniq (c, y) hx
    show (c, f y) = (cy.1, f cy.2)
    rw [show c = cy.1 from congrArg Prod.fst this, show y = cy.2 from congrArg Prod.snd this]

end P2mIsoL

end

open CerednikDrinfeld CerednikDrinfeld.GradedCartierModuleData P2mIsoL in
theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type} [CommRing B] (j : CerednikDrinfeld.Zp2 p →+* B)
    (D D' : CerednikDrinfeld.GradedCartierModuleData p B j) (hD : D.IsSpecialCartierModule)
    (f : D.M →+ D'.M) (hf : Function.Bijective f)
    (hW : ∀ (w : WittVector p B) (x : D.M), f (w • x) = w • f x)
    (hF : ∀ x, f (D.frobenius x) = D'.frobenius (f x))
    (hV : ∀ x, f (D.verschiebung x) = D'.verschiebung (f x))
    (hPi : ∀ x, f (D.varpi x) = D'.varpi (f x))
    (hpc : ∀ (i : Fin 2) (x : D.M), x ∈ D.piece i → f x ∈ D'.piece i)
    (L : D.M →+ D.NMod) (hL : D.IsCanonicalLMap L) :
    ∃ L' : D'.M →+ D'.NMod, D'.IsCanonicalLMap L' ∧
      ∀ x : D.M, L' (f x) = D.nMap D' f hV hPi (L x) := by
  classical

  let e : D.M ≃+ D'.M := AddEquiv.ofBijective f hf
  have he : ∀ x, e x = f x := fun _ => rfl
  have hes : ∀ y, f (e.symm y) = y := fun y => by rw [← he, AddEquiv.apply_symm_apply]
  have hse : ∀ x, e.symm (f x) = x := fun x => by rw [← he, AddEquiv.symm_apply_apply]
  set N : D.NMod →+ D'.NMod := D.nMap D' f hV hPi with hN
  let L' : D'.M →+ D'.NMod := N.comp (L.comp e.symm.toAddMonoidHom)
  have hL'f : ∀ x, L' (f x) = N (L x) := fun x => by
    show N (L (e.symm (f x))) = N (L x); rw [hse]
  refine ⟨L', ⟨⟨?_, ?_, ?_⟩, ?_⟩, hL'f⟩
  ·
    intro w y
    obtain ⟨x, rfl⟩ := hf.2 y
    rw [← hW, hL'f, hL'f, hL.isCartierLMap.map_smul, hN, nMap_smul D D' f hW hV hPi]
  ·
    intro y
    obtain ⟨x, rfl⟩ := hf.2 y
    rw [← hV, hL'f, hL.isCartierLMap.map_verschiebung, hN, nMap_nMk, map_zero, hPi]
  ·
    intro y
    obtain ⟨x, rfl⟩ := hf.2 y
    rw [hL'f, ← hF]
    have hl := hL.isCartierLMap.lambda_comp x
    obtain ⟨⟨m, m'⟩, hm⟩ := D.nMk_surjective (L x)
    rw [← hm, lambda_nMk] at hl
    rw [hN, ← hm, nMap_nMk, lambda_nMk, ← hPi, ← hV, ← map_add, hl]
  ·
    obtain ⟨S, instS, jS, φ, hφ, htf, Dl, hDl, g, hg, Ll, hLl, hcomp⟩ := hL.exists_lift
    have hgW := hg.1; have hgF := hg.2.1; have hgV := hg.2.2.1; have hgPi := hg.2.2.2.1; have hgpc := hg.2.2.2.2.1
    obtain ⟨γ, hγl, hγ⟩ := hg.2.2.2.2.2
    have hfg : IsBaseChangeAlong' φ Dl D' (f.comp g) := by
      refine ⟨fun w x => ?_, fun x => ?_, fun x => ?_, fun x => ?_, fun i x hx => ?_, ⟨γ, hγl, ?_⟩⟩
      · show f (g (w • x)) = _; rw [hgW, hW]; rfl
      · show f (g (Dl.frobenius x)) = _; rw [hgF, hF]; rfl
      · show f (g (Dl.verschiebung x)) = _; rw [hgV, hV]; rfl
      · show f (g (Dl.varpi x)) = _; rw [hgPi, hPi]; rfl
      · exact hpc i _ (hgpc i x hx)
      · exact isHomogeneousVBasis_of_bijective D D' f hf hW hV hpc (fun i => g (γ i)) hγ
    refine ⟨S, instS, jS, φ, hφ, htf, Dl, hDl, f.comp g, hfg, Ll, hLl, fun x => ?_⟩
    show L' (f (g x)) = _
    rw [hL'f, hcomp x, hN, nMap_nMap Dl D D' g _ _ f hV hPi]
