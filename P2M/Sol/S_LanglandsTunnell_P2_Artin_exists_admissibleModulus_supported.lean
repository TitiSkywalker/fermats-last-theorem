module
public import Definitions.Def_LanglandsTunnell_ArtinCoreCTM
import Definitions.Def_DedekindDomain_Completion_BaseChange
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.Algebra.WithConv
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Subobject.Lattice
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Hypergraph.Basic
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.PEquiv
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.InformationTheory.Hamming
import Mathlib.ModelTheory.Definability
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Booleanisation
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Shrink
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Process.Filtration
import Mathlib.RingTheory.DedekindDomain.Different
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Sets.Order
import Definitions.Def_DedekindDomain_AdicValuation_InlineSpecific
import Definitions.Def_Mathlib_Algebra_Algebra_Hom
import Definitions.Def_Mathlib_IsModuleTopology
import Definitions.Def_Mathlib_RightActionInstances
import Definitions.Def_Mathlib_RingTheory_Localization_BaseChange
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
namespace P2MW.S_LanglandsTunnell_P2_Artin_exists_admissibleModulus_supported

set_option autoImplicit false
attribute [local instance] FractionRing.liftAlgebra
attribute [local instance] Ideal.Quotient.field

noncomputable section

open NumberField IsDedekindDomain LanglandsTunnell.P2.Artin

