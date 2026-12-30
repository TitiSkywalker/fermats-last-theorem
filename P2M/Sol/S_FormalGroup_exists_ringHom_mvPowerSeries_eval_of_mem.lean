module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Field.Instances
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.CategoryTheory.Galois.Topology
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Bordism
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Topology.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.Topology
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Spectrum.Maximal.Topology
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.Ordinal.Topology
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
import Mathlib.Topology.Algebra.Constructions.DomMulAct
import Mathlib.Topology.Algebra.Group.Matrix
import Mathlib.Topology.Algebra.Localization
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Convenient.Category
import Mathlib.Topology.Convenient.HomSpace
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.Filter
import Mathlib.Topology.Instances.Shrink
import Mathlib.Topology.Instances.TrivSqZeroExt
import Mathlib.Topology.Instances.ZMod
import Mathlib.Topology.List
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.MetricSpace.Snowflaking
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Category.FrameAdjunction
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.WithTop
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.Sheaves.EtaleSpace
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.UniformSpace.Uniformizable
import Mathlib.Topology.VectorBundle.ContinuousAlternatingMap
import Mathlib.Topology.VectorBundle.Hom
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_PointTransport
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
namespace P2MW.S_FormalGroup_exists_ringHom_mvPowerSeries_eval_of_mem

set_option autoImplicit false

universe u

open FormalGroup

namespace AE2Aux

open scoped PowerSeries.WithPiTopology MvPowerSeries.WithPiTopology

attribute [local instance] DiscreteTopology.instContinuousSMul

section
variable {A R₀ S : Type*} [CommRing A] [UniformSpace A] [DiscreteUniformity A]
  [CommRing R₀] [UniformSpace R₀] [DiscreteUniformity R₀]
  [CommRing S] [UniformSpace S] [IsUniformAddGroup S] [IsTopologicalRing S] [IsLinearTopology S S] [T2Space S] [CompleteSpace S]

theorem eval₂_map {σ : Type*} (g : R₀ →+* S) (f : A →+* R₀) (a : σ → S) (ha : MvPowerSeries.HasEval a)
    (F : MvPowerSeries σ A) :
    MvPowerSeries.eval₂ g a (MvPowerSeries.map f F) = MvPowerSeries.eval₂ (g.comp f) a F := by
  have hg : Continuous g := continuous_of_discreteTopology
  have hgf : Continuous (g.comp f) := continuous_of_discreteTopology
  have h1 := MvPowerSeries.hasSum_eval₂ hg ha (MvPowerSeries.map f F)
  have h2 := MvPowerSeries.hasSum_eval₂ hgf ha F
  simp only [RingHom.comp_apply] at h1 h2
  exact h1.unique h2

theorem eval₂_map₁ (g : R₀ →+* S) (f : A →+* R₀) (b : S) (hb : PowerSeries.HasEval b) (p : PowerSeries A) :
    PowerSeries.eval₂ g b (PowerSeries.map f p) = PowerSeries.eval₂ (g.comp f) b p := by
  have hg : Continuous g := continuous_of_discreteTopology
  have hgf : Continuous (g.comp f) := continuous_of_discreteTopology
  have h1 := PowerSeries.hasSum_eval₂ hg hb (PowerSeries.map f p)
  have h2 := PowerSeries.hasSum_eval₂ hgf hb p
  simp only [PowerSeries.coeff_map] at h1 h2
  exact h1.unique h2

theorem eval₂_subst_X {σ : Type*} [Algebra A S] (a : σ → S) (ha : MvPowerSeries.HasEval a) (p : PowerSeries A) (i : σ) :
    MvPowerSeries.eval₂ (algebraMap A S) a (PowerSeries.subst (MvPowerSeries.X i : MvPowerSeries σ A) p) =
      PowerSeries.eval₂ (algebraMap A S) (a i) p := by
  have hX : PowerSeries.HasSubst (MvPowerSeries.X i : MvPowerSeries σ A) :=
    PowerSeries.HasSubst.of_constantCoeff_zero (MvPowerSeries.constantCoeff_X i)
  have e1 : MvPowerSeries.eval₂ (algebraMap A S) a (PowerSeries.subst (MvPowerSeries.X i : MvPowerSeries σ A) p) =
      ((MvPowerSeries.aeval ha).comp (PowerSeries.substAlgHom hX)) p := by
    rw [AlgHom.comp_apply, PowerSeries.coe_substAlgHom hX, MvPowerSeries.coe_aeval ha]
  rw [e1, PowerSeries.substAlgHom_eq_aeval hX, PowerSeries.comp_aeval _ (MvPowerSeries.continuous_aeval ha),
    PowerSeries.coe_aeval]
  congr 1
  show (MvPowerSeries.aeval ha) (MvPowerSeries.X i) = a i
  rw [MvPowerSeries.coe_aeval ha, MvPowerSeries.eval₂_X]

end

end AE2Aux

