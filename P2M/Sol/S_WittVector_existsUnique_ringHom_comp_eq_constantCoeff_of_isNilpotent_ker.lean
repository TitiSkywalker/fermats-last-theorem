import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Perfectoid.FontaineTheta
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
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
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.AdicCompletion.Functoriality
import Mathlib.RingTheory.AdicCompletion.RingHom
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Perfectoid.Untilt
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.TeichmullerSeries
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WittVector_existsUnique_ringHom_comp_eq_constantCoeff_of_isNilpotent_ker

set_option autoImplicit false

universe u

namespace WittLift

open WittVector

variable {p : ℕ} [hp : Fact p.Prime]

theorem isAdicComplete_span_of_pow_eq_zero {B : Type u} [CommRing B] (x : B) {N : ℕ} (hN : x ^ N = 0) :
    IsAdicComplete (Ideal.span {x}) B := by
  have hbot : ∀ n, N ≤ n → (Ideal.span {x} ^ n • ⊤ : Submodule B B) = ⊥ := by
    intro n hn
    rw [Ideal.span_singleton_pow, smul_eq_mul, Ideal.mul_top, Ideal.span_singleton_eq_bot]
    exact pow_eq_zero_of_le hn hN
  haveI : IsHausdorff (Ideal.span {x}) B := ⟨fun y hy => by
    have := hy N
    rw [hbot N le_rfl, SModEq.bot] at this
    exact this⟩
  haveI : IsPrecomplete (Ideal.span {x}) B := ⟨fun f hf => by
    refine ⟨f N, fun n => ?_⟩
    rcases le_or_gt n N with h | h
    · exact hf h
    · have := hf h.le
      rw [hbot N le_rfl, SModEq.bot] at this
      rw [this]⟩
  exact ⟨⟩

end WittLift

