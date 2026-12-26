module
public import Mathlib
public import Definitions.Def_ModularCurve_SSDegeneracyHecke
public import Definitions.Def_ModularCurve_ComponentGroupHecke
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_SSLevelDatum_edgeHecke_apply_and_vertexHecke_apply_self

set_option autoImplicit false

open AlgebraicCurve ModularCurve Classical

namespace IdentB0

section Generic

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
variable [HasPrincipalDivisors K F']
variable (φ ψ : F →ₐ[K] F') (hφ : φ.toRingHom.IsIntegral) (hψ : ψ.toRingHom.IsIntegral)

end Generic

section SS

open ModularCurve

variable (p : ℕ) (K : Type*) [Field K] [DecidableEq K] (N : ℕ) [NeZero N]

variable [Fact p.Prime] [CharP K p]

open Classical in
theorem ssHeckeFamilyC_apply_self (data : ModularPolynomialData p) (hKr : KroneckerCongruence p data)
    (hlegs : ∀ (ℓ : ℕ) [NeZero ℓ], (heckeAlphaC K N ℓ).toRingHom.IsIntegral ∧ (heckeBetaC K N ℓ).toRingHom.IsIntegral)
    (ℓ : Nat.Primes) (hℓ : (ℓ : ℕ) = p) (y x : ↥(ssPlaces p N K)) :
    ssHeckeFamilyC p K N data hKr hlegs ℓ y x = if frobOnPlacesGeomLevel K N data hKr x.1 = y.1 then 1 else 0 := by
  unfold ssHeckeFamilyC
  rw [if_pos hℓ]
  rfl

end SS

section Datum

open ModularCurve

variable {p : ℕ} [Fact p.Prime] {K : Type*} [Field K] [CharP K p] [DecidableEq K] {M s : ℕ} [NeZero M] [NeZero s]
variable (X : SSLevelDatum p K M s)

open Classical in
theorem edgeHecke_apply_self (ℓ : Nat.Primes) (hℓ : (ℓ : ℕ) = p) (y x : ↥(ssPlaces p (M * s) K)) :
    X.edgeHecke ℓ y x = if frobOnPlacesGeomLevel K (M * s) X.frobData X.kronecker x.1 = y.1 then 1 else 0 :=
  ssHeckeFamilyC_apply_self p K (M * s) X.frobData X.kronecker (X.legsIntegral (M * s)) ℓ hℓ y x

open Classical in
theorem vertexHecke_apply_self (ℓ : Nat.Primes) (hℓ : (ℓ : ℕ) = p) (y x : ↥(ssPlaces p M K)) :
    X.vertexHecke ℓ y x = if frobOnPlacesGeomLevel K M X.frobData X.kronecker x.1 = y.1 then 1 else 0 :=
  ssHeckeFamilyC_apply_self p K M X.frobData X.kronecker (X.legsIntegral M) ℓ hℓ y x

end Datum

end IdentB0

open IdentB0

theorem solution
    {p : ℕ} [Fact p.Prime] {K : Type*} [Field K] [CharP K p] [DecidableEq K]
    {M s : ℕ} [NeZero M] [NeZero s] (X : SSLevelDatum p K M s)
    (ℓ : Nat.Primes) (hℓ : (ℓ : ℕ) = p) :
    (∀ y x : ↥(ssPlaces p (M * s) K),
        X.edgeHecke ℓ y x = if frobOnPlacesGeomLevel K (M * s) X.frobData X.kronecker x.1 = y.1 then 1 else 0) ∧
    (∀ y x : ↥(ssPlaces p M K),
        X.vertexHecke ℓ y x = if frobOnPlacesGeomLevel K M X.frobData X.kronecker x.1 = y.1 then 1 else 0) := by
  exact ⟨fun y x => IdentB0.edgeHecke_apply_self X ℓ hℓ y x, fun y x => IdentB0.vertexHecke_apply_self X ℓ hℓ y x⟩
