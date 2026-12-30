module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.ModuleCat.Localization
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.GroupTheory.PushoutI
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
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
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Nucleus
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.Compactum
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
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_NeronModelInfra_WeakNeronModel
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
namespace P2MW.S_NeronModelInfra_le_sq_of_linearIndependent_tmul_D_of_forall_indexOne

set_option autoImplicit false

open TensorProduct KaehlerDifferential NeronModelInfra

universe u

theorem solution
    {R : Type u} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (π : R) (hπ : IsLocalRing.maximalIdeal R = Ideal.span {π})
    {C A : Type u} [CommRing C] [CommRing A] [Algebra R C] [Algebra R A] [Algebra C A] [IsScalarTower R C A]
    (hsurj : Function.Surjective (algebraMap C A))
    {n : ℕ} (z : Fin n → C)
    (hIJ : RingHom.ker (algebraMap C A) ≤ Ideal.span (insert (algebraMap R C π) (Set.range z)))
    (hlin : LinearIndependent (C ⧸ Ideal.span (insert (algebraMap R C π) (Set.range z)))
      fun j : Fin n => (1 : C ⧸ Ideal.span (insert (algebraMap R C π) (Set.range z))) ⊗ₜ[C]
        D R A (algebraMap C A (z j)))
    (hN : ∀ g : C,
      (∀ (R'' : Type u) [CommRing R''] [IsDomain R''] [IsDiscreteValuationRing R''] [Algebra R R'']
        [IsLocalHom (algebraMap R R'')], IsIndexOneExtension R R'' →
        ∀ c : C →ₐ[R] R'', RingHom.ker (algebraMap C A) ≤ RingHom.ker c.toRingHom →
          Ideal.span (insert (algebraMap R C π) (Set.range z)) ≤ (IsLocalRing.maximalIdeal R'').comap c →
          g ∈ (IsLocalRing.maximalIdeal R'').comap c) →
      g ∈ Ideal.span (insert (algebraMap R C π) (Set.range z))) :
    RingHom.ker (algebraMap C A) ≤ Ideal.span (insert (algebraMap R C π) (Set.range z)) ^ 2 := by
  classical
  set π' : C := algebraMap R C π with hπ'
  set J : Ideal C := Ideal.span (insert π' (Set.range z)) with hJ
  have hπJ : π' ∈ J := Ideal.subset_span (Set.mem_insert _ _)
  have hzJ : ∀ j, z j ∈ J := fun j => Ideal.subset_span (Set.mem_insert_of_mem _ ⟨j, rfl⟩)
  intro f hf

  have hfJ : f ∈ J := hIJ hf
  rw [hJ, Ideal.mem_span_insert] at hfJ
  obtain ⟨g, h, hh, hfgh⟩ := hfJ
  obtain ⟨gj, hgj⟩ := (Ideal.mem_span_range_iff_exists_fun).mp hh
  let φ := algebraMap C A
  have hφf : φ f = 0 := hf

  let ι : Ω[A⁄R] →ₗ[C] (C ⧸ J) ⊗[C] Ω[A⁄R] := TensorProduct.mk C (C ⧸ J) Ω[A⁄R] 1
  have hιsmul : ∀ (c : C) (ω : Ω[A⁄R]), ι (φ c • ω) = (Ideal.Quotient.mk J c) • ι ω := by
    intro c ω
    rw [algebraMap_smul, map_smul]
    show c • ((1 : C ⧸ J) ⊗ₜ[C] ω) = (Ideal.Quotient.mk J c) • ((1 : C ⧸ J) ⊗ₜ[C] ω)
    rw [TensorProduct.smul_tmul', TensorProduct.smul_tmul', Algebra.smul_def, mul_one, smul_eq_mul, mul_one]
    rfl
  have hιJ : ∀ (c : C), c ∈ J → ∀ ω : Ω[A⁄R], ι (φ c • ω) = 0 := by
    intro c hc ω
    rw [hιsmul, Ideal.Quotient.eq_zero_iff_mem.mpr hc, zero_smul]
  have hDπ : D R A (φ π') = 0 := by
    show D R A (algebraMap C A (algebraMap R C π)) = 0
    rw [← IsScalarTower.algebraMap_apply R C A π, Derivation.map_algebraMap]
  have hDf : D R A (φ f) = φ π' • D R A (φ g) +
      ∑ j, (φ (gj j) • D R A (φ (z j)) + φ (z j) • D R A (φ (gj j))) := by
    rw [hfgh, ← hgj, map_add, map_mul, map_sum, map_add, Derivation.leibniz, hDπ, smul_zero, zero_add, map_sum]
    congr 1
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [map_mul, Derivation.leibniz]
  have hsum : ∑ j, (Ideal.Quotient.mk J (gj j)) • ι (D R A (φ (z j))) = 0 := by
    have h0 : ι (D R A (φ f)) = 0 := by rw [hφf, map_zero, map_zero]
    rw [hDf, map_add, hιJ π' hπJ, zero_add, map_sum] at h0
    rw [← h0]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [map_add, hιJ (z j) (hzJ j), add_zero, hιsmul]
  have hgjJ : ∀ j, gj j ∈ J := by
    intro j
    have := Fintype.linearIndependent_iff.mp hlin (fun j => Ideal.Quotient.mk J (gj j)) hsum j
    exact Ideal.Quotient.eq_zero_iff_mem.mp this

  have hhJ2 : h ∈ J ^ 2 := by
    rw [← hgj, pow_two]
    exact Ideal.sum_mem _ fun j _ => Ideal.mul_mem_mul (hgjJ j) (hzJ j)

  have hgJ : g ∈ J := by
    refine hN g fun R'' _ _ _ _ _ hR'' c hker hspec => ?_
    have hm : IsLocalRing.maximalIdeal R'' = Ideal.span {algebraMap R R'' π} := by
      rw [← hR''.map_maximalIdeal, hπ, Ideal.map_span, Set.image_singleton]
    have hπ''ne : algebraMap R R'' π ≠ 0 := by
      intro h0
      have : IsLocalRing.maximalIdeal R'' = ⊥ := by rw [hm, h0, Ideal.span_singleton_eq_bot]
      exact IsDiscreteValuationRing.not_isField R'' (IsLocalRing.isField_iff_maximalIdeal_eq.mpr this)

    have hcf : c f = 0 := by
      have : f ∈ RingHom.ker c.toRingHom := hker hf
      exact this
    have hch : c h ∈ IsLocalRing.maximalIdeal R'' ^ 2 := by
      have h1 : J ^ 2 ≤ ((IsLocalRing.maximalIdeal R'').comap c) ^ 2 := Ideal.pow_right_mono hspec 2
      have h2 := (h1.trans (Ideal.le_comap_pow _ 2)) hhJ2
      exact h2
    have hcπ : c π' = algebraMap R R'' π := by rw [hπ']; exact c.commutes π
    rw [Ideal.mem_comap]

    have hrel : algebraMap R R'' π * c g = - c h := by
      have := congrArg c hfgh
      rw [hcf, map_add, map_mul, hcπ] at this
      linear_combination -this
    rw [hm, pow_two, Ideal.span_singleton_mul_span_singleton] at hch
    rw [hm, Ideal.mem_span_singleton]
    have : algebraMap R R'' π * algebraMap R R'' π ∣ algebraMap R R'' π * c g := by
      rw [hrel]; exact (Ideal.mem_span_singleton.mp hch).neg_right
    exact (mul_dvd_mul_iff_left hπ''ne).mp this

  rw [hfgh, pow_two]
  exact Ideal.add_mem _ (Ideal.mul_mem_mul hgJ hπJ) (pow_two J ▸ hhJ2)
