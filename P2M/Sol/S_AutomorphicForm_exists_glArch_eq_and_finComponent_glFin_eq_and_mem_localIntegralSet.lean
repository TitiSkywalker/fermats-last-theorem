import Definitions.Def_AutomorphicForm_LocalOrbitalBase
import Definitions.Def_DedekindDomain_Completion_BaseChange
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.NumberTheory.NumberField.CMField
import Definitions.Def_AutomorphicForm_FactorizableTestFn
import Definitions.Def_DedekindDomain_AdicValuation_InlineSpecific
import Definitions.Def_Mathlib_Algebra_Algebra_Hom
import Definitions.Def_Mathlib_IsModuleTopology
import Definitions.Def_Mathlib_RightActionInstances
import Definitions.Def_Mathlib_RingTheory_Localization_BaseChange
import Definitions.Def_AdelicDock_LocalEmbedding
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
namespace P2MW.S_AutomorphicForm_exists_glArch_eq_and_finComponent_glFin_eq_and_mem_localIntegralSet

set_option autoImplicit false

open MeasureTheory NumberField IsDedekindDomain

noncomputable section

namespace K51FUcs

open AdelicDock

section Arch

variable (R K : Type*) [CommRing R] [IsDedekindDomain R] [Field K] [NumberField K] [Algebra R K]
  [IsFractionRing R K]

def archMat (g : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing K)) : Matrix (Fin 2) (Fin 2) (AdeleRing R K) :=
  Matrix.of fun i j => ((g i j, (1 : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing R K)) i j) : AdeleRing R K)

theorem mapMatrix_arch_archMat (g : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing K)) :
    (AdelicLevel.adeleArch R K).mapMatrix (archMat R K g) = g := by
  ext i j
  simp [archMat, RingHom.mapMatrix_apply, Matrix.map_apply, AdelicLevel.adeleArch_apply]

theorem mapMatrix_fin_archMat (g : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing K)) :
    (AdelicLevel.adeleFin R K).mapMatrix (archMat R K g) = 1 := by
  ext i j
  simp [archMat, RingHom.mapMatrix_apply, Matrix.map_apply, AdelicLevel.adeleFin_apply]

theorem archMat_one : archMat R K 1 = 1 :=
  matrix_eq_of_mapMatrix_arch_fin_eq R K (by rw [mapMatrix_arch_archMat, map_one])
    (by rw [mapMatrix_fin_archMat, map_one])

theorem archMat_mul (g h : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing K)) :
    archMat R K (g * h) = archMat R K g * archMat R K h :=
  matrix_eq_of_mapMatrix_arch_fin_eq R K
    (by rw [map_mul, mapMatrix_arch_archMat, mapMatrix_arch_archMat, mapMatrix_arch_archMat])
    (by rw [map_mul, mapMatrix_fin_archMat, mapMatrix_fin_archMat, mapMatrix_fin_archMat, mul_one])

def archEmbed : GL (Fin 2) (InfiniteAdeleRing K) →* GL (Fin 2) (AdeleRing R K) where
  toFun g :=
    { val := archMat R K g
      inv := archMat R K ((g⁻¹ : GL (Fin 2) (InfiniteAdeleRing K)) : Matrix _ _ _)
      val_inv := by rw [← archMat_mul, Units.mul_inv, archMat_one]
      inv_val := by rw [← archMat_mul, Units.inv_mul, archMat_one] }
  map_one' := Units.ext (by simp only [Units.val_one]; exact archMat_one R K)
  map_mul' g h := Units.ext (by simp only [Units.val_mul]; exact archMat_mul R K _ _)

theorem coe_archEmbed (g : GL (Fin 2) (InfiniteAdeleRing K)) :
    ((archEmbed R K g : GL (Fin 2) (AdeleRing R K)) : Matrix _ _ _) = archMat R K g := rfl

theorem glArch_archEmbed (g : GL (Fin 2) (InfiniteAdeleRing K)) :
    AdelicLevel.glArch R K (archEmbed R K g) = g := by
  refine Matrix.GeneralLinearGroup.ext fun i j => ?_
  rw [AdelicLevel.glArch_apply, coe_archEmbed]
  rfl

theorem glFin_archEmbed (g : GL (Fin 2) (InfiniteAdeleRing K)) :
    AdelicLevel.glFin R K (archEmbed R K g) = 1 := by
  refine Matrix.GeneralLinearGroup.ext fun i j => ?_
  rw [AdelicLevel.glFin_apply, coe_archEmbed, Units.val_one]
  rfl

