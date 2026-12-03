import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Polynomial.Eval.Irreducible
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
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
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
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
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_FiniteField_exists_subring_complex_isMaximal_span_natCast_ringHom

set_option autoImplicit false

namespace FiniteFieldSubringComplex

open Polynomial

theorem eval₂_map_intCast {S T : Type*} [CommRing S] [CommRing T] (P : ℤ[X]) (c : ℤ →+* S)
    (i : S →+* T) (x : T) : (P.map c).eval₂ i x = P.eval₂ (Int.castRingHom T) x := by
  rw [eval₂_map, RingHom.ext_int (i.comp c) (Int.castRingHom T)]

end FiniteFieldSubringComplex

open Polynomial FiniteFieldSubringComplex in
theorem solution
    (p : ℕ) [Fact p.Prime] (k : Type*) [Field k] [Finite k] [CharP k p] :
    ∃ (A : Subring ℂ) (_ : (Ideal.span ({(p : A)} : Set A)).IsMaximal),
      Nonempty (k →+* A ⧸ Ideal.span ({(p : A)} : Set A)) := by
  classical
  have hp : p.Prime := Fact.out

  letI : Algebra (ZMod p) k := ZMod.algebra k p
  obtain ⟨θ, hθ⟩ := Field.exists_primitive_element_of_finite_top (ZMod p) k
  have hθint : IsIntegral (ZMod p) θ := IsIntegral.of_finite (ZMod p) θ
  set Q : (ZMod p)[X] := minpoly (ZMod p) θ with hQdef
  have hQirr : Irreducible Q := minpoly.irreducible hθint
  have hQmon : Q.Monic := minpoly.monic hθint
  let ek : AdjoinRoot Q ≃ₐ[ZMod p] k :=
    (IntermediateField.adjoinRootEquivAdjoin (ZMod p) hθint).trans
      ((IntermediateField.equivOfEq hθ).trans IntermediateField.topEquiv)

  have hcast : Function.Surjective (Int.castRingHom (ZMod p)) := ZMod.ringHom_surjective _
  have hlifts : Q ∈ Polynomial.lifts (Int.castRingHom (ZMod p)) :=
    (Polynomial.mem_lifts Q).mpr (Polynomial.map_surjective _ hcast Q)
  obtain ⟨P, hPQ, hPdeg, hPmon⟩ := Polynomial.lifts_and_degree_eq_and_monic hlifts hQmon

  have hPirr : Irreducible P :=
    Polynomial.Monic.irreducible_of_irreducible_map (Int.castRingHom (ZMod p)) P hPmon (hPQ ▸ hQirr)

  have hdegC : (P.map (Int.castRingHom ℂ)).degree ≠ 0 := by
    rw [hPmon.degree_map, hPdeg]
    exact (minpoly.degree_pos hθint).ne'
  obtain ⟨α, hα⟩ := IsAlgClosed.exists_root (P.map (Int.castRingHom ℂ)) hdegC
  have hαeval : P.eval₂ (Int.castRingHom ℂ) α = 0 := by
    have := hα.eq_zero
    rwa [eval_map] at this
  have hαaeval : Polynomial.aeval α P = 0 := by
    rw [aeval_def]
    convert hαeval
    rfl
    rfl
  have hαint : IsIntegral ℤ α := ⟨P, hPmon, hαeval⟩

  have hmin : minpoly ℤ α = P := by
    have hdvd : minpoly ℤ α ∣ P := minpoly.isIntegrallyClosed_dvd hαint hαaeval
    have hirr : Irreducible (minpoly ℤ α) := (minpoly.prime_of_isIntegrallyClosed hαint).irreducible
    exact Polynomial.eq_of_monic_of_associated (minpoly.monic hαint) hPmon (hirr.associated_of_dvd hPirr hdvd)

  let A' : Subalgebra ℤ ℂ := Algebra.adjoin ℤ ({α} : Set ℂ)
  have e₁ : AdjoinRoot P ≃ₐ[ℤ] A' := hmin ▸ minpoly.equivAdjoin hαint

  let I₀ : Ideal ℤ := Ideal.span ({(p : ℤ)} : Set ℤ)
  haveI hI₀max : I₀.IsMaximal :=
    PrincipalIdealRing.isMaximal_of_irreducible (Nat.prime_iff_prime_int.mp hp).irreducible
  letI : Field (ℤ ⧸ I₀) := Ideal.Quotient.field I₀
  let e₀ : ℤ ⧸ I₀ ≃+* ZMod p := Int.quotientSpanNatEquivZMod p
  have hPmap : (P.map (Ideal.Quotient.mk I₀)).map (e₀ : ℤ ⧸ I₀ →+* ZMod p) = Q := by
    rw [Polynomial.map_map, RingHom.ext_int ((e₀ : ℤ ⧸ I₀ →+* ZMod p).comp (Ideal.Quotient.mk I₀))
      (Int.castRingHom (ZMod p)), hPQ]
  have hPbar : Irreducible (P.map (Ideal.Quotient.mk I₀)) := by
    have h : Irreducible (Polynomial.mapEquiv e₀ (P.map (Ideal.Quotient.mk I₀))) := by
      rw [Polynomial.mapEquiv_apply, hPmap]
      exact hQirr
    exact (MulEquiv.irreducible_iff (Polynomial.mapEquiv e₀)).mp h
  haveI : Fact (Irreducible (P.map (Ideal.Quotient.mk I₀))) := ⟨hPbar⟩

  have hF1 : IsField (AdjoinRoot P ⧸ I₀.map (AdjoinRoot.of P)) :=
    MulEquiv.isField (Field.toIsField (AdjoinRoot (P.map (Ideal.Quotient.mk I₀))))
      (AdjoinRoot.quotEquivQuotMap P I₀).toMulEquiv

  have hJ : Ideal.span ({(p : A')} : Set A') = (I₀.map (AdjoinRoot.of P)).map (e₁ : AdjoinRoot P →+* A') := by
    rw [Ideal.map_map, Ideal.map_span, Set.image_singleton, map_natCast]
  have hF2 : IsField (A' ⧸ Ideal.span ({(p : A')} : Set A')) :=
    MulEquiv.isField hF1 (Ideal.quotientEquiv _ _ (e₁ : AdjoinRoot P ≃+* A') hJ).symm.toMulEquiv
  have hmaxA' : (Ideal.span ({(p : A')} : Set A')).IsMaximal := Ideal.Quotient.maximal_of_isField _ hF2

  let J : Ideal A' := Ideal.span ({(p : A')} : Set A')
  have hker : ∀ a ∈ I₀, Int.castRingHom (A' ⧸ J) a = 0 := by
    intro a ha
    obtain ⟨b, rfl⟩ := Ideal.mem_span_singleton'.mp ha
    rw [map_mul, map_natCast, ← map_natCast (Ideal.Quotient.mk J) p,
      Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton_self _), mul_zero]
  let i : ZMod p →+* A' ⧸ J := (Ideal.Quotient.lift I₀ (Int.castRingHom (A' ⧸ J)) hker).comp
    (e₀.symm : ZMod p →+* ℤ ⧸ I₀)
  let αA : A' := ⟨α, Algebra.subset_adjoin (Set.mem_singleton α)⟩
  have hαA : P.eval₂ (Int.castRingHom A') αA = 0 := by
    apply Subtype.val_injective
    have h := Polynomial.hom_eval₂ P (Int.castRingHom A') (A'.val : A' →+* ℂ) αA
    rw [RingHom.ext_int ((A'.val : A' →+* ℂ).comp (Int.castRingHom A')) (Int.castRingHom ℂ)] at h
    show (A'.val : A' →+* ℂ) (P.eval₂ (Int.castRingHom A') αA) = ((0 : A') : ℂ)
    rw [h]
    exact hαeval
  have hroot : Q.eval₂ i (Ideal.Quotient.mk J αA) = 0 := by
    rw [← hPQ, eval₂_map_intCast,
      ← RingHom.ext_int ((Ideal.Quotient.mk J).comp (Int.castRingHom A')) (Int.castRingHom (A' ⧸ J)),
      ← Polynomial.hom_eval₂, hαA, map_zero]
  let Φ : AdjoinRoot Q →+* A' ⧸ J := AdjoinRoot.lift i (Ideal.Quotient.mk J αA) hroot
  exact ⟨A'.toSubring, hmaxA', ⟨Φ.comp (ek.symm : k →+* AdjoinRoot Q)⟩⟩

end S_FiniteField_exists_subring_complex_isMaximal_span_natCast_ringHom
end P2MW

-- merged from Theorems/Thm_FiniteField_exists_subring_complex_isMaximal_span_natCast_ringHom.lean
section
set_option autoImplicit false

theorem FiniteField.exists_subring_complex_isMaximal_span_natCast_ringHom
    (p : ℕ) [Fact p.Prime] (k : Type*) [Field k] [Finite k] [CharP k p] :
    ∃ (A : Subring ℂ) (_ : (Ideal.span ({(p : A)} : Set A)).IsMaximal),
      Nonempty (k →+* A ⧸ Ideal.span ({(p : A)} : Set A)) := by p2m_exact_reverting @_root_.P2MW.S_FiniteField_exists_subring_complex_isMaximal_span_natCast_ringHom.solution

end
