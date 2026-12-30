module
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Group.Action.Option
import Mathlib.Algebra.Group.Action.Pointwise.Finset
import Mathlib.Algebra.Group.Action.Sigma
import Mathlib.Algebra.Group.Action.Sum
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Modules.Tilde
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.GroupTheory.GroupAction.Embedding
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.CliffordAlgebra.Basic
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.Kaehler.TensorProduct
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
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
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib
public import Definitions.Def_HopfAlgebra_HopfKer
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
namespace P2MW.S_HopfAlgebra_bijective_evalPoints_hopfKer_of_bijective_evalPoints

set_option autoImplicit false

open scoped TensorProduct

universe u v

theorem solution
    (K : Type u) [Field K]
    (A : Type v) [CommRing A] [HopfAlgebra K A] [Module.Finite K A] [Coalgebra.IsCocomm K A]
    [Finite (WithConv (A →ₐ[K] AlgebraicClosure K))]
    (hev : Function.Bijective
      (Algebra.TensorProduct.lift
        (Algebra.ofId (AlgebraicClosure K) (WithConv (A →ₐ[K] AlgebraicClosure K) → AlgebraicClosure K))
        (Pi.algHom K _
          fun ν : WithConv (A →ₐ[K] AlgebraicClosure K) => (WithConv.ofConv ν : A →ₐ[K] AlgebraicClosure K))
        (fun _ _ => Commute.all _ _) :
        AlgebraicClosure K ⊗[K] A →ₐ[AlgebraicClosure K]
          (WithConv (A →ₐ[K] AlgebraicClosure K) → AlgebraicClosure K)))
    (W : Submonoid (WithConv (A →ₐ[K] AlgebraicClosure K)))
    (Ā : Type v) [CommRing Ā] [HopfAlgebra K Ā] (π : A →ₐc[K] Ā) (hπ : Function.Surjective π)
    (hker₁ : ∀ h : ↥(HopfAlgebra.hopfKer π) →ₐ[K] AlgebraicClosure K,
        ∃ ν : WithConv (A →ₐ[K] AlgebraicClosure K), (WithConv.ofConv ν).comp (HopfAlgebra.hopfKer π).val = h)
    (hker₂ : ∀ ν ν' : WithConv (A →ₐ[K] AlgebraicClosure K),
        (WithConv.ofConv ν).comp (HopfAlgebra.hopfKer π).val = (WithConv.ofConv ν').comp (HopfAlgebra.hopfKer π).val
          ↔ ∃ w ∈ W, ν' = ν * w)
    (hrank : Module.finrank K ↥(HopfAlgebra.hopfKer π) * Nat.card ↥W = Module.finrank K A) :
    ∃ (_ : Finite (WithConv (↥(HopfAlgebra.hopfKer π) →ₐ[K] AlgebraicClosure K))),
      Function.Bijective
      (Algebra.TensorProduct.lift
        (Algebra.ofId (AlgebraicClosure K) (WithConv (↥(HopfAlgebra.hopfKer π) →ₐ[K] AlgebraicClosure K) → AlgebraicClosure K))
        (Pi.algHom K _
          fun ν : WithConv (↥(HopfAlgebra.hopfKer π) →ₐ[K] AlgebraicClosure K) => (WithConv.ofConv ν : ↥(HopfAlgebra.hopfKer π) →ₐ[K] AlgebraicClosure K))
        (fun _ _ => Commute.all _ _) :
        AlgebraicClosure K ⊗[K] ↥(HopfAlgebra.hopfKer π) →ₐ[AlgebraicClosure K]
          (WithConv (↥(HopfAlgebra.hopfKer π) →ₐ[K] AlgebraicClosure K) → AlgebraicClosure K)) := by
  classical
  set Ω := AlgebraicClosure K with hΩ
  set C : Subalgebra K A := HopfAlgebra.hopfKer π with hC

  have hS1 : Module.finrank K A = Nat.card (WithConv (A →ₐ[K] Ω)) := by
    letI : Fintype (WithConv (A →ₐ[K] Ω)) := Fintype.ofFinite _
    let eS := LinearEquiv.ofBijective (Algebra.TensorProduct.lift
      (Algebra.ofId Ω (WithConv (A →ₐ[K] Ω) → Ω))
      (Pi.algHom K _ fun ν : WithConv (A →ₐ[K] Ω) => (WithConv.ofConv ν : A →ₐ[K] Ω))
      (fun _ _ => Commute.all _ _) : Ω ⊗[K] A →ₐ[Ω] (WithConv (A →ₐ[K] Ω) → Ω)).toLinearMap hev
    have h1 : Module.finrank Ω (Ω ⊗[K] A) = Module.finrank K A := Module.finrank_baseChange
    rw [← h1, eS.finrank_eq, Module.finrank_pi, Nat.card_eq_fintype_card]

  let res : WithConv (A →ₐ[K] Ω) → WithConv (↥C →ₐ[K] Ω) :=
    fun ν => WithConv.toConv ((WithConv.ofConv ν).comp C.val)
  have hres : Function.Surjective res := by
    intro h
    obtain ⟨ν, hν⟩ := hker₁ (WithConv.ofConv h)
    exact ⟨ν, by simp [res, hν]⟩

  haveI hfinC : Finite (WithConv (↥C →ₐ[K] Ω)) := Finite.of_surjective res hres
  refine ⟨hfinC, ?_⟩
  letI : Fintype (WithConv (A →ₐ[K] Ω)) := Fintype.ofFinite _
  letI : Fintype (WithConv (↥C →ₐ[K] Ω)) := Fintype.ofFinite _

  have hunit : ∀ ν : WithConv (A →ₐ[K] Ω), IsUnit ν := by
    intro ν
    let ψ : A →ₐ[K] Ω := WithConv.ofConv ν
    let Sa : A →ₐ[K] A := AlgHom.ofLinearMap (HopfAlgebra.antipode K) HopfAlgebra.antipode_one
      (fun a b => by rw [HopfAlgebra.antipode_mul, mul_comm])
    have hlin : (Algebra.TensorProduct.lift ψ (ψ.comp Sa) (fun _ _ => Commute.all _ _)).toLinearMap
        = ψ.toLinearMap ∘ₗ (LinearMap.mul' K A ∘ₗ (HopfAlgebra.antipode K).lTensor A) := by
      apply TensorProduct.ext'
      intro a b
      simp [Sa, LinearMap.mul'_apply]
    have hmul : ν * WithConv.toConv (ψ.comp Sa) = 1 := by
      apply WithConv.ofConv_injective
      apply AlgHom.ext
      intro c
      rw [AlgHom.convMul_apply, AlgHom.convOne_apply]
      have hx := LinearMap.congr_fun hlin (Coalgebra.comul c)
      simp only [AlgHom.toLinearMap_apply, LinearMap.comp_apply,
        HopfAlgebra.mul_antipode_lTensor_comul_apply] at hx
      rw [WithConv.ofConv_toConv]
      exact hx.trans (ψ.commutes _)
    have hlin' : (Algebra.TensorProduct.lift (ψ.comp Sa) ψ (fun _ _ => Commute.all _ _)).toLinearMap
        = ψ.toLinearMap ∘ₗ (LinearMap.mul' K A ∘ₗ (HopfAlgebra.antipode K).rTensor A) := by
      apply TensorProduct.ext'
      intro a b
      simp [Sa, LinearMap.mul'_apply]
    have hmul' : WithConv.toConv (ψ.comp Sa) * ν = 1 := by
      apply WithConv.ofConv_injective
      apply AlgHom.ext
      intro c
      rw [AlgHom.convMul_apply, AlgHom.convOne_apply]
      have hx := LinearMap.congr_fun hlin' (Coalgebra.comul c)
      simp only [AlgHom.toLinearMap_apply, LinearMap.comp_apply,
        HopfAlgebra.mul_antipode_rTensor_comul_apply] at hx
      rw [WithConv.ofConv_toConv]
      exact hx.trans (ψ.commutes _)
    exact ⟨⟨ν, WithConv.toConv (ψ.comp Sa), hmul, hmul'⟩, rfl⟩

  have hsec : ∀ c : WithConv (↥C →ₐ[K] Ω), ∃ ν, res ν = c := hres
  choose s hs using hsec
  have hfib : ∀ ν : WithConv (A →ₐ[K] Ω), ∃! w : ↥W, ν = s (res ν) * (w : WithConv (A →ₐ[K] Ω)) := by
    intro ν
    have h0 : (WithConv.ofConv (s (res ν))).comp C.val = (WithConv.ofConv ν).comp C.val := by
      have := hs (res ν)
      simpa using congrArg WithConv.ofConv this
    obtain ⟨w, hwW, hw⟩ := (hker₂ (s (res ν)) ν).mp h0
    refine ⟨⟨w, hwW⟩, hw, ?_⟩
    rintro ⟨w', hw'W⟩ hw'
    apply Subtype.ext
    have : s (res ν) * w = s (res ν) * w' := hw.symm.trans hw'
    exact ((hunit (s (res ν))).mul_right_inj).mp this |>.symm ▸ rfl
  have hcardB : Nat.card (WithConv (A →ₐ[K] Ω)) = Nat.card (WithConv (↥C →ₐ[K] Ω)) * Nat.card ↥W := by
    rw [← Nat.card_prod]
    refine Nat.card_congr
      { toFun := fun ν => (res ν, (hfib ν).choose)
        invFun := fun cw => s cw.1 * (cw.2 : WithConv (A →ₐ[K] Ω))
        left_inv := fun ν => ((hfib ν).choose_spec.1).symm
        right_inv := fun cw => ?_ }
    obtain ⟨c, w⟩ := cw
    have hrc : res (s c * (w : WithConv (A →ₐ[K] Ω))) = c := by
      have h1 : (WithConv.ofConv (s c)).comp C.val = (WithConv.ofConv (s c * (w : WithConv (A →ₐ[K] Ω)))).comp C.val :=
        (hker₂ (s c) (s c * w)).mpr ⟨w, w.2, rfl⟩
      calc res (s c * (w : WithConv (A →ₐ[K] Ω))) = res (s c) := congrArg WithConv.toConv h1.symm
        _ = c := hs c
    refine Prod.ext hrc ?_

    have hu := (hfib (s c * (w : WithConv (A →ₐ[K] Ω)))).choose_spec.2 w (by rw [hrc])
    exact hu.symm

  have hWpos : 0 < Nat.card ↥W := Nat.card_pos_iff.mpr ⟨⟨⟨1, W.one_mem⟩⟩, inferInstance⟩
  have hrankC : Module.finrank K ↥C = Nat.card (WithConv (↥C →ₐ[K] Ω)) := by
    have h := hrank
    rw [hS1, hcardB] at h
    exact Nat.eq_of_mul_eq_mul_right hWpos h

  set evC := Algebra.TensorProduct.lift
      (Algebra.ofId Ω (WithConv (↥C →ₐ[K] Ω) → Ω))
      (Pi.algHom K _ fun ν : WithConv (↥C →ₐ[K] Ω) => (WithConv.ofConv ν : ↥C →ₐ[K] Ω))
      (fun _ _ => Commute.all _ _) with hevC
  set evB := Algebra.TensorProduct.lift
      (Algebra.ofId Ω (WithConv (A →ₐ[K] Ω) → Ω))
      (Pi.algHom K _ fun ν : WithConv (A →ₐ[K] Ω) => (WithConv.ofConv ν : A →ₐ[K] Ω))
      (fun _ _ => Commute.all _ _) with hevBdef
  let incl : Ω ⊗[K] ↥C →ₐ[Ω] Ω ⊗[K] A := Algebra.TensorProduct.map (AlgHom.id Ω Ω) C.val
  let pull : (WithConv (↥C →ₐ[K] Ω) → Ω) →ₐ[Ω] (WithConv (A →ₐ[K] Ω) → Ω) :=
    Pi.algHom Ω _ fun ν => Pi.evalAlgHom Ω (fun _ => Ω) (res ν)
  have hsq : evB.comp incl = pull.comp evC := by
    apply Algebra.TensorProduct.ext
    · ext
    · apply AlgHom.ext; intro c; funext ν
      simp [evB, evC, incl, pull, res, Algebra.TensorProduct.lift_tmul]
  have hincl : Function.Injective incl := by
    have : Function.Injective (C.val.toLinearMap.lTensor Ω) :=
      Module.Flat.lTensor_preserves_injective_linearMap _ Subtype.val_injective
    intro x y hxy
    apply this
    simp [incl] at hxy
    exact hxy
  have hinjC : Function.Injective evC := by
    intro x y hxy
    apply hincl
    apply hev.1
    have := congrArg (fun f => f x) (congrArg DFunLike.coe hsq)
    have h' := congrArg (fun f => f y) (congrArg DFunLike.coe hsq)
    simp only [AlgHom.coe_comp, Function.comp_apply] at this h'
    rw [this, h', hxy]
  have hdim : Module.finrank Ω (Ω ⊗[K] ↥C) = Module.finrank Ω (WithConv (↥C →ₐ[K] Ω) → Ω) := by
    rw [Module.finrank_baseChange, Module.finrank_fintype_fun_eq_card, hrankC, Nat.card_eq_fintype_card]
  exact ⟨hinjC, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim).mp
    (show Function.Injective evC.toLinearMap from hinjC)⟩
