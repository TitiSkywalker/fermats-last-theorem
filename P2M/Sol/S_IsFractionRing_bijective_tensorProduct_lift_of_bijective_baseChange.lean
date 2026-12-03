import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.DedekindDomain.Instances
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
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.RingTheory.DedekindDomain.PID
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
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
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsFractionRing_bijective_tensorProduct_lift_of_bijective_baseChange

set_option autoImplicit false
set_option maxHeartbeats 800000

open scoped TensorProduct

namespace FracBC

theorem isLocalization_algebraMapSubmonoid_nonZeroDivisors
    (A B L : Type*) [CommRing A] [IsDomain A] [CommRing B] [IsDomain B] [Algebra A B] [Module.Finite A B]
    [FaithfulSMul A B] [Field L] [Algebra B L] [IsFractionRing B L] :
    IsLocalization (Algebra.algebraMapSubmonoid B (nonZeroDivisors A)) L := by
  refine (IsLocalization.iff_of_le_of_exists_dvd (Algebra.algebraMapSubmonoid B (nonZeroDivisors A))
    (nonZeroDivisors B) (algebraMapSubmonoid_le_nonZeroDivisors_of_faithfulSMul B le_rfl) ?_).2 inferInstance
  intro b hb
  have hint : IsIntegral A b := Algebra.IsIntegral.isIntegral b
  obtain ⟨a, ha, hdvd⟩ := (hint.isAlgebraic).exists_nonzero_dvd hb
  exact ⟨algebraMap A B a, Algebra.mem_algebraMapSubmonoid_of_mem
    (⟨a, mem_nonZeroDivisors_of_ne_zero ha⟩ : nonZeroDivisors A), hdvd⟩

end FracBC

