module
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basis
import Mathlib.LinearAlgebra.TensorAlgebra.Basis
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.FreeAlgebra
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_DivisorClassGroup
public import Definitions.Def_AlgebraicCurve_Repartitions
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
namespace P2MW.S_AlgebraicCurve_genusFF_eq_and_nonempty_pic0_addEquiv_of_algebraMap_eq_comp

set_option autoImplicit false

open AlgebraicCurve

section ConstantRenaming

variable {k K F : Type*} [Field k] [Field K] [Field F] [Algebra K F] [Algebra k F]

private theorem trAlgebraMap (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) (a : k) :
    algebraMap k F a = algebraMap K F (e a) :=
  DFunLike.congr_fun he a

private theorem trFinrankEq (e : k ≃+* K) {M M' : Type*} [AddCommGroup M] [Module k M] [AddCommGroup M']
    [Module K M'] (j : M ≃+ M') (hj : ∀ (c : k) (m : M), j (c • m) = e c • j m) :
    Module.finrank k M = Module.finrank K M' := by
  have h__af := congrArg Cardinal.toNat (lift_rank_eq_of_equiv_equiv (⇑e) j e.bijective hj)
  simp at h__af
  exact h__af

private def trPlaceEquiv (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) :
    Place k F ≃ Place K F where
  toFun v :=
    { toValuationSubring := v.toValuationSubring
      algebraMap_mem' := fun b => by
        have h : algebraMap K F b = algebraMap k F (e.symm b) := by
          rw [trAlgebraMap e he, RingEquiv.apply_symm_apply]
        rw [h]
        exact v.algebraMap_mem' _
      ne_top' := v.ne_top'
      isPrincipalIdealRing' := v.isPrincipalIdealRing' }
  invFun w :=
    { toValuationSubring := w.toValuationSubring
      algebraMap_mem' := fun a => by
        rw [trAlgebraMap e he]
        exact w.algebraMap_mem' _
      ne_top' := w.ne_top'
      isPrincipalIdealRing' := w.isPrincipalIdealRing' }
  left_inv _ := Place.ext rfl
  right_inv _ := Place.ext rfl

private theorem trPlaceEquiv_ord (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom)
    (v : Place k F) (f : F) : (trPlaceEquiv e he v).ord f = v.ord f := rfl

private theorem trPlaceEquiv_symm_ord (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom)
    (w : Place K F) (f : F) : ((trPlaceEquiv e he).symm w).ord f = w.ord f := rfl

private theorem trPlaceEquiv_symm_adicValuation (e : k ≃+* K)
    (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) (w : Place K F) (f : F) :
    ((trPlaceEquiv e he).symm w).adicValuation f = w.adicValuation f := rfl

private theorem trPlaceEquiv_adicValuation (e : k ≃+* K)
    (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) (v : Place k F) (f : F) :
    (trPlaceEquiv e he v).adicValuation f = v.adicValuation f := rfl

private theorem trResidueFinrank (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom)
    (V : ValuationSubring F) [ak : Algebra k V] [aK : Algebra K V]
    (hk : ∀ a : k, (algebraMap k V a : F) = algebraMap k F a)
    (hK : ∀ b : K, (algebraMap K V b : F) = algebraMap K F b) :
    Module.finrank k (IsLocalRing.ResidueField V) = Module.finrank K (IsLocalRing.ResidueField V) := by
  refine trFinrankEq e (AddEquiv.refl _) fun c m => ?_
  rw [AddEquiv.refl_apply, AddEquiv.refl_apply, Algebra.smul_def, Algebra.smul_def]
  congr 1
  show IsLocalRing.residue V (algebraMap k V c) = IsLocalRing.residue V (algebraMap K V (e c))
  congr 1
  exact Subtype.ext ((hk c).trans ((trAlgebraMap e he c).trans (hK (e c)).symm))

private theorem trPlaceEquiv_deg (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom)
    (v : Place k F) : (trPlaceEquiv e he v).deg = v.deg := by
  unfold Place.deg
  exact (trResidueFinrank e he v.toValuationSubring
    (aK := inferInstanceAs (Algebra K (trPlaceEquiv e he v).toValuationSubring))
    (fun _ => rfl) (fun _ => rfl)).symm

private def trDivisorEquiv (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) :
    Divisor k F ≃+ Divisor K F :=
  Finsupp.domCongr (trPlaceEquiv e he)

