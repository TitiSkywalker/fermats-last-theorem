import Mathlib.Algebra.LieRinehartAlgebra.Defs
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
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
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

namespace P2MW.S_Module_Flat_finite_free_finrank_quotient_tensorProduct_of_map_maximalIdeal_eq

set_option autoImplicit false
set_option maxHeartbeats 3200000

open IsLocalRing TensorProduct

theorem solution
    (V : Type) [CommRing V] [IsLocalRing V] [IsNoetherianRing V]
    (D : Type) [CommRing D] [IsLocalRing D] [Algebra V D] [IsLocalHom (algebraMap V D)] [Module.Flat V D]
    (hVD : (maximalIdeal V).map (algebraMap V D) = maximalIdeal D)
    [Module.Finite (ResidueField V) (ResidueField D)]
    (m : ℕ) (hm : 0 < m) :
    Module.Finite (V ⧸ maximalIdeal V ^ m) ((V ⧸ maximalIdeal V ^ m) ⊗[V] D) ∧ Module.Free (V ⧸ maximalIdeal V ^ m) ((V ⧸ maximalIdeal V ^ m) ⊗[V] D) ∧
      Module.finrank (V ⧸ maximalIdeal V ^ m) ((V ⧸ maximalIdeal V ^ m) ⊗[V] D) = Module.finrank (ResidueField V) (ResidueField D) := by
  classical
  have hItop : maximalIdeal V ^ m ≠ ⊤ := by
    intro h
    have : maximalIdeal V ^ m ≤ maximalIdeal V := Ideal.pow_le_self (Nat.pos_iff_ne_zero.mp hm)
    rw [h, top_le_iff] at this
    exact (maximalIdeal.isMaximal V).ne_top this
  haveI : Nontrivial (V ⧸ maximalIdeal V ^ m) := Ideal.Quotient.nontrivial_iff.mpr hItop
  haveI : IsLocalRing (V ⧸ maximalIdeal V ^ m) := IsLocalRing.of_surjective' (Ideal.Quotient.mk _) Ideal.Quotient.mk_surjective

  have hfinV : Module.Finite V ((V ⧸ maximalIdeal V ^ m) ⊗[V] D) := by

    set I : Ideal V := maximalIdeal V with hI

    haveI : Module.Finite V (ResidueField V) := Module.Finite.of_surjective (Algebra.linearMap V (ResidueField V))
      (by intro y; obtain ⟨v, rfl⟩ := IsLocalRing.residue_surjective y; exact ⟨v, rfl⟩)
    haveI : Module.Finite V (ResidueField D) := Module.Finite.trans (ResidueField V) (ResidueField D)
    have hID : (I • ⊤ : Submodule V D) = (maximalIdeal D).restrictScalars V := by
      rw [hI, Ideal.smul_top_eq_map, hVD]

    let ρ : D →ₗ[V] ResidueField D := (Algebra.linearMap D (ResidueField D)).restrictScalars V
    have hρsurj : Function.Surjective ρ := fun y => by obtain ⟨d, rfl⟩ := IsLocalRing.residue_surjective y; exact ⟨d, rfl⟩
    have hρker : LinearMap.ker ρ = (I • ⊤ : Submodule V D) := by
      rw [hID]; ext d
      simp only [LinearMap.mem_ker, Submodule.restrictScalars_mem]
      exact IsLocalRing.residue_eq_zero_iff d
    obtain ⟨S₀, hS₀fg, hS₀⟩ : ∃ S₀ : Submodule V D, S₀.FG ∧ S₀ ⊔ (I • ⊤ : Submodule V D) = ⊤ := by
      obtain ⟨t, ht⟩ := Module.finite_def.mp (inferInstance : Module.Finite V (ResidueField D))

      have hlift : ∀ y : ResidueField D, ∃ d : D, ρ d = y := hρsurj
      choose ℓ hℓ using hlift
      refine ⟨Submodule.span V (Finset.image ℓ t : Set D), ⟨_, rfl⟩, ?_⟩
      rw [eq_top_iff]
      intro d _
      have hd : ρ d ∈ Submodule.span V (t : Set (ResidueField D)) := by rw [ht]; exact Submodule.mem_top
      have : Submodule.span V (t : Set (ResidueField D)) = Submodule.map ρ (Submodule.span V (Finset.image ℓ t : Set D)) := by
        rw [Submodule.map_span]; congr 1; ext y; simp only [Finset.coe_image, Set.mem_image, Finset.mem_coe]
        constructor
        · intro hy; exact ⟨ℓ y, ⟨y, hy, rfl⟩, hℓ y⟩
        · rintro ⟨d', ⟨y', hy', rfl⟩, rfl⟩; rw [hℓ]; exact hy'
      rw [this, Submodule.mem_map] at hd
      obtain ⟨d₀, hd₀, hdd⟩ := hd
      have hdiff : d - d₀ ∈ (I • ⊤ : Submodule V D) := by rw [← hρker, LinearMap.mem_ker, map_sub, hdd, sub_self]
      have : d = d₀ + (d - d₀) := by abel
      rw [this]
      exact Submodule.add_mem_sup hd₀ hdiff

    have hSk : ∀ k : ℕ, S₀ ⊔ (I ^ k • ⊤ : Submodule V D) = ⊤ := by
      intro k
      induction k with
      | zero => rw [pow_zero, Ideal.one_eq_top, Submodule.top_smul]; exact sup_top_eq _
      | succ k ih =>
        have h1 : (I ^ k • ⊤ : Submodule V D) ≤ S₀ ⊔ (I ^ (k + 1) • ⊤ : Submodule V D) := by
          conv_lhs => rw [← hS₀]
          rw [Submodule.smul_sup, ← Submodule.mul_smul, ← pow_succ]
          exact sup_le_sup_right Submodule.smul_le_right _
        refine eq_top_iff.mpr ?_
        calc (⊤ : Submodule V D) = S₀ ⊔ (I ^ k • ⊤ : Submodule V D) := ih.symm
          _ ≤ S₀ ⊔ (I ^ (k + 1) • ⊤ : Submodule V D) := sup_le le_sup_left h1

    have hfq : Module.Finite V (D ⧸ (I ^ m • ⊤ : Submodule V D)) := by
      rw [Module.finite_def]
      have : (⊤ : Submodule V (D ⧸ (I ^ m • ⊤ : Submodule V D))) = Submodule.map (I ^ m • ⊤ : Submodule V D).mkQ S₀ := by
        have htop : Submodule.map (I ^ m • ⊤ : Submodule V D).mkQ ⊤ = ⊤ := by
          rw [Submodule.map_top, Submodule.range_mkQ]
        have h := congrArg (Submodule.map (I ^ m • ⊤ : Submodule V D).mkQ) (hSk m)
        rw [Submodule.map_sup, Submodule.mkQ_map_self, sup_bot_eq, htop] at h
        exact h.symm
      rw [this]; exact hS₀fg.map _
    exact Module.Finite.equiv (TensorProduct.quotTensorEquivQuotSMul D (I ^ m)).symm
  haveI : Module.Finite (V ⧸ maximalIdeal V ^ m) ((V ⧸ maximalIdeal V ^ m) ⊗[V] D) := Module.Finite.of_restrictScalars_finite V (V ⧸ maximalIdeal V ^ m) ((V ⧸ maximalIdeal V ^ m) ⊗[V] D)

  haveI : Module.Free (V ⧸ maximalIdeal V ^ m) ((V ⧸ maximalIdeal V ^ m) ⊗[V] D) := Module.free_of_flat_of_isLocalRing
  refine ⟨inferInstance, inferInstance, ?_⟩

  have hle : maximalIdeal V ^ m ≤ maximalIdeal V := Ideal.pow_le_self (Nat.pos_iff_ne_zero.mp hm)
  letI algK : Algebra (V ⧸ maximalIdeal V ^ m) (ResidueField V) := (Ideal.Quotient.factor hle).toAlgebra
  haveI : IsScalarTower V (V ⧸ maximalIdeal V ^ m) (ResidueField V) := IsScalarTower.of_algebraMap_eq (fun v => rfl)

  have hb1 : Module.finrank (ResidueField V) ((ResidueField V) ⊗[(V ⧸ maximalIdeal V ^ m)] ((V ⧸ maximalIdeal V ^ m) ⊗[V] D)) = Module.finrank (V ⧸ maximalIdeal V ^ m) ((V ⧸ maximalIdeal V ^ m) ⊗[V] D) := by
    rw [Module.finrank_tensorProduct, Module.finrank_self, one_mul]

  let e2 : ((ResidueField V) ⊗[(V ⧸ maximalIdeal V ^ m)] ((V ⧸ maximalIdeal V ^ m) ⊗[V] D)) ≃ₗ[(ResidueField V)] ((ResidueField V) ⊗[V] D) :=
    TensorProduct.AlgebraTensorModule.cancelBaseChange V (V ⧸ maximalIdeal V ^ m) (ResidueField V) (ResidueField V) D

  let φ : ((ResidueField V) ⊗[V] D) →ₐ[(ResidueField V)] (ResidueField D) :=
    Algebra.TensorProduct.lift (Algebra.ofId (ResidueField V) (ResidueField D)) (IsScalarTower.toAlgHom V D (ResidueField D)) (fun x y => Commute.all _ _)
  have hφsurj : Function.Surjective φ := by
    intro y
    obtain ⟨d, rfl⟩ := IsLocalRing.residue_surjective y
    refine ⟨(1 : (ResidueField V)) ⊗ₜ[V] d, ?_⟩
    show φ ((1 : (ResidueField V)) ⊗ₜ[V] d) = residue D d
    rw [Algebra.TensorProduct.lift_tmul]
    simp
  have hker : (maximalIdeal D) ≤ RingHom.ker ((Algebra.TensorProduct.includeRight : D →ₐ[V] (ResidueField V) ⊗[V] D).toRingHom) := by
    rw [← hVD, Ideal.map_le_iff_le_comap]
    intro v hv
    show ((1 : (ResidueField V)) ⊗ₜ[V] (algebraMap V D v) : (ResidueField V) ⊗[V] D) = 0
    rw [Algebra.algebraMap_eq_smul_one, TensorProduct.tmul_smul, TensorProduct.smul_tmul', Algebra.smul_def, mul_one]
    rw [show algebraMap V (ResidueField V) v = 0 from (IsLocalRing.residue_eq_zero_iff v).mpr hv, TensorProduct.zero_tmul]
  let ψ : (ResidueField D) →+* ((ResidueField V) ⊗[V] D) := Ideal.Quotient.lift (maximalIdeal D)
    ((Algebra.TensorProduct.includeRight : D →ₐ[V] (ResidueField V) ⊗[V] D).toRingHom) (fun a ha => hker ha)
  have hψφ : ∀ z, ψ (φ z) = z := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy]
    | tmul k d =>
      obtain ⟨v, rfl⟩ := IsLocalRing.residue_surjective k
      rw [Algebra.TensorProduct.lift_tmul]
      show ψ ((Algebra.ofId (ResidueField V) (ResidueField D)) (residue V v) * residue D d) = residue V v ⊗ₜ[V] d
      have h1 : (Algebra.ofId (ResidueField V) (ResidueField D)) (residue V v) * residue D d = residue D (algebraMap V D v * d) := by
        rw [map_mul]; congr 1
      rw [h1]
      show (Ideal.Quotient.lift (maximalIdeal D) _ _) (Ideal.Quotient.mk (maximalIdeal D) (algebraMap V D v * d)) = _
      rw [Ideal.Quotient.lift_mk]
      show ((1 : (ResidueField V)) ⊗ₜ[V] (algebraMap V D v * d) : (ResidueField V) ⊗[V] D) = residue V v ⊗ₜ[V] d
      rw [← Algebra.smul_def, TensorProduct.tmul_smul, TensorProduct.smul_tmul', Algebra.smul_def, mul_one]
      rfl
  have hφinj : Function.Injective φ := fun a b h => by rw [← hψφ a, ← hψφ b, h]
  let e3 : ((ResidueField V) ⊗[V] D) ≃ₗ[(ResidueField V)] (ResidueField D) := LinearEquiv.ofBijective φ.toLinearMap ⟨hφinj, hφsurj⟩
  rw [← hb1, LinearEquiv.finrank_eq (e2.trans e3)]

end S_Module_Flat_finite_free_finrank_quotient_tensorProduct_of_map_maximalIdeal_eq
end P2MW

-- merged from Theorems/Thm_Module_Flat_finite_free_finrank_quotient_tensorProduct_of_map_maximalIdeal_eq.lean
section
set_option autoImplicit false

open IsLocalRing TensorProduct

theorem Module.Flat.finite_free_finrank_quotient_tensorProduct_of_map_maximalIdeal_eq
    (V : Type) [CommRing V] [IsLocalRing V] [IsNoetherianRing V]
    (D : Type) [CommRing D] [IsLocalRing D] [Algebra V D] [IsLocalHom (algebraMap V D)] [Module.Flat V D]
    (hVD : (maximalIdeal V).map (algebraMap V D) = maximalIdeal D)
    [Module.Finite (ResidueField V) (ResidueField D)]
    (m : ℕ) (hm : 0 < m) :
    Module.Finite (V ⧸ maximalIdeal V ^ m) ((V ⧸ maximalIdeal V ^ m) ⊗[V] D) ∧ Module.Free (V ⧸ maximalIdeal V ^ m) ((V ⧸ maximalIdeal V ^ m) ⊗[V] D) ∧
      Module.finrank (V ⧸ maximalIdeal V ^ m) ((V ⧸ maximalIdeal V ^ m) ⊗[V] D) = Module.finrank (ResidueField V) (ResidueField D) := by p2m_exact_reverting @_root_.P2MW.S_Module_Flat_finite_free_finrank_quotient_tensorProduct_of_map_maximalIdeal_eq.solution

end