def splice2 (a : GL (Fin 2) (InfiniteAdeleRing K)) (h : GL (Fin 2) (FiniteAdeleRing R K)) :
    GL (Fin 2) (AdeleRing R K) :=
  archEmbed R K a * finEmbed R K h

theorem glArch_splice2 (a : GL (Fin 2) (InfiniteAdeleRing K)) (h : GL (Fin 2) (FiniteAdeleRing R K)) :
    AdelicLevel.glArch R K (splice2 R K a h) = a := by
  rw [splice2, map_mul, glArch_archEmbed, glArch_finEmbed, mul_one]

theorem glFin_splice2 (a : GL (Fin 2) (InfiniteAdeleRing K)) (h : GL (Fin 2) (FiniteAdeleRing R K)) :
    AdelicLevel.glFin R K (splice2 R K a h) = h := by
  rw [splice2, map_mul, glFin_archEmbed, glFin_finEmbed, one_mul]

end Arch

section Local

variable (K : Type) [Field K] [NumberField K]

def spliceAt (v : HeightOneSpectrum (𝓞 K)) (h : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K))
    (x : GL (Fin 2) (v.adicCompletion K)) : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K) :=
  h * localEmbed (𝓞 K) K v ((AdelicLevel.finComponent (𝓞 K) K v h)⁻¹ * x)

theorem finComponent_spliceAt_self (v : HeightOneSpectrum (𝓞 K)) (h : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K))
    (x : GL (Fin 2) (v.adicCompletion K)) :
    AdelicLevel.finComponent (𝓞 K) K v (spliceAt K v h x) = x := by
  rw [spliceAt, map_mul, finComponent_localEmbed_self, mul_inv_cancel_left]

theorem finComponent_spliceAt_of_ne (v : HeightOneSpectrum (𝓞 K)) (h : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K))
    (x : GL (Fin 2) (v.adicCompletion K)) {w : HeightOneSpectrum (𝓞 K)} (hw : w ≠ v) :
    AdelicLevel.finComponent (𝓞 K) K w (spliceAt K v h x) = AdelicLevel.finComponent (𝓞 K) K w h := by
  rw [spliceAt, map_mul, finComponent_localEmbed_of_ne (𝓞 K) K v _ hw, mul_one]

end Local

end K51FUcs

end

open K51FUcs in
theorem solution
    (K : Type) [Field K] [NumberField K]
    (S : Finset (HeightOneSpectrum (𝓞 K)))
    (a : GL (Fin 2) (InfiniteAdeleRing K))
    (x : ∀ v : HeightOneSpectrum (𝓞 K), GL (Fin 2) (v.adicCompletion K)) :
    ∃ g : GL (Fin 2) (AdeleRing (𝓞 K) K),
      AdelicLevel.glArch (𝓞 K) K g = a ∧
      (∀ v ∈ S, AdelicLevel.finComponent (𝓞 K) K v (AdelicLevel.glFin (𝓞 K) K g) = x v) ∧
      ∀ v ∉ S, AdelicLevel.finComponent (𝓞 K) K v (AdelicLevel.glFin (𝓞 K) K g) ∈
        AutomorphicForm.localIntegralSet K v := by
  classical
  have hfin : ∃ h : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K),
      (∀ v ∈ S, AdelicLevel.finComponent (𝓞 K) K v h = x v) ∧
      ∀ v ∉ S, AdelicLevel.finComponent (𝓞 K) K v h = 1 := by
    induction S using Finset.induction_on with
    | empty => exact ⟨1, fun v hv => absurd hv (Finset.notMem_empty v), fun v _ => map_one _⟩
    | insert p T hpT ih =>
      obtain ⟨h, h1, h2⟩ := ih
      refine ⟨spliceAt K p h (x p), fun v hv => ?_, fun v hv => ?_⟩
      · rcases Finset.mem_insert.1 hv with rfl | hv'
        · exact finComponent_spliceAt_self K _ h (x _)
        · have hvp : v ≠ p := fun e => hpT (e ▸ hv')
          rw [finComponent_spliceAt_of_ne K p h (x p) hvp]
          exact h1 v hv'
      · have hvp : v ≠ p := fun e => hv (e ▸ Finset.mem_insert_self p T)
        rw [finComponent_spliceAt_of_ne K p h (x p) hvp]
        exact h2 v fun h' => hv (Finset.mem_insert_of_mem h')
  obtain ⟨h, h1, h2⟩ := hfin
  refine ⟨splice2 (𝓞 K) K a h, glArch_splice2 (𝓞 K) K a h, fun v hv => ?_, fun v hv => ?_⟩
  · rw [glFin_splice2]; exact h1 v hv
  · rw [glFin_splice2, h2 v hv]; exact AutomorphicForm.one_mem_localIntegralSet K v