private theorem trDivisorEquiv_degree (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom)
    (D : Divisor k F) : Divisor.degree (trDivisorEquiv e he D) = Divisor.degree D := by
  induction D using Finsupp.induction_linear with
  | zero => simp
  | add D E hD hE => simp only [map_add, hD, hE]
  | single v n => simp [trDivisorEquiv, trPlaceEquiv_deg e he]

private theorem trDivisorEquiv_isPrincipal (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom)
    (D : Divisor k F) : (trDivisorEquiv e he D).IsPrincipal ↔ D.IsPrincipal := by
  constructor
  · rintro ⟨f, hf, h⟩
    refine ⟨f, hf, fun v => ?_⟩
    have hv := h (trPlaceEquiv e he v)
    simpa [trDivisorEquiv, trPlaceEquiv_ord e he] using hv
  · rintro ⟨f, hf, h⟩
    refine ⟨f, hf, fun w => ?_⟩
    have hw := h ((trPlaceEquiv e he).symm w)
    simpa [trDivisorEquiv, trPlaceEquiv_symm_ord e he] using hw

private theorem trDivisorEquiv_map_degZero (e : k ≃+* K)
    (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) :
    (Divisor.degZero (K := k) (F := F)).map (trDivisorEquiv e he : Divisor k F →+ Divisor K F)
      = Divisor.degZero (K := K) (F := F) := by
  ext E
  constructor
  · rintro ⟨D, hD, rfl⟩
    show Divisor.degree (trDivisorEquiv e he D) = 0
    rw [trDivisorEquiv_degree]
    exact hD
  · intro hE
    refine ⟨(trDivisorEquiv e he).symm E, ?_, (trDivisorEquiv e he).apply_symm_apply E⟩
    show Divisor.degree ((trDivisorEquiv e he).symm E) = 0
    rw [← trDivisorEquiv_degree e he, (trDivisorEquiv e he).apply_symm_apply]
    exact hE

private noncomputable def trDegZeroEquiv (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) :
    Divisor.degZero (K := k) (F := F) ≃+ Divisor.degZero (K := K) (F := F) :=
  ((trDivisorEquiv e he).addSubgroupMap (Divisor.degZero (K := k) (F := F))).trans
    (AddEquiv.addSubgroupCongr (trDivisorEquiv_map_degZero e he))

private theorem trDegZeroEquiv_coe (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom)
    (D : Divisor.degZero (K := k) (F := F)) :
    ((trDegZeroEquiv e he D : Divisor.degZero (K := K) (F := F)) : Divisor K F) = trDivisorEquiv e he D := rfl

private theorem trDegZeroEquiv_map_principal (e : k ≃+* K)
    (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) :
    ((Divisor.principal (K := k) (F := F)).addSubgroupOf (Divisor.degZero (K := k) (F := F))).map
        (trDegZeroEquiv e he : Divisor.degZero (K := k) (F := F) →+ Divisor.degZero (K := K) (F := F))
      = (Divisor.principal (K := K) (F := F)).addSubgroupOf (Divisor.degZero (K := K) (F := F)) := by
  ext x
  rw [AddSubgroup.mem_map, AddSubgroup.mem_addSubgroupOf]
  constructor
  · rintro ⟨D, hD, rfl⟩
    rw [AddSubgroup.mem_addSubgroupOf] at hD
    show (trDivisorEquiv e he D).IsPrincipal
    exact (trDivisorEquiv_isPrincipal e he D).mpr hD
  · intro hx
    obtain ⟨D, rfl⟩ := (trDegZeroEquiv e he).surjective x
    refine ⟨D, ?_, rfl⟩
    rw [AddSubgroup.mem_addSubgroupOf]
    exact (trDivisorEquiv_isPrincipal e he D).mp hx

private noncomputable def trPic0Equiv (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) :
    Pic0 k F ≃+ Pic0 K F :=
  QuotientAddGroup.congr _ _ (trDegZeroEquiv e he) (trDegZeroEquiv_map_principal e he)

private def trPiEquiv (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) :
    (Place k F → F) ≃ₐ[F] (Place K F → F) where
  toFun α := fun w => α ((trPlaceEquiv e he).symm w)
  invFun β := fun v => β (trPlaceEquiv e he v)
  left_inv α := funext fun v => by simp
  right_inv β := funext fun w => by simp
  map_mul' _ _ := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl

private theorem trPiEquiv_apply (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom)
    (α : Place k F → F) (w : Place K F) : trPiEquiv e he α w = α ((trPlaceEquiv e he).symm w) := rfl

private theorem trPiEquiv_map_repartitions (e : k ≃+* K)
    (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) :
    (repartitions k F).map (trPiEquiv e he).toAlgHom = repartitions K F := by
  unfold repartitions
  rw [AlgHom.map_adjoin]
  congr 1
  ext β
  constructor
  · rintro ⟨α, hα, rfl⟩
    have hα' : {v : Place k F | ¬v.adicValuation (α v) ≤ 1}.Finite := hα
    have hfin := hα'.preimage (trPlaceEquiv e he).symm.injective.injOn
    show {w : Place K F | ¬w.adicValuation (trPiEquiv e he α w) ≤ 1}.Finite
    simp only [trPiEquiv_apply, ← trPlaceEquiv_symm_adicValuation e he]
    exact hfin
  · intro hβ
    refine ⟨fun v => β (trPlaceEquiv e he v), ?_, ?_⟩
    · have hβ' : {w : Place K F | ¬w.adicValuation (β w) ≤ 1}.Finite := hβ
      have hfin := hβ'.preimage (trPlaceEquiv e he).injective.injOn
      show {v : Place k F | ¬v.adicValuation (β (trPlaceEquiv e he v)) ≤ 1}.Finite
      simp only [← trPlaceEquiv_adicValuation e he]
      exact hfin
    · funext w
      show β (trPlaceEquiv e he ((trPlaceEquiv e he).symm w)) = β w
      rw [Equiv.apply_symm_apply]

private noncomputable def trRepEquiv (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) :
    ↥(repartitions k F) ≃ₐ[F] ↥(repartitions K F) :=
  ((repartitions k F).equivMapOfInjective (trPiEquiv e he).toAlgHom (trPiEquiv e he).injective).trans
    (Subalgebra.equivOfEq _ _ (trPiEquiv_map_repartitions e he))

private theorem trRepEquiv_coe (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom)
    (α : ↥(repartitions k F)) (w : Place K F) :
    ((trRepEquiv e he α : ↥(repartitions K F)) : Place K F → F) w
      = (α : Place k F → F) ((trPlaceEquiv e he).symm w) := rfl

private theorem trRepEquiv_mem_repartitionsOf (e : k ≃+* K)
    (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) (α : ↥(repartitions k F)) :
    trRepEquiv e he α ∈ repartitionsOf (0 : Divisor K F) ↔ α ∈ repartitionsOf (0 : Divisor k F) := by
  show (∀ w : Place K F, w.adicValuation (((trRepEquiv e he α : ↥(repartitions K F)) : Place K F → F) w)
      ≤ WithZero.exp ((0 : Divisor K F) w)) ↔
    ∀ v : Place k F, v.adicValuation ((α : Place k F → F) v) ≤ WithZero.exp ((0 : Divisor k F) v)
  simp only [trRepEquiv_coe, Finsupp.coe_zero, Pi.zero_apply]
  constructor
  · intro h v
    have hv := h (trPlaceEquiv e he v)
    rw [trPlaceEquiv_adicValuation e he, Equiv.symm_apply_apply] at hv
    exact hv
  · intro h w
    have hw := h ((trPlaceEquiv e he).symm w)
    rw [trPlaceEquiv_symm_adicValuation e he] at hw
    exact hw

private theorem trRepEquiv_mem_principalRepartitions (e : k ≃+* K)
    (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) (α : ↥(repartitions k F)) :
    trRepEquiv e he α ∈ principalRepartitions K F ↔ α ∈ principalRepartitions k F := by
  rw [mem_principalRepartitions_iff, mem_principalRepartitions_iff]
  constructor
  · rintro ⟨f, hf⟩
    refine ⟨f, funext fun v => ?_⟩
    have hv := congrFun hf (trPlaceEquiv e he v)
    rw [trRepEquiv_coe, Equiv.symm_apply_apply] at hv
    exact hv
  · rintro ⟨f, hf⟩
    refine ⟨f, funext fun w => ?_⟩
    rw [trRepEquiv_coe, hf]

