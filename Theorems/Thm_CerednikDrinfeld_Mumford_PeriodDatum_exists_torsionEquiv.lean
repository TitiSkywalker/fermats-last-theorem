module
public import Definitions.Def_CerednikDrinfeld_MumfordPeriod
public import Mathlib.Algebra.Exact
public import Mathlib.Combinatorics.SimpleGraph.Acyclic
public import Mathlib.Data.ZMod.QuotientRing
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_Mumford_PeriodDatum_exists_torsionEquiv
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open ModularCurve CerednikDrinfeld CerednikDrinfeld.Mumford

theorem CerednikDrinfeld.Mumford.PeriodDatum.exists_torsionEquiv
    {E V : Type} [Fintype E] [DecidableEq V] {D : DegeneracyData E V}
    {K L : Type} [Field K] [Field L] [Algebra K L] {ord : Additive Kˣ →+ ℤ}
    (P : PeriodDatum D K L ord) {p : ℕ} [Fact p.Prime] {ζ : Lˣ} (hζ : IsPrimitiveRoot ζ p) :
    ∃ e : ↥(Submodule.torsionBy ℤ ↥P.U (p : ℤ)) ≃ₗ[ℤ] (↥(ribbonKernel D) →ₗ[ℤ] ZMod p),
      ∀ (v : ↥(Submodule.torsionBy ℤ ↥P.U (p : ℤ))) (z : ↥(ribbonKernel D)),
        ((v : ↥P.U) : P.TorusPoints) z = Additive.ofMul (ζ ^ (e v z).val) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_Mumford_PeriodDatum_exists_torsionEquiv.solution
