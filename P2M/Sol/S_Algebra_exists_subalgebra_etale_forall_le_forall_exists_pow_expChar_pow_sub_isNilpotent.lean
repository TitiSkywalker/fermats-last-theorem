import Mathlib.Algebra.Algebra.Subalgebra.Pi
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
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
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.FunctionField
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Quotient
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Spectrum.Maximal.Topology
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
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.FieldTheory.RatFunc.IntermediateField
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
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
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Adjoin.Polynomial.Bivariate
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Pi
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_exists_subalgebra_etale_forall_le_forall_exists_pow_expChar_pow_sub_isNilpotent

set_option autoImplicit false

universe u v w

namespace PI0C1

open Algebra

section ProdToDomain

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {R : ι → Type*} [∀ i, CommRing (R i)]
  {S : Type*} [CommRing S] [IsDomain S]

theorem exists_eq_apply_single (f : (∀ i, R i) →+* S) :
    ∃ i₀ : ι, f (Pi.single i₀ 1) = 1 ∧ ∀ x, f x = f (Pi.single i₀ (x i₀)) := by
  classical

  have hidem : ∀ i, f (Pi.single i 1) = 0 ∨ f (Pi.single i 1) = 1 := fun i => by
    have h : f (Pi.single i 1) * f (Pi.single i 1) = f (Pi.single i 1) := by
      rw [← map_mul, ← Pi.single_mul, mul_one]
    rcases mul_eq_zero.mp (by rw [mul_sub, mul_one, h, sub_self] : f (Pi.single i 1) * (f (Pi.single i 1) - 1) = 0) with h0 | h1
    · exact Or.inl h0
    · exact Or.inr (sub_eq_zero.mp h1)
  have hsum : ∑ i, f (Pi.single i (1 : R i)) = 1 := by
    rw [← map_sum, Finset.univ_sum_single (fun _ => (1 : _))]; exact map_one f
  obtain ⟨i₀, hi₀⟩ : ∃ i₀, f (Pi.single i₀ 1) = 1 := by
    by_contra h
    push Not at h
    have : ∑ i, f (Pi.single i (1 : R i)) = 0 := Finset.sum_eq_zero fun i _ => (hidem i).resolve_right (h i)
    rw [this] at hsum
    exact zero_ne_one hsum
  refine ⟨i₀, hi₀, fun x => ?_⟩
  have hx : x = Pi.single i₀ (x i₀) + x * (1 - Pi.single i₀ 1) := by
    ext i
    by_cases hi : i = i₀
    · subst hi; simp
    · simp [Pi.single_eq_of_ne hi]
  conv_lhs => rw [hx]
  rw [map_add, map_mul, map_sub, map_one, hi₀, sub_self, mul_zero, add_zero]

noncomputable def factorHom (f : (∀ i, R i) →+* S) : R (exists_eq_apply_single f).choose →+* S where
  toFun := fun r => f (Pi.single (exists_eq_apply_single f).choose r)
  map_one' := (exists_eq_apply_single f).choose_spec.1
  map_mul' := fun a b => by rw [← map_mul, ← Pi.single_mul]
  map_zero' := by rw [Pi.single_zero, map_zero]
  map_add' := fun a b => by rw [← map_add, ← Pi.single_add]

theorem factorHom_apply (f : (∀ i, R i) →+* S) (x : ∀ i, R i) :
    factorHom f (x (exists_eq_apply_single f).choose) = f x :=
  ((exists_eq_apply_single f).choose_spec.2 x).symm

end ProdToDomain

section Separable

variable (k : Type u) [Field k]

