import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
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
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Sheaves.Init
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Fintype.Units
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
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.ClassGroup
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Frobenius
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_LanglandsTunnell_ArtinFrobenius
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
namespace P2MW.S_NumberField_raySymbol_artinFrob_apply_eq_pow_absNorm_of_pow_eq_one

set_option autoImplicit false

noncomputable section

namespace CyclFrob

open NumberField IsDedekindDomain Deep.NTSupply LanglandsTunnell.P2.Artin
open scoped IsMulCommutative nonZeroDivisors

variable {K M : Type*} [Field K] [NumberField K] [Field M] [NumberField M] [Algebra K M]
  [IsGalois K M]

theorem artinFrob_apply_eq_pow (v : HeightOneSpectrum (𝓞 K)) (n : ℕ) (ζ : M) (hζ : ζ ^ n = 1)
    (hn : (n : 𝓞 K) ∉ v.asIdeal) :
    artinFrob K M v ζ = ζ ^ Ideal.absNorm v.asIdeal := by
  have hn0 : n ≠ 0 := by rintro rfl; exact hn (by simp)

  have hint : IsIntegral ℤ ζ := by
    refine ⟨Polynomial.X ^ n - 1, Polynomial.monic_X_pow_sub_C 1 hn0, ?_⟩
    simp [hζ]
  set ζ' : 𝓞 M := ⟨ζ, hint⟩ with hζ'
  have hz : (ζ' : M) = ζ := rfl
  have hζ'n : ζ' ^ n = 1 := by
    apply RingOfIntegers.coe_injective
    push_cast [hz]
    exact hζ
  set Q := primeAbove K M v
  have hnQ : (n : 𝓞 M) ∉ Q := by
    intro h
    apply hn
    have : (n : 𝓞 M) = algebraMap (𝓞 K) (𝓞 M) n := by simp
    rw [this] at h
    have h' : (n : 𝓞 K) ∈ Q.under (𝓞 K) := Ideal.mem_comap.mpr h
    rwa [under_primeAbove] at h'
  have H := isArithFrobAt_artinFrob K M v
  have happ := AlgHom.IsArithFrobAt.apply_of_pow_eq_one H hζ'n hnQ
  rw [under_primeAbove, MulSemiringAction.toAlgHom_apply] at happ
  have hcard : Nat.card (𝓞 K ⧸ v.asIdeal) = Ideal.absNorm v.asIdeal := by
    rw [Ideal.absNorm_apply, Submodule.cardQuot_apply]
  rw [hcard] at happ
  have h2 := congrArg (algebraMap (𝓞 M) M) happ
  rw [algebraMap.smul', AlgEquiv.smul_def, map_pow] at h2
  exact h2

omit [NumberField K] [NumberField M] [IsGalois K M] in

theorem pow_apply_eq (σ : M ≃ₐ[K] M) (ζ : M) (q : ℕ) (h : σ ζ = ζ ^ q) (k : ℕ) :
    (σ ^ k) ζ = ζ ^ q ^ k := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ, AlgEquiv.mul_apply, h, map_pow, ih, ← pow_mul, ← pow_succ]

variable [IsMulCommutative (M ≃ₐ[K] M)]

omit [NumberField K] [NumberField M] [IsGalois K M] in

theorem prod_pow_apply_eq (T : Finset (HeightOneSpectrum (𝓞 K))) (σ : HeightOneSpectrum (𝓞 K) → (M ≃ₐ[K] M))
    (q e : HeightOneSpectrum (𝓞 K) → ℕ) (ζ : M) (h : ∀ v ∈ T, σ v ζ = ζ ^ q v) :
    (∏ v ∈ T, σ v ^ e v) ζ = ζ ^ ∏ v ∈ T, q v ^ e v := by
  classical
  induction T using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.prod_insert ha, Finset.prod_insert ha, AlgEquiv.mul_apply,
      ih (fun v hv => h v (Finset.mem_insert_of_mem hv)), map_pow,
      pow_apply_eq (σ a) ζ (q a) (h a (Finset.mem_insert_self a s)) (e a), ← pow_mul]

