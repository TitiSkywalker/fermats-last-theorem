import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.HopfAlgebra.Quotient
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HopfAlgebra.Convolution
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
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_HopfAlgebra_exists_bialgHom_surjective_comp_eq_id_comp_eq_of_comp_eq_self_of_isLocalRing

set_option autoImplicit false

open scoped TensorProduct

namespace HopfRetract

variable {R : Type*} [CommRing R]
variable {A : Type*} [CommRing A] [HopfAlgebra R A]
variable {C : Type*} [CommRing C] [Algebra R C]
variable (q : A →ₐ[R] C) (i : C →ₐ[R] A) (ε : A →ₐc[R] A)

structure Datum : Prop where
  hqi : ∀ c, q (i c) = c
  hiq : ∀ a, i (q a) = ε a
  hε : ∀ a, ε (ε a) = ε a

variable {q i ε} (H : Datum q i ε)
include H

theorem q_ε (a : A) : q (ε a) = q a := by rw [← H.hiq, H.hqi]

theorem ε_i (c : C) : ε (i c) = i c := by rw [← H.hiq, H.hqi]

noncomputable def reprE (x : A) (hx : ε x = x) : Coalgebra.Repr R x (A × A) where
  index := (Coalgebra.Repr.arbitrary R x).index
  left := fun j => ε ((Coalgebra.Repr.arbitrary R x).left j)
  right := fun j => ε ((Coalgebra.Repr.arbitrary R x).right j)
  eq := by
    have h1 := CoalgHomClass.map_comp_comul_apply ε x
    rw [hx] at h1
    refine Eq.trans ?_ h1
    rw [← (Coalgebra.Repr.arbitrary R x).eq, map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [TensorProduct.map_tmul]
    rfl

private noncomputable def _root_.HopfRetract.comulAlgHom (q : A →ₐ[R] C) (i : C →ₐ[R] A) : C →ₐ[R] C ⊗[R] C :=
  (Algebra.TensorProduct.map q q).comp ((Bialgebra.comulAlgHom R A).comp i)

p2m_export "HopfRetract" "comulAlgHom"

private noncomputable def _root_.HopfRetract.counitAlgHom (i : C →ₐ[R] A) : C →ₐ[R] R := (Bialgebra.counitAlgHom R A).comp i

p2m_export "HopfRetract" "counitAlgHom"
omit H in
theorem counitAlgHom_apply (c : C) : counitAlgHom (R := R) i c = Coalgebra.counit (R := R) (i c) := rfl

omit H in
theorem comulAlgHom_eq_sum' (c : C) {ιrepr : Type*} (repr : Coalgebra.Repr R (i c) ιrepr) :
    comulAlgHom q i c = ∑ j ∈ repr.index, q (repr.left j) ⊗ₜ[R] q (repr.right j) := by
  change Algebra.TensorProduct.map q q (Coalgebra.comul (R := R) (i c)) = _
  rw [← repr.eq, map_sum]
  simp only [Algebra.TensorProduct.map_tmul]

theorem comulAlgHom_q_eq_sum (x : A) {ιrepr : Type*} (repr : Coalgebra.Repr R x ιrepr) :
    comulAlgHom q i (q x) = ∑ j ∈ repr.index, q (repr.left j) ⊗ₜ[R] q (repr.right j) := by
  change Algebra.TensorProduct.map q q (Coalgebra.comul (R := R) (i (q x))) = _
  rw [H.hiq, ← CoalgHomClass.map_comp_comul_apply ε x, ← repr.eq, map_sum, map_sum]
  simp only [TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul]
  refine Finset.sum_congr rfl fun j _ => ?_
  change q (ε (repr.left j)) ⊗ₜ[R] q (ε (repr.right j)) = _
  rw [q_ε H, q_ε H]

noncomputable def reprI (c : C) : Coalgebra.Repr R (i c) (A × A) := reprE (ε := ε) (i c) (ε_i H c)

theorem i_q_left (c : C) (j) : i (q ((reprI H c).left j)) = (reprI H c).left j := by
  rw [H.hiq]; exact H.hε _

theorem i_q_right (c : C) (j) : i (q ((reprI H c).right j)) = (reprI H c).right j := by
  rw [H.hiq]; exact H.hε _

theorem h_rTensor :
    (Algebra.TensorProduct.map (counitAlgHom (R := R) i) (.id R C)).comp (comulAlgHom q i) =
      (Algebra.TensorProduct.lid R C).symm := by
  apply AlgHom.ext
  intro c
  have key := congrArg (TensorProduct.map (LinearMap.id : R →ₗ[R] R) q.toLinearMap)
    (Coalgebra.sum_counit_tmul_eq (reprI H c))
  simp only [map_sum, TensorProduct.map_tmul, LinearMap.id_apply, AlgHom.toLinearMap_apply, H.hqi] at key
  rw [AlgHom.comp_apply, comulAlgHom_eq_sum' c (reprI H c), map_sum]
  simp only [Algebra.TensorProduct.map_tmul, AlgHom.coe_id, id_eq, counitAlgHom_apply, i_q_left H]
  rw [key]
  rfl

theorem h_lTensor :
    (Algebra.TensorProduct.map (.id R C) (counitAlgHom (R := R) i)).comp (comulAlgHom q i) =
      (Algebra.TensorProduct.rid R R C).symm := by
  apply AlgHom.ext
  intro c
  have key := congrArg (TensorProduct.map q.toLinearMap (LinearMap.id : R →ₗ[R] R))
    (Coalgebra.sum_tmul_counit_eq (reprI H c))
  simp only [map_sum, TensorProduct.map_tmul, LinearMap.id_apply, AlgHom.toLinearMap_apply, H.hqi] at key
  rw [AlgHom.comp_apply, comulAlgHom_eq_sum' c (reprI H c), map_sum]
  simp only [Algebra.TensorProduct.map_tmul, AlgHom.coe_id, id_eq, counitAlgHom_apply, i_q_right H]
  rw [key]
  rfl

theorem h_coassoc :
    (Algebra.TensorProduct.assoc R R R C C C).toAlgHom.comp
        ((Algebra.TensorProduct.map (comulAlgHom q i) (.id R C)).comp (comulAlgHom q i)) =
      (Algebra.TensorProduct.map (.id R C) (comulAlgHom q i)).comp (comulAlgHom q i) := by
  apply AlgHom.ext
  intro c
  let a₁ := fun j => Coalgebra.Repr.arbitrary R ((reprI H c).left j)
  let a₂ := fun j => Coalgebra.Repr.arbitrary R ((reprI H c).right j)
  have key := congrArg (TensorProduct.map q.toLinearMap (TensorProduct.map q.toLinearMap q.toLinearMap))
    (Coalgebra.sum_tmul_tmul_eq (reprI H c) a₁ a₂)
  simp only [map_sum, TensorProduct.map_tmul, AlgHom.toLinearMap_apply] at key
  rw [AlgHom.comp_apply, AlgHom.comp_apply, AlgHom.comp_apply, comulAlgHom_eq_sum' c (reprI H c), map_sum, map_sum,
    map_sum]
  simp only [Algebra.TensorProduct.map_tmul, AlgHom.coe_id, id_eq, comulAlgHom_q_eq_sum H _ (a₁ _),
    comulAlgHom_q_eq_sum H _ (a₂ _), TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum]
  exact key

@[reducible] noncomputable def bialgebra : Bialgebra R C :=
  Bialgebra.ofAlgHom (comulAlgHom q i) (counitAlgHom i) (h_coassoc H) (h_rTensor H) (h_lTensor H)

private noncomputable def _root_.HopfRetract.antipode (q : A →ₐ[R] C) (i : C →ₐ[R] A) : C →ₗ[R] C :=
  q.toLinearMap ∘ₗ HopfAlgebraStruct.antipode R ∘ₗ i.toLinearMap

p2m_export "HopfRetract" "antipode"
omit H in
theorem antipode_apply (c : C) : antipode (R := R) q i c = q (HopfAlgebraStruct.antipode R (i c)) := rfl

@[reducible] noncomputable def hopfAlgebra : HopfAlgebra R C :=
  letI := bialgebra H
  { antipode := antipode q i
    mul_antipode_rTensor_comul := by
      apply LinearMap.ext
      intro c
      change LinearMap.mul' R C ((antipode q i).rTensor C (comulAlgHom q i c)) =
        algebraMap R C (Coalgebra.counit (R := R) (i c))
      rw [comulAlgHom_eq_sum' c (reprI H c), map_sum, map_sum]
      simp only [LinearMap.rTensor_tmul, LinearMap.mul'_apply, antipode_apply, i_q_left H, ← map_mul,
        ← map_sum, HopfAlgebra.sum_antipode_mul_eq_algebraMap_counit, AlgHom.commutes]
    mul_antipode_lTensor_comul := by
      apply LinearMap.ext
      intro c
      change LinearMap.mul' R C ((antipode q i).lTensor C (comulAlgHom q i c)) =
        algebraMap R C (Coalgebra.counit (R := R) (i c))
      rw [comulAlgHom_eq_sum' c (reprI H c), map_sum, map_sum]
      simp only [LinearMap.lTensor_tmul, LinearMap.mul'_apply, antipode_apply, i_q_right H, ← map_mul,
        ← map_sum, HopfAlgebra.sum_mul_antipode_eq_algebraMap_counit, AlgHom.commutes] }

theorem isCocomm [Coalgebra.IsCocomm R A] : letI := bialgebra H; Coalgebra.IsCocomm R C := by
  letI := bialgebra H
  refine ⟨?_⟩
  apply LinearMap.ext
  intro c
  change (TensorProduct.comm R C C) (comulAlgHom q i c) = comulAlgHom q i c
  have key := congrArg (TensorProduct.map q.toLinearMap q.toLinearMap) (Coalgebra.comm_comul R (i c))
  rw [← (reprI H c).eq, map_sum, map_sum, map_sum] at key
  simp only [TensorProduct.comm_tmul, TensorProduct.map_tmul, AlgHom.toLinearMap_apply] at key
  rw [comulAlgHom_eq_sum' c (reprI H c), map_sum]
  simp only [TensorProduct.comm_tmul]
  exact key

noncomputable def qBialgHom : letI := bialgebra H; A →ₐc[R] C :=
  letI := bialgebra H
  BialgHom.ofAlgHom q
    (by
      apply AlgHom.ext
      intro a
      change Coalgebra.counit (R := R) (i (q a)) = Coalgebra.counit (R := R) a
      rw [H.hiq]
      exact CoalgHomClass.counit_comp_apply ε a)
    (by
      apply AlgHom.ext
      intro a
      let repr := Coalgebra.Repr.arbitrary R a
      change Algebra.TensorProduct.map q q (Coalgebra.comul (R := R) a) = comulAlgHom q i (q a)
      rw [comulAlgHom_q_eq_sum H a repr, ← repr.eq, map_sum]
      simp only [Algebra.TensorProduct.map_tmul])

noncomputable def iBialgHom : letI := bialgebra H; C →ₐc[R] A :=
  letI := bialgebra H
  BialgHom.ofAlgHom i rfl
    (by
      apply AlgHom.ext
      intro c
      change Algebra.TensorProduct.map i i (comulAlgHom q i c) = Coalgebra.comul (R := R) (i c)
      rw [comulAlgHom_eq_sum' c (reprI H c), map_sum, ← (reprI H c).eq]
      simp only [Algebra.TensorProduct.map_tmul, i_q_left H, i_q_right H])

end HopfRetract

theorem solution
    (R : Type) [CommRing R] [IsLocalRing R]
    (A : Type) [CommRing A] [HopfAlgebra R A] [Coalgebra.IsCocomm R A]
    [Module.Finite R A] [Module.Free R A]
    (ε : A →ₐc[R] A) (hε : ε.comp ε = ε) :
    ∃ (C : Type) (_ : CommRing C) (_ : HopfAlgebra R C) (_ : Coalgebra.IsCocomm R C)
      (_ : Module.Finite R C) (_ : Module.Free R C)
      (q : A →ₐc[R] C) (i : C →ₐc[R] A),
      Function.Surjective q ∧ q.comp i = BialgHom.id R C ∧ i.comp q = ε := by
  classical
  let I : Ideal A := RingHom.ker (ε : A →ₐ[R] A)
  let q : A →ₐ[R] A ⧸ I := Ideal.Quotient.mkₐ R I
  let i : A ⧸ I →ₐ[R] A := Ideal.Quotient.liftₐ I (ε : A →ₐ[R] A) (fun a ha => ha)
  have hεε : ∀ a, ε (ε a) = ε a := fun a => by
    have := DFunLike.congr_fun hε a
    rwa [BialgHom.comp_apply] at this
  have hiq : ∀ a, i (q a) = ε a := fun a => rfl
  have hqi : ∀ c, q (i c) = c := by
    intro c
    obtain ⟨a, rfl⟩ := Ideal.Quotient.mkₐ_surjective R I c
    change Ideal.Quotient.mk I (ε a) = Ideal.Quotient.mk I a
    rw [Ideal.Quotient.eq]
    change ε (ε a - a) = 0
    rw [map_sub, hεε, sub_self]
  have Hd : HopfRetract.Datum q i ε := ⟨hqi, hiq, hεε⟩
  letI : HopfAlgebra R (A ⧸ I) := HopfRetract.hopfAlgebra Hd
  haveI : Coalgebra.IsCocomm R (A ⧸ I) := HopfRetract.isCocomm Hd
  haveI : Module.Finite R (A ⧸ I) := Module.Finite.of_surjective q.toLinearMap (Ideal.Quotient.mkₐ_surjective R I)
  haveI : Module.Projective R (A ⧸ I) :=
    Module.Projective.of_split i.toLinearMap q.toLinearMap (LinearMap.ext hqi)
  haveI : Module.Free R (A ⧸ I) := Module.free_of_flat_of_isLocalRing
  refine ⟨A ⧸ I, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    HopfRetract.qBialgHom Hd, HopfRetract.iBialgHom Hd, Ideal.Quotient.mkₐ_surjective R I, ?_, ?_⟩
  · apply BialgHom.ext
    intro c
    exact hqi c
  · apply BialgHom.ext
    intro a
    exact hiq a

end S_HopfAlgebra_exists_bialgHom_surjective_comp_eq_id_comp_eq_of_comp_eq_self_of_isLocalRing
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_exists_bialgHom_surjective_comp_eq_id_comp_eq_of_comp_eq_self_of_isLocalRing.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem HopfAlgebra.exists_bialgHom_surjective_comp_eq_id_comp_eq_of_comp_eq_self_of_isLocalRing
    (R : Type) [CommRing R] [IsLocalRing R]
    (A : Type) [CommRing A] [HopfAlgebra R A] [Coalgebra.IsCocomm R A]
    [Module.Finite R A] [Module.Free R A]
    (ε : A →ₐc[R] A) (hε : ε.comp ε = ε) :
    ∃ (C : Type) (_ : CommRing C) (_ : HopfAlgebra R C) (_ : Coalgebra.IsCocomm R C)
      (_ : Module.Finite R C) (_ : Module.Free R C)
      (q : A →ₐc[R] C) (i : C →ₐc[R] A),
      Function.Surjective q ∧ q.comp i = BialgHom.id R C ∧ i.comp q = ε := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_exists_bialgHom_surjective_comp_eq_id_comp_eq_of_comp_eq_self_of_isLocalRing.solution

end
