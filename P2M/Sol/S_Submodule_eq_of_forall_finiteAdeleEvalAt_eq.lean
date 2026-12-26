module
public import Mathlib
public import Definitions.Def_Submodule_FiniteAdeleBox
public import Definitions.Def_Submodule_LocalBox
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Submodule_eq_of_forall_finiteAdeleEvalAt_eq

open scoped TensorProduct
open IsDedekindDomain NumberField

noncomputable section

local notation "𝔸f" => FiniteAdeleRing (𝓞 ℚ) ℚ
local notation "HOS" => HeightOneSpectrum (𝓞 ℚ)

section Coord

variable {K : Type*} [Ring K] [Algebra ℚ K]
variable (S : Type*) [CommRing S] [Algebra ℚ S]

def la_coord {ι : Type*} (b : Module.Basis ι ℚ K) (i : ι) : K ⊗[ℚ] S →ₗ[ℚ] S :=
  TensorProduct.lift ((LinearMap.lsmul ℚ S).comp (b.coord i))

theorem la_coord_tmul {ι : Type*} (b : Module.Basis ι ℚ K) (i : ι) (z : K) (s : S) :
    la_coord S b i (z ⊗ₜ[ℚ] s) = (b.repr z i) • s := by
  unfold la_coord
  rw [TensorProduct.lift.tmul]
  rfl

theorem la_sum_tmul_coord {ι : Type*} [Fintype ι] (b : Module.Basis ι ℚ K) (t : K ⊗[ℚ] S) :
    ∑ i, (b i) ⊗ₜ[ℚ] (la_coord S b i t) = t := by
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero, TensorProduct.tmul_zero, Finset.sum_const_zero]
  | tmul z s =>
      simp only [la_coord_tmul]
      calc ∑ i, b i ⊗ₜ[ℚ] ((b.repr z) i • s)
          = ∑ i, ((b.repr z) i • b i) ⊗ₜ[ℚ] s := by
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [TensorProduct.smul_tmul]
        _ = (∑ i, (b.repr z) i • b i) ⊗ₜ[ℚ] s := by rw [TensorProduct.sum_tmul]
        _ = z ⊗ₜ[ℚ] s := by rw [b.sum_repr]
  | add x y hx hy =>
      simp only [map_add, TensorProduct.tmul_add, Finset.sum_add_distrib, hx, hy]

end Coord

section Boxes

variable {K : Type*} [Ring K] [Algebra ℚ K]

theorem la_coord_finiteAdeleEvalAt {ι : Type*} (b : Module.Basis ι ℚ K) (i : ι) (v : HOS)
    (t : K ⊗[ℚ] 𝔸f) :
    la_coord (v.adicCompletion ℚ) b i (Submodule.finiteAdeleEvalAt K v t) = (la_coord 𝔸f b i t) v := by
  induction t using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero, map_zero]; rfl
  | tmul z a =>
      rw [Submodule.finiteAdeleEvalAt_tmul, la_coord_tmul, la_coord_tmul, Algebra.smul_def,
        Algebra.smul_def]
      rfl
  | add x y hx hy =>
      rw [map_add, map_add, map_add, hx, hy]
      rfl

end Boxes

section LatticeBasis

variable {K : Type*} [Ring K] [Algebra ℚ K]

end LatticeBasis

section Main

variable {D : Type*} [Ring D] [Algebra ℚ D]

theorem la_L4a [Module.Finite ℚ D] (x y : D ⊗[ℚ] 𝔸f)
    (h : ∀ v : HOS, Submodule.finiteAdeleEvalAt D v x = Submodule.finiteAdeleEvalAt D v y) : x = y := by
  let b := Module.finBasis ℚ D
  rw [← la_sum_tmul_coord 𝔸f b x, ← la_sum_tmul_coord 𝔸f b y]
  refine Finset.sum_congr rfl fun i _ => ?_
  congr 1
  refine RestrictedProduct.ext _ _ fun v => ?_
  have hx := la_coord_finiteAdeleEvalAt b i v x
  have hy := la_coord_finiteAdeleEvalAt b i v y
  rw [h v] at hx
  exact hx.symm.trans hy

end Main

end

section Solution
open scoped TensorProduct
open IsDedekindDomain NumberField

theorem solution
    {D : Type*} [Ring D] [Algebra ℚ D] [Module.Finite ℚ D]
    (x y : D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)
    (h : ∀ v : HeightOneSpectrum (𝓞 ℚ),
      Submodule.finiteAdeleEvalAt D v x = Submodule.finiteAdeleEvalAt D v y) :
    x = y :=
  la_L4a x y h

end Solution
