module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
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
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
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
namespace P2MW.S_CerednikDrinfeld_GradedCartierModuleData_exists_hasStructureConstants_mul_eq_of_isHomogeneousVBasis

set_option autoImplicit false

noncomputable section

namespace B29AC

open CerednikDrinfeld CerednikDrinfeld.GradedCartierModuleData WittVector

variable {p : ℕ} [Fact p.Prime] {B : Type} [CommRing B] {j : Zp2 p →+* B}
  (D : GradedCartierModuleData p B j) {γ : Fin 2 → D.M} (hγ : D.IsHomogeneousVBasis γ)

theorem iterate_add (n : ℕ) (x y : D.M) :
    (⇑D.verschiebung)^[n] (x + y) = (⇑D.verschiebung)^[n] x + (⇑D.verschiebung)^[n] y := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply', Function.iterate_succ_apply', ih,
      map_add]

def expd (x : D.M) : (Fin 2 → B) × D.M := Classical.choose (hγ.2 x).exists

theorem expd_spec (x : D.M) :
    x = (∑ i : Fin 2, teichmuller p ((expd D hγ x).1 i) • γ i) + D.verschiebung (expd D hγ x).2 :=
  Classical.choose_spec (hγ.2 x).exists

theorem expd_unique (x : D.M) (c : Fin 2 → B) (y : D.M)
    (h : x = (∑ i : Fin 2, teichmuller p (c i) • γ i) + D.verschiebung y) : (c, y) = expd D hγ x :=
  (hγ.2 x).unique h (expd_spec D hγ x)

include hγ in
theorem expd_zero_of_eq (c : Fin 2 → B) (y : D.M)
    (h : (0 : D.M) = (∑ i : Fin 2, teichmuller p (c i) • γ i) + D.verschiebung y) : c = 0 ∧ y = 0 := by
  have h0 : (0 : D.M) = (∑ i : Fin 2, teichmuller p ((0 : Fin 2 → B) i) • γ i) + D.verschiebung 0 := by
    simp
  have h1 := expd_unique D hγ 0 c y h
  have h2 := expd_unique D hγ 0 0 0 h0
  have := h1.trans h2.symm
  exact ⟨congrArg Prod.fst this, congrArg Prod.snd this⟩

