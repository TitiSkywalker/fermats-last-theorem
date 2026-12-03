import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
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
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FilteredColimits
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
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
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_not_isMaximal_of_mem_minimalPrimes_of_forall_not_isOpen_singleton

set_option autoImplicit false

open TensorProduct

namespace P2M788

theorem forall_mem_span_eq_zero {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] (ϖ : R)
    (h : algebraMap R S ϖ = 0) : ∀ a ∈ Ideal.span {ϖ}, algebraMap R S a = 0 := by
  intro a ha
  obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.mp ha
  simp [h]

@[reducible] noncomputable def algebraQuot {R : Type*} [CommRing R] (ϖ : R) (S : Type*) [CommRing S]
    [Algebra R S] (h : algebraMap R S ϖ = 0) : Algebra (R ⧸ Ideal.span {ϖ}) S :=
  (Ideal.Quotient.lift (Ideal.span {ϖ}) (algebraMap R S) (forall_mem_span_eq_zero ϖ h)).toAlgebra

theorem isScalarTower_algebraQuot {R : Type*} [CommRing R] (ϖ : R) (S : Type*) [CommRing S]
    [Algebra R S] (h : algebraMap R S ϖ = 0) :
    letI := algebraQuot ϖ S h
    IsScalarTower R (R ⧸ Ideal.span {ϖ}) S := by
  letI := algebraQuot ϖ S h
  exact IsScalarTower.of_algebraMap_eq fun r => (Ideal.Quotient.lift_mk (Ideal.span {ϖ}) _ _).symm

theorem isOpen_singleton_of_mem_minimalPrimes_of_isMaximal {S : Type*} [CommRing S]
    [IsNoetherianRing S] [IsJacobsonRing S] (x : PrimeSpectrum S)
    (hmin : x.asIdeal ∈ minimalPrimes S) (hmax : x.asIdeal.IsMaximal) :
    IsOpen ({x} : Set (PrimeSpectrum S)) :=
  by
  have h3 : IsClosed ({x} : Set (PrimeSpectrum S)) ∧ StableUnderGeneralization ({x} : Set _) :=
    ⟨(PrimeSpectrum.isClosed_singleton_iff_isMaximal x).mpr hmax,
      PrimeSpectrum.stableUnderGeneralization_singleton.mpr hmin⟩
  exact ((PrimeSpectrum.isOpen_singleton_tfae_of_isNoetherian_of_isJacobsonRing x).out 0 2).mpr h3

