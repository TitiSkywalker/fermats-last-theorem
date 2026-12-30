module
import Batteries.Data.NameSet
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Divisibility.Finite
import Mathlib.Algebra.Lie.Cochain
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.MvPolynomial.Division
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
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
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.FreydMitchell
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.Reduce
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.BitVec
import Mathlib.Data.FP.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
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
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Definability
import Mathlib.ModelTheory.ElementaryMaps
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Concept
import Mathlib.Order.Nucleus
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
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
import Mathlib.RingTheory.WittVector.Truncated
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.WithTopology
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_chartERing_isReduced_quotient_level_zero

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega

open MvPolynomial

namespace SFShared

theorem not_X_one_dvd_X_zero (k : Type) [CommRing k] [Nontrivial k] :
    ¬ (X (1 : Fin 2) : MvPolynomial (Fin 2) k) ∣ X 0 := by
  rintro ⟨g, hg⟩
  have := congrArg (MvPolynomial.eval (fun i : Fin 2 => if i = 0 then (1 : k) else 0)) hg
  simp at this

theorem X_dvd_of_X_dvd_pow (k : Type) [CommRing k] [IsDomain k] (i : Fin 2) (f : MvPolynomial (Fin 2) k)
    (n : ℕ) (h : (X i : MvPolynomial (Fin 2) k) ∣ f ^ n) : n = 0 ∨ (X i : MvPolynomial (Fin 2) k) ∣ f := by
  induction n with
  | zero => exact Or.inl rfl
  | succ m ih =>
    right
    rw [pow_succ, MvPolynomial.X_dvd_mul_iff] at h
    rcases h with h | h
    · rcases ih h with h0 | h1
      · subst h0; simp at h
        exact absurd h (by
          rintro ⟨g, hg⟩
          have := congrArg (MvPolynomial.eval (fun _ : Fin 2 => (0 : k))) hg
          simp at this)
      · exact h1
    · exact h

theorem isRadical_span_X_mul_X (k : Type) [CommRing k] [IsDomain k] :
    (Ideal.span {(X 0 * X 1 : MvPolynomial (Fin 2) k)}).IsRadical := by
  intro f hf
  obtain ⟨n, hn⟩ := hf
  rw [Ideal.mem_span_singleton] at hn ⊢
  rcases Nat.eq_zero_or_pos n with h0 | hpos
  · subst h0
    rw [pow_zero] at hn

    exfalso
    obtain ⟨g, hg⟩ := hn
    have := congrArg (MvPolynomial.eval (fun _ : Fin 2 => (0 : k))) hg
    simp at this
  have h0 : (X 0 : MvPolynomial (Fin 2) k) ∣ f := by
    rcases X_dvd_of_X_dvd_pow k 0 f n ((dvd_mul_right _ _).trans hn) with h | h
    · omega
    · exact h
  have h1 : (X 1 : MvPolynomial (Fin 2) k) ∣ f := by
    rcases X_dvd_of_X_dvd_pow k 1 f n ((dvd_mul_left _ _).trans hn) with h | h
    · omega
    · exact h
  obtain ⟨g, rfl⟩ := h0
  rw [MvPolynomial.X_dvd_mul_iff] at h1
  rcases h1 with h | ⟨g', rfl⟩
  · exact absurd h (not_X_one_dvd_X_zero k)
  · exact ⟨g', by ring⟩

theorem isReduced_quotient_span_X_mul_X (k : Type) [CommRing k] [IsDomain k] :
    IsReduced (MvPolynomial (Fin 2) k ⧸ Ideal.span {(X 0 * X 1 : MvPolynomial (Fin 2) k)}) :=
  (Ideal.isRadical_iff_quotient_reduced _).mp (isRadical_span_X_mul_X k)

theorem span_rel_sup_span_C_eq (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) :
    Ideal.span {(X 0 * X 1 - C π : MvPolynomial (Fin 2) 𝒪)} ⊔ Ideal.span {C π} =
      (Ideal.span {π}).map (C : 𝒪 →+* MvPolynomial (Fin 2) 𝒪) ⊔ Ideal.span {(X 0 * X 1 : MvPolynomial (Fin 2) 𝒪)} := by
  rw [Ideal.map_span, Set.image_singleton]
  apply le_antisymm
  · apply sup_le
    · rw [Ideal.span_singleton_le_iff_mem]
      exact Ideal.sub_mem _ (Ideal.mem_sup_right (Ideal.subset_span rfl)) (Ideal.mem_sup_left (Ideal.subset_span rfl))
    · exact le_sup_left
  · apply sup_le
    · exact le_sup_right
    · rw [Ideal.span_singleton_le_iff_mem]
      have hmem : (X 0 * X 1 - C π : MvPolynomial (Fin 2) 𝒪) + C π ∈
          Ideal.span {(X 0 * X 1 - C π : MvPolynomial (Fin 2) 𝒪)} ⊔ Ideal.span {C π} :=
        Ideal.add_mem _ (Ideal.mem_sup_left (Ideal.subset_span rfl)) (Ideal.mem_sup_right (Ideal.subset_span rfl))
      rwa [sub_add_cancel] at hmem

