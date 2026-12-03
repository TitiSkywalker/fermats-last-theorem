import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_PadicInt_apply_sub_eq_smul_sub_of_idempotent_of_forall_sub_mem_of_forall_exists_pow_sub_smul

set_option autoImplicit false

namespace A0ALG

open Module

variable {p : ℕ} [Fact p.Prime]

theorem main {T : Type*} [AddCommGroup T] [Module ℤ_[p] T] [Module.Finite ℤ_[p] T]
    {ι : Type*} (I : Set ι) (ρ : ι → T →ₗ[ℤ_[p]] T) (χ : ι → ℤ_[p])
    (e U V : T →ₗ[ℤ_[p]] T) (he : ∀ x, e (e x) = e x)
    (heρ : ∀ g ∈ I, ∀ x, e (ρ g x) = ρ g (e x)) (hVρ : ∀ g ∈ I, ∀ x, V (ρ g x) = ρ g (V x))
    (heU : ∀ x, e (U x) = U (e x)) (heV : ∀ x, e (V x) = V (e x)) (hVU : ∀ x, V (U (e x)) = e x)
    (T₀ : Submodule ℤ_[p] T)
    (hKUM : ∀ g ∈ I, ∀ x : T, ρ g x - x ∈ T₀)
    (hSLP : ∃ N : ℕ, ∀ y ∈ T₀, ∃ z ∈ T₀, ∀ g ∈ I,
      ρ g ((U ^ N) y - (p : ℤ_[p]) • z) = χ g • ((U ^ N) y - (p : ℤ_[p]) • z)) :
    ∀ g ∈ I, ∀ h ∈ I, ∀ x : T, e x = x → ρ h (ρ g x - x) = χ h • (ρ g x - x) := by
  classical

  let Tχ : Submodule ℤ_[p] T :=
    { carrier := {v | ∀ h ∈ I, ρ h v = χ h • v}
      zero_mem' := by intro h _; simp
      add_mem' := by
        intro a b ha hb h hh
        rw [map_add, ha h hh, hb h hh, smul_add]
      smul_mem' := by
        intro c a ha h hh
        rw [map_smul, ha h hh, smul_comm] }
  have hχe : ∀ v ∈ Tχ, e v ∈ Tχ := by
    intro v hv h hh
    show ρ h (e v) = χ h • e v
    rw [← heρ h hh, hv h hh, map_smul]
  have hχV : ∀ v ∈ Tχ, V v ∈ Tχ := by
    intro v hv h hh
    show ρ h (V v) = χ h • V v
    rw [← hVρ h hh, hv h hh, map_smul]

  have hUe_pow : ∀ (n : ℕ) (x : T), (U ^ n) (e x) = e ((U ^ n) x) := by
    intro n
    induction n with
    | zero => intro x; simp
    | succ n ih => intro x; rw [pow_succ, Module.End.mul_apply, Module.End.mul_apply, ← heU, ih]
  have heVpow : ∀ (n : ℕ) (x : T), e ((V ^ n) x) = (V ^ n) (e x) := by
    intro n
    induction n with
    | zero => intro x; simp
    | succ n ih => intro x; rw [pow_succ', Module.End.mul_apply, Module.End.mul_apply, heV, ih]
  have hVU_pow : ∀ (n : ℕ) (x : T), (V ^ n) ((U ^ n) (e x)) = e x := by
    intro n
    induction n with
    | zero => intro x; simp
    | succ n ih =>
      intro x
      rw [pow_succ' U, pow_succ V, Module.End.mul_apply, Module.End.mul_apply, hUe_pow n, hVU,
        ← hUe_pow n, ih]
  have hχVpow : ∀ (n : ℕ), ∀ v ∈ Tχ, (V ^ n) v ∈ Tχ := by
    intro n
    induction n with
    | zero => intro v hv; simpa using hv
    | succ n ih => intro v hv; rw [pow_succ', Module.End.mul_apply]; exact hχV _ (ih v hv)

  let TV : Submodule ℤ_[p] T := ⨆ n : ℕ, T₀.map (V ^ n)
  have hTVmem : ∀ (n : ℕ), ∀ y ∈ T₀, (V ^ n) y ∈ TV := fun n y hy =>
    (le_iSup (fun n : ℕ => T₀.map (V ^ n)) n) ⟨y, hy, rfl⟩
  let N : Submodule ℤ_[p] T := TV.map e
  let J : Ideal ℤ_[p] := Ideal.span {(p : ℤ_[p])}
  obtain ⟨K, hK⟩ := hSLP

  have hkey : N ≤ Tχ ⊔ J • N := by
    rw [Submodule.map_le_iff_le_comap]
    refine iSup_le fun n => ?_
    rw [Submodule.map_le_iff_le_comap]
    intro y hy
    simp only [Submodule.mem_comap]
    obtain ⟨z, hz, hzχ⟩ := hK y hy
    set t₀ : T := (U ^ K) y - (p : ℤ_[p]) • z with ht₀
    have ht₀χ : t₀ ∈ Tχ := fun h hh => hzχ h hh

    have hcalc : e ((V ^ n) y) = (V ^ (n + K)) (e t₀) + (p : ℤ_[p]) • e ((V ^ (n + K)) z) := by
      have h1 : e y = (V ^ K) (e t₀) + (p : ℤ_[p]) • e ((V ^ K) z) := by
        calc e y = (V ^ K) ((U ^ K) (e y)) := (hVU_pow K y).symm
          _ = (V ^ K) (e ((U ^ K) y)) := by rw [hUe_pow]
          _ = (V ^ K) (e (t₀ + (p : ℤ_[p]) • z)) := by rw [ht₀, sub_add_cancel]
          _ = (V ^ K) (e t₀) + (p : ℤ_[p]) • e ((V ^ K) z) := by
              rw [map_add, map_add, map_smul, map_smul, heVpow K z]
      rw [heVpow, h1, map_add, map_smul, ← Module.End.mul_apply, ← pow_add]
      congr 2
      rw [heVpow K z, ← Module.End.mul_apply, ← pow_add, ← heVpow]
    rw [hcalc]
    refine Submodule.add_mem_sup (hχVpow _ _ (hχe _ ht₀χ)) ?_
    refine Submodule.smul_mem_smul (Ideal.mem_span_singleton_self _) ?_
    exact ⟨(V ^ (n + K)) z, hTVmem _ z hz, rfl⟩

  let q := Tχ.mkQ
  let N' : Submodule ℤ_[p] (T ⧸ Tχ) := N.map q
  haveI : IsNoetherian ℤ_[p] T := isNoetherian_of_isNoetherianRing_of_finite ℤ_[p] T
  have hN'fg : N'.FG := IsNoetherian.noetherian N'
  have hN'le : N' ≤ J • N' := by
    intro v hv
    obtain ⟨w, hw, rfl⟩ := hv
    obtain ⟨t, ht, m, hm, rfl⟩ := Submodule.mem_sup.mp (hkey hw)
    have hqt : q t = 0 := by
      simp only [q, Submodule.mkQ_apply]
      exact (Submodule.Quotient.mk_eq_zero Tχ).mpr ht
    rw [map_add, hqt, zero_add]

    have : (J • N).map q ≤ J • N' := by
      rw [Submodule.map_smul'']
    exact this ⟨m, hm, rfl⟩
  have hjac : J ≤ Ideal.jacobson ⊥ := by
    rw [show J = IsLocalRing.maximalIdeal ℤ_[p] from PadicInt.maximalIdeal_eq_span_p.symm,
      IsLocalRing.jacobson_eq_maximalIdeal ⊥ bot_ne_top]
  have hN'bot : N' = ⊥ := Submodule.eq_bot_of_le_smul_of_le_jacobson_bot _ _ hN'fg hN'le hjac
  have hNχ : ∀ y ∈ T₀, e y ∈ Tχ := by
    intro y hy
    have hyTV : y ∈ TV := by simpa using hTVmem 0 y hy
    have : q (e y) ∈ N' := ⟨e y, ⟨y, hyTV, rfl⟩, rfl⟩
    rw [hN'bot, Submodule.mem_bot] at this
    have h' : Submodule.Quotient.mk (p := Tχ) (e y) = 0 := by simpa [q] using this
    exact (Submodule.Quotient.mk_eq_zero Tχ).mp h'

  intro g hg h hh x hx
  have hmem : ρ g x - x ∈ T₀ := hKUM g hg x
  have hfix : e (ρ g x - x) = ρ g x - x := by rw [map_sub, heρ g hg, hx]
  have := hNχ _ hmem
  rw [hfix] at this
  exact this h hh

end A0ALG

theorem solution
    (p : ℕ) [Fact p.Prime] {T : Type*} [AddCommGroup T] [Module ℤ_[p] T] [Module.Finite ℤ_[p] T]
    {ι : Type*} (I : Set ι) (ρ : ι → T →ₗ[ℤ_[p]] T) (χ : ι → ℤ_[p])
    (e U V : T →ₗ[ℤ_[p]] T) (he : ∀ x, e (e x) = e x)
    (heρ : ∀ g ∈ I, ∀ x, e (ρ g x) = ρ g (e x)) (hVρ : ∀ g ∈ I, ∀ x, V (ρ g x) = ρ g (V x))
    (heU : ∀ x, e (U x) = U (e x)) (heV : ∀ x, e (V x) = V (e x)) (hVU : ∀ x, V (U (e x)) = e x)
    (T₀ : Submodule ℤ_[p] T)
    (hKUM : ∀ g ∈ I, ∀ x : T, ρ g x - x ∈ T₀)
    (hSLP : ∃ N : ℕ, ∀ y ∈ T₀, ∃ z ∈ T₀, ∀ g ∈ I,
      ρ g ((U ^ N) y - (p : ℤ_[p]) • z) = χ g • ((U ^ N) y - (p : ℤ_[p]) • z)) :
    ∀ g ∈ I, ∀ h ∈ I, ∀ x : T, e x = x → ρ h (ρ g x - x) = χ h • (ρ g x - x) := by
  exact A0ALG.main I ρ χ e U V he heρ hVρ heU heV hVU T₀ hKUM hSLP

end S_PadicInt_apply_sub_eq_smul_sub_of_idempotent_of_forall_sub_mem_of_forall_exists_pow_sub_smul
end P2MW

-- merged from Theorems/Thm_PadicInt_apply_sub_eq_smul_sub_of_idempotent_of_forall_sub_mem_of_forall_exists_pow_sub_smul.lean
section
set_option autoImplicit false

theorem PadicInt.apply_sub_eq_smul_sub_of_idempotent_of_forall_sub_mem_of_forall_exists_pow_sub_smul
    (p : ℕ) [Fact p.Prime] {T : Type*} [AddCommGroup T] [Module ℤ_[p] T] [Module.Finite ℤ_[p] T]
    {ι : Type*} (I : Set ι) (ρ : ι → T →ₗ[ℤ_[p]] T) (χ : ι → ℤ_[p])
    (e U V : T →ₗ[ℤ_[p]] T) (he : ∀ x, e (e x) = e x)
    (heρ : ∀ g ∈ I, ∀ x, e (ρ g x) = ρ g (e x)) (hVρ : ∀ g ∈ I, ∀ x, V (ρ g x) = ρ g (V x))
    (heU : ∀ x, e (U x) = U (e x)) (heV : ∀ x, e (V x) = V (e x)) (hVU : ∀ x, V (U (e x)) = e x)
    (T₀ : Submodule ℤ_[p] T)
    (hKUM : ∀ g ∈ I, ∀ x : T, ρ g x - x ∈ T₀)
    (hSLP : ∃ N : ℕ, ∀ y ∈ T₀, ∃ z ∈ T₀, ∀ g ∈ I,
      ρ g ((U ^ N) y - (p : ℤ_[p]) • z) = χ g • ((U ^ N) y - (p : ℤ_[p]) • z)) :
    ∀ g ∈ I, ∀ h ∈ I, ∀ x : T, e x = x → ρ h (ρ g x - x) = χ h • (ρ g x - x) := by p2m_exact_reverting @_root_.P2MW.S_PadicInt_apply_sub_eq_smul_sub_of_idempotent_of_forall_sub_mem_of_forall_exists_pow_sub_smul.solution

end