theorem main (n : ℕ) (ζ : M) (hζ : ζ ^ n = 1) (α : 𝓞 K) (hα : α ≠ 0)
    (hcop : ∀ v : HeightOneSpectrum (𝓞 K), α ∈ v.asIdeal → (n : 𝓞 K) ∉ v.asIdeal) :
    raySymbol K (artinFrob K M) (((Ideal.span {α} : Ideal (𝓞 K)) : FractionalIdeal (𝓞 K)⁰ K)) ζ
      = ζ ^ Ideal.absNorm (Ideal.span ({α} : Set (𝓞 K))) := by
  classical
  set I : Ideal (𝓞 K) := Ideal.span {α} with hI
  have hI0 : I ≠ 0 := by
    rw [hI, Ne, Ideal.zero_eq_bot, Ideal.span_singleton_eq_bot]; exact hα

  let e : HeightOneSpectrum (𝓞 K) → ℕ := fun v =>
    (Associates.mk v.asIdeal).count (Associates.mk I).factors
  have he_dvd : ∀ v : HeightOneSpectrum (𝓞 K), e v ≠ 0 → v.asIdeal ∣ I := fun v hv =>
    (Associates.count_ne_zero_iff_dvd hI0 v.irreducible).mp hv

  set T := (Ideal.finite_factors hI0).toFinset with hT
  have hmemT : ∀ v : HeightOneSpectrum (𝓞 K), e v ≠ 0 → v ∈ T := fun v hv => by
    rw [hT, Set.Finite.mem_toFinset]; exact he_dvd v hv

  have hray : raySymbol K (artinFrob K M) ((I : FractionalIdeal (𝓞 K)⁰ K)) =
      ∏ v ∈ T, artinFrob K M v ^ e v := by
    unfold raySymbol
    rw [finprod_eq_prod_of_mulSupport_subset _ (s := T)]
    · refine Finset.prod_congr rfl fun v _ => ?_
      rw [FractionalIdeal.count_coe K v hI0, zpow_natCast]
    · intro v hv
      rw [Function.mem_mulSupport, FractionalIdeal.count_coe K v hI0, zpow_natCast] at hv
      exact hmemT v (fun h => hv (by rw [show (Associates.mk v.asIdeal).count
        (Associates.mk I).factors = e v from rfl, h, pow_zero]))

  have hnorm : Ideal.absNorm I = ∏ v ∈ T, Ideal.absNorm v.asIdeal ^ e v := by
    conv_lhs => rw [← Ideal.finprod_heightOneSpectrum_factorization hI0]
    rw [finprod_eq_prod_of_mulSupport_subset _ (s := T)]
    · rw [map_prod]
      refine Finset.prod_congr rfl fun v _ => ?_
      rw [HeightOneSpectrum.maxPowDividing, map_pow]
    · intro v hv
      rw [Function.mem_mulSupport, HeightOneSpectrum.maxPowDividing] at hv
      exact hmemT v (fun h => hv (by rw [show (Associates.mk v.asIdeal).count
        (Associates.mk I).factors = e v from rfl, h, pow_zero]))
  rw [hray, hnorm]
  refine prod_pow_apply_eq T (artinFrob K M) (fun v => Ideal.absNorm v.asIdeal) e ζ ?_
  intro v hv
  rw [hT, Set.Finite.mem_toFinset, Set.mem_setOf_eq] at hv
  refine artinFrob_apply_eq_pow v n ζ hζ (hcop v ?_)
  exact Ideal.le_of_dvd hv (Ideal.subset_span (Set.mem_singleton α))

end CyclFrob

end

open NumberField IsDedekindDomain Deep.NTSupply LanglandsTunnell.P2.Artin
open scoped IsMulCommutative nonZeroDivisors

universe u v

theorem solution
    (K : Type u) (M : Type v) [Field K] [NumberField K] [Field M] [NumberField M] [Algebra K M]
    [IsGalois K M] [IsMulCommutative (M ≃ₐ[K] M)]
    (n : ℕ) (ζ : M) (hζ : ζ ^ n = 1) (α : 𝓞 K) (hα : α ≠ 0)
    (hcop : ∀ v : HeightOneSpectrum (𝓞 K), α ∈ v.asIdeal → (n : 𝓞 K) ∉ v.asIdeal) :
    raySymbol K (artinFrob K M) (((Ideal.span {α} : Ideal (𝓞 K)) : FractionalIdeal (𝓞 K)⁰ K)) ζ
      = ζ ^ Ideal.absNorm (Ideal.span ({α} : Set (𝓞 K))) :=
  CyclFrob.main n ζ hζ α hα hcop
