import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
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
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsGalois_of_bijective_tensorProduct_lift

set_option autoImplicit false

open scoped TensorProduct

theorem solution
    {K₁ K E F : Type*} [Field K₁] [Field K] [Field E] [Field F]
    [Algebra K₁ K] [FiniteDimensional K₁ K] [IsGalois K₁ K]
    [Algebra K₁ E] [Algebra E F] [Algebra K F] [Algebra K₁ F]
    [IsScalarTower K₁ E F] [IsScalarTower K₁ K F]
    (h : Function.Bijective
      (Algebra.TensorProduct.lift (Algebra.ofId E F) (IsScalarTower.toAlgHom K₁ K F)
        (fun _ _ => Commute.all _ _) : E ⊗[K₁] K →ₐ[E] F)) :
    FiniteDimensional E F ∧ IsGalois E F ∧
      Nonempty ((F ≃ₐ[E] F) ≃* (K ≃ₐ[K₁] K)) ∧
      Module.finrank E F = Module.finrank K₁ K := by
  classical
  set L : E ⊗[K₁] K →ₐ[E] F := Algebra.TensorProduct.lift (Algebra.ofId E F)
    (IsScalarTower.toAlgHom K₁ K F) (fun _ _ => Commute.all _ _) with hLdef

  let eL : (E ⊗[K₁] K) ≃ₗ[E] F := LinearEquiv.ofBijective L.toLinearMap h
  haveI hfin : FiniteDimensional E F := Module.Finite.of_surjective eL.toLinearMap eL.surjective
  have hrank : Module.finrank E F = Module.finrank K₁ K := by
    rw [← eL.finrank_eq, Module.finrank_baseChange]

  let gE : E →ₐ[K₁] F := IsScalarTower.toAlgHom K₁ E F
  let gK : K →ₐ[K₁] F := IsScalarTower.toAlgHom K₁ K F
  let Ef : IntermediateField K₁ F := IntermediateField.map gE ⊤
  let Kf : IntermediateField K₁ F := IntermediateField.map gK ⊤
  let eK : K ≃ₐ[K₁] Kf := IntermediateField.topEquiv.symm.trans (IntermediateField.equivMap ⊤ gK)
  let eE : E ≃ₐ[K₁] Ef := IntermediateField.topEquiv.symm.trans (IntermediateField.equivMap ⊤ gE)
  haveI : IsGalois K₁ Kf := IsGalois.of_algEquiv eK
  haveI : FiniteDimensional K₁ Kf := LinearEquiv.finiteDimensional eK.toLinearEquiv
  have hmemE : ∀ e : E, algebraMap E F e ∈ Ef := fun e =>
    (IntermediateField.mem_map ⊤).mpr ⟨e, IntermediateField.mem_top, rfl⟩
  have hmemK : ∀ k : K, algebraMap K F k ∈ Kf := fun k =>
    (IntermediateField.mem_map ⊤).mpr ⟨k, IntermediateField.mem_top, rfl⟩
  have hsup : Kf ⊔ Ef = ⊤ := by
    rw [eq_top_iff]
    intro x _
    obtain ⟨t, rfl⟩ := h.2 x
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul e k =>
        rw [Algebra.TensorProduct.lift_tmul]
        refine mul_mem ?_ ?_
        · exact (le_sup_right : Ef ≤ Kf ⊔ Ef) (hmemE e)
        · exact (le_sup_left : Kf ≤ Kf ⊔ Ef) (hmemK k)
    | add a b ha hb =>
        rw [map_add]
        exact add_mem (ha trivial) (hb trivial)
  haveI hGal' : IsGalois Ef F := IsGalois.sup_right Kf Ef hsup
  have hcomm : (algebraMap E F).comp (eE.symm : ↥Ef ≃+* E).toRingHom =
      ((RingEquiv.refl F : F ≃+* F) : F →+* F).comp (algebraMap (↥Ef) F) := by
    ext x
    obtain ⟨y, rfl⟩ := eE.surjective x
    simp only [RingHom.coe_comp, Function.comp_apply, RingEquiv.toRingHom_eq_coe, RingEquiv.coe_toRingHom,
      AlgEquiv.coe_ringEquiv, AlgEquiv.symm_apply_apply, RingEquiv.refl_apply]
    show algebraMap E F y = ((IntermediateField.topEquiv.symm.trans (IntermediateField.equivMap ⊤ gE)) y : F)
    rw [AlgEquiv.trans_apply, IntermediateField.coe_equivMap_apply, IntermediateField.topEquiv_symm_apply_coe]
    rfl
  have hGal : IsGalois E F :=
    IsGalois.of_equiv_equiv (F := ↥Ef) (E := F) (f := (eE.symm : ↥Ef ≃+* E)) (g := RingEquiv.refl F) hcomm

  haveI : Normal K₁ K := inferInstance
  let ψ : (F ≃ₐ[E] F) →* (K ≃ₐ[K₁] K) := IntermediateField.restrictRestrictAlgEquivMapHom K₁ K E F
  have hψ : ∀ (σ : F ≃ₐ[E] F) (x : K), algebraMap K F (ψ σ x) = σ (algebraMap K F x) := by
    intro σ x
    exact AlgEquiv.restrictNormal_commutes (MulSemiringAction.toAlgAut (F ≃ₐ[E] F) K₁ F σ) K x
  have hinj : Function.Injective ψ := by
    rw [injective_iff_map_eq_one]
    intro σ hσ

    have key : (σ : F →ₐ[E] F).comp L = (AlgHom.id E F).comp L := by
      apply Algebra.TensorProduct.ext
      · exact AlgHom.ext fun e => by
          simp [hLdef, Algebra.TensorProduct.lift_tmul, Algebra.ofId_apply]
      · ext k
        have := hψ σ k
        rw [hσ] at this
        simp only [AlgHom.coe_comp, AlgHom.coe_restrictScalars', Function.comp_apply,
          Algebra.TensorProduct.includeRight_apply, AlgHom.coe_coe, AlgHom.id_comp]
        rw [hLdef, Algebra.TensorProduct.lift_tmul]
        simpa using this.symm
    apply AlgEquiv.ext
    intro y
    obtain ⟨t, rfl⟩ := h.2 y
    have := congrArg (fun φ => φ t) key
    simpa using this
  have hcard : Nat.card (K ≃ₐ[K₁] K) ≤ Nat.card (F ≃ₐ[E] F) := by
    rw [IsGalois.card_aut_eq_finrank, IsGalois.card_aut_eq_finrank, hrank]
  have hbij : Function.Bijective ψ := hinj.bijective_of_nat_card_le hcard
  exact ⟨hfin, hGal, ⟨MulEquiv.ofBijective ψ hbij⟩, hrank⟩

end S_IsGalois_of_bijective_tensorProduct_lift
end P2MW

-- merged from Theorems/Thm_IsGalois_of_bijective_tensorProduct_lift.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem IsGalois.of_bijective_tensorProduct_lift
    {K₁ K E F : Type*} [Field K₁] [Field K] [Field E] [Field F]
    [Algebra K₁ K] [FiniteDimensional K₁ K] [IsGalois K₁ K]
    [Algebra K₁ E] [Algebra E F] [Algebra K F] [Algebra K₁ F]
    [IsScalarTower K₁ E F] [IsScalarTower K₁ K F]
    (h : Function.Bijective
      (Algebra.TensorProduct.lift (Algebra.ofId E F) (IsScalarTower.toAlgHom K₁ K F)
        (fun _ _ => Commute.all _ _) : E ⊗[K₁] K →ₐ[E] F)) :
    FiniteDimensional E F ∧ IsGalois E F ∧
      Nonempty ((F ≃ₐ[E] F) ≃* (K ≃ₐ[K₁] K)) ∧
      Module.finrank E F = Module.finrank K₁ K := by p2m_exact_reverting @_root_.P2MW.S_IsGalois_of_bijective_tensorProduct_lift.solution

end
