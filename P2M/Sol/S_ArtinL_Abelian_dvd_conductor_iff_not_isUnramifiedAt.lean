module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.End
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Instances.Icc
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.LinearAlgebra.CliffordAlgebra.Basic
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.Conductor
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Order.Hom.Esakia
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_ArtinL_Abelian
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
namespace P2MW.S_ArtinL_Abelian_dvd_conductor_iff_not_isUnramifiedAt

set_option autoImplicit false

noncomputable section

namespace ArtinConductorSupport

open NumberField NumberField.InfinitePlace IsDedekindDomain Deep.NTSupply ArtinL.Abelian LanglandsTunnell.P2.Artin

open scoped Classical

variable {K M : Type*} [Field K] [NumberField K] [Field M] [NumberField M] [Algebra K M]
  [IsGalois K M]

omit [NumberField M] [IsGalois K M] in
theorem ramificationGroup_succ_le (v : HeightOneSpectrum (𝓞 K)) (i : ℕ) :
    ramificationGroup K M v (i + 1) ≤ inertiaGroup K M v := by
  intro σ hσ x
  exact Ideal.pow_le_self (Nat.succ_ne_zero _) (hσ x)

omit [IsGalois K M] in
theorem conductorExponent_eq_zero_of_isUnramifiedAt (ψ : (M ≃ₐ[K] M) →* ℂˣ)
    (v : HeightOneSpectrum (𝓞 K)) (h : IsUnramifiedAt ψ v) : conductorExponent ψ v = 0 := by
  have hsw : swanConductor ψ v = 0 := by
    unfold swanConductor
    refine finsum_eq_zero_of_forall_eq_zero fun i ↦ ?_
    rw [if_pos, mul_zero]
    intro σ hσ
    exact h σ (ramificationGroup_succ_le v i hσ)
  rw [conductorExponent, if_pos h, hsw]
  simp

omit [IsGalois K M] in
theorem one_le_conductorExponent_of_not_isUnramifiedAt (ψ : (M ≃ₐ[K] M) →* ℂˣ)
    (v : HeightOneSpectrum (𝓞 K)) (h : ¬ IsUnramifiedAt ψ v) : 1 ≤ conductorExponent ψ v := by
  rw [conductorExponent, if_neg h]
  exact Nat.le_add_right 1 _

omit [IsGalois K M] in

theorem exists_ne_zero_forall_mem (h1 : ∀ σ : M ≃ₐ[K] M, σ ≠ 1 → ∃ x : 𝓞 M, σ • x - x ≠ 0) :
    ∃ N : 𝓞 M, N ≠ 0 ∧ ∀ σ : M ≃ₐ[K] M, σ ≠ 1 →
      ∀ P : Ideal (𝓞 M), (∀ x : 𝓞 M, σ • x - x ∈ P) → N ∈ P := by
  choose! x hx using h1
  refine ⟨∏ σ ∈ (Finset.univ.filter fun σ : M ≃ₐ[K] M ↦ σ ≠ 1), (σ • x σ - x σ), ?_, ?_⟩
  · rw [Finset.prod_ne_zero_iff]
    intro σ hσ
    exact hx σ (Finset.mem_filter.1 hσ).2
  · intro σ hσ P hP
    have hmem : σ ∈ Finset.univ.filter fun σ : M ≃ₐ[K] M ↦ σ ≠ 1 :=
      Finset.mem_filter.2 ⟨Finset.mem_univ _, hσ⟩
    rw [← Finset.mul_prod_erase _ _ hmem]
    exact Ideal.mul_mem_right _ _ (hP (x σ))

theorem exists_smul_sub_ne_zero (σ : M ≃ₐ[K] M) (hσ : σ ≠ 1) : ∃ x : 𝓞 M, σ • x - x ≠ 0 := by
  by_contra h
  push Not at h
  apply hσ
  haveI : FaithfulSMul (M ≃ₐ[K] M) (𝓞 M) :=
    (isGaloisGroup_ringOfIntegers K M).faithful
  exact FaithfulSMul.eq_of_smul_eq_smul (M := M ≃ₐ[K] M) (α := 𝓞 M)
    fun x ↦ by rw [one_smul]; exact sub_eq_zero.1 (h x)

