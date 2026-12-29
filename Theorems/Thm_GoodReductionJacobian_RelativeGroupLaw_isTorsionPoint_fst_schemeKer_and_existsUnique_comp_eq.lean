module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
public import Definitions.Def_GoodReductionJacobian_RelativeGroupLawKernel
public import P2M.Util
public import P2M.Sol.S_GoodReductionJacobian_RelativeGroupLaw_isTorsionPoint_fst_schemeKer_and_existsUnique_comp_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

universe u

theorem GoodReductionJacobian.RelativeGroupLaw.isTorsionPoint_fst_schemeKer_and_existsUnique_comp_eq
    {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)} (L : RelativeGroupLaw R f) (n : ℕ) :
    ∃ hu : pullback.fst (L.schemeNsmul n) (L.one (𝟙 (Spec (CommRingCat.of R)))).1 ≫ f = L.schemeKerStr n,
      L.IsTorsionPoint (L.schemeKerStr n) n ⟨pullback.fst (L.schemeNsmul n) (L.one (𝟙 _)).1, hu⟩ ∧
      ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (z : SchemeHomOver t f), L.IsTorsionPoint t n z →
        ∃! g : T ⟶ L.schemeKer n, g ≫ pullback.fst (L.schemeNsmul n) (L.one (𝟙 _)).1 = z.1 := by p2m_exact_reverting @_root_.P2MW.S_GoodReductionJacobian_RelativeGroupLaw_isTorsionPoint_fst_schemeKer_and_existsUnique_comp_eq.solution
