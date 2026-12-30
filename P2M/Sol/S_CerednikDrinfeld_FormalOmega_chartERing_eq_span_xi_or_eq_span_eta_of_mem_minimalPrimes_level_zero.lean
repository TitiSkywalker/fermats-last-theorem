module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.GroupWithZero.Shrink
import Mathlib.Algebra.Lie.Cochain
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.MvPolynomial.Division
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewPolynomial.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.IdealSheaf.Basic
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.FreydMitchell
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.Reduce
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.BitVec
import Mathlib.Data.FP.Basic
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.InformationTheory.Hamming
import Mathlib.Lean.Thunk
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.ElementaryMaps
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Nucleus
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.Truncated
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
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Esakia
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime
import Mathlib
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneChartRings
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
import Lean.Elab.Tactic.Do.LetElim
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
import Lean.Util.Profiler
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
import Definitions.Def_CerednikDrinfeld_Ribbon
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalOmega_chartERing_eq_span_xi_or_eq_span_eta_of_mem_minimalPrimes_level_zero

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega

namespace DimOne29

open MvPolynomial

section

variable (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (r : ℕ)

noncomputable abbrev πQ : edgeQuot 𝒪 π := algebraMap 𝒪 (edgeQuot 𝒪 π) π

abbrev Q₁ : Type := edgeQuot 𝒪 π ⧸ Ideal.span {πQ 𝒪 π}

noncomputable def ψ : MvPolynomial (Fin 2) (𝒪 ⧸ Ideal.span ({π} : Set 𝒪)) →+* Q₁ 𝒪 π :=
  MvPolynomial.eval₂Hom
    (Ideal.quotientMap (Ideal.span {πQ 𝒪 π}) (algebraMap 𝒪 (edgeQuot 𝒪 π))
      (Ideal.span_le.mpr (Set.singleton_subset_iff.mpr (Ideal.subset_span rfl))))
    (fun i => Ideal.Quotient.mk _ (edgeQuot.mk 𝒪 π (MvPolynomial.X i)))

theorem ψ_comp_map :
    (ψ 𝒪 π).comp (MvPolynomial.map (Ideal.Quotient.mk (Ideal.span ({π} : Set 𝒪)))) =
      (Ideal.Quotient.mk (Ideal.span {πQ 𝒪 π})).comp (edgeQuot.mk 𝒪 π).toRingHom := by
  apply MvPolynomial.ringHom_ext
  · intro a
    show ψ 𝒪 π (MvPolynomial.map _ (MvPolynomial.C a)) =
      Ideal.Quotient.mk (Ideal.span {πQ 𝒪 π}) (edgeQuot.mk 𝒪 π (MvPolynomial.C a))
    rw [MvPolynomial.map_C, ψ, MvPolynomial.eval₂Hom_C, Ideal.quotientMap_mk, ← MvPolynomial.algebraMap_eq,
      AlgHom.commutes]
  · intro i
    show ψ 𝒪 π (MvPolynomial.map _ (MvPolynomial.X i)) =
      Ideal.Quotient.mk (Ideal.span {πQ 𝒪 π}) (edgeQuot.mk 𝒪 π (MvPolynomial.X i))
    rw [MvPolynomial.map_X, ψ, MvPolynomial.eval₂Hom_X']

theorem ψ_surjective : Function.Surjective (ψ 𝒪 π) := by
  have h : Function.Surjective ((ψ 𝒪 π).comp (MvPolynomial.map (Ideal.Quotient.mk (Ideal.span ({π} : Set 𝒪))))) := by
    rw [ψ_comp_map]
    exact Ideal.Quotient.mk_surjective.comp (Ideal.Quotient.mkₐ_surjective 𝒪 _)
  exact Function.Surjective.of_comp h

theorem ψ_X (i : Fin 2) :
    ψ 𝒪 π (MvPolynomial.X i) = Ideal.Quotient.mk (Ideal.span {πQ 𝒪 π}) (edgeQuot.mk 𝒪 π (MvPolynomial.X i)) := by
  rw [ψ, MvPolynomial.eval₂Hom_X']

theorem ψ_X_mul_X : ψ 𝒪 π (MvPolynomial.X 0 * MvPolynomial.X 1) = 0 := by
  have hrel : (MvPolynomial.X 0 * MvPolynomial.X 1 : MvPolynomial (Fin 2) 𝒪) = edgeRel 𝒪 π + MvPolynomial.C π :=
    (sub_add_cancel _ _).symm
  have h1 : ψ 𝒪 π (MvPolynomial.X 0 * MvPolynomial.X 1) =
      Ideal.Quotient.mk (Ideal.span {πQ 𝒪 π}) (edgeQuot.mk 𝒪 π (MvPolynomial.X 0 * MvPolynomial.X 1)) := by
    rw [map_mul, ψ_X, ψ_X, map_mul, map_mul]
  rw [h1, hrel, map_add, edgeQuot.mk_edgeRel, zero_add, ← MvPolynomial.algebraMap_eq, AlgHom.commutes]
  exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span rfl)

abbrev T : Type :=
  MvPolynomial (Fin 2) (𝒪 ⧸ Ideal.span ({π} : Set 𝒪)) ⧸
    Ideal.span {(MvPolynomial.X 0 * MvPolynomial.X 1 : MvPolynomial (Fin 2) (𝒪 ⧸ Ideal.span ({π} : Set 𝒪)))}

noncomputable def χ₀ : MvPolynomial (Fin 2) 𝒪 →+* T 𝒪 π :=
  (Ideal.Quotient.mk _).comp (MvPolynomial.map (Ideal.Quotient.mk (Ideal.span ({π} : Set 𝒪))))

theorem χ₀_C_π : χ₀ 𝒪 π (MvPolynomial.C π) = 0 := by
  simp only [χ₀, RingHom.coe_comp, Function.comp_apply, MvPolynomial.map_C,
    Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span rfl : π ∈ Ideal.span ({π} : Set 𝒪)),
    map_zero]

theorem χ₀_edgeRel : χ₀ 𝒪 π (edgeRel 𝒪 π) = 0 := by
  rw [edgeRel, map_sub, χ₀_C_π, sub_zero]
  simp only [χ₀, RingHom.coe_comp, Function.comp_apply, map_mul, MvPolynomial.map_X]
  rw [← map_mul]
  exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span rfl)

