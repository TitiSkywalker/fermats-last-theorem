module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AddMonoidAlgebra_finite_setOf_withConv_algHom_pow_eq_one

set_option autoImplicit false

universe u

theorem solution
    (κ : Type u) [CommRing κ] [IsDomain κ] (t n : ℕ) (hn : 0 < n) :
    {χ : WithConv (AddMonoidAlgebra κ (Fin t → ℤ) →ₐ[κ] κ) | χ ^ n = 1}.Finite := by
  classical

  have hmul : ∀ (ψ ψ' : WithConv (AddMonoidAlgebra κ (Fin t → ℤ) →ₐ[κ] κ)) (g : Fin t → ℤ),
      (ψ * ψ').ofConv (AddMonoidAlgebra.single g 1) =
        ψ.ofConv (AddMonoidAlgebra.single g 1) * ψ'.ofConv (AddMonoidAlgebra.single g 1) := by
    intro ψ ψ' g
    rw [AlgHom.convMul_def]
    simp [Algebra.TensorProduct.lmul'_apply_tmul]
  have hone : ∀ g : Fin t → ℤ, (1 : WithConv (AddMonoidAlgebra κ (Fin t → ℤ) →ₐ[κ] κ)).ofConv (AddMonoidAlgebra.single g 1) = 1 := by
    intro g
    rw [AlgHom.convOne_def]
    simp
  have hpow : ∀ (ψ : WithConv (AddMonoidAlgebra κ (Fin t → ℤ) →ₐ[κ] κ)) (k : ℕ) (g : Fin t → ℤ),
      (ψ ^ k).ofConv (AddMonoidAlgebra.single g 1) = (ψ.ofConv (AddMonoidAlgebra.single g 1)) ^ k := by
    intro ψ k g
    induction k with
    | zero => rw [pow_zero, pow_zero, hone]
    | succ k ih => rw [pow_succ, pow_succ, hmul, ih]

  let ev : WithConv (AddMonoidAlgebra κ (Fin t → ℤ) →ₐ[κ] κ) → (Fin t → κ) :=
    fun χ i => χ.ofConv (AddMonoidAlgebra.single (Pi.single i 1) 1)

  have hroots : {x : κ | x ^ n = 1}.Finite := by
    have : {x : κ | x ^ n = 1} = ↑((Polynomial.nthRoots n (1 : κ)).toFinset) := by
      ext x; simp [Polynomial.mem_nthRoots hn]
    rw [this]; exact Finset.finite_toSet _
  have himage : ev '' {χ | χ ^ n = 1} ⊆ Set.pi Set.univ (fun _ : Fin t => {x : κ | x ^ n = 1}) := by
    rintro _ ⟨χ, hχ, rfl⟩
    simp only [Set.mem_pi, Set.mem_univ, forall_const]
    intro i
    have h := congrArg (fun ψ : WithConv (AddMonoidAlgebra κ (Fin t → ℤ) →ₐ[κ] κ) =>
      ψ.ofConv (AddMonoidAlgebra.single (Pi.single i 1) 1)) (Set.mem_setOf_eq ▸ hχ)
    rw [hpow, hone] at h
    exact h

  have hinj : Set.InjOn ev {χ | χ ^ n = 1} := by
    intro χ _ χ' _ h

    have key : (AddMonoidAlgebra.lift κ κ (Fin t → ℤ)).symm χ.ofConv =
        (AddMonoidAlgebra.lift κ κ (Fin t → ℤ)).symm χ'.ofConv := by
      apply Multiplicative.monoidHom_ext
      apply AddMonoidHom.functions_ext
      intro i x
      suffices hs : (MonoidHom.toAdditiveRight ((AddMonoidAlgebra.lift κ κ (Fin t → ℤ)).symm χ.ofConv)).comp
            (AddMonoidHom.single (fun _ : Fin t => ℤ) i) =
          (MonoidHom.toAdditiveRight ((AddMonoidAlgebra.lift κ κ (Fin t → ℤ)).symm χ'.ofConv)).comp
            (AddMonoidHom.single (fun _ : Fin t => ℤ) i) by
        have := congrArg (fun f => f x) hs
        exact this
      apply AddMonoidHom.ext_int
      change Additive.ofMul (χ.ofConv (AddMonoidAlgebra.single (Pi.single i 1) 1)) =
        Additive.ofMul (χ'.ofConv (AddMonoidAlgebra.single (Pi.single i 1) 1))
      exact congrArg Additive.ofMul (congrFun h i)
    apply WithConv.ofConv_injective
    exact (AddMonoidAlgebra.lift κ κ (Fin t → ℤ)).symm.injective key
  exact Set.Finite.of_finite_image ((Set.Finite.pi (fun _ => hroots)).subset himage) hinj

end S_AddMonoidAlgebra_finite_setOf_withConv_algHom_pow_eq_one
end P2MW
end

-- merged from Theorems/Thm_AddMonoidAlgebra_finite_setOf_withConv_algHom_pow_eq_one.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem AddMonoidAlgebra.finite_setOf_withConv_algHom_pow_eq_one
    (κ : Type u) [CommRing κ] [IsDomain κ] (t n : ℕ) (hn : 0 < n) :
    {χ : WithConv (AddMonoidAlgebra κ (Fin t → ℤ) →ₐ[κ] κ) | χ ^ n = 1}.Finite := by p2m_exact_reverting @_root_.P2MW.S_AddMonoidAlgebra_finite_setOf_withConv_algHom_pow_eq_one.solution

end
