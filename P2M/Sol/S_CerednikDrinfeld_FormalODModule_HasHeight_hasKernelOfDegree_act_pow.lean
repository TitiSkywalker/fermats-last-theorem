module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_SpecialFormalFunctorG
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_hasKernelOfDegree_frobSeries
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_HasKernelOfDegree_comp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalODModule_HasHeight_hasKernelOfDegree_act_pow
attribute [-instance] instTopologicallyFGOfFiniteType

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

theorem solution
    {p : ℕ} [Fact p.Prime] {B : Type} [CommRing B] [IsNoetherianRing B]
    {X : FormalODModule p B} {h : ℕ} (hX : X.HasHeight h) (m : ℕ) :
    FormalODModule.HasKernelOfDegree (X.act ((p : Zp2 p) ^ m)) (p ^ (h * m)) := by
  have h0 : ∀ (a : Zp2 p) (i : Fin 2), MvPowerSeries.constantCoeff (X.act a i) = 0 :=
    fun a i => (X.isLawHom_act a).1 i
  induction m with
  | zero =>
    have hid : X.act ((p : Zp2 p) ^ 0) = Rigidified.frobSeries (p := p) B 0 := by
      rw [pow_zero, X.act_one]
      funext i
      show (MvPowerSeries.X i : MvPowerSeries (Fin 2) B) = MvPowerSeries.X i ^ (p ^ 0)
      rw [pow_zero, pow_one]
    rw [hid, Nat.mul_zero]
    exact CerednikDrinfeld.FormalODModule.hasKernelOfDegree_frobSeries (r := p) B 0
  | succ m ih =>
    rw [X.act_pow_add, Nat.mul_succ, pow_add, pow_one, mul_comm (p ^ (h * m)) (p ^ h)]
    exact FormalODModule.HasKernelOfDegree.comp (h0 _) (h0 _) hX ih
