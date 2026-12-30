module
import Mathlib.Algebra.Category.AlgCat.Limits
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
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Hypergraph.Basic
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.Primrec.Basic
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Sigma.Order
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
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
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Definability
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.SumTwoSquares
import Mathlib.Order.Booleanisation
public import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Interval.Lex
import Mathlib.Order.Shrink
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.PSet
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.Specialization
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_MvFormalGroup_CartierModule
import Definitions.Def_MvFormalGroup_CartierModuleHomothety
import Definitions.Def_MvFormalGroup_CartierModuleWittAction
public import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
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
namespace P2MW.S_MvFormalGroup_WittLaw_coeff_subst_verFam_frobPolyFam_teichFam_of_coeff_eq_ghost

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open MvPowerSeries Filter MvPowerSeries.WithPiTopology

noncomputable section

namespace GWOpsBody

open Classical

variable (p : ℕ) [hp : Fact p.Prime] (R : Type u) [CommRing R]

theorem subst_coe_coe {σ τ : Type*} (g : σ → MvPolynomial τ ℤ) (P : MvPolynomial σ ℤ) :
    subst (fun s => ((MvPolynomial.map (Int.castRingHom R) (g s) : MvPolynomial τ R) :
      MvPowerSeries τ R)) ((MvPolynomial.map (Int.castRingHom R) P : MvPolynomial σ R) :
        MvPowerSeries σ R) =
      ((MvPolynomial.map (Int.castRingHom R) (MvPolynomial.aeval g P) : MvPolynomial τ R) :
        MvPowerSeries τ R) := by
  rw [subst_coe]
  set G : σ → MvPowerSeries τ R := fun s =>
    ((MvPolynomial.map (Int.castRingHom R) (g s) : MvPolynomial τ R) : MvPowerSeries τ R)
  let ψ₁ : MvPolynomial σ ℤ →+* MvPowerSeries τ R :=
    (MvPolynomial.aeval G).toRingHom.comp (MvPolynomial.map (Int.castRingHom R))
  let ψ₂ : MvPolynomial σ ℤ →+* MvPowerSeries τ R :=
    (MvPolynomial.coeToMvPowerSeries.ringHom (σ := τ) (R := R)).comp
      ((MvPolynomial.map (Int.castRingHom R)).comp (MvPolynomial.aeval g).toRingHom)
  have hψ : ψ₁ = ψ₂ := by
    refine MvPolynomial.ringHom_ext (fun r => ?_) (fun s => ?_)
    · have h1 := RingHom.ext_int (ψ₁.comp (MvPolynomial.C : ℤ →+* MvPolynomial σ ℤ))
        (ψ₂.comp (MvPolynomial.C : ℤ →+* MvPolynomial σ ℤ))
      exact RingHom.congr_fun h1 r
    · simp [ψ₁, ψ₂, G]
  exact RingHom.congr_fun hψ P

def wS (N : ℕ) : MvPowerSeries ℕ R :=
  ((MvPolynomial.map (Int.castRingHom R) (wittPolynomial p ℤ N) : MvPolynomial ℕ R) :
    MvPowerSeries ℕ R)

