module
public import Definitions.Def_CerednikDrinfeld_SchottkyTreeAction
public import Mathlib.Algebra.Exact
public import Mathlib.Data.ZMod.QuotientRing
public import Definitions.Def_CerednikDrinfeld_MumfordVertexType
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_Mumford_exists_quotVert_equiv_quotEdge_equiv_of_iso_of_smul_eq

set_option autoImplicit false

p2m_open "CerednikDrinfeld.Mumford P2MW.S_CerednikDrinfeld_Mumford_exists_quotVert_equiv_quotEdge_equiv_of_iso_of_smul_eq.CerednikDrinfeld.Mumford MulAction"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Mumford.walkCycle Mumford.pathCycle Mumford.QuotEdge Mumford.QuotVert Mumford.quotientDegeneracyData Mumford.quotientReversal Mumford.vertexType"
namespace Mumford
p2m_export "CerednikDrinfeld.Mumford" "dartIndex walkCycle somePath pathCycle pathCycle_eq_walkCycle pathCycle_of_not_reachable GraphAction QuotEdge QuotVert stabWidth stabWidth_mk quotientDegeneracyData quotientReversal vertexType"
namespace QuotTransport
p2m_open "CerednikDrinfeld.Mumford CerednikDrinfeld"

section general

variable {G₁ G₂ : Type} [Group G₁] [Group G₂]

end general

section darts

variable {W₁ W₂ : Type} {𝒯₁ : SimpleGraph W₁} {𝒯₂ : SimpleGraph W₂}

end darts

section types

variable {W₁ W₂ : Type} {𝒯₁ : SimpleGraph W₁} {𝒯₂ : SimpleGraph W₂}

end types

end CerednikDrinfeld.Mumford.QuotTransport

open CerednikDrinfeld.Mumford.QuotTransport

