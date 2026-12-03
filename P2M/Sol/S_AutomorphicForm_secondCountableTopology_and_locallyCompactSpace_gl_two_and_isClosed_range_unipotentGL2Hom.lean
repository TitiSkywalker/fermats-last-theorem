import Definitions.Def_AutomorphicForm_ConstantTerm
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Normed.Field.Instances
import Mathlib.Computability.Primrec.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.Lemmas
import Definitions.Def_NumberField_Completion_Finite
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
import Definitions.Def_Mathlib_LinearAlgebra_Countable
namespace P2MW.S_AutomorphicForm_secondCountableTopology_and_locallyCompactSpace_gl_two_and_isClosed_range_unipotentGL2Hom

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm MeasureTheory Topology

theorem solution
    (K : Type*) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K)) :
    SecondCountableTopology (GL (Fin 2) (v.adicCompletion K)) ∧
    LocallyCompactSpace (GL (Fin 2) (v.adicCompletion K)) ∧
    IsClosed ((unipotentGL2Hom (R := v.adicCompletion K)).range : Set (GL (Fin 2) (v.adicCompletion K))) ∧
    (∀ {_m : MeasurableSpace ↥(unipotentGL2Hom (R := v.adicCompletion K)).range}
      (μN : Measure ↥(unipotentGL2Hom (R := v.adicCompletion K)).range) [μN.IsMulLeftInvariant],
      μN.IsMulRightInvariant) := by
  haveI i1 : SecondCountableTopology (Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) :=
    show SecondCountableTopology (Fin 2 → Fin 2 → v.adicCompletion K) from inferInstance
  haveI i2 : LocallyCompactSpace (Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) :=
    show LocallyCompactSpace (Fin 2 → Fin 2 → v.adicCompletion K) from inferInstance
  haveI i3 : SecondCountableTopology (Matrix (Fin 2) (Fin 2) (v.adicCompletion K))ᵐᵒᵖ :=
    MulOpposite.opHomeomorph.symm.secondCountableTopology
  haveI i4 : LocallyCompactSpace (Matrix (Fin 2) (Fin 2) (v.adicCompletion K))ᵐᵒᵖ :=
    MulOpposite.opHomeomorph.symm.isClosedEmbedding.locallyCompactSpace
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact (Units.isEmbedding_embedProduct (M := Matrix (Fin 2) (Fin 2) (v.adicCompletion K))).isInducing.secondCountableTopology
  · exact (Units.isClosedEmbedding_embedProduct (α := Matrix (Fin 2) (Fin 2) (v.adicCompletion K))).locallyCompactSpace
  · have hset : ((unipotentGL2Hom (R := v.adicCompletion K)).range : Set (GL (Fin 2) (v.adicCompletion K))) =
        {g : GL (Fin 2) (v.adicCompletion K) |
          (g : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) 0 0 = 1 ∧
          (g : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) 1 1 = 1 ∧
          (g : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) 1 0 = 0} := by
      ext g
      simp only [SetLike.mem_coe, MonoidHom.mem_range, Set.mem_setOf_eq]
      constructor
      · rintro ⟨x, rfl⟩
        simp [unipotentGL2Hom, unipotentGL2]
      · rintro ⟨h00, h11, h10⟩
        refine ⟨Multiplicative.ofAdd ((g : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) 0 1), ?_⟩
        apply Units.ext
        ext i j
        fin_cases i <;> fin_cases j <;> simp [unipotentGL2Hom, unipotentGL2, h00, h11, h10]
    rw [hset]
    have hc : Continuous (fun g : GL (Fin 2) (v.adicCompletion K) => (g : Matrix (Fin 2) (Fin 2) (v.adicCompletion K))) :=
      Units.continuous_val
    refine IsClosed.inter ?_ (IsClosed.inter ?_ ?_)
    · exact isClosed_eq ((continuous_apply_apply 0 0).comp hc) continuous_const
    · exact isClosed_eq ((continuous_apply_apply 1 1).comp hc) continuous_const
    · exact isClosed_eq ((continuous_apply_apply 1 0).comp hc) continuous_const
  · intro _m μN _
    have hcomm : ∀ a b : ↥(unipotentGL2Hom (R := v.adicCompletion K)).range, a * b = b * a := by
      rintro ⟨a, ha⟩ ⟨b, hb⟩
      obtain ⟨x, rfl⟩ := MonoidHom.mem_range.mp ha
      obtain ⟨y, rfl⟩ := MonoidHom.mem_range.mp hb
      apply Subtype.ext
      simp only [Subgroup.coe_mul, ← map_mul, mul_comm x y]
    refine ⟨fun g => ?_⟩
    have hfun : (fun x : ↥(unipotentGL2Hom (R := v.adicCompletion K)).range => x * g) = (fun x => g * x) :=
      funext (fun x => hcomm x g)
    rw [hfun]
    exact MeasureTheory.map_mul_left_eq_self μN g