theorem coeff_wS (N : ℕ) (e : ℕ →₀ ℕ) :
    coeff e (wS p R N) = ∑ k ∈ Finset.range (N + 1),
      if e = Finsupp.single k (p ^ (N - k)) then (p : R) ^ k else 0 := by
  rw [wS, map_wittPolynomial, MvPolynomial.coeff_coe, wittPolynomial, MvPolynomial.coeff_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [MvPolynomial.coeff_monomial]
  by_cases h : e = Finsupp.single k (p ^ (N - k))
  · rw [if_pos h.symm, if_pos h]
  · rw [if_neg (fun h' => h h'.symm), if_neg h]

theorem coeff_wS_single (N k n : ℕ) :
    coeff (Finsupp.single k (p ^ n)) (wS p R N) = if k + n = N then (p : R) ^ k else 0 := by
  rw [coeff_wS]
  by_cases hkn : k + n = N
  · rw [if_pos hkn, Finset.sum_eq_single_of_mem k (Finset.mem_range.mpr (by omega))]
    · rw [if_pos]; congr 2; omega
    · intro k' hk' hne
      rw [if_neg]
      intro h
      rcases (Finsupp.single_eq_single_iff _ _ _ _).mp h with ⟨hk, _⟩ | ⟨h0, _⟩
      · exact hne hk.symm
      · exact pow_ne_zero _ hp.out.ne_zero h0
  · rw [if_neg hkn]
    refine Finset.sum_eq_zero fun k' hk' => ?_
    rw [if_neg]
    intro h
    rcases (Finsupp.single_eq_single_iff _ _ _ _).mp h with ⟨hk, hpn⟩ | ⟨h0, _⟩
    · have := Nat.pow_right_injective hp.out.two_le hpn
      have hk'' := Finset.mem_range.mp hk'
      omega
    · exact pow_ne_zero _ hp.out.ne_zero h0

theorem coeff_wS_of_ne (N : ℕ) (e : ℕ →₀ ℕ) (he : ∀ k n : ℕ, e ≠ Finsupp.single k (p ^ n)) :
    coeff e (wS p R N) = 0 := by
  rw [coeff_wS]
  exact Finset.sum_eq_zero fun k _ => if_neg (he k (N - k))

variable {R}

def GM (c : ℕ → R) (M : ℕ) : MvPowerSeries ℕ R := ∑ N ∈ Finset.range M, c N • wS p R N

theorem coeff_GM_single (c : ℕ → R) (k n M : ℕ) (h : k + n < M) :
    coeff (Finsupp.single k (p ^ n)) (GM p c M) = (p : R) ^ k * c (k + n) := by
  rw [GM, map_sum]
  simp only [map_smul, coeff_wS_single, smul_eq_mul]
  rw [Finset.sum_eq_single_of_mem (k + n) (Finset.mem_range.mpr h)]
  · rw [if_pos rfl, mul_comm]
  · intro N _ hN; rw [if_neg (fun h => hN h.symm), mul_zero]

theorem coeff_GM_of_ne (c : ℕ → R) (M : ℕ) (e : ℕ →₀ ℕ)
    (he : ∀ k n : ℕ, e ≠ Finsupp.single k (p ^ n)) : coeff e (GM p c M) = 0 := by
  rw [GM, map_sum]
  refine Finset.sum_eq_zero fun N _ => ?_
  rw [map_smul, coeff_wS_of_ne p R N e he, smul_zero]

def IsGh (c : ℕ → R) (G : MvPowerSeries ℕ R) : Prop :=
  (∀ k n : ℕ, (coeff (Finsupp.single k (p ^ n)) G : R) = (p : R) ^ k * c (k + n)) ∧
  (∀ e : ℕ →₀ ℕ, (∀ k n : ℕ, e ≠ Finsupp.single k (p ^ n)) → (coeff e G : R) = 0)

theorem tendsto_GM_of_isGh {c : ℕ → R} {G : MvPowerSeries ℕ R} (h : IsGh p c G) :
    @Tendsto ℕ (MvPowerSeries ℕ R) (GM p c) atTop
      (@nhds _ (@MvPowerSeries.WithPiTopology.instTopologicalSpace ℕ R ⊥) G) := by
  letI : TopologicalSpace R := ⊥
  rw [tendsto_iff_coeff_tendsto]
  intro e
  by_cases he : ∃ k n : ℕ, e = Finsupp.single k (p ^ n)
  · obtain ⟨k, n, rfl⟩ := he
    refine tendsto_atTop_of_eventually_const (i₀ := k + n + 1) fun M hM => ?_
    rw [coeff_GM_single p c k n M (by omega), h.1]
  · push Not at he
    refine tendsto_atTop_of_eventually_const (i₀ := 0) fun M _ => ?_
    rw [coeff_GM_of_ne p c M e he, h.2 e he]

theorem isGh_of_tendsto_GM {c : ℕ → R} {G : MvPowerSeries ℕ R} (s : ℕ → ℕ)
    (hs : ∀ M, M ≤ s M)
    (h : @Tendsto ℕ (MvPowerSeries ℕ R) (fun M => GM p c (s M)) atTop
      (@nhds _ (@MvPowerSeries.WithPiTopology.instTopologicalSpace ℕ R ⊥) G)) : IsGh p c G := by
  letI : TopologicalSpace R := ⊥
  haveI : DiscreteTopology R := ⟨rfl⟩
  rw [tendsto_iff_coeff_tendsto] at h
  refine ⟨fun k n => ?_, fun e he => ?_⟩
  · have h1 : Tendsto (fun M => coeff (Finsupp.single k (p ^ n)) (GM p c (s M))) atTop
        (nhds ((p : R) ^ k * c (k + n))) :=
      tendsto_atTop_of_eventually_const (i₀ := k + n + 1) fun M hM =>
        coeff_GM_single p c k n (s M) (by have := hs M; omega)
    exact tendsto_nhds_unique (h _) h1
  · have h1 : Tendsto (fun M => coeff e (GM p c (s M))) atTop (nhds (0 : R)) :=
      tendsto_atTop_of_eventually_const (i₀ := 0) fun M _ => coeff_GM_of_ne p c (s M) e he
    exact tendsto_nhds_unique (h _) h1

theorem aeval_ver_wittPolynomial_zero :
    MvPolynomial.aeval (fun m => (Nat.casesOn m 0 fun m' => MvPolynomial.X m' : MvPolynomial ℕ ℤ))
      (wittPolynomial p ℤ 0) = 0 := by
  rw [aeval_wittPolynomial]
  simp

theorem aeval_ver_wittPolynomial_succ (N : ℕ) :
    MvPolynomial.aeval (fun m => (Nat.casesOn m 0 fun m' => MvPolynomial.X m' : MvPolynomial ℕ ℤ))
      (wittPolynomial p ℤ (N + 1)) = MvPolynomial.C (p : ℤ) * wittPolynomial p ℤ N := by
  rw [aeval_wittPolynomial, Finset.sum_range_succ', wittPolynomial_eq_sum_C_mul_X_pow,
    Finset.mul_sum]
  have h0 : ((p : MvPolynomial ℕ ℤ) ^ 0 *
      (Nat.casesOn 0 0 fun m' => MvPolynomial.X m' : MvPolynomial ℕ ℤ) ^ p ^ (N + 1 - 0)) = 0 := by
    show (p : MvPolynomial ℕ ℤ) ^ 0 * (0 : MvPolynomial ℕ ℤ) ^ p ^ (N + 1 - 0) = 0
    rw [zero_pow (pow_ne_zero _ hp.out.ne_zero), mul_zero]
  rw [h0, add_zero]
  refine Finset.sum_congr rfl fun i _ => ?_
  show (p : MvPolynomial ℕ ℤ) ^ (i + 1) * (MvPolynomial.X i) ^ p ^ (N + 1 - (i + 1)) = _
  rw [Nat.succ_sub_succ_eq_sub, pow_succ, map_pow, map_natCast]
  ring

theorem verFam_eq_coe : MvFormalGroup.WittLaw.verFam R = fun m =>
    ((MvPolynomial.map (Int.castRingHom R)
      (Nat.casesOn m 0 fun m' => MvPolynomial.X m' : MvPolynomial ℕ ℤ) : MvPolynomial ℕ R) :
        MvPowerSeries ℕ R) := by
  funext m
  cases m with
  | zero => simp
  | succ m => simp

theorem subst_verFam_wS_zero :
    subst (MvFormalGroup.WittLaw.verFam R) (wS p R 0) = 0 := by
  rw [verFam_eq_coe, wS, subst_coe_coe, aeval_ver_wittPolynomial_zero]
  simp

theorem subst_verFam_wS_succ (N : ℕ) :
    subst (MvFormalGroup.WittLaw.verFam R) (wS p R (N + 1)) = (p : R) • wS p R N := by
  rw [verFam_eq_coe, wS, subst_coe_coe, aeval_ver_wittPolynomial_succ, map_mul, MvPolynomial.map_C,
    MvPolynomial.coe_mul, MvPolynomial.coe_C, wS, smul_eq_C_mul]
  simp

theorem subst_frobPolyFam_wS (N : ℕ) :
    subst (MvFormalGroup.WittLaw.frobPolyFam p R) (wS p R N) = wS p R (N + 1) := by
  have hfr : MvFormalGroup.WittLaw.frobPolyFam p R = fun n =>
      ((MvPolynomial.map (Int.castRingHom R) (WittVector.frobeniusPoly p n) : MvPolynomial ℕ R) :
        MvPowerSeries ℕ R) := by
    funext n
    rw [MvFormalGroup.WittLaw.frobPolyFam_apply, MvFormalGroup.WittLaw.frobPoly_eq_map]
  rw [hfr, wS, subst_coe_coe, MvPolynomial.aeval_eq_bind₁, WittVector.bind₁_frobeniusPoly_wittPolynomial]
  rfl

theorem coeff_subst_teichFam (a : R) (G : MvPowerSeries ℕ R) (e : ℕ →₀ ℕ) :
    coeff e (subst (MvFormalGroup.WittLaw.teichFam p a) G) =
      (e.prod fun m k => (a ^ p ^ m) ^ k) * coeff e G := by
  rw [MvFormalGroup.WittLaw.subst_teichFam, coeff_rescale]

theorem subst_verFam_GM (c : ℕ → R) (M : ℕ) :
    subst (MvFormalGroup.WittLaw.verFam R) (GM p c (M + 1)) =
      GM p (fun N => (p : R) * c (N + 1)) M := by
  have hV := MvFormalGroup.WittLaw.hasSubst_verFam (R := R)
  rw [GM, GM, ← coe_substAlgHom hV, map_sum, Finset.sum_range_succ']
  simp only [map_smul, coe_substAlgHom hV, subst_verFam_wS_zero, subst_verFam_wS_succ, smul_zero,
    add_zero]
  refine Finset.sum_congr rfl fun N _ => ?_
  rw [smul_smul, mul_comm]

theorem subst_frobPolyFam_GM (c : ℕ → R) (M : ℕ) :
    subst (MvFormalGroup.WittLaw.frobPolyFam p R) (GM p c M) =
      GM p (fun N => if N = 0 then 0 else c (N - 1)) (M + 1) := by
  have hF := MvFormalGroup.WittLaw.hasSubst_frobPolyFam (p := p) (R := R)
  rw [GM, GM, ← coe_substAlgHom hF, map_sum, Finset.sum_range_succ']
  simp only [map_smul, coe_substAlgHom hF, subst_frobPolyFam_wS, Nat.succ_ne_zero, if_false,
    Nat.succ_sub_one, if_true, zero_smul, add_zero]

end GWOpsBody

open GWOpsBody Filter MvPowerSeries.WithPiTopology in
theorem solution
    (p : ℕ) [Fact p.Prime] {R : Type u} [CommRing R] (c : ℕ → R) (G : MvPowerSeries ℕ R)
    (hG : ∀ k n : ℕ, (MvPowerSeries.coeff (Finsupp.single k (p ^ n)) G : R) = (p : R) ^ k * c (k + n))
    (hG' : ∀ e : ℕ →₀ ℕ, (∀ k n : ℕ, e ≠ Finsupp.single k (p ^ n)) → (MvPowerSeries.coeff e G : R) = 0) :
    ((∀ k n : ℕ, (MvPowerSeries.coeff (Finsupp.single k (p ^ n))
          (MvPowerSeries.subst (MvFormalGroup.WittLaw.verFam R) G) : R) = (p : R) ^ k * ((p : R) * c (k + n + 1))) ∧
      (∀ e : ℕ →₀ ℕ, (∀ k n : ℕ, e ≠ Finsupp.single k (p ^ n)) →
          (MvPowerSeries.coeff e (MvPowerSeries.subst (MvFormalGroup.WittLaw.verFam R) G) : R) = 0)) ∧
    ((∀ k n : ℕ, (MvPowerSeries.coeff (Finsupp.single k (p ^ n))
          (MvPowerSeries.subst (MvFormalGroup.WittLaw.frobPolyFam p R) G) : R) =
            (p : R) ^ k * (if k + n = 0 then 0 else c (k + n - 1))) ∧
      (∀ e : ℕ →₀ ℕ, (∀ k n : ℕ, e ≠ Finsupp.single k (p ^ n)) →
          (MvPowerSeries.coeff e (MvPowerSeries.subst (MvFormalGroup.WittLaw.frobPolyFam p R) G) : R) = 0)) ∧
    (∀ a : R,
      (∀ k n : ℕ, (MvPowerSeries.coeff (Finsupp.single k (p ^ n))
          (MvPowerSeries.subst (MvFormalGroup.WittLaw.teichFam p a) G) : R) = (p : R) ^ k * (a ^ p ^ (k + n) * c (k + n))) ∧
      (∀ e : ℕ →₀ ℕ, (∀ k n : ℕ, e ≠ Finsupp.single k (p ^ n)) →
          (MvPowerSeries.coeff e (MvPowerSeries.subst (MvFormalGroup.WittLaw.teichFam p a) G) : R) = 0)) := by
  letI uR : UniformSpace R := ⊥
  have hGh : IsGh p c G := ⟨hG, hG'⟩
  have hT := tendsto_GM_of_isGh p hGh
  have hT1 : Tendsto (fun M => GM p c (M + 1)) atTop (nhds G) := hT.comp (tendsto_add_atTop_nat 1)

  have hV := MvFormalGroup.WittLaw.hasSubst_verFam (R := R)
  have hver : IsGh p (fun N => (p : R) * c (N + 1)) (subst (MvFormalGroup.WittLaw.verFam R) G) := by
    refine isGh_of_tendsto_GM p id (fun M => le_rfl) ?_
    have := ((continuous_subst hV).tendsto G).comp hT1
    refine this.congr' (Eventually.of_forall fun M => ?_)
    exact subst_verFam_GM p c M

  have hF := MvFormalGroup.WittLaw.hasSubst_frobPolyFam (p := p) (R := R)
  have hfrob : IsGh p (fun N => if N = 0 then 0 else c (N - 1))
      (subst (MvFormalGroup.WittLaw.frobPolyFam p R) G) := by
    refine isGh_of_tendsto_GM p (fun M => M + 1) (fun M => Nat.le_succ M) ?_
    have := ((continuous_subst hF).tendsto G).comp hT
    refine this.congr' (Eventually.of_forall fun M => ?_)
    exact subst_frobPolyFam_GM p c M
  refine ⟨⟨fun k n => ?_, hver.2⟩, ⟨fun k n => ?_, hfrob.2⟩, fun a => ⟨fun k n => ?_, fun e he => ?_⟩⟩
  · rw [hver.1]
  · rw [hfrob.1]
  · rw [coeff_subst_teichFam, hG, Finsupp.prod_single_index (by simp), ← pow_mul, ← pow_add]
    ring
  · rw [coeff_subst_teichFam, hG' e he, mul_zero]
