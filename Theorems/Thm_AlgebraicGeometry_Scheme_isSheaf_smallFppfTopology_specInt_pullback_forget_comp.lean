module
public import Definitions.Def_AlgebraicGeometry_FppfSiteCohomology
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_Scheme_isSheaf_smallFppfTopology_specInt_pullback_forget_comp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
open CategoryTheory AlgebraicGeometry AlgebraicGeometry.Scheme
theorem AlgebraicGeometry.Scheme.isSheaf_smallFppfTopology_specInt_pullback_forget_comp
    {T : Scheme.{0}} (ι : T ⟶ specInt)
    (X : Sheaf Scheme.fppfTopology.{0} Ab.{1}) :
    Presheaf.IsSheaf (smallFppfTopology specInt)
      ((Scheme.Fppf.forget specInt ⋙ Over.pullback ι ⋙ Over.forget T).op ⋙ X.obj) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_isSheaf_smallFppfTopology_specInt_pullback_forget_comp.solution
