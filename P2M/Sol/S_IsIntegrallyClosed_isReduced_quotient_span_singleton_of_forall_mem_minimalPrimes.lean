module

public import Mathlib
public import P2M.Sol.S_IsIntegrallyClosed_mem_minimalPrimes_of_mem_associatedPrimes
public import P2M.Sol.S_Ideal_isReduced_quotient_span_singleton_of_forall_mem_associatedPrimes
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsIntegrallyClosed_isReduced_quotient_span_singleton_of_forall_mem_minimalPrimes

theorem solution
    {A : Type*} [CommRing A] [IsDomain A] [IsNoetherianRing A] [IsIntegrallyClosed A]
    {x : A} (hx : x ≠ 0)
    (h : ∀ (P : Ideal A) [P.IsPrime], P ∈ (Ideal.span {x}).minimalPrimes →
      Ideal.map (algebraMap A (Localization.AtPrime P)) (Ideal.span {x}) =
        IsLocalRing.maximalIdeal (Localization.AtPrime P)) :
    IsReduced (A ⧸ Ideal.span {x}) :=
  Ideal.isReduced_quotient_span_singleton_of_forall_mem_associatedPrimes x fun P _ hP =>
    h P (IsIntegrallyClosed.mem_minimalPrimes_of_mem_associatedPrimes hx P hP)

end S_IsIntegrallyClosed_isReduced_quotient_span_singleton_of_forall_mem_minimalPrimes
end P2MW
end

-- merged from Theorems/Thm_IsIntegrallyClosed_isReduced_quotient_span_singleton_of_forall_mem_minimalPrimes.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem IsIntegrallyClosed.isReduced_quotient_span_singleton_of_forall_mem_minimalPrimes
    {A : Type*} [CommRing A] [IsDomain A] [IsNoetherianRing A] [IsIntegrallyClosed A]
    {x : A} (hx : x ≠ 0)
    (h : ∀ (P : Ideal A) [P.IsPrime], P ∈ (Ideal.span {x}).minimalPrimes →
      Ideal.map (algebraMap A (Localization.AtPrime P)) (Ideal.span {x}) =
        IsLocalRing.maximalIdeal (Localization.AtPrime P)) :
    IsReduced (A ⧸ Ideal.span {x}) := by p2m_exact_reverting @_root_.P2MW.S_IsIntegrallyClosed_isReduced_quotient_span_singleton_of_forall_mem_minimalPrimes.solution

end
