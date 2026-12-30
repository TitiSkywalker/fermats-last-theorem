module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.PiTensorProduct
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Sheaves.Init
import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_RepPi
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
namespace P2MW.S_GroupCohomology_RepPi_nonempty_tateHneg1_obj_linearEquiv

set_option autoImplicit false
universe u
open CategoryTheory Rep

set_option maxHeartbeats 3200000

theorem solution {k G ι : Type u} [CommRing k] [Group G] [Fintype G]
    (F : ι → Rep.{u} k G) :
    Nonempty ((GroupCohomology.RepPi.obj F).tateHneg1 ≃ₗ[k] ((i : ι) → (F i).tateHneg1)) := by

  classical
  let P : Rep.{u} k G := GroupCohomology.RepPi.obj F
  have hnorm : ∀ (x : P) (i : ι), (P.ρ.norm x) i = (F i).ρ.norm (x i) := by
    intro x i
    simp only [Representation.norm, LinearMap.sum_apply]
    rw [Finset.sum_apply]
    rfl

  have hker : ∀ {W : Type u} [AddCommGroup W] [Module k W] (σ : Representation k G W) (x : W),
      x ∈ Representation.Coinvariants.ker σ → ∃ w : G → W, x = ∑ g, (σ g (w g) - w g) := by
    intro W _ _ σ x hx
    refine Submodule.span_induction ?_ ⟨0, by simp⟩ ?_ ?_ hx
    · rintro _ ⟨⟨g, v⟩, rfl⟩
      refine ⟨Pi.single g v, ?_⟩
      rw [Finset.sum_eq_single g]
      · simp
      · intro h _ hne; simp [Pi.single_eq_of_ne hne]
      · intro h; exact absurd (Finset.mem_univ g) h
    · rintro a b - - ⟨wa, rfl⟩ ⟨wb, rfl⟩
      exact ⟨wa + wb, by simp [Finset.sum_add_distrib]; abel⟩
    · rintro c a - ⟨w, rfl⟩
      exact ⟨c • w, by simp [Finset.smul_sum, smul_sub]⟩

  let cC : P.ρ.Coinvariants →ₗ[k] ((i : ι) → (F i).ρ.Coinvariants) :=
    Representation.Coinvariants.lift P.ρ (LinearMap.pi fun i => Representation.Coinvariants.mk (F i).ρ ∘ₗ LinearMap.proj i)
      (fun g => LinearMap.ext fun x => funext fun i => by
        change Representation.Coinvariants.mk (F i).ρ ((P.ρ g x) i) = Representation.Coinvariants.mk (F i).ρ (x i)
        exact Representation.Coinvariants.mk_self_apply (F i).ρ g (x i))
  have hcC : ∀ (x : P) (i : ι), cC (Representation.Coinvariants.mk P.ρ x) i = Representation.Coinvariants.mk (F i).ρ (x i) :=
    fun x i => rfl

  have hmem : ∀ (c : P.tateHneg1) (i : ι), cC (c : P.ρ.Coinvariants) i ∈ LinearMap.ker (F i).ρ.normBar := by
    intro c i
    obtain ⟨x, hx⟩ := Representation.Coinvariants.mk_surjective P.ρ (c : P.ρ.Coinvariants)
    rw [LinearMap.mem_ker, ← hx, hcC]
    apply Subtype.ext
    rw [Representation.normBar_mk, Representation.coe_normToInvariants_apply]
    have h0 := c.2
    rw [LinearMap.mem_ker, ← hx, Representation.normBar_mk] at h0
    have h1 := congrArg (fun z : P.ρ.invariants => (z : P) i) h0
    simp only [Representation.coe_normToInvariants_apply] at h1
    rw [hnorm] at h1
    exact h1
  let Ψ : P.tateHneg1 →ₗ[k] ((i : ι) → (F i).tateHneg1) :=
    LinearMap.pi fun i => LinearMap.codRestrict _ (LinearMap.proj i ∘ₗ cC ∘ₗ (LinearMap.ker P.ρ.normBar).subtype) (fun c => hmem c i)
  have hΨ : ∀ (c : P.tateHneg1) (i : ι), ((Ψ c i : (F i).tateHneg1) : (F i).ρ.Coinvariants) = cC (c : P.ρ.Coinvariants) i :=
    fun c i => rfl
  have hinj : Function.Injective Ψ := by
    rw [injective_iff_map_eq_zero]
    intro c hc
    apply Subtype.ext
    obtain ⟨x, hx⟩ := Representation.Coinvariants.mk_surjective P.ρ (c : P.ρ.Coinvariants)
    have hxi : ∀ i, x i ∈ Representation.Coinvariants.ker (F i).ρ := fun i => by
      have h1 := congrArg (fun t => ((t i : (F i).tateHneg1) : (F i).ρ.Coinvariants)) hc
      simp only [hΨ, ← hx, hcC] at h1
      exact (Representation.Coinvariants.mk_eq_zero _).1 h1
    choose w hw using fun i => hker (F i).ρ (x i) (hxi i)
    change (c : P.ρ.Coinvariants) = 0
    rw [← hx]
    apply (Representation.Coinvariants.mk_eq_zero _).2
    have : x = ∑ g, (P.ρ g (fun i => w i g) - fun i => w i g) := by
      funext i
      rw [hw i, Finset.sum_apply]
      rfl
    rw [this]
    exact Submodule.sum_mem _ fun g _ => Representation.Coinvariants.sub_mem_ker g _
  have hsurj : Function.Surjective Ψ := fun t => by
    have hti : ∀ i, ∃ x : F i, Representation.Coinvariants.mk (F i).ρ x = ((t i : (F i).tateHneg1) : (F i).ρ.Coinvariants) :=
      fun i => Representation.Coinvariants.mk_surjective _ _
    choose x hx using hti
    have hmemP : Representation.Coinvariants.mk P.ρ (fun i => x i) ∈ LinearMap.ker P.ρ.normBar := by
      rw [LinearMap.mem_ker]
      apply Subtype.ext
      rw [Representation.normBar_mk, Representation.coe_normToInvariants_apply]
      funext i
      rw [hnorm]
      have h0 := (t i).2
      rw [LinearMap.mem_ker, ← hx, Representation.normBar_mk] at h0
      have h1 := congrArg Subtype.val h0
      rw [Representation.coe_normToInvariants_apply] at h1
      exact h1
    refine ⟨⟨_, hmemP⟩, ?_⟩
    funext i
    apply Subtype.ext
    rw [hΨ]
    change cC (Representation.Coinvariants.mk P.ρ (fun i => x i)) i = _
    rw [hcC, hx]
  exact ⟨LinearEquiv.ofBijective Ψ ⟨hinj, hsurj⟩⟩
