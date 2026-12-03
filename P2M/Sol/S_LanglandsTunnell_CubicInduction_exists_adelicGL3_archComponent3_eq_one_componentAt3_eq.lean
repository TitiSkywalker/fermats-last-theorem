import Definitions.Def_LanglandsTunnell_CubicInduction_Carrier
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.ModelTheory.Basic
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
attribute [-ext] IsDedekindDomain.HeightOneSpectrum.adicCompletion.ext
namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_adelicGL3_archComponent3_eq_one_componentAt3_eq

set_option autoImplicit false

open IsDedekindDomain NumberField LanglandsTunnell.CubicInduction

namespace Ws23Embed3

open IsDedekindDomain NumberField AdelicDock

variable (R K : Type*) [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K] [IsFractionRing R K]
  (v : HeightOneSpectrum R)

theorem matrix_eq_of_forall {n : ℕ} {M N : Matrix (Fin n) (Fin n) (FiniteAdeleRing R K)}
    (h : ∀ w : HeightOneSpectrum R,
      (AdelicLevel.finAdeleEval R K w).mapMatrix M = (AdelicLevel.finAdeleEval R K w).mapMatrix N) :
    M = N := by
  ext i j w
  have hw := congrFun (congrFun (h w) i) j
  simpa only [RingHom.mapMatrix_apply, Matrix.map_apply, AdelicLevel.finAdeleEval_apply] using hw

noncomputable def localMat3 (g : Matrix (Fin 3) (Fin 3) (v.adicCompletion K)) : Matrix (Fin 3) (Fin 3) (FiniteAdeleRing R K) :=
  Matrix.of fun i j => splice R K v ((1 : Matrix (Fin 3) (Fin 3) (FiniteAdeleRing R K)) i j) (g i j)

theorem mapMatrix_localMat3_self (g : Matrix (Fin 3) (Fin 3) (v.adicCompletion K)) :
    (AdelicLevel.finAdeleEval R K v).mapMatrix (localMat3 R K v g) = g := by
  ext i j
  simp [RingHom.mapMatrix_apply, Matrix.map_apply, AdelicLevel.finAdeleEval_apply, localMat3]

theorem mapMatrix_localMat3_of_ne (g : Matrix (Fin 3) (Fin 3) (v.adicCompletion K))
    {w : HeightOneSpectrum R} (hw : w ≠ v) :
    (AdelicLevel.finAdeleEval R K w).mapMatrix (localMat3 R K v g) = 1 := by
  ext i j
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, AdelicLevel.finAdeleEval_apply, localMat3, Matrix.of_apply,
    splice_apply_of_ne R K v _ _ hw]
  rw [Matrix.one_apply, Matrix.one_apply]
  split_ifs <;> rfl

theorem localMat3_one : localMat3 R K v 1 = 1 := by
  refine matrix_eq_of_forall R K fun w => ?_
  by_cases hw : w = v
  · subst hw; rw [mapMatrix_localMat3_self, map_one]
  · rw [mapMatrix_localMat3_of_ne R K v _ hw, map_one]

theorem localMat3_mul (g h : Matrix (Fin 3) (Fin 3) (v.adicCompletion K)) :
    localMat3 R K v (g * h) = localMat3 R K v g * localMat3 R K v h := by
  refine matrix_eq_of_forall R K fun w => ?_
  by_cases hw : w = v
  · subst hw; rw [map_mul, mapMatrix_localMat3_self, mapMatrix_localMat3_self, mapMatrix_localMat3_self]
  · rw [map_mul, mapMatrix_localMat3_of_ne R K v _ hw, mapMatrix_localMat3_of_ne R K v _ hw,
      mapMatrix_localMat3_of_ne R K v _ hw, mul_one]

noncomputable def adelicMat3 (g : Matrix (Fin 3) (Fin 3) (v.adicCompletion K)) : Matrix (Fin 3) (Fin 3) (AdeleRing R K) :=
  Matrix.of fun i j => ((1 : Matrix (Fin 3) (Fin 3) (InfiniteAdeleRing K)) i j, localMat3 R K v g i j)

theorem mapMatrix_adeleArch_adelicMat3 (g : Matrix (Fin 3) (Fin 3) (v.adicCompletion K)) :
    (AdelicLevel.adeleArch R K).mapMatrix (adelicMat3 R K v g) = 1 := by
  ext i j
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, AdelicLevel.adeleArch_apply, adelicMat3, Matrix.of_apply]

theorem mapMatrix_adeleFin_adelicMat3 (g : Matrix (Fin 3) (Fin 3) (v.adicCompletion K)) :
    (AdelicLevel.adeleFin R K).mapMatrix (adelicMat3 R K v g) = localMat3 R K v g := by
  ext i j
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, AdelicLevel.adeleFin_apply, adelicMat3, Matrix.of_apply]

theorem adelic_matrix_eq {n : ℕ} {M N : Matrix (Fin n) (Fin n) (AdeleRing R K)}
    (h₁ : (AdelicLevel.adeleArch R K).mapMatrix M = (AdelicLevel.adeleArch R K).mapMatrix N)
    (h₂ : (AdelicLevel.adeleFin R K).mapMatrix M = (AdelicLevel.adeleFin R K).mapMatrix N) : M = N := by
  ext i j
  have hw₁ := congrFun (congrFun h₁ i) j
  have hw₂ := congrFun (congrFun h₂ i) j
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, AdelicLevel.adeleArch_apply,
    AdelicLevel.adeleFin_apply] at hw₁ hw₂
  exact Prod.ext hw₁ hw₂

