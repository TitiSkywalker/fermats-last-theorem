module
public import Mathlib.FieldTheory.RatFunc.AsPolynomial
public import Mathlib.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.Algebra.Polynomial.Degree.Lemmas
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RubinSilverberg_rsFamilyB_eq_aeval

open Polynomial RubinSilverberg

namespace Glue

section maps
variable {R S : Type*} [CommRing R] [CommRing S] {Φ : Type*} [FunLike Φ R S] [RingHomClass Φ R S]
theorem map_kleinT (f : Φ) (u : R) : f (kleinT u) = kleinT (f u) := by
  simp [kleinT, map_sub, map_mul, map_pow, map_ofNat]
theorem map_kleinTHom (f : Φ) (n d : R) : f (kleinTHom n d) = kleinTHom (f n) (f d) := by
  simp [kleinTHom, map_add, map_mul, map_pow, map_ofNat]
end maps

section fieldmaps
variable {K L : Type*} [Field K] [Field L] {Φ : Type*} [FunLike Φ K L] [RingHomClass Φ K L]
theorem map_rsBeta (f : Φ) (u : K) : f (rsBeta u) = rsBeta (f u) := by
  simp [rsBeta, map_div₀, map_add, map_mul, map_pow, map_ofNat, map_kleinT]
theorem map_rsGamma (f : Φ) (u : K) : f (rsGamma u) = rsGamma (f u) := by
  simp [rsGamma, map_div₀, map_add, map_mul, map_pow, map_ofNat, map_kleinT]
end fieldmaps

section aeval
variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem rsFamilyB_eq_aeval (b u₀ l : K) (x : F) :
    rsFamilyB (algebraMap K F b) (algebraMap K F u₀) (algebraMap K F l) x =
      aeval x (C (b / kleinT u₀) *
        kleinTHom (C (rsBeta u₀ + l * u₀) * X + C u₀) (C (rsGamma u₀ + l) * X + 1)) := by
  rw [map_mul, map_kleinTHom, aeval_C]
  simp only [map_add, map_mul, aeval_C, aeval_X, map_one, rsFamilyB, rsNum, rsDen, ← map_rsBeta,
    ← map_rsGamma, ← map_kleinT, map_div₀]
  ring

end aeval

section eta
variable {K F : Type*} [Field K] [Field F] [Algebra K F] [Infinite F]

end eta

end Glue

open RubinSilverberg in

theorem solution {K F : Type*} [Field K] [Field F] [Algebra K F] (b u₀ l : K) (x : F) : rsFamilyB (algebraMap K F b) (algebraMap K F u₀) (algebraMap K F l) x = Polynomial.aeval x (Polynomial.C (b / kleinT u₀) * kleinTHom (Polynomial.C (rsBeta u₀ + l * u₀) * Polynomial.X + Polynomial.C u₀) (Polynomial.C (rsGamma u₀ + l) * Polynomial.X + 1)) :=
  Glue.rsFamilyB_eq_aeval b u₀ l x

