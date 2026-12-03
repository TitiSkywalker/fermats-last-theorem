import Mathlib
import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_latticeMap_scalarGL_eq_self_of_hasDetIndex

set_option autoImplicit false

open scoped TensorProduct
open LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega

namespace R4CDMDetIndex

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]

theorem latticeMap_scalarGL_stdLattice_of_isUnit (a : 𝒪) (ha : IsUnit a) (c : Kˣ)
    (hc : algebraMap 𝒪 K a = (c : K)) :
    latticeMap (scalarGL c) (stdLattice 𝒪 K) = stdLattice 𝒪 K := by
  obtain ⟨b, hab⟩ := ha.exists_right_inv
  have hcinv : ((c⁻¹ : Kˣ) : K) = algebraMap 𝒪 K b := by
    have h1 : (c : K) * algebraMap 𝒪 K b = 1 := by
      rw [← hc, ← map_mul, hab, map_one]
    calc ((c⁻¹ : Kˣ) : K) = ((c⁻¹ : Kˣ) : K) * ((c : K) * algebraMap 𝒪 K b) := by rw [h1, mul_one]
      _ = algebraMap 𝒪 K b := by rw [← mul_assoc, Units.inv_mul, one_mul]
  apply le_antisymm
  · intro v hv
    obtain ⟨w, hw, rfl⟩ := mem_latticeMap_scalarGL.mp hv
    rw [mem_stdLattice] at hw ⊢
    intro i
    rw [Pi.smul_apply, smul_eq_mul, ← hc]
    obtain ⟨y, hy⟩ := hw i
    exact ⟨a * y, by rw [map_mul, hy]⟩
  · intro v hv
    rw [mem_stdLattice] at hv
    refine mem_latticeMap_scalarGL.mpr ⟨((c⁻¹ : Kˣ) : K) • v, ?_, ?_⟩
    · rw [mem_stdLattice]
      intro i
      rw [Pi.smul_apply, smul_eq_mul, hcinv]
      obtain ⟨y, hy⟩ := hv i
      exact ⟨b * y, by rw [map_mul, hy]⟩
    · rw [smul_smul, Units.mul_inv, one_smul]

theorem det_scalarGL (c : Kˣ) :
    ((Matrix.GeneralLinearGroup.det (scalarGL c) : Kˣ) : K) = (c : K) ^ 2 := by
  rw [Matrix.GeneralLinearGroup.val_det_apply, scalarGL_coe, Matrix.det_smul, Matrix.det_one, mul_one,
    Fintype.card_fin]

end R4CDMDetIndex