theorem adelicMat3_one : adelicMat3 R K v 1 = 1 := by
  refine adelic_matrix_eq R K ?_ ?_
  · rw [mapMatrix_adeleArch_adelicMat3, map_one]
  · rw [mapMatrix_adeleFin_adelicMat3, localMat3_one, map_one]

theorem adelicMat3_mul (g h : Matrix (Fin 3) (Fin 3) (v.adicCompletion K)) :
    adelicMat3 R K v (g * h) = adelicMat3 R K v g * adelicMat3 R K v h := by
  refine adelic_matrix_eq R K ?_ ?_
  · rw [map_mul, mapMatrix_adeleArch_adelicMat3, mapMatrix_adeleArch_adelicMat3, mapMatrix_adeleArch_adelicMat3, mul_one]
  · rw [map_mul, mapMatrix_adeleFin_adelicMat3, mapMatrix_adeleFin_adelicMat3, mapMatrix_adeleFin_adelicMat3,
      localMat3_mul]

noncomputable def adelicGL3 (y : GL (Fin 3) (v.adicCompletion K)) : GL (Fin 3) (AdeleRing R K) where
  val := adelicMat3 R K v (y : Matrix (Fin 3) (Fin 3) (v.adicCompletion K))
  inv := adelicMat3 R K v ((y⁻¹ : GL (Fin 3) (v.adicCompletion K)) : Matrix (Fin 3) (Fin 3) (v.adicCompletion K))
  val_inv := by rw [← adelicMat3_mul, ← Units.val_mul, mul_inv_cancel, Units.val_one, adelicMat3_one]
  inv_val := by rw [← adelicMat3_mul, ← Units.val_mul, inv_mul_cancel, Units.val_one, adelicMat3_one]

end Ws23Embed3

open IsDedekindDomain NumberField LanglandsTunnell.CubicInduction in
theorem solution
    (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K)) (y : GL (Fin 3) (v.adicCompletion K)) :
    ∃ k : AdelicGL 3 (𝓞 K) K,
      archComponent3 (𝓞 K) K k = 1 ∧ componentAt3 (𝓞 K) K v k = y ∧
      ∀ w : HeightOneSpectrum (𝓞 K), w ≠ v → componentAt3 (𝓞 K) K w k = 1 := by
  refine ⟨Ws23Embed3.adelicGL3 (𝓞 K) K v y, ?_, ?_, ?_⟩
  · refine Units.ext ?_
    show (AdelicLevel.adeleArch (𝓞 K) K).mapMatrix
        (Ws23Embed3.adelicMat3 (𝓞 K) K v (y : Matrix (Fin 3) (Fin 3) (v.adicCompletion K))) = 1
    exact Ws23Embed3.mapMatrix_adeleArch_adelicMat3 (𝓞 K) K v _
  · refine Units.ext ?_
    show ((AdelicLevel.finAdeleEval (𝓞 K) K v).comp (AdelicLevel.adeleFin (𝓞 K) K)).mapMatrix
        (Ws23Embed3.adelicMat3 (𝓞 K) K v (y : Matrix (Fin 3) (Fin 3) (v.adicCompletion K))) =
      (y : Matrix (Fin 3) (Fin 3) (v.adicCompletion K))
    have : ((AdelicLevel.finAdeleEval (𝓞 K) K v).comp (AdelicLevel.adeleFin (𝓞 K) K)).mapMatrix
        (Ws23Embed3.adelicMat3 (𝓞 K) K v (y : Matrix (Fin 3) (Fin 3) (v.adicCompletion K))) =
        (AdelicLevel.finAdeleEval (𝓞 K) K v).mapMatrix ((AdelicLevel.adeleFin (𝓞 K) K).mapMatrix
          (Ws23Embed3.adelicMat3 (𝓞 K) K v (y : Matrix (Fin 3) (Fin 3) (v.adicCompletion K)))) := by
      ext i j; rfl
    rw [this, Ws23Embed3.mapMatrix_adeleFin_adelicMat3, Ws23Embed3.mapMatrix_localMat3_self]
  · intro w hw
    refine Units.ext ?_
    show ((AdelicLevel.finAdeleEval (𝓞 K) K w).comp (AdelicLevel.adeleFin (𝓞 K) K)).mapMatrix
        (Ws23Embed3.adelicMat3 (𝓞 K) K v (y : Matrix (Fin 3) (Fin 3) (v.adicCompletion K))) = 1
    have : ((AdelicLevel.finAdeleEval (𝓞 K) K w).comp (AdelicLevel.adeleFin (𝓞 K) K)).mapMatrix
        (Ws23Embed3.adelicMat3 (𝓞 K) K v (y : Matrix (Fin 3) (Fin 3) (v.adicCompletion K))) =
        (AdelicLevel.finAdeleEval (𝓞 K) K w).mapMatrix ((AdelicLevel.adeleFin (𝓞 K) K).mapMatrix
          (Ws23Embed3.adelicMat3 (𝓞 K) K v (y : Matrix (Fin 3) (Fin 3) (v.adicCompletion K)))) := by
      ext i j; rfl
    rw [this, Ws23Embed3.mapMatrix_adeleFin_adelicMat3, Ws23Embed3.mapMatrix_localMat3_of_ne (𝓞 K) K v _ hw]