noncomputable def χQ : edgeQuot 𝒪 π →+* T 𝒪 π :=
  show (MvPolynomial (Fin 2) 𝒪 ⧸ Ideal.span {edgeRel 𝒪 π}) →+* T 𝒪 π from
    Ideal.Quotient.lift _ (χ₀ 𝒪 π) (fun a ha => by
      obtain ⟨b, rfl⟩ := Ideal.mem_span_singleton'.mp ha
      rw [map_mul, χ₀_edgeRel, mul_zero])

theorem χQ_mk (f : MvPolynomial (Fin 2) 𝒪) : χQ 𝒪 π (edgeQuot.mk 𝒪 π f) = χ₀ 𝒪 π f :=
  Ideal.Quotient.lift_mk _ _ _

noncomputable def χ : Q₁ 𝒪 π →+* T 𝒪 π :=
  Ideal.Quotient.lift _ (χQ 𝒪 π) (fun a ha => by
    obtain ⟨b, rfl⟩ := Ideal.mem_span_singleton'.mp ha
    rw [map_mul, πQ, ← AlgHom.commutes (edgeQuot.mk 𝒪 π), MvPolynomial.algebraMap_eq, χQ_mk, χ₀_C_π,
      mul_zero])

theorem χ_comp_ψ : (χ 𝒪 π).comp (ψ 𝒪 π) = Ideal.Quotient.mk _ := by
  apply MvPolynomial.ringHom_ext
  · intro a
    obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective a
    show χ 𝒪 π (ψ 𝒪 π (MvPolynomial.C (Ideal.Quotient.mk _ a))) = _
    rw [ψ, MvPolynomial.eval₂Hom_C, Ideal.quotientMap_mk, χ, Ideal.Quotient.lift_mk,
      ← AlgHom.commutes (edgeQuot.mk 𝒪 π), MvPolynomial.algebraMap_eq, χQ_mk]
    simp only [χ₀, RingHom.coe_comp, Function.comp_apply, MvPolynomial.map_C]
  · intro i
    show χ 𝒪 π (ψ 𝒪 π (MvPolynomial.X i)) = _
    rw [ψ_X, χ, Ideal.Quotient.lift_mk, χQ_mk]
    simp only [χ₀, RingHom.coe_comp, Function.comp_apply, MvPolynomial.map_X]

