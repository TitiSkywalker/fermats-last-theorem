module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.End
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.ModelTheory.Order
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.FunctionField
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Descriptive.Tree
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Sets.Order
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousH2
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
namespace P2MW.S_groupCohomology_exists_intermediateField_mem_fixingSubgroup_iff_apply_eq_zero

set_option autoImplicit false
set_option maxHeartbeats 1600000
open CategoryTheory

open groupCohomology

theorem solution
    {K Ω : Type} [Field K] [Field Ω] [Algebra K Ω] [IsGalois K Ω]
    (p : ℕ) [Fact p.Prime]
    (r : (Ω ≃ₐ[K] Ω) →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    (hopen : ∀ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F →
      ∃ E : IntermediateField K Ω, FiniteDimensional K E ∧
        ∀ σ : Ω ≃ₐ[K] Ω, σ ∈ E.fixingSubgroup → r σ ∈ F.fixingSubgroup)
    (χ : (Ω ≃ₐ[K] Ω) → ZMod p) (hχ : ∀ σ τ, χ (σ * τ) = χ σ + χ τ)
    (hχlc : IsLevelConstant₁ r χ) (hχ0 : ∃ σ, χ σ ≠ 0) :
    ∃ E : IntermediateField K Ω, FiniteDimensional K E ∧ IsGalois K E ∧ Module.finrank K E = p ∧
      ∀ σ : Ω ≃ₐ[K] Ω, σ ∈ E.fixingSubgroup ↔ χ σ = 0 := by
  classical
  have hp : p.Prime := Fact.out
  haveI : Normal K Ω := inferInstance

  let χm : (Ω ≃ₐ[K] Ω) →* Multiplicative (ZMod p) :=
    { toFun := fun σ => Multiplicative.ofAdd (χ σ)
      map_one' := by
        have h := hχ 1 1
        rw [mul_one] at h
        have h0 : χ 1 = 0 := by
          have : χ 1 + χ 1 = χ 1 + 0 := by rw [add_zero, ← h]
          exact add_left_cancel this
        show Multiplicative.ofAdd (χ 1) = 1
        rw [h0]; rfl
      map_mul' := fun σ τ => by
        show Multiplicative.ofAdd (χ (σ * τ)) = Multiplicative.ofAdd (χ σ) * Multiplicative.ofAdd (χ τ)
        rw [hχ, ofAdd_add] }
  have hχm : ∀ σ, χm σ = Multiplicative.ofAdd (χ σ) := fun _ => rfl
  have hker : ∀ σ, σ ∈ χm.ker ↔ χ σ = 0 := fun σ => by
    rw [MonoidHom.mem_ker, hχm]
    exact ⟨fun h => Multiplicative.ofAdd.injective h, fun h => by rw [h]; rfl⟩

  obtain ⟨F, hF, hFχ⟩ := hχlc
  haveI := hF
  obtain ⟨E₁, hE₁, hE₁F⟩ := hopen F hF
  haveI := hE₁
  have hχE₁ : ∀ σ, σ ∈ E₁.fixingSubgroup → χ σ = 0 := by
    intro σ hσ
    have h1 : χ 1 = 0 := (hker 1).1 χm.ker.one_mem
    have := hFχ 1 σ (hE₁F σ hσ)
    rwa [one_mul, h1] at this
  let E₀ : IntermediateField K Ω := IntermediateField.normalClosure K E₁ Ω
  haveI : FiniteDimensional K E₀ := normalClosure.is_finiteDimensional K E₁ Ω
  haveI : Normal K E₀ := normalClosure.normal K E₁ Ω
  haveI : Algebra.IsSeparable K E₀ := Algebra.isSeparable_tower_bot_of_isSeparable K E₀ Ω
  haveI : IsGalois K E₀ := ⟨⟩
  have hE₁E₀ : E₁ ≤ E₀ := IntermediateField.le_normalClosure E₁

  let res : (Ω ≃ₐ[K] Ω) →* (E₀ ≃ₐ[K] E₀) := AlgEquiv.restrictNormalHom E₀
  have hres : Function.Surjective res := AlgEquiv.restrictNormalHom_surjective Ω
  have hkerres : res.ker = E₀.fixingSubgroup := IntermediateField.restrictNormalHom_ker E₀
  have hle : res.ker ≤ χm.ker := by
    intro σ hσ
    rw [hkerres] at hσ
    exact (hker σ).2 (hχE₁ σ (IntermediateField.fixingSubgroup_antitone hE₁E₀ hσ))
  let χ₀ : (E₀ ≃ₐ[K] E₀) →* Multiplicative (ZMod p) :=
    (QuotientGroup.lift res.ker χm hle).comp (QuotientGroup.quotientKerEquivOfSurjective res hres).symm.toMonoidHom
  have hχ₀ : ∀ σ, χ₀ (res σ) = χm σ := by
    intro σ
    show QuotientGroup.lift res.ker χm hle ((QuotientGroup.quotientKerEquivOfSurjective res hres).symm (res σ)) = χm σ
    have : (QuotientGroup.quotientKerEquivOfSurjective res hres).symm (res σ) = (σ : (Ω ≃ₐ[K] Ω) ⧸ res.ker) := by
      rw [MulEquiv.symm_apply_eq]; rfl
    rw [this]; rfl

  let H : Subgroup (E₀ ≃ₐ[K] E₀) := χ₀.ker
  haveI : H.Normal := MonoidHom.normal_ker χ₀
  let E' : IntermediateField K E₀ := IntermediateField.fixedField H
  haveI : IsGalois K E' := IsGalois.of_fixedField_normal_subgroup H
  let E : IntermediateField K Ω := IntermediateField.lift E'
  let eE : E' ≃ₐ[K] E := IntermediateField.liftAlgEquiv E'
  haveI : FiniteDimensional K E' := inferInstance
  haveI : FiniteDimensional K E := LinearEquiv.finiteDimensional eE.toLinearEquiv
  haveI : IsGalois K E := IsGalois.of_algEquiv eE

  have hχ₀surj : Function.Surjective χ₀ := by
    obtain ⟨σ₀, hσ₀⟩ := hχ0
    have hne : χ₀ (res σ₀) ≠ 1 := by
      rw [hχ₀, hχm]
      exact fun h => hσ₀ (Multiplicative.ofAdd.injective h)
    haveI : Fact (Nat.card (Multiplicative (ZMod p))).Prime := by
      rw [Nat.card_eq_fintype_card, Fintype.card_multiplicative, ZMod.card]; exact ⟨hp⟩
    have htop : χ₀.range = ⊤ := by
      refine (Subgroup.eq_bot_or_eq_top_of_prime_card χ₀.range).resolve_left ?_
      intro hbot
      apply hne
      have : χ₀ (res σ₀) ∈ χ₀.range := ⟨res σ₀, rfl⟩
      rw [hbot] at this
      exact Subgroup.mem_bot.1 this
    exact MonoidHom.range_eq_top.1 htop
  refine ⟨E, inferInstance, inferInstance, ?_, fun σ => ?_⟩
  ·
    have h1 : Module.finrank K E = Module.finrank K E' := (LinearEquiv.finrank_eq eE.toLinearEquiv).symm
    have h2 : Module.finrank E' E₀ = Nat.card H := IntermediateField.finrank_fixedField_eq_card H
    have h3 : Nat.card (E₀ ≃ₐ[K] E₀) = Module.finrank K E₀ := IsGalois.card_aut_eq_finrank K E₀
    have h4 : Module.finrank K E' * Module.finrank E' E₀ = Module.finrank K E₀ := Module.finrank_mul_finrank K E' E₀
    have h5 : Nat.card (E₀ ≃ₐ[K] E₀) = Nat.card H * Nat.card (Multiplicative (ZMod p)) := by
      rw [← Nat.card_congr (QuotientGroup.quotientKerEquivOfSurjective χ₀ hχ₀surj).toEquiv]
      exact (Subgroup.card_eq_card_quotient_mul_card_subgroup H).trans (mul_comm _ _)
    have h6 : Nat.card (Multiplicative (ZMod p)) = p := by
      rw [Nat.card_eq_fintype_card, Fintype.card_multiplicative, ZMod.card]
    have hH : 0 < Nat.card H := Nat.card_pos
    rw [h1]
    rw [h2] at h4
    rw [h6, h3] at h5
    rw [h5] at h4

    have := Nat.eq_of_mul_eq_mul_right hH (h4.trans (mul_comm _ _))
    exact this
  ·
    have key : σ ∈ E.fixingSubgroup ↔ res σ ∈ E'.fixingSubgroup := by
      rw [IntermediateField.mem_fixingSubgroup_iff, IntermediateField.mem_fixingSubgroup_iff]
      constructor
      · intro h x hx
        apply Subtype.ext
        have hxE : (x : Ω) ∈ E := (IntermediateField.mem_lift x).2 hx
        have := h x hxE
        rw [← this]
        exact AlgEquiv.restrictNormal_commutes σ E₀ x
      · rintro h _ ⟨x, hx, rfl⟩
        have := congrArg (fun y : E₀ => (y : Ω)) (h x hx)
        show σ (x : Ω) = (x : Ω)
        exact (AlgEquiv.restrictNormal_commutes σ E₀ x).symm.trans this
    rw [key, IntermediateField.fixingSubgroup_fixedField H, ← hker, MonoidHom.mem_ker, MonoidHom.mem_ker, ← hχ₀]
