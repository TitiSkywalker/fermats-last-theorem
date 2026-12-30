module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.IdealSheaf.Basic
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.QuadraticForm.Isometry
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
public import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.Truncated
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Topology.Basic
import Mathlib.Algebra.FreeNonUnitalNonAssocAlgebra
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.Group.Submonoid.Finsupp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Class
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Divisibility.Lemmas
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Formula
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Formula
import Mathlib.AlgebraicGeometry.Morphisms.QuasiCompact
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.Normed.Group.BallSphere
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.NFA
import Mathlib.Computability.Partrec
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.AList
import Mathlib.Data.List.ReduceOption
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Vector3
import Mathlib.FieldTheory.Minpoly.IsConjRoot
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Hahn
import Mathlib.ModelTheory.Semantics
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNorm
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.FiniteType
import Mathlib.RingTheory.GradedAlgebra.RingHom
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.WittVector.InitTail
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basis
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.Separation.Connected
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_ModularForm_HeckeOperator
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
namespace P2MW.S_ModularCurve_atkinLehnerSlashFun_slash_eq_slash_atkinLehnerSlashFun_of_upperLeft_gamma1_mul

set_option autoImplicit false

open scoped MatrixGroups ModularForm

namespace DiamConjW

theorem intCast_eq_of_coprime {m n : ℕ} (h : m.Coprime n) {x y : ℤ}
    (hm : (x : ZMod m) = (y : ZMod m)) (hn : (x : ZMod n) = (y : ZMod n)) :
    (x : ZMod (m * n)) = (y : ZMod (m * n)) := by
  rw [ZMod.intCast_eq_intCast_iff] at hm hn ⊢
  exact (Int.modEq_and_modEq_iff_modEq_mul (by exact_mod_cast h)).mp ⟨hm, hn⟩

end DiamConjW

