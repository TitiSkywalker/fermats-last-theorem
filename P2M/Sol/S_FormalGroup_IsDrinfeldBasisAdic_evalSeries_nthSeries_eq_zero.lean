module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.Additive
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.Instances
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.IsPerfect
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.AdicCompletion.Topology
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.UniformSpace.Uniformizable
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
import Definitions.Def_FormalGroup_PointTransport
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_MvFormalGroup_OfFormalGroupV2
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
namespace P2MW.S_FormalGroup_IsDrinfeldBasisAdic_evalSeries_nthSeries_eq_zero

set_option autoImplicit false

open FormalGroup IsLocalRing

namespace DW2T1

open MvPowerSeries Filter Topology

theorem subst_pair_zero_right {T : Type*} [CommRing T] (F : FormalGroup T) {τ : Type*}
    (A : MvPowerSeries τ T) (hA : MvPowerSeries.constantCoeff A = 0) :
    MvPowerSeries.subst ![A, 0] F.toPowerSeries = A := by
  have hfam : MvPowerSeries.HasSubst
      (Sum.elim (fun _ : Fin 1 => A) (fun _ : Fin 1 => (0 : MvPowerSeries τ T))) :=
    MvPowerSeries.hasSubst_of_constantCoeff_zero (fun s => by rcases s with _ | _ <;> simp [hA])
  have h := MvFormalGroup.subst_elim_zero_right (MvFormalGroup.ofFormalGroup F)
    (a := fun _ : Fin 1 => A) (fun _ => hA) 0
  rw [show (MvFormalGroup.ofFormalGroup F).toPowerSeries 0 =
        MvPowerSeries.rename MvFormalGroup.e2 F.toPowerSeries from rfl,
    MvFormalGroup.subst_rename _ hfam] at h
  have hv : (fun s : Fin 2 => Sum.elim (fun _ : Fin 1 => A) (fun _ : Fin 1 => (0 : MvPowerSeries τ T))
      (MvFormalGroup.e2 s)) = ![A, 0] := by
    funext s; fin_cases s <;> simp
  rw [hv] at h
  exact h

theorem subst_pair_zero_left {T : Type*} [CommRing T] (F : FormalGroup T) {τ : Type*}
    (A : MvPowerSeries τ T) (hA : MvPowerSeries.constantCoeff A = 0) :
    MvPowerSeries.subst ![0, A] F.toPowerSeries = A := by
  have hfam : MvPowerSeries.HasSubst
      (Sum.elim (fun _ : Fin 1 => (0 : MvPowerSeries τ T)) (fun _ : Fin 1 => A)) :=
    MvPowerSeries.hasSubst_of_constantCoeff_zero (fun s => by rcases s with _ | _ <;> simp [hA])
  have h := MvFormalGroup.subst_elim_zero_left (MvFormalGroup.ofFormalGroup F)
    (a := fun _ : Fin 1 => A) (fun _ => hA) 0
  rw [show (MvFormalGroup.ofFormalGroup F).toPowerSeries 0 =
        MvPowerSeries.rename MvFormalGroup.e2 F.toPowerSeries from rfl,
    MvFormalGroup.subst_rename _ hfam] at h
  have hv : (fun s : Fin 2 => Sum.elim (fun _ : Fin 1 => (0 : MvPowerSeries τ T)) (fun _ : Fin 1 => A)
      (MvFormalGroup.e2 s)) = ![0, A] := by
    funext s; fin_cases s <;> simp
  rw [hv] at h
  exact h