theorem isSeparable_apply_of_etale {S : Type v} [CommRing S] [Algebra k S] [Algebra.Etale k S]
    {F : Type w} [Field F] [Algebra k F] (ψ : S →ₐ[k] F) (s : S) : IsSeparable k (ψ s) := by
  classical
  obtain ⟨I, hI, L, hL, hLa, e, hsep⟩ := (Algebra.Etale.iff_exists_algEquiv_prod k S).mp inferInstance
  haveI := hI
  haveI := Fintype.ofFinite I

  let f : (∀ i, L i) →+* F := (ψ.comp (e.symm : (∀ i, L i) →ₐ[k] S)).toRingHom
  let i₀ := (exists_eq_apply_single f).choose
  haveI : Algebra.IsSeparable k (L i₀) := (hsep i₀).2

  let g : L i₀ →ₐ[k] F :=
    { factorHom f with
      commutes' := fun r => by
        have h1 : factorHom f ((algebraMap k (∀ i, L i) r) i₀) = f (algebraMap k _ r) := factorHom_apply f _
        rw [Pi.algebraMap_apply] at h1
        show factorHom f (algebraMap k (L i₀) r) = _
        rw [h1]
        show ψ (e.symm (algebraMap k _ r)) = _
        rw [AlgEquiv.commutes, AlgHom.commutes] }
  have hψ : ψ s = g ((e s) i₀) := by
    show ψ s = factorHom f ((e s) i₀)
    rw [factorHom_apply]
    show ψ s = ψ (e.symm (e s))
    rw [AlgEquiv.symm_apply_apply]
  rw [hψ]
  show (minpoly k (g ((e s) i₀))).Separable
  rw [minpoly.algHom_eq g g.toRingHom.injective]
  exact Algebra.IsSeparable.isSeparable k _

end Separable

section Core

variable (k : Type u) [Field k] (A : Type v) [CommRing A] [Algebra k A] [Module.Finite k A]

attribute [local instance] Ideal.Quotient.field

scoped instance maximalSpectrum_isMaximal {R : Type*} [CommRing R] (I : MaximalSpectrum R) : I.asIdeal.IsMaximal := I.isMaximal

abbrev Ared : Type v := A ⧸ nilradical A

scoped instance : IsReduced (Ared A) := (Ideal.isRadical_iff_quotient_reduced _).mp (Ideal.radical_isRadical ⊥)

abbrev Fi (I : MaximalSpectrum (Ared A)) : Type v := Ared A ⧸ I.asIdeal

include k in
theorem isArtinianRing_Ared : IsArtinianRing (Ared A) := by
  haveI : IsArtinianRing A := IsArtinianRing.of_finite k A
  infer_instance

noncomputable def piEquiv : Ared A ≃ₐ[k] (∀ I : MaximalSpectrum (Ared A), Fi A I) :=
  haveI : IsArtinianRing (Ared A) := isArtinianRing_Ared k A
  (IsArtinianRing.equivPi (Ared A)).restrictScalars k

noncomputable def Ebar : Subalgebra k (Ared A) :=
  (Subalgebra.pi Set.univ fun I : MaximalSpectrum (Ared A) => (separableClosure k (Fi A I)).toSubalgebra).comap
    (piEquiv k A : Ared A →ₐ[k] ∀ I, Fi A I)

theorem mem_Ebar {x : Ared A} : x ∈ Ebar k A ↔ ∀ I, IsSeparable k (piEquiv k A x I) := by
  simp [Ebar, Subalgebra.mem_pi, mem_separableClosure_iff]

noncomputable def EbarEquiv : Ebar k A ≃ₐ[k] (∀ I : MaximalSpectrum (Ared A), separableClosure k (Fi A I)) where
  toFun := fun x => fun I => ⟨piEquiv k A x I, (mem_separableClosure_iff).mpr ((mem_Ebar k A).mp x.2 I)⟩
  invFun := fun y => ⟨(piEquiv k A).symm (fun I => (y I : Fi A I)), (mem_Ebar k A).mpr fun I => by
      rw [AlgEquiv.apply_symm_apply]; exact (mem_separableClosure_iff).mp (y I).2⟩
  left_inv := fun x => by ext; simp
  right_inv := fun y => by ext I; simp
  map_mul' := fun x y => by ext I; simp
  map_add' := fun x y => by ext I; simp
  commutes' := fun r => by ext I; simp [Pi.algebraMap_apply]

theorem etale_Ebar : Algebra.Etale k (Ebar k A) := by
  haveI : IsArtinianRing (Ared A) := isArtinianRing_Ared k A
  refine (Algebra.Etale.iff_exists_algEquiv_prod k (Ebar k A)).mpr
    ⟨MaximalSpectrum (Ared A), inferInstance, fun I => separableClosure k (Fi A I), inferInstance, inferInstance,
      EbarEquiv k A, fun I => ⟨inferInstance, inferInstance⟩⟩

end Core

