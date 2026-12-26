module
public import Mathlib
public import Definitions.Def_HopfAlgebra_CartierDual
public import Definitions.Def_HopfAlgebra_HopfOrderData
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HopfOrder_mem_of_forall_mem_dual_apply_mem_range

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000

open scoped TensorProduct

namespace S17Dual

section DualOrder

variable {R : Type*} [CommRing R] {K : Type*} [Field K] [Algebra R K]
variable {A : Type*} [CommRing A] [HopfAlgebra K A] [Algebra R A] [IsScalarTower R K A]
variable [Module.Finite K A] [Coalgebra.IsCocomm K A]
variable [Algebra R (CartierDual K A)] [IsScalarTower R K (CartierDual K A)]

end DualOrder

section Bases

variable {R : Type*} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
variable {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
variable {A : Type*} [CommRing A] [HopfAlgebra K A] [Algebra R A] [IsScalarTower R K A]

noncomputable def basisA (S : Subalgebra R A) [Module.Finite R ↥S]
    (hspan : Submodule.span K (S : Set A) = ⊤) {ι : Type*} (b : Module.Basis ι R ↥S) : Module.Basis ι K A :=
  haveI := HopfOrder.moduleFlat_of_finite (K := K) S
  (Algebra.TensorProduct.basis K b).map (HopfOrder.baseChangeEquiv S hspan).toLinearEquiv

theorem basisA_apply (S : Subalgebra R A) [Module.Finite R ↥S]
    (hspan : Submodule.span K (S : Set A) = ⊤) {ι : Type*} (b : Module.Basis ι R ↥S) (i : ι) :
    basisA S hspan b i = (b i : A) := by
  haveI := HopfOrder.moduleFlat_of_finite (K := K) S
  rw [basisA, Module.Basis.map_apply, Algebra.TensorProduct.basis_apply]
  show HopfOrder.baseChangeEquiv S hspan ((1 : K) ⊗ₜ[R] b i) = _
  rw [HopfOrder.baseChangeEquiv_tmul, one_smul]

theorem basisA_repr_coe (S : Subalgebra R A) [Module.Finite R ↥S]
    (hspan : Submodule.span K (S : Set A) = ⊤) {ι : Type*} [Finite ι] (b : Module.Basis ι R ↥S) (s : ↥S) (i : ι) :
    (basisA S hspan b).repr (s : A) i = algebraMap R K (b.repr s i) := by
  classical

  let f : ↥S →ₗ[R] K := ((basisA S hspan b).coord i).restrictScalars R ∘ₗ (S.val.toLinearMap)
  let g : ↥S →ₗ[R] K := (Algebra.linearMap R K) ∘ₗ (b.coord i)
  have hfg : f = g := by
    apply b.ext
    intro j
    show (basisA S hspan b).repr (S.val (b j)) i = algebraMap R K (b.repr (b j) i)
    rw [Module.Basis.repr_self]
    have : S.val (b j) = basisA S hspan b j := by rw [basisA_apply]; rfl
    rw [this, Module.Basis.repr_self]
    by_cases h : j = i
    · subst h; simp
    · simp [h]
  have := LinearMap.congr_fun hfg s
  simpa [f, g] using this

theorem mem_of_forall_repr_mem (S : Subalgebra R A) [Module.Finite R ↥S]
    (hspan : Submodule.span K (S : Set A) = ⊤) {ι : Type*} [Fintype ι] (b : Module.Basis ι R ↥S) (a : A)
    (h : ∀ i, (basisA S hspan b).repr a i ∈ (algebraMap R K).range) : a ∈ S := by
  choose r hr using h
  have ha : a = ∑ i, (basisA S hspan b).repr a i • basisA S hspan b i :=
    ((basisA S hspan b).sum_repr a).symm
  rw [ha]
  refine Subalgebra.sum_mem _ fun i _ => ?_
  rw [← hr i, algebraMap_smul, basisA_apply]
  exact Subalgebra.smul_mem _ (b i).2 _

variable [Module.Finite K A] [Coalgebra.IsCocomm K A]
variable [Algebra R (CartierDual K A)] [IsScalarTower R K (CartierDual K A)]

noncomputable def basisD (S : Subalgebra R A) [Module.Finite R ↥S]
    (hspan : Submodule.span K (S : Set A) = ⊤) {ι : Type*} [Finite ι] [DecidableEq ι] (b : Module.Basis ι R ↥S) :
    Module.Basis ι K (CartierDual K A) :=
  ((basisA S hspan b).dualBasis).map (CartierDual.ofDual K A)

theorem basisD_apply_apply (S : Subalgebra R A) [Module.Finite R ↥S]
    (hspan : Submodule.span K (S : Set A) = ⊤) {ι : Type*} [Finite ι] [DecidableEq ι] (b : Module.Basis ι R ↥S) (i : ι) (a : A) :
    basisD S hspan b i a = (basisA S hspan b).repr a i := by
  rw [basisD, Module.Basis.map_apply, CartierDual.ofDual_apply, Module.Basis.dualBasis_apply]

theorem basisD_mem (S : Subalgebra R A) [Module.Finite R ↥S]
    (hspan : Submodule.span K (S : Set A) = ⊤) {ι : Type*} [Finite ι] [DecidableEq ι] (b : Module.Basis ι R ↥S) (i : ι) :
    ∀ s ∈ S, basisD S hspan b i s ∈ (algebraMap R K).range := by
  intro s hs
  rw [basisD_apply_apply]
  have := basisA_repr_coe S hspan b ⟨s, hs⟩ i
  exact ⟨_, this.symm⟩

end Bases

section DualIsOrder

variable {R : Type*} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
variable {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
variable {A : Type*} [CommRing A] [HopfAlgebra K A] [Algebra R A] [IsScalarTower R K A]
variable [Module.Finite K A] [Coalgebra.IsCocomm K A]
variable [Algebra R (CartierDual K A)] [IsScalarTower R K (CartierDual K A)]

variable (S : Subalgebra R A) (hfin : Module.Finite R ↥S) (hspan : Submodule.span K (S : Set A) = ⊤)
    (hcomul : ∀ x ∈ S, Coalgebra.comul (R := K) x ∈
      (Algebra.TensorProduct.productMap
          (((Algebra.TensorProduct.includeLeft : A →ₐ[K] A ⊗[K] A).restrictScalars R).comp S.val)
          (((Algebra.TensorProduct.includeRight : A →ₐ[K] A ⊗[K] A).restrictScalars R).comp S.val)).range)
    (hanti : ∀ x ∈ S, HopfAlgebra.antipode K (A := A) x ∈ S)
    (hcounit : ∀ x ∈ S, Coalgebra.counit (R := K) (A := A) x ∈ (algebraMap R K).range)

end DualIsOrder

end S17Dual

namespace S17Dual

section Packaging

variable {R : Type*} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
variable {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
variable {A : Type*} [CommRing A] [HopfAlgebra K A] [Algebra R A] [IsScalarTower R K A]
variable [Module.Finite K A] [Coalgebra.IsCocomm K A]
variable [Algebra R (CartierDual K A)] [IsScalarTower R K (CartierDual K A)]

theorem childIII (S : Subalgebra R A)
    (hfin : Module.Finite R ↥S) (hspan : Submodule.span K (S : Set A) = ⊤)
    (S' : Subalgebra R (CartierDual K A))
    (hS' : ∀ φ : CartierDual K A, φ ∈ S' ↔ ∀ b ∈ S, φ b ∈ (algebraMap R K).range)
    (a : A) (ha : ∀ φ ∈ S', φ a ∈ (algebraMap R K).range) : a ∈ S := by
  classical
  haveI := hfin
  haveI := HopfOrder.moduleFree_of_finite (K := K) S
  let b := Module.Free.chooseBasis R ↥S
  apply mem_of_forall_repr_mem S hspan b a
  intro i
  rw [← basisD_apply_apply S hspan b i a]
  exact ha _ ((hS' _).mpr (basisD_mem S hspan b i))

end Packaging

end S17Dual

theorem solution
    {R : Type*} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
    {A : Type*} [CommRing A] [HopfAlgebra K A] [Algebra R A] [IsScalarTower R K A]
    [Module.Finite K A] [Coalgebra.IsCocomm K A]
    [Algebra R (CartierDual K A)] [IsScalarTower R K (CartierDual K A)]
    (S : Subalgebra R A)
    (hfin : Module.Finite R ↥S) (hspan : Submodule.span K (S : Set A) = ⊤)
    (S' : Subalgebra R (CartierDual K A))
    (hS' : ∀ φ : CartierDual K A, φ ∈ S' ↔ ∀ b ∈ S, φ b ∈ (algebraMap R K).range)
    (a : A) (ha : ∀ φ ∈ S', φ a ∈ (algebraMap R K).range) : a ∈ S :=
  S17Dual.childIII S hfin hspan S' hS' a ha
