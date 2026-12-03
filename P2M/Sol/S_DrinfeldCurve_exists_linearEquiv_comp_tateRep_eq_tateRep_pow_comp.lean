import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Evaluation
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.AdicCompletion.RingHom
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ModCases
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_DrinfeldCurve_TateRep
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
namespace P2MW.S_DrinfeldCurve_exists_linearEquiv_comp_tateRep_eq_tateRep_pow_comp

set_option autoImplicit false

open scoped TensorProduct

noncomputable section

namespace DrinfeldFrobTwist

open MvPolynomial DrinfeldCurve AlgebraicCurve

variable (q : ℕ) [Fact q.Prime] (k : Type) [Field k] [PerfectField k] [Algebra (GaloisField q 2) k]

omit [PerfectField k] in
theorem charP_k : CharP k q :=
  charP_of_injective_algebraMap (algebraMap (GaloisField q 2) k).injective q

omit [PerfectField k] in
theorem expChar_k : ExpChar k q :=
  haveI := charP_k q k
  ExpChar.prime (Fact.out : q.Prime)

attribute [local instance] expChar_k

def σ : k ≃+* k := frobeniusEquiv k q

theorem σ_apply (a : k) : σ q k a = a ^ q :=
  frobeniusEquiv_apply k q a

theorem σ_ofZMod (a : ZMod q) : σ q k (ofZMod q k a) = ofZMod q k a := by
  rw [σ_apply, ofZMod_pow_card]

theorem σ_scalarOf (α : (GaloisField q 2)ˣ) : σ q k (scalarOf q k α) = scalarOf q k (α ^ q) := by
  rw [σ_apply, scalarOf, scalarOf, Units.val_pow_eq_pow_val, map_pow]

def FrP : MvPolynomial (Fin 2) k ≃+* MvPolynomial (Fin 2) k := mapEquiv (Fin 2) (σ q k)

theorem FrP_apply (f : MvPolynomial (Fin 2) k) : FrP q k f = map (σ q k : k →+* k) f := rfl

theorem FrP_C (a : k) : FrP q k (C a) = C (σ q k a) := by
  rw [FrP_apply, map_C]; rfl

theorem FrP_X (i : Fin 2) : FrP q k (X i) = X i := by
  rw [FrP_apply, map_X]

theorem FrP_drinfeldPoly_sub_one : FrP q k (drinfeldPoly q k - 1) = drinfeldPoly q k - 1 := by
  simp only [drinfeldPoly, map_sub, map_mul, map_pow, FrP_X, map_one]

theorem drinfeldIdeal_eq_map :
    drinfeldIdeal q k = (drinfeldIdeal q k).map (FrP q k : MvPolynomial (Fin 2) k →+* MvPolynomial (Fin 2) k) := by
  rw [drinfeldIdeal, Ideal.map_span, Set.image_singleton, RingHom.coe_coe, FrP_drinfeldPoly_sub_one]

def FrC : CoordRing q k ≃+* CoordRing q k :=
  Ideal.quotientEquiv (drinfeldIdeal q k) (drinfeldIdeal q k) (FrP q k) (drinfeldIdeal_eq_map q k)

theorem FrC_mk (f : MvPolynomial (Fin 2) k) : FrC q k (DrinfeldCurve.mk q k f) = DrinfeldCurve.mk q k (FrP q k f) :=
  Ideal.quotientEquiv_mk _ _ _ _ f

local notation "D" => drinfeldFunctionField q k

def FrD : D ≃+* D := IsFractionRing.ringEquivOfRingEquiv (FrC q k)

theorem FrD_algebraMap (a : CoordRing q k) :
    FrD q k (algebraMap (CoordRing q k) D a) = algebraMap (CoordRing q k) D (FrC q k a) :=
  IsFractionRing.ringEquivOfRingEquiv_algebraMap _ a

theorem FrD_algebraMap_base (a : k) : FrD q k (algebraMap k D a) = algebraMap k D (σ q k a) := by
  rw [IsScalarTower.algebraMap_apply k (CoordRing q k) D, FrD_algebraMap,
    IsScalarTower.algebraMap_apply k (CoordRing q k) D]
  congr 1
  show FrC q k (DrinfeldCurve.mk q k (C a)) = DrinfeldCurve.mk q k (C (σ q k a))
  rw [FrC_mk, FrP_C]

section Conj

