import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.WithZero
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_NumberField_AdelicLevel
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
namespace P2MW.S_NumberField_AdelicLevel_exists_finset_forall_mem_of_valued_sub_le_of_mem_nhds_one

set_option autoImplicit false

open NumberField NumberField.AdelicLevel IsDedekindDomain
open scoped Topology

namespace R4FiLevel

variable {K : Type} [Field K] [NumberField K]

theorem exists_nat_setOf_valued_le_subset (v : HeightOneSpectrum (𝓞 K))
    (s : Set (v.adicCompletion K)) (hs : s ∈ 𝓝 (0 : v.adicCompletion K)) :
    ∃ e : ℕ, {y : v.adicCompletion K | Valued.v y ≤ WithZero.exp (-(e : ℤ))} ⊆ s := by
  rw [Metric.mem_nhds_iff] at hs
  obtain ⟨ε, hε, hball⟩ := hs
  have hN : 1 < (Ideal.absNorm v.asIdeal : NNReal) := NumberField.HeightOneSpectrum.one_lt_absNorm_nnreal v
  have hN0 : (Ideal.absNorm v.asIdeal : NNReal) ≠ 0 := ne_zero_of_lt hN
  have hq : ((Ideal.absNorm v.asIdeal : NNReal) : ℝ)⁻¹ < 1 := by
    have : (1 : ℝ) < ((Ideal.absNorm v.asIdeal : NNReal) : ℝ) := by exact_mod_cast hN
    exact inv_lt_one_of_one_lt₀ this
  have hq0 : 0 ≤ ((Ideal.absNorm v.asIdeal : NNReal) : ℝ)⁻¹ := by positivity
  obtain ⟨e, he⟩ := exists_pow_lt_of_lt_one hε hq
  refine ⟨e, fun y hy => hball ?_⟩
  rw [Metric.mem_ball, dist_zero_right]
  have hnorm : ‖y‖ = (WithZeroMulInt.toNNReal hN0 (Valued.v y) : ℝ) :=
    NumberField.FinitePlace.norm_def v y
  have hmono := (WithZeroMulInt.toNNReal_strictMono hN).monotone hy
  have hval : (WithZeroMulInt.toNNReal hN0 (WithZero.exp (-(e : ℤ))) : ℝ)
      = ((Ideal.absNorm v.asIdeal : NNReal) : ℝ)⁻¹ ^ e := by
    rw [WithZeroMulInt.toNNReal_neg_apply hN0 (WithZero.exp_ne_zero)]
    simp only [WithZero.exp, WithZero.unzero_coe, toAdd_ofAdd, zpow_neg, zpow_natCast, NNReal.coe_inv,
      NNReal.coe_pow, inv_pow]
  calc ‖y‖ = (WithZeroMulInt.toNNReal hN0 (Valued.v y) : ℝ) := hnorm
    _ ≤ (WithZeroMulInt.toNNReal hN0 (WithZero.exp (-(e : ℤ))) : ℝ) := by exact_mod_cast hmono
    _ = ((Ideal.absNorm v.asIdeal : NNReal) : ℝ)⁻¹ ^ e := hval
    _ < ε := he

end R4FiLevel

namespace R4FiLevel

variable {K : Type} [Field K] [NumberField K]

