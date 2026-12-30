module
import Mathlib.Algebra.Module.ZLattice.Basic
import Mathlib.Analysis.Normed.Ring.WithAbs
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Data.Nat.Factorial.DoubleFactorial
public import Mathlib.NumberTheory.NumberField.FractionalIdeal
import Mathlib.RingTheory.Extension.Cotangent.Basic
import Mathlib.RingTheory.Idempotents
import Mathlib.Algebra.Module.FinitePresentation
import Mathlib.Analysis.Normed.Ring.TransferInstance
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.LinearAlgebra.Countable
import Mathlib.LinearAlgebra.Dimension.OrzechProperty
import Mathlib.MeasureTheory.Group.FundamentalDomain
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.NumberField.Basic
import Mathlib.RingTheory.Extension.Presentation.Basic
import Mathlib.RingTheory.FractionalIdeal.Norm
import Mathlib.RingTheory.Kaehler.Polynomial
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

namespace NumberField

open scoped NumberField nonZeroDivisors

variable (K M : Type*) [Field K] [NumberField K] [Field M] [NumberField M]
  [Algebra K M] [IsGalois K M]

def IsSplitPrime (𝔩 : Ideal (𝓞 K)) : Prop :=
  𝔩.IsMaximal ∧ (Ideal.absNorm 𝔩).Prime ∧
    Nat.card (𝔩.primesOver (𝓞 M)) = Module.finrank K M

end NumberField