variable {q k}
variable (g : Matrix.GeneralLinearGroup (Fin 2) (ZMod q)) (α : (GaloisField q 2)ˣ)
  (h : (g, α) ∈ hSubgroup q) (h' : (g, α ^ q) ∈ hSubgroup q)

theorem FrP_comp_scale_subst :
    ((FrP q k : MvPolynomial (Fin 2) k →+* MvPolynomial (Fin 2) k).comp
        ((scalePoly k (scalarOf q k α)).comp (substPoly q k (g : Matrix (Fin 2) (Fin 2) (ZMod q)))).toRingHom) =
      ((scalePoly k (scalarOf q k (α ^ q))).comp
          (substPoly q k (g : Matrix (Fin 2) (Fin 2) (ZMod q)))).toRingHom.comp
        (FrP q k : MvPolynomial (Fin 2) k →+* MvPolynomial (Fin 2) k) := by
  apply MvPolynomial.ringHom_ext
  · intro r
    simp only [RingHom.comp_apply, AlgHom.toRingHom_eq_coe, RingHom.coe_coe,
      AlgHom.comp_apply, MvPolynomial.algHom_C, MvPolynomial.algebraMap_eq, FrP_C]
  · intro j
    simp only [RingHom.comp_apply, AlgHom.toRingHom_eq_coe, RingHom.coe_coe,
      AlgHom.comp_apply, substPoly_X, map_sum, map_mul, MvPolynomial.algHom_C, MvPolynomial.algebraMap_eq,
      scalePoly_X, FrP_C, FrP_X, σ_ofZMod, σ_scalarOf]

include h h' in
theorem FrC_hAction (a : CoordRing q k) :
    FrC q k (hAction q k ⟨(g, α), h⟩ a) = hAction q k ⟨(g, α ^ q), h'⟩ (FrC q k a) := by
  obtain ⟨f, rfl⟩ := mk_surjective q k a
  rw [hAction_mk, FrC_mk, FrC_mk, hAction_mk]
  congr 1
  have := RingHom.congr_fun (FrP_comp_scale_subst g α) f
  simpa using this

include h h' in
theorem FrD_hFunctionFieldAction (x : D) :
    FrD q k (hFunctionFieldAction q k ⟨(g, α), h⟩ x) = hFunctionFieldAction q k ⟨(g, α ^ q), h'⟩ (FrD q k x) := by
  have key : ((FrD q k : D ≃+* D) : D →+* D).comp
        ((hFunctionFieldAction q k ⟨(g, α), h⟩ : D ≃ₐ[k] D) : D →+* D) =
      ((hFunctionFieldAction q k ⟨(g, α ^ q), h'⟩ : D ≃ₐ[k] D) : D →+* D).comp
        ((FrD q k : D ≃+* D) : D →+* D) := by
    apply IsLocalization.ringHom_ext (nonZeroDivisors (CoordRing q k))
    ext a
    simp only [RingHom.comp_apply, RingHom.coe_coe, hFunctionFieldAction_algebraMap, FrD_algebraMap,
      FrC_hAction g α h h']
  exact RingHom.congr_fun key x

end Conj

variable [IsDomain (CoordRing q k)]

def Φ : SemilinearAut k D :=
  ⟨((FrD q k : D ≃+* D), σ q k), fun a => FrD_algebraMap_base q k a⟩

variable {q k} in
theorem Φ_mul_ofAlgAut (g : Matrix.GeneralLinearGroup (Fin 2) (ZMod q)) (α : (GaloisField q 2)ˣ)
    (h : (g, α) ∈ hSubgroup q) (h' : (g, α ^ q) ∈ hSubgroup q) :
    Φ q k * SemilinearAut.ofAlgAut (hFunctionFieldAction q k ⟨(g, α), h⟩) =
      SemilinearAut.ofAlgAut (hFunctionFieldAction q k ⟨(g, α ^ q), h'⟩) * Φ q k := by
  refine Subtype.ext (Prod.ext ?_ ?_)
  · apply RingEquiv.ext
    intro x
    exact FrD_hFunctionFieldAction g α h h' x
  · show σ q k * 1 = 1 * σ q k
    rw [mul_one, one_mul]

section Tate

variable {K F : Type} [Field K] [Field F] [Algebra K F]

variable (ℓ : ℕ) [Fact ℓ.Prime]

theorem rationalGaloisRep_algEquiv_eq (τ : F ≃ₐ[K] F) :
    ModularCurve.rationalGaloisRep ℓ (Pic0 K F) (F ≃ₐ[K] F) τ =
      ModularCurve.rationalGaloisRep ℓ (Pic0 K F) (SemilinearAut K F) (SemilinearAut.ofAlgAut τ) := by
  rw [ModularCurve.rationalGaloisRep_apply, ModularCurve.rationalGaloisRep_apply]

  congr 1

end Tate

variable (ℓ : ℕ) [Fact ℓ.Prime]

local notation "V" => ModularCurve.RationalTateModule ℓ (Pic0 k D)
local notation "ρS" => ModularCurve.rationalGaloisRep ℓ (Pic0 k D) (SemilinearAut k D)
local notation "ρA" => ModularCurve.rationalGaloisRep ℓ (Pic0 k D) (D ≃ₐ[k] D)

def Fr : V ≃ₗ[ℚ_[ℓ]] V :=
  LinearEquiv.ofLinear (ρS (Φ q k)) (ρS (Φ q k)⁻¹)
    (by rw [← Module.End.mul_eq_comp, ← map_mul, mul_inv_cancel, map_one]; try rfl)
    (by rw [← Module.End.mul_eq_comp, ← map_mul, inv_mul_cancel, map_one]; try rfl)

theorem Fr_coe : ((Fr q k ℓ : V ≃ₗ[ℚ_[ℓ]] V) : V →ₗ[ℚ_[ℓ]] V) = ρS (Φ q k) := rfl

theorem main (g : Matrix.GeneralLinearGroup (Fin 2) (ZMod q)) (α : (GaloisField q 2)ˣ)
    (h : (g, α) ∈ hSubgroup q) (h' : (g, α ^ q) ∈ hSubgroup q) :
    ((Fr q k ℓ : V ≃ₗ[ℚ_[ℓ]] V) : V →ₗ[ℚ_[ℓ]] V) ∘ₗ ρA (hFunctionFieldAction q k ⟨(g, α), h⟩) =
      ρA (hFunctionFieldAction q k ⟨(g, α ^ q), h'⟩) ∘ₗ ((Fr q k ℓ : V ≃ₗ[ℚ_[ℓ]] V) : V →ₗ[ℚ_[ℓ]] V) := by
  rw [Fr_coe, rationalGaloisRep_algEquiv_eq, rationalGaloisRep_algEquiv_eq, ← Module.End.mul_eq_comp,
    ← Module.End.mul_eq_comp, ← map_mul, ← map_mul, Φ_mul_ofAlgAut g α h h']

section BaseChange

variable (E : Type*) [Field E] [Algebra ℚ_[ℓ] E]

def FrE : (E ⊗[ℚ_[ℓ]] V) ≃ₗ[E] (E ⊗[ℚ_[ℓ]] V) := LinearEquiv.baseChange ℚ_[ℓ] E V V (Fr q k ℓ)

theorem FrE_coe : ((FrE q k ℓ E : (E ⊗[ℚ_[ℓ]] V) ≃ₗ[E] (E ⊗[ℚ_[ℓ]] V)) : (E ⊗[ℚ_[ℓ]] V) →ₗ[E] (E ⊗[ℚ_[ℓ]] V)) =
    (ρS (Φ q k)).baseChange E := rfl

omit [PerfectField k] in
theorem tateRep_eq (hh : hSubgroup q) :
    tateRep q k ℓ E hh = (ρA (hFunctionFieldAction q k hh)).baseChange E := rfl

theorem mainE (g : Matrix.GeneralLinearGroup (Fin 2) (ZMod q)) (α : (GaloisField q 2)ˣ)
    (h : (g, α) ∈ hSubgroup q) (h' : (g, α ^ q) ∈ hSubgroup q) :
    ((FrE q k ℓ E : (E ⊗[ℚ_[ℓ]] V) ≃ₗ[E] (E ⊗[ℚ_[ℓ]] V)) : (E ⊗[ℚ_[ℓ]] V) →ₗ[E] (E ⊗[ℚ_[ℓ]] V)) ∘ₗ
        tateRep q k ℓ E ⟨(g, α), h⟩ =
      tateRep q k ℓ E ⟨(g, α ^ q), h'⟩ ∘ₗ
        ((FrE q k ℓ E : (E ⊗[ℚ_[ℓ]] V) ≃ₗ[E] (E ⊗[ℚ_[ℓ]] V)) : (E ⊗[ℚ_[ℓ]] V) →ₗ[E] (E ⊗[ℚ_[ℓ]] V)) := by
  rw [FrE_coe, tateRep_eq, tateRep_eq, ← LinearMap.baseChange_comp, ← LinearMap.baseChange_comp, ← Fr_coe,
    main q k ℓ g α h h']

end BaseChange

end DrinfeldFrobTwist

end

theorem solution
    (q : ℕ) [Fact q.Prime] (k : Type) [Field k] [PerfectField k] [Algebra (GaloisField q 2) k]
    [IsDomain (DrinfeldCurve.CoordRing q k)] (ℓ : ℕ) [Fact ℓ.Prime]
    (E : Type*) [Field E] [Algebra ℚ_[ℓ] E] :
    ∃ Fr : (E ⊗[ℚ_[ℓ]] ModularCurve.RationalTateModule ℓ
          (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k))) ≃ₗ[E]
        (E ⊗[ℚ_[ℓ]] ModularCurve.RationalTateModule ℓ
          (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k))),
      ∀ (g : Matrix.GeneralLinearGroup (Fin 2) (ZMod q)) (α : (GaloisField q 2)ˣ)
        (h : (g, α) ∈ DrinfeldCurve.hSubgroup q) (h' : (g, α ^ q) ∈ DrinfeldCurve.hSubgroup q),
        (Fr : (E ⊗[ℚ_[ℓ]] ModularCurve.RationalTateModule ℓ
              (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k))) →ₗ[E]
            (E ⊗[ℚ_[ℓ]] ModularCurve.RationalTateModule ℓ
              (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k)))) ∘ₗ
            DrinfeldCurve.tateRep q k ℓ E ⟨(g, α), h⟩ =
          DrinfeldCurve.tateRep q k ℓ E ⟨(g, α ^ q), h'⟩ ∘ₗ
            (Fr : (E ⊗[ℚ_[ℓ]] ModularCurve.RationalTateModule ℓ
                (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k))) →ₗ[E]
              (E ⊗[ℚ_[ℓ]] ModularCurve.RationalTateModule ℓ
                (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k)))) :=
  ⟨DrinfeldFrobTwist.FrE q k ℓ E, DrinfeldFrobTwist.mainE q k ℓ E⟩
