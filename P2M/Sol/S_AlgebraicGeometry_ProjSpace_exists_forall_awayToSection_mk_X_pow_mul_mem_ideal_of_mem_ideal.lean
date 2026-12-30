module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Submodule
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.End
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewPolynomial.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplicesSubcomplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Abelian.FreydMitchell
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Presentable.Directed
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.CategoryTheory.Subfunctor.SubmonoidFunctor
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Colex
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Graph.Subgraph
import Mathlib.Combinatorics.Matroid.Minor.Order
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.Reduce
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringDegree
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.Sigma.Order
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Diffeology.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Icc
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.PartialEquiv
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Concept
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Interval.Lex
import Mathlib.Order.NonemptyFiniteChains
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Lex
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Descriptive.Tree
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
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.DiscreteQuotient
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.Specialization
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_AlgebraicGeometry_ProjSpace
import Definitions.Def_AlgebraicGeometry_HilbertFunctor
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
namespace P2MW.S_AlgebraicGeometry_ProjSpace_exists_forall_awayToSection_mk_X_pow_mul_mem_ideal_of_mem_ideal

set_option autoImplicit false
open MvPolynomial CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicGeometry.HilbertFunctor
attribute [local instance] MvPolynomial.gradedAlgebra

namespace SatVanishAux

open HomogeneousLocalization

variable {n : ℕ} {A : Type} [CommRing A]

local notation "𝒜" => MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A
local notation "S" => MvPolynomial (Fin (n + 1)) A

noncomputable def elt (i j : Fin (n + 1)) (a : ℕ) (H : S) (hH : H.IsHomogeneous a) (N : ℕ) : Away 𝒜 (X j : S) :=
  HomogeneousLocalization.mk
    { deg := N + a
      num := ⟨X i ^ N * H, (MvPolynomial.mem_homogeneousSubmodule (N + a) _).mpr ((MvPolynomial.isHomogeneous_X_pow i N).mul hH)⟩
      den := ⟨X j ^ (N + a), (MvPolynomial.mem_homogeneousSubmodule (N + a) _).mpr (MvPolynomial.isHomogeneous_X_pow j (N + a))⟩
      den_mem := ⟨N + a, rfl⟩ }

noncomputable def ratio (i j : Fin (n + 1)) : Away 𝒜 (X j : S) :=
  HomogeneousLocalization.mk
    { deg := 1
      num := ⟨X i, ProjSpace.X_mem_one A n i⟩
      den := ⟨X j ^ 1, (MvPolynomial.mem_homogeneousSubmodule 1 _).mpr (MvPolynomial.isHomogeneous_X_pow j 1)⟩
      den_mem := ⟨1, rfl⟩ }

theorem val_elt (i j : Fin (n + 1)) (a : ℕ) (H : S) (hH : H.IsHomogeneous a) (N : ℕ) :
    (elt i j a H hH N).val = Localization.mk (X i ^ N * H) (⟨X j ^ (N + a), ⟨N + a, rfl⟩⟩ : ↥(Submonoid.powers (X j : S))) := rfl

theorem val_ratio_pow (i j : Fin (n + 1)) (L : ℕ) :
    (ratio (A := A) i j ^ L).val = Localization.mk (X i ^ L) (⟨X j ^ L, ⟨L, rfl⟩⟩ : ↥(Submonoid.powers (X j : S))) := by
  rw [HomogeneousLocalization.val_pow]
  show (Localization.mk (X i : S) (⟨X j ^ 1, ⟨1, rfl⟩⟩ : ↥(Submonoid.powers (X j : S)))) ^ L = _
  rw [Localization.mk_pow]
  congr 1
  exact Subtype.ext (by simp [← pow_mul])

theorem ratio_pow_mul_elt (i j : Fin (n + 1)) (a : ℕ) (H : S) (hH : H.IsHomogeneous a) (N L : ℕ) :
    ratio i j ^ L * elt i j a H hH N = elt i j a H hH (L + N) := by
  apply HomogeneousLocalization.val_injective
  rw [HomogeneousLocalization.val_mul, val_ratio_pow, val_elt, val_elt, Localization.mk_mul]
  rw [Localization.mk_eq_mk_iff, Localization.r_iff_exists]
  refine ⟨1, ?_⟩
  simp only [one_mul, Submonoid.coe_mul]
  ring

theorem isLocalizationElem_eq_ratio (i j : Fin (n + 1)) :
    Away.isLocalizationElem (ProjSpace.X_mem_one A n j) (ProjSpace.X_mem_one A n i) = ratio i j := by
  apply HomogeneousLocalization.val_injective
  show Localization.mk ((X i : S) ^ 1) (⟨X j ^ 1, ⟨1, rfl⟩⟩ : ↥(Submonoid.powers (X j : S))) =
    Localization.mk (X i : S) (⟨X j ^ 1, ⟨1, rfl⟩⟩ : ↥(Submonoid.powers (X j : S)))
  rw [pow_one]

