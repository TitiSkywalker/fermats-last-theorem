module
public import Definitions.Def_QuaternionAlgebra_EichlerOrder
public import Definitions.Def_QuaternionAlgebra_ClassSetHecke
public import Definitions.Def_CerednikDrinfeld_ClassSetGraph
public import Definitions.Def_CerednikDrinfeld_MumfordPeriod
public import Definitions.Def_CerednikDrinfeld_CosetGraphAtPrime
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_CosetGraph_exists_coe_eq_smul_one_of_forall_smul_vert_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] QuaternionAlgebra.baseChangeRight_tmul QuaternionAlgebra.mapOfAlgebraMapEq_apply QuaternionAlgebra.baseChange_tmul

set_option autoImplicit false
open scoped TensorProduct Quaternion
open IsDedekindDomain NumberField QuaternionAlgebra CerednikDrinfeld

theorem CerednikDrinfeld.CosetGraph.exists_coe_eq_smul_one_of_forall_smul_vert_eq
    {a b : ℚ} {q' : ℕ} [Fact q'.Prime] (hdef : IsDefiniteRamifiedExactlyAt a b q')
    {N : ℕ} [NeZero N] {R : Submodule ℤ ℍ[ℚ, a, b]} (hR : IsEichlerOrder R N)
    {r : ℕ} [Fact r.Prime] (hrq' : r ≠ q') (hrN : ¬ r ∣ N)
    (v : HeightOneSpectrum (𝓞 ℚ)) (hv : ((r : ℕ) : 𝓞 ℚ) ∈ v.asIdeal)
    (γ : (ℍ[ℚ, a, b])ˣ)
    (hγ : ∀ g : (CosetGraph.Loc a b v)ˣ, ((CosetGraph.toLoc v γ * g : (CosetGraph.Loc a b v)ˣ) : CosetGraph.Vert R v) =
      ((g : (CosetGraph.Loc a b v)ˣ) : CosetGraph.Vert R v)) :
    ∃ c : ℚ, (γ : ℍ[ℚ, a, b]) = c • (1 : ℍ[ℚ, a, b]) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_CosetGraph_exists_coe_eq_smul_one_of_forall_smul_vert_eq.solution
