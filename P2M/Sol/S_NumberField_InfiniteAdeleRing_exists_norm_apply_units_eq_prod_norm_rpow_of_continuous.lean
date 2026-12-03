import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic
import Mathlib.NumberTheory.NumberField.Completion.InfinitePlace
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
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
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_InfiniteAdeleRing_exists_norm_apply_units_eq_prod_norm_rpow_of_continuous

set_option autoImplicit false

open NumberField

namespace HurTb

theorem eq_one_of_norm_eq_one {E : Type*} [NormedField E] [ProperSpace E]
    (g : Eˣ → ℝ) (hg : Continuous g) (hmul : ∀ a b, g (a * b) = g a * g b) (hpos : ∀ a, 0 < g a)
    (u : Eˣ) (hu : ‖(u : E)‖ = 1) : g u = 1 := by
  have hg1 : g 1 = 1 := by
    have h := hmul 1 1
    rw [one_mul] at h
    exact (mul_left_cancel₀ (hpos 1).ne' (by rw [mul_one]; exact h)).symm
  have hpow : ∀ (a : Eˣ) (n : ℕ), g (a ^ n) = g a ^ n := by
    intro a n
    induction n with
    | zero => rw [pow_zero, pow_zero, hg1]
    | succ n ih => rw [pow_succ, pow_succ, hmul, ih]
  have hinv : ∀ a : Eˣ, g a⁻¹ = (g a)⁻¹ := by
    intro a
    have h := hmul a a⁻¹
    rw [mul_inv_cancel, hg1] at h
    exact eq_inv_of_mul_eq_one_right h.symm
  set S : Set Eˣ := {a | ‖(a : E)‖ = 1} with hSdef
  have hSimg : Units.val '' S = Metric.sphere (0 : E) 1 := by
    ext x
    rw [mem_sphere_zero_iff_norm]
    constructor
    · rintro ⟨a, ha, rfl⟩
      exact ha
    · intro hx
      have hx0 : x ≠ 0 := by
        intro h0
        rw [h0, norm_zero] at hx
        exact zero_ne_one hx
      exact ⟨Units.mk0 x hx0, hx, rfl⟩
  have hScpt : IsCompact S := by
    rw [Units.isEmbedding_val₀.isCompact_iff, hSimg]
    exact isCompact_sphere 0 1
  obtain ⟨M, hM⟩ := (hScpt.image hg).bddAbove
  have hle : ∀ s ∈ S, g s ≤ 1 := by
    intro s hs
    by_contra hlt
    push Not at hlt
    obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt M hlt
    have hsn : s ^ n ∈ S := by
      simp only [hSdef, Set.mem_setOf_eq, Units.val_pow_eq_pow_val, norm_pow] at hs ⊢
      rw [hs, one_pow]
    have hb := hM ⟨s ^ n, hsn, rfl⟩
    rw [hpow] at hb
    linarith
  have huS : u ∈ S := hu
  have huS' : u⁻¹ ∈ S := by
    simp only [hSdef, Set.mem_setOf_eq, Units.val_inv_eq_inv_val, norm_inv] at huS ⊢
    rw [huS, inv_one]
  have h1 := hle u huS
  have h2 := hle u⁻¹ huS'
  rw [hinv, inv_le_one₀ (hpos u)] at h2
  exact le_antisymm h1 h2

theorem exists_rpow_rclike {𝕂 : Type*} [RCLike 𝕂] [ProperSpace 𝕂] (g : 𝕂ˣ → ℝ) (hg : Continuous g)
    (hmul : ∀ a b, g (a * b) = g a * g b) (hpos : ∀ a, 0 < g a) :
    ∃ σ : ℝ, ∀ u : 𝕂ˣ, g u = ‖(u : 𝕂)‖ ^ σ := by
  have h1 : ∀ u : 𝕂ˣ, ‖(u : 𝕂)‖ = 1 → g u = 1 := eq_one_of_norm_eq_one g hg hmul hpos
  have hexp : ∀ x : ℝ, ((Real.exp x : ℝ) : 𝕂) ≠ 0 := fun x => by
    exact_mod_cast (Real.exp_pos x).ne'
  let e : ℝ → 𝕂ˣ := fun x => Units.mk0 ((Real.exp x : ℝ) : 𝕂) (hexp x)
  have he_val : ∀ x : ℝ, ((e x : 𝕂ˣ) : 𝕂) = ((Real.exp x : ℝ) : 𝕂) := fun x => rfl
  have he_add : ∀ x y : ℝ, e (x + y) = e x * e y := by
    intro x y
    apply Units.ext
    rw [Units.val_mul, he_val, he_val, he_val, Real.exp_add, RCLike.ofReal_mul]
  have he_cont : Continuous e := by
    refine Units.continuous_iff.mpr ⟨?_, ?_⟩
    · exact RCLike.continuous_ofReal.comp Real.continuous_exp
    · have : (fun x : ℝ => (((e x)⁻¹ : 𝕂ˣ) : 𝕂)) = fun x => (((Real.exp x : ℝ) : 𝕂))⁻¹ := by
        funext x
        rw [Units.val_inv_eq_inv_val, he_val]
      rw [this]
      exact (RCLike.continuous_ofReal.comp Real.continuous_exp).inv₀ (fun x => hexp x)
  have hg1 : g 1 = 1 := h1 1 (by rw [Units.val_one, norm_one])
  have hadd : ∀ x y : ℝ, Real.log (g (e (x + y))) = Real.log (g (e x)) + Real.log (g (e y)) := by
    intro x y
    rw [he_add, hmul, Real.log_mul (hpos _).ne' (hpos _).ne']
  let h : ℝ →+ ℝ := AddMonoidHom.mk' (fun x => Real.log (g (e x))) hadd
  have hc : Continuous h := (hg.comp he_cont).log (fun x => (hpos _).ne')
  set σ : ℝ := Real.log (g (e 1)) with hσ
  have hlin : ∀ x : ℝ, Real.log (g (e x)) = x * σ := by
    intro x
    have hx := (h.toRealLinearMap hc).map_smul x (1 : ℝ)
    rw [AddMonoidHom.coe_toRealLinearMap, smul_eq_mul, smul_eq_mul, mul_one] at hx
    exact hx
  refine ⟨σ, fun u => ?_⟩
  have ht : 0 < ‖(u : 𝕂)‖ := norm_pos_iff.mpr u.ne_zero
  have hr : ((e (Real.log ‖(u : 𝕂)‖) : 𝕂ˣ) : 𝕂) = ((‖(u : 𝕂)‖ : ℝ) : 𝕂) := by
    rw [he_val, Real.exp_log ht]
  have hs : ‖((u * (e (Real.log ‖(u : 𝕂)‖))⁻¹ : 𝕂ˣ) : 𝕂)‖ = 1 := by
    rw [Units.val_mul, Units.val_inv_eq_inv_val, hr, norm_mul, norm_inv, RCLike.norm_ofReal,
      abs_of_pos ht, mul_inv_cancel₀ ht.ne']
  have hu : g u = g (u * (e (Real.log ‖(u : 𝕂)‖))⁻¹) * g (e (Real.log ‖(u : 𝕂)‖)) := by
    rw [← hmul, inv_mul_cancel_right]
  rw [hu, h1 _ hs, one_mul, ← Real.exp_log (hpos (e _)), hlin, Real.rpow_def_of_pos ht]

theorem exists_rpow_of_ringEquiv {E 𝕂 : Type*} [NormedField E] [RCLike 𝕂] [ProperSpace 𝕂]
    (φ : E ≃+* 𝕂) (hφ : ∀ x : E, ‖φ x‖ = ‖x‖)
    (g : Eˣ → ℝ) (hg : Continuous g) (hmul : ∀ a b, g (a * b) = g a * g b) (hpos : ∀ a, 0 < g a) :
    ∃ σ : ℝ, ∀ u : Eˣ, g u = ‖(u : E)‖ ^ σ := by
  have hφs : ∀ y : 𝕂, ‖φ.symm y‖ = ‖y‖ := fun y => by rw [← hφ, RingEquiv.apply_symm_apply]
  have hiso : Isometry (φ.symm : 𝕂 →+* E) := AddMonoidHomClass.isometry_of_norm _ hφs
  have hcont : Continuous (Units.map ((φ.symm : 𝕂 →+* E) : 𝕂 →* E)) :=
    Continuous.units_map _ hiso.continuous
  obtain ⟨σ, hσ⟩ := exists_rpow_rclike (g ∘ Units.map ((φ.symm : 𝕂 →+* E) : 𝕂 →* E)) (hg.comp hcont)
    (fun a b => by simp only [Function.comp_apply, map_mul, hmul]) (fun a => hpos _)
  refine ⟨σ, fun u => ?_⟩
  have hback : Units.map ((φ.symm : 𝕂 →+* E) : 𝕂 →* E) (Units.map ((φ : E →+* 𝕂) : E →* 𝕂) u) = u := by
    apply Units.ext
    simp
  have := hσ (Units.map ((φ : E →+* 𝕂) : E →* 𝕂) u)
  rw [Function.comp_apply, hback] at this
  rw [this]
  simp [hφ]

theorem exists_rpow_infinitePlace {K : Type*} [Field K] [NumberField K] (w : InfinitePlace K)
    (g : (w.Completion)ˣ → ℝ) (hg : Continuous g) (hmul : ∀ a b, g (a * b) = g a * g b)
    (hpos : ∀ a, 0 < g a) :
    ∃ σ : ℝ, ∀ u : (w.Completion)ˣ, g u = ‖(u : w.Completion)‖ ^ σ := by
  rcases InfinitePlace.isReal_or_isComplex w with hw | hw
  · refine exists_rpow_of_ringEquiv (𝕂 := ℝ) (InfinitePlace.Completion.ringEquivRealOfIsReal hw)
      (fun x => ?_) g hg hmul hpos
    rw [InfinitePlace.Completion.ringEquivRealOfIsReal_apply]
    exact (InfinitePlace.Completion.isometry_extensionEmbeddingOfIsReal hw).norm_map_of_map_zero
      (map_zero _) x
  · refine exists_rpow_of_ringEquiv (𝕂 := ℂ) (InfinitePlace.Completion.ringEquivComplexOfIsComplex hw)
      (fun x => ?_) g hg hmul hpos
    rw [InfinitePlace.Completion.ringEquivComplexOfIsComplex_apply]
    exact (InfinitePlace.Completion.isometry_extensionEmbedding w).norm_map_of_map_zero
      (map_zero _) x

end HurTb

open HurTb in
theorem solution
    (K : Type) [Field K] [NumberField K]
    (χ : (InfiniteAdeleRing K)ˣ →* ℂˣ) (hχ : Continuous fun y : (InfiniteAdeleRing K)ˣ => ((χ y : ℂˣ) : ℂ)) :
    ∃ σ : InfinitePlace K → ℝ, ∀ y : (InfiniteAdeleRing K)ˣ,
      ‖((χ y : ℂˣ) : ℂ)‖ = ∏ w : InfinitePlace K, ‖(y : InfiniteAdeleRing K) w‖ ^ σ w := by
  classical

  let P : (InfiniteAdeleRing K)ˣ ≃* ((w : InfinitePlace K) → (w.Completion)ˣ) := MulEquiv.piUnits
  let Φ : ((w : InfinitePlace K) → (w.Completion)ˣ) →* ℂˣ := χ.comp P.symm.toMonoidHom

  let ι : (w : InfinitePlace K) → (w.Completion)ˣ →* ((w : InfinitePlace K) → (w.Completion)ˣ) :=
    fun w => MonoidHom.mulSingle (fun w : InfinitePlace K => (w.Completion)ˣ) w
  let g : (w : InfinitePlace K) → (w.Completion)ˣ → ℝ := fun w u => ‖((Φ (ι w u) : ℂˣ) : ℂ)‖
  have hPsymm_cont : Continuous (fun f : (w : InfinitePlace K) → (w.Completion)ˣ => P.symm f) := by
    refine Units.continuous_iff.mpr ⟨?_, ?_⟩
    · apply continuous_pi
      intro w
      exact Units.continuous_val.comp (continuous_apply w)
    · apply continuous_pi
      intro w
      exact Units.continuous_coe_inv.comp (continuous_apply w)
  have hg_cont : ∀ w, Continuous (g w) := by
    intro w
    refine continuous_norm.comp (hχ.comp (hPsymm_cont.comp ?_))
    exact continuous_mulSingle (A := fun v : InfinitePlace K => (v.Completion)ˣ) w
  have hg_mul : ∀ w a b, g w (a * b) = g w a * g w b := by
    intro w a b
    simp only [g, map_mul, Units.val_mul, norm_mul]
  have hg_pos : ∀ w a, 0 < g w a := fun w a => norm_pos_iff.mpr (Φ (ι w a)).ne_zero
  choose σ hσ using fun w => exists_rpow_infinitePlace w (g w) (hg_cont w) (hg_mul w) (hg_pos w)
  refine ⟨σ, fun y => ?_⟩

  have hy : y = P.symm (∏ w : InfinitePlace K, ι w (P y w)) := by
    rw [show (∏ w : InfinitePlace K, ι w (P y w)) = P y from Finset.univ_prod_mulSingle (P y)]
    exact (P.symm_apply_apply y).symm
  have hχy : χ y = ∏ w : InfinitePlace K, Φ (ι w (P y w)) := by
    conv_lhs => rw [hy]
    rw [← map_prod]
    rfl
  rw [hχy, Units.coe_prod, norm_prod]
  refine Finset.prod_congr rfl (fun w _ => ?_)
  rw [show ‖((Φ (ι w (P y w)) : ℂˣ) : ℂ)‖ = g w (P y w) from rfl, hσ w]
  rfl

end S_NumberField_InfiniteAdeleRing_exists_norm_apply_units_eq_prod_norm_rpow_of_continuous
end P2MW

-- merged from Theorems/Thm_NumberField_InfiniteAdeleRing_exists_norm_apply_units_eq_prod_norm_rpow_of_continuous.lean
section
set_option autoImplicit false

open NumberField

theorem NumberField.InfiniteAdeleRing.exists_norm_apply_units_eq_prod_norm_rpow_of_continuous
    (K : Type) [Field K] [NumberField K]
    (χ : (InfiniteAdeleRing K)ˣ →* ℂˣ) (hχ : Continuous fun y : (InfiniteAdeleRing K)ˣ => ((χ y : ℂˣ) : ℂ)) :
    ∃ σ : InfinitePlace K → ℝ, ∀ y : (InfiniteAdeleRing K)ˣ,
      ‖((χ y : ℂˣ) : ℂ)‖ = ∏ w : InfinitePlace K, ‖(y : InfiniteAdeleRing K) w‖ ^ σ w := by p2m_exact_reverting @_root_.P2MW.S_NumberField_InfiniteAdeleRing_exists_norm_apply_units_eq_prod_norm_rpow_of_continuous.solution

end