theorem main
    {R : Type*} [CommRing R] {κ : Type*} [Field κ] [Algebra R κ]
    (ϖ : R) (hϖ : algebraMap R κ ϖ = 0) (hmax : (Ideal.span {ϖ}).IsMaximal)
    {B : Type*} [CommRing B] [Algebra R B] [Algebra.FiniteType R B] (b : B)
    (hb : b = algebraMap R B ϖ)
    (hiso : ∀ z : PrimeSpectrum (B ⊗[R] κ), ¬ IsOpen ({z} : Set (PrimeSpectrum (B ⊗[R] κ))))
    (Q : Ideal (B ⧸ Ideal.span {b})) (hQ : Q ∈ minimalPrimes (B ⧸ Ideal.span {b})) :
    ¬ Q.IsMaximal := by
  intro hQmax

  suffices h : ∃ z : PrimeSpectrum (κ ⊗[R] B), IsOpen ({z} : Set (PrimeSpectrum (κ ⊗[R] B))) by
    obtain ⟨z, hz⟩ := h
    let e : PrimeSpectrum (κ ⊗[R] B) ≃ₜ PrimeSpectrum (B ⊗[R] κ) :=
      PrimeSpectrum.homeomorphOfRingEquiv (Algebra.TensorProduct.comm R κ B).toRingEquiv
    refine hiso (e z) ?_
    rw [← Set.image_singleton]
    exact e.isOpenMap _ hz

  haveI : (Ideal.span {ϖ}).IsMaximal := hmax
  letI : Field (R ⧸ Ideal.span {ϖ}) := Ideal.Quotient.field (Ideal.span {ϖ})

  set B' : Type _ := B ⧸ Ideal.span {b} with hB'def
  haveI hQp : Q.IsPrime := hQ.1.1
  have hB'ϖ : algebraMap R B' ϖ = 0 := by
    rw [← Ideal.Quotient.mk_algebraMap, ← hb]
    exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton_self b)
  letI : Algebra (R ⧸ Ideal.span {ϖ}) B' := algebraQuot ϖ B' hB'ϖ
  haveI : IsScalarTower R (R ⧸ Ideal.span {ϖ}) B' := isScalarTower_algebraQuot ϖ B' hB'ϖ
  haveI : Algebra.FiniteType (R ⧸ Ideal.span {ϖ}) B' := Algebra.FiniteType.of_restrictScalars_finiteType R (R ⧸ Ideal.span {ϖ}) B'
  haveI : IsNoetherianRing B' := Algebra.FiniteType.isNoetherianRing (R ⧸ Ideal.span {ϖ}) B'
  haveI : IsJacobsonRing B' := isJacobsonRing_of_finiteType (A := (R ⧸ Ideal.span {ϖ})) (B := B')
  let x : PrimeSpectrum B' := ⟨Q, hQp⟩
  have hxopen : IsOpen ({x} : Set (PrimeSpectrum B')) :=
    isOpen_singleton_of_mem_minimalPrimes_of_isMaximal x hQ hQmax

  set Qt : Ideal B := Q.comap (Ideal.Quotient.mk (Ideal.span {b})) with hQtdef
  haveI hQt : Qt.IsMaximal :=
    Ideal.comap_isMaximal_of_surjective _ Ideal.Quotient.mk_surjective (H := hQmax)
  have hbQt : b ∈ Qt := by
    rw [hQtdef, Ideal.mem_comap, Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton_self b)]
    exact Q.zero_mem
  set L : Type _ := B ⧸ Qt with hLdef
  letI : Field L := Ideal.Quotient.field Qt
  have hLϖ : algebraMap R L ϖ = 0 := by
    rw [← Ideal.Quotient.mk_algebraMap, ← hb]
    exact Ideal.Quotient.eq_zero_iff_mem.mpr hbQt
  letI : Algebra (R ⧸ Ideal.span {ϖ}) L := algebraQuot ϖ L hLϖ
  haveI : IsScalarTower R (R ⧸ Ideal.span {ϖ}) L := isScalarTower_algebraQuot ϖ L hLϖ
  haveI : Algebra.FiniteType (R ⧸ Ideal.span {ϖ}) L := Algebra.FiniteType.of_restrictScalars_finiteType R (R ⧸ Ideal.span {ϖ}) L
  haveI : Module.Finite (R ⧸ Ideal.span {ϖ}) L := finite_of_finite_type_of_isJacobsonRing (R ⧸ Ideal.span {ϖ}) L
  haveI : Module.Finite R (R ⧸ Ideal.span {ϖ}) := inferInstance
  haveI : Module.Finite R L := Module.Finite.trans (R ⧸ Ideal.span {ϖ}) L

  letI : Algebra (R ⧸ Ideal.span {ϖ}) κ := algebraQuot ϖ κ hϖ
  haveI : IsScalarTower R (R ⧸ Ideal.span {ϖ}) κ := isScalarTower_algebraQuot ϖ κ hϖ

  set C : Type _ := κ ⊗[R] B with hCdef
  let φ : B →ₐ[R] C := Algebra.TensorProduct.includeRight
  have hφb : φ b = 0 := by
    rw [hb, φ.commutes, Algebra.TensorProduct.algebraMap_apply, hϖ, TensorProduct.zero_tmul]
  let φ' : B' →+* C := Ideal.Quotient.lift (Ideal.span {b}) φ.toRingHom (fun a ha => by
    obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.mp ha
    simp [hφb])
  have hφ'mk : ∀ y : B, φ' (Ideal.Quotient.mk _ y) = φ y := fun y =>
    Ideal.Quotient.lift_mk (Ideal.span {b}) _ _
  have hφ'comp : φ'.comp (Ideal.Quotient.mk (Ideal.span {b})) = φ.toRingHom :=
    RingHom.ext hφ'mk

  set U : Set (PrimeSpectrum C) := PrimeSpectrum.comap φ' ⁻¹' {x} with hUdef
  have hUopen : IsOpen U := hxopen.preimage (PrimeSpectrum.continuous_comap φ')

  have hU_comap : ∀ P ∈ U, Ideal.comap φ.toRingHom P.asIdeal = Qt := by
    intro P hP
    have hP' : PrimeSpectrum.comap φ' P = x := hP
    have := congrArg (fun y : PrimeSpectrum B' =>
      Ideal.comap (Ideal.Quotient.mk (Ideal.span {b})) y.asIdeal) hP'
    simpa only [PrimeSpectrum.comap_asIdeal, Ideal.comap_comap, hφ'comp] using this

  set D : Type _ := κ ⊗[R] L with hDdef
  haveI : Module.Finite κ D := inferInstance
  haveI : IsArtinianRing D := IsArtinianRing.of_finite κ D
  haveI : SMulCommClass (R ⧸ Ideal.span {ϖ}) R κ := SMulCommClass.symm R (R ⧸ Ideal.span {ϖ}) κ
  haveI : Nontrivial (κ ⊗[(R ⧸ Ideal.span {ϖ})] L) := inferInstance
  haveI : Nontrivial D :=
    (TensorProduct.mapOfCompatibleSMul_surjective (R ⧸ Ideal.span {ϖ}) R (R ⧸ Ideal.span {ϖ}) κ L).nontrivial
  let π : C →ₐ[R] D := Algebra.TensorProduct.map (AlgHom.id R κ) (Ideal.Quotient.mkₐ R Qt)
  have hπsurj : Function.Surjective π :=
    Algebra.TensorProduct.map_surjective _ _ Function.surjective_id
      (Ideal.Quotient.mkₐ_surjective R Qt)
  have hkerπ : RingHom.ker π = Qt.map φ := by
    rw [Algebra.TensorProduct.lTensor_ker _ (Ideal.Quotient.mkₐ_surjective R Qt)]
    congr 1
    exact Ideal.mk_ker
  have hπφ : ∀ y : B, π (φ y) = (1 : κ) ⊗ₜ[R] (Ideal.Quotient.mk Qt y) := fun y => rfl

  have hUsub : U ⊆ Set.range (PrimeSpectrum.comap π.toRingHom) := by
    intro P hP
    rw [range_comap_of_surjective _ _ hπsurj, PrimeSpectrum.mem_zeroLocus]
    intro c hc
    have hc' : c ∈ Qt.map φ := by rw [← hkerπ]; exact hc
    exact (Ideal.map_le_iff_le_comap.mpr (hU_comap P hP).ge) hc'
  have hUfin : U.Finite := (Set.finite_range _).subset hUsub

  have hUne : U.Nonempty := by
    obtain ⟨P₀⟩ := (inferInstance : Nonempty (PrimeSpectrum D))
    refine ⟨PrimeSpectrum.comap π.toRingHom P₀, ?_⟩
    show PrimeSpectrum.comap φ' (PrimeSpectrum.comap π.toRingHom P₀) = x
    apply PrimeSpectrum.comap_injective_of_surjective _
      (Ideal.Quotient.mk_surjective (I := Ideal.span {b}))
    ext1
    change Ideal.comap (Ideal.Quotient.mk (Ideal.span {b}))
        (Ideal.comap φ' (Ideal.comap π.toRingHom P₀.asIdeal)) = Qt
    symm
    refine hQt.eq_of_le (Ideal.IsPrime.ne_top inferInstance) ?_
    intro y hy
    rw [Ideal.mem_comap, Ideal.mem_comap, hφ'mk, Ideal.mem_comap]
    change π (φ y) ∈ P₀.asIdeal
    rw [hπφ, Ideal.Quotient.eq_zero_iff_mem.mpr hy, TensorProduct.tmul_zero]
    exact P₀.asIdeal.zero_mem

  obtain ⟨z, -, hz⟩ := exists_isOpen_singleton_of_isOpen_finite hUfin hUne hUopen
  exact ⟨z, hz⟩

end P2M788

theorem solution
    {R : Type*} [CommRing R] {κ : Type*} [Field κ] [Algebra R κ]
    (ϖ : R) (hϖ : algebraMap R κ ϖ = 0) (hmax : (Ideal.span {ϖ}).IsMaximal)
    {B : Type*} [CommRing B] [Algebra R B] [Algebra.FiniteType R B] (b : B) (hb : b = algebraMap R B ϖ)
    (hiso : ∀ z : PrimeSpectrum (B ⊗[R] κ), ¬ IsOpen ({z} : Set (PrimeSpectrum (B ⊗[R] κ))))
    (Q : Ideal (B ⧸ Ideal.span {b})) (hQ : Q ∈ minimalPrimes (B ⧸ Ideal.span {b})) :
    ¬ Q.IsMaximal :=
  P2M788.main ϖ hϖ hmax b hb hiso Q hQ

end S_Ideal_not_isMaximal_of_mem_minimalPrimes_of_forall_not_isOpen_singleton
end P2MW

-- merged from Theorems/Thm_Ideal_not_isMaximal_of_mem_minimalPrimes_of_forall_not_isOpen_singleton.lean
section
set_option autoImplicit false

open TensorProduct

theorem Ideal.not_isMaximal_of_mem_minimalPrimes_of_forall_not_isOpen_singleton
    {R : Type*} [CommRing R] {κ : Type*} [Field κ] [Algebra R κ]
    (ϖ : R) (hϖ : algebraMap R κ ϖ = 0) (hmax : (Ideal.span {ϖ}).IsMaximal)
    {B : Type*} [CommRing B] [Algebra R B] [Algebra.FiniteType R B] (b : B) (hb : b = algebraMap R B ϖ)
    (hiso : ∀ z : PrimeSpectrum (B ⊗[R] κ), ¬ IsOpen ({z} : Set (PrimeSpectrum (B ⊗[R] κ))))
    (Q : Ideal (B ⧸ Ideal.span {b})) (hQ : Q ∈ minimalPrimes (B ⧸ Ideal.span {b})) :
    ¬ Q.IsMaximal := by p2m_exact_reverting @_root_.P2MW.S_Ideal_not_isMaximal_of_mem_minimalPrimes_of_forall_not_isOpen_singleton.solution

end
