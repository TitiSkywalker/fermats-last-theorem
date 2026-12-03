import Definitions.Def_AlgebraicGeometry_ThetaLevelGroup
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.WittVector.Isocrystal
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
namespace P2MW.S_AlgebraicGeometry_ThetaLevel_exists_isIntertwiner_of_forall_schrod_eta_apply_eq_of_bijective

set_option autoImplicit false

open scoped BigOperators
open AlgebraicGeometry AlgebraicGeometry.ThetaLevel

namespace HeisC4a

variable {g : ℕ} (δ : Fin g → ℕ) [∀ i, NeZero (δ i)] (d : ℕ) [NeZero d] (B : Type) [CommRing B] (ω : B)

noncomputable def bE {n : ℕ} (e : Fin n ≃ HH δ) : Module.Basis (Fin n) B (HH δ → B) := (Pi.basisFun B (HH δ)).reindex e.symm

theorem bE_apply {n : ℕ} (e : Fin n ≃ HH δ) (j : Fin n) : bE δ B e j = Pi.single (e j) 1 := by
  rw [bE, Module.Basis.reindex_apply, Equiv.symm_symm, Pi.basisFun_apply]

theorem bE_repr {n : ℕ} (e : Fin n ≃ HH δ) (x : HH δ → B) (i : Fin n) : (bE δ B e).repr x i = x (e i) := by
  rw [bE, Module.Basis.repr_reindex, Finsupp.mapDomain_equiv_apply, Equiv.symm_symm, Pi.basisFun_repr]