variable {K L : Type*} [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

private theorem residue_isSeparable (v : HeightOneSpectrum (𝓞 K)) :
    Algebra.IsSeparable ((𝓞 K) ⧸ v.asIdeal) ((𝓞 L) ⧸ primeAbove K L v) := by
  haveI : Finite ((𝓞 K) ⧸ v.asIdeal) := Ideal.finiteQuotientOfFreeOfNeBot _ v.ne_bot
  haveI : v.asIdeal.IsMaximal := v.isPrime.isMaximal v.ne_bot
  haveI : Algebra.IsAlgebraic ((𝓞 K) ⧸ v.asIdeal) ((𝓞 L) ⧸ primeAbove K L v) :=
    Algebra.IsAlgebraic.of_finite _ _
  haveI : PerfectField ((𝓞 K) ⧸ v.asIdeal) := PerfectField.ofFinite
  exact Algebra.IsAlgebraic.isSeparable_of_perfectField

variable [IsGalois K L]

private theorem not_unramifiedAt_of_inertia_ne_bot (v : HeightOneSpectrum (𝓞 K))
    (h : (primeAbove K L v).inertia (L ≃ₐ[K] L) ≠ ⊥) :
    ¬ Algebra.IsUnramifiedAt (𝓞 K) (primeAbove K L v) := by
  intro hur
  haveI : (primeAbove K L v).IsPrime := (primeAbove_isMaximal K L v).isPrime
  haveI := residue_isSeparable (L := L) v
  have hcard : Nat.card ((primeAbove K L v).inertia (L ≃ₐ[K] L)) =
      (v.asIdeal).ramificationIdxIn (𝓞 L) :=
    Ideal.card_inertia_eq_ramificationIdxIn v.asIdeal (primeAbove K L v)
  have hIn : (v.asIdeal).ramificationIdxIn (𝓞 L) =
      v.asIdeal.ramificationIdx' (primeAbove K L v) :=
    (Ideal.ramificationIdxIn_eq_ramificationIdx v.asIdeal (primeAbove K L v) (L ≃ₐ[K] L)).trans
      (Ideal.ramificationIdx'_eq_ramificationIdx v.asIdeal (primeAbove K L v) v.ne_bot).symm
  have he1 : v.asIdeal.ramificationIdx' (primeAbove K L v) = 1 := by
    rw [Ideal.ramificationIdx'_eq_ramificationIdx v.asIdeal (primeAbove K L v) v.ne_bot]
    exact Ideal.ramificationIdx_eq_one_of_isUnramifiedAt
  have h1 : 1 < Nat.card ((primeAbove K L v).inertia (L ≃ₐ[K] L)) :=
    (Subgroup.one_lt_card_iff_ne_bot _).mpr h
  rw [hcard, hIn, he1] at h1
  exact lt_irrefl 1 h1

private theorem primeAbove_dvd_differentIdeal (v : HeightOneSpectrum (𝓞 K))
    (h : (primeAbove K L v).inertia (L ≃ₐ[K] L) ≠ ⊥) :
    primeAbove K L v ∣ differentIdeal (𝓞 K) (𝓞 L) := by
  haveI : (primeAbove K L v).IsPrime := (primeAbove_isMaximal K L v).isPrime
  exact dvd_differentIdeal_iff.mpr (not_unramifiedAt_of_inertia_ne_bot v h)

private theorem finite_inertiaRamified :
    {v : HeightOneSpectrum (𝓞 K) |
      (primeAbove K L v).inertia (L ≃ₐ[K] L) ≠ ⊥}.Finite := by
  have hD : differentIdeal (𝓞 K) (𝓞 L) ≠ 0 := by
    simpa [Ideal.zero_eq_bot] using differentIdeal_ne_bot (A := 𝓞 K) (B := 𝓞 L)
  have hT : {Q : HeightOneSpectrum (𝓞 L) | Q.asIdeal ∣ differentIdeal (𝓞 K) (𝓞 L)}.Finite :=
    Ideal.finite_factors hD
  have himg : ((fun v : HeightOneSpectrum (𝓞 K) =>
      (⟨primeAbove K L v, (primeAbove_isMaximal K L v).isPrime, primeAbove_ne_bot K L v⟩ :
        HeightOneSpectrum (𝓞 L))) ''
      {v | (primeAbove K L v).inertia (L ≃ₐ[K] L) ≠ ⊥}).Finite := by
    refine hT.subset ?_
    rintro Q ⟨v, hv, rfl⟩
    exact primeAbove_dvd_differentIdeal v hv
  refine Set.Finite.of_finite_image himg ?_
  intro v _ v' _ hvv'
  have h1 : primeAbove K L v = primeAbove K L v' := congrArg HeightOneSpectrum.asIdeal hvv'
  have h2 : v.asIdeal = v'.asIdeal := by
    rw [← under_primeAbove K L v, ← under_primeAbove K L v', h1]
  cases v; cases v'
  simpa using h2

theorem solution (K L : Type*) [Field K]
    [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L] :
    ∃ 𝔣₀ : Ideal (𝓞 K), LanglandsTunnell.P2.Artin.IsAdmissibleModulus K L 𝔣₀ ∧
      ∀ v₀ : HeightOneSpectrum (𝓞 K), v₀.asIdeal ∣ 𝔣₀ →
        ∃ Q : Ideal (𝓞 L), Q.IsPrime ∧ Q.LiesOver v₀.asIdeal ∧
          Q.inertia (L ≃ₐ[K] L) ≠ ⊥ := by
  classical
  have hfin := finite_inertiaRamified (K := K) (L := L)
  refine ⟨∏ v ∈ hfin.toFinset, v.asIdeal ^ admissibleExp K v, ⟨?_, ?_⟩, ?_⟩
  · rw [← Ideal.zero_eq_bot, Finset.prod_ne_zero_iff]
    intro v _
    exact pow_ne_zero _ (by rw [Ideal.zero_eq_bot]; exact v.ne_bot)
  · intro v hv
    exact Finset.dvd_prod_of_mem _ (hfin.mem_toFinset.mpr hv)
  · intro v₀ hdvd
    have hP : Prime v₀.asIdeal := Ideal.prime_of_isPrime v₀.ne_bot v₀.isPrime
    obtain ⟨v, hvS, hdvd'⟩ := hP.exists_mem_finset_dvd hdvd
    have hle : v.asIdeal ≤ v₀.asIdeal := Ideal.le_of_dvd (hP.dvd_of_dvd_pow hdvd')
    have heq : v.asIdeal = v₀.asIdeal :=
      (v.isPrime.isMaximal v.ne_bot).eq_of_le v₀.isPrime.ne_top hle
    have hv : (primeAbove K L v).inertia (L ≃ₐ[K] L) ≠ ⊥ := hfin.mem_toFinset.mp hvS
    have hvv0 : v = v₀ := by cases v; cases v₀; simpa using heq
    refine ⟨primeAbove K L v₀, (primeAbove_isMaximal K L v₀).isPrime,
      primeAbove_liesOver K L v₀, ?_⟩
    rw [← hvv0]
    exact hv

end
