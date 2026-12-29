module
public import Definitions.Def_GaloisRep_DeformationRingData
public import Definitions.Def_CuspForm_HeckeGaloisRepDatum
public import Definitions.Def_CuspForm_HeckeLocal
public import Definitions.Def_FLTPrelim_ModularRep
public import Definitions.Def_GaloisRep_LocalConditions
public import Definitions.Def_GaloisRep_Flat
public import Definitions.Def_EllipticCurve_TateModule
public import Definitions.Def_Algebra_PatchingDatum
public import Mathlib.RingTheory.Ideal.Cotangent
public import Mathlib.RingTheory.Length
public import P2M.Sol.S_CuspForm_heckeLocal_exists_finite_extension_nonempty_algHom
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point
theorem CuspForm.heckeLocal.exists_finite_extension_nonempty_algHom
    (N : ℕ) [NeZero N] (S : Finset ℕ)
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    [IsAdicComplete (IsLocalRing.maximalIdeal 𝒪) 𝒪] [Finite (IsLocalRing.ResidueField 𝒪)] [CharZero 𝒪]
    [Fact (CuspForm.HasIntegralStructure N 2)]
    (θ : CuspForm.heckeAlgebra N 2 (↑S : Set ℕ) →+* IsLocalRing.ResidueField 𝒪) :
    ∃ (𝒪' : Type) (_ : CommRing 𝒪') (_ : IsDomain 𝒪') (_ : IsDiscreteValuationRing 𝒪')
      (_ : IsAdicComplete (IsLocalRing.maximalIdeal 𝒪') 𝒪')
      (_ : Finite (IsLocalRing.ResidueField 𝒪')) (_ : CharZero 𝒪')
      (_ : Algebra 𝒪 𝒪') (_ : Module.Finite 𝒪 𝒪') (_ : IsLocalHom (algebraMap 𝒪 𝒪')),
    Function.Injective (algebraMap 𝒪 𝒪') ∧
    Nonempty (CuspForm.heckeLocal N (↑S : Set ℕ) 𝒪'
        ((IsLocalRing.ResidueField.map (algebraMap 𝒪 𝒪')).comp θ) →ₐ[𝒪'] 𝒪') := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_heckeLocal_exists_finite_extension_nonempty_algHom.solution