open R4CDMDetIndex in
theorem solution
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
    [IsFractionRing 𝒪 K] {π : 𝒪} (hπ : Irreducible π) (N : Submodule 𝒪 (Fin 2 → K)) (c : Kˣ) (e : ℤ)
    (h : HasDetIndex π N e) (h' : HasDetIndex π (latticeMap (scalarGL c) N) e) : latticeMap (scalarGL c) N = N := by
  obtain ⟨g, hg, u, hu⟩ := h
  obtain ⟨g', hg', u', hu'⟩ := h'
  have hinj : Function.Injective (algebraMap 𝒪 K) := IsFractionRing.injective 𝒪 K
  have hπK : algebraMap 𝒪 K π ≠ 0 := fun h0 => hπ.ne_zero (hinj (by rw [h0, map_zero]))

  have hfix : latticeMap (g'⁻¹ * (scalarGL c * g)) (stdLattice 𝒪 K) = stdLattice 𝒪 K := by
    rw [latticeMap_mul, latticeMap_mul, hg, ← hg', latticeMap_inv_latticeMap]
  obtain ⟨k, hk⟩ := (latticeMap_stdLattice_eq_iff_mem_range _).mp hfix

  have hdet : algebraMap 𝒪 K ((Matrix.GeneralLinearGroup.det k : 𝒪ˣ) : 𝒪) *
      ((Matrix.GeneralLinearGroup.det g' : Kˣ) : K) =
      (c : K) ^ 2 * ((Matrix.GeneralLinearGroup.det g : Kˣ) : K) := by
    have h1 : Matrix.GeneralLinearGroup.det (Matrix.GeneralLinearGroup.map (algebraMap 𝒪 K) k) =
        Matrix.GeneralLinearGroup.det (g'⁻¹ * (scalarGL c * g)) := by rw [hk]
    rw [Matrix.GeneralLinearGroup.map_det, map_mul, map_mul, map_inv] at h1
    have h2 := congrArg (fun x : Kˣ => ((Matrix.GeneralLinearGroup.det g' * x : Kˣ) : K)) h1
    rw [← mul_assoc, mul_inv_cancel, one_mul, Units.val_mul, Units.val_mul, Units.coe_map, det_scalarGL] at h2
    rw [mul_comm]
    exact h2

  set w : 𝒪ˣ := Matrix.GeneralLinearGroup.det k * u' * u⁻¹ with hw
  have hc2 : (c : K) ^ 2 = algebraMap 𝒪 K ((w : 𝒪ˣ) : 𝒪) := by
    have hπe : (algebraMap 𝒪 K π) ^ e ≠ 0 := zpow_ne_zero e hπK
    have hug : ((Matrix.GeneralLinearGroup.det g : Kˣ) : K) ≠ 0 := Units.ne_zero _
    rw [hu', hu] at hdet

    have huK : algebraMap 𝒪 K ((u : 𝒪ˣ) : 𝒪) ≠ 0 := by
      intro h0; exact (u.isUnit.map (algebraMap 𝒪 K)).ne_zero h0
    have key : (c : K) ^ 2 * algebraMap 𝒪 K ((u : 𝒪ˣ) : 𝒪) =
        algebraMap 𝒪 K ((Matrix.GeneralLinearGroup.det k : 𝒪ˣ) : 𝒪) * algebraMap 𝒪 K ((u' : 𝒪ˣ) : 𝒪) := by
      apply mul_right_cancel₀ hπe
      rw [mul_assoc, mul_assoc]; exact hdet.symm
    have hwval : ((w : 𝒪ˣ) : 𝒪) * ((u : 𝒪ˣ) : 𝒪) =
        ((Matrix.GeneralLinearGroup.det k : 𝒪ˣ) : 𝒪) * ((u' : 𝒪ˣ) : 𝒪) := by
      rw [hw, Units.val_mul, Units.val_mul, mul_assoc, Units.inv_mul, mul_one]
    apply mul_right_cancel₀ huK
    rw [key, ← map_mul, ← map_mul, hwval]

  obtain ⟨a, ha⟩ : ∃ a : 𝒪, algebraMap 𝒪 K a = (c : K) := by
    refine IsIntegrallyClosed.exists_algebraMap_eq_of_isIntegral_pow (n := 2) (by norm_num) ?_
    rw [hc2]; exact isIntegral_algebraMap
  have haunit : IsUnit a := by
    have h2 : a * a = ((w : 𝒪ˣ) : 𝒪) := hinj (by rw [map_mul, ha, ← sq, hc2])
    exact isUnit_of_mul_isUnit_left (h2 ▸ w.isUnit)

  have hstd : latticeMap (scalarGL c) (stdLattice 𝒪 K) = stdLattice 𝒪 K :=
    latticeMap_scalarGL_stdLattice_of_isUnit a haunit c ha
  calc latticeMap (scalarGL c) N = latticeMap (scalarGL c * g) (stdLattice 𝒪 K) := by rw [latticeMap_mul, hg]
    _ = latticeMap (g * scalarGL c) (stdLattice 𝒪 K) := by rw [scalarGL_mul_comm]
    _ = N := by rw [latticeMap_mul, hstd, hg]
