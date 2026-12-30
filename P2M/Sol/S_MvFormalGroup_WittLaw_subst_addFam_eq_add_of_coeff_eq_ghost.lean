module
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
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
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
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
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
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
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
public import Definitions.Def_MvFormalGroup_CartierModule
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
namespace P2MW.S_MvFormalGroup_WittLaw_subst_addFam_eq_add_of_coeff_eq_ghost

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open MvPowerSeries Filter MvPowerSeries.WithPiTopology

noncomputable section

namespace GWAddBody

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

variable (c : ℕ → R) (G : MvPowerSeries ℕ R)
  (hG : ∀ k n : ℕ, (coeff (Finsupp.single k (p ^ n)) G : R) = (p : R) ^ k * c (k + n))
  (hG' : ∀ e : ℕ →₀ ℕ, (∀ k n : ℕ, e ≠ Finsupp.single k (p ^ n)) → (coeff e G : R) = 0)

include hG hG' in
theorem coeff_GM_eventually (e : ℕ →₀ ℕ) :
    ∃ M₀ : ℕ, ∀ M ≥ M₀, coeff e (GM p c M) = coeff e G := by
  by_cases he : ∃ k n : ℕ, e = Finsupp.single k (p ^ n)
  · obtain ⟨k, n, rfl⟩ := he
    refine ⟨k + n + 1, fun M hM => ?_⟩
    rw [GM, map_sum, hG]
    simp only [map_smul, coeff_wS_single, smul_eq_mul]
    rw [Finset.sum_eq_single_of_mem (k + n) (Finset.mem_range.mpr (by omega))]
    · rw [if_pos rfl, mul_comm]
    · intro N _ hN; rw [if_neg (fun h => hN h.symm), mul_zero]
  · push Not at he
    refine ⟨0, fun M _ => ?_⟩
    rw [GM, map_sum, hG' e he]
    refine Finset.sum_eq_zero fun N _ => ?_
    rw [map_smul, coeff_wS_of_ne p R N e he, smul_zero]

include hG hG' in
theorem tendsto_GM :
    @Tendsto ℕ (MvPowerSeries ℕ R) (GM p c) atTop
      (@nhds _ (@MvPowerSeries.WithPiTopology.instTopologicalSpace ℕ R ⊥) G) := by
  letI : TopologicalSpace R := ⊥
  rw [tendsto_iff_coeff_tendsto]
  intro e
  obtain ⟨M₀, hM₀⟩ := coeff_GM_eventually p c G hG hG' e
  exact tendsto_atTop_of_eventually_const hM₀

theorem subst_addFam_wS (N : ℕ) :
    subst (MvFormalGroup.WittLaw.addFam p R) (wS p R N) =
      subst (fun m => (X (0, m) : MvPowerSeries (Fin 2 × ℕ) R)) (wS p R N) +
        subst (fun m => (X (1, m) : MvPowerSeries (Fin 2 × ℕ) R)) (wS p R N) := by

  have hadd : MvFormalGroup.WittLaw.addFam p R = fun k =>
      ((MvPolynomial.map (Int.castRingHom R) (WittVector.wittAdd p k) : MvPolynomial (Fin 2 × ℕ) R) :
        MvPowerSeries (Fin 2 × ℕ) R) := rfl
  have hblk : ∀ i : Fin 2, (fun m => (X (i, m) : MvPowerSeries (Fin 2 × ℕ) R)) = fun m =>
      ((MvPolynomial.map (Int.castRingHom R) (MvPolynomial.X (i, m) : MvPolynomial (Fin 2 × ℕ) ℤ) :
        MvPolynomial (Fin 2 × ℕ) R) : MvPowerSeries (Fin 2 × ℕ) R) := by
    intro i; funext m; simp
  rw [hadd, hblk 0, hblk 1, wS, subst_coe_coe, subst_coe_coe, subst_coe_coe,
    ← MvPolynomial.coe_add, ← map_add]
  congr 2
  rw [MvPolynomial.aeval_eq_bind₁, WittVector.wittAdd, wittStructureInt_prop, map_add,
    MvPolynomial.bind₁_X_right, MvPolynomial.bind₁_X_right, MvPolynomial.rename_eq_aeval,
    MvPolynomial.rename_eq_aeval]
  rfl

theorem subst_addFam_GM (M : ℕ) :
    subst (MvFormalGroup.WittLaw.addFam p R) (GM p c M) =
      subst (fun m => (X (0, m) : MvPowerSeries (Fin 2 × ℕ) R)) (GM p c M) +
        subst (fun m => (X (1, m) : MvPowerSeries (Fin 2 × ℕ) R)) (GM p c M) := by
  have hA := MvFormalGroup.WittLaw.hasSubst_addFam p R
  have hB0 : HasSubst (fun m => (X (0, m) : MvPowerSeries (Fin 2 × ℕ) R)) :=
    MvFormalGroup.WittLaw.hasSubst_blk (R := R) 0
  have hB1 : HasSubst (fun m => (X (1, m) : MvPowerSeries (Fin 2 × ℕ) R)) :=
    MvFormalGroup.WittLaw.hasSubst_blk (R := R) 1
  simp only [GM, ← coe_substAlgHom hA, ← coe_substAlgHom hB0, ← coe_substAlgHom hB1,
    map_sum, map_smul, ← Finset.sum_add_distrib, ← smul_add]
  refine Finset.sum_congr rfl fun N _ => ?_
  rw [coe_substAlgHom hA, coe_substAlgHom hB0, coe_substAlgHom hB1, subst_addFam_wS]

end GWAddBody

open GWAddBody Filter MvPowerSeries.WithPiTopology in
theorem solution
    (p : ℕ) [Fact p.Prime] {R : Type u} [CommRing R] (c : ℕ → R) (G : MvPowerSeries ℕ R)
    (hG : ∀ k n : ℕ, (MvPowerSeries.coeff (Finsupp.single k (p ^ n)) G : R) = (p : R) ^ k * c (k + n))
    (hG' : ∀ e : ℕ →₀ ℕ, (∀ k n : ℕ, e ≠ Finsupp.single k (p ^ n)) → (MvPowerSeries.coeff e G : R) = 0) :
    MvPowerSeries.subst (MvFormalGroup.WittLaw.addFam p R) G =
      MvPowerSeries.subst (fun m => (MvPowerSeries.X (0, m) : MvPowerSeries (Fin 2 × ℕ) R)) G +
        MvPowerSeries.subst (fun m => (MvPowerSeries.X (1, m) : MvPowerSeries (Fin 2 × ℕ) R)) G := by
  letI uR : UniformSpace R := ⊥
  have hA := MvFormalGroup.WittLaw.hasSubst_addFam p R
  have hB0 : HasSubst (fun m => (X (0, m) : MvPowerSeries (Fin 2 × ℕ) R)) :=
    MvFormalGroup.WittLaw.hasSubst_blk (R := R) 0
  have hB1 : HasSubst (fun m => (X (1, m) : MvPowerSeries (Fin 2 × ℕ) R)) :=
    MvFormalGroup.WittLaw.hasSubst_blk (R := R) 1
  have hT := tendsto_GM p c G hG hG'

  have h1 : Tendsto (fun M => subst (MvFormalGroup.WittLaw.addFam p R) (GM p c M)) atTop
      (nhds (subst (MvFormalGroup.WittLaw.addFam p R) G)) :=
    ((continuous_subst hA).tendsto G).comp hT
  have h2 : Tendsto (fun M => subst (fun m => (X (0, m) : MvPowerSeries (Fin 2 × ℕ) R)) (GM p c M) +
      subst (fun m => (X (1, m) : MvPowerSeries (Fin 2 × ℕ) R)) (GM p c M)) atTop
      (nhds (subst (fun m => (X (0, m) : MvPowerSeries (Fin 2 × ℕ) R)) G +
        subst (fun m => (X (1, m) : MvPowerSeries (Fin 2 × ℕ) R)) G)) :=
    (((continuous_subst hB0).tendsto G).comp hT).add (((continuous_subst hB1).tendsto G).comp hT)
  have heq : (fun M => subst (MvFormalGroup.WittLaw.addFam p R) (GM p c M)) =
      fun M => subst (fun m => (X (0, m) : MvPowerSeries (Fin 2 × ℕ) R)) (GM p c M) +
        subst (fun m => (X (1, m) : MvPowerSeries (Fin 2 × ℕ) R)) (GM p c M) :=
    funext (subst_addFam_GM p c)
  rw [heq] at h1
  exact tendsto_nhds_unique h1 h2
