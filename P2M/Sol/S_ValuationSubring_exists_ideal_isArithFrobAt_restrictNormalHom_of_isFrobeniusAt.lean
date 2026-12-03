import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.Valuation.LocalSubring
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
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
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Frobenius
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Smooth.StandardSmoothCotangent
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.ModCases
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_EllipticCurve_FrobeniusTrace
import Definitions.Def_FLTPrelim_Ramification
import Definitions.Def_TaylorWiles_Primes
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
namespace P2MW.S_ValuationSubring_exists_ideal_isArithFrobAt_restrictNormalHom_of_isFrobeniusAt

set_option autoImplicit false

open scoped NumberField Pointwise

namespace FrobDictEngine

open NumberField ValuationSubring

section Place

variable {L : Type*} [Field L]

theorem natCast_mem_maximalIdeal (A : ValuationSubring L) {q : ℕ} (hA : A.LiesOverPrime q) :
    (q : A) ∈ IsLocalRing.maximalIdeal A := by
  rw [← coe_mem_nonunits_iff]
  exact hA

variable {K : Type*} [Field K] [Algebra K L]

theorem smul_sub_pow_mem_nonunits {A : ValuationSubring L} {σ : L ≃ₐ[K] L} {q : ℕ}
    (h : A.IsFrobeniusAt σ q) {x : L} (hx : x ∈ A) : σ x - x ^ q ∈ A.nonunits := by
  set a : A := ⟨x, hx⟩ with ha
  set g : A.decompositionSubgroup K := ⟨σ, h.mem_decompositionSubgroup⟩ with hg
  have h1 : IsLocalRing.residue A (g • a) = IsLocalRing.residue A (a ^ q) := by
    rw [map_pow, IsLocalRing.ResidueField.residue_smul]
    exact h.smul_residue_eq (IsLocalRing.residue A a)
  have h2 : g • a - a ^ q ∈ IsLocalRing.maximalIdeal A := by
    have h0 : IsLocalRing.residue A (g • a - a ^ q) = 0 := by
      rw [map_sub, h1, sub_self]
    exact Ideal.Quotient.eq_zero_iff_mem.mp h0
  have hcoe : ((g • a - a ^ q : A) : L) = σ x - x ^ q := rfl
  have := (coe_mem_nonunits_iff (A := A)).mpr h2
  rwa [hcoe] at this

end Place

section PlaceIdeal

variable {L : Type*} [Field L] (A : ValuationSubring L) (F : Type*) [Field F] [Algebra F L]

theorem algebraMap_ringOfIntegers_mem (x : 𝓞 F) :
    algebraMap F L (algebraMap (𝓞 F) F x) ∈ A := by
  have hint : IsIntegral ℤ (algebraMap F L (algebraMap (𝓞 F) F x)) :=
    (RingOfIntegers.isIntegral_coe x).map ((algebraMap F L).toIntAlgHom)
  haveI : IsScalarTower ℤ A L := IsScalarTower.of_algebraMap_eq fun n => by
    simp only [algebraMap_int_eq, eq_intCast, map_intCast]
  have hintA : IsIntegral A (algebraMap F L (algebraMap (𝓞 F) F x)) := hint.tower_top
  obtain ⟨a, ha⟩ := IsIntegrallyClosed.isIntegral_iff.mp hintA
  exact ha ▸ a.2

noncomputable def placeIdealHom : 𝓞 F →+* A :=
  ((algebraMap F L).comp (algebraMap (𝓞 F) F)).codRestrict A.toSubring
    (algebraMap_ringOfIntegers_mem A F)

theorem coe_placeIdealHom_apply (x : 𝓞 F) :
    (placeIdealHom A F x : L) = algebraMap F L (algebraMap (𝓞 F) F x) := rfl

noncomputable def placeIdeal : Ideal (𝓞 F) :=
  (IsLocalRing.maximalIdeal A).comap (placeIdealHom A F)

theorem mem_placeIdeal_iff {x : 𝓞 F} :
    x ∈ placeIdeal A F ↔ algebraMap F L (algebraMap (𝓞 F) F x) ∈ A.nonunits := by
  unfold placeIdeal
  rw [Ideal.mem_comap, ← coe_mem_nonunits_iff, coe_placeIdealHom_apply]

theorem placeIdeal_isPrime : (placeIdeal A F).IsPrime := by
  unfold placeIdeal
  haveI : (IsLocalRing.maximalIdeal A).IsPrime := (IsLocalRing.maximalIdeal.isMaximal A).isPrime
  exact Ideal.IsPrime.comap _

variable {q : ℕ}

theorem natCast_mem_placeIdeal (hA : A.LiesOverPrime q) : (q : 𝓞 F) ∈ placeIdeal A F := by
  unfold placeIdeal
  rw [Ideal.mem_comap, map_natCast]
  exact natCast_mem_maximalIdeal A hA

theorem placeIdeal_ne_bot [NumberField F] (hq : q.Prime) (hA : A.LiesOverPrime q) :
    placeIdeal A F ≠ ⊥ := by
  intro hbot
  have hq0 : (q : 𝓞 F) ≠ 0 := Nat.cast_ne_zero.mpr hq.ne_zero
  exact hq0 (by simpa [hbot] using natCast_mem_placeIdeal A F hA)