theorem schrod_single (hω2d : ω ^ (2 * d) = 1) (z : Heis δ d) (y : HH δ) :
    schrod δ d B ω z (Pi.single y 1) = omegaPow d B ω (z.a + pair δ d z.k y) • Pi.single (y + z.h) 1 := by
  classical
  funext x
  rw [schrod_apply, Pi.smul_apply, smul_eq_mul, thetaChar]
  by_cases hx : x = y + z.h
  · subst hx
    rw [add_sub_cancel_right, Pi.single_eq_same, Pi.single_eq_same, mul_one, mul_one, omegaPow_add d B ω hω2d]
  · have hx' : x - z.h ≠ y := fun h' => hx (by rw [← h', sub_add_cancel])
    rw [Pi.single_eq_of_ne hx', Pi.single_eq_of_ne hx, mul_zero, mul_zero, mul_zero]

theorem toMatrix_schrod (hω2d : ω ^ (2 * d) = 1) {n : ℕ} (e : Fin n ≃ HH δ) (z : Heis δ d) :
    LinearMap.toMatrix (bE δ B e) (bE δ B e) (schrod δ d B ω z) = schrodMat δ d B ω e z := by
  classical
  ext i j
  rw [LinearMap.toMatrix_apply, bE_apply, schrod_single δ d B ω hω2d, bE_repr, schrodMat_apply, Pi.smul_apply,
    smul_eq_mul]
  by_cases hij : e i = e j + z.h
  · rw [if_pos hij, hij, Pi.single_eq_same, mul_one]
  · rw [if_neg hij, Pi.single_eq_of_ne hij, mul_zero]

theorem schrod_cen (c : ZMod (2 * d)) (u : HH δ → B) : schrod δ d B ω (Heis.cen c) u = omegaPow d B ω c • u := by
  funext x
  rw [schrod_apply, Pi.smul_apply, smul_eq_mul, Heis.cen_a, Heis.cen_h, Heis.cen_k, sub_zero, thetaChar, pair_zero_left,
    omegaPow_zero, one_mul]

theorem mul_theta_eq (z : Heis δ d) (y : HH δ) :
    z * Heis.theta y = Heis.cen (z.a + pair δ d z.k y) * Heis.theta (z.h + y) * Heis.eta z.k := by
  refine Heis.ext ?_ ?_ ?_ <;> simp [Heis.theta, Heis.eta, Heis.cen, pair_zero_left, pair_zero_right]

noncomputable def Tlin (γ : MulAut (Heis δ d)) (v : HH δ → B) : (HH δ → B) →ₗ[B] (HH δ → B) where
  toFun c := ∑ x : HH δ, c x • schrod δ d B ω (γ (Heis.theta x)) v
  map_add' c c' := by simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib]
  map_smul' r c := by simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.smul_sum, smul_smul]

theorem Tlin_apply (γ : MulAut (Heis δ d)) (v : HH δ → B) (c : HH δ → B) :
    Tlin δ d B ω γ v c = ∑ x : HH δ, c x • schrod δ d B ω (γ (Heis.theta x)) v := rfl

theorem Tlin_single (γ : MulAut (Heis δ d)) (v : HH δ → B) (y : HH δ) :
    Tlin δ d B ω γ v (Pi.single y 1) = schrod δ d B ω (γ (Heis.theta y)) v := by
  classical
  rw [Tlin_apply, Finset.sum_eq_single y]
  · rw [Pi.single_eq_same, one_smul]
  · intro x _ hx; rw [Pi.single_eq_of_ne hx, zero_smul]
  · intro hy; exact absurd (Finset.mem_univ y) hy

theorem Tlin_comp_schrod (hω2d : ω ^ (2 * d) = 1) (γ : MulAut (Heis δ d)) (hγ : ∀ a, γ (Heis.cen a) = Heis.cen a)
    (v : HH δ → B) (hv : ∀ k : HH δ, schrod δ d B ω (γ (Heis.eta k)) v = v) (z : Heis δ d) :
    Tlin δ d B ω γ v ∘ₗ schrod δ d B ω z = schrod δ d B ω (γ z) ∘ₗ Tlin δ d B ω γ v := by
  classical
  refine (Pi.basisFun B (HH δ)).ext fun y => ?_
  rw [Pi.basisFun_apply, LinearMap.comp_apply, LinearMap.comp_apply, schrod_single δ d B ω hω2d, map_smul,
    Tlin_single, Tlin_single]

  have hmul : schrod δ d B ω (γ z) (schrod δ d B ω (γ (Heis.theta y)) v) = schrod δ d B ω (γ (z * Heis.theta y)) v := by
    rw [map_mul, schrod_mul δ d B ω hω2d, LinearMap.comp_apply]
  rw [hmul, mul_theta_eq, map_mul, map_mul, hγ, schrod_mul δ d B ω hω2d, schrod_mul δ d B ω hω2d,
    LinearMap.comp_apply, LinearMap.comp_apply, hv, schrod_cen, add_comm z.h y]

theorem main (hδd : ∏ i, δ i = d) (ζ : B) (hζ : ζ ^ d = 1) (hω : ω ^ 2 = ζ) {n : ℕ} (e : Fin n ≃ HH δ)
    (γ : MulAut (Heis δ d)) (hγ : γ ∈ Heis.Gam δ d)
    (v : HH δ → B) (hv : ∀ k : HH δ, schrod δ d B ω (γ (Heis.eta k)) v = v)
    (hbij : Function.Bijective fun c : HH δ → B => ∑ x : HH δ, c x • schrod δ d B ω (γ (Heis.theta x)) v) :
    ∃ U : Matrix (Fin n) (Fin n) B, IsIntertwiner δ d B ω e γ U := by
  classical
  have hω2d : ω ^ (2 * d) = 1 := by rw [pow_mul, hω, hζ]
  have hγ' : ∀ a, γ (Heis.cen a) = Heis.cen a := hγ
  have hbijT : Function.Bijective (Tlin δ d B ω γ v) := hbij
  obtain ⟨Te, hTe⟩ : ∃ Te : (HH δ → B) ≃ₗ[B] (HH δ → B), (Te : (HH δ → B) →ₗ[B] (HH δ → B)) = Tlin δ d B ω γ v :=
    ⟨LinearEquiv.ofBijective (Tlin δ d B ω γ v) hbijT, rfl⟩
  refine ⟨LinearMap.toMatrix (bE δ B e) (bE δ B e) (Tlin δ d B ω γ v), ?_, fun z => ?_⟩
  ·
    have h1 : LinearMap.toMatrix (bE δ B e) (bE δ B e) (Tlin δ d B ω γ v) *
        LinearMap.toMatrix (bE δ B e) (bE δ B e) (Te.symm : (HH δ → B) →ₗ[B] (HH δ → B)) = 1 := by
      rw [← LinearMap.toMatrix_comp, ← hTe, ← LinearEquiv.coe_trans, LinearEquiv.symm_trans_self,
        LinearEquiv.refl_toLinearMap, LinearMap.toMatrix_id]
    have hdet := congrArg Matrix.det h1
    rw [Matrix.det_mul, Matrix.det_one] at hdet
    exact (Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_exists_inv.mpr ⟨_, hdet⟩)
  · rw [← toMatrix_schrod δ d B ω hω2d e z, ← toMatrix_schrod δ d B ω hω2d e (γ z), ← LinearMap.toMatrix_comp,
      ← LinearMap.toMatrix_comp, Tlin_comp_schrod δ d B ω hω2d γ hγ' v hv z]

end HeisC4a

theorem solution
    {g : ℕ} (δ : Fin g → ℕ) [∀ i, NeZero (δ i)] (d : ℕ) [NeZero d] (hδd : ∏ i, δ i = d)
    (B : Type) [CommRing B] (hd : IsUnit ((d : ℕ) : B)) (ζ ω : B) (hζ : ζ ^ d = 1)
    (hζu : ∀ j : ℕ, 0 < j → j < d → IsUnit (1 - ζ ^ j)) (hω : ω ^ 2 = ζ) {n : ℕ} (e : Fin n ≃ HH δ)
    (γ : MulAut (Heis δ d)) (hγ : γ ∈ Heis.Gam δ d)
    (v : HH δ → B) (hv : ∀ k : HH δ, schrod δ d B ω (γ (Heis.eta k)) v = v)
    (hbij : Function.Bijective fun c : HH δ → B => ∑ x : HH δ, c x • schrod δ d B ω (γ (Heis.theta x)) v) :
    ∃ U : Matrix (Fin n) (Fin n) B, IsIntertwiner δ d B ω e γ U :=
  HeisC4a.main δ d B ω hδd ζ hζ hω e γ hγ v hv hbij