theorem eval₂_pair_zero {R₀ : Type*} [CommRing R₀] [UniformSpace R₀] [DiscreteUniformity R₀]
    {A : Type*} [CommRing A] [Algebra R₀ A] (I : Ideal A) [IsAdicComplete I A] (F : FormalGroup R₀)
    (x : A) (hx : x ∈ I) :
    (letI : WithIdeal A := ⟨I⟩; MvPowerSeries.eval₂ (algebraMap R₀ A) ![x, 0] F.toPowerSeries) = x ∧
    (letI : WithIdeal A := ⟨I⟩; MvPowerSeries.eval₂ (algebraMap R₀ A) ![0, x] F.toPowerSeries) = x := by
  letI : WithIdeal A := ⟨I⟩
  have hI : IsAdic I := rfl
  obtain ⟨hcs, ht2⟩ := hI.isAdicComplete_iff.mp (inferInstance : IsAdicComplete I A)
  have hb : MvPowerSeries.HasEval (fun _ : Unit => x) := by
    refine ⟨fun _ => WithIdeal.isTopologicallyNilpotent_of_mem hx, ?_⟩
    rw [Filter.cofinite_eq_bot]; exact tendsto_bot
  have hbX : MvPowerSeries.eval₂ (algebraMap R₀ A) (fun _ : Unit => x) (PowerSeries.X : PowerSeries R₀) = x :=
    MvPowerSeries.eval₂_X _ _ ()
  have hb0 : MvPowerSeries.eval₂ (algebraMap R₀ A) (fun _ : Unit => x) (0 : PowerSeries R₀) = 0 := by
    rw [show (0 : PowerSeries R₀) = MvPowerSeries.C (0 : R₀) from (map_zero _).symm, MvPowerSeries.eval₂_C, map_zero]
  constructor
  · have hX0 : MvPowerSeries.constantCoeff (PowerSeries.X : PowerSeries R₀) = 0 := MvPowerSeries.constantCoeff_X _
    have ha : MvPowerSeries.HasSubst (![PowerSeries.X, 0] : Fin 2 → PowerSeries R₀) :=
      MvPowerSeries.hasSubst_of_constantCoeff_zero (fun s => by
        fin_cases s
        · exact hX0
        · exact map_zero _)
    have key := MvPowerSeries.eval₂_subst (R := R₀) (S := R₀) (T := A) ha hb F.toPowerSeries
    rw [subst_pair_zero_right F (PowerSeries.X : PowerSeries R₀) hX0, hbX] at key
    refine Eq.trans ?_ key.symm
    congr 1
    funext s; fin_cases s
    · simpa using hbX.symm
    · exact hb0.symm
  · have hX0 : MvPowerSeries.constantCoeff (PowerSeries.X : PowerSeries R₀) = 0 := MvPowerSeries.constantCoeff_X _
    have ha : MvPowerSeries.HasSubst (![0, PowerSeries.X] : Fin 2 → PowerSeries R₀) :=
      MvPowerSeries.hasSubst_of_constantCoeff_zero (fun s => by
        fin_cases s
        · exact map_zero _
        · exact hX0)
    have key := MvPowerSeries.eval₂_subst (R := R₀) (S := R₀) (T := A) ha hb F.toPowerSeries
    rw [subst_pair_zero_left F (PowerSeries.X : PowerSeries R₀) hX0, hbX] at key
    refine Eq.trans ?_ key.symm
    congr 1
    funext s; fin_cases s
    · exact hb0.symm
    · exact hbX.symm

theorem exists_evalHom {R₀ : Type*} [CommRing R₀] [UniformSpace R₀] [DiscreteUniformity R₀]
    {A : Type*} [CommRing A] [Algebra R₀ A] (I : Ideal A) [IsAdicComplete I A] (x : A) (hx : x ∈ I) :
    ∃ E : PowerSeries R₀ →+* A,
      (∀ f, (letI : WithIdeal A := ⟨I⟩; PowerSeries.eval₂ (algebraMap R₀ A) x f) = E f) ∧
      E PowerSeries.X = x ∧ ∀ r : R₀, E (PowerSeries.C r) = algebraMap R₀ A r := by
  letI : WithIdeal A := ⟨I⟩
  have hI : IsAdic I := rfl
  obtain ⟨hcs, ht2⟩ := hI.isAdicComplete_iff.mp (inferInstance : IsAdicComplete I A)
  have hφ : Continuous (algebraMap R₀ A) := continuous_of_discreteTopology
  have ha : PowerSeries.HasEval x := (PowerSeries.hasEval_def x).mpr (WithIdeal.isTopologicallyNilpotent_of_mem hx)
  refine ⟨PowerSeries.eval₂Hom hφ ha, fun f => ?_, ?_, fun r => ?_⟩
  · rw [PowerSeries.coe_eval₂Hom hφ ha]
  · rw [PowerSeries.coe_eval₂Hom hφ ha, PowerSeries.eval₂_X]
  · rw [PowerSeries.coe_eval₂Hom hφ ha, PowerSeries.eval₂_C]

