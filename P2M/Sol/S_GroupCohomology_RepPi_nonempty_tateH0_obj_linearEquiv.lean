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
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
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
namespace P2MW.S_GroupCohomology_RepPi_nonempty_tateH0_obj_linearEquiv

set_option autoImplicit false
universe u
open CategoryTheory Rep

set_option maxHeartbeats 3200000

theorem solution {k G ι : Type u} [CommRing k] [Group G] [Fintype G]
    (F : ι → Rep.{u} k G) :
    Nonempty ((GroupCohomology.RepPi.obj F).tateH0 ≃ₗ[k] ((i : ι) → (F i).tateH0)) := by

  classical
  let P : Rep.{u} k G := GroupCohomology.RepPi.obj F
  have hnorm : ∀ (x : P) (i : ι), (P.ρ.norm x) i = (F i).ρ.norm (x i) := by
    intro x i
    simp only [Representation.norm, LinearMap.sum_apply]
    rw [Finset.sum_apply]
    rfl

  have hinv : ∀ (x : P), x ∈ P.ρ.invariants ↔ ∀ i, x i ∈ (F i).ρ.invariants := by
    intro x
    simp only [Representation.mem_invariants]
    constructor
    · intro h i g; exact congrFun (h g) i
    · intro h g; funext i; exact h i g
  let comp : ∀ i, P.ρ.invariants →ₗ[k] (F i).ρ.invariants := fun i =>
    { toFun := fun x => ⟨x.1 i, (hinv x.1).1 x.2 i⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  let L : P.ρ.invariants →ₗ[k] ((i : ι) → (F i).tateH0) :=
    LinearMap.pi fun i => (LinearMap.range (F i).ρ.normBar).mkQ ∘ₗ comp i
  have hcompN : ∀ (x : P) (i : ι), comp i (P.ρ.normBar (Representation.Coinvariants.mk P.ρ x))
      = (F i).ρ.normBar (Representation.Coinvariants.mk (F i).ρ (x i)) := fun x i => Subtype.ext (by
    change (P.ρ.normBar (Representation.Coinvariants.mk P.ρ x) : P) i = ((F i).ρ.normBar _ : F i)
    rw [Representation.normBar_mk, Representation.normBar_mk, Representation.coe_normToInvariants_apply,
      Representation.coe_normToInvariants_apply, hnorm])
  have hL : LinearMap.range P.ρ.normBar ≤ LinearMap.ker L := by
    rintro _ ⟨c, rfl⟩
    obtain ⟨x, rfl⟩ := Representation.Coinvariants.mk_surjective P.ρ c
    rw [LinearMap.mem_ker]
    funext i
    change (LinearMap.range (F i).ρ.normBar).mkQ (comp i (P.ρ.normBar (Representation.Coinvariants.mk P.ρ x))) = 0
    rw [hcompN]
    exact (Submodule.Quotient.mk_eq_zero _).2 ⟨_, rfl⟩
  let Φ : P.tateH0 →ₗ[k] ((i : ι) → (F i).tateH0) := (LinearMap.range P.ρ.normBar).liftQ L hL
  have hΦ : ∀ (z : P.ρ.invariants) (i : ι), Φ (Submodule.Quotient.mk z) i = Submodule.Quotient.mk (comp i z) :=
    fun z i => rfl
  have hinj : Function.Injective Φ := by
    rw [injective_iff_map_eq_zero]
    intro t ht
    induction t using Quotient.inductionOn' with
    | h z =>
      change Φ (Submodule.Quotient.mk z) = 0 at ht
      have hzi : ∀ i, ∃ y : F i, (F i).ρ.norm y = (z : P) i := fun i => by
        have h1 : Submodule.Quotient.mk (p := LinearMap.range (F i).ρ.normBar) (comp i z) = 0 := by
          rw [← hΦ, ht]; rfl
        obtain ⟨c, hc⟩ := (Submodule.Quotient.mk_eq_zero _).1 h1
        obtain ⟨y, rfl⟩ := Representation.Coinvariants.mk_surjective (F i).ρ c
        exact ⟨y, by
          have := congrArg Subtype.val hc
          rwa [Representation.normBar_mk, Representation.coe_normToInvariants_apply] at this⟩
      choose y hy using hzi
      change Submodule.Quotient.mk (p := LinearMap.range P.ρ.normBar) z = 0
      apply (Submodule.Quotient.mk_eq_zero _).2
      refine ⟨Representation.Coinvariants.mk P.ρ (fun i => y i), Subtype.ext ?_⟩
      rw [Representation.normBar_mk, Representation.coe_normToInvariants_apply]
      funext i
      rw [hnorm, hy]
  have hsurj : Function.Surjective Φ := fun t => by
    have hti : ∀ i, ∃ z : (F i).ρ.invariants, Submodule.Quotient.mk z = t i := fun i =>
      Submodule.Quotient.mk_surjective _ (t i)
    choose z hz using hti
    refine ⟨Submodule.Quotient.mk ⟨fun i => (z i : F i), (hinv _).2 fun i => (z i).2⟩, ?_⟩
    funext i
    rw [hΦ, ← hz i]
    rfl
  exact ⟨LinearEquiv.ofBijective Φ ⟨hinj, hsurj⟩⟩
