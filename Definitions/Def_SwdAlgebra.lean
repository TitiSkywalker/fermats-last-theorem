module
public import Mathlib.RingTheory.PowerSeries.Basic
public import Mathlib.NumberTheory.Divisors
public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.LinearAlgebra.Span.Defs
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

namespace SwdAlgebra

noncomputable def qP (F : Type) [Field F] : PowerSeries F :=
  PowerSeries.map (Int.castRingHom F)
    (PowerSeries.mk fun n => if n = 0 then 1 else -24 * ∑ d ∈ n.divisors, (d : ℤ))

noncomputable def qE4 (F : Type) [Field F] : PowerSeries F :=
  PowerSeries.map (Int.castRingHom F)
    (PowerSeries.mk fun n => if n = 0 then 1 else 240 * ∑ d ∈ n.divisors, (d : ℤ) ^ 3)

noncomputable def qE6 (F : Type) [Field F] : PowerSeries F :=
  PowerSeries.map (Int.castRingHom F)
    (PowerSeries.mk fun n => if n = 0 then 1 else -504 * ∑ d ∈ n.divisors, (d : ℤ) ^ 5)

noncomputable def ev (F : Type) [Field F] : MvPolynomial (Fin 2) F →ₐ[F] PowerSeries F :=
  MvPolynomial.aeval ![qE4 F, qE6 F]

end SwdAlgebra