private theorem trRepEquiv_mem_sup (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom)
    (α : ↥(repartitions k F)) :
    trRepEquiv e he α ∈ repartitionsOf (0 : Divisor K F) ⊔ principalRepartitions K F ↔
      α ∈ repartitionsOf (0 : Divisor k F) ⊔ principalRepartitions k F := by
  rw [Submodule.mem_sup, Submodule.mem_sup]
  constructor
  · rintro ⟨y, hy, z, hz, hyz⟩
    refine ⟨(trRepEquiv e he).symm y, ?_, (trRepEquiv e he).symm z, ?_, ?_⟩
    · rw [← trRepEquiv_mem_repartitionsOf e he, AlgEquiv.apply_symm_apply]
      exact hy
    · rw [← trRepEquiv_mem_principalRepartitions e he, AlgEquiv.apply_symm_apply]
      exact hz
    · apply (trRepEquiv e he).injective
      rw [map_add, AlgEquiv.apply_symm_apply, AlgEquiv.apply_symm_apply]
      exact hyz
  · rintro ⟨y, hy, z, hz, rfl⟩
    refine ⟨trRepEquiv e he y, (trRepEquiv_mem_repartitionsOf e he y).mpr hy, trRepEquiv e he z,
      (trRepEquiv_mem_principalRepartitions e he z).mpr hz, ?_⟩
    rw [map_add]

private theorem trRepEquiv_map_sup (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) :
    ((repartitionsOf (0 : Divisor k F) ⊔ principalRepartitions k F).restrictScalars ℤ).map
        ((trRepEquiv e he).toAddEquiv.toIntLinearEquiv : ↥(repartitions k F) →ₗ[ℤ] ↥(repartitions K F))
      = (repartitionsOf (0 : Divisor K F) ⊔ principalRepartitions K F).restrictScalars ℤ := by
  ext β
  rw [Submodule.mem_map, Submodule.restrictScalars_mem]
  constructor
  · rintro ⟨α, hα, rfl⟩
    rw [Submodule.restrictScalars_mem] at hα
    exact (trRepEquiv_mem_sup e he α).mpr hα
  · intro hβ
    obtain ⟨α, rfl⟩ := (trRepEquiv e he).surjective β
    refine ⟨α, ?_, rfl⟩
    rw [Submodule.restrictScalars_mem]
    exact (trRepEquiv_mem_sup e he α).mp hβ

private noncomputable def trH1Equiv (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) :
    H1 (0 : Divisor k F) ≃+ H1 (0 : Divisor K F) :=
  ((Submodule.Quotient.restrictScalarsEquiv ℤ
      (repartitionsOf (0 : Divisor k F) ⊔ principalRepartitions k F)).symm.toAddEquiv.trans
    (Submodule.Quotient.equiv _ _ (trRepEquiv e he).toAddEquiv.toIntLinearEquiv
      (trRepEquiv_map_sup e he)).toAddEquiv).trans
    (Submodule.Quotient.restrictScalarsEquiv ℤ
      (repartitionsOf (0 : Divisor K F) ⊔ principalRepartitions K F)).toAddEquiv

private theorem trH1Equiv_mk (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom)
    (α : ↥(repartitions k F)) :
    trH1Equiv e he (Submodule.Quotient.mk α) = Submodule.Quotient.mk (trRepEquiv e he α) := rfl

private theorem trRepEquiv_smul (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom)
    (c : k) (α : ↥(repartitions k F)) : trRepEquiv e he (c • α) = e c • trRepEquiv e he α := by
  apply Subtype.ext
  funext w
  change c • (α : Place k F → F) ((trPlaceEquiv e he).symm w) = e c • (α : Place k F → F) ((trPlaceEquiv e he).symm w)
  rw [Algebra.smul_def, Algebra.smul_def, trAlgebraMap e he]

private theorem trGenusFF (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) :
    genusFF k F = genusFF K F := by
  unfold genusFF
  refine trFinrankEq e (trH1Equiv e he) fun c x => ?_
  obtain ⟨α, rfl⟩ := Submodule.Quotient.mk_surjective _ x
  rw [← Submodule.Quotient.mk_smul, trH1Equiv_mk, trH1Equiv_mk, trRepEquiv_smul, Submodule.Quotient.mk_smul]

end ConstantRenaming

theorem solution
    (k K F : Type*) [Field k] [Field K] [Field F] [Algebra K F] [Algebra k F]
    (e : k ≃+* K) (he : algebraMap k F = (algebraMap K F).comp e.toRingHom) :
    genusFF k F = genusFF K F ∧ Nonempty (Pic0 k F ≃+ Pic0 K F) :=
  ⟨trGenusFF e he, ⟨trPic0Equiv e he⟩⟩

