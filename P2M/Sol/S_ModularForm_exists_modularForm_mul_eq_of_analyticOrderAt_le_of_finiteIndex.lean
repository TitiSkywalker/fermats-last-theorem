import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Bundled
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Defs
import Mathlib.Analysis.CStarAlgebra.Module.Synonym
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.MetricSpace.Bilipschitz
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.LocalPredicate
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ModularForm_exists_modularForm_mul_eq_of_analyticOrderAt_le_of_finiteIndex

open UpperHalfPlane Filter
open scoped MatrixGroups ModularForm Manifold Topology

set_option autoImplicit false

noncomputable section

namespace ANa

theorem local_factor {F G : ℂ → ℂ} {z : ℂ} (hF : AnalyticAt ℂ F z) (hG : AnalyticAt ℂ G z)
    (hG0 : ¬ (∀ᶠ w in 𝓝 z, G w = 0)) (hle : analyticOrderAt G z ≤ analyticOrderAt F z) :
    ∃ q : ℂ → ℂ, AnalyticAt ℂ q z ∧ ∀ᶠ w in 𝓝 z, F w = q w * G w := by
  have hGtop : analyticOrderAt G z ≠ ⊤ := by rwa [ne_eq, analyticOrderAt_eq_top]
  obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.mp hGtop
  obtain ⟨u, hu, hu0, hGu⟩ := (hG.analyticOrderAt_eq_natCast).mp hn.symm
  obtain ⟨v, hv, hFv⟩ : ∃ v : ℂ → ℂ, AnalyticAt ℂ v z ∧ ∀ᶠ w in 𝓝 z, F w = (w - z) ^ n • v w := by
    have : (n : ℕ∞) ≤ analyticOrderAt F z := by rw [hn]; exact hle
    exact (natCast_le_analyticOrderAt hF).mp this
  refine ⟨fun w => v w / u w, hv.div hu hu0, ?_⟩
  have hune : ∀ᶠ w in 𝓝 z, u w ≠ 0 := hu.continuousAt.eventually_ne hu0
  filter_upwards [hGu, hFv, hune] with w hGw hFw huw
  rw [hFw, hGw, smul_eq_mul, smul_eq_mul]
  field_simp

def quo (F G : ℂ → ℂ) (z : ℂ) : ℂ := limUnder (𝓝[≠] z) (fun w => F w / G w)

theorem quo_eq {F G q : ℂ → ℂ} {z : ℂ} (hq : AnalyticAt ℂ q z) (hfac : ∀ᶠ w in 𝓝 z, F w = q w * G w)
    (hG : ∀ᶠ w in 𝓝[≠] z, G w ≠ 0) : quo F G z = q z := by
  apply Filter.Tendsto.limUnder_eq
  have h1 : q =ᶠ[𝓝[≠] z] (fun w => F w / G w) := by
    filter_upwards [hG, hfac.filter_mono nhdsWithin_le_nhds] with w hGw hw
    rw [hw, mul_div_cancel_right₀ _ hGw]
  exact (hq.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).congr' h1

theorem quo_analytic {F G : ℂ → ℂ} {U : Set ℂ} (hU : IsOpen U)
    (hF : ∀ z ∈ U, AnalyticAt ℂ F z) (hG : ∀ z ∈ U, AnalyticAt ℂ G z)
    (hG0 : ∀ z ∈ U, ¬ (∀ᶠ w in 𝓝 z, G w = 0))
    (hle : ∀ z ∈ U, analyticOrderAt G z ≤ analyticOrderAt F z) (z : ℂ) (hz : z ∈ U) :
    AnalyticAt ℂ (quo F G) z ∧ F z = quo F G z * G z := by
  obtain ⟨q, hq, hfac⟩ := local_factor (hF z hz) (hG z hz) (hG0 z hz) (hle z hz)
  have hGne : ∀ w ∈ U, ∀ᶠ v in 𝓝[≠] w, G v ≠ 0 := fun w hw =>
    ((hG w hw).eventually_eq_zero_or_eventually_ne_zero).resolve_left (hG0 w hw)
  have heq : ∀ᶠ w in 𝓝 z, quo F G w = q w := by
    filter_upwards [hq.eventually_analyticAt, hfac.eventually_nhds, hU.mem_nhds hz] with w hqw hfw hwU
    exact quo_eq hqw hfw (hGne w hwU)
  refine ⟨hq.congr (EventuallyEq.symm heq), ?_⟩
  have h1 := heq.self_of_nhds
  have h2 := hfac.self_of_nhds
  rw [h1]
  exact h2

