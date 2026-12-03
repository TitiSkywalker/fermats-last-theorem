import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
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
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_M4aHerbrand_IdeleClassVocab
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
namespace P2MW.S_M4aHerbrand_IdeleGaloisDescent_bijective_act_sub_algebraMap_mul_of_norm_ne_one

set_option autoImplicit false

noncomputable section

namespace R1HypL45

open NumberField Finset

section Galois

variable {E F : Type*} [Field E] [Field F] [Algebra E F] [FiniteDimensional E F] [IsGalois E F]
  {σ : F ≃ₐ[E] F}

theorem orderOf_eq_finrank (hgen : ∀ τ : F ≃ₐ[E] F, τ ∈ Subgroup.zpowers σ) :
    orderOf σ = Module.finrank E F := by
  rw [orderOf_eq_card_of_forall_mem_zpowers hgen, IsGalois.card_aut_eq_finrank]

theorem pow_finrank_eq_one (hgen : ∀ τ : F ≃ₐ[E] F, τ ∈ Subgroup.zpowers σ) :
    σ ^ Module.finrank E F = 1 := by
  rw [← orderOf_eq_finrank hgen, pow_orderOf_eq_one]

theorem prod_algEquiv_eq_prod_range (hgen : ∀ τ : F ≃ₐ[E] F, τ ∈ Subgroup.zpowers σ)
    {M : Type*} [CommMonoid M] (f : (F ≃ₐ[E] F) → M) :
    ∏ τ : F ≃ₐ[E] F, f τ = ∏ i ∈ Finset.range (Module.finrank E F), f (σ ^ i) := by
  classical
  have horder := orderOf_eq_finrank hgen
  have hinj : Function.Injective fun i : Fin (orderOf σ) => σ ^ (i : ℕ) := by
    intro i j hij
    exact Fin.ext (pow_injOn_Iio_orderOf i.2 j.2 hij)
  have hbij : Function.Bijective fun i : Fin (orderOf σ) => σ ^ (i : ℕ) := by
    rw [Fintype.bijective_iff_injective_and_card]
    exact ⟨hinj, by rw [Fintype.card_fin, horder, ← Nat.card_eq_fintype_card, IsGalois.card_aut_eq_finrank]⟩
  rw [← Fintype.prod_bijective _ hbij (fun i => f (σ ^ (i : ℕ))) f (fun _ => rfl),
    ← horder, ← Fin.prod_univ_eq_prod_range]

theorem prod_range_iterate_eq_algebraMap_norm (hgen : ∀ τ : F ≃ₐ[E] F, τ ∈ Subgroup.zpowers σ)
    (a : F) :
    ∏ i ∈ Finset.range (Module.finrank E F), (⇑σ)^[i] a = algebraMap E F (Algebra.norm E a) := by
  rw [Algebra.norm_eq_prod_automorphisms, prod_algEquiv_eq_prod_range hgen]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [AlgEquiv.coe_pow]

theorem forall_mem_zpowers_symm (hgen : ∀ τ : F ≃ₐ[E] F, τ ∈ Subgroup.zpowers σ) :
    ∀ τ : F ≃ₐ[E] F, τ ∈ Subgroup.zpowers σ.symm := by
  intro τ
  have h : σ.symm = σ⁻¹ := (AlgEquiv.aut_inv σ).symm
  rw [h, Subgroup.zpowers_inv]
  exact hgen τ

end Galois

section Descent

variable {R E F : Type*} [CommRing R] [IsDedekindDomain R] [Field E] [Field F]
  [Algebra R F] [IsFractionRing R F] [Algebra E F]
  (D : M4aHerbrand.IdeleGaloisDescent R E F) (σ : F ≃ₐ[E] F)

local notation "𝔸" => AdeleRing R F

def θ : 𝔸 → 𝔸 := fun s => (D.act σ : RingAut 𝔸) s

def ι : F →+* 𝔸 := algebraMap F 𝔸

