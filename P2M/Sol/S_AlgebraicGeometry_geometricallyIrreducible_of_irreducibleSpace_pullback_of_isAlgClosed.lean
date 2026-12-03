import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Geometrically.Irreducible
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.TensorProduct.Nontrivial
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Sol.S_AlgebraicGeometry_GeometricallyIrreducible_of_irreducibleSpace_of_isAlgClosed

namespace P2MW.S_AlgebraicGeometry_geometricallyIrreducible_of_irreducibleSpace_pullback_of_isAlgClosed

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TensorProduct

universe u

namespace H2a2N2

theorem surjective_specMap_of_field {L M : Type u} [Field L] [Field M] (i : L →+* M) :
    Surjective (Spec.map (CommRingCat.ofHom i)) :=
  ⟨fun _ => ⟨IsLocalRing.closedPoint M, Subsingleton.elim _ _⟩⟩

theorem main {K : Type u} [Field K] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of K))
    (k : Type u) [Field k] [Algebra K k] [IsAlgClosed k]
    [IrreducibleSpace ↑(pullback f (Spec.map (CommRingCat.ofHom (algebraMap K k))))] :
    GeometricallyIrreducible f := by

  haveI hk : GeometricallyIrreducible (pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap K k)))) :=
    AlgebraicGeometry.GeometricallyIrreducible.of_irreducibleSpace_of_isAlgClosed _
  refine ⟨fun L _ y Z fst snd h => ?_⟩
  obtain ⟨φ, rfl⟩ := Spec.map_surjective y
  letI : Algebra K L := φ.hom.toAlgebra

  haveI : Nontrivial (L ⊗[K] k) :=
    Algebra.TensorProduct.nontrivial_of_algebraMap_injective_of_isDomain K L k
      (algebraMap K L).injective (algebraMap K k).injective
  obtain ⟨m, hm⟩ := Ideal.exists_maximal (L ⊗[K] k)
  letI : Field ((L ⊗[K] k) ⧸ m) := Ideal.Quotient.field m
  let iL : L →+* (L ⊗[K] k) ⧸ m := (Ideal.Quotient.mk m).comp Algebra.TensorProduct.includeLeftRingHom
  let ik : k →+* (L ⊗[K] k) ⧸ m := (Ideal.Quotient.mk m).comp (Algebra.TensorProduct.includeRight (R := K) (A := L)).toRingHom
  have hcompat : iL.comp φ.hom = ik.comp (algebraMap K k) := by
    ext a
    show Ideal.Quotient.mk m (algebraMap K L a ⊗ₜ[K] (1 : k)) = Ideal.Quotient.mk m ((1 : L) ⊗ₜ[K] algebraMap K k a)
    rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, TensorProduct.smul_tmul, TensorProduct.tmul_smul]
  let yL : Spec (CommRingCat.of ((L ⊗[K] k) ⧸ m)) ⟶ Spec (CommRingCat.of L) := Spec.map (CommRingCat.ofHom iL)
  let yk : Spec (CommRingCat.of ((L ⊗[K] k) ⧸ m)) ⟶ Spec (CommRingCat.of k) := Spec.map (CommRingCat.ofHom ik)
  have hy : yL ≫ Spec.map φ = yk ≫ Spec.map (CommRingCat.ofHom (algebraMap K k)) := by
    show Spec.map (CommRingCat.ofHom iL) ≫ Spec.map φ = Spec.map (CommRingCat.ofHom ik) ≫ Spec.map (CommRingCat.ofHom (algebraMap K k))
    rw [← Spec.map_comp, ← Spec.map_comp, ← CommRingCat.ofHom_hom φ, ← CommRingCat.ofHom_comp, ← CommRingCat.ofHom_comp, hcompat]

  let fk := pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap K k)))
  haveI : IrreducibleSpace ↥(pullback fk yk) :=
    hk.geometrically_irreducibleSpace yk _ _ (IsPullback.of_hasPullback fk yk)

  have houter : IsPullback (pullback.fst fk yk ≫ pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap K k))))
      (pullback.snd fk yk) f (yL ≫ Spec.map φ) := by
    rw [hy]
    exact (IsPullback.of_hasPullback fk yk).paste_horiz (IsPullback.of_hasPullback f _)
  let t : pullback fk yk ⟶ Z := h.lift (pullback.fst fk yk ≫ pullback.fst f _) (pullback.snd fk yk ≫ yL)
    (by simpa only [Category.assoc] using houter.w)
  have ht₁ : t ≫ fst = pullback.fst fk yk ≫ pullback.fst f _ := h.lift_fst _ _ _
  have ht₂ : t ≫ snd = pullback.snd fk yk ≫ yL := h.lift_snd _ _ _
  have hsq : IsPullback t (pullback.snd fk yk) snd yL :=
    IsPullback.of_right (by rw [ht₁]; exact houter) ht₂ h
  haveI := surjective_specMap_of_field iL
  haveI : Surjective t := MorphismProperty.of_isPullback (P := @Surjective) hsq.flip (inferInstance : Surjective yL)
  exact t.surjective.irreducibleSpace t.continuous

end H2a2N2

theorem solution
    {K : Type u} [Field K] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of K))
    (k : Type u) [Field k] [Algebra K k] [IsAlgClosed k]
    [IrreducibleSpace ↑(pullback f (Spec.map (CommRingCat.ofHom (algebraMap K k))))] :
    GeometricallyIrreducible f :=
  H2a2N2.main f k

end S_AlgebraicGeometry_geometricallyIrreducible_of_irreducibleSpace_pullback_of_isAlgClosed
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_geometricallyIrreducible_of_irreducibleSpace_pullback_of_isAlgClosed.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.geometricallyIrreducible_of_irreducibleSpace_pullback_of_isAlgClosed
    {K : Type u} [Field K] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of K))
    (k : Type u) [Field k] [Algebra K k] [IsAlgClosed k]
    [IrreducibleSpace ↑(pullback f (Spec.map (CommRingCat.ofHom (algebraMap K k))))] :
    GeometricallyIrreducible f := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_geometricallyIrreducible_of_irreducibleSpace_pullback_of_isAlgClosed.solution

end
