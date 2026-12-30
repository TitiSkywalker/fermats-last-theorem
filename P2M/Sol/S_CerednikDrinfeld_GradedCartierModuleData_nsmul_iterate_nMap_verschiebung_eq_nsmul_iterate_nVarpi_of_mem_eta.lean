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
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.Order.Types.Arithmetic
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
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Sheaves.Init
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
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
namespace P2MW.S_CerednikDrinfeld_GradedCartierModuleData_nsmul_iterate_nMap_verschiebung_eq_nsmul_iterate_nVarpi_of_mem_eta

set_option autoImplicit false

open CerednikDrinfeld

namespace EtaNV
open CerednikDrinfeld
variable {p : ℕ} [hp : Fact p.Prime] {B : Type} [CommRing B] {j : Zp2 p →+* B}

theorem nsmul_nMk (D : GradedCartierModuleData p B j) (n : ℕ) (x y : D.M) :
    n • D.nMk (x, y) = D.nMk (n • x, n • y) := by
  rw [← map_nsmul]; rfl

theorem nVarpi_nMk (D : GradedCartierModuleData p B j) (x y : D.M) :
    D.nVarpi (D.nMk (x, y)) = D.nMk (D.varpi x, D.varpi y) := rfl

theorem nMk_sub (D : GradedCartierModuleData p B j) (x y x' y' : D.M) :
    D.nMk (x, y) - D.nMk (x', y') = D.nMk (x - x', y - y') := by
  rw [← map_sub]; rfl

theorem nsmul_eq_zero_of_lambda_eq_zero (D : GradedCartierModuleData p B j)
    (hVF : ∀ m : D.M, D.verschiebung (D.frobenius m) = (p : ℕ) • m)
    (z : D.NMod) (hz : D.lambda z = 0) : (p : ℕ) • z = 0 := by
  obtain ⟨⟨a, b⟩, rfl⟩ := D.nMk_surjective z
  rw [GradedCartierModuleData.lambda_nMk] at hz
  rw [nsmul_nMk, ← hVF a, ← D.frobenius_verschiebung b]

  have h1 : D.nMk (D.verschiebung (D.frobenius a), D.frobenius (D.verschiebung b)) =
      D.nMk (0, D.varpi (D.frobenius a) + D.frobenius (D.verschiebung b)) := by
    have hrel := D.nMk_verschiebung_neg_varpi (D.frobenius a)
    have : D.nMk (D.verschiebung (D.frobenius a), D.frobenius (D.verschiebung b)) =
        D.nMk (D.verschiebung (D.frobenius a), -D.varpi (D.frobenius a)) +
          D.nMk (0, D.varpi (D.frobenius a) + D.frobenius (D.verschiebung b)) := by
      rw [← map_add, Prod.mk_add_mk, add_zero]
      congr 1
      ext <;> simp
    rw [this, hrel, zero_add]
  rw [h1, D.varpi_frobenius, ← map_add, hz, map_zero]
  have : D.nMk (0, 0) = 0 := map_zero D.nMk
  exact this

theorem verschiebung_lambda_eq_varpi_lambda (D : GradedCartierModuleData p B j)
    (hVF : ∀ m : D.M, D.verschiebung (D.frobenius m) = (p : ℕ) • m)
    (L : D.M →+ D.NMod) (hL : D.IsCartierLMap L)
    (y : D.NMod) (hy : y ∈ D.eta L hL.map_verschiebung) :
    D.verschiebung (D.lambda y) = D.varpi (D.lambda y) := by
  obtain ⟨⟨x, x'⟩, rfl⟩ := D.nMk_surjective y
  rw [GradedCartierModuleData.mem_eta_iff, GradedCartierModuleData.phi_nMk] at hy

  have key := congrArg D.lambda hy
  rw [map_add, hL.lambda_comp, GradedCartierModuleData.lambda_nMk, GradedCartierModuleData.lambda_nMk,
    map_zero, add_zero] at key
  rw [GradedCartierModuleData.lambda_nMk, map_add, map_add, D.varpi_varpi, D.varpi_verschiebung,
    ← map_add D.verschiebung, ← key, map_add, hVF]