theorem θ_sub (s t : 𝔸) : θ D σ (s - t) = θ D σ s - θ D σ t := map_sub _ s t

theorem θ_mul (s t : 𝔸) : θ D σ (s * t) = θ D σ s * θ D σ t := map_mul _ s t

theorem θ_sum {ι' : Type*} (s : Finset ι') (f : ι' → 𝔸) :
    θ D σ (∑ i ∈ s, f i) = ∑ i ∈ s, θ D σ (f i) := map_sum _ f s

theorem θ_ι (x : F) : θ D σ (ι x) = ι (σ x) := D.compat σ x

theorem θ_ι_mul (x : F) (s : 𝔸) : θ D σ (ι x * s) = ι (σ x) * θ D σ s := by
  rw [θ_mul, θ_ι]

theorem act_pow_apply (k : ℕ) (s : 𝔸) : (D.act (σ ^ k) : RingAut 𝔸) s = (θ D σ)^[k] s := by
  induction k generalizing s with
  | zero =>
      rw [pow_zero, map_one, Function.iterate_zero, id_eq]
      rfl
  | succ k ih =>
      rw [pow_succ, map_mul, Function.iterate_succ_apply']
      change (D.act (σ ^ k) : RingAut 𝔸) ((D.act σ : RingAut 𝔸) s) = _
      rw [ih]

      exact (Function.iterate_succ_apply' (θ D σ) k s ▸ Function.iterate_succ_apply (θ D σ) k s ▸ rfl)

variable [FiniteDimensional E F] [IsGalois E F]

theorem iterate_θ_finrank {σ : F ≃ₐ[E] F} (hgen : ∀ τ : F ≃ₐ[E] F, τ ∈ Subgroup.zpowers σ) (s : 𝔸) :
    (θ D σ)^[Module.finrank E F] s = s := by
  rw [← act_pow_apply, pow_finrank_eq_one hgen, map_one]
  rfl

end Descent

section Main

variable {R E F : Type*} [CommRing R] [IsDedekindDomain R] [Field E] [Field F]
  [Algebra R F] [IsFractionRing R F] [Algebra E F] [FiniteDimensional E F] [IsGalois E F]
  (D : M4aHerbrand.IdeleGaloisDescent R E F) {σ : F ≃ₐ[E] F}

local notation "𝔸" => AdeleRing R F

def T (σ : F ≃ₐ[E] F) (c : F) (s : 𝔸) : 𝔸 := θ D σ s - ι c * s

theorem T_apply (σ : F ≃ₐ[E] F) (c : F) (s : 𝔸) : T D σ c s = θ D σ s - ι c * s := rfl

theorem T_sub (σ : F ≃ₐ[E] F) (c : F) (s t : 𝔸) : T D σ c (s - t) = T D σ c s - T D σ c t := by
  simp only [T_apply, θ_sub, mul_sub]; abel

theorem T_ι_mul_of_fixed (σ : F ≃ₐ[E] F) (c : F) {y : F} (hy : σ y = y) (s : 𝔸) :
    T D σ c (ι y * s) = ι y * T D σ c s := by
  rw [T_apply, T_apply, θ_ι_mul, hy, mul_sub, ← mul_assoc, ← mul_assoc, mul_comm (ι c) (ι y)]

theorem iterate_θ_eq_of_θ_eq (σ : F ≃ₐ[E] F) {c : F} {s : 𝔸} (h : θ D σ s = ι c * s) (k : ℕ) :
    (θ D σ)^[k] s = ι (∏ i ∈ Finset.range k, (⇑σ)^[i] c) * s := by
  induction k with
  | zero => simp [ι]
  | succ k ih =>
      rw [Function.iterate_succ_apply', ih, θ_ι_mul, h, ← mul_assoc, ← map_mul]
      congr 2
      rw [prod_range_succ', map_prod]
      congr 1
      refine prod_congr rfl fun i _ => ?_
      rw [Function.iterate_succ_apply']

theorem T_injective (hgen : ∀ τ : F ≃ₐ[E] F, τ ∈ Subgroup.zpowers σ) {c : F}
    (hc : Algebra.norm E c ≠ 1) : Function.Injective (T D σ c) := by
  intro s t hst
  have h0 : T D σ c (s - t) = 0 := by rw [T_sub, hst, sub_self]
  set r := s - t with hr
  have hθ : θ D σ r = ι c * r := sub_eq_zero.mp h0
  have hn := iterate_θ_eq_of_θ_eq D σ hθ (Module.finrank E F)
  rw [iterate_θ_finrank D hgen, prod_range_iterate_eq_algebraMap_norm hgen] at hn

  have h1 : ι (F := F) (R := R) (algebraMap E F (Algebra.norm E c - 1)) * r = 0 := by
    rw [map_sub, map_one, map_sub, map_one, sub_mul, one_mul, ← hn, sub_self]
  have hunit : IsUnit (ι (F := F) (R := R) (algebraMap E F (Algebra.norm E c - 1))) :=
    (IsUnit.mk0 _ (sub_ne_zero.mpr hc)).map _ |>.map _
  have hr0 : r = 0 := by
    have := congrArg (fun a => hunit.unit⁻¹.val * a) h1
    simpa only [mul_zero, ← mul_assoc, IsUnit.val_inv_mul, one_mul] using this
  exact sub_eq_zero.mp hr0

def g (σ : F ≃ₐ[E] F) (c : F) : ℕ → F
  | 0 => 1
  | k + 1 => σ.symm (c * g σ c k)

theorem g_zero (σ : F ≃ₐ[E] F) (c : F) : g σ c 0 = 1 := rfl

theorem g_succ (σ : F ≃ₐ[E] F) (c : F) (k : ℕ) : g σ c (k + 1) = σ.symm (c * g σ c k) := rfl

theorem σ_g_succ (σ : F ≃ₐ[E] F) (c : F) (k : ℕ) : σ (g σ c (k + 1)) = c * g σ c k := by
  rw [g_succ, AlgEquiv.apply_symm_apply]

theorem g_eq_prod (σ : F ≃ₐ[E] F) (c : F) (k : ℕ) :
    g σ c k = ∏ i ∈ Finset.range k, (⇑σ.symm)^[i + 1] c := by
  induction k with
  | zero => simp [g_zero]
  | succ k ih =>
      rw [g_succ, ih, map_mul, map_prod, prod_range_succ', mul_comm]
      congr 1
      refine prod_congr rfl fun i _ => ?_
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', Function.iterate_succ_apply']

theorem c_mul_g_eq_norm (hgen : ∀ τ : F ≃ₐ[E] F, τ ∈ Subgroup.zpowers σ) (c : F) {m : ℕ}
    (hm : m + 1 = Module.finrank E F) :
    c * g σ c m = algebraMap E F (Algebra.norm E c) := by
  rw [g_eq_prod, ← prod_range_iterate_eq_algebraMap_norm (forall_mem_zpowers_symm hgen) c, ← hm,
    prod_range_succ']
  simp only [Function.iterate_zero, id_eq]
  rw [mul_comm]

def S (σ : F ≃ₐ[E] F) (c : F) (m : ℕ) (t : 𝔸) : 𝔸 :=
  ∑ k ∈ Finset.range (m + 1), ι (g σ c k) * (θ D σ)^[m - k] t

theorem T_S (hgen : ∀ τ : F ≃ₐ[E] F, τ ∈ Subgroup.zpowers σ) (c : F) {m : ℕ}
    (hm : m + 1 = Module.finrank E F) (t : 𝔸) :
    T D σ c (S D σ c m t) = ι (1 - algebraMap E F (Algebra.norm E c)) * t := by

  set a : ℕ → 𝔸 := fun k => ι (σ (g σ c k)) * (θ D σ)^[m + 1 - k] t with ha
  set b : ℕ → 𝔸 := fun k => ι (c * g σ c k) * (θ D σ)^[m - k] t with hb
  have hθS : θ D σ (S D σ c m t) = ∑ k ∈ Finset.range (m + 1), a k := by
    rw [S, θ_sum]
    refine sum_congr rfl fun k hk => ?_
    rw [θ_ι_mul, ha]
    simp only
    congr 1
    rw [← Function.iterate_succ_apply' (θ D σ)]
    congr 1
    have hk' : k < m + 1 := mem_range.mp hk
    omega
  have hcS : ι c * S D σ c m t = ∑ k ∈ Finset.range (m + 1), b k := by
    rw [S, mul_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [hb]
    simp only
    rw [map_mul, mul_assoc]

  have hshift : ∀ k ∈ Finset.range m, a (k + 1) = b k := by
    intro k hk
    rw [ha, hb]
    simp only
    rw [σ_g_succ]
    congr 2
    have hk' : k < m := mem_range.mp hk
    omega
  rw [T_apply, hθS, hcS, sum_range_succ' a m, sum_range_succ b m]
  rw [sum_congr rfl hshift]

  have e1 : (∑ k ∈ Finset.range m, b k + a 0) - (∑ k ∈ Finset.range m, b k + b m) = a 0 - b m := by abel
  rw [e1, ha, hb]
  simp only
  rw [g_zero, map_one, map_one, one_mul, Nat.sub_zero, hm, iterate_θ_finrank D hgen, Nat.sub_self,
    Function.iterate_zero, id_eq, c_mul_g_eq_norm hgen c hm, map_sub, map_one, sub_mul, one_mul]

theorem T_surjective (hgen : ∀ τ : F ≃ₐ[E] F, τ ∈ Subgroup.zpowers σ) {c : F}
    (hc : Algebra.norm E c ≠ 1) : Function.Surjective (T D σ c) := by
  obtain ⟨m, hm⟩ : ∃ m : ℕ, m + 1 = Module.finrank E F :=
    ⟨Module.finrank E F - 1, Nat.sub_add_cancel Module.finrank_pos⟩
  intro t
  set e : E := 1 - Algebra.norm E c with he
  have he0 : e ≠ 0 := sub_ne_zero.mpr (Ne.symm hc)
  refine ⟨ι (algebraMap E F e⁻¹) * S D σ c m t, ?_⟩
  rw [T_ι_mul_of_fixed D σ c (σ.commutes _), T_S D hgen c hm, ← mul_assoc, ← map_mul]
  have : algebraMap E F e⁻¹ * (1 - algebraMap E F (Algebra.norm E c)) = 1 := by
    rw [← map_one (algebraMap E F), ← map_sub, ← he, ← map_mul, inv_mul_cancel₀ he0]
  rw [this, map_one, one_mul]

theorem main (hgen : ∀ τ : F ≃ₐ[E] F, τ ∈ Subgroup.zpowers σ) (c : F) (hc : Algebra.norm E c ≠ 1) :
    Function.Bijective fun s : 𝔸 => (D.act σ : RingAut 𝔸) s - algebraMap F 𝔸 c * s :=
  ⟨T_injective D hgen hc, T_surjective D hgen hc⟩

end Main

end R1HypL45

end

open NumberField in
theorem solution
    {R E F : Type*} [CommRing R] [IsDedekindDomain R] [Field E] [Field F]
    [Algebra R F] [IsFractionRing R F] [Algebra E F] [FiniteDimensional E F] [IsGalois E F]
    (D : M4aHerbrand.IdeleGaloisDescent R E F)
    {σ : F ≃ₐ[E] F} (hgen : ∀ τ : F ≃ₐ[E] F, τ ∈ Subgroup.zpowers σ)
    (c : F) (hc : Algebra.norm E c ≠ 1) :
    Function.Bijective fun s : AdeleRing R F =>
      (D.act σ : RingAut (AdeleRing R F)) s - algebraMap F (AdeleRing R F) c * s :=
  R1HypL45.main D hgen c hc
