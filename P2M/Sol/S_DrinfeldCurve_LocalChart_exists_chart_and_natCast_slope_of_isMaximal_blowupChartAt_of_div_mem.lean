module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewPolynomial.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Abelian.FreydMitchell
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.UInt
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.PushoutI
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.SetTheory.Descriptive.Tree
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_DrinfeldCurve_LocalChart
public import Definitions.Def_ModularCurve_UVCrossingModel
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
namespace P2MW.S_DrinfeldCurve_LocalChart_exists_chart_and_natCast_slope_of_isMaximal_blowupChartAt_of_div_mem

set_option autoImplicit false
set_option maxHeartbeats 80000000

open IsLocalRing ModularCurve ModularCurve.UVCrossingModel

theorem solution
    (q : ℕ) [Fact q.Prime]
    (O : Type) [CommRing O] [IsDomain O] [IsDiscreteValuationRing O] [IsAdicComplete (maximalIdeal O) O]
    (π : O) (hπ : maximalIdeal O = Ideal.span {π})
    (ϖ : O) (hϖ : ϖ ∈ maximalIdeal O) (hϖ0 : ϖ ≠ 0)
    (m : ℕ) (hm : 1 ≤ m) (ε : Oˣ) (hϖπ : ϖ = π ^ m * (ε : O))
    (ϖq : O) (hϖq : ϖq = ϖ ^ (q + 1))
    (f u v : MvPowerSeries (Fin 2) O) (hu : IsUnit u) (hv : IsUnit v)
    (hf : f - DrinfeldCurve.LocalChart.drinfeldForm q O ∈
      (Ideal.span {(MvPowerSeries.X 0 : MvPowerSeries (Fin 2) O), MvPowerSeries.X 1}) ^ (q + 2))
    (hqO : (q : O) ∈ maximalIdeal O)
    (s : MvPowerSeries (Fin 2) O ⧸ Ideal.span {MvPowerSeries.C ϖq * v - f * u})
    (hsnz : s ∈ nonZeroDivisors (MvPowerSeries (Fin 2) O ⧸ Ideal.span {MvPowerSeries.C ϖq * v - f * u}))
    (hs : s ∈ Ideal.span {Ideal.Quotient.mk (Ideal.span {MvPowerSeries.C ϖq * v - f * u}) (MvPowerSeries.C ϖ),
      Ideal.Quotient.mk (Ideal.span {MvPowerSeries.C ϖq * v - f * u}) (MvPowerSeries.X 0),
      Ideal.Quotient.mk (Ideal.span {MvPowerSeries.C ϖq * v - f * u}) (MvPowerSeries.X 1)}) :
    let S := (MvPowerSeries (Fin 2) O ⧸ Ideal.span {MvPowerSeries.C ϖq * v - f * u})
    let mkS : MvPowerSeries (Fin 2) O →+* S := Ideal.Quotient.mk (Ideal.span {MvPowerSeries.C ϖq * v - f * u})
    let 𝔐 : Ideal S := Ideal.span {mkS (MvPowerSeries.C ϖ), mkS (MvPowerSeries.X 0), mkS (MvPowerSeries.X 1)}
    let Ls := Localization.Away s
    let Rs : Subring Ls := Subring.closure
      (Set.range (algebraMap S Ls) ∪ {x : Ls | ∃ i ∈ 𝔐, x * algebraMap S Ls s = algebraMap S Ls i})
    ∀ (P' : Ideal ↥Rs) (hP' : P'.IsMaximal)

      (hover : ∀ (i : S) (hi : algebraMap S Ls i ∈ Rs),
        i ∈ Ideal.span {mkS (MvPowerSeries.C π), mkS (MvPowerSeries.X 0), mkS (MvPowerSeries.X 1)} → (⟨_, hi⟩ : ↥Rs) ∈ P')

      (hoff : ∀ (x : Ls) (hx : x ∈ Rs), x * algebraMap S Ls s = algebraMap S Ls (mkS (MvPowerSeries.C ϖ)) → (⟨x, hx⟩ : ↥Rs) ∈ P'),
      (∃ n : ℕ,
          ((∀ (t : Ls) (ht : t ∈ Rs), t * algebraMap S Ls s = algebraMap S Ls (mkS (MvPowerSeries.X 0)) → (⟨t, ht⟩ : ↥Rs) ∉ P') ∧
          (∀ (t t' : Ls) (ht : t ∈ Rs) (ht' : t' ∈ Rs),
            t * algebraMap S Ls s = algebraMap S Ls (mkS (MvPowerSeries.X 0)) →
            t' * algebraMap S Ls s = algebraMap S Ls (mkS (MvPowerSeries.X 1)) →
            (⟨t', ht'⟩ : ↥Rs) - ((n : ℕ) : ↥Rs) * ⟨t, ht⟩ ∈ P'))) ∨
      (∃ n : ℕ,
          ((∀ (t : Ls) (ht : t ∈ Rs), t * algebraMap S Ls s = algebraMap S Ls (mkS (MvPowerSeries.X 1)) → (⟨t, ht⟩ : ↥Rs) ∉ P') ∧
          (∀ (t t' : Ls) (ht : t ∈ Rs) (ht' : t' ∈ Rs),
            t * algebraMap S Ls s = algebraMap S Ls (mkS (MvPowerSeries.X 1)) →
            t' * algebraMap S Ls s = algebraMap S Ls (mkS (MvPowerSeries.X 0)) →
            (⟨t', ht'⟩ : ↥Rs) - ((n : ℕ) : ↥Rs) * ⟨t, ht⟩ ∈ P'))) := by
  classical
  intro S mkS 𝔐 Ls Rs P' hP' hover hoff
  haveI : P'.IsMaximal := hP'
  letI : Field (↥Rs ⧸ P') := Ideal.Quotient.field P'

  let alg : S →+* Ls := algebraMap S Ls
  have hsU : IsUnit (alg s) := IsLocalization.Away.algebraMap_isUnit s
  set w : Ls := ((hsU.unit⁻¹ : Lsˣ) : Ls) with hw
  have hws : w * alg s = 1 := by rw [hw]; exact hsU.unit.inv_mul
  have hsw : alg s * w = 1 := by rw [mul_comm]; exact hws
  have hrange : ∀ z : S, alg z ∈ Rs := fun z => Subring.subset_closure (Or.inl ⟨z, rfl⟩)
  let ιS : S →+* ↥Rs := (algebraMap S Ls).codRestrict Rs hrange
  have hX0𝔐 : mkS (MvPowerSeries.X 0) ∈ 𝔐 := Ideal.subset_span (by simp)
  have hX1𝔐 : mkS (MvPowerSeries.X 1) ∈ 𝔐 := Ideal.subset_span (by simp)
  have hϖ𝔐 : mkS (MvPowerSeries.C ϖ) ∈ 𝔐 := Ideal.subset_span (by simp)
  have hgen : ∀ i : S, i ∈ 𝔐 → alg i * w ∈ Rs := fun i hi =>
    Subring.subset_closure (Or.inr ⟨i, hi, by rw [mul_assoc, hws, mul_one]⟩)
  have hpow𝔐 : ∀ (k : ℕ) (z : S), z ∈ 𝔐 ^ k → alg z * w ^ k ∈ Rs := by
    intro k
    induction k with
    | zero => intro z _; rw [pow_zero, mul_one]; exact hrange z
    | succ k ih =>
      intro z hz
      rw [show 𝔐 ^ (k + 1) = 𝔐 ^ k * 𝔐 from pow_succ 𝔐 k] at hz
      refine Submodule.mul_induction_on hz ?_ ?_
      · intro i hi j hj
        have : alg (i * j) * w ^ (k + 1) = (alg i * w ^ k) * (alg j * w) := by rw [map_mul, pow_succ]; ring
        rw [this]; exact Rs.mul_mem (ih i hi) (hgen j hj)
      · intro x y hx hy
        rw [map_add, add_mul]; exact Rs.add_mem hx hy
  set T0 : ↥Rs := ⟨alg (mkS (MvPowerSeries.X 0)) * w, hgen _ hX0𝔐⟩ with hT0
  set T1 : ↥Rs := ⟨alg (mkS (MvPowerSeries.X 1)) * w, hgen _ hX1𝔐⟩ with hT1
  set Tw : ↥Rs := ⟨alg (mkS (MvPowerSeries.C ϖ)) * w, hgen _ hϖ𝔐⟩ with hTw
  have huniq : ∀ (t : Ls) (i : S), t * alg s = alg i → t = alg i * w := by
    intro t i ht
    rw [← ht, mul_assoc, hsw, mul_one]

  have hTwP : Tw ∈ P' := hoff _ (hgen _ hϖ𝔐) (by rw [mul_assoc, hws, mul_one])
  have hsub : ∀ i : S, i ∈ Ideal.span {mkS (MvPowerSeries.C π), mkS (MvPowerSeries.X 0), mkS (MvPowerSeries.X 1)} → ιS i ∈ P' :=
    fun i hi => hover i (hrange i) hi
  have hX0P : ιS (mkS (MvPowerSeries.X 0)) ∈ P' := hsub _ (Ideal.subset_span (by simp))
  have hX1P : ιS (mkS (MvPowerSeries.X 1)) ∈ P' := hsub _ (Ideal.subset_span (by simp))
  have hπP : ιS (mkS (MvPowerSeries.C π)) ∈ P' := hsub _ (Ideal.subset_span (by simp))
  let ρ : ↥Rs →+* (↥Rs ⧸ P') := Ideal.Quotient.mk P'
  have hρ0 : ∀ x : ↥Rs, x ∈ P' → ρ x = 0 := fun x hx => Ideal.Quotient.eq_zero_iff_mem.mpr hx
  have hρ0' : ∀ x : ↥Rs, ρ x = 0 → x ∈ P' := fun x hx => Ideal.Quotient.eq_zero_iff_mem.mp hx

  have hqP : ((q : ℕ) : ↥Rs) ∈ P' := by
    have hq𝔪 : (q : O) ∈ Ideal.span {π} := hπ ▸ hqO
    obtain ⟨r, hr⟩ := Ideal.mem_span_singleton'.mp hq𝔪
    have : ((q : ℕ) : ↥Rs) = ιS (mkS (MvPowerSeries.C r)) * ιS (mkS (MvPowerSeries.C π)) := by
      rw [← map_mul, ← map_mul, ← map_mul, hr, map_natCast, map_natCast, map_natCast]
    rw [this]; exact Ideal.mul_mem_left _ _ hπP
  haveI hchar : CharP (↥Rs ⧸ P') q := by
    apply (CharP.charP_iff_prime_eq_zero (Fact.out : q.Prime)).mpr
    have := hρ0 _ hqP
    rwa [map_natCast] at this

  obtain ⟨a, b, c, hsabc⟩ : ∃ a b c : S, s = a * mkS (MvPowerSeries.C ϖ) + b * mkS (MvPowerSeries.X 0) + c * mkS (MvPowerSeries.X 1) := by
    have h := hs
    rw [Ideal.mem_span_insert] at h
    obtain ⟨a, z, hz, rfl⟩ := h
    rw [Ideal.mem_span_pair] at hz
    obtain ⟨b, c, rfl⟩ := hz
    exact ⟨a, b, c, by ring⟩
  have hE1 : ιS a * Tw + ιS b * T0 + ιS c * T1 = 1 := by
    apply Subtype.ext
    show alg a * (alg (mkS (MvPowerSeries.C ϖ)) * w) + alg b * (alg (mkS (MvPowerSeries.X 0)) * w) +
      alg c * (alg (mkS (MvPowerSeries.X 1)) * w) = 1
    have hs' : alg s = alg (a * mkS (MvPowerSeries.C ϖ) + b * mkS (MvPowerSeries.X 0) + c * mkS (MvPowerSeries.X 1)) :=
      congrArg alg hsabc
    have : alg a * (alg (mkS (MvPowerSeries.C ϖ)) * w) + alg b * (alg (mkS (MvPowerSeries.X 0)) * w) +
        alg c * (alg (mkS (MvPowerSeries.X 1)) * w) =
        alg (a * mkS (MvPowerSeries.C ϖ) + b * mkS (MvPowerSeries.X 0) + c * mkS (MvPowerSeries.X 1)) * w := by
      simp only [map_add, map_mul]; ring
    rw [this, ← hs', hsw]
  have hE1' : ρ (ιS b) * ρ T0 + ρ (ιS c) * ρ T1 = 1 := by
    have := congrArg ρ hE1
    rw [map_add, map_add, map_mul, map_mul, map_mul, map_one, hρ0 _ hTwP, mul_zero, zero_add] at this
    exact this

  let tail : MvPowerSeries (Fin 2) O := f - DrinfeldCurve.LocalChart.drinfeldForm q O
  have hfS : mkS f = mkS (MvPowerSeries.X 0) * mkS (MvPowerSeries.X 1) ^ q - mkS (MvPowerSeries.X 0) ^ q * mkS (MvPowerSeries.X 1) + mkS tail := by
    show mkS f = _ + mkS (f - DrinfeldCurve.LocalChart.drinfeldForm q O)
    simp only [DrinfeldCurve.LocalChart.drinfeldForm, map_sub, map_mul, map_pow]
    ring

  let 𝔑₂ : Ideal S := Ideal.span {mkS (MvPowerSeries.X 0), mkS (MvPowerSeries.X 1)}
  have h𝔑₂𝔐 : 𝔑₂ ≤ 𝔐 := Ideal.span_mono (by
    intro x hx; simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx ⊢; tauto)
  have h𝔑₂P : ∀ i ∈ 𝔑₂, ιS i ∈ P' := by
    intro i hi
    have : Ideal.map ιS 𝔑₂ ≤ P' := by
      rw [Ideal.map_span]
      apply Ideal.span_le.mpr
      rintro x ⟨y, hy, rfl⟩
      simp only [Set.mem_insert_iff] at hy
      rcases hy with rfl | rfl
      · exact hX0P
      · exact hX1P
    exact this (Ideal.mem_map_of_mem _ hi)
  have htail𝔑 : mkS tail ∈ 𝔑₂ * 𝔐 ^ (q + 1) := by
    have h1 : mkS tail ∈ 𝔑₂ ^ (q + 2) := by
      have := Ideal.mem_map_of_mem mkS hf
      rw [Ideal.map_pow, Ideal.map_span, Set.image_insert_eq, Set.image_singleton] at this
      exact this
    have h2 : 𝔑₂ ^ (q + 2) ≤ 𝔑₂ * 𝔐 ^ (q + 1) := by
      rw [show 𝔑₂ ^ (q + 2) = 𝔑₂ * 𝔑₂ ^ (q + 1) from pow_succ' 𝔑₂ (q + 1)]
      exact Ideal.mul_mono_right (Ideal.pow_right_mono h𝔑₂𝔐 _)
    exact h2 h1
  have htailP : ∃ hmem : alg (mkS tail) * w ^ (q + 1) ∈ Rs, (⟨_, hmem⟩ : ↥Rs) ∈ P' := by
    refine Submodule.mul_induction_on htail𝔑 ?_ ?_
    · intro i hi j hj
      have hj' := hpow𝔐 (q + 1) j hj
      refine ⟨?_, ?_⟩
      · have : alg (i * j) * w ^ (q + 1) = alg i * (alg j * w ^ (q + 1)) := by rw [map_mul]; ring
        rw [this]; exact Rs.mul_mem (hrange i) hj'
      · have : (⟨alg (i * j) * w ^ (q + 1), by
            have : alg (i * j) * w ^ (q + 1) = alg i * (alg j * w ^ (q + 1)) := by rw [map_mul]; ring
            rw [this]; exact Rs.mul_mem (hrange i) hj'⟩ : ↥Rs) = ιS i * ⟨alg j * w ^ (q + 1), hj'⟩ := by
          apply Subtype.ext
          show alg (i * j) * w ^ (q + 1) = alg i * (alg j * w ^ (q + 1))
          rw [map_mul]; ring
        rw [this]
        exact Ideal.mul_mem_right _ _ (h𝔑₂P i hi)
    · rintro x y ⟨hx, hxP⟩ ⟨hy, hyP⟩
      refine ⟨?_, ?_⟩
      · rw [map_add, add_mul]; exact Rs.add_mem hx hy
      · have : (⟨alg (x + y) * w ^ (q + 1), by rw [map_add, add_mul]; exact Rs.add_mem hx hy⟩ : ↥Rs) =
            ⟨alg x * w ^ (q + 1), hx⟩ + ⟨alg y * w ^ (q + 1), hy⟩ := by
          apply Subtype.ext
          show alg (x + y) * w ^ (q + 1) = alg x * w ^ (q + 1) + alg y * w ^ (q + 1)
          rw [map_add, add_mul]
        rw [this]; exact Ideal.add_mem _ hxP hyP
  obtain ⟨htailRs, htailP'⟩ := htailP
  set TL : ↥Rs := ⟨alg (mkS tail) * w ^ (q + 1), htailRs⟩ with hTL

  have hrelS : mkS (MvPowerSeries.C ϖ) ^ (q + 1) * mkS v = mkS f * mkS u := by
    have h1 : mkS (MvPowerSeries.C ϖq * v - f * u) = 0 :=
      Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton_self _)
    have hCq : mkS (MvPowerSeries.C ϖq) = mkS (MvPowerSeries.C ϖ) ^ (q + 1) := by
      have := congrArg (fun x : O => mkS (MvPowerSeries.C x)) hϖq
      simp only [map_pow] at this
      exact this
    rw [map_sub, map_mul, map_mul, sub_eq_zero, hCq] at h1
    exact h1

  have hE2 : Tw ^ (q + 1) * ιS (mkS v) = (T0 * T1 ^ q - T0 ^ q * T1) * ιS (mkS u) + TL * ιS (mkS u) := by
    apply Subtype.ext
    show (alg (mkS (MvPowerSeries.C ϖ)) * w) ^ (q + 1) * alg (mkS v) =
      ((alg (mkS (MvPowerSeries.X 0)) * w) * (alg (mkS (MvPowerSeries.X 1)) * w) ^ q -
        (alg (mkS (MvPowerSeries.X 0)) * w) ^ q * (alg (mkS (MvPowerSeries.X 1)) * w)) * alg (mkS u) +
      (alg (mkS tail) * w ^ (q + 1)) * alg (mkS u)
    have key := congrArg (fun z : S => alg z * w ^ (q + 1)) hrelS
    rw [hfS] at key
    simp only [map_mul, map_add, map_sub, map_pow] at key

    linear_combination key
  have hE2' : (ρ T0 * ρ T1 ^ q - ρ T0 ^ q * ρ T1) * ρ (ιS (mkS u)) = 0 := by
    have := congrArg ρ hE2
    rw [map_mul, map_pow, hρ0 _ hTwP, zero_pow (Nat.succ_ne_zero q), zero_mul, map_add, map_mul, map_mul,
      hρ0 _ htailP', zero_mul, add_zero, map_sub, map_mul, map_mul, map_pow, map_pow] at this
    exact this.symm
  have huU : IsUnit (ρ (ιS (mkS u))) := ((hu.map mkS).map ιS).map ρ
  have hE2'' : ρ T0 * ρ T1 ^ q = ρ T0 ^ q * ρ T1 := by
    have := huU.mul_left_eq_zero.mp hE2'
    exact sub_eq_zero.mp this

  by_cases h0 : T0 ∈ P'
  ·
    right
    have hT0z : ρ T0 = 0 := hρ0 _ h0
    refine ⟨0, ?_, ?_⟩
    · intro t ht hts hP
      have htT1 : (⟨t, ht⟩ : ↥Rs) = T1 := Subtype.ext (huniq t _ hts)
      have hT1z : ρ T1 = 0 := hρ0 _ (htT1 ▸ hP)
      have h1 : (1 : ↥Rs ⧸ P') = 0 := by
        have h := hE1'
        simp only [hT0z, hT1z, mul_zero, add_zero] at h
        exact h.symm
      have h2 : (1 : ↥Rs) ∈ P' := hρ0' 1 (by rw [map_one]; exact h1)
      exact hP'.ne_top ((Ideal.eq_top_iff_one _).mpr h2)
    · intro t t' ht ht' hts ht's
      have htT0 : (⟨t', ht'⟩ : ↥Rs) = T0 := Subtype.ext (huniq t' _ ht's)
      apply hρ0'
      have : (⟨t', ht'⟩ : ↥Rs) - ((0 : ℕ) : ↥Rs) * ⟨t, ht⟩ = T0 := by
        rw [Nat.cast_zero, zero_mul, sub_zero]; exact htT0
      rw [this]; exact hT0z
  ·
    left
    have ht0 : ρ T0 ≠ 0 := fun h => h0 (hρ0' _ h)
    have hzq : (ρ T1 / ρ T0) ^ q = ρ T1 / ρ T0 := by
      rw [div_pow, div_eq_div_iff (pow_ne_zero _ ht0) ht0]
      calc ρ T1 ^ q * ρ T0 = ρ T0 * ρ T1 ^ q := by ring
        _ = ρ T0 ^ q * ρ T1 := hE2''
        _ = ρ T1 * ρ T0 ^ q := by ring
    have hzbot : ρ T1 / ρ T0 ∈ (⊥ : Subfield (↥Rs ⧸ P')) :=
      (Subfield.mem_bot_iff_pow_eq_self (↥Rs ⧸ P') q).mpr hzq
    obtain ⟨nz, hnz⟩ := (mem_bot_iff_intCast q (↥Rs ⧸ P')).mp hzbot
    obtain ⟨n, hn⟩ : ∃ n : ℕ, ((n : ℕ) : ↥Rs ⧸ P') = ρ T1 / ρ T0 := by
      refine ⟨(nz % (q : ℤ)).toNat, ?_⟩
      have hq0 : ((q : ℕ) : ℤ) ≠ 0 := by exact_mod_cast (Fact.out : q.Prime).ne_zero
      have h1 : (((nz % (q : ℤ)).toNat : ℕ) : ℤ) = nz % (q : ℤ) := Int.toNat_of_nonneg (Int.emod_nonneg nz hq0)
      rw [← hnz, ← Int.cast_natCast, h1]
      exact (CharP.intCast_eq_intCast (↥Rs ⧸ P') q).mpr (Int.mod_modEq nz q)
    refine ⟨n, ?_, ?_⟩
    · intro t ht hts hP
      have htT0 : (⟨t, ht⟩ : ↥Rs) = T0 := Subtype.ext (huniq t _ hts)
      exact h0 (htT0 ▸ hP)
    · intro t t' ht ht' hts ht's
      have htT0 : (⟨t, ht⟩ : ↥Rs) = T0 := Subtype.ext (huniq t _ hts)
      have htT1 : (⟨t', ht'⟩ : ↥Rs) = T1 := Subtype.ext (huniq t' _ ht's)
      apply hρ0'
      have : (⟨t', ht'⟩ : ↥Rs) - ((n : ℕ) : ↥Rs) * ⟨t, ht⟩ = T1 - ((n : ℕ) : ↥Rs) * T0 := by
        rw [htT0, htT1]
      rw [this, map_sub, map_mul, map_natCast, hn, div_mul_cancel₀ _ ht0, sub_self]
