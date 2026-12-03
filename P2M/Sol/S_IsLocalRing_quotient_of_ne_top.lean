import Mathlib.Algebra.Order.Kleene
import Mathlib.RingTheory.LocalRing.Basic
import Mathlib.RingTheory.TwoSidedIdeal.Operations
import Lean.Elab.Tactic.Omega
import Mathlib.GroupTheory.QuotientGroup.Finite
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.RingTheory.Ideal.Basic
import Mathlib.RingTheory.Ideal.Nonunits
import Mathlib.RingTheory.Ideal.Quotient.Defs
import Mathlib.RingTheory.LocalRing.Defs
import Mathlib.RingTheory.TwoSidedIdeal.Lattice
import P2M.Util
import Mathlib.RingTheory.Ideal.Quotient.Basic

namespace P2MW.S_IsLocalRing_quotient_of_ne_top

open IsLocalRing

theorem solution
    {A : Type} [CommRing A] [IsLocalRing A] (I : Ideal A) (hI : I ≠ ⊤) :
    IsLocalRing (A ⧸ I) :=
  haveI := Ideal.Quotient.nontrivial_iff.mpr hI
  IsLocalRing.of_surjective' (Ideal.Quotient.mk _) Ideal.Quotient.mk_surjective

end S_IsLocalRing_quotient_of_ne_top
end P2MW

-- merged from Theorems/Thm_IsLocalRing_quotient_of_ne_top.lean
section
theorem IsLocalRing.quotient_of_ne_top
    {A : Type} [CommRing A] [IsLocalRing A] (I : Ideal A) (hI : I ≠ ⊤) :
    IsLocalRing (A ⧸ I) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_quotient_of_ne_top.solution

end
