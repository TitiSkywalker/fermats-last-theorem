import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Homology.DifferentialObject
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.FlatRank
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.LocallyStandardSmooth
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_RelCartier
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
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
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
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
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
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
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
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
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
namespace P2MW.S_AlgebraicGeometry_Scheme_Hom_isInvertible_ker_of_comp_eq_id

set_option autoImplicit false

universe u

section Engine

open TensorProduct nonZeroDivisors MvPolynomial

namespace RetractionKernel

theorem exists_map_eq_one_mul_eq_zero {A E : Type*} [CommRing A] [CommRing E] [Algebra A E]
    [Algebra.FormallyUnramified A E] [Algebra.EssFiniteType A E] (σ : E →ₐ[A] A) :
    ∃ e₀ : E, σ e₀ = 1 ∧ ∀ y, σ y = 0 → y * e₀ = 0 := by

  let m : E ⊗[A] E →ₐ[A] E := Algebra.TensorProduct.lift ((Algebra.ofId A E).comp σ)
    (AlgHom.id A E) (fun _ _ => Commute.all _ _)
  refine ⟨m (Algebra.FormallyUnramified.elem A E), ?_, fun y hy => ?_⟩
  · have hcomp : σ.comp m = σ.comp (Algebra.TensorProduct.lmul' (S := E) A) := by
      ext x
      · simp [m]
      · simp [m]
    have := congr($hcomp (Algebra.FormallyUnramified.elem A E))
    simpa [Algebra.FormallyUnramified.lmul_elem] using this
  · have := congr(m $(Algebra.FormallyUnramified.one_tmul_sub_tmul_one_mul_elem
      (R := A) (S := E) y))
    simpa [m, hy] using this

theorem exists_ker_map_eq_span {A E : Type*} [CommRing A] [CommRing E] [Algebra A E]
    (σ : E →ₐ[A] A) (h : E) (hh : σ h = 0)
    [Algebra.FormallyUnramified A (E ⧸ Ideal.span {h})]
    [Algebra.EssFiniteType A (E ⧸ Ideal.span {h})]
    (P : Ideal E) [P.IsPrime] (hP : RingHom.ker σ ≤ P) :
    ∃ u ∉ P, ∀ (L : Type*) [CommRing L] [Algebra E L] [IsLocalization.Away u L],
      (RingHom.ker σ).map (algebraMap E L) = Ideal.span {algebraMap E L h} := by

  let σ' : (E ⧸ Ideal.span {h}) →ₐ[A] A := Ideal.Quotient.liftₐ (Ideal.span {h}) σ (by
    intro a ha
    obtain ⟨b, rfl⟩ := Ideal.mem_span_singleton'.mp ha
    simp [hh])
  obtain ⟨e₀, he₁, he₂⟩ := exists_map_eq_one_mul_eq_zero σ'
  obtain ⟨u, rfl⟩ := Ideal.Quotient.mk_surjective e₀
  have hσu : σ u = 1 := by simpa [σ'] using he₁
  refine ⟨u, fun huP => ?_, fun L _ _ _ => ?_⟩
  ·
    have h1u : 1 - u ∈ P := hP (by simp [RingHom.mem_ker, hσu])
    exact Ideal.IsPrime.ne_top ‹_› (P.eq_top_of_isUnit_mem (by simpa using P.add_mem h1u huP)
      isUnit_one)
  · apply le_antisymm
    · rw [Ideal.map_le_iff_le_comap]
      intro y hy
      have hyu : Ideal.Quotient.mk (Ideal.span {h}) y * Ideal.Quotient.mk (Ideal.span {h}) u = 0 :=
        he₂ _ (by simpa [σ'] using hy)
      rw [← map_mul, Ideal.Quotient.eq_zero_iff_mem] at hyu
      obtain ⟨b, hb⟩ := Ideal.mem_span_singleton'.mp hyu

      have hunit : IsUnit (algebraMap E L u) := IsLocalization.Away.algebraMap_isUnit u
      refine Ideal.mem_comap.mpr (Ideal.mem_span_singleton'.mpr
        ⟨algebraMap E L b * ↑hunit.unit⁻¹, ?_⟩)
      calc algebraMap E L b * ↑hunit.unit⁻¹ * algebraMap E L h
          = algebraMap E L (b * h) * ↑hunit.unit⁻¹ := by rw [map_mul]; ring
        _ = algebraMap E L y * (algebraMap E L u * ↑hunit.unit⁻¹) := by
          rw [hb, map_mul, mul_assoc]
        _ = algebraMap E L y := by simp
    · rw [Ideal.span_le, Set.singleton_subset_iff]
      exact Ideal.mem_map_of_mem _ (by simpa [RingHom.mem_ker] using hh)

theorem algebraMap_mem_nonZeroDivisors {E : Type*} [CommRing E] (M : Submonoid E)
    (L : Type*) [CommRing L] [Algebra E L] [IsLocalization M L] {h : E} (hh : h ∈ E⁰) :
    algebraMap E L h ∈ L⁰ := by
  refine mem_nonZeroDivisors_iff_right.mpr fun z hz => ?_
  obtain ⟨⟨a, s⟩, rfl⟩ := IsLocalization.mk'_surjective M z
  dsimp only at hz ⊢
  have h0 : IsLocalization.mk' L (h * a) s = 0 := by
    rw [← IsLocalization.mul_mk'_eq_mk'_of_mul, mul_comm, hz]
  obtain ⟨m, hm⟩ := (IsLocalization.mk'_eq_zero_iff _ _).mp h0
  refine (IsLocalization.mk'_eq_zero_iff _ _).mpr ⟨m, ?_⟩
  exact (mem_nonZeroDivisors_iff_right.mp hh) _ (by rw [← hm]; ring)

theorem algebraMap_X_sub_C_mem_nonZeroDivisors {A E : Type*} [CommRing A] [CommRing E]
    [Algebra (MvPolynomial (Fin 1) A) E] [Module.Flat (MvPolynomial (Fin 1) A) E] (φ : A) :
    algebraMap (MvPolynomial (Fin 1) A) E (X 0 - C φ) ∈ E⁰ := by
  have hreg : X 0 - C φ ∈ (MvPolynomial (Fin 1) A)⁰ := by
    let e := MvPolynomial.uniqueAlgEquiv A (Fin 1)
    have he : e (X 0 - C φ) = Polynomial.X - Polynomial.C φ := by
      simp [e, MvPolynomial.uniqueAlgEquiv, Fin.default_eq_zero]
    refine mem_nonZeroDivisors_iff_right.mpr fun q hq => ?_
    have : e q * (Polynomial.X - Polynomial.C φ) = 0 := by rw [← he, ← map_mul, hq, map_zero]
    rw [mul_comm, (Polynomial.monic_X_sub_C φ).mul_right_eq_zero_iff] at this
    simpa using congr(e.symm $this)
  have hsm := Module.Flat.isSMulRegular_of_nonZeroDivisors (M := E) hreg
  refine mem_nonZeroDivisors_iff_right.mpr fun y hy => hsm ?_
  simpa [Algebra.smul_def, mul_comm] using hy

noncomputable def quotientXSubCAlgEquiv (A : Type*) [CommRing A] (φ : A) :
    (MvPolynomial (Fin 1) A ⧸ Ideal.span {(X 0 - C φ : MvPolynomial (Fin 1) A)}) ≃ₐ[A] A :=
  let e := MvPolynomial.uniqueAlgEquiv A (Fin 1)
  have he : e (X 0 - C φ) = Polynomial.X - Polynomial.C φ := by
    simp [e, MvPolynomial.uniqueAlgEquiv, Fin.default_eq_zero]
  (Ideal.quotientEquivAlg (Ideal.span {(X 0 - C φ : MvPolynomial (Fin 1) A)})
    (Ideal.span {Polynomial.X - Polynomial.C φ}) e
      (by rw [Ideal.map_span, Set.image_singleton]; exact congrArg _ (congrArg _ he.symm))).trans
    (Polynomial.quotientSpanXSubCAlgEquiv φ)

theorem formallyUnramified_essFiniteType_quotient {A P E : Type*} [CommRing A] [CommRing P]
    [CommRing E] [Algebra A P] [Algebra A E] [Algebra P E] [IsScalarTower A P E]
    [Algebra.FormallyUnramified P E] [Algebra.FiniteType P E] [Algebra.FiniteType A P]
    (p₀ : P) (e : (P ⧸ Ideal.span {p₀}) ≃ₐ[A] A) :
    Algebra.FormallyUnramified A (E ⧸ Ideal.span {algebraMap P E p₀}) ∧
      Algebra.EssFiniteType A (E ⧸ Ideal.span {algebraMap P E p₀}) := by

  let ψ : (P ⧸ Ideal.span {p₀}) →ₐ[A] E ⧸ Ideal.span {algebraMap P E p₀} :=
    Ideal.Quotient.liftₐ (Ideal.span {p₀})
      ((Ideal.Quotient.mkₐ A (Ideal.span {algebraMap P E p₀})).comp
        (IsScalarTower.toAlgHom A P E)) (by
      intro a ha
      obtain ⟨b, rfl⟩ := Ideal.mem_span_singleton'.mp ha
      change Ideal.Quotient.mk _ (algebraMap P E (b * p₀)) = 0
      rw [Ideal.Quotient.eq_zero_iff_mem, map_mul]
      exact Ideal.mul_mem_left (Ideal.span {algebraMap P E p₀}) (algebraMap P E b)
        (Ideal.mem_span_singleton_self (algebraMap P E p₀)))
  letI : Algebra (P ⧸ Ideal.span {p₀}) (E ⧸ Ideal.span {algebraMap P E p₀}) :=
    ψ.toRingHom.toAlgebra
  haveI : IsScalarTower A (P ⧸ Ideal.span {p₀}) (E ⧸ Ideal.span {algebraMap P E p₀}) :=
    IsScalarTower.of_algebraMap_eq' (ψ.comp_algebraMap (R := A)).symm
  haveI : IsScalarTower P (P ⧸ Ideal.span {p₀}) (E ⧸ Ideal.span {algebraMap P E p₀}) :=
    IsScalarTower.of_algebraMap_eq fun p => by
      change Ideal.Quotient.mk _ (algebraMap P E p) = ψ (Ideal.Quotient.mk _ p)
      simp [ψ]

  haveI : Algebra.FormallyUnramified (P ⧸ Ideal.span {p₀})
      (E ⧸ Ideal.span {algebraMap P E p₀}) :=
    Algebra.FormallyUnramified.of_restrictScalars P _ _
  haveI : Algebra.FormallyUnramified A (P ⧸ Ideal.span {p₀}) :=
    Algebra.FormallyUnramified.of_equiv e.symm
  refine ⟨Algebra.FormallyUnramified.comp A (P ⧸ Ideal.span {p₀}) _, ?_⟩

  haveI : Algebra.FiniteType A E := Algebra.FiniteType.trans (S := P) inferInstance inferInstance
  infer_instance

end RetractionKernel

end Engine

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace nonZeroDivisors

noncomputable section

namespace GraphLocalEquation

theorem subsingleton_sections_bot (T : Scheme.{u}) {V : T.Opens} (hV : V = ⊥) :
    Subsingleton Γ(T, V) :=
  CommRingCat.subsingleton_of_isTerminal (T.sheaf.isTerminalOfEqEmpty hV)

end GraphLocalEquation

open GraphLocalEquation in

theorem section_local_equation {X T : Scheme.{u}} (p : X ⟶ T) [IsSeparated p]
    [SmoothOfRelativeDimension 1 p] (σ₀ : T ⟶ X) (hσ₀ : σ₀ ≫ p = 𝟙 T) (x : ↥X) :
    ∃ (U : X.affineOpens) (u : Γ(X, U)), x ∈ X.basicOpen u ∧
      ∃ g ∈ nonZeroDivisors Γ(X, X.affineBasicOpen u),
        σ₀.ker.ideal (X.affineBasicOpen u) = Ideal.span {g} := by
  let G := σ₀

  haveI : IsClosedImmersion (G ≫ p) := by
    rw [hσ₀]; infer_instance
  haveI : IsClosedImmersion G := IsClosedImmersion.of_comp G p
  change ∃ (U : X.affineOpens) (u : Γ(X, U)), x ∈ X.basicOpen u ∧
    ∃ g ∈ nonZeroDivisors Γ(X, X.affineBasicOpen u), G.ker.ideal (X.affineBasicOpen u) = Ideal.span {g}
  by_cases hx : x ∈ Set.range G.base
  ·
    obtain ⟨t₁, rfl⟩ := hx
    let q := p
    have hqG : ∀ y, q.base (G.base y) = y := fun y => by
      have := congrArg (fun k => k.base y) hσ₀
      simpa using this
    haveI : Smooth q := SmoothOfRelativeDimension.smooth (n := 1) (f := q)

    obtain ⟨W₁, hW₁, U₁, hU₁, hxU₁, e₁, hstd⟩ :=
      SmoothOfRelativeDimension.exists_isStandardSmoothOfRelativeDimension
        (n := 1) (f := q) (G.base t₁)
    obtain ⟨g₁, hg₁C, hg₁⟩ := hstd.exists_etale_mvPolynomial

    have ht₁W₁ : t₁ ∈ W₁ := by simpa [hqG] using (e₁ hxU₁ : q.base (G.base t₁) ∈ W₁)
    obtain ⟨b, hbW, ht₁b⟩ :=
      hW₁.exists_basicOpen_le ⟨t₁, (show t₁ ∈ G ⁻¹ᵁ U₁ from hxU₁)⟩ ht₁W₁

    let ρ₁ := (q.appLE W₁ U₁ e₁).hom
    have hU₂eq : X.basicOpen (ρ₁ b) = U₁ ⊓ q ⁻¹ᵁ T.basicOpen b :=
      Scheme.basicOpen_appLE q U₁ W₁ e₁ b
    have hU₂ : IsAffineOpen (X.basicOpen (ρ₁ b)) := hU₁.basicOpen _
    have hxU₂ : G.base t₁ ∈ X.basicOpen (ρ₁ b) := by
      rw [hU₂eq]
      exact ⟨hxU₁, show q.base (G.base t₁) ∈ T.basicOpen b by rwa [hqG]⟩
    have hGU₂ : G ⁻¹ᵁ X.basicOpen (ρ₁ b) = T.basicOpen b := by
      rw [hU₂eq]
      apply le_antisymm
      · intro y hy
        have : q.base (G.base y) ∈ T.basicOpen b := hy.2
        rwa [hqG] at this
      · intro y hy
        exact ⟨hbW hy, show q.base (G.base y) ∈ T.basicOpen b by rwa [hqG]⟩
    have hsat : X.basicOpen (ρ₁ b) ≤
        q ⁻¹ᵁ (G ⁻¹ᵁ X.basicOpen (ρ₁ b)) := by
      rw [hGU₂]
      intro z hz
      rw [hU₂eq] at hz
      exact hz.2
    have hGU₂aff : IsAffineOpen (G ⁻¹ᵁ X.basicOpen (ρ₁ b)) :=
      hGU₂ ▸ hW₁.basicOpen b
    have hU₂U₁ : X.basicOpen (ρ₁ b) ≤ U₁ := X.basicOpen_le _
    have hsat' : X.basicOpen (ρ₁ b) ≤ q ⁻¹ᵁ T.basicOpen b := by
      rw [hU₂eq]; exact inf_le_right
    have hbW₁ : T.basicOpen b ≤ W₁ := T.basicOpen_le b
    set U₂ := X.basicOpen (ρ₁ b) with hU₂def

    haveI hlocE := hU₁.isLocalization_basicOpen (ρ₁ b)
    haveI hlocA := hW₁.isLocalization_basicOpen b
    let ρ : Γ(T, T.basicOpen b) →+* Γ(X, U₂) := (q.appLE (T.basicOpen b) U₂ hsat').hom
    let σ : Γ(X, U₂) →+* Γ(T, T.basicOpen b) :=
      (G.app U₂ ≫ T.presheaf.map (eqToHom hGU₂.symm).op).hom
    have hσρ : ∀ a, σ (ρ a) = a := by
      have hmap : ∀ i : (Opposite.op (T.basicOpen b) : (T.Opens)ᵒᵖ) ⟶ Opposite.op (T.basicOpen b),
          T.presheaf.map i = 𝟙 _ := fun i => by
        rw [Subsingleton.elim i (𝟙 _), T.presheaf.map_id]
      have hcomp : q.appLE (T.basicOpen b) U₂ hsat' ≫ G.app U₂ ≫
          T.presheaf.map (eqToHom hGU₂.symm).op = 𝟙 _ := by
        rw [Scheme.Hom.app_eq_appLE, Scheme.Hom.appLE_comp_appLE_assoc, Scheme.Hom.appLE,
          Scheme.Hom.congr_app hσ₀,
          Scheme.Hom.id_app]
        simp only [Category.assoc, ← Functor.map_comp]
        exact hmap _
      intro a
      simpa [ρ, σ] using congr(($hcomp).hom a)
    letI : Algebra Γ(T, T.basicOpen b) Γ(X, U₂) := ρ.toAlgebra
    let σₐ : Γ(X, U₂) →ₐ[Γ(T, T.basicOpen b)] Γ(T, T.basicOpen b) :=
      { σ with commutes' := hσρ }
    have hker : G.ker.ideal ⟨U₂, hU₂⟩ = RingHom.ker σₐ := by
      rw [Scheme.Hom.ker_apply]
      ext s
      simp only [RingHom.mem_ker]
      change (G.app U₂).hom s = 0 ↔ σ s = 0
      simp only [σ, CommRingCat.hom_comp, RingHom.comp_apply]
      rw [map_eq_zero_iff _ (ConcreteCategory.bijective_of_isIso
        (T.presheaf.map (eqToHom hGU₂.symm).op)).1]

    letI := g₁.toAlgebra
    haveI : Algebra.Etale (MvPolynomial (Fin 1) Γ(T, W₁)) Γ(X, U₁) := hg₁
    let res : Γ(X, U₁) →+* Γ(X, U₂) := algebraMap _ _
    let ψ : MvPolynomial (Fin 1) Γ(T, T.basicOpen b) →+* Γ(X, U₂) :=
      MvPolynomial.eval₂Hom ρ (fun _ => res (g₁ (MvPolynomial.X 0)))
    letI : Algebra (MvPolynomial (Fin 1) Γ(T, T.basicOpen b)) Γ(X, U₂) := ψ.toAlgebra
    haveI : IsScalarTower Γ(T, T.basicOpen b) (MvPolynomial (Fin 1) Γ(T, T.basicOpen b))
        Γ(X, U₂) :=
      IsScalarTower.of_algebraMap_eq fun a => (MvPolynomial.eval₂Hom_C ρ _ a).symm

    letI := MvPolynomial.algebraMvPolynomial (σ := Fin 1) (R := Γ(T, W₁)) (S := Γ(T, T.basicOpen b))
    letI : Algebra (MvPolynomial (Fin 1) Γ(T, W₁)) Γ(X, U₂) := (res.comp g₁).toAlgebra
    haveI : IsScalarTower (MvPolynomial (Fin 1) Γ(T, W₁)) Γ(X, U₁)
        Γ(X, U₂) := IsScalarTower.of_algebraMap_eq fun _ => rfl
    haveI : IsScalarTower (MvPolynomial (Fin 1) Γ(T, W₁))
        (MvPolynomial (Fin 1) Γ(T, T.basicOpen b)) Γ(X, U₂) := by
      refine IsScalarTower.of_algebraMap_eq' (MvPolynomial.ringHom_ext (fun a => ?_) (fun i => ?_)).symm
      · change ψ (MvPolynomial.map (algebraMap _ _) (MvPolynomial.C a)) = res (g₁ (MvPolynomial.C a))
        rw [MvPolynomial.map_C, MvPolynomial.eval₂Hom_C, ← RingHom.comp_apply g₁, hg₁C]
        change (T.presheaf.map (homOfLE hbW₁).op ≫ q.appLE (T.basicOpen b) U₂ hsat').hom a =
          (q.appLE W₁ U₁ e₁ ≫ X.presheaf.map (homOfLE hU₂U₁).op).hom a
        rw [Scheme.Hom.map_appLE, Scheme.Hom.appLE_map]
      · change ψ (MvPolynomial.map (algebraMap _ _) (MvPolynomial.X i)) = res (g₁ (MvPolynomial.X i))
        rw [MvPolynomial.map_X, MvPolynomial.eval₂Hom_X', Fin.fin_one_eq_zero i]
    haveI : Algebra.FormallyUnramified Γ(X, U₁) Γ(X, U₂) :=
      Algebra.FormallyUnramified.of_isLocalization (M := .powers (ρ₁ b))
    haveI : Algebra.FormallyUnramified (MvPolynomial (Fin 1) Γ(T, W₁)) Γ(X, U₂) :=
      Algebra.FormallyUnramified.comp _ Γ(X, U₁) _
    haveI : Algebra.FormallyUnramified (MvPolynomial (Fin 1) Γ(T, T.basicOpen b))
        Γ(X, U₂) :=
      Algebra.FormallyUnramified.of_restrictScalars (MvPolynomial (Fin 1) Γ(T, W₁)) _ _

    haveI : Algebra.FiniteType Γ(T, T.basicOpen b) Γ(X, U₂) :=
      HasRingHomProperty.appLE (P := @LocallyOfFiniteType) q inferInstance
        ⟨T.basicOpen b, hW₁.basicOpen b⟩ ⟨U₂, hU₂⟩ hsat'
    haveI : Algebra.FiniteType (MvPolynomial (Fin 1) Γ(T, T.basicOpen b)) Γ(X, U₂) :=
      Algebra.FiniteType.of_restrictScalars_finiteType Γ(T, T.basicOpen b) _ _

    haveI : Algebra.Smooth (MvPolynomial (Fin 1) Γ(T, W₁)) Γ(X, U₁) :=
      ⟨inferInstance, inferInstance⟩
    haveI : Module.Flat Γ(X, U₁) Γ(X, U₂) :=
      IsLocalization.flat _ (.powers (ρ₁ b))
    haveI : Module.Flat (MvPolynomial (Fin 1) Γ(T, W₁)) Γ(X, U₂) :=
      Module.Flat.trans _ Γ(X, U₁) _
    haveI : Algebra.FormallyUnramified (MvPolynomial (Fin 1) Γ(T, W₁))
        (MvPolynomial (Fin 1) Γ(T, T.basicOpen b)) :=
      Algebra.FormallyUnramified.of_isLocalization (M := (Submonoid.powers b).map MvPolynomial.C)
    haveI : Algebra.EssFiniteType (MvPolynomial (Fin 1) Γ(T, W₁))
        (MvPolynomial (Fin 1) Γ(T, T.basicOpen b)) :=
      Algebra.EssFiniteType.of_isLocalization _ ((Submonoid.powers b).map MvPolynomial.C)
    haveI : Module.Flat (MvPolynomial (Fin 1) Γ(T, T.basicOpen b)) Γ(X, U₂) :=
      Algebra.FormallyUnramified.flat_of_restrictScalars (MvPolynomial (Fin 1) Γ(T, W₁)) _ _

    let φ : Γ(T, T.basicOpen b) := σₐ (res (g₁ (MvPolynomial.X 0)))
    let h : Γ(X, U₂) := algebraMap (MvPolynomial (Fin 1) Γ(T, T.basicOpen b)) _
      (MvPolynomial.X 0 - MvPolynomial.C φ)
    have hσρ' : ∀ a, σₐ (ρ a) = a := hσρ
    have hh : σₐ h = 0 := by
      simp [h, φ, RingHom.algebraMap_toAlgebra, ψ, hσρ']
    have hnzd : h ∈ nonZeroDivisors Γ(X, U₂) :=
      RetractionKernel.algebraMap_X_sub_C_mem_nonZeroDivisors φ
    obtain ⟨hfu, hess⟩ := RetractionKernel.formallyUnramified_essFiniteType_quotient
      (A := Γ(T, T.basicOpen b)) (E := Γ(X, U₂))
      (MvPolynomial.X 0 - MvPolynomial.C φ) (RetractionKernel.quotientXSubCAlgEquiv _ φ)

    let 𝔭 := hU₂.primeIdealOf ⟨G.base t₁, hxU₂⟩
    have h𝔭x : hU₂.fromSpec.base 𝔭 = G.base t₁ := hU₂.fromSpec_primeIdealOf ⟨G.base t₁, hxU₂⟩
    have hmem : ∀ s : Γ(X, U₂),
        G.base t₁ ∈ X.basicOpen s ↔ s ∉ 𝔭.asIdeal := fun s => by
      rw [← PrimeSpectrum.mem_basicOpen, ← h𝔭x, ← hU₂.fromSpec_preimage_basicOpen s]
      rfl
    have h𝔭 : RingHom.ker σₐ ≤ 𝔭.asIdeal := fun s hs => by
      by_contra hs'
      have hx' : t₁ ∈ G ⁻¹ᵁ X.basicOpen s := (hmem s).mpr hs'
      have h0 : (G.app U₂).hom s = 0 := by
        have : s ∈ G.ker.ideal ⟨U₂, hU₂⟩ := hker ▸ hs
        rwa [Scheme.Hom.ker_apply] at this
      rw [Scheme.preimage_basicOpen, h0, Scheme.basicOpen_zero] at hx'
      exact hx'

    haveI := hfu
    haveI := hess
    obtain ⟨u, hu𝔭, hloc⟩ := RetractionKernel.exists_ker_map_eq_span σₐ h hh 𝔭.asIdeal h𝔭
    haveI := hU₂.isLocalization_basicOpen u
    refine ⟨⟨U₂, hU₂⟩, u, (hmem u).mpr hu𝔭, ?_⟩
    show ∃ g ∈ nonZeroDivisors Γ(X, X.basicOpen u),
      G.ker.ideal ⟨X.basicOpen u, hU₂.basicOpen u⟩ = Ideal.span {g}
    refine ⟨algebraMap _ _ h, RetractionKernel.algebraMap_mem_nonZeroDivisors (.powers u) _ hnzd, ?_⟩
    have hmap := G.ker.map_ideal_basicOpen ⟨U₂, hU₂⟩ u
    change _ = G.ker.ideal ⟨X.basicOpen u, hU₂.basicOpen u⟩ at hmap
    rw [← hmap, hker]
    exact hloc _
  ·
    obtain ⟨_, ⟨U, hU, rfl⟩, hxU, hUc⟩ :=
      X.isBasis_affineOpens.exists_subset_of_mem_open
        (show x ∈ (Set.range G.base)ᶜ from hx) G.isClosedEmbedding.isClosed_range.isOpen_compl
    refine ⟨⟨U, hU⟩, 1, by simpa [Scheme.basicOpen_one] using hxU, 1, one_mem _, ?_⟩
    have hbot : G ⁻¹ᵁ (X.affineBasicOpen (1 : Γ(X, (⟨U, hU⟩ : X.affineOpens))) : X.Opens) = ⊥ :=
      eq_bot_iff.mpr fun y hy => (hUc (X.basicOpen_le (1 : Γ(X, U)) hy)) ⟨y, rfl⟩
    haveI := subsingleton_sections_bot T hbot
    rw [Ideal.span_singleton_one, Scheme.Hom.ker_apply, eq_top_iff]
    exact fun s _ => RingHom.mem_ker.mpr (Subsingleton.elim _ _)

theorem solution {X T : Scheme.{u}} {p : X ⟶ T} [IsSeparated p] [SmoothOfRelativeDimension 1 p]
    (σ : T ⟶ X) (hσ : σ ≫ p = 𝟙 T) : σ.ker.IsInvertible :=
  fun x => section_local_equation p σ hσ x

end