theorem main (D : GradedCartierModuleData p B j)
    (hVF : ∀ m : D.M, D.verschiebung (D.frobenius m) = (p : ℕ) • m)
    (L : D.M →+ D.NMod) (hL : D.IsCartierLMap L)
    (NV : D.NMod →+ D.NMod) (hNV : ∀ x y : D.M, NV (D.nMk (x, y)) = D.nMk (D.verschiebung x, D.verschiebung y))
    (m : ℕ) (y : D.NMod) (hy : y ∈ D.eta L hL.map_verschiebung) :
    (p : ℕ) • ((⇑NV)^[m] y) = (p : ℕ) • ((⇑D.nVarpi)^[m] y) := by

  have one : ∀ y : D.NMod, y ∈ D.eta L hL.map_verschiebung → (p : ℕ) • NV y = (p : ℕ) • D.nVarpi y := by
    intro y hy
    have hVl := verschiebung_lambda_eq_varpi_lambda D hVF L hL y hy
    obtain ⟨⟨x, x'⟩, rfl⟩ := D.nMk_surjective y
    rw [hNV, nVarpi_nMk, ← sub_eq_zero, ← nsmul_sub, nMk_sub]
    apply nsmul_eq_zero_of_lambda_eq_zero D hVF
    rw [GradedCartierModuleData.lambda_nMk, map_sub, map_sub, D.varpi_verschiebung, D.varpi_varpi]
    rw [GradedCartierModuleData.lambda_nMk, map_add, map_add, D.varpi_varpi, D.varpi_verschiebung] at hVl

    have : D.verschiebung (D.varpi x) - (p : ℕ) • x + (D.verschiebung (D.verschiebung x') - D.verschiebung (D.varpi x')) =
        (D.verschiebung (D.varpi x) + D.verschiebung (D.verschiebung x')) - ((p : ℕ) • x + D.verschiebung (D.varpi x')) := by
      abel
    rw [this, hVl, sub_self]

  have comm : ∀ z : D.NMod, NV (D.nVarpi z) = D.nVarpi (NV z) := by
    intro z
    obtain ⟨⟨a, b⟩, rfl⟩ := D.nMk_surjective z
    rw [nVarpi_nMk, hNV, hNV, nVarpi_nMk, D.varpi_verschiebung, D.varpi_verschiebung]
  have commIter : ∀ (n : ℕ) (z : D.NMod), NV ((⇑D.nVarpi)^[n] z) = (⇑D.nVarpi)^[n] (NV z) := by
    intro n
    induction n with
    | zero => intro z; rfl
    | succ n ih => intro z; rw [Function.iterate_succ_apply', Function.iterate_succ_apply', comm, ih]
  have iterNsmul : ∀ (n : ℕ) (w : D.NMod), (⇑D.nVarpi)^[n] ((p : ℕ) • w) = (p : ℕ) • (⇑D.nVarpi)^[n] w := by
    intro n
    induction n with
    | zero => intro w; rfl
    | succ n ih => intro w; rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih, map_nsmul]
  induction m with
  | zero => rfl
  | succ m ih =>
    calc (p : ℕ) • ((⇑NV)^[m + 1] y) = NV ((p : ℕ) • ((⇑NV)^[m] y)) := by
            rw [Function.iterate_succ_apply', map_nsmul]
      _ = NV ((p : ℕ) • ((⇑D.nVarpi)^[m] y)) := by rw [ih]
      _ = (⇑D.nVarpi)^[m] ((p : ℕ) • NV y) := by rw [map_nsmul, commIter, iterNsmul]
      _ = (⇑D.nVarpi)^[m] ((p : ℕ) • D.nVarpi y) := by rw [one y hy]
      _ = (p : ℕ) • ((⇑D.nVarpi)^[m + 1] y) := by rw [iterNsmul, Function.iterate_succ_apply]

end EtaNV

theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type} [CommRing B] {j : Zp2 p →+* B}
    (D : GradedCartierModuleData p B j)
    (hVF : ∀ m : D.M, D.verschiebung (D.frobenius m) = (p : ℕ) • m)
    (L : D.M →+ D.NMod) (hL : D.IsCartierLMap L)
    (NV : D.NMod →+ D.NMod)
    (hNV : ∀ x y : D.M, NV (D.nMk (x, y)) = D.nMk (D.verschiebung x, D.verschiebung y))
    (m : ℕ) (y : D.NMod) (hy : y ∈ D.eta L hL.map_verschiebung) :
    (p : ℕ) • ((⇑NV)^[m] y) = (p : ℕ) • ((⇑D.nVarpi)^[m] y) :=
  EtaNV.main D hVF L hL NV hNV m y hy