noncomputable def quotRelPiEquiv (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) :
    (MvPolynomial (Fin 2) 𝒪 ⧸ (Ideal.span {(X 0 * X 1 - C π : MvPolynomial (Fin 2) 𝒪)} ⊔ Ideal.span {C π})) ≃+*
      (MvPolynomial (Fin 2) (𝒪 ⧸ Ideal.span {π}) ⧸ Ideal.span {(X 0 * X 1 : MvPolynomial (Fin 2) (𝒪 ⧸ Ideal.span {π}))}) := by
  classical
  let I : Ideal (MvPolynomial (Fin 2) 𝒪) := (Ideal.span {π}).map (C : 𝒪 →+* MvPolynomial (Fin 2) 𝒪)
  let J : Ideal (MvPolynomial (Fin 2) 𝒪) := Ideal.span {(X 0 * X 1 : MvPolynomial (Fin 2) 𝒪)}
  let qe := (MvPolynomial.quotientEquivQuotientMvPolynomial (σ := Fin 2) (Ideal.span ({π} : Set 𝒪))).toRingEquiv
  let e := qe.symm
  have hqe : qe (X 0 * X 1) = Ideal.Quotient.mk I (X 0 * X 1) := by
    show (MvPolynomial.quotientEquivQuotientMvPolynomial (σ := Fin 2) (Ideal.span ({π} : Set 𝒪))) (X 0 * X 1) = _
    rw [map_mul, map_mul]
    simp [MvPolynomial.quotientEquivQuotientMvPolynomial, I]
  have he : e (Ideal.Quotient.mk I (X 0 * X 1)) = X 0 * X 1 := by
    rw [← hqe]; exact qe.symm_apply_apply _
  refine (Ideal.quotEquivOfEq (span_rel_sup_span_C_eq 𝒪 π)).trans
    ((DoubleQuot.quotQuotEquivQuotSup I J).symm.trans (Ideal.quotientEquiv _ _ e ?_))

  rw [Ideal.map_map, Ideal.map_span, Set.image_singleton]
  congr 1
  apply congrArg
  exact he.symm

theorem isReduced_quot_rel_pi (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (hπ : (Ideal.span ({π} : Set 𝒪)).IsMaximal) :
    IsReduced (MvPolynomial (Fin 2) 𝒪 ⧸ (Ideal.span {(X 0 * X 1 - C π : MvPolynomial (Fin 2) 𝒪)} ⊔ Ideal.span {C π})) := by
  haveI : (Ideal.span ({π} : Set 𝒪)).IsPrime := hπ.isPrime
  haveI : IsDomain (𝒪 ⧸ Ideal.span ({π} : Set 𝒪)) := Ideal.Quotient.isDomain _
  haveI := isReduced_quotient_span_X_mul_X (𝒪 ⧸ Ideal.span ({π} : Set 𝒪))
  exact isReduced_of_injective (quotRelPiEquiv 𝒪 π) (quotRelPiEquiv 𝒪 π).injective

end SFShared

open CerednikDrinfeld.FormalOmega in
set_option maxHeartbeats 3200000 in
theorem solution
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (r : ℕ) (hπ : (Ideal.span ({π} : Set 𝒪)).IsMaximal) :
    IsReduced ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (0 + 1)})) := by
  classical
  rw [show (0 : ℕ) + 1 = 1 from rfl, pow_one]

  let P := MvPolynomial (Fin 2) 𝒪
  let Irel : Ideal P := Ideal.span {edgeRel 𝒪 π}
  let B := edgeQuot 𝒪 π
  let A := chartERing 𝒪 π r
  let JB : Ideal B := Ideal.span {algebraMap 𝒪 B π}

  have hJB : JB = (Ideal.span {(C π : P)}).map (Ideal.Quotient.mk Irel) := by
    rw [Ideal.map_span, Set.image_singleton]; rfl
  have hredB : IsReduced (B ⧸ JB) := by
    have e1 : (B ⧸ JB) ≃+* (P ⧸ (Irel ⊔ Ideal.span {(C π : P)})) :=
      (Ideal.quotEquivOfEq hJB).trans (DoubleQuot.quotQuotEquivQuotSup Irel (Ideal.span {(C π : P)}))
    haveI := SFShared.isReduced_quot_rel_pi 𝒪 π hπ
    exact isReduced_of_injective e1 e1.injective
  have hradB : JB.IsRadical := (Ideal.isRadical_iff_quotient_reduced JB).mpr hredB

  have hJA : Ideal.span {algebraMap 𝒪 A π} = JB.map (algebraMap B A) := by
    rw [Ideal.map_span, Set.image_singleton, ← IsScalarTower.algebraMap_apply]
  have hradA : (Ideal.span {algebraMap 𝒪 A π}).IsRadical := by
    rw [hJA, ← Ideal.radical_eq_iff,
      ← IsLocalization.map_radical (Submonoid.powers (edgeQuot.discr 𝒪 π r)) A JB, hradB.radical]
  exact (Ideal.isRadical_iff_quotient_reduced _).mp hradA