open FracBC in
theorem solution
    {R S Rhat T K₁ K E F : Type*}
    [CommRing R] [IsDomain R] [CommRing S] [IsDomain S] [CommRing Rhat] [IsDomain Rhat]
    [CommRing T] [IsDomain T] [Field K₁] [Field K] [Field E] [Field F]

    [Algebra R S] [Module.Finite R S] [NoZeroSMulDivisors R S]
    [Algebra R K₁] [IsFractionRing R K₁] [Algebra S K] [IsFractionRing S K]
    [Algebra R K] [Algebra K₁ K] [IsScalarTower R S K] [IsScalarTower R K₁ K]

    [Algebra R Rhat] [Algebra Rhat E] [IsFractionRing Rhat E]
    [Algebra R E] [Algebra K₁ E] [IsScalarTower R Rhat E] [IsScalarTower R K₁ E]

    [Algebra Rhat T] [Algebra S T] [Algebra R T] [IsScalarTower R Rhat T] [IsScalarTower R S T]
    (hT : Function.Bijective
      (Algebra.TensorProduct.lift (Algebra.ofId Rhat T) (IsScalarTower.toAlgHom R S T)
        (fun _ _ => Commute.all _ _) : Rhat ⊗[R] S →ₐ[Rhat] T))
    [Algebra T F] [IsFractionRing T F]

    [Algebra E F] [Algebra Rhat F] [IsScalarTower Rhat E F] [IsScalarTower Rhat T F]
    [Algebra K F] [Algebra S F] [IsScalarTower S K F] [IsScalarTower S T F]
    [Algebra K₁ F] [IsScalarTower K₁ E F] [IsScalarTower K₁ K F] :
    Function.Bijective
      (Algebra.TensorProduct.lift (Algebra.ofId E F) (IsScalarTower.toAlgHom K₁ K F)
        (fun _ _ => Commute.all _ _) : E ⊗[K₁] K →ₐ[E] F) := by
  classical

  set liftT : Rhat ⊗[R] S →ₐ[Rhat] T := Algebra.TensorProduct.lift (Algebra.ofId Rhat T)
    (IsScalarTower.toAlgHom R S T) (fun _ _ => Commute.all _ _) with hliftT
  set Φ : E ⊗[K₁] K →ₐ[E] F := Algebra.TensorProduct.lift (Algebra.ofId E F) (IsScalarTower.toAlgHom K₁ K F)
    (fun _ _ => Commute.all _ _) with hΦ

  haveI : FaithfulSMul R S := inferInstance
  have hRhatF : Function.Injective (algebraMap Rhat F) := by
    rw [IsScalarTower.algebraMap_eq Rhat E F]
    exact (algebraMap E F).injective.comp (IsFractionRing.injective Rhat E)
  haveI : FaithfulSMul Rhat T := by
    refine (faithfulSMul_iff_algebraMap_injective Rhat T).mpr fun a b hab => hRhatF ?_
    rw [IsScalarTower.algebraMap_apply Rhat T F a, IsScalarTower.algebraMap_apply Rhat T F b, hab]

  haveI : Module.Finite Rhat T := Module.Finite.of_surjective liftT.toLinearMap hT.2

  have hKloc : IsLocalization (Algebra.algebraMapSubmonoid S (nonZeroDivisors R)) K :=
    isLocalization_algebraMapSubmonoid_nonZeroDivisors R S K
  have hFloc : IsLocalization (Algebra.algebraMapSubmonoid T (nonZeroDivisors Rhat)) F :=
    isLocalization_algebraMapSubmonoid_nonZeroDivisors Rhat T F
  haveI : IsLocalization (Algebra.algebraMapSubmonoid T (nonZeroDivisors Rhat)) (T ⊗[Rhat] E) :=
    IsLocalization.tensor E (nonZeroDivisors Rhat)

  have hb : IsBaseChange K₁ (IsScalarTower.toAlgHom R S K).toLinearMap :=
    (isLocalizedModule_iff_isBaseChange (nonZeroDivisors R) K₁ _).mp
      (isLocalizedModule_iff_isLocalization.mpr hKloc)

  let Θa : E ⊗[K₁] (K₁ ⊗[R] S) ≃ₗ[K₁] E ⊗[K₁] K := LinearEquiv.lTensor E hb.equiv
  let Θb : E ⊗[K₁] (K₁ ⊗[R] S) ≃ₗ[E] E ⊗[R] S := TensorProduct.AlgebraTensorModule.cancelBaseChange R K₁ E E S
  let Θc : E ⊗[Rhat] (Rhat ⊗[R] S) ≃ₗ[E] E ⊗[R] S := TensorProduct.AlgebraTensorModule.cancelBaseChange R Rhat E E S
  let eT : Rhat ⊗[R] S ≃ₗ[Rhat] T := (AlgEquiv.ofBijective liftT hT).toLinearEquiv
  let Θd : E ⊗[Rhat] (Rhat ⊗[R] S) ≃ₗ[Rhat] E ⊗[Rhat] T := LinearEquiv.lTensor E eT
  let Θe : E ⊗[Rhat] T ≃ₗ[Rhat] T ⊗[Rhat] E := TensorProduct.comm Rhat E T
  let ι : T ⊗[Rhat] E ≃ₐ[T] F :=
    IsLocalization.algEquiv (Algebra.algebraMapSubmonoid T (nonZeroDivisors Rhat)) (T ⊗[Rhat] E) F

  have hιT : ∀ t : T, ι (t ⊗ₜ[Rhat] (1 : E)) = algebraMap T F t := by
    intro t
    have h1 : algebraMap T (T ⊗[Rhat] E) t = t ⊗ₜ[Rhat] (1 : E) := by
      rw [Algebra.TensorProduct.algebraMap_apply]
      rfl
    rw [← h1, AlgEquiv.commutes]
  have htm : ∀ a : Rhat, (1 : T) ⊗ₜ[Rhat] algebraMap Rhat E a = algebraMap Rhat T a ⊗ₜ[Rhat] (1 : E) := by
    intro a
    rw [Algebra.algebraMap_eq_smul_one (A := E) a, Algebra.algebraMap_eq_smul_one (A := T) a,
      TensorProduct.smul_tmul]
  have hιE : ∀ e : E, ι ((1 : T) ⊗ₜ[Rhat] e) = algebraMap E F e := by
    let g : E →+* F := (ι : T ⊗[Rhat] E ≃ₐ[T] F).toRingEquiv.toRingHom.comp
      (Algebra.TensorProduct.includeRight : E →ₐ[Rhat] T ⊗[Rhat] E).toRingHom
    have hg : ∀ e : E, g e = ι ((1 : T) ⊗ₜ[Rhat] e) := fun e => rfl
    have hext : g = algebraMap E F := by
      refine IsLocalization.ringHom_ext (nonZeroDivisors Rhat) ?_
      ext a
      show ι ((1 : T) ⊗ₜ[Rhat] algebraMap Rhat E a) = algebraMap E F (algebraMap Rhat E a)
      rw [← IsScalarTower.algebraMap_apply Rhat E F a, htm, hιT, ← IsScalarTower.algebraMap_apply Rhat T F a]
    intro e
    rw [← hg, hext]
  have hι : ∀ (t : T) (e : E), ι (t ⊗ₜ[Rhat] e) = algebraMap T F t * algebraMap E F e := by
    intro t e
    have h : t ⊗ₜ[Rhat] e = (t ⊗ₜ[Rhat] (1 : E)) * ((1 : T) ⊗ₜ[Rhat] e) := by
      rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
    rw [h, map_mul, hιT, hιE]

  have htt : ∀ (e : E) (k : K₁) (s : S), Φ (Θa (e ⊗ₜ[K₁] (k ⊗ₜ[R] s))) =
      ι (Θe (Θd (Θc.symm (Θb (e ⊗ₜ[K₁] (k ⊗ₜ[R] s)))))) := by
        intro e k s
        simp only [Θa, Θb, Θc, Θd, Θe, LinearEquiv.lTensor_tmul, IsBaseChange.equiv_tmul,
          TensorProduct.AlgebraTensorModule.cancelBaseChange_tmul,
          TensorProduct.AlgebraTensorModule.cancelBaseChange_symm_tmul, TensorProduct.comm_tmul, hΦ,
          Algebra.TensorProduct.lift_tmul, hι]
        simp only [eT, AlgEquiv.toLinearEquiv_apply, AlgEquiv.ofBijective_apply, hliftT,
          Algebra.TensorProduct.lift_tmul, map_one, one_mul, AlgHom.toLinearMap_apply,
          IsScalarTower.coe_toAlgHom', Algebra.ofId_apply, Algebra.smul_def, map_mul]
        rw [← IsScalarTower.algebraMap_apply K₁ K F, ← IsScalarTower.algebraMap_apply S K F,
          ← IsScalarTower.algebraMap_apply K₁ E F, IsScalarTower.algebraMap_apply S T F]
        ring
  have htmul : ∀ (e : E) (y : K₁ ⊗[R] S), Φ (Θa (e ⊗ₜ[K₁] y)) = ι (Θe (Θd (Θc.symm (Θb (e ⊗ₜ[K₁] y))))) := by
    intro e y
    induction y using TensorProduct.induction_on with
    | zero =>
      rw [show (0 : K₁ ⊗[R] S) = (0 : K₁) ⊗ₜ[R] (0 : S) from (TensorProduct.zero_tmul K₁ (0 : S)).symm]
      exact htt e 0 0
    | tmul k s => exact htt e k s
    | add y₁ y₂ h₁ h₂ => simp only [TensorProduct.tmul_add, map_add, h₁, h₂]
  have hcomp : ∀ x : E ⊗[K₁] (K₁ ⊗[R] S), Φ (Θa x) = ι (Θe (Θd (Θc.symm (Θb x)))) := by
    intro x
    induction x using TensorProduct.induction_on with
    | zero =>
      rw [show (0 : E ⊗[K₁] (K₁ ⊗[R] S)) = (0 : E) ⊗ₜ[K₁] (0 : K₁ ⊗[R] S) from
        (TensorProduct.zero_tmul E (0 : K₁ ⊗[R] S)).symm]
      exact htmul 0 0
    | tmul e y => exact htmul e y
    | add x y hx hy => simp only [map_add, hx, hy]

  have hfun : (Φ : E ⊗[K₁] K → F) = fun z => ι (Θe (Θd (Θc.symm (Θb (Θa.symm z))))) := by
    funext z
    rw [← hcomp (Θa.symm z), LinearEquiv.apply_symm_apply]
  show Function.Bijective (Φ : E ⊗[K₁] K → F)
  rw [hfun]
  exact ι.bijective.comp (Θe.bijective.comp (Θd.bijective.comp (Θc.symm.bijective.comp
    (Θb.bijective.comp Θa.symm.bijective))))

end S_IsFractionRing_bijective_tensorProduct_lift_of_bijective_baseChange
end P2MW

-- merged from Theorems/Thm_IsFractionRing_bijective_tensorProduct_lift_of_bijective_baseChange.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem IsFractionRing.bijective_tensorProduct_lift_of_bijective_baseChange
    {R S Rhat T K₁ K E F : Type*}
    [CommRing R] [IsDomain R] [CommRing S] [IsDomain S] [CommRing Rhat] [IsDomain Rhat]
    [CommRing T] [IsDomain T] [Field K₁] [Field K] [Field E] [Field F]

    [Algebra R S] [Module.Finite R S] [NoZeroSMulDivisors R S]
    [Algebra R K₁] [IsFractionRing R K₁] [Algebra S K] [IsFractionRing S K]
    [Algebra R K] [Algebra K₁ K] [IsScalarTower R S K] [IsScalarTower R K₁ K]

    [Algebra R Rhat] [Algebra Rhat E] [IsFractionRing Rhat E]
    [Algebra R E] [Algebra K₁ E] [IsScalarTower R Rhat E] [IsScalarTower R K₁ E]

    [Algebra Rhat T] [Algebra S T] [Algebra R T] [IsScalarTower R Rhat T] [IsScalarTower R S T]
    (hT : Function.Bijective
      (Algebra.TensorProduct.lift (Algebra.ofId Rhat T) (IsScalarTower.toAlgHom R S T)
        (fun _ _ => Commute.all _ _) : Rhat ⊗[R] S →ₐ[Rhat] T))
    [Algebra T F] [IsFractionRing T F]

    [Algebra E F] [Algebra Rhat F] [IsScalarTower Rhat E F] [IsScalarTower Rhat T F]
    [Algebra K F] [Algebra S F] [IsScalarTower S K F] [IsScalarTower S T F]
    [Algebra K₁ F] [IsScalarTower K₁ E F] [IsScalarTower K₁ K F] :
    Function.Bijective
      (Algebra.TensorProduct.lift (Algebra.ofId E F) (IsScalarTower.toAlgHom K₁ K F)
        (fun _ _ => Commute.all _ _) : E ⊗[K₁] K →ₐ[E] F) := by p2m_exact_reverting @_root_.P2MW.S_IsFractionRing_bijective_tensorProduct_lift_of_bijective_baseChange.solution

end