theorem sum_two_of_eq_zero (π : Fin 2) (c : Fin 2 → B) (h : c (π + 1) = 0) :
    (∑ i : Fin 2, teichmuller p (c i) • γ i) = teichmuller p (c π) • γ π := by
  fin_cases π
  · have h' : c 1 = 0 := h
    simp [Fin.sum_univ_two, h']
  · have h' : c 0 = 0 := h
    simp [Fin.sum_univ_two, h']

theorem add_one_add_one (k : Fin 2) : k + 1 + 1 = k := by
  fin_cases k <;> rfl

theorem decomp (k : Fin 2) (y : D.M) : ∃ u ∈ D.piece k, ∃ v ∈ D.piece (k + 1), y = u + v := by
  have htop : D.piece 0 ⊔ D.piece 1 = ⊤ := D.isCompl_piece.sup_eq_top
  have hy : y ∈ D.piece 0 ⊔ D.piece 1 := by rw [htop]; exact Submodule.mem_top
  obtain ⟨u, hu, v, hv, huv⟩ := Submodule.mem_sup.1 hy
  fin_cases k
  · exact ⟨u, hu, v, hv, huv.symm⟩
  · exact ⟨v, hv, u, hu, by rw [← huv, add_comm]⟩

theorem eq_zero_of_mem_mem (k : Fin 2) (z : D.M) (h1 : z ∈ D.piece k) (h2 : z ∈ D.piece (k + 1)) : z = 0 := by
  have hd := Submodule.disjoint_def.1 D.isCompl_piece.disjoint
  fin_cases k
  · exact hd z h1 h2
  · exact hd z h2 h1

theorem expd_graded (k : Fin 2) (x : D.M) (hx : x ∈ D.piece k) :
    (expd D hγ x).1 (k + 1) = 0 ∧ (expd D hγ x).2 ∈ D.piece (k + 1) := by
  set c := (expd D hγ x).1 with hc
  set y := (expd D hγ x).2 with hy
  have hxe : x = (∑ i : Fin 2, teichmuller p (c i) • γ i) + D.verschiebung y := expd_spec D hγ x
  obtain ⟨u, hu, v, hv, hyuv⟩ := decomp D k y

  set c' : Fin 2 → B := Pi.single (k + 1) (c (k + 1)) with hc'
  have hc'k : c' (k + 1 + 1) = 0 := by
    rw [hc', add_one_add_one, Pi.single_eq_of_ne]
    intro h; fin_cases k <;> exact absurd h (by decide)
  have hsum' : (∑ i : Fin 2, teichmuller p (c' i) • γ i) = teichmuller p (c (k + 1)) • γ (k + 1) := by
    rw [sum_two_of_eq_zero D (k + 1) c' hc'k, hc', Pi.single_eq_same]
  have hsum : (∑ i : Fin 2, teichmuller p (c i) • γ i) =
      teichmuller p (c k) • γ k + teichmuller p (c (k + 1)) • γ (k + 1) := by
    fin_cases k <;> simp [add_comm]

  have hv'1 : teichmuller p (c (k + 1)) • γ (k + 1) + D.verschiebung u ∈ D.piece (k + 1) :=
    Submodule.add_mem _ (Submodule.smul_mem _ _ (hγ.1 (k + 1))) (D.verschiebung_mem k u hu)
  have hv'0 : teichmuller p (c (k + 1)) • γ (k + 1) + D.verschiebung u ∈ D.piece k := by
    have heq : teichmuller p (c (k + 1)) • γ (k + 1) + D.verschiebung u =
        x - (teichmuller p (c k) • γ k + D.verschiebung v) := by
      rw [hxe, hsum, hyuv, map_add]; abel
    rw [heq]
    refine Submodule.sub_mem _ hx (Submodule.add_mem _ (Submodule.smul_mem _ _ (hγ.1 k)) ?_)
    have := D.verschiebung_mem (k + 1) v hv
    rwa [add_one_add_one] at this
  have hzero : teichmuller p (c (k + 1)) • γ (k + 1) + D.verschiebung u = 0 :=
    eq_zero_of_mem_mem D k _ hv'0 hv'1
  have h0 : (0 : D.M) = (∑ i : Fin 2, teichmuller p (c' i) • γ i) + D.verschiebung u := by
    rw [hsum', hzero]
  obtain ⟨hc'0, hu0⟩ := expd_zero_of_eq D hγ c' u h0
  refine ⟨?_, ?_⟩
  · have := congrFun hc'0 (k + 1)
    rwa [hc', Pi.single_eq_same] at this
  · rw [hyuv, hu0, zero_add]; exact hv

omit D hγ in
theorem natCast_p_eq : ∃ t : WittVector p B, (p : WittVector p B) = teichmuller p (p : B) + verschiebung t := by
  set x : WittVector p B := (p : WittVector p B) - teichmuller p (p : B) with hxdef
  have hx : ∀ i < 1, x.coeff i = 0 := by
    intro i hi
    have hi0 : i = 0 := by omega
    subst hi0
    rw [← constantCoeff_apply, hxdef, map_sub, map_natCast, constantCoeff_apply, teichmuller_coeff_zero, sub_self]
  refine ⟨x.shift 1, ?_⟩
  have h := eq_iterate_verschiebung hx
  rw [Function.iterate_one] at h
  rw [← h, hxdef]
  abel

def sq (i : Fin 2) : ℕ → D.M
  | 0 => D.varpi (γ i)
  | m + 1 => (expd D hγ (sq i m)).2

def cst : ℕ → Fin 2 → B := fun m i => (expd D hγ (sq D hγ i m)).1 (piIndex m i)

omit D hγ in
theorem piIndex_zero (i : Fin 2) : piIndex 0 i = i + 1 := by
  fin_cases i <;> rfl

omit D hγ in
theorem piIndex_succ (m : ℕ) (i : Fin 2) : piIndex (m + 1) i = piIndex m i + 1 := by
  apply Fin.ext
  simp only [piIndex, Fin.val_add]
  fin_cases i <;> simp

theorem sq_mem (i : Fin 2) (m : ℕ) : sq D hγ i m ∈ D.piece (piIndex m i) := by
  induction m with
  | zero => rw [piIndex_zero]; exact D.varpi_mem i _ (hγ.1 i)
  | succ m ih => rw [piIndex_succ]; exact (expd_graded D hγ _ _ ih).2

theorem sq_step (i : Fin 2) (m : ℕ) :
    sq D hγ i m = teichmuller p (cst D hγ m i) • γ (piIndex m i) + D.verschiebung (sq D hγ i (m + 1)) := by
  have h := expd_spec D hγ (sq D hγ i m)
  have hz := (expd_graded D hγ _ _ (sq_mem D hγ i m)).1
  rw [sum_two_of_eq_zero D (piIndex m i) _ hz] at h
  exact h

theorem main (i : Fin 2) (N : ℕ) :
    D.varpi (γ i) =
      (∑ m : Fin N, (⇑D.verschiebung)^[(m : ℕ)]
        (WittVector.teichmuller p (cst D hγ m i) • γ (piIndex m i))) + (⇑D.verschiebung)^[N] (sq D hγ i N) := by
  induction N with
  | zero => simp [sq]
  | succ N ih =>
    rw [Fin.sum_univ_castSucc]
    simp only [Fin.val_castSucc, Fin.val_last]
    conv_lhs => rw [ih, sq_step D hγ i N, iterate_add, ← Function.iterate_succ_apply]
    rw [add_assoc]

omit D hγ in
theorem one_add_one : (1 : Fin 2) + 1 = 0 := rfl

theorem prod_eq : cst D hγ 0 0 * cst D hγ 0 1 = (p : B) := by
  have h0 := sq_step D hγ 0 0
  have h1 := sq_step D hγ 1 0
  rw [piIndex_zero] at h0 h1
  change D.varpi (γ 0) = _ at h0
  change D.varpi (γ 1) = _ at h1
  rw [zero_add] at h0
  rw [one_add_one] at h1
  obtain ⟨t, ht⟩ := natCast_p_eq (p := p) (B := B)

  have lhs : D.varpi (D.varpi (γ 0)) =
      (∑ i : Fin 2, teichmuller p ((Pi.single (0 : Fin 2) (cst D hγ 0 0 * cst D hγ 0 1) : Fin 2 → B) i) • γ i) +
        D.verschiebung (WittVector.frobenius (teichmuller p (cst D hγ 0 0)) • sq D hγ 1 1 + D.varpi (sq D hγ 0 1)) := by
    rw [sum_two_of_eq_zero D 0 _ (by simp), Pi.single_eq_same]
    conv_lhs => rw [h0]
    rw [map_add, map_smul, h1, D.varpi_verschiebung, smul_add, smul_smul, ← map_mul, D.smul_verschiebung,
      map_add, add_assoc]
  have rhs : D.varpi (D.varpi (γ 0)) =
      (∑ i : Fin 2, teichmuller p ((Pi.single (0 : Fin 2) (p : B) : Fin 2 → B) i) • γ i) +
        D.verschiebung (t • D.frobenius (γ 0)) := by
    rw [sum_two_of_eq_zero D 0 _ (by simp), Pi.single_eq_same, D.varpi_varpi,
      ← Nat.cast_smul_eq_nsmul (WittVector p B), ht, add_smul, D.verschiebung_smul_frobenius]
  have e1 := expd_unique D hγ _ _ _ lhs
  have e2 := expd_unique D hγ _ _ _ rhs
  have := congrArg Prod.fst (e1.trans e2.symm)
  have := congrFun this 0
  exact this

end B29AC

open CerednikDrinfeld in
theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type} [CommRing B] (j : CerednikDrinfeld.Zp2 p →+* B)
    (D : CerednikDrinfeld.GradedCartierModuleData p B j) (hD : D.IsSpecialCartierModule)
    (γ : Fin 2 → D.M) (hγ : D.IsHomogeneousVBasis γ) :
    ∃ a : ℕ → Fin 2 → B, D.HasStructureConstants γ a ∧ a 0 0 * a 0 1 = (p : B) :=
  ⟨B29AC.cst D hγ, fun i N => ⟨B29AC.sq D hγ i N, B29AC.main D hγ i N⟩, B29AC.prod_eq D hγ⟩
