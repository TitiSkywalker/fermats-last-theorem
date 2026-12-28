module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RingHom_exists_comp_eq_comp_of_finiteType_of_directedSystem

set_option autoImplicit false

namespace FECBridge

variable {ι : Type*} [Preorder ι] [Nonempty ι] [IsDirected ι (· ≤ ·)]
    {S : ι → Type*} [∀ i, CommRing (S i)]
    (t : ∀ i j, i ≤ j → (S i →+* S j))
    (ht₂ : ∀ i j k (hij : i ≤ j) (hjk : j ≤ k), (t j k hjk).comp (t i j hij) = t i k (hij.trans hjk))
    {L : Type*} [CommRing L] (c : ∀ i, S i →+* L)
    (hc : ∀ i j (h : i ≤ j), (c j).comp (t i j h) = c i)
    (hcsurj : ∀ x : L, ∃ (i : ι) (y : S i), c i y = x)
    (hcker : ∀ (i : ι) (y z : S i), c i y = c i z → ∃ (j : ι) (h : i ≤ j), t i j h y = t i j h z)

include ht₂ in
theorem t_t_apply {i j k : ι} (hij : i ≤ j) (hjk : j ≤ k) (y : S i) :
    t j k hjk (t i j hij y) = t i k (hij.trans hjk) y := by
  rw [← RingHom.comp_apply, ht₂]

include ht₂ hcker in

theorem exists_comp_eq_comp_of_finiteType
    (A : Type*) [CommRing A] [Algebra.FiniteType ℤ A] {i : ι} (ψ ψ' : A →+* S i)
    (h : (c i).comp ψ = (c i).comp ψ') :
    ∃ (j : ι) (hij : i ≤ j), (t i j hij).comp ψ = (t i j hij).comp ψ' := by
  classical
  obtain ⟨s, hs⟩ := (inferInstance : Algebra.FiniteType ℤ A).out
  have key : ∀ a : s, ∃ (j : ι) (hij : i ≤ j), t i j hij (ψ a.1) = t i j hij (ψ' a.1) := fun a =>
    hcker i _ _ (by rw [← RingHom.comp_apply, h, RingHom.comp_apply])
  choose j hij hj using key
  obtain ⟨J, hJ⟩ := Finset.exists_le (insert i (Finset.univ.image j))
  have hiJ : i ≤ J := hJ i (Finset.mem_insert_self _ _)
  have hjJ : ∀ a, j a ≤ J := fun a => hJ _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_univ _)))
  refine ⟨J, hiJ, ?_⟩
  have hgen : ∀ a ∈ (s : Set A), ((t i J hiJ).comp ψ) a = ((t i J hiJ).comp ψ') a := by
    intro a ha
    simp only [RingHom.comp_apply]
    rw [← t_t_apply t ht₂ (hij ⟨a, ha⟩) (hjJ ⟨a, ha⟩), ← t_t_apply t ht₂ (hij ⟨a, ha⟩) (hjJ ⟨a, ha⟩), hj ⟨a, ha⟩]

  have heq : ((t i J hiJ).comp ψ).toIntAlgHom = ((t i J hiJ).comp ψ').toIntAlgHom := by
    apply AlgHom.ext_of_adjoin_eq_top hs
    intro a ha
    exact hgen a ha
  exact congrArg AlgHom.toRingHom heq

end FECBridge

open FECBridge in
theorem solution
    (ι : Type) [Preorder ι] [Nonempty ι] [IsDirected ι (· ≤ ·)]
    (S : ι → Type) [∀ i, CommRing (S i)]
    (t : ∀ i j, i ≤ j → (S i →+* S j))
    (ht₁ : ∀ i (h : i ≤ i), t i i h = RingHom.id (S i))
    (ht₂ : ∀ i j k (hij : i ≤ j) (hjk : j ≤ k), (t j k hjk).comp (t i j hij) = t i k (hij.trans hjk))
    (L : Type) [CommRing L] (c : ∀ i, S i →+* L)
    (hc : ∀ i j (h : i ≤ j), (c j).comp (t i j h) = c i)
    (hcsurj : ∀ x : L, ∃ (i : ι) (y : S i), c i y = x)
    (hcker : ∀ (i : ι) (y z : S i), c i y = c i z → ∃ (j : ι) (h : i ≤ j), t i j h y = t i j h z)
    (R : Type) [CommRing R] [Algebra.FiniteType ℤ R]
    (i : ι) (ψ ψ' : R →+* S i) (h : (c i).comp ψ = (c i).comp ψ') :
    ∃ (j : ι) (hij : i ≤ j), (t i j hij).comp ψ = (t i j hij).comp ψ' := by
  exact exists_comp_eq_comp_of_finiteType t ht₂ c hcker R ψ ψ' h

end S_RingHom_exists_comp_eq_comp_of_finiteType_of_directedSystem
end P2MW
end

-- merged from Theorems/Thm_RingHom_exists_comp_eq_comp_of_finiteType_of_directedSystem.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem RingHom.exists_comp_eq_comp_of_finiteType_of_directedSystem
    (ι : Type) [Preorder ι] [Nonempty ι] [IsDirected ι (· ≤ ·)]
    (S : ι → Type) [∀ i, CommRing (S i)]
    (t : ∀ i j, i ≤ j → (S i →+* S j))
    (ht₁ : ∀ i (h : i ≤ i), t i i h = RingHom.id (S i))
    (ht₂ : ∀ i j k (hij : i ≤ j) (hjk : j ≤ k), (t j k hjk).comp (t i j hij) = t i k (hij.trans hjk))
    (L : Type) [CommRing L] (c : ∀ i, S i →+* L)
    (hc : ∀ i j (h : i ≤ j), (c j).comp (t i j h) = c i)
    (hcsurj : ∀ x : L, ∃ (i : ι) (y : S i), c i y = x)
    (hcker : ∀ (i : ι) (y z : S i), c i y = c i z → ∃ (j : ι) (h : i ≤ j), t i j h y = t i j h z)
    (R : Type) [CommRing R] [Algebra.FiniteType ℤ R]
    (i : ι) (ψ ψ' : R →+* S i) (h : (c i).comp ψ = (c i).comp ψ') :
    ∃ (j : ι) (hij : i ≤ j), (t i j hij).comp ψ = (t i j hij).comp ψ' := by p2m_exact_reverting @_root_.P2MW.S_RingHom_exists_comp_eq_comp_of_finiteType_of_directedSystem.solution

end
