module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.ModuleCat.Ext.DimensionShifting
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.End
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Instances.Icc
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.LinearAlgebra.Basis.MulOpposite
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.DirectSum.Basis
import Mathlib.LinearAlgebra.ExteriorPower.Basis
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Multilinear.FiniteDimensional
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basis
import Mathlib.LinearAlgebra.TensorAlgebra.Basis
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.FunctionField
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.Units.DirichletTheorem
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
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
import Mathlib.Topology.Category.Profinite.Nobeling.Induction
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.UniformSpace.CompareReals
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
namespace P2MW.S_ArtinL_Abelian_factorization_absNorm_conductor_eq_finsum_inertiaDeg_mul_conductorExponent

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

end ArtinConductorSupport

end

namespace ArtinConductorNorm

open NumberField IsDedekindDomain ArtinL.Abelian ArtinConductorSupport
open scoped Classical

variable {K : Type*} [Field K] [NumberField K]

theorem exists_prime_natCast_mem (w : HeightOneSpectrum (𝓞 K)) :
    ∃ q : ℕ, q.Prime ∧ ((q : ℕ) : 𝓞 K) ∈ w.asIdeal := by
  have hmem : ((Ideal.absNorm w.asIdeal : ℕ) : 𝓞 K) ∈ w.asIdeal := Ideal.absNorm_mem w.asIdeal
  have hn0 : Ideal.absNorm w.asIdeal ≠ 0 := by
    rw [Ne, Ideal.absNorm_eq_zero_iff]; exact w.ne_bot
  rw [← Nat.prod_primeFactorsList hn0, Nat.cast_list_prod] at hmem
  obtain ⟨x, hx, hxw⟩ := (Ideal.IsPrime.multiset_prod_mem_iff_exists_mem w.isPrime _).1
    (by rw [Multiset.prod_coe]; exact hmem)
  rw [Multiset.mem_coe, List.mem_map] at hx
  obtain ⟨q, hq, rfl⟩ := hx
  exact ⟨q, Nat.prime_of_mem_primeFactorsList hq, hxw⟩

theorem liesOver_span_of_natCast_mem (w : HeightOneSpectrum (𝓞 K)) {q : ℕ} (hq : q.Prime)
    (hqw : ((q : ℕ) : 𝓞 K) ∈ w.asIdeal) : w.asIdeal.LiesOver (Ideal.span {(q : ℤ)}) := by
  refine ⟨?_⟩
  have hmax : (Ideal.span {(q : ℤ)}).IsMaximal :=
    ((Ideal.span_singleton_prime (by exact_mod_cast hq.ne_zero)).2
      (Nat.prime_iff_prime_int.1 hq)).isMaximal (by
        rw [Ne, Ideal.span_singleton_eq_bot]; exact_mod_cast hq.ne_zero)
  refine (hmax.eq_of_le (Ideal.IsPrime.ne_top inferInstance) ?_)
  rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, Ideal.under_def, Ideal.mem_comap,
    map_natCast]
  exact hqw

theorem not_natCast_mem_of_ne (w : HeightOneSpectrum (𝓞 K)) {p q : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hpq : p ≠ q) (hqw : ((q : ℕ) : 𝓞 K) ∈ w.asIdeal) : ((p : ℕ) : 𝓞 K) ∉ w.asIdeal := by
  intro hpw
  have hcop : IsCoprime (p : ℤ) (q : ℤ) := Nat.isCoprime_iff_coprime.2 ((Nat.coprime_primes hp hq).2 hpq)
  obtain ⟨a, b, hab⟩ := hcop
  apply w.isPrime.ne_top
  rw [Ideal.eq_top_iff_one]
  have h1 : ((a * p + b * q : ℤ) : 𝓞 K) = 1 := by rw [hab, Int.cast_one]
  rw [← h1]
  push_cast
  exact Ideal.add_mem _ (Ideal.mul_mem_left _ _ hpw) (Ideal.mul_mem_left _ _ hqw)

end ArtinConductorNorm

open NumberField IsDedekindDomain ArtinL.Abelian ArtinConductorSupport ArtinConductorNorm in
open scoped Classical in
theorem solution
    (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]
    (ψ : (L ≃ₐ[K] L) →* ℂˣ) (p : ℕ) (hp : p.Prime) :
    (Ideal.absNorm (ArtinL.Abelian.conductor ψ)).factorization p =
      ∑ᶠ w : IsDedekindDomain.HeightOneSpectrum (𝓞 K),
        if ((p : ℕ) : 𝓞 K) ∈ w.asIdeal then
          (Ideal.span {(p : ℤ)}).inertiaDeg' w.asIdeal * ArtinL.Abelian.conductorExponent ψ w
        else 0 := by
  classical
  have hfin := hasFiniteMulSupport_of_finite ψ (finite_setOf_not_isUnramifiedAt ψ)
  have hconductor : ArtinL.Abelian.conductor ψ =
      ∏ w ∈ hfin.toFinset, w.asIdeal ^ ArtinL.Abelian.conductorExponent ψ w := by
    unfold ArtinL.Abelian.conductor
    exact finprod_eq_prod _ hfin
  have hne : ∀ w ∈ hfin.toFinset, Ideal.absNorm (w.asIdeal ^ ArtinL.Abelian.conductorExponent ψ w) ≠ 0 := by
    intro w _
    rw [map_pow]
    refine pow_ne_zero _ ?_
    rw [Ne, Ideal.absNorm_eq_zero_iff]
    exact w.ne_bot
  rw [hconductor, map_prod, Nat.factorization_prod_apply hne]
  rw [finsum_eq_sum_of_support_subset _ (s := hfin.toFinset) ?_]
  · refine Finset.sum_congr rfl fun w _ => ?_
    obtain ⟨q, hq, hqw⟩ := exists_prime_natCast_mem w
    haveI := liesOver_span_of_natCast_mem w hq hqw
    rw [map_pow, Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul,
      Ideal.absNorm_eq_pow_inertiaDeg' w.asIdeal hq, hq.factorization_pow, Finsupp.single_apply]
    by_cases hpq : p = q
    · subst hpq
      rw [if_pos rfl, if_pos hqw, mul_comm]
    · rw [if_neg (fun h => hpq h.symm), mul_zero, if_neg (not_natCast_mem_of_ne w hp hq hpq hqw)]
  · intro w hw
    rw [Function.mem_support] at hw
    rw [Set.Finite.coe_toFinset, Function.mem_mulSupport]
    intro h1
    apply hw
    have hf0 : ArtinL.Abelian.conductorExponent ψ w = 0 := by
      by_contra hne0
      have h' : w.asIdeal ^ ArtinL.Abelian.conductorExponent ψ w ≤ w.asIdeal := Ideal.pow_le_self hne0
      rw [h1, Ideal.one_eq_top, top_le_iff] at h'
      exact w.isPrime.ne_top h'
    rw [hf0, mul_zero, ite_self]
