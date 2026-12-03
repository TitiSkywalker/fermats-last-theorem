import Definitions.Def_IharaLemma_IdempotentSplitting
import Definitions.Def_CohCarrier_Level
import Mathlib.Data.ZMod.Units
import Mathlib.GroupTheory.Transfer
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Sign.Basic
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Definitions.Def_HeckeModule_IharaRungDatum
import Theorems.Thm_IharaTower_exists_levelPairing_cornerSubmodule_of_le
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Topology.Sheaves.Init
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
namespace P2MW.S_IharaTower_exists_levelPairing_cornerSubmodule_of_stable_of_selfAdjoint

set_option autoImplicit false

open CohCarrier IharaLemma IharaTower

namespace CohL2
namespace ObligP

section Core

variable {𝒪 : Type} [CommRing 𝒪] {𝕋 : Type} [CommRing 𝕋] [Algebra 𝒪 𝕋]
  {V : Type} [AddCommGroup V] [Module 𝒪 V] [Module 𝕋 V] [IsScalarTower 𝒪 𝕋 V]

theorem exists_levelPairing_of_stable
    (W₀ : Submodule 𝒪 V) (hstab : ∀ (t : 𝕋) (w : V), w ∈ W₀ → t • w ∈ W₀)
    (B : W₀ →ₗ[𝒪] W₀ →ₗ[𝒪] 𝒪) (hB : Function.Bijective B)
    (hadj : ∀ (t : 𝕋) (x y Tx Ty : W₀), (Tx : V) = t • (x : V) → (Ty : V) = t • (y : V) →
      B Tx y = B x Ty)
    (S : IdempotentSplitting 𝕋) (i : Fin S.n)
    (hle : ∀ v : V, v ∈ cornerSubmodule (M := V) (S.e i) → v ∈ W₀) :
    ∃ P : LevelPairing (𝒪 := 𝒪) (S.CornerRing i) ↥(cornerSubmodule (M := V) (S.e i)),
      ∀ x y : ↥(cornerSubmodule (M := V) (S.e i)),
        P.B x y = B ⟨(x : V), hle _ x.2⟩ ⟨(y : V), hle _ y.2⟩ := by
  let W : Submodule 𝕋 V :=
    { carrier := W₀
      add_mem' := fun ha hb => W₀.add_mem ha hb
      zero_mem' := W₀.zero_mem
      smul_mem' := fun t w hw => hstab t w hw }
  let e : ↥W ≃ₗ[𝒪] ↥W₀ :=
    { toFun := fun w => ⟨(w : V), w.2⟩
      invFun := fun w => ⟨(w : V), w.2⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  let B' : ↥W →ₗ[𝒪] ↥W →ₗ[𝒪] 𝒪 := B.compl₁₂ e.toLinearMap e.toLinearMap
  have hB'app : ∀ x y : ↥W, B' x y = B (e x) (e y) := fun x y => rfl
  have hB' : Function.Bijective B' := by
    constructor
    · intro x x' h
      have h2 : B (e x) = B (e x') := by
        apply LinearMap.ext; intro w₀
        have := LinearMap.congr_fun h (e.symm w₀)
        rw [hB'app, hB'app, LinearEquiv.apply_symm_apply] at this
        exact this
      exact e.injective (hB.1 h2)
    · intro g
      obtain ⟨x₀, hx₀⟩ := hB.2 (g.comp e.symm.toLinearMap)
      refine ⟨e.symm x₀, ?_⟩
      apply LinearMap.ext; intro w
      rw [hB'app, LinearEquiv.apply_symm_apply, hx₀, LinearMap.comp_apply, LinearEquiv.coe_coe,
        LinearEquiv.symm_apply_apply]
  have hadj' : ∀ (t : 𝕋) (x y : ↥W), B' (t • x) y = B' x (t • y) := by
    intro t x y
    rw [hB'app, hB'app]
    exact hadj t (e x) (e y) (e (t • x)) (e (t • y)) rfl rfl
  have hle' : cornerSubmodule (M := V) (S.e i) ≤ W := fun v hv => hle v hv
  obtain ⟨P, hP⟩ := IharaTower.exists_levelPairing_cornerSubmodule_of_le W B' hB' hadj' S i hle'
  exact ⟨P, fun x y => hP x y⟩

end Core

section Generators

variable {𝒪 : Type} [CommRing 𝒪] (M : ℕ) [NeZero M] (Hs : Subgroup (ZMod M)ˣ) (h₁ : LevelLE M M ⊤ Hs 1)

variable {𝕋 : Type} [CommRing 𝕋] [Algebra 𝒪 𝕋] [Module 𝕋 (H1 M Hs 𝒪)] [IsScalarTower 𝒪 𝕋 (H1 M Hs 𝒪)]

end Generators

end CohL2.ObligP

open IharaLemma IharaTower in
theorem solution
    {𝒪 : Type} [CommRing 𝒪] {𝕋 : Type} [CommRing 𝕋] [Algebra 𝒪 𝕋]
    {V : Type} [AddCommGroup V] [Module 𝒪 V] [Module 𝕋 V] [IsScalarTower 𝒪 𝕋 V]
    (W₀ : Submodule 𝒪 V) (hstab : ∀ (t : 𝕋) (w : V), w ∈ W₀ → t • w ∈ W₀)
    (B : W₀ →ₗ[𝒪] W₀ →ₗ[𝒪] 𝒪) (hB : Function.Bijective B)
    (hadj : ∀ (t : 𝕋) (x y Tx Ty : W₀), (Tx : V) = t • (x : V) → (Ty : V) = t • (y : V) →
      B Tx y = B x Ty)
    (S : IdempotentSplitting 𝕋) (i : Fin S.n)
    (hle : ∀ v : V, v ∈ cornerSubmodule (M := V) (S.e i) → v ∈ W₀) :
    ∃ P : LevelPairing (𝒪 := 𝒪) (S.CornerRing i) ↥(cornerSubmodule (M := V) (S.e i)),
      ∀ x y : ↥(cornerSubmodule (M := V) (S.e i)),
        P.B x y = B ⟨(x : V), hle _ x.2⟩ ⟨(y : V), hle _ y.2⟩ :=
  CohL2.ObligP.exists_levelPairing_of_stable W₀ hstab B hB hadj S i hle