section Main

variable (k : Type u) [Field k] (A : Type v) [CommRing A] [Algebra k A] [Module.Finite k A]

attribute [local instance] Ideal.Quotient.field

noncomputable abbrev red : A →ₐ[k] Ared A := Ideal.Quotient.mkₐ k (nilradical A)

theorem red_surjective : Function.Surjective (red k A) := Ideal.Quotient.mkₐ_surjective k _

include k in
private theorem _root_.PI0C1.isNilpotent_nilradical : IsNilpotent (nilradical A) := by
  haveI : IsArtinianRing A := IsArtinianRing.of_finite k A
  exact IsArtinianRing.isNilpotent_nilradical

p2m_export "PI0C1" "isNilpotent_nilradical"
theorem isNilpotent_ker_red : IsNilpotent (RingHom.ker (red k A : A →+* Ared A)) := by
  have : RingHom.ker (red k A : A →+* Ared A) = nilradical A := Ideal.Quotient.mkₐ_ker k _
  rw [this]; exact isNilpotent_nilradical k A

noncomputable def lift : Ebar k A →ₐ[k] A :=
  haveI := etale_Ebar k A
  Algebra.FormallySmooth.liftOfSurjective (Ebar k A).val (red k A) (red_surjective k A) (isNilpotent_ker_red k A)

theorem red_lift (x : Ebar k A) : red k A (lift k A x) = (x : Ared A) := by
  haveI := etale_Ebar k A
  exact Algebra.FormallySmooth.liftOfSurjective_apply (Ebar k A).val (red k A) (red_surjective k A)
    (isNilpotent_ker_red k A) x

theorem lift_injective : Function.Injective (lift k A) := fun x y h => by
  apply Subtype.ext
  rw [← red_lift k A x, ← red_lift k A y, h]

noncomputable def P : Subalgebra k A := (lift k A).range

theorem etale_P : Algebra.Etale k (P k A) := by
  haveI : IsArtinianRing (Ared A) := isArtinianRing_Ared k A
  let e : P k A ≃ₐ[k] Ebar k A := (AlgEquiv.ofInjective (lift k A) (lift_injective k A)).symm
  refine (Algebra.Etale.iff_exists_algEquiv_prod k (P k A)).mpr
    ⟨MaximalSpectrum (Ared A), inferInstance, fun I => separableClosure k (Fi A I), inferInstance, inferInstance,
      e.trans (EbarEquiv k A), fun I => ⟨inferInstance, inferInstance⟩⟩

theorem red_mem_Ebar (S : Subalgebra k A) [Algebra.Etale k S] (s : S) : red k A (s : A) ∈ Ebar k A := by
  rw [mem_Ebar]
  intro I
  let ψ : S →ₐ[k] Fi A I :=
    (Pi.evalAlgHom k (fun J => Fi A J) I).comp ((piEquiv k A : Ared A →ₐ[k] ∀ J, Fi A J).comp ((red k A).comp S.val))
  exact isSeparable_apply_of_etale k ψ s

theorem le_P (S : Subalgebra k A) (hS : Algebra.Etale k S) : S ≤ P k A := by
  intro s hs

  let ρ : S →ₐ[k] Ebar k A := ((red k A).comp S.val).codRestrict (Ebar k A) (fun x => red_mem_Ebar k A S x)
  let φ : S →ₐ[k] A := (lift k A).comp ρ
  have hφ : S.val = φ := by
    refine Algebra.FormallyUnramified.ext (nilradical A) (isNilpotent_nilradical k A) fun x => ?_
    show red k A (x : A) = red k A (lift k A (ρ x))
    rw [red_lift]
    rfl
  have : (⟨s, hs⟩ : S).val = φ ⟨s, hs⟩ := by rw [← hφ]; rfl
  rw [show s = φ ⟨s, hs⟩ from this]
  exact ⟨ρ ⟨s, hs⟩, rfl⟩