theorem exists_finset_nat_subset_of_mem_nhds_zero
    (s : Set (FiniteAdeleRing (𝓞 K) K)) (hs : s ∈ 𝓝 (0 : FiniteAdeleRing (𝓞 K) K)) :
    ∃ (T : Finset (HeightOneSpectrum (𝓞 K))) (e : ℕ),
      ∀ y : FiniteAdeleRing (𝓞 K) K,
        (∀ v, y v ∈ v.adicCompletionIntegers K) →
        (∀ v ∈ T, Valued.v (y v) ≤ WithZero.exp (-(e : ℤ))) → y ∈ s := by
  classical
  let Rv : HeightOneSpectrum (𝓞 K) → Type := fun v => v.adicCompletion K
  let A : (v : HeightOneSpectrum (𝓞 K)) → Set (Rv v) := fun v =>
    (v.adicCompletionIntegers K : Set (v.adicCompletion K))
  have hAopen : ∀ v, IsOpen (A v) := fun v => Valued.isOpen_valuationSubring _
  let x₀ : (v : HeightOneSpectrum (𝓞 K)) → A v := fun v => ⟨0, (v.adicCompletionIntegers K).zero_mem⟩
  have hx₀ : RestrictedProduct.structureMap Rv A Filter.cofinite x₀ = (0 : FiniteAdeleRing (𝓞 K) K) :=
    RestrictedProduct.ext _ _ fun _ => rfl
  have hnhds := RestrictedProduct.nhds_eq_map_structureMap (R := Rv) (A := A) hAopen x₀
  rw [hx₀] at hnhds
  have hs' : (RestrictedProduct.structureMap Rv A Filter.cofinite) ⁻¹' s ∈ 𝓝 x₀ := by
    have : s ∈ Filter.map (RestrictedProduct.structureMap Rv A Filter.cofinite) (𝓝 x₀) := hnhds ▸ hs
    exact this
  rw [nhds_pi, Filter.mem_pi'] at hs'
  obtain ⟨I, t, ht, hIt⟩ := hs'
  have hloc : ∀ v, ∃ e : ℕ, ∀ z : A v,
      Valued.v (z : v.adicCompletion K) ≤ WithZero.exp (-(e : ℤ)) → z ∈ t v := by
    intro v
    obtain ⟨u, hu, hut⟩ := (mem_nhds_subtype _ _ _).1 (ht v)
    obtain ⟨e, he⟩ := exists_nat_setOf_valued_le_subset v u hu
    exact ⟨e, fun z hz => hut (he hz)⟩
  choose e he using hloc
  refine ⟨I, I.sup e, fun y hy hyT => ?_⟩
  let x : (v : HeightOneSpectrum (𝓞 K)) → A v := fun v => ⟨y v, hy v⟩
  have hxy : RestrictedProduct.structureMap Rv A Filter.cofinite x = y :=
    RestrictedProduct.ext _ _ fun _ => rfl
  have hx : x ∈ Set.pi (↑I) t := by
    intro v hv
    refine he v (x v) ((hyT v hv).trans ?_)
    rw [WithZero.exp_le_exp, neg_le_neg_iff, Nat.cast_le]
    exact Finset.le_sup (f := e) hv
  have := hIt hx
  rwa [Set.mem_preimage, hxy] at this

end R4FiLevel

namespace R4FiLevel

variable {K : Type} [Field K] [NumberField K]

theorem exists_entry_nhds_of_mem_nhds_matrix {A : Type*} [TopologicalSpace A]
    (M₀ : Matrix (Fin 2) (Fin 2) A) (O : Set (Matrix (Fin 2) (Fin 2) A)) (hO : O ∈ 𝓝 M₀) :
    ∃ E : Fin 2 → Fin 2 → Set A, (∀ i j, E i j ∈ 𝓝 (M₀ i j)) ∧
      ∀ M : Matrix (Fin 2) (Fin 2) A, (∀ i j, M i j ∈ E i j) → M ∈ O := by
  have h : O ∈ Filter.pi fun i => 𝓝 (M₀ i) := by rw [← nhds_pi]; exact hO
  obtain ⟨I, t, ht, hIt⟩ := Filter.mem_pi'.1 h
  have hrow : ∀ i, ∃ r : Fin 2 → Set A, (∀ j, r j ∈ 𝓝 (M₀ i j)) ∧
      ∀ x : Fin 2 → A, (∀ j, x j ∈ r j) → x ∈ t i := by
    intro i
    have hi : t i ∈ Filter.pi fun j => 𝓝 (M₀ i j) := by rw [← nhds_pi]; exact ht i
    obtain ⟨J, r, hr, hJr⟩ := Filter.mem_pi'.1 hi
    exact ⟨r, hr, fun x hx => hJr fun j _ => hx j⟩
  choose r hr hrt using hrow
  refine ⟨r, hr, fun M hM => hIt fun i _ => hrt i (M i) fun j => hM i j⟩

theorem exists_finset_nat_forall_mem_of_mem_nhds_one
    (V : Set (GL (Fin 2) (AdeleRing (𝓞 K) K))) (hV : V ∈ 𝓝 (1 : GL (Fin 2) (AdeleRing (𝓞 K) K))) :
    ∃ (T : Finset (HeightOneSpectrum (𝓞 K))) (e : ℕ),
      ∀ g : GL (Fin 2) (AdeleRing (𝓞 K) K), glArch (𝓞 K) K g = 1 →
        (∀ (v : HeightOneSpectrum (𝓞 K)) (i j : Fin 2),
          ((g : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j).2 v ∈ v.adicCompletionIntegers K ∧
          (((g⁻¹ : GL (Fin 2) (AdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j).2 v
            ∈ v.adicCompletionIntegers K) →
        (∀ v ∈ T, ∀ i j : Fin 2,
          Valued.v (((g : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j).2 v
              - (1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) i j) ≤ WithZero.exp (-(e : ℤ)) ∧
          Valued.v ((((g⁻¹ : GL (Fin 2) (AdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j).2 v
              - (1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) i j) ≤ WithZero.exp (-(e : ℤ))) →
        g ∈ V := by
  classical

  set M := Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K) with hM
  rw [Units.isInducing_embedProduct.nhds_eq_comap] at hV
  obtain ⟨W, hW, hWV⟩ := Filter.mem_comap.1 hV
  have h1 : Units.embedProduct M 1 = ((1 : M), MulOpposite.op (1 : M)) := by
    simp [Units.embedProduct]
  rw [h1, mem_nhds_prod_iff] at hW
  obtain ⟨u₁, hu₁, u₂, hu₂, huW⟩ := hW
  have hu₂' : MulOpposite.op ⁻¹' u₂ ∈ 𝓝 (1 : M) :=
    MulOpposite.continuous_op.continuousAt.preimage_mem_nhds hu₂
  set W₁ : Set M := u₁ ∩ MulOpposite.op ⁻¹' u₂ with hW₁
  have hW₁ : W₁ ∈ 𝓝 (1 : M) := Filter.inter_mem hu₁ hu₂'
  have hkey : ∀ g : GL (Fin 2) (AdeleRing (𝓞 K) K), (g : M) ∈ W₁ →
      ((g⁻¹ : GL (Fin 2) (AdeleRing (𝓞 K) K)) : M) ∈ W₁ → g ∈ V := by
    intro g hg hgi
    apply hWV
    rw [Set.mem_preimage, Units.embedProduct_apply]
    exact huW (Set.mk_mem_prod hg.1 hgi.2)

  obtain ⟨E, hE, hEW⟩ := exists_entry_nhds_of_mem_nhds_matrix (1 : M) W₁ hW₁

  have hfin : ∀ i j : Fin 2, ∃ (T : Finset (HeightOneSpectrum (𝓞 K))) (e : ℕ),
      ∀ x : AdeleRing (𝓞 K) K, x.1 = ((1 : M) i j).1 →
        (∀ v, x.2 v - ((1 : M) i j).2 v ∈ v.adicCompletionIntegers K) →
        (∀ v ∈ T, Valued.v (x.2 v - ((1 : M) i j).2 v) ≤ WithZero.exp (-(e : ℤ))) → x ∈ E i j := by
    intro i j
    set c : AdeleRing (𝓞 K) K := (1 : M) i j with hc
    obtain ⟨Ea, hEa, Ef, hEf, hEE⟩ := mem_nhds_prod_iff.1 (hE i j)
    have hEf0 : (fun y : FiniteAdeleRing (𝓞 K) K => y + c.2) ⁻¹' Ef ∈ 𝓝 (0 : FiniteAdeleRing (𝓞 K) K) := by
      refine (continuous_add_const c.2).continuousAt.preimage_mem_nhds ?_
      rwa [zero_add]
    obtain ⟨T, e, hTe⟩ := exists_finset_nat_subset_of_mem_nhds_zero _ hEf0
    refine ⟨T, e, fun x hx1 hxi hxT => ?_⟩
    have hx : x = (x.1, x.2) := rfl
    rw [hx]
    refine hEE (Set.mk_mem_prod ?_ ?_)
    · rw [hx1]; exact mem_of_mem_nhds hEa
    · have h := hTe (x.2 - c.2) (fun v => hxi v) (fun v hv => hxT v hv)
      simpa using h
  choose T e hTe using hfin
  refine ⟨Finset.univ.biUnion fun p : Fin 2 × Fin 2 => T p.1 p.2,
    Finset.univ.sup fun p : Fin 2 × Fin 2 => e p.1 p.2, fun g hg hint hlev => ?_⟩

  have hone : ∀ (v : HeightOneSpectrum (𝓞 K)) (i j : Fin 2),
      ((1 : M) i j).2 v = (1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) i j := by
    intro v i j
    by_cases hij : i = j
    · subst hij; rw [Matrix.one_apply_eq, Matrix.one_apply_eq]; rfl
    · rw [Matrix.one_apply_ne hij, Matrix.one_apply_ne hij]; rfl
  have hone1 : ∀ i j : Fin 2, ((1 : M) i j).1 = (1 : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing K)) i j := by
    intro i j
    by_cases hij : i = j
    · subst hij; rw [Matrix.one_apply_eq, Matrix.one_apply_eq]; rfl
    · rw [Matrix.one_apply_ne hij, Matrix.one_apply_ne hij]; rfl
  have hmemT : ∀ (i j : Fin 2) (v : HeightOneSpectrum (𝓞 K)), v ∈ T i j →
      v ∈ Finset.univ.biUnion fun p : Fin 2 × Fin 2 => T p.1 p.2 := fun i j v hv =>
    Finset.mem_biUnion.2 ⟨(i, j), Finset.mem_univ _, hv⟩
  have hle : ∀ i j : Fin 2, e i j ≤ Finset.univ.sup fun p : Fin 2 × Fin 2 => e p.1 p.2 := fun i j =>
    Finset.le_sup (f := fun p : Fin 2 × Fin 2 => e p.1 p.2) (Finset.mem_univ (i, j))
  have hexp : ∀ i j : Fin 2, WithZero.exp (-((Finset.univ.sup fun p : Fin 2 × Fin 2 => e p.1 p.2 : ℕ) : ℤ))
      ≤ WithZero.exp (-(e i j : ℤ)) := by
    intro i j
    rw [WithZero.exp_le_exp, neg_le_neg_iff, Nat.cast_le]
    exact hle i j
  have hsub1 : ∀ (v : HeightOneSpectrum (𝓞 K)) (a : v.adicCompletion K) (b : v.adicCompletion K),
      a ∈ v.adicCompletionIntegers K → Valued.v b ≤ 1 → a - b ∈ v.adicCompletionIntegers K := by
    intro v a b ha hb
    exact (v.adicCompletionIntegers K).sub_mem ha ((HeightOneSpectrum.mem_adicCompletionIntegers _ _ _).2 hb)
  have hone_le : ∀ (v : HeightOneSpectrum (𝓞 K)) (i j : Fin 2),
      Valued.v ((1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) i j) ≤ 1 := by
    intro v i j
    by_cases hij : i = j
    · subst hij; simp
    · simp [Matrix.one_apply_ne hij]
  refine hkey g (hEW _ fun i j => ?_) (hEW _ fun i j => ?_)
  · refine hTe i j _ ?_ (fun v => ?_) (fun v hv => ?_)
    · rw [hone1, ← glArch_apply, hg]; rfl
    · rw [hone]; exact hsub1 v _ _ (hint v i j).1 (hone_le v i j)
    · rw [hone]; exact ((hlev v (hmemT i j v hv) i j).1).trans (hexp i j)
  · refine hTe i j _ ?_ (fun v => ?_) (fun v hv => ?_)
    · have hg' : glArch (𝓞 K) K g⁻¹ = 1 := by rw [map_inv, hg, inv_one]
      rw [hone1, ← glArch_apply, hg']; rfl
    · rw [hone]; exact hsub1 v _ _ (hint v i j).2 (hone_le v i j)
    · rw [hone]; exact ((hlev v (hmemT i j v hv) i j).2).trans (hexp i j)

end R4FiLevel

theorem solution
    (K : Type) [Field K] [NumberField K]
    (V : Set (GL (Fin 2) (AdeleRing (𝓞 K) K))) (_hV : V ∈ 𝓝 (1 : GL (Fin 2) (AdeleRing (𝓞 K) K))) :
    ∃ (T : Finset (HeightOneSpectrum (𝓞 K))) (e : ℕ),
      ∀ g : GL (Fin 2) (AdeleRing (𝓞 K) K), glArch (𝓞 K) K g = 1 →
        (∀ (v : HeightOneSpectrum (𝓞 K)) (i j : Fin 2),
          ((g : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j).2 v ∈ v.adicCompletionIntegers K ∧
          (((g⁻¹ : GL (Fin 2) (AdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j).2 v
            ∈ v.adicCompletionIntegers K) →
        (∀ v ∈ T, ∀ i j : Fin 2,
          Valued.v (((g : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j).2 v
              - (1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) i j) ≤ WithZero.exp (-(e : ℤ)) ∧
          Valued.v ((((g⁻¹ : GL (Fin 2) (AdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j).2 v
              - (1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) i j) ≤ WithZero.exp (-(e : ℤ))) →
        g ∈ V :=
  R4FiLevel.exists_finset_nat_forall_mem_of_mem_nhds_one V _hV