set_option maxHeartbeats 1600000 in

theorem claim (𝓘 : (Proj 𝒜).IdealSheafData) (i j : Fin (n + 1)) (a : ℕ) (H : S) (hH : H.IsHomogeneous a)
    (hmem : (Proj.awayToSection 𝒜 (X i : S))
      (HomogeneousLocalization.mk
        { deg := a
          num := ⟨H, (MvPolynomial.mem_homogeneousSubmodule a H).mpr hH⟩
          den := ⟨X i ^ a, (MvPolynomial.mem_homogeneousSubmodule a _).mpr (MvPolynomial.isHomogeneous_X_pow i a)⟩
          den_mem := ⟨a, rfl⟩ } : Away 𝒜 (X i : S)) ∈
      𝓘.ideal ⟨Proj.basicOpen 𝒜 (X i : S), Proj.isAffineOpen_basicOpen 𝒜 (X i : S) (ProjSpace.X_mem_one A n i) one_pos⟩) :
    ∃ M : ℕ, (Proj.awayToSection 𝒜 (X j : S)) (elt i j a H hH M) ∈
      𝓘.ideal ⟨Proj.basicOpen 𝒜 (X j : S), Proj.isAffineOpen_basicOpen 𝒜 (X j : S) (ProjSpace.X_mem_one A n j) one_pos⟩ := by
  classical
  have hXi : (X i : S) ∈ 𝒜 1 := ProjSpace.X_mem_one A n i
  have hXj : (X j : S) ∈ 𝒜 1 := ProjSpace.X_mem_one A n j
  set tI : Away 𝒜 (X i : S) := HomogeneousLocalization.mk
        { deg := a
          num := ⟨H, (MvPolynomial.mem_homogeneousSubmodule a H).mpr hH⟩
          den := ⟨X i ^ a, (MvPolynomial.mem_homogeneousSubmodule a _).mpr (MvPolynomial.isHomogeneous_X_pow i a)⟩
          den_mem := ⟨a, rfl⟩ } with htI

  set x : S := X j * X i with hxdef
  have hx : x = X j * X i := rfl
  have hx' : x = X i * X j := mul_comm _ _
  have hxdeg : x ∈ 𝒜 (1 + 1) := SetLike.mul_mem_graded hXj hXi
  let Ui : (Proj 𝒜).affineOpens := ⟨Proj.basicOpen 𝒜 (X i : S), Proj.isAffineOpen_basicOpen 𝒜 (X i : S) hXi one_pos⟩
  let Uj : (Proj 𝒜).affineOpens := ⟨Proj.basicOpen 𝒜 (X j : S), Proj.isAffineOpen_basicOpen 𝒜 (X j : S) hXj one_pos⟩
  let Ux : (Proj 𝒜).affineOpens := ⟨Proj.basicOpen 𝒜 x, Proj.isAffineOpen_basicOpen 𝒜 x hxdeg (by norm_num)⟩
  have hxi : Ux ≤ Ui := Proj.basicOpen_mono 𝒜 _ _ ⟨X j, hx'⟩
  have hxj : Ux ≤ Uj := Proj.basicOpen_mono 𝒜 _ _ ⟨X i, hx⟩

  let φi := (Proj.awayToSection 𝒜 (X i : S)).hom
  let φj := (Proj.awayToSection 𝒜 (X j : S)).hom
  let φx := (Proj.awayToSection 𝒜 x).hom
  let ψi : Away 𝒜 (X i : S) →+* Away 𝒜 x := HomogeneousLocalization.awayMap 𝒜 hXj hx'
  let ψj : Away 𝒜 (X j : S) →+* Away 𝒜 x := HomogeneousLocalization.awayMap 𝒜 hXi hx
  let resI := ((Proj 𝒜).presheaf.map (homOfLE hxi).op).hom
  let resJ := ((Proj 𝒜).presheaf.map (homOfLE hxj).op).hom
  have ci : ∀ t, φx (ψi t) = resI (φi t) := fun t => by
    have := Proj.awayMap_awayToSection 𝒜 (f := (X i : S)) hXj hx'
    exact congrArg (fun h => h.hom t) this
  have cj : φx.comp ψj = resJ.comp φj := by
    have := Proj.awayMap_awayToSection 𝒜 (f := (X j : S)) hXi hx
    ext t
    exact congrArg (fun h => h.hom t) this

  have hbijx : Function.Bijective φx := by
    have : IsIso (Proj.awayToSection 𝒜 x) := by
      rw [← Proj.basicOpenIsoAway_hom 𝒜 x hxdeg (by norm_num)]; infer_instance
    exact ConcreteCategory.bijective_of_isIso _
  have hsurjj : Function.Surjective φj := by
    have : IsIso (Proj.awayToSection 𝒜 (X j : S)) := by
      rw [← Proj.basicOpenIsoAway_hom 𝒜 (X j : S) hXj one_pos]; infer_instance
    exact (ConcreteCategory.bijective_of_isIso _).2

  have h1 : resI (φi tI) ∈ 𝓘.ideal Ux := by
    rw [← 𝓘.map_ideal hxi]; exact Ideal.mem_map_of_mem _ hmem

  set K : Ideal (Away 𝒜 (X j : S)) := (𝓘.ideal Uj).comap φj with hK
  have hKj : K.map φj = 𝓘.ideal Uj := Ideal.map_comap_of_surjective φj hsurjj _
  have h2 : 𝓘.ideal Ux = (K.map ψj).map φx := by
    rw [← 𝓘.map_ideal hxj, ← hKj, Ideal.map_map, Ideal.map_map, cj]
  have h3 : ψi tI ∈ K.map ψj := by
    have : φx (ψi tI) ∈ (K.map ψj).map φx := by rw [← h2, ci]; exact h1
    obtain ⟨w, hw, hwe⟩ := (Ideal.mem_map_iff_of_surjective φx hbijx.2).mp this
    rwa [← hbijx.1 hwe]

  letI : Algebra (Away 𝒜 (X j : S)) (Away 𝒜 x) := ψj.toAlgebra
  haveI := HomogeneousLocalization.Away.isLocalization_mul hXj hXi hx one_ne_zero
  have h3' : ψi tI ∈ K.map (algebraMap (Away 𝒜 (X j : S)) (Away 𝒜 x)) := h3
  obtain ⟨⟨⟨y, hyK⟩, ⟨c, hc⟩⟩, heq⟩ :=
    (IsLocalization.mem_map_algebraMap_iff (Submonoid.powers (Away.isLocalizationElem hXj hXi)) (Away 𝒜 x)).mp h3'
  obtain ⟨M, rfl⟩ := hc

  have heq' : ψi tI * ψj (ratio i j ^ M) = ψj y := by
    rw [← isLocalizationElem_eq_ratio]; exact heq

  have h4 : ψi tI * ψj (ratio i j ^ a) = ψj (elt i j a H hH 0) := by
    apply HomogeneousLocalization.val_injective
    rw [HomogeneousLocalization.val_mul, map_pow, HomogeneousLocalization.val_pow]
    have e1 : (ψi tI).val = Localization.mk (H * X j ^ a) (⟨x ^ a, ⟨a, rfl⟩⟩ : ↥(Submonoid.powers x)) := by
      rw [htI]; exact HomogeneousLocalization.val_awayMap_mk 𝒜 hXj hx' a _ a _
    have e2 : (ψj (ratio i j)).val = Localization.mk ((X i : S) * X i ^ 1) (⟨x ^ 1, ⟨1, rfl⟩⟩ : ↥(Submonoid.powers x)) :=
      HomogeneousLocalization.val_awayMap_mk 𝒜 hXi hx 1 _ 1 _
    have e3 : (ψj (elt i j a H hH 0)).val = Localization.mk ((X i ^ 0 * H) * X i ^ (0 + a)) (⟨x ^ (0 + a), ⟨0 + a, rfl⟩⟩ : ↥(Submonoid.powers x)) :=
      HomogeneousLocalization.val_awayMap_mk 𝒜 hXi hx (0 + a) _ (0 + a) _
    rw [e1, e2, e3, Localization.mk_pow, Localization.mk_mul, Localization.mk_eq_mk_iff, Localization.r_iff_exists]
    refine ⟨1, ?_⟩
    simp only [one_mul, Submonoid.coe_mul, SubmonoidClass.coe_pow, hx]
    ring

  have h5 : algebraMap (Away 𝒜 (X j : S)) (Away 𝒜 x) (elt i j a H hH 0 * ratio i j ^ M) =
      algebraMap (Away 𝒜 (X j : S)) (Away 𝒜 x) (y * ratio i j ^ a) := by
    show ψj _ = ψj _
    rw [map_mul, map_mul, ← h4, ← heq']; ring
  obtain ⟨⟨c', hc'⟩, hc'eq⟩ := (IsLocalization.eq_iff_exists (Submonoid.powers (Away.isLocalizationElem hXj hXi)) (Away 𝒜 x)).mp h5
  obtain ⟨M', rfl⟩ := hc'

  have hmemK : ratio i j ^ M' * (elt i j a H hH 0 * ratio i j ^ M) ∈ K := by
    have : ratio i j ^ M' * (elt i j a H hH 0 * ratio i j ^ M) = ratio i j ^ M' * (y * ratio i j ^ a) := by
      have h := hc'eq
      change Away.isLocalizationElem hXj hXi ^ M' * (elt i j a H hH 0 * ratio i j ^ M) =
        Away.isLocalizationElem hXj hXi ^ M' * (y * ratio i j ^ a) at h
      rw [isLocalizationElem_eq_ratio] at h
      exact h
    rw [this, ← mul_assoc, mul_comm (_ ^ M'), mul_assoc]
    exact K.mul_mem_right _ hyK
  refine ⟨(M' + M) + 0, ?_⟩
  have : ratio i j ^ M' * (elt i j a H hH 0 * ratio i j ^ M) = elt i j a H hH ((M' + M) + 0) := by
    rw [mul_comm (elt i j a H hH 0), ← mul_assoc, ← pow_add, ratio_pow_mul_elt]
  rw [← this]
  exact hmemK

end SatVanishAux

open SatVanishAux in
theorem solution
    (n : ℕ) (A : Type) [CommRing A] (𝓘 : (Proj (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A)).IdealSheafData)
    (i : Fin (n + 1)) (a : ℕ) (H : MvPolynomial (Fin (n + 1)) A) (hH : H.IsHomogeneous a)
    (hmem : (Proj.awayToSection (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A) (X i))
      (HomogeneousLocalization.mk
        { deg := a
          num := ⟨H, (MvPolynomial.mem_homogeneousSubmodule a H).mpr hH⟩
          den := ⟨X i ^ a, (MvPolynomial.mem_homogeneousSubmodule a _).mpr (MvPolynomial.isHomogeneous_X_pow i a)⟩
          den_mem := ⟨a, rfl⟩ }) ∈
      𝓘.ideal ⟨Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A) (X i),
          Proj.isAffineOpen_basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A) (X i) (ProjSpace.X_mem_one A n i) one_pos⟩)
    (N₀ : ℕ) :
    ∃ N : ℕ, N₀ ≤ N ∧ ∀ j : Fin (n + 1),
      (Proj.awayToSection (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A) (X j))
        (HomogeneousLocalization.mk
          { deg := N + a
            num := ⟨X i ^ N * H, (MvPolynomial.mem_homogeneousSubmodule (N + a) _).mpr ((MvPolynomial.isHomogeneous_X_pow i N).mul hH)⟩
            den := ⟨X j ^ (N + a), (MvPolynomial.mem_homogeneousSubmodule (N + a) _).mpr (MvPolynomial.isHomogeneous_X_pow j (N + a))⟩
            den_mem := ⟨N + a, rfl⟩ }) ∈
        𝓘.ideal ⟨Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A) (X j),
          Proj.isAffineOpen_basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A) (X j) (ProjSpace.X_mem_one A n j) one_pos⟩ := by
  classical

  have hXi : (X i : MvPolynomial (Fin (n + 1)) A) ∈ MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A 1 := ProjSpace.X_mem_one A n i

  have claim : ∀ j : Fin (n + 1), ∃ M : ℕ,
      (Proj.awayToSection (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A) (X j)) (elt i j a H hH M) ∈
        𝓘.ideal ⟨Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A) (X j),
          Proj.isAffineOpen_basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A) (X j) (ProjSpace.X_mem_one A n j) one_pos⟩ := by
    intro j
    exact SatVanishAux.claim 𝓘 i j a H hH hmem

  have raise : ∀ (j : Fin (n + 1)) (M L : ℕ),
      (Proj.awayToSection (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A) (X j)) (elt i j a H hH M) ∈
        𝓘.ideal ⟨Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A) (X j),
          Proj.isAffineOpen_basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A) (X j) (ProjSpace.X_mem_one A n j) one_pos⟩ →
      (Proj.awayToSection (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A) (X j)) (elt i j a H hH (L + M)) ∈
        𝓘.ideal ⟨Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A) (X j),
          Proj.isAffineOpen_basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A) (X j) (ProjSpace.X_mem_one A n j) one_pos⟩ := by
    intro j M L h
    rw [← ratio_pow_mul_elt, map_mul]
    exact Ideal.mul_mem_left _ _ h
  choose Mf hMf using claim
  refine ⟨N₀ + ∑ j, Mf j, Nat.le_add_right _ _, fun j => ?_⟩
  have hle : Mf j ≤ N₀ + ∑ j, Mf j :=
    (Finset.single_le_sum (fun k _ => Nat.zero_le (Mf k)) (Finset.mem_univ j)).trans (Nat.le_add_left _ _)
  obtain ⟨L, hL⟩ := Nat.exists_eq_add_of_le hle
  have := raise j (Mf j) L (hMf j)
  rw [show N₀ + ∑ j, Mf j = L + Mf j by omega]
  exact this