theorem analyticAt_of_mdiff {P : ℍ → ℂ} (hP : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) P) {z : ℂ} (hz : 0 < z.im) :
    AnalyticAt ℂ (P ∘ ofComplex) z :=
  (UpperHalfPlane.mdifferentiable_iff.mp hP).analyticAt
    ((isOpen_lt continuous_const Complex.continuous_im).mem_nhds hz)

theorem vanish {P : ℍ → ℂ} (hP : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) P) {W : Set ℍ} (hW : IsOpen W) {τ₀ : ℍ}
    (hτ₀ : τ₀ ∈ W) (h0 : ∀ τ ∈ W, P τ = 0) : ∀ τ, P τ = 0 := by
  have hPa : AnalyticOnNhd ℂ (P ∘ ofComplex) {z : ℂ | 0 < z.im} := fun z hz => analyticAt_of_mdiff hP hz
  have hconn : IsPreconnected {z : ℂ | 0 < z.im} := (convex_halfSpace_im_gt 0).isPreconnected
  have hW' : IsOpen (((↑) : ℍ → ℂ) '' W) := isOpenEmbedding_coe.isOpenMap _ hW
  have hnhds : (P ∘ ofComplex) =ᶠ[𝓝 (τ₀ : ℂ)] 0 := by
    filter_upwards [hW'.mem_nhds ⟨τ₀, hτ₀, rfl⟩]
    rintro _ ⟨σ, hσ, rfl⟩
    simp [ofComplex_apply, h0 σ hσ]
  have hEq := hPa.eqOn_zero_of_preconnected_of_eventuallyEq_zero hconn τ₀.im_pos hnhds
  intro τ
  have := hEq τ.im_pos
  simpa [ofComplex_apply] using this

end ANa

theorem solution (Γ : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℤ)) [Γ.FiniteIndex] {a b : ℤ} (c : ℤ) (habc : b + c = a)
    (Φ : ModularForm (Γ : Subgroup (GL (Fin 2) ℝ)) a) (Ψ : ModularForm (Γ : Subgroup (GL (Fin 2) ℝ)) b) (hΨ : Ψ ≠ 0)
    (hord : ∀ τ : UpperHalfPlane, analyticOrderAt ((Ψ : UpperHalfPlane → ℂ) ∘ UpperHalfPlane.ofComplex) (τ : ℂ) ≤
      analyticOrderAt ((Φ : UpperHalfPlane → ℂ) ∘ UpperHalfPlane.ofComplex) (τ : ℂ))
    (hcusp : ∀ A : Matrix.SpecialLinearGroup (Fin 2) ℤ, ∃ C : ℝ,
      ∀ᶠ τ : UpperHalfPlane in UpperHalfPlane.atImInfty,
        ‖((Φ : UpperHalfPlane → ℂ) ∣[a] (A : GL (Fin 2) ℝ)) τ‖ ≤ C * ‖((Ψ : UpperHalfPlane → ℂ) ∣[b] (A : GL (Fin 2) ℝ)) τ‖) :
    ∃ f : ModularForm (Γ : Subgroup (GL (Fin 2) ℝ)) c, ∀ τ : UpperHalfPlane, f τ * Ψ τ = Φ τ := by
  classical

  set Φ' : ℂ → ℂ := (Φ : ℍ → ℂ) ∘ ofComplex with hΦ'
  set Ψ' : ℂ → ℂ := (Ψ : ℍ → ℂ) ∘ ofComplex with hΨ'
  have hUo : IsOpen {z : ℂ | 0 < z.im} := isOpen_lt continuous_const Complex.continuous_im
  have hUconn : IsPreconnected {z : ℂ | 0 < z.im} := (convex_halfSpace_im_gt 0).isPreconnected
  have hΦa : ∀ z ∈ {z : ℂ | 0 < z.im}, AnalyticAt ℂ Φ' z := fun z hz => ANa.analyticAt_of_mdiff Φ.holo' hz
  have hΨa : ∀ z ∈ {z : ℂ | 0 < z.im}, AnalyticAt ℂ Ψ' z := fun z hz => ANa.analyticAt_of_mdiff Ψ.holo' hz

  have hΨ0 : ∀ z ∈ {z : ℂ | 0 < z.im}, ¬ (∀ᶠ w in 𝓝 z, Ψ' w = 0) := by
    intro z hz hloc
    apply hΨ
    have hEq := AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero
      (f := Ψ') (U := {z : ℂ | 0 < z.im}) (fun w hw => hΨa w hw) hUconn hz hloc
    refine DFunLike.ext Ψ 0 fun τ => ?_
    have := hEq τ.im_pos
    simpa [hΨ', ofComplex_apply] using this
  have hle : ∀ z ∈ {z : ℂ | 0 < z.im}, analyticOrderAt Ψ' z ≤ analyticOrderAt Φ' z :=
    fun z hz => hord ⟨z, hz⟩

  have hF := ANa.quo_analytic hUo hΦa hΨa hΨ0 hle
  set F : ℂ → ℂ := ANa.quo Φ' Ψ' with hFdef
  let f : ℍ → ℂ := fun τ => F τ
  have hfΨ : ∀ τ : ℍ, f τ * Ψ τ = Φ τ := fun τ => by
    have := (hF τ τ.im_pos).2
    simp only [hΦ', hΨ', Function.comp_apply, ofComplex_apply] at this
    exact this.symm
  have hfΨfun : f * (Ψ : ℍ → ℂ) = (Φ : ℍ → ℂ) := funext hfΨ
  have hf_mdiff : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f := by
    rw [UpperHalfPlane.mdifferentiable_iff]
    have h1 : DifferentiableOn ℂ F {z : ℂ | 0 < z.im} := fun z hz =>
      (hF z hz).1.differentiableAt.differentiableWithinAt
    refine h1.congr fun z hz => ?_
    exact congrArg F (by rw [ofComplex_apply_of_im_pos hz])

  have hcb : c + b = a := by omega

  have hf_slash : ∀ γ ∈ Subgroup.map (Matrix.SpecialLinearGroup.mapGL ℝ) Γ,
      f ∣[c] γ = f := by
    rintro _ ⟨γ₀, hγ₀, rfl⟩
    have hmem : (Matrix.SpecialLinearGroup.mapGL ℝ γ₀) ∈
        Subgroup.map (Matrix.SpecialLinearGroup.mapGL ℝ) Γ := ⟨γ₀, hγ₀, rfl⟩
    change f ∣[c] γ₀ = f
    have hΨinv : (Ψ : ℍ → ℂ) ∣[b] γ₀ = Ψ := SlashInvariantForm.slash_action_eqn Ψ _ hmem
    have hΦinv : (Φ : ℍ → ℂ) ∣[a] γ₀ = Φ := SlashInvariantForm.slash_action_eqn Φ _ hmem
    have hprod : (f ∣[c] γ₀) * (Ψ : ℍ → ℂ) = Φ := by
      calc (f ∣[c] γ₀) * (Ψ : ℍ → ℂ) = (f ∣[c] γ₀) * ((Ψ : ℍ → ℂ) ∣[b] γ₀) := by rw [hΨinv]
        _ = (f * (Ψ : ℍ → ℂ)) ∣[c + b] γ₀ := (ModularForm.mul_slash_SL2 c b γ₀ f Ψ).symm
        _ = (Φ : ℍ → ℂ) ∣[a] γ₀ := by rw [hfΨfun, hcb]
        _ = Φ := hΦinv

    have hD : ∀ τ, (f ∣[c] γ₀ - f) τ * Ψ τ = 0 := fun τ => by
      have h1 := congrFun hprod τ
      simp only [Pi.mul_apply] at h1
      rw [Pi.sub_apply, sub_mul, h1, hfΨ τ, sub_self]
    have hDm : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (f ∣[c] γ₀ - f) := by
      have := hf_mdiff.slash c (γ₀ : GL (Fin 2) ℝ)
      exact this.sub hf_mdiff
    by_contra hne
    have hex : ∃ τ, (f ∣[c] γ₀ - f) τ ≠ 0 := by
      by_contra hall
      exact hne (sub_eq_zero.mp (funext fun τ => not_not.mp (not_exists.mp hall τ)))
    obtain ⟨τ₀, hτ₀⟩ := hex
    have hWo : IsOpen {τ : ℍ | (f ∣[c] γ₀ - f) τ ≠ 0} := isOpen_ne_fun hDm.continuous continuous_const
    have hΨW : ∀ τ ∈ {τ : ℍ | (f ∣[c] γ₀ - f) τ ≠ 0}, Ψ τ = 0 := fun τ hτ =>
      (mul_eq_zero.mp (hD τ)).resolve_left hτ
    have hall := ANa.vanish Ψ.holo' hWo hτ₀ hΨW
    exact hΨ (DFunLike.ext Ψ 0 hall)

  have hcusp' : ∀ γ : SL(2, ℤ), IsBoundedAtImInfty (f ∣[c] γ) := by
    intro γ
    rw [UpperHalfPlane.isBoundedAtImInfty_iff]
    obtain ⟨C, hC⟩ := hcusp γ
    obtain ⟨T, hT⟩ := (atImInfty_mem _).mp hC
    refine ⟨C, T + 1, fun τ hτ => ?_⟩
    by_contra hlt'
    have hlt : C < ‖(f ∣[c] γ) τ‖ := not_le.mp hlt'

    set G : ℍ → ℂ := f ∣[c] γ with hG
    set ΨA : ℍ → ℂ := (Ψ : ℍ → ℂ) ∣[b] γ with hΨA
    have hprodA : G * ΨA = (Φ : ℍ → ℂ) ∣[a] γ := by
      rw [hG, hΨA, ← ModularForm.mul_slash_SL2, hfΨfun, hcb]
    have hΨA_mdiff : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) ΨA := by
      have := Ψ.holo'.slash b (γ : GL (Fin 2) ℝ)
      exact this
    have hG_cont : Continuous G := (hf_mdiff.slash c (γ : GL (Fin 2) ℝ)).continuous
    have hWo : IsOpen {σ : ℍ | C < ‖G σ‖ ∧ T < σ.im} :=
      (isOpen_lt continuous_const hG_cont.norm).inter (isOpen_lt continuous_const UpperHalfPlane.continuous_im)
    have hΨAW : ∀ σ ∈ {σ : ℍ | C < ‖G σ‖ ∧ T < σ.im}, ΨA σ = 0 := by
      rintro σ ⟨h1, h2⟩
      have hb := hT σ h2.le
      change ‖((Φ : ℍ → ℂ) ∣[a] γ) σ‖ ≤ C * ‖ΨA σ‖ at hb
      rw [← hprodA, Pi.mul_apply, norm_mul] at hb
      have hn : ‖ΨA σ‖ ≤ 0 := by nlinarith [norm_nonneg (ΨA σ), norm_nonneg (G σ)]
      exact norm_eq_zero.mp (le_antisymm hn (norm_nonneg _))
    have hΨA0 : ∀ σ, ΨA σ = 0 := ANa.vanish hΨA_mdiff hWo ⟨hlt, by linarith⟩ hΨAW
    apply hΨ
    refine DFunLike.ext Ψ 0 fun σ => ?_
    have hback : (Ψ : ℍ → ℂ) = ΨA ∣[b] γ⁻¹ := by
      rw [hΨA, ← SlashAction.slash_mul, mul_inv_cancel, SlashAction.slash_one]
    have := congrFun hback σ
    rw [this, ModularForm.SL_slash_apply, hΨA0, zero_mul]
    rfl
  refine ⟨{ toFun := f, slash_action_eq' := hf_slash, holo' := hf_mdiff,
            bdd_at_cusps' := fun {cc} hc => ?_ }, hfΨ⟩
  have hc' : IsCusp cc (Matrix.SpecialLinearGroup.mapGL ℝ).range := hc.mono (Subgroup.map_le_range _ _)
  exact (OnePoint.isBoundedAt_iff_forall_SL2Z hc').mpr fun γ _ => hcusp' γ

end
end S_ModularForm_exists_modularForm_mul_eq_of_analyticOrderAt_le_of_finiteIndex
end P2MW

-- merged from Theorems/Thm_ModularForm_exists_modularForm_mul_eq_of_analyticOrderAt_le_of_finiteIndex.lean
section
open scoped MatrixGroups ModularForm

theorem ModularForm.exists_modularForm_mul_eq_of_analyticOrderAt_le_of_finiteIndex
    (Γ : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℤ)) [Γ.FiniteIndex] {a b : ℤ} (c : ℤ) (habc : b + c = a)
    (Φ : ModularForm (Γ : Subgroup (GL (Fin 2) ℝ)) a) (Ψ : ModularForm (Γ : Subgroup (GL (Fin 2) ℝ)) b) (hΨ : Ψ ≠ 0)
    (hord : ∀ τ : UpperHalfPlane, analyticOrderAt ((Ψ : UpperHalfPlane → ℂ) ∘ UpperHalfPlane.ofComplex) (τ : ℂ) ≤
      analyticOrderAt ((Φ : UpperHalfPlane → ℂ) ∘ UpperHalfPlane.ofComplex) (τ : ℂ))
    (hcusp : ∀ A : Matrix.SpecialLinearGroup (Fin 2) ℤ, ∃ C : ℝ,
      ∀ᶠ τ : UpperHalfPlane in UpperHalfPlane.atImInfty,
        ‖((Φ : UpperHalfPlane → ℂ) ∣[a] (A : GL (Fin 2) ℝ)) τ‖ ≤ C * ‖((Ψ : UpperHalfPlane → ℂ) ∣[b] (A : GL (Fin 2) ℝ)) τ‖) :
    ∃ f : ModularForm (Γ : Subgroup (GL (Fin 2) ℝ)) c, ∀ τ : UpperHalfPlane, f τ * Ψ τ = Φ τ := by p2m_exact_reverting @_root_.P2MW.S_ModularForm_exists_modularForm_mul_eq_of_analyticOrderAt_le_of_finiteIndex.solution

end