theorem finite_setOf_not_isUnramifiedAt (ψ : (M ≃ₐ[K] M) →* ℂˣ) :
    {v : HeightOneSpectrum (𝓞 K) | ¬ IsUnramifiedAt ψ v}.Finite := by
  obtain ⟨N, hN0, hN⟩ := exists_ne_zero_forall_mem (K := K) (M := M)
    fun σ hσ ↦ exists_smul_sub_ne_zero σ hσ

  let f : HeightOneSpectrum (𝓞 K) → HeightOneSpectrum (𝓞 M) := fun v ↦
    ⟨primeAbove K M v, (primeAbove_isMaximal K M v).isPrime, primeAbove_ne_bot K M v⟩
  have hinj : Set.InjOn f {v : HeightOneSpectrum (𝓞 K) | ¬ IsUnramifiedAt ψ v} := by
    intro v _ w _ h
    have h' : primeAbove K M v = primeAbove K M w := congrArg HeightOneSpectrum.asIdeal h
    apply HeightOneSpectrum.ext
    rw [← under_primeAbove K M v, ← under_primeAbove K M w, h']
  refine Set.Finite.of_finite_image ?_ hinj
  refine (Ideal.finite_factors (I := Ideal.span {N}) ?_).subset ?_
  · rw [Ideal.zero_eq_bot, Ne, Ideal.span_singleton_eq_bot]
    exact hN0
  · rintro P ⟨v, hv, rfl⟩
    rw [Set.mem_setOf_eq] at hv ⊢
    rw [IsUnramifiedAt] at hv
    push Not at hv
    obtain ⟨σ, hσI, hσψ⟩ := hv
    have hσ1 : σ ≠ 1 := by
      rintro rfl
      exact hσψ (map_one ψ)
    show primeAbove K M v ∣ Ideal.span {N}
    rw [Ideal.dvd_span_singleton]
    exact hN σ hσ1 _ hσI

omit [IsGalois K M] in
theorem hasFiniteMulSupport_of_finite (ψ : (M ≃ₐ[K] M) →* ℂˣ)
    (hfin : {v : HeightOneSpectrum (𝓞 K) | ¬ IsUnramifiedAt ψ v}.Finite) :
    Function.HasFiniteMulSupport
      fun w : HeightOneSpectrum (𝓞 K) ↦ w.asIdeal ^ conductorExponent ψ w := by
  refine hfin.subset fun w hw ↦ ?_
  rw [Function.mem_mulSupport] at hw
  rw [Set.mem_setOf_eq]
  intro hunr
  exact hw (by rw [conductorExponent_eq_zero_of_isUnramifiedAt ψ w hunr, pow_zero])

theorem dvd_conductor_iff (ψ : (M ≃ₐ[K] M) →* ℂˣ) (v : HeightOneSpectrum (𝓞 K)) :
    v.asIdeal ∣ conductor ψ ↔ ¬ IsUnramifiedAt ψ v := by
  have hfin := hasFiniteMulSupport_of_finite ψ (finite_setOf_not_isUnramifiedAt ψ)
  have hconductor : conductor ψ = ∏ w ∈ hfin.toFinset, w.asIdeal ^ conductorExponent ψ w := by
    unfold ArtinL.Abelian.conductor
    exact finprod_eq_prod _ hfin
  rw [hconductor]
  constructor
  · intro hv hunr
    have hf0 := conductorExponent_eq_zero_of_isUnramifiedAt ψ v hunr
    have hprime : Prime v.asIdeal := Ideal.prime_of_isPrime v.ne_bot v.isPrime
    obtain ⟨w, hw, hvw⟩ := (Prime.dvd_finsetProd_iff hprime _).1 hv
    have hvw' : v.asIdeal ∣ w.asIdeal := hprime.dvd_of_dvd_pow hvw
    have heq : v = w := by
      have hle : w.asIdeal ≤ v.asIdeal := Ideal.le_of_dvd hvw'
      exact HeightOneSpectrum.ext (w.isMaximal.eq_of_le v.isPrime.ne_top hle).symm
    subst heq
    rw [Set.Finite.mem_toFinset, Function.mem_mulSupport, hf0, pow_zero] at hw
    exact hw rfl
  · intro hram
    have h1 := one_le_conductorExponent_of_not_isUnramifiedAt ψ v hram
    have hmem : v ∈ hfin.toFinset := by
      rw [Set.Finite.mem_toFinset, Function.mem_mulSupport]
      intro h
      have h' : v.asIdeal ^ conductorExponent ψ v ≤ v.asIdeal :=
        Ideal.pow_le_self (by omega)
      rw [h, Ideal.one_eq_top, top_le_iff] at h'
      exact v.isPrime.ne_top h'
    refine dvd_trans ?_ (Finset.dvd_prod_of_mem _ hmem)
    exact dvd_pow_self _ (by omega)

end ArtinConductorSupport

end

universe u v

open NumberField IsDedekindDomain in
theorem solution
    (K : Type u) (M : Type v) [Field K] [NumberField K] [Field M] [NumberField M] [Algebra K M]
    [IsGalois K M] (ψ : (M ≃ₐ[K] M) →* ℂˣ) (v : HeightOneSpectrum (𝓞 K)) :
    v.asIdeal ∣ ArtinL.Abelian.conductor ψ ↔ ¬ ArtinL.Abelian.IsUnramifiedAt ψ v :=
  ArtinConductorSupport.dvd_conductor_iff ψ v