theorem exists_pow_sub_isNilpotent (x : A) :
    ∃ (n : ℕ) (y : A), y ∈ P k A ∧ IsNilpotent (x ^ ringExpChar k ^ n - y) := by
  classical
  haveI : IsArtinianRing (Ared A) := isArtinianRing_Ared k A
  haveI := Fintype.ofFinite (MaximalSpectrum (Ared A))
  let q := ringExpChar k

  have hI : ∀ I : MaximalSpectrum (Ared A), ∃ n : ℕ, IsSeparable k ((piEquiv k A (red k A x) I) ^ q ^ n) := by
    intro I
    haveI : ExpChar (separableClosure k (Fi A I)) q := expChar_of_injective_algebraMap (algebraMap k _).injective q
    haveI : Algebra.IsAlgebraic k (Fi A I) := Algebra.IsAlgebraic.of_finite k _
    obtain ⟨n, hn⟩ := IsPurelyInseparable.pow_mem (separableClosure k (Fi A I)) q (piEquiv k A (red k A x) I)
    refine ⟨n, ?_⟩
    obtain ⟨z, hz⟩ := hn
    rw [← hz]
    exact (mem_separableClosure_iff).mp z.2
  choose n hn using hI
  refine ⟨Finset.univ.sup n, ?_⟩
  have hmem : red k A (x ^ q ^ Finset.univ.sup n) ∈ Ebar k A := by
    rw [mem_Ebar]
    intro I
    rw [map_pow, map_pow, Pi.pow_apply]
    have hle : n I ≤ Finset.univ.sup n := Finset.le_sup (Finset.mem_univ I)
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le hle
    rw [hm, pow_add, pow_mul]
    exact (mem_separableClosure_iff).mp (pow_mem ((mem_separableClosure_iff).mpr (hn I)) _)
  refine ⟨lift k A ⟨_, hmem⟩, ⟨_, rfl⟩, ?_⟩
  have h : red k A (x ^ q ^ Finset.univ.sup n - lift k A ⟨_, hmem⟩) = 0 := by
    rw [map_sub, red_lift, sub_self]
  have h' : Ideal.Quotient.mk (nilradical A) (x ^ q ^ Finset.univ.sup n - lift k A ⟨_, hmem⟩) = 0 := h
  rw [← mem_nilradical]
  exact Ideal.Quotient.eq_zero_iff_mem.mp h'

theorem core : ∃ P : Subalgebra k A,
      Algebra.Etale k P ∧
      (∀ S : Subalgebra k A, Algebra.Etale k S → S ≤ P) ∧
      (∀ x : A, ∃ (n : ℕ) (y : A), y ∈ P ∧ IsNilpotent (x ^ ringExpChar k ^ n - y)) :=
  ⟨P k A, etale_P k A, le_P k A, exists_pow_sub_isNilpotent k A⟩

end Main

end PI0C1
p2m_reactivate "P2MW.S_Algebra_exists_subalgebra_etale_forall_le_forall_exists_pow_expChar_pow_sub_isNilpotent.PI0C1"

theorem solution
    (k : Type u) [Field k] (A : Type v) [CommRing A] [Algebra k A] [Module.Finite k A] :
    ∃ P : Subalgebra k A,
      Algebra.Etale k P ∧
      (∀ S : Subalgebra k A, Algebra.Etale k S → S ≤ P) ∧
      (∀ x : A, ∃ (n : ℕ) (y : A), y ∈ P ∧ IsNilpotent (x ^ ringExpChar k ^ n - y)):=
  PI0C1.core k A

end S_Algebra_exists_subalgebra_etale_forall_le_forall_exists_pow_expChar_pow_sub_isNilpotent
end P2MW

-- merged from Theorems/Thm_Algebra_exists_subalgebra_etale_forall_le_forall_exists_pow_expChar_pow_sub_isNilpotent.lean
section
set_option autoImplicit false

universe u v

theorem Algebra.exists_subalgebra_etale_forall_le_forall_exists_pow_expChar_pow_sub_isNilpotent
    (k : Type u) [Field k] (A : Type v) [CommRing A] [Algebra k A] [Module.Finite k A] :
    ∃ P : Subalgebra k A,
      Algebra.Etale k P ∧
      (∀ S : Subalgebra k A, Algebra.Etale k S → S ≤ P) ∧
      (∀ x : A, ∃ (n : ℕ) (y : A), y ∈ P ∧ IsNilpotent (x ^ ringExpChar k ^ n - y)) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_exists_subalgebra_etale_forall_le_forall_exists_pow_expChar_pow_sub_isNilpotent.solution

end