open DiamConjW in
theorem solution
    (p : ℕ) [Fact p.Prime] (M : ℕ) [NeZero M] (hpM : ¬ p ∣ M) {k : ℤ}
    (f : ModularForm (CongruenceSubgroup.Gamma1 (M * p) : Subgroup (GL (Fin 2) ℝ)) k)
    (γ : SL(2, ℤ)) (hγ : γ ∈ CongruenceSubgroup.Gamma0 M) (hγp : (p : ℤ) ∣ γ 1 1)
    (d d' : ℕ) (hd : d.Coprime (M * p)) (hd' : d'.Coprime (M * p))
    (hdM : (d' : ZMod M) = (d : ZMod M)) (hdp : (d' : ZMod p) * (d : ZMod p) = 1)
    (δ δ' : SL(2, ℤ)) (hδ : δ ∈ CongruenceSubgroup.Gamma0 (M * p)) (hδ' : δ' ∈ CongruenceSubgroup.Gamma0 (M * p))
    (hδ00 : ((δ 0 0 : ℤ) : ZMod (M * p)) = (d : ZMod (M * p)))
    (hδ'00 : ((δ' 0 0 : ℤ) : ZMod (M * p)) = (d' : ZMod (M * p))) :
    (fun τ : UpperHalfPlane => (((⇑f : UpperHalfPlane → ℂ) ∣[k] δ) ∣[k] γ) (ModularForm.heckeDiagMatrix p • τ)) =
      ((fun τ : UpperHalfPlane => ((⇑f : UpperHalfPlane → ℂ) ∣[k] γ) (ModularForm.heckeDiagMatrix p • τ)) ∣[k] δ') := by
  classical
  haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  have hp0 : p ≠ 0 := (Fact.out : p.Prime).ne_zero
  have hcop : M.Coprime p := Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd (Fact.out : p.Prime)).2 hpM)

  set a : ℤ := γ 0 0 with ha
  set b : ℤ := γ 0 1 with hb
  set c : ℤ := γ 1 0 with hc
  set e : ℤ := γ 1 1 with he
  set u : ℤ := δ 0 0 with hu
  set t : ℤ := δ 0 1 with ht
  set v : ℤ := δ 1 0 with hv
  set w : ℤ := δ 1 1 with hw
  set u' : ℤ := δ' 0 0 with hu'
  set t' : ℤ := δ' 0 1 with ht'
  set v' : ℤ := δ' 1 0 with hv'
  set w' : ℤ := δ' 1 1 with hw'
  have hdetγ : a * e - b * c = 1 := by
    have := Matrix.SpecialLinearGroup.det_coe γ; rw [Matrix.det_fin_two] at this; linarith
  have hdetδ : u * w - t * v = 1 := by
    have := Matrix.SpecialLinearGroup.det_coe δ; rw [Matrix.det_fin_two] at this; linarith
  have hdetδ' : u' * w' - t' * v' = 1 := by
    have := Matrix.SpecialLinearGroup.det_coe δ'; rw [Matrix.det_fin_two] at this; linarith

  have hcM : (c : ZMod M) = 0 := by exact_mod_cast (CongruenceSubgroup.Gamma0_mem).mp hγ
  have hep : (e : ZMod p) = 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd e p).mpr hγp
  have hvdvd : ((M * p : ℕ) : ℤ) ∣ v :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd v (M * p)).mp (by exact_mod_cast (CongruenceSubgroup.Gamma0_mem).mp hδ)
  have hv'dvd : ((M * p : ℕ) : ℤ) ∣ v' :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd v' (M * p)).mp (by exact_mod_cast (CongruenceSubgroup.Gamma0_mem).mp hδ')
  obtain ⟨c₁, hc₁⟩ := hv'dvd
  have hvM : (v : ZMod M) = 0 :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd v M).mpr ((Int.natCast_dvd_natCast.mpr (dvd_mul_right M p)).trans hvdvd)
  have hvp : (v : ZMod p) = 0 :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd v p).mpr ((Int.natCast_dvd_natCast.mpr (dvd_mul_left p M)).trans hvdvd)
  have hv'M : (v' : ZMod M) = 0 := by rw [hc₁]; push_cast; simp
  have hv'p : (v' : ZMod p) = 0 := by rw [hc₁]; push_cast; simp
  have huMp : (u : ZMod (M * p)) = (d : ZMod (M * p)) := by exact_mod_cast hδ00
  have hu'Mp : (u' : ZMod (M * p)) = (d' : ZMod (M * p)) := by exact_mod_cast hδ'00
  have castDown : ∀ (q : ℕ), q ∣ M * p → ∀ (x : ℤ) (n : ℕ), (x : ZMod (M * p)) = (n : ZMod (M * p)) → (x : ZMod q) = (n : ZMod q) := by
    intro q hq x n h
    have h' := congrArg (ZMod.castHom hq (ZMod q)) h
    simpa using h'
  have huM : (u : ZMod M) = (d : ZMod M) := castDown M (dvd_mul_right M p) u d huMp
  have hup : (u : ZMod p) = (d : ZMod p) := castDown p (dvd_mul_left p M) u d huMp
  have hu'M : (u' : ZMod M) = (d' : ZMod M) := castDown M (dvd_mul_right M p) u' d' hu'Mp
  have hu'p : (u' : ZMod p) = (d' : ZMod p) := castDown p (dvd_mul_left p M) u' d' hu'Mp

  let Zp : SL(2, ℤ) := ⟨!![w', -((p : ℤ) * t'); -((M : ℤ) * c₁), u'], by
    rw [Matrix.det_fin_two_of]
    have : t' * v' = t' * ((M : ℤ) * (p : ℤ) * c₁) := by rw [hc₁]; push_cast; ring
    linear_combination hdetδ' + this⟩
  let Y : SL(2, ℤ) := δ * γ * Zp * γ⁻¹

  have hγM : (γ : Matrix (Fin 2) (Fin 2) ℤ).map (Int.cast : ℤ → ZMod M) = !![(a : ZMod M), (b : ZMod M); 0, (e : ZMod M)] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [← ha, ← hb, ← hc, ← he, hcM]
  have hγp' : (γ : Matrix (Fin 2) (Fin 2) ℤ).map (Int.cast : ℤ → ZMod p) = !![(a : ZMod p), (b : ZMod p); (c : ZMod p), 0] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [← ha, ← hb, ← hc, ← he, hep]
  have hδM : (δ : Matrix (Fin 2) (Fin 2) ℤ).map (Int.cast : ℤ → ZMod M) = !![(u : ZMod M), (t : ZMod M); 0, (w : ZMod M)] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [← hu, ← ht, ← hv, ← hw, hvM]
  have hδp : (δ : Matrix (Fin 2) (Fin 2) ℤ).map (Int.cast : ℤ → ZMod p) = !![(u : ZMod p), (t : ZMod p); 0, (w : ZMod p)] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [← hu, ← ht, ← hv, ← hw, hvp]
  have hZM : (Zp : Matrix (Fin 2) (Fin 2) ℤ).map (Int.cast : ℤ → ZMod M) = !![(w' : ZMod M), -((p : ZMod M) * t'); 0, (u' : ZMod M)] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Zp]
  have hZp : (Zp : Matrix (Fin 2) (Fin 2) ℤ).map (Int.cast : ℤ → ZMod p) = !![(w' : ZMod p), 0; -((M : ZMod p) * c₁), (u' : ZMod p)] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Zp]
  have hmapmul : ∀ (q : ℕ) (X₁ X₂ : Matrix (Fin 2) (Fin 2) ℤ),
      (X₁ * X₂).map (Int.cast : ℤ → ZMod q) = X₁.map (Int.cast : ℤ → ZMod q) * X₂.map (Int.cast : ℤ → ZMod q) := by
    intro q X₁ X₂; exact Matrix.map_mul (f := Int.castRingHom (ZMod q))
  have hmapadj : ∀ (q : ℕ) (X₁ : Matrix (Fin 2) (Fin 2) ℤ),
      (X₁.adjugate).map (Int.cast : ℤ → ZMod q) = (X₁.map (Int.cast : ℤ → ZMod q)).adjugate := by
    intro q X₁; simpa using RingHom.map_adjugate (Int.castRingHom (ZMod q)) X₁
  have hYcoe : (Y : Matrix (Fin 2) (Fin 2) ℤ) = (δ : Matrix (Fin 2) (Fin 2) ℤ) * γ * Zp * (γ : Matrix (Fin 2) (Fin 2) ℤ).adjugate := by
    simp only [Y, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_inv]

  have haeM : (a : ZMod M) * e = 1 := by
    have := congrArg (Int.cast : ℤ → ZMod M) hdetγ; push_cast at this; rw [hcM] at this; linear_combination this
  have hbcp : -((b : ZMod p) * c) = 1 := by
    have := congrArg (Int.cast : ℤ → ZMod p) hdetγ; push_cast at this; rw [hep] at this; linear_combination this
  have huwM : (u : ZMod M) * w = 1 := by
    have := congrArg (Int.cast : ℤ → ZMod M) hdetδ; push_cast at this; rw [hvM] at this; linear_combination this
  have huwp : (u : ZMod p) * w = 1 := by
    have := congrArg (Int.cast : ℤ → ZMod p) hdetδ; push_cast at this; rw [hvp] at this; linear_combination this
  have hu'w'M : (u' : ZMod M) * w' = 1 := by
    have := congrArg (Int.cast : ℤ → ZMod M) hdetδ'; push_cast at this; rw [hv'M] at this; linear_combination this
  have hu'w'p : (u' : ZMod p) * w' = 1 := by
    have := congrArg (Int.cast : ℤ → ZMod p) hdetδ'; push_cast at this; rw [hv'p] at this; linear_combination this
  have huu'M : (u : ZMod M) = u' := by rw [huM, hu'M, hdM]
  have huu'p : (u : ZMod p) * u' = 1 := by rw [hup, hu'p, mul_comm]; exact_mod_cast hdp

  have hYM : (Y : Matrix (Fin 2) (Fin 2) ℤ).map (Int.cast : ℤ → ZMod M) =
      !![(u : ZMod M) * a * w' * e, (u : ZMod M) * (a * w' * (-b) + (a * (-(p * t')) + b * u') * a) + t * (e * u' * a);
        0, (w : ZMod M) * (e * u' * a)] := by
    rw [hYcoe, hmapmul, hmapmul, hmapmul, hmapadj, hδM, hγM, hZM, Matrix.adjugate_fin_two]
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply] <;> ring
  have hYp : (Y : Matrix (Fin 2) (Fin 2) ℤ).map (Int.cast : ℤ → ZMod p) =
      !![(u : ZMod p) * (-(b * c) * u'), (u : ZMod p) * ((a * w' - b * (M * c₁)) * (-b) + b * u' * a) + t * (-(b * c) * w');
        0, (w : ZMod p) * (-(b * c) * w')] := by
    rw [hYcoe, hmapmul, hmapmul, hmapmul, hmapadj, hδp, hγp', hZp, Matrix.adjugate_fin_two]
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply] <;> ring
  have entryM : ∀ i j, (((Y : Matrix (Fin 2) (Fin 2) ℤ) i j : ℤ) : ZMod M) =
      !![(u : ZMod M) * a * w' * e, (u : ZMod M) * (a * w' * (-b) + (a * (-(p * t')) + b * u') * a) + t * (e * u' * a);
        0, (w : ZMod M) * (e * u' * a)] i j := fun i j => by
    have := congrFun (congrFun hYM i) j; simpa only [Matrix.map_apply] using this
  have entryp : ∀ i j, (((Y : Matrix (Fin 2) (Fin 2) ℤ) i j : ℤ) : ZMod p) =
      !![(u : ZMod p) * (-(b * c) * u'), (u : ZMod p) * ((a * w' - b * (M * c₁)) * (-b) + b * u' * a) + t * (-(b * c) * w');
        0, (w : ZMod p) * (-(b * c) * w')] i j := fun i j => by
    have := congrFun (congrFun hYp i) j; simpa only [Matrix.map_apply] using this
  have hY : Y ∈ CongruenceSubgroup.Gamma1 (M * p) := by
    rw [CongruenceSubgroup.Gamma1_mem]
    refine ⟨?_, ?_, ?_⟩
    · have hM' : (((Y : Matrix (Fin 2) (Fin 2) ℤ) 0 0 : ℤ) : ZMod M) = ((1 : ℕ) : ℤ) := by
        rw [entryM]; simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_fin_one]; push_cast
        linear_combination (u * w') * haeM + w' * huu'M + hu'w'M
      have hp' : (((Y : Matrix (Fin 2) (Fin 2) ℤ) 0 0 : ℤ) : ZMod p) = ((1 : ℕ) : ℤ) := by
        rw [entryp]; simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_fin_one]; push_cast
        linear_combination (u * u') * hbcp + huu'p
      have := intCast_eq_of_coprime hcop hM' hp'
      exact_mod_cast this
    · have hM' : (((Y : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : ℤ) : ZMod M) = ((1 : ℕ) : ℤ) := by
        rw [entryM]; simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_one]; push_cast
        linear_combination (w * u') * haeM - w * huu'M + huwM
      have hp' : (((Y : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : ℤ) : ZMod p) = ((1 : ℕ) : ℤ) := by
        rw [entryp]; simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_one]; push_cast
        linear_combination (w * w') * hbcp - (w * w') * huu'p + (u' * w') * huwp + hu'w'p
      have := intCast_eq_of_coprime hcop hM' hp'
      exact_mod_cast this
    · have hM' : (((Y : Matrix (Fin 2) (Fin 2) ℤ) 1 0 : ℤ) : ZMod M) = ((0 : ℕ) : ℤ) := by
        rw [entryM]; simp
      have hp' : (((Y : Matrix (Fin 2) (Fin 2) ℤ) 1 0 : ℤ) : ZMod p) = ((0 : ℕ) : ℤ) := by
        rw [entryp]; simp
      have := intCast_eq_of_coprime hcop hM' hp'
      exact_mod_cast this

  have hZ : (Zp : GL (Fin 2) ℝ) * ModularForm.heckeDiagMatrix p * (δ' : GL (Fin 2) ℝ) = ModularForm.heckeDiagMatrix p := by
    have hv'R : ((v' : ℤ) : ℝ) = (M : ℝ) * (p : ℝ) * (c₁ : ℝ) := by rw [hc₁]; push_cast; ring
    have hdetR : ((u' : ℤ) : ℝ) * (w' : ℤ) - (t' : ℤ) * (v' : ℤ) = 1 := by exact_mod_cast hdetδ'
    apply Units.ext
    ext i j
    simp only [Units.val_mul]
    fin_cases i <;> fin_cases j <;>
      simp [Zp, Matrix.mul_apply, Fin.sum_univ_two, ModularForm.val_heckeDiagMatrix hp0,
        Matrix.SpecialLinearGroup.map, ← hu', ← ht', ← hv', ← hw'] <;>
      first | ring1
            | linear_combination (p : ℝ) * hdetR
            | linear_combination ((u' : ℤ) : ℝ) * hv'R
            | linear_combination hdetR + ((t' : ℤ) : ℝ) * hv'R
            | linear_combination -(((u' : ℤ) : ℝ) * hv'R)
            | linear_combination hdetR - ((t' : ℤ) : ℝ) * hv'R
  have hYGL : (Y : GL (Fin 2) ℝ) * ((γ : GL (Fin 2) ℝ) * ModularForm.heckeDiagMatrix p * (δ' : GL (Fin 2) ℝ)) =
      ((δ * γ : SL(2, ℤ)) : GL (Fin 2) ℝ) * ModularForm.heckeDiagMatrix p := by
    simp only [Y, map_mul, map_inv]
    rw [show ∀ (A B C Z P D : GL (Fin 2) ℝ), A * B * Z * C⁻¹ * (C * P * D) = A * B * (Z * P * D) from fun A B C Z P D => by group]
    rw [hZ]

  have hfY : (⇑f : UpperHalfPlane → ℂ) ∣[k] (Y : GL (Fin 2) ℝ) = ⇑f := by
    rw [← ModularForm.SL_slash]
    exact SlashInvariantForm.slash_action_eqn f _ (Subgroup.mem_map_of_mem _ hY)

  set cst : ℂ := ((p : ℂ) ^ (k - 1))⁻¹ with hcst
  have hpk : (p : ℂ) ^ (k - 1) ≠ 0 := zpow_ne_zero _ (Nat.cast_ne_zero.mpr hp0)
  have dil : ∀ h : UpperHalfPlane → ℂ, (fun τ : UpperHalfPlane => h (ModularForm.heckeDiagMatrix p • τ)) =
      cst • (h ∣[k] ModularForm.heckeDiagMatrix p) := by
    intro h; funext τ
    rw [Pi.smul_apply, smul_eq_mul, ModularForm.slash_heckeDiagMatrix_apply k hp0, hcst, ← mul_assoc, inv_mul_cancel₀ hpk, one_mul]
  have lhs : (fun τ : UpperHalfPlane => (((⇑f : UpperHalfPlane → ℂ) ∣[k] δ) ∣[k] γ) (ModularForm.heckeDiagMatrix p • τ)) =
      cst • ((⇑f : UpperHalfPlane → ℂ) ∣[k] (((δ * γ : SL(2, ℤ)) : GL (Fin 2) ℝ) * ModularForm.heckeDiagMatrix p)) := by
    rw [dil, ← SlashAction.slash_mul, ModularForm.SL_slash, SlashAction.slash_mul]
  have rhs : ((fun τ : UpperHalfPlane => ((⇑f : UpperHalfPlane → ℂ) ∣[k] γ) (ModularForm.heckeDiagMatrix p • τ)) ∣[k] δ') =
      cst • ((⇑f : UpperHalfPlane → ℂ) ∣[k] ((γ : GL (Fin 2) ℝ) * ModularForm.heckeDiagMatrix p * (δ' : GL (Fin 2) ℝ))) := by
    rw [dil, ModularForm.SL_smul_slash, ModularForm.SL_slash, ModularForm.SL_slash, ← SlashAction.slash_mul, ← SlashAction.slash_mul, ← mul_assoc]
  rw [lhs, rhs, ← hYGL, SlashAction.slash_mul, hfY]