theorem ker_ψ_le : RingHom.ker (ψ 𝒪 π) ≤
    Ideal.span {(MvPolynomial.X 0 * MvPolynomial.X 1 : MvPolynomial (Fin 2) (𝒪 ⧸ Ideal.span ({π} : Set 𝒪)))} := by
  intro f hf
  rw [RingHom.mem_ker] at hf
  have : Ideal.Quotient.mk _ f = (0 : T 𝒪 π) := by
    rw [← χ_comp_ψ]; simp only [RingHom.coe_comp, Function.comp_apply, hf, map_zero]
  exact Ideal.Quotient.eq_zero_iff_mem.mp this

theorem ker_ψ : RingHom.ker (ψ 𝒪 π) =
      Ideal.span {(MvPolynomial.X 0 * MvPolynomial.X 1 : MvPolynomial (Fin 2) (𝒪 ⧸ Ideal.span ({π} : Set 𝒪)))} :=
  le_antisymm (ker_ψ_le 𝒪 π) ((Ideal.span_singleton_le_iff_mem _).mpr (ψ_X_mul_X 𝒪 π))

end

end DimOne29

open DimOne29

theorem solution
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (r : ℕ) (hπ : (Ideal.span ({π} : Set 𝒪)).IsMaximal)
    (P : Ideal ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (0 + 1)})))
    (hP : P ∈ minimalPrimes ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (0 + 1)}))) :
    P = Ideal.span {Ideal.Quotient.mk _ (chartERing.ξ 𝒪 π r)} ∨ P = Ideal.span {Ideal.Quotient.mk _ (chartERing.η 𝒪 π r)} := by
  classical
  letI instField : Field (𝒪 ⧸ Ideal.span ({π} : Set 𝒪)) := Ideal.Quotient.field _
  have hPP : P.IsPrime := hP.1.1

  rcases Nat.lt_or_ge r 2 with hr | hr
  · exfalso
    have hd0 : edgeQuot.discr 𝒪 π r = 0 := by
      show edgeQuot.mk 𝒪 π (edgeDiscr 𝒪 r) = 0
      have : r - 1 = 0 := by omega
      simp [edgeDiscr, this]
    haveI : Subsingleton (chartERing 𝒪 π r) :=
      (IsLocalization.uniqueOfZeroMem (M := Submonoid.powers (edgeQuot.discr 𝒪 π r))
        (S := chartERing 𝒪 π r) (by rw [hd0]; exact Submonoid.mem_powers _)).instSubsingleton
    haveI : Subsingleton ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (0 + 1)})) :=
      Ideal.Quotient.mk_surjective.subsingleton
    have h10 : (1 : (chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (0 + 1)})) = 0 :=
      Subsingleton.elim _ _
    exact hPP.ne_top ((Ideal.eq_top_iff_one P).mpr (h10.symm ▸ P.zero_mem))

  have hI : Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (0 + 1)} =
      (Ideal.span {πQ 𝒪 π}).map (algebraMap (edgeQuot 𝒪 π) (chartERing 𝒪 π r)) := by
    rw [zero_add, pow_one, Ideal.map_span, Set.image_singleton, πQ, ← IsScalarTower.algebraMap_apply]
  set M₁ : Submonoid (Q₁ 𝒪 π) :=
    Algebra.algebraMapSubmonoid (Q₁ 𝒪 π) (Submonoid.powers (edgeQuot.discr 𝒪 π r)) with hM₁
  let e := Ideal.quotEquivOfEq hI
  letI instAlg : Algebra (Q₁ 𝒪 π) ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (0 + 1)})) :=
    (e.symm.toRingHom.comp (algebraMap (Q₁ 𝒪 π) _)).toAlgebra
  let e' : ((chartERing 𝒪 π r) ⧸ (Ideal.span {πQ 𝒪 π}).map (algebraMap (edgeQuot 𝒪 π) (chartERing 𝒪 π r))) ≃ₐ[Q₁ 𝒪 π]
      ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (0 + 1)})) :=
    AlgEquiv.ofRingEquiv (f := e.symm) (fun _ => rfl)
  haveI instLoc : IsLocalization M₁ ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (0 + 1)})) :=
    IsLocalization.isLocalization_of_algEquiv M₁ e'

  set alg := algebraMap (Q₁ 𝒪 π) ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (0 + 1)}))
    with halg

  set d₁ : Q₁ 𝒪 π := algebraMap (edgeQuot 𝒪 π) (Q₁ 𝒪 π) (edgeQuot.discr 𝒪 π r) with hd₁
  set dk : MvPolynomial (Fin 2) (𝒪 ⧸ Ideal.span ({π} : Set 𝒪)) :=
    (MvPolynomial.X 0 ^ (r - 1) - 1) * (MvPolynomial.X 1 ^ (r - 1) - 1) with hdk
  have hψd : ψ 𝒪 π dk = d₁ := by
    have h1 : MvPolynomial.map (Ideal.Quotient.mk (Ideal.span ({π} : Set 𝒪))) (edgeDiscr 𝒪 r) = dk := by
      simp [edgeDiscr, hdk, map_mul, map_sub, map_pow, map_one]
    have h2 := congrArg (fun f => f (edgeDiscr 𝒪 r)) (ψ_comp_map 𝒪 π)
    simp only [RingHom.coe_comp, Function.comp_apply, h1] at h2
    exact h2
  have hM₁mem : ∀ x ∈ M₁, ∃ n : ℕ, x = d₁ ^ n := by
    rintro x ⟨y, ⟨n, rfl⟩, rfl⟩
    exact ⟨n, by rw [map_pow]⟩
  have hd₁M : d₁ ∈ M₁ := ⟨edgeQuot.discr 𝒪 π r, Submonoid.mem_powers _, rfl⟩
  have hdisj_of : ∀ q : Ideal (Q₁ 𝒪 π), q.IsPrime → d₁ ∉ q → Disjoint (M₁ : Set (Q₁ 𝒪 π)) q := by
    intro q hq hd
    refine Set.disjoint_left.mpr fun x hx hxq => ?_
    obtain ⟨n, rfl⟩ := hM₁mem x hx
    exact hd (hq.mem_of_pow_mem n hxq)

  set p₁ : Ideal (Q₁ 𝒪 π) := P.comap alg with hp₁def
  obtain ⟨hp₁', hdisj'⟩ := (IsLocalization.isPrime_iff_isPrime_disjoint M₁ _ P).mp hPP
  haveI hp₁ : p₁.IsPrime := hp₁'
  have hdisj : Disjoint (M₁ : Set (Q₁ 𝒪 π)) (p₁ : Set (Q₁ 𝒪 π)) := hdisj'
  have hmc : p₁.map alg = P := IsLocalization.map_comap M₁ _ P
  have hp₁min : ∀ q : Ideal (Q₁ 𝒪 π), q.IsPrime → q ≤ p₁ → p₁ ≤ q := by
    intro q hq hle
    have hdq : Disjoint (M₁ : Set (Q₁ 𝒪 π)) (q : Set (Q₁ 𝒪 π)) :=
      Set.disjoint_left.mpr fun x hx hxq => Set.disjoint_left.mp hdisj hx (hle hxq)
    have hq' : (q.map alg).IsPrime := IsLocalization.isPrime_of_isPrime_disjoint M₁ _ q hq hdq
    have hle' : q.map alg ≤ P := by rw [← hmc]; exact Ideal.map_mono hle
    have hpq : P ≤ q.map alg := hP.2 ⟨hq', bot_le⟩ hle'
    calc p₁ ≤ (q.map alg).comap alg := Ideal.comap_mono hpq
      _ = q := IsLocalization.comap_map_of_isPrime_disjoint M₁ _ hq hdq
  have hd₁p₁ : d₁ ∉ p₁ := fun h => Set.disjoint_left.mp hdisj hd₁M h

  have hψsurj := ψ_surjective 𝒪 π
  have hXY : MvPolynomial.X 0 * MvPolynomial.X 1 ∈ p₁.comap (ψ 𝒪 π) := by
    rw [Ideal.mem_comap, ψ_X_mul_X]; exact Ideal.zero_mem _
  have main : ∀ i : Fin 2, MvPolynomial.X i ∣ (MvPolynomial.X 0 * MvPolynomial.X 1 :
      MvPolynomial (Fin 2) (𝒪 ⧸ Ideal.span ({π} : Set 𝒪))) → MvPolynomial.X i ∈ p₁.comap (ψ 𝒪 π) →
      P = Ideal.span {alg (ψ 𝒪 π (MvPolynomial.X i))} := by
    intro i hdvd hi
    have hkerle : RingHom.ker (ψ 𝒪 π) ≤ Ideal.span {MvPolynomial.X i} := by
      rw [ker_ψ]; exact Ideal.span_singleton_le_span_singleton.mpr hdvd
    haveI hXp : (Ideal.span {(MvPolynomial.X i : MvPolynomial (Fin 2) (𝒪 ⧸ Ideal.span ({π} : Set 𝒪)))}).IsPrime :=
      (Ideal.span_singleton_prime (MvPolynomial.X_ne_zero i)).mpr MvPolynomial.X_prime
    have hprime₀ : ((Ideal.span {MvPolynomial.X i}).map (ψ 𝒪 π)).IsPrime :=
      Ideal.map_isPrime_of_surjective hψsurj hkerle
    have hle₀ : (Ideal.span {MvPolynomial.X i}).map (ψ 𝒪 π) ≤ p₁ := by
      rw [← Ideal.map_comap_of_surjective (ψ 𝒪 π) hψsurj p₁]
      exact Ideal.map_mono ((Ideal.span_singleton_le_iff_mem _).mpr hi)
    have hp₁eq : p₁ = (Ideal.span {MvPolynomial.X i}).map (ψ 𝒪 π) :=
      le_antisymm (hp₁min _ hprime₀ hle₀) hle₀
    calc P = p₁.map alg := hmc.symm
      _ = ((Ideal.span {MvPolynomial.X i}).map (ψ 𝒪 π)).map alg := by rw [hp₁eq]
      _ = Ideal.span {alg (ψ 𝒪 π (MvPolynomial.X i))} := by
        rw [Ideal.map_span, Set.image_singleton, Ideal.map_span, Set.image_singleton]

  have hX : ∀ i : Fin 2, alg (ψ 𝒪 π (MvPolynomial.X i)) =
      Ideal.Quotient.mk _ (algebraMap (edgeQuot 𝒪 π) (chartERing 𝒪 π r) (edgeQuot.mk 𝒪 π (MvPolynomial.X i))) := by
    intro i
    rw [halg]
    show e.symm (algebraMap (Q₁ 𝒪 π) ((chartERing 𝒪 π r) ⧸
      (Ideal.span {πQ 𝒪 π}).map (algebraMap (edgeQuot 𝒪 π) (chartERing 𝒪 π r))) (ψ 𝒪 π (MvPolynomial.X i))) = _
    rw [ψ_X, Ideal.Quotient.algebraMap_quotient_map_quotient]
    show (Ideal.quotEquivOfEq hI).symm _ = _
    rw [Ideal.quotEquivOfEq_symm, Ideal.quotEquivOfEq_mk]
  rcases (Ideal.comap_isPrime (ψ 𝒪 π) p₁).mem_or_mem hXY with h | h
  · left
    rw [main 0 (dvd_mul_right _ _) h, hX]
    rfl
  · right
    rw [main 1 (dvd_mul_left _ _) h, hX]
    rfl