end DW2T1

theorem solution
    {T : Type*} [CommRing T] (I : Ideal T) [IsAdicComplete I T] (F : FormalGroup T)
    (q : ℕ) (hq : 2 ≤ q) (x₀ x₁ : T) (hx₀ : x₀ ∈ I) (hx₁ : x₁ ∈ I)
    (hD : F.IsDrinfeldBasisAdic I q x₀ x₁) :
    (letI : WithIdeal T := ⟨I⟩; FormalGroup.evalSeries (F.nthSeries q) x₀) = 0 ∧
    (letI : WithIdeal T := ⟨I⟩; FormalGroup.evalSeries (F.nthSeries q) x₁) = 0 := by
  letI : WithIdeal T := ⟨I⟩
  obtain ⟨u, -, hu⟩ := (FormalGroup.isDrinfeldBasisAdic_iff F I q x₀ x₁).mp hD

  have hunit : ∀ x ∈ I, F.eval x 0 = x ∧ F.eval 0 x = x := fun x hx => by
    have h := @DW2T1.eval₂_pair_zero T _ ⊥ inferInstance T _ _ I _ F x hx
    unfold FormalGroup.eval
    exact h
  have h10 : F.linCombAdic I x₀ x₁ 1 0 = x₀ := by
    unfold FormalGroup.linCombAdic FormalGroup.linComb
    simp only [FormalGroup.evalNSMul_succ, FormalGroup.evalNSMul_zero]
    rw [(hunit x₀ hx₀).2, (hunit x₀ hx₀).1]
  have h01 : F.linCombAdic I x₀ x₁ 0 1 = x₁ := by
    unfold FormalGroup.linCombAdic FormalGroup.linComb
    simp only [FormalGroup.evalNSMul_succ, FormalGroup.evalNSMul_zero]
    rw [(hunit x₁ hx₁).2, (hunit x₁ hx₁).2]
  have main : ∀ (x : T), x ∈ I → ∀ (a b : ℕ), a ∈ Finset.range q → b ∈ Finset.range q →
      F.linCombAdic I x₀ x₁ a b = x → FormalGroup.evalSeries (F.nthSeries q) x = 0 := by
    intro x hx a b ha hb hab
    obtain ⟨E, hE, hEX, hEC⟩ := @DW2T1.exists_evalHom T _ ⊥ inferInstance T _ _ I _ x hx
    have h1 : FormalGroup.evalSeries (F.nthSeries q) x = E (F.nthSeries q) := by
      unfold FormalGroup.evalSeries
      exact hE _
    have h2 : E (F.drinfeldDivisorAdic I q x₀ x₁) = 0 := by
      unfold FormalGroup.drinfeldDivisorAdic FormalGroup.drinfeldDivisor
      rw [map_prod]
      apply Finset.prod_eq_zero ha
      rw [map_prod]
      apply Finset.prod_eq_zero hb
      rw [map_sub, hEX, hEC, Algebra.algebraMap_self, RingHom.id_apply]
      unfold FormalGroup.linCombAdic at hab
      rw [hab, sub_self]
    rw [h1, hu, map_mul, h2, mul_zero]
  have h1q : 1 ∈ Finset.range q := Finset.mem_range.mpr (by omega)
  have h0q : 0 ∈ Finset.range q := Finset.mem_range.mpr (by omega)
  exact ⟨main x₀ hx₀ 1 0 h1q h0q h10, main x₁ hx₁ 0 1 h0q h1q h01⟩
