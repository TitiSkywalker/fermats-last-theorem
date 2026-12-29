module
public import Mathlib
public import Definitions.Def_ModularCurve_MultCoveringLink
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_MultCovering_eq_sum_linkMatrix_mul_goodFamily
set_option autoImplicit false

p2m_open "AlgebraicCurve IsLocalRing ModularCurve P2MW.S_ModularCurve_MultCovering_eq_sum_linkMatrix_mul_goodFamily.ModularCurve ModularCurve.MultCovering P2MW.S_ModularCurve_MultCovering_eq_sum_linkMatrix_mul_goodFamily.ModularCurve.MultCovering"

namespace ModularCurve
p2m_export "ModularCurve" "IsEmbBasis modularFunctionFieldBar"
namespace MultCovering
p2m_export "ModularCurve.MultCovering" "linkMatrix FamCtx goodFamily chart"
namespace LinkGeneric
p2m_open "ModularCurve.MultCovering ModularCurve"

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V] {r : ℕ}
  {s t : Fin r → V} (hs : LinearIndependent K s) (ht : LinearIndependent K t)
  (hst : Submodule.span K (Set.range s) = Submodule.span K (Set.range t))

include hst in
theorem mem_t (i : Fin r) : s i ∈ Submodule.span K (Set.range t) := by
  rw [← hst]; exact Submodule.subset_span ⟨i, rfl⟩

noncomputable def M (i j : Fin r) : K := (ht.repr ⟨s i, mem_t hst i⟩) j

theorem eq_sum_M (i : Fin r) : s i = ∑ j, M ht hst i j • t j := by
  have h := ht.linearCombination_repr ⟨s i, mem_t hst i⟩
  rw [Finsupp.linearCombination_apply, Finsupp.sum_fintype _ _ (fun j => zero_smul K (t j))] at h
  exact h.symm

end ModularCurve.MultCovering.LinkGeneric

set_option synthInstance.maxHeartbeats 1600000 in

theorem solution {p : ℕ} [Fact p.Prime] {r : ℕ} (Φ : FamCtx p r)
    (s : Fin r → ↥(modularFunctionFieldBar (1 * p))) (hs : IsEmbBasis (1 * p) s) :
    ∀ i, s i = ∑ j, algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p)) (linkMatrix Φ s hs i j)
      * goodFamily Φ j :=
  by
  intro i
  rw [ModularCurve.MultCovering.LinkGeneric.eq_sum_M Φ.t_basis.1 (hs.2.trans Φ.t_basis.2.symm) i]
  exact Finset.sum_congr rfl fun j _ => Algebra.smul_def _ _
