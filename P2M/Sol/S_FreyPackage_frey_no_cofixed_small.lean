module
public import Theorems.Thm_fermatLastTheoremFive
public import Theorems.Thm_fermatLastTheoremSeven
public import Theorems.Thm_fermatLastTheoremThirteen
public import Definitions.Def_FLTPrelim_FreyPackage
public import Definitions.Def_FLTPrelim_GaloisRep
public import Definitions.Def_FLTPrelim_CofixedLine
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_FreyPackage_frey_no_cofixed_small

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point

namespace FreyPackage p2m_export "FreyPackage" "freyCurve c p a hc0 ha0 b hFLT hb0" end FreyPackage
namespace FreyPackage
p2m_open_scoped "FreyPackage" in

private theorem _root_.FreyPackage.p_ne_of_fermatLastTheoremFor_K (P : FreyPackage) {n : ℕ}
    (hn : FermatLastTheoremFor n) : P.p ≠ n := by
  intro h
  have hint := (fermatLastTheoremFor_iff_int.mp hn) P.a P.b P.c P.ha0 P.hb0 P.hc0
  rw [← h] at hint
  exact hint P.hFLT

end FreyPackage
p2m_export "" "FreyPackage.p_ne_of_fermatLastTheoremFor_K"
theorem solution (P : FreyPackage) (hp : P.p = 5 ∨ P.p = 7 ∨ P.p = 13) : ¬ HasGaloisStableCofixedLine (K := AlgebraicClosure ℚ) ℚ P.freyCurve P.p := by
  rcases hp with h | h | h
  · exact absurd h (P.p_ne_of_fermatLastTheoremFor_K fermatLastTheoremFive)
  · exact absurd h (P.p_ne_of_fermatLastTheoremFor_K fermatLastTheoremSeven)
  · exact absurd h (P.p_ne_of_fermatLastTheoremFor_K fermatLastTheoremThirteen)
