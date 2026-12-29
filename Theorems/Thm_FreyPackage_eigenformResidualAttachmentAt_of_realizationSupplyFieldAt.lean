module
public import Definitions.Def_FreyPackage_EigenformRealizationSupplyField
public import Definitions.Def_FreyPackage_EigenformResidualAttachment
public import Definitions.Def_ModularCurve_AttachmentConcrete
public import Definitions.Def_ModularCurve_HeckeModule
public import P2M.Util
public import P2M.Sol.S_FreyPackage_eigenformResidualAttachmentAt_of_realizationSupplyFieldAt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem FreyPackage.eigenformResidualAttachmentAt_of_realizationSupplyFieldAt (P : FreyPackage) (M : ℕ) [NeZero M] :
    letI := ModularCurve.heckeModuleBar M; ModularCurve.FrobeniusQuadraticConcrete M P.p → P.EigenformRealizationSupplyFieldAt M → P.EigenformResidualAttachmentAt M := by p2m_exact_reverting @_root_.P2MW.S_FreyPackage_eigenformResidualAttachmentAt_of_realizationSupplyFieldAt.solution