open WittVector in
theorem solution
    (p : ℕ) [Fact p.Prime] (k : Type u) [Field k] [CharP k p] [PerfectRing k p]
    (B : Type u) [CommRing B] (ρ : B →+* k) (hρ : Function.Surjective ρ) (hnil : IsNilpotent (RingHom.ker ρ)) :
    ∃! f : WittVector p k →+* B, ρ.comp f = WittVector.constantCoeff := by
  classical
  obtain ⟨N, hN⟩ := hnil
  set I : Ideal B := RingHom.ker ρ with hIdef
  have hIN : I ^ N = ⊥ := by simpa using hN
  have hIN1 : I ^ (N + 1) = ⊥ := by rw [pow_succ, hIN, Ideal.bot_mul]

  have hpI : ((p : ℕ) : B) ∈ I := by
    rw [hIdef, RingHom.mem_ker, map_natCast, CharP.cast_eq_zero]
  have hpN : ((p : ℕ) : B) ^ N = 0 := by
    have : ((p : ℕ) : B) ^ N ∈ I ^ N := Ideal.pow_mem_pow hpI N
    rwa [hIN, Ideal.mem_bot] at this

  haveI hpu : Fact (¬ IsUnit ((p : ℕ) : B)) := ⟨fun h => by
    have := h.map ρ
    rw [map_natCast, CharP.cast_eq_zero] at this
    exact not_isUnit_zero this⟩
  haveI : IsAdicComplete (Ideal.span {((p : ℕ) : B)}) B := WittLift.isAdicComplete_span_of_pow_eq_zero _ hpN

  have huniq : ∀ f g : WittVector p k →+* B, ρ.comp f = WittVector.constantCoeff → ρ.comp g = WittVector.constantCoeff → f = g := by
    intro f g hf hg
    apply WittVector.eq_of_apply_teichmuller_eq f g ⟨N, hpN⟩
    intro x

    set y : k := (iterateFrobeniusEquiv k p N).symm x with hy
    have hx : x = y ^ p ^ N := by
      rw [hy, ← iterateFrobenius_def, ← iterateFrobeniusEquiv_apply, RingEquiv.apply_symm_apply]
    have hmod : f (teichmuller p y) ≡ g (teichmuller p y) [SMOD I] := by
      rw [SModEq.sub_mem, hIdef, RingHom.mem_ker, map_sub, sub_eq_zero]
      have h1 := congrArg (fun φ : WittVector p k →+* k => φ (teichmuller p y)) hf
      have h2 := congrArg (fun φ : WittVector p k →+* k => φ (teichmuller p y)) hg
      simp only [RingHom.comp_apply] at h1 h2
      rw [h1, h2]
    have := SModEq.pow_pow_add_one hpI hmod N
    rw [hIN1, SModEq.bot] at this
    rw [hx, map_pow, map_pow, map_pow, this]

  set ρbar : ModP B p →+* k := Ideal.Quotient.lift (Ideal.span {((p : ℕ) : B)}) ρ (fun b hb => by
      rw [Ideal.mem_span_singleton] at hb
      obtain ⟨c, rfl⟩ := hb
      rw [map_mul, map_natCast, CharP.cast_eq_zero, zero_mul]) with hρbar
  have hρbar_mk : ∀ b : B, ρbar (Ideal.Quotient.mk _ b) = ρ b := fun b => Ideal.Quotient.lift_mk _ _ _
  have hρbar_surj : Function.Surjective ρbar := by
    intro a; obtain ⟨b, rfl⟩ := hρ a; exact ⟨Ideal.Quotient.mk _ b, hρbar_mk b⟩

  set ψ : ModP B p →+* ModP B p := iterateFrobenius (ModP B p) p N with hψ
  have hψker : ∀ z : ModP B p, z ∈ RingHom.ker ρbar → ψ z = 0 := by
    intro z hz
    obtain ⟨b, rfl⟩ := Ideal.Quotient.mk_surjective z
    rw [RingHom.mem_ker, hρbar_mk] at hz
    have hb : b ^ N = 0 := by
      have : b ^ N ∈ I ^ N := Ideal.pow_mem_pow (by rw [hIdef, RingHom.mem_ker]; exact hz) N
      rwa [hIN, Ideal.mem_bot] at this
    rw [hψ, iterateFrobenius_def, ← map_pow]
    rw [pow_eq_zero_of_le (Nat.lt_pow_self (Fact.out : p.Prime).one_lt).le hb, map_zero]

  set ψ' : k →+* ModP B p :=
    (Ideal.Quotient.lift (RingHom.ker ρbar) ψ hψker).comp (RingHom.quotientKerEquivOfSurjective hρbar_surj).symm.toRingHom with hψ'
  have hψ'_apply : ∀ z : ModP B p, ψ' (ρbar z) = z ^ p ^ N := by
    intro z
    rw [hψ', RingHom.comp_apply]
    have : (RingHom.quotientKerEquivOfSurjective hρbar_surj).symm.toRingHom (ρbar z) = Ideal.Quotient.mk _ z := by
      apply (RingHom.quotientKerEquivOfSurjective hρbar_surj).injective
      rw [RingEquiv.toRingHom_eq_coe, RingHom.coe_coe, RingEquiv.apply_symm_apply]
      rfl
    rw [this, Ideal.Quotient.lift_mk, hψ, iterateFrobenius_def]

  set sbar : k →+* ModP B p := ψ'.comp (iterateFrobeniusEquiv k p N).symm.toRingHom with hsbar
  have hsbar : ∀ a : k, ρbar (sbar a) = a := by
    intro a
    set a' : k := (iterateFrobeniusEquiv k p N).symm a with ha'
    obtain ⟨z, hz⟩ := hρbar_surj a'
    have : sbar a = ψ' a' := by rw [hsbar, RingHom.comp_apply]; rfl
    rw [this, ← hz, hψ'_apply, map_pow, hz, ha', ← iterateFrobenius_def, ← iterateFrobeniusEquiv_apply, RingEquiv.apply_symm_apply]

  let e : k →+* PreTilt B p := Perfection.lift p k (ModP B p) sbar
  have he0 : ∀ a : k, PreTilt.coeff 0 (e a) = sbar a := by
    intro a
    rw [PreTilt.coeff_def]
    show Perfection.coeff (ModP B p) p 0 (Perfection.lift p k (ModP B p) sbar a) = sbar a
    simp [Perfection.lift]
  let F : WittVector p k →+* B := (WittVector.fontaineTheta B p).comp (WittVector.map e)
  have hF : ρ.comp F = WittVector.constantCoeff := by
    apply WittVector.eq_of_apply_teichmuller_eq _ _ (⟨1, by rw [pow_one, CharP.cast_eq_zero]⟩ : IsNilpotent ((p : ℕ) : k))
    intro x
    rw [RingHom.comp_apply]
    show ρ (WittVector.fontaineTheta B p (WittVector.map e (teichmuller p x))) = WittVector.constantCoeff (teichmuller p x)
    rw [WittVector.map_teichmuller, WittVector.fontaineTheta_teichmuller]
    have : ρ (PreTilt.untilt (e x)) = ρbar (Ideal.Quotient.mk _ (PreTilt.untilt (e x))) := (hρbar_mk _).symm
    rw [this, PreTilt.mk_untilt_eq_coeff_zero, he0, hsbar]
    show x = (teichmuller p x).coeff 0
    rw [WittVector.teichmuller_coeff_zero]
  exact ⟨F, hF, fun g hg => huniq g F hg hF⟩

end S_WittVector_existsUnique_ringHom_comp_eq_constantCoeff_of_isNilpotent_ker
end P2MW

-- merged from Theorems/Thm_WittVector_existsUnique_ringHom_comp_eq_constantCoeff_of_isNilpotent_ker.lean
section
set_option autoImplicit false

universe u

theorem WittVector.existsUnique_ringHom_comp_eq_constantCoeff_of_isNilpotent_ker
    (p : ℕ) [Fact p.Prime] (k : Type u) [Field k] [CharP k p] [PerfectRing k p]
    (B : Type u) [CommRing B] (ρ : B →+* k) (hρ : Function.Surjective ρ) (hnil : IsNilpotent (RingHom.ker ρ)) :
    ∃! f : WittVector p k →+* B, ρ.comp f = WittVector.constantCoeff := by p2m_exact_reverting @_root_.P2MW.S_WittVector_existsUnique_ringHom_comp_eq_constantCoeff_of_isNilpotent_ker.solution

end
