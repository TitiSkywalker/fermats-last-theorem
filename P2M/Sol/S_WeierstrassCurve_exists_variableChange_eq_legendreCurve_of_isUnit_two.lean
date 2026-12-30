module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.GroupWithZero.Action.ConjAct
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
public import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.PushoutI
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Filter.FilterProduct
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
public import Definitions.Def_WeierstrassCurve_HasseInvariant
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
namespace P2MW.S_WeierstrassCurve_exists_variableChange_eq_legendreCurve_of_isUnit_two

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

open WeierstrassCurve

namespace P2MKcLegendreLocal

variable {M : Type*} [Field M]

section Val

variable (A : ValuationSubring M)

lemma val_lambda {j l : M} (hj : A.valuation j ≤ 1) (h2 : A.valuation (2 : M) = 1)
    (hjl : j * (l ^ 2 * (l - 1) ^ 2) = 256 * (l ^ 2 - l + 1) ^ 3) :
    A.valuation l = 1 ∧ A.valuation (l - 1) = 1 := by
  have h256 : A.valuation (256 : M) = 1 := by
    rw [show (256 : M) = 2 ^ 8 by norm_num, Valuation.map_pow, h2, one_pow]
  have hv1 : A.valuation (1 : M) = 1 := Valuation.map_one _
  have hvneg1 : A.valuation (-1 : M) = 1 := by rw [Valuation.map_neg, hv1]

  have hle : A.valuation l ≤ 1 := by
    by_contra h
    push Not at h
    have hl0 : 0 < A.valuation l := lt_trans zero_lt_one h
    have hlm1 : A.valuation (l - 1) = A.valuation l := by
      rw [sub_eq_add_neg, Valuation.map_add_eq_of_lt_left]
      rwa [hvneg1]
    have hquad : A.valuation (l ^ 2 - l + 1) = A.valuation l ^ 2 := by
      have h1 : A.valuation (-l + 1) < A.valuation (l ^ 2) := by
        rw [Valuation.map_pow]
        refine lt_of_le_of_lt (Valuation.map_add _ _ _) (max_lt ?_ ?_)
        · rw [Valuation.map_neg]
          calc A.valuation l = A.valuation l * 1 := (mul_one _).symm
            _ < A.valuation l * A.valuation l := mul_lt_mul_of_pos_left h hl0
            _ = A.valuation l ^ 2 := (sq _).symm
        · rw [hv1]; exact one_lt_pow₀ h (by norm_num)
      rw [show l ^ 2 - l + 1 = l ^ 2 + (-l + 1) by ring, A.valuation.map_add_eq_of_lt_left h1,
        Valuation.map_pow]
    have hL : A.valuation (j * (l ^ 2 * (l - 1) ^ 2)) ≤ A.valuation l ^ 4 := by
      rw [Valuation.map_mul, Valuation.map_mul, Valuation.map_pow, Valuation.map_pow, hlm1]
      calc A.valuation j * (A.valuation l ^ 2 * A.valuation l ^ 2)
          ≤ 1 * (A.valuation l ^ 2 * A.valuation l ^ 2) := mul_le_mul_left hj _
        _ = A.valuation l ^ 4 := by rw [one_mul, ← pow_add]
    have hR : A.valuation (256 * (l ^ 2 - l + 1) ^ 3) = A.valuation l ^ 6 := by
      rw [Valuation.map_mul, h256, one_mul, Valuation.map_pow, hquad, ← pow_mul]
    rw [hjl, hR] at hL
    have : A.valuation l ^ 4 < A.valuation l ^ 6 := pow_lt_pow_right₀ h (by norm_num)
    exact absurd (lt_of_le_of_lt hL this) (lt_irrefl _)
  have hle1 : A.valuation (l - 1) ≤ 1 := by
    rw [sub_eq_add_neg]
    exact le_trans (Valuation.map_add _ _ _) (max_le hle (le_of_eq hvneg1))

  have hl : A.valuation l = 1 := by
    rcases lt_or_eq_of_le hle with h | h
    · exfalso
      have hquad : A.valuation (l ^ 2 - l + 1) = 1 := by
        have h1 : A.valuation (l ^ 2 - l) < A.valuation (1 : M) := by
          rw [hv1, sub_eq_add_neg]
          refine Valuation.map_add_lt _ ?_ ?_
          · rw [Valuation.map_pow]; exact pow_lt_one₀ zero_le' h (by norm_num)
          · rw [Valuation.map_neg]; exact h
        rw [A.valuation.map_add_eq_of_lt_right h1, hv1]
      have hL : A.valuation (j * (l ^ 2 * (l - 1) ^ 2)) < 1 := by
        rw [Valuation.map_mul, Valuation.map_mul, Valuation.map_pow, Valuation.map_pow]
        calc A.valuation j * (A.valuation l ^ 2 * A.valuation (l - 1) ^ 2)
            ≤ 1 * (A.valuation l ^ 2 * 1) := by
              apply mul_le_mul' hj
              exact mul_le_mul_right (pow_le_one₀ zero_le' hle1) _
          _ = A.valuation l ^ 2 := by rw [one_mul, mul_one]
          _ < 1 := pow_lt_one₀ zero_le' h (by norm_num)
      have hR : A.valuation (256 * (l ^ 2 - l + 1) ^ 3) = 1 := by
        rw [Valuation.map_mul, h256, one_mul, Valuation.map_pow, hquad, one_pow]
      rw [hjl, hR] at hL
      exact lt_irrefl _ hL
    · exact h

  have hl1 : A.valuation (l - 1) = 1 := by
    rcases lt_or_eq_of_le hle1 with h | h
    · exfalso
      have hquad : A.valuation (l ^ 2 - l + 1) = 1 := by
        have h1 : A.valuation ((l - 1) ^ 2 + (l - 1)) < A.valuation (1 : M) := by
          rw [hv1]
          refine Valuation.map_add_lt _ ?_ h
          rw [Valuation.map_pow]; exact pow_lt_one₀ zero_le' h (by norm_num)
        rw [show l ^ 2 - l + 1 = ((l - 1) ^ 2 + (l - 1)) + 1 by ring,
          A.valuation.map_add_eq_of_lt_right h1, hv1]
      have hL : A.valuation (j * (l ^ 2 * (l - 1) ^ 2)) < 1 := by
        rw [Valuation.map_mul, Valuation.map_mul, Valuation.map_pow, Valuation.map_pow, hl, one_pow,
          one_mul]
        calc A.valuation j * A.valuation (l - 1) ^ 2 ≤ 1 * A.valuation (l - 1) ^ 2 :=
              mul_le_mul_left hj _
          _ = A.valuation (l - 1) ^ 2 := one_mul _
          _ < 1 := pow_lt_one₀ zero_le' h (by norm_num)
      have hR : A.valuation (256 * (l ^ 2 - l + 1) ^ 3) = 1 := by
        rw [Valuation.map_mul, h256, one_mul, Valuation.map_pow, hquad, one_pow]
      rw [hjl, hR] at hL
      exact lt_irrefl _ hL
    · exact h
  exact ⟨hl, hl1⟩

end Val

section Model

variable (E : WeierstrassCurve M) [E.IsElliptic]

lemma legendre_Δ {R : Type*} [CommRing R] (l : R) : (legendreCurve l).Δ = 16 * l ^ 2 * (l - 1) ^ 2 := by
  simp only [legendreCurve, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
    WeierstrassCurve.b₆, WeierstrassCurve.b₈]
  ring

lemma legendre_c₄ {R : Type*} [CommRing R] (l : R) : (legendreCurve l).c₄ = 16 * (l ^ 2 - l + 1) := by
  simp only [legendreCurve, WeierstrassCurve.c₄, WeierstrassCurve.b₂, WeierstrassCurve.b₄]
  ring

lemma legendre_map {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (l : R) :
    (legendreCurve l).map φ = legendreCurve (φ l) := by
  simp only [legendreCurve, WeierstrassCurve.map]
  ext <;> simp

theorem variableChange_eq_legendre (h2 : (2 : M) ≠ 0)
    {e₁ e₂ e₃ w : M} (he : E.twoTorsionPolynomial.roots = {e₁, e₂, e₃}) (hw : w ^ 2 = e₂ - e₁)
    (hw0 : w ≠ 0) :
    (⟨Units.mk0 w hw0, e₁, -E.a₁ / 2, -(E.a₃ + e₁ * E.a₁) / 2⟩ : VariableChange M) • E =
      legendreCurve ((e₃ - e₁) / (e₂ - e₁)) := by

  have ha : E.twoTorsionPolynomial.a ≠ 0 := by
    show (4 : M) ≠ 0
    rw [show (4 : M) = 2 * 2 by norm_num]; exact mul_ne_zero h2 h2
  have hmap : Cubic.map (RingHom.id M) E.twoTorsionPolynomial = E.twoTorsionPolynomial := by
    cases hP : E.twoTorsionPolynomial; rfl
  have he' : (Cubic.map (RingHom.id M) E.twoTorsionPolynomial).roots = {e₁, e₂, e₃} := by
    rw [hmap]; exact he
  have hV1 := Cubic.b_eq_three_roots ha he'
  have hV2 := Cubic.c_eq_three_roots ha he'
  have hV3 := Cubic.d_eq_three_roots ha he'
  simp only [RingHom.id_apply, twoTorsionPolynomial] at hV1 hV2 hV3

  simp only [WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆] at hV1 hV2 hV3
  have hw2 : e₂ - e₁ ≠ 0 := by rw [← hw]; exact pow_ne_zero 2 hw0
  ext
  ·
    simp only [legendreCurve, variableChange_a₁, Units.val_mk0]
    field_simp
    ring
  ·
    simp only [legendreCurve, variableChange_a₂, Units.val_inv_eq_inv_val, Units.val_mk0]
    rw [← hw]
    field_simp
    linear_combination hV1 + 4 * hw
  ·
    simp only [legendreCurve, variableChange_a₃, Units.val_mk0]
    field_simp
    ring
  ·
    simp only [legendreCurve, variableChange_a₄, Units.val_inv_eq_inv_val, Units.val_mk0]
    rw [← hw]
    have hV2' : 2 * E.a₄ + E.a₁ * E.a₃ = 2 * (e₁ * e₂ + e₁ * e₃ + e₂ * e₃) := by
      apply mul_left_cancel₀ h2
      linear_combination hV2
    field_simp
    linear_combination hV2' + e₁ * hV1 + 2 * (e₁ - e₃) * hw
  ·
    simp only [legendreCurve, variableChange_a₆, Units.val_inv_eq_inv_val, Units.val_mk0]

    have hroot : 4 * e₁ ^ 3 + E.b₂ * e₁ ^ 2 + 2 * E.b₄ * e₁ + E.b₆ = 0 := by
      have hmem : e₁ ∈ E.twoTorsionPolynomial.roots := by rw [he]; simp
      have hne : E.twoTorsionPolynomial.toPoly ≠ 0 := Cubic.ne_zero_of_a_ne_zero ha
      have := (Cubic.mem_roots_iff hne e₁).mp hmem
      simpa [twoTorsionPolynomial] using this
    simp only [WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆] at hroot
    field_simp
    linear_combination hroot

lemma j_legendre_mul (l : M) [(legendreCurve l).IsElliptic] :
    (legendreCurve l).j * (l ^ 2 * (l - 1) ^ 2) = 256 * (l ^ 2 - l + 1) ^ 3 := by
  have hjΔ : (legendreCurve l).j * (legendreCurve l).Δ = (legendreCurve l).c₄ ^ 3 := by
    rw [WeierstrassCurve.j, mul_comm, ← mul_assoc, ← coe_Δ', Units.mul_inv, one_mul]
  rw [legendre_Δ, legendre_c₄] at hjΔ
  have h16 : (16 : M) ≠ 0 := by
    intro h
    apply (legendreCurve l).isUnit_Δ.ne_zero
    rw [legendre_Δ, h]; ring
  apply mul_left_cancel₀ h16
  linear_combination hjΔ

lemma j_mul_of_legendre (h2 : (2 : M) ≠ 0)
    {e₁ e₂ e₃ w : M} (he : E.twoTorsionPolynomial.roots = {e₁, e₂, e₃}) (hw : w ^ 2 = e₂ - e₁)
    (hw0 : w ≠ 0) :
    E.j * (((e₃ - e₁) / (e₂ - e₁)) ^ 2 * ((e₃ - e₁) / (e₂ - e₁) - 1) ^ 2) =
      256 * (((e₃ - e₁) / (e₂ - e₁)) ^ 2 - (e₃ - e₁) / (e₂ - e₁) + 1) ^ 3 := by
  have hκ := variableChange_eq_legendre E h2 he hw hw0
  haveI : (legendreCurve ((e₃ - e₁) / (e₂ - e₁))).IsElliptic := by rw [← hκ]; infer_instance
  have hj : E.j = (legendreCurve ((e₃ - e₁) / (e₂ - e₁))).j := by
    have h1 := variableChange_j E
      (⟨Units.mk0 w hw0, e₁, -E.a₁ / 2, -(E.a₃ + e₁ * E.a₁) / 2⟩ : VariableChange M)
    have h2' : ∀ (V₁ V₂ : WeierstrassCurve M) [V₁.IsElliptic] [V₂.IsElliptic], V₁ = V₂ → V₁.j = V₂.j := by
      rintro V₁ V₂ _ _ rfl; rfl
    rw [← h1]
    exact h2' _ _ hκ
  rw [hj]
  exact j_legendre_mul _

end Model

theorem main (A : ValuationSubring M) (h2 : IsUnit (2 : A))
    (E : WeierstrassCurve M) [E.IsElliptic] (hj : E.j ∈ A)
    {e₁ e₂ e₃ w : M} (he : E.twoTorsionPolynomial.roots = {e₁, e₂, e₃}) (hw : w ^ 2 = e₂ - e₁) :
    ∃ (l : A) (κ : VariableChange M), IsUnit l ∧ IsUnit (1 - l) ∧
      IsUnit (legendreCurve l).Δ ∧ (l : M) = (e₃ - e₁) / (e₂ - e₁) ∧
      (κ.u : M) = w ∧ κ.r = e₁ ∧ κ.s = -E.a₁ / 2 ∧ κ.t = -(E.a₃ + e₁ * E.a₁) / 2 ∧
      κ • E = (legendreCurve l).map A.subtype := by
  have h2M : (2 : M) ≠ 0 := by
    have : ((2 : A) : M) ≠ 0 := fun h => h2.ne_zero (Subtype.ext h)
    exact this
  have h2v : A.valuation (2 : M) = 1 := by
    have := (A.valuation_eq_one_iff (2 : A)).mp h2
    exact this

  have ha : E.twoTorsionPolynomial.a ≠ 0 := by
    show (4 : M) ≠ 0
    rw [show (4 : M) = 2 * 2 by norm_num]; exact mul_ne_zero h2M h2M
  have hmap : Cubic.map (RingHom.id M) E.twoTorsionPolynomial = E.twoTorsionPolynomial := by
    cases hP : E.twoTorsionPolynomial; rfl
  have he' : (Cubic.map (RingHom.id M) E.twoTorsionPolynomial).roots = {e₁, e₂, e₃} := by
    rw [hmap]; exact he
  have hdisc : E.twoTorsionPolynomial.discr ≠ 0 :=
    E.twoTorsionPolynomial_discr_ne_zero (isUnit_iff_ne_zero.mpr h2M) E.isUnit_Δ
  obtain ⟨h12, h13, h23⟩ := (Cubic.discr_ne_zero_iff_roots_ne ha he').mp hdisc
  have hw2 : e₂ - e₁ ≠ 0 := sub_ne_zero.mpr (Ne.symm h12)
  have hw0 : w ≠ 0 := by
    intro h; rw [h] at hw; exact hw2 (by rw [← hw]; ring)

  set l₀ : M := (e₃ - e₁) / (e₂ - e₁) with hl₀
  have hjl := j_mul_of_legendre E h2M he hw hw0
  obtain ⟨hvl, hvl1⟩ := val_lambda A ((A.valuation_le_one_iff _).mpr hj) h2v hjl
  have hlA : l₀ ∈ A := (A.valuation_le_one_iff _).mp hvl.le
  set l : A := ⟨l₀, hlA⟩ with hl
  have hlu : IsUnit l := (A.valuation_eq_one_iff l).mpr hvl
  have hl1u : IsUnit (1 - l) := by
    rw [A.valuation_eq_one_iff]
    show A.valuation ((1 : M) - l₀) = 1
    rw [← neg_sub, Valuation.map_neg]; exact hvl1
  refine ⟨l, ⟨Units.mk0 w hw0, e₁, -E.a₁ / 2, -(E.a₃ + e₁ * E.a₁) / 2⟩, hlu, hl1u, ?_, rfl,
    rfl, rfl, rfl, rfl, ?_⟩
  ·
    rw [legendre_Δ]
    have h16 : IsUnit (16 : A) := by
      rw [show (16 : A) = 2 ^ 4 by norm_num]; exact h2.pow 4
    have hlm1 : IsUnit (l - 1) := by
      rw [show l - 1 = -(1 - l) by ring]; exact hl1u.neg
    exact ((h16.mul (hlu.pow 2)).mul (hlm1.pow 2))
  · rw [legendre_map, variableChange_eq_legendre E h2M he hw hw0]
    rfl

end P2MKcLegendreLocal

universe u in
theorem solution
    {M : Type u} [Field M] (A : ValuationSubring M) (h2 : IsUnit (2 : A))
    (E : WeierstrassCurve M) [E.IsElliptic] (hj : E.j ∈ A)
    {e₁ e₂ e₃ w : M} (he : E.twoTorsionPolynomial.roots = {e₁, e₂, e₃}) (hw : w ^ 2 = e₂ - e₁) :
    ∃ (l : A) (κ : VariableChange M), IsUnit l ∧ IsUnit (1 - l) ∧
      IsUnit (legendreCurve l).Δ ∧ (l : M) = (e₃ - e₁) / (e₂ - e₁) ∧
      (κ.u : M) = w ∧ κ.r = e₁ ∧ κ.s = -E.a₁ / 2 ∧ κ.t = -(E.a₃ + e₁ * E.a₁) / 2 ∧
      κ • E = (legendreCurve l).map A.subtype :=
  P2MKcLegendreLocal.main A h2 E hj he hw