theorem solution
    {A T : Type u} [CommRing A] [CommRing T] (f : A →+* T) (I : Ideal T) [IsAdicComplete I T]
    (ζ₀ ζ₁ : T) (h₀ : ζ₀ ∈ I) (h₁ : ζ₁ ∈ I) :
    ∃ e : MvPowerSeries (Fin 2) A →+* T,
      (∀ a : A, e (MvPowerSeries.C a) = f a) ∧ e (MvPowerSeries.X 0) = ζ₀ ∧ e (MvPowerSeries.X 1) = ζ₁ ∧
      (∀ (F : FormalGroup A) (G : FormalGroup T), F.IsBaseChange f G →
        (letI : WithIdeal T := ⟨I⟩; G.eval ζ₀ ζ₁) = e F.toPowerSeries) ∧
      (∀ (p : PowerSeries A) (i : Fin 2),
        e (PowerSeries.subst (MvPowerSeries.X i : MvPowerSeries (Fin 2) A) p) =
          (letI : WithIdeal T := ⟨I⟩; FormalGroup.evalSeries (PowerSeries.map f p) (if i = 0 then ζ₀ else ζ₁))) ∧
      (∀ (n : ℕ) (F : MvPowerSeries (Fin 2) A), (∀ d : Fin 2 →₀ ℕ, d 0 + d 1 < n → MvPowerSeries.coeff d F = 0) →
        e F ∈ I ^ n) := by
  classical
  letI wI : WithIdeal T := ⟨I⟩
  letI uA : UniformSpace A := ⊥
  haveI hdA : DiscreteUniformity A := ⟨rfl⟩
  have hI : IsAdic I := rfl
  obtain ⟨hcs, ht2⟩ := hI.isAdicComplete_iff.mp (inferInstance : IsAdicComplete I T)
  let a : Fin 2 → T := ![ζ₀, ζ₁]
  have hamem : ∀ s, a s ∈ I := fun s => by fin_cases s <;> simp [a, h₀, h₁]
  have ha : MvPowerSeries.HasEval a :=
    ⟨fun s => WithIdeal.isTopologicallyNilpotent_of_mem (hamem s), by
      rw [Filter.cofinite_eq_bot]; exact Filter.tendsto_bot⟩
  have hf : Continuous f := continuous_of_discreteTopology
  have hid : (algebraMap T T).comp f = f := RingHom.ext fun _ => rfl
  refine ⟨MvPowerSeries.eval₂Hom hf ha, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro c; rw [MvPowerSeries.coe_eval₂Hom, MvPowerSeries.eval₂_C]
  · rw [MvPowerSeries.coe_eval₂Hom, MvPowerSeries.eval₂_X]; rfl
  · rw [MvPowerSeries.coe_eval₂Hom, MvPowerSeries.eval₂_X]; rfl
  ·
    intro F G hbc
    rw [MvPowerSeries.coe_eval₂Hom]
    unfold FormalGroup.eval
    rw [show G.toPowerSeries = MvPowerSeries.map f F.toPowerSeries from hbc]
    have key := @AE2Aux.eval₂_map A T T _ uA hdA _ ⊥ inferInstance _ _ _ _ _ ht2 hcs (Fin 2)
      (algebraMap T T) f a ha F.toPowerSeries
    rw [hid] at key
    exact key
  ·
    intro p i
    rw [MvPowerSeries.coe_eval₂Hom]
    letI : Algebra A T := f.toAlgebra
    have hfa : algebraMap A T = f := rfl
    have h1 := @AE2Aux.eval₂_subst_X A T _ uA hdA _ _ _ _ _ ht2 hcs (Fin 2) _ a ha p i
    rw [hfa] at h1
    rw [h1]
    unfold FormalGroup.evalSeries
    have hb : PowerSeries.HasEval (if i = 0 then ζ₀ else ζ₁) :=
      (PowerSeries.hasEval_def _).mpr (WithIdeal.isTopologicallyNilpotent_of_mem (by split_ifs <;> assumption))
    have key := @AE2Aux.eval₂_map₁ A T T _ uA hdA _ ⊥ inferInstance _ _ _ _ _ ht2 hcs (algebraMap T T) f _ hb p
    rw [hid] at key
    rw [key]
    congr 1
    fin_cases i <;> rfl
  ·
    intro n F hF
    rw [MvPowerSeries.coe_eval₂Hom]
    have hsum := MvPowerSeries.hasSum_eval₂ hf ha F
    have hopen : IsOpen ((I ^ n : Ideal T) : Set T) := (isAdic_iff.mp hI).1 n
    have hcl : IsClosed ((I ^ n : Ideal T) : Set T) := AddSubgroup.isClosed_of_isOpen (I ^ n).toAddSubgroup hopen
    refine hcl.mem_of_tendsto hsum (Filter.Eventually.of_forall fun s => ?_)
    refine Ideal.sum_mem _ fun d _ => ?_
    by_cases hd : d 0 + d 1 < n
    · rw [hF d hd, map_zero, zero_mul]; exact Ideal.zero_mem _
    · push Not at hd
      refine Ideal.mul_mem_left _ _ ?_
      rw [Finsupp.prod_fintype _ _ (fun i => pow_zero (a i)), Fin.prod_univ_two]
      have hm : a 0 ^ d 0 * a 1 ^ d 1 ∈ I ^ (d 0 + d 1) := by
        rw [pow_add]; exact Ideal.mul_mem_mul (Ideal.pow_mem_pow (hamem 0) _) (Ideal.pow_mem_pow (hamem 1) _)
      exact Ideal.pow_le_pow_right hd hm
