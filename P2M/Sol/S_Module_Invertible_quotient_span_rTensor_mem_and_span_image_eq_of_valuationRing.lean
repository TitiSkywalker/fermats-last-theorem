import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.Analysis.Normed.Field.Dense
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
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
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_Invertible_quotient_span_rTensor_mem_and_span_image_eq_of_valuationRing

set_option autoImplicit false

open TensorProduct

universe u v w

theorem VAAux.span_pair_eq_span_singleton (V : Type v) [CommRing V] [IsDomain V] [ValuationRing V]
    (L : Type v) [Field L] [Algebra V L] [IsFractionRing V L] (a g : L) :
    ∃ h : L, Submodule.span V {a, g} = Submodule.span V {h} := by
  classical
  obtain ⟨x, d, hd, hx⟩ := IsFractionRing.div_surjective (A := V) a
  obtain ⟨y, d', hd', hy⟩ := IsFractionRing.div_surjective (A := V) g
  have hd0 : algebraMap V L d ≠ 0 := IsLocalization.to_map_ne_zero_of_mem_nonZeroDivisors L le_rfl hd
  have hd'0 : algebraMap V L d' ≠ 0 := IsLocalization.to_map_ne_zero_of_mem_nonZeroDivisors L le_rfl hd'

  rcases ValuationRing.dvd_total (x * d') (y * d) with ⟨c, hc⟩ | ⟨c, hc⟩
  ·
    refine ⟨a, ?_⟩
    have hg : g = c • a := by
      rw [← hx, ← hy, Algebra.smul_def]
      field_simp
      have := congrArg (algebraMap V L) hc
      simp only [map_mul] at this
      linear_combination this
    rw [hg]
    apply le_antisymm
    · rw [Submodule.span_le]
      rintro z (rfl | rfl)
      · exact Submodule.subset_span rfl
      · exact Submodule.smul_mem _ _ (Submodule.subset_span rfl)
    · exact Submodule.span_mono (Set.singleton_subset_iff.mpr (Set.mem_insert _ _))
  · refine ⟨g, ?_⟩
    have ha : a = c • g := by
      rw [← hx, ← hy, Algebra.smul_def]
      field_simp
      have := congrArg (algebraMap V L) hc
      simp only [map_mul] at this
      linear_combination this
    rw [ha]
    apply le_antisymm
    · rw [Submodule.span_le]
      rintro z (rfl | rfl)
      · exact Submodule.smul_mem _ _ (Submodule.subset_span rfl)
      · exact Submodule.subset_span rfl
    · exact Submodule.span_mono (Set.singleton_subset_iff.mpr (Set.mem_insert_of_mem _ rfl))

theorem VAAux.exists_span_eq_span_singleton (V : Type v) [CommRing V] [IsDomain V] [ValuationRing V]
    (L : Type v) [Field L] [Algebra V L] [IsFractionRing V L] (s : Finset L) :
    ∃ g : L, Submodule.span V (s : Set L) = Submodule.span V {g} := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | insert a s ha ih =>
    obtain ⟨g, hg⟩ := ih
    obtain ⟨h, hh⟩ := VAAux.span_pair_eq_span_singleton V L a g
    refine ⟨h, ?_⟩
    rw [Finset.coe_insert, Submodule.span_insert, hg, ← Submodule.span_insert, hh]

set_option maxHeartbeats 3200000 in
set_option synthInstance.maxHeartbeats 800000 in
theorem solution
    {𝒪 : Type u} [CommRing 𝒪]
    (V : Type v) [CommRing V] [IsDomain V] [ValuationRing V] [Algebra 𝒪 V]
    (L : Type v) [Field L] [Algebra 𝒪 L] [Algebra V L] [IsScalarTower 𝒪 V L] [IsFractionRing V L]
    (M : Type w) [AddCommGroup M] [Module 𝒪 M] [Module.Finite 𝒪 M]
    (N : Submodule L (L ⊗[𝒪] M)) (hN : Module.Invertible L ((L ⊗[𝒪] M) ⧸ N)) :
    Module.Invertible V ((V ⊗[𝒪] M) ⧸ Submodule.span V
        {x : V ⊗[𝒪] M | LinearMap.rTensor M (IsScalarTower.toAlgHom 𝒪 V L).toLinearMap x ∈ N}) ∧
      Submodule.span L (LinearMap.rTensor M (IsScalarTower.toAlgHom 𝒪 V L).toLinearMap ''
        (Submodule.span V {x : V ⊗[𝒪] M | LinearMap.rTensor M (IsScalarTower.toAlgHom 𝒪 V L).toLinearMap x ∈ N} :
          Set (V ⊗[𝒪] M))) = N := by
  classical

  set φ : V ⊗[𝒪] M →ₗ[𝒪] L ⊗[𝒪] M := LinearMap.rTensor M (IsScalarTower.toAlgHom 𝒪 V L).toLinearMap with hφ
  set S : Set (V ⊗[𝒪] M) := {x : V ⊗[𝒪] M | φ x ∈ N} with hS

  let e : L ⊗[V] (V ⊗[𝒪] M) ≃ₗ[L] L ⊗[𝒪] M := TensorProduct.AlgebraTensorModule.cancelBaseChange 𝒪 V L L M
  let ι : V ⊗[𝒪] M →ₗ[V] L ⊗[V] (V ⊗[𝒪] M) := TensorProduct.mk V L (V ⊗[𝒪] M) 1
  let φV : V ⊗[𝒪] M →ₗ[V] L ⊗[𝒪] M := (e.restrictScalars V).toLinearMap ∘ₗ ι
  have hφV : ∀ x, φV x = φ x := by
    intro x
    show e (1 ⊗ₜ[V] x) = φ x
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul a m =>
      rw [TensorProduct.AlgebraTensorModule.cancelBaseChange_tmul, hφ, LinearMap.rTensor_tmul]
      simp [Algebra.smul_def]
    | add x y hx hy => rw [TensorProduct.tmul_add, map_add, hx, hy, map_add]

  let N₀ : Submodule V (V ⊗[𝒪] M) := (N.restrictScalars V).comap φV
  have hN₀S : (N₀ : Set (V ⊗[𝒪] M)) = S := by
    ext x; simp [N₀, hS, hφV]
  have hspanS : Submodule.span V S = N₀ := by
    rw [← hN₀S, Submodule.span_eq]
  rw [hspanS]

  haveI : IsLocalizedModule (nonZeroDivisors V) ι := inferInstance
  constructor
  ·
    haveI : Module.Free L ((L ⊗[𝒪] M) ⧸ N) := Module.Free.of_divisionRing L _
    have hfr : Module.finrank L ((L ⊗[𝒪] M) ⧸ N) = 1 := Module.Invertible.finrank_eq_one L _
    haveI : Module.Finite L ((L ⊗[𝒪] M) ⧸ N) := Module.finite_of_finrank_pos (by rw [hfr]; exact one_pos)
    let eQ : ((L ⊗[𝒪] M) ⧸ N) ≃ₗ[L] L := LinearEquiv.ofFinrankEq _ _ (by rw [hfr, Module.finrank_self])

    let ψ : V ⊗[𝒪] M →ₗ[V] L := (eQ.restrictScalars V).toLinearMap ∘ₗ ((N.mkQ).restrictScalars V ∘ₗ φV)
    have hψ : ∀ x, ψ x = eQ (N.mkQ (φV x)) := fun _ => rfl
    have hkerψ : LinearMap.ker ψ = N₀ := by
      ext x
      rw [LinearMap.mem_ker, hψ, map_eq_zero_iff _ eQ.injective, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
      rfl
    let I : Submodule V L := LinearMap.range ψ
    have eI : ((V ⊗[𝒪] M) ⧸ N₀) ≃ₗ[V] ↥I := (Submodule.quotEquivOfEq _ _ hkerψ.symm).trans ψ.quotKerEquivRange

    haveI : Module.Finite V (V ⊗[𝒪] M) := inferInstance
    have hIfg : I.FG := Module.Finite.iff_fg.mp inferInstance
    obtain ⟨t, ht⟩ := hIfg
    obtain ⟨g, hg⟩ := VAAux.exists_span_eq_span_singleton V L t
    have hIg : I = Submodule.span V {g} := by rw [← ht, hg]

    have hg0 : g ≠ 0 := by
      intro hg0
      have hI0 : I = ⊥ := by rw [hIg, hg0, Submodule.span_singleton_eq_bot]
      have hφN : ∀ p : V ⊗[𝒪] M, φ p ∈ N := by
        intro p
        have : ψ p ∈ I := LinearMap.mem_range_self ψ p
        rw [hI0, Submodule.mem_bot, hψ, map_eq_zero_iff _ eQ.injective, Submodule.mkQ_apply,
          Submodule.Quotient.mk_eq_zero, hφV] at this
        exact this
      have hNtop : N = ⊤ := by
        rw [eq_top_iff]
        intro n _
        obtain ⟨⟨p, s⟩, hps⟩ := IsLocalizedModule.surj (nonZeroDivisors V) ι (e.symm n)
        have hs0 : (algebraMap V L s) ≠ 0 :=
          IsLocalization.to_map_ne_zero_of_mem_nonZeroDivisors L le_rfl s.2
        have h1 : algebraMap V L s • n = φ p := by
          have := congrArg e hps
          simp only [Submonoid.smul_def] at this
          rw [← algebraMap_smul (A := L), map_smul, LinearEquiv.apply_symm_apply] at this
          rw [← hφV]; exact this
        have : n = (algebraMap V L s)⁻¹ • φ p := by rw [← h1, smul_smul, inv_mul_cancel₀ hs0, one_smul]
        rw [this]; exact N.smul_mem _ (hφN p)
      haveI : Subsingleton ((L ⊗[𝒪] M) ⧸ N) := Submodule.Quotient.subsingleton_iff.mpr hNtop
      have := Module.finrank_zero_of_subsingleton (R := L) (M := (L ⊗[𝒪] M) ⧸ N)
      rw [hfr] at this
      exact one_ne_zero this

    have eIV : ↥I ≃ₗ[V] V := (LinearEquiv.ofEq _ _ hIg).trans (LinearEquiv.toSpanNonzeroSingleton V L g hg0).symm
    exact Module.Invertible.congr (eI.trans eIV).symm
  ·
    apply le_antisymm
    · rw [Submodule.span_le]
      rintro _ ⟨x, hx, rfl⟩
      have : φV x ∈ N := hx
      rwa [hφV] at this
    · intro n hn
      obtain ⟨⟨p, s⟩, hps⟩ := IsLocalizedModule.surj (nonZeroDivisors V) ι (e.symm n)

      have hs0 : (algebraMap V L s) ≠ 0 :=
        IsLocalization.to_map_ne_zero_of_mem_nonZeroDivisors L le_rfl s.2
      have h1 : algebraMap V L s • n = φ p := by
        have := congrArg e hps
        simp only [Submonoid.smul_def] at this
        rw [← algebraMap_smul (A := L), map_smul, LinearEquiv.apply_symm_apply] at this
        rw [← hφV]; exact this
      have hpS : p ∈ N₀ := by
        show φV p ∈ N
        rw [hφV, ← h1]; exact N.smul_mem _ hn
      have : n = (algebraMap V L s)⁻¹ • φ p := by rw [← h1, smul_smul, inv_mul_cancel₀ hs0, one_smul]
      rw [this]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨p, hpS, rfl⟩)

end S_Module_Invertible_quotient_span_rTensor_mem_and_span_image_eq_of_valuationRing
end P2MW

-- merged from Theorems/Thm_Module_Invertible_quotient_span_rTensor_mem_and_span_image_eq_of_valuationRing.lean
section
set_option autoImplicit false

universe u v w

open scoped TensorProduct

theorem Module.Invertible.quotient_span_rTensor_mem_and_span_image_eq_of_valuationRing
    {𝒪 : Type u} [CommRing 𝒪]
    (V : Type v) [CommRing V] [IsDomain V] [ValuationRing V] [Algebra 𝒪 V]
    (L : Type v) [Field L] [Algebra 𝒪 L] [Algebra V L] [IsScalarTower 𝒪 V L] [IsFractionRing V L]
    (M : Type w) [AddCommGroup M] [Module 𝒪 M] [Module.Finite 𝒪 M]
    (N : Submodule L (L ⊗[𝒪] M)) (hN : Module.Invertible L ((L ⊗[𝒪] M) ⧸ N)) :
    Module.Invertible V ((V ⊗[𝒪] M) ⧸ Submodule.span V
        {x : V ⊗[𝒪] M | LinearMap.rTensor M (IsScalarTower.toAlgHom 𝒪 V L).toLinearMap x ∈ N}) ∧
      Submodule.span L (LinearMap.rTensor M (IsScalarTower.toAlgHom 𝒪 V L).toLinearMap ''
        (Submodule.span V {x : V ⊗[𝒪] M | LinearMap.rTensor M (IsScalarTower.toAlgHom 𝒪 V L).toLinearMap x ∈ N} :
          Set (V ⊗[𝒪] M))) = N := by p2m_exact_reverting @_root_.P2MW.S_Module_Invertible_quotient_span_rTensor_mem_and_span_image_eq_of_valuationRing.solution

end
