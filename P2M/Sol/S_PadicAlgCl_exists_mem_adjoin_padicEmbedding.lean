module
public import Definitions.Def_GaloisRep_CompletionBridge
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
import Batteries.Data.NameSet
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.CliffordAlgebra.Basic
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.ValuativeRel
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.ZFC.Basic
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.MetricSpace.Ultra.Pi
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_PadicAlgCl_exists_mem_adjoin_padicEmbedding

set_option autoImplicit false
open scoped IntermediateField
open Polynomial
open scoped Pointwise

private theorem exists_padicEmbedding_eq_of_isIntegral_A (q : ℕ) [Fact q.Prime] {β : PadicAlgCl q}
    (hβ : IsIntegral ℚ β) : ∃ b : AlgebraicClosure ℚ, padicEmbedding q b = β := by
  classical
  set p : ℚ[X] := minpoly ℚ β with hp
  have hpm : p.Monic := minpoly.monic hβ
  set pQ : (AlgebraicClosure ℚ)[X] := p.map (algebraMap ℚ (AlgebraicClosure ℚ)) with hpQ
  have hsplit : pQ.Splits := IsAlgClosed.splits _
  have hcard : pQ.roots.card = pQ.natDegree := hsplit.natDegree_eq_card_roots.symm
  have hmap := Polynomial.roots_map_of_injective_of_card_eq_natDegree
    (f := (padicEmbedding q : AlgebraicClosure ℚ →+* PadicAlgCl q))
    (padicEmbedding q : AlgebraicClosure ℚ →+* PadicAlgCl q).injective hcard
  have hpL : pQ.map (padicEmbedding q : AlgebraicClosure ℚ →+* PadicAlgCl q)
      = p.map (algebraMap ℚ (PadicAlgCl q)) := by
    rw [hpQ, Polynomial.map_map]
    congr 1
    exact Subsingleton.elim _ _
  have hβroot : β ∈ (p.map (algebraMap ℚ (PadicAlgCl q))).roots := by
    rw [Polynomial.mem_roots (hpm.map _).ne_zero, Polynomial.IsRoot.def, Polynomial.eval_map,
      ← Polynomial.aeval_def]
    exact minpoly.aeval ℚ β
  rw [← hpL, ← hmap, Multiset.mem_map] at hβroot
  obtain ⟨b, -, hb⟩ := hβroot
  exact ⟨b, hb⟩

theorem solution
    (q : ℕ) [Fact q.Prime] (α : PadicAlgCl q) :
    ∃ b : AlgebraicClosure ℚ, α ∈ ℚ_[q]⟮padicEmbedding q b⟯ := by
  classical
  haveI : IsKrasner ℚ_[q] (PadicAlgCl q) := IsKrasner.of_completeSpace _ _
  have hαi : IsIntegral ℚ_[q] α := (Algebra.IsAlgebraic.isAlgebraic (R := ℚ_[q]) α).isIntegral
  set f : ℚ_[q][X] := minpoly ℚ_[q] α with hf
  have hfm : f.Monic := minpoly.monic hαi
  have hfα : aeval α f = 0 := minpoly.aeval _ _

  set S : Finset (PadicAlgCl q) := ((f.aroots (PadicAlgCl q)).toFinset).erase α with hS
  obtain ⟨δ, hδ0, hδ⟩ : ∃ δ : ℝ, 0 < δ ∧ ∀ x ∈ S, δ ≤ ‖α - x‖ := by
    by_cases hS0 : S.Nonempty
    · obtain ⟨x, hx, hmin⟩ := S.exists_min_image (fun x => ‖α - x‖) hS0
      have hxα : x ≠ α := (Finset.mem_erase.mp hx).1
      exact ⟨‖α - x‖, norm_pos_iff.mpr (sub_ne_zero.mpr hxα.symm), hmin⟩
    · exact ⟨1, one_pos, fun x hx => (hS0 ⟨x, hx⟩).elim⟩

  have hn0 : f.natDegree ≠ 0 := (minpoly.natDegree_pos hαi).ne'
  have hC0 : 0 < max ‖α‖ 1 := lt_max_of_lt_right one_pos
  have hC0' : max ‖α‖ 1 ≠ 0 := hC0.ne'
  obtain ⟨ε, hε0, hbound⟩ : ∃ ε : ℝ, 0 < ε ∧
      ((f.natDegree + 1 : ℝ) * ε) ^ (f.natDegree : ℝ)⁻¹ * max ‖α‖ 1 < δ := by
    refine ⟨(δ / (2 * max ‖α‖ 1)) ^ f.natDegree / (f.natDegree + 1), by positivity, ?_⟩
    rw [mul_div_cancel₀ _ (by positivity : (f.natDegree + 1 : ℝ) ≠ 0),
      Real.pow_rpow_inv_natCast (by positivity) hn0]
    have : δ / (2 * max ‖α‖ 1) * max ‖α‖ 1 = δ / 2 := by
      field_simp
    rw [this]
    linarith

  have hd : DenseRange (algebraMap ℚ ℚ_[q]) := Padic.denseRange_ratCast q
  obtain ⟨g, hgm, hgdeg, hgc⟩ :=
    Polynomial.exists_monic_and_natDegree_eq_and_norm_map_algebraMap_coeff_sub_lt
      (K := ℚ) (L := ℚ_[q]) hd hfm hε0
  have hg'm : (g.map (algebraMap ℚ ℚ_[q])).Monic := hgm.map _
  have hg'deg : (g.map (algebraMap ℚ ℚ_[q])).natDegree = f.natDegree := by
    rw [hgm.natDegree_map, hgdeg]

  obtain ⟨β, hβ, hαβ⟩ := Polynomial.exists_aroots_norm_sub_lt_of_norm_coeff_sub_lt
    (K := ℚ_[q]) (L := PadicAlgCl q) hε0 hfα hfm hg'm hg'deg hgc (IsAlgClosed.splits _)
  have hαβ' : ‖α - β‖ < δ := hαβ.trans hbound

  have hβg : aeval β g = 0 := by
    have h := (Polynomial.mem_aroots'.mp hβ).2
    rwa [Polynomial.aeval_map_algebraMap] at h
  have hβi : IsIntegral ℚ β := ⟨g, hgm, by rwa [← Polynomial.aeval_def]⟩
  obtain ⟨b, hb⟩ := exists_padicEmbedding_eq_of_isIntegral_A q hβi
  refine ⟨b, ?_⟩
  rw [hb]

  refine IsKrasner.krasner (K := ℚ_[q]) (minpoly.irreducible hαi).separable (IsAlgClosed.splits _)
    (Algebra.IsAlgebraic.isAlgebraic (R := ℚ_[q]) β).isIntegral ?_
  intro x' hx' hne
  refine hαβ'.trans_le (hδ x' ?_)
  rw [hS, Finset.mem_erase, Multiset.mem_toFinset, Polynomial.mem_aroots']
  exact ⟨fun h => hne h.symm, (hfm.map _).ne_zero, hx'.aeval_eq_zero⟩
