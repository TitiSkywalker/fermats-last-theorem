module
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
public import Mathlib.RingTheory.MvPowerSeries.Basic
public import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
public import Mathlib.RingTheory.AdicCompletion.Basic
public import Mathlib.RingTheory.Noetherian.Basic
public import Mathlib.GroupTheory.PGroup
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Algebra.Polynomial.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import P2M.Util
public import P2M.Sol.S_MonoidAlgebra_ker_counitAlgHom_eq_span_of_closure_eq_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v
theorem MonoidAlgebra.ker_counitAlgHom_eq_span_of_closure_eq_top {𝒪 : Type u} [CommRing 𝒪] {G : Type v} [Group G] (S : Set G) (hS : Subgroup.closure S = ⊤) : RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 G)) = Ideal.span ((fun g => MonoidAlgebra.of 𝒪 G g - 1) '' S) := by p2m_exact_reverting @_root_.P2MW.S_MonoidAlgebra_ker_counitAlgHom_eq_span_of_closure_eq_top.solution