theorem placeIdeal_isMaximal [NumberField F] (hq : q.Prime) (hA : A.LiesOverPrime q) :
    (placeIdeal A F).IsMaximal :=
  Ideal.IsPrime.isMaximal (placeIdeal_isPrime A F) (placeIdeal_ne_bot A F hq hA)

theorem placeIdeal_under_eq (hq : q.Prime) (hA : A.LiesOverPrime q) :
    (placeIdeal A F).under ℤ = FrobeniusDensity.ratPrimeIdeal q := by
  haveI : Fact q.Prime := ⟨hq⟩
  have h1 : FrobeniusDensity.ratPrimeIdeal q ≤ (placeIdeal A F).under ℤ := by
    rw [FrobeniusDensity.ratPrimeIdeal, Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe,
      Ideal.under, Ideal.mem_comap]
    have hcast : algebraMap ℤ (𝓞 F) ((q : ℕ) : ℤ) = ((q : ℕ) : 𝓞 F) := by
      push_cast
      rfl
    rw [hcast]
    exact natCast_mem_placeIdeal A F hA
  have h2 : ((placeIdeal A F).under ℤ).IsPrime := by
    haveI := placeIdeal_isPrime A F
    rw [Ideal.under]
    exact Ideal.IsPrime.comap _
  exact ((FrobeniusDensity.isMaximal_ratPrimeIdeal q).eq_of_le h2.ne_top h1).symm

theorem placeIdeal_liesOver (hq : q.Prime) (hA : A.LiesOverPrime q) :
    (placeIdeal A F).LiesOver (FrobeniusDensity.ratPrimeIdeal q) :=
  ⟨(placeIdeal_under_eq A F hq hA).symm⟩

theorem card_quotient_under (hq : q.Prime) (hA : A.LiesOverPrime q) :
    Nat.card (ℤ ⧸ (placeIdeal A F).under ℤ) = q := by
  rw [placeIdeal_under_eq A F hq hA, FrobeniusDensity.ratPrimeIdeal, Nat.card_congr
    (Int.quotientSpanNatEquivZMod q).toEquiv, Nat.card_zmod]

end PlaceIdeal

section Restriction

variable {L : Type*} [Field L] [Algebra ℚ L]
variable (F : Type*) [Field F] [Algebra ℚ F] [Algebra F L] [IsScalarTower ℚ F L] [Normal ℚ F]
  [NumberField F]
variable (A : ValuationSubring L)

omit [NumberField F] in

theorem isArithFrobAt_restrictNormalHom {ℓ : ℕ} (hℓ : ℓ.Prime)
    (hA : A.LiesOverPrime ℓ) {τ : L ≃ₐ[ℚ] L} (hτ : A.IsFrobeniusAt τ ℓ) :
    IsArithFrobAt ℤ (AlgEquiv.restrictNormalHom F τ) (placeIdeal A F) := by
  intro x
  rw [card_quotient_under A F hℓ hA, mem_placeIdeal_iff]
  have hsmul : algebraMap (𝓞 F) F
      (MulSemiringAction.toAlgHom ℤ (𝓞 F) (AlgEquiv.restrictNormalHom F τ) x) =
      AlgEquiv.restrictNormalHom F τ (algebraMap (𝓞 F) F x) := rfl
  have hrestrict : algebraMap F L (AlgEquiv.restrictNormalHom F τ (algebraMap (𝓞 F) F x)) =
      τ (algebraMap F L (algebraMap (𝓞 F) F x)) := by
    have h : AlgEquiv.restrictNormalHom F τ (algebraMap (𝓞 F) F x)
        = τ.restrictNormal F (algebraMap (𝓞 F) F x) := rfl
    rw [h, AlgEquiv.restrictNormal_commutes]
  rw [map_sub, map_pow, map_sub, map_pow, hsmul, hrestrict]
  exact smul_sub_pow_mem_nonunits hτ (algebraMap_ringOfIntegers_mem A F x)

end Restriction

end FrobDictEngine

open scoped NumberField in
open FrobDictEngine in
theorem solution
    {L : Type*} [Field L] [Algebra ℚ L]
    (F : Type*) [Field F] [Algebra ℚ F] [NumberField F] [Algebra F L] [IsScalarTower ℚ F L]
    [Normal ℚ F]
    (A : ValuationSubring L) {ℓ : ℕ} (hℓ : ℓ.Prime) (hA : A.LiesOverPrime ℓ)
    {τ : L ≃ₐ[ℚ] L} (hτ : A.IsFrobeniusAt τ ℓ) :
    ∃ Q : Ideal (𝓞 F),
      (∀ x : 𝓞 F, x ∈ Q ↔ algebraMap F L (algebraMap (𝓞 F) F x) ∈ A.nonunits) ∧
      Q.IsMaximal ∧ Q.LiesOver (FrobeniusDensity.ratPrimeIdeal ℓ) ∧ Finite (𝓞 F ⧸ Q) ∧
      IsArithFrobAt ℤ (AlgEquiv.restrictNormalHom F τ) Q := by
  refine ⟨placeIdeal A F, fun x => mem_placeIdeal_iff A F, placeIdeal_isMaximal A F hℓ hA,
    placeIdeal_liesOver A F hℓ hA, ?_, isArithFrobAt_restrictNormalHom F A hℓ hA hτ⟩
  exact Ideal.finiteQuotientOfFreeOfNeBot _ (placeIdeal_ne_bot A F hℓ hA)
