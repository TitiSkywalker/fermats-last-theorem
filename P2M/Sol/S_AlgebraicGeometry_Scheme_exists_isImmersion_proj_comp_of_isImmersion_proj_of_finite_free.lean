import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.ZariskisMainTheorem
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.Morphisms.FlatDescent
import Mathlib.AlgebraicGeometry.Morphisms.QuasiFinite
import Mathlib.AlgebraicGeometry.Normalization
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Functor
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Proper
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.GrpLimits
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Etale.QuasiFinite
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.MvPolynomial.Ideal
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_ProjSpace
import Theorems.Thm_AlgebraicGeometry_exists_isClosedImmersion_projSpace_pullback_of_isClosedImmersion
import Theorems.Thm_AlgebraicGeometry_ProjSpace_isPullback_map
namespace P2MW.S_AlgebraicGeometry_Scheme_exists_isImmersion_proj_comp_of_isImmersion_proj_of_finite_free

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

attribute [local instance] MvPolynomial.gradedAlgebra

namespace FiniteBaseQPAux

theorem exists_isClosedImmersion_proj_of_finite (S : Type u) [CommRing S] (S' : Type u) [CommRing S'] [Algebra S S']
    [Module.Finite S S'] :
    ∃ (d : ℕ) (j : Spec (CommRingCat.of S') ⟶ Proj (MvPolynomial.homogeneousSubmodule (Fin (d + 1)) S)),
      IsClosedImmersion j ∧ j ≫ ProjSpace.π S d = Spec.map (CommRingCat.ofHom (algebraMap S S')) := by
  classical
  obtain ⟨d, s, hs⟩ := Module.Finite.exists_fin (R := S) (M := S')

  let g : Fin (d + 1) → S' := Fin.cons 1 s
  let ev : MvPolynomial (Fin (d + 1)) S →+* S' := MvPolynomial.eval₂Hom (algebraMap S S') g
  have hev0 : ev (MvPolynomial.X 0) = 1 := by simp [ev, g]
  have hevs : ∀ i : Fin d, ev (MvPolynomial.X i.succ) = s i := by intro i; simp [ev, g]
  have hevC : ∀ r : S, ev (MvPolynomial.C r) = algebraMap S S' r := by intro r; simp [ev]
  have hunit : IsUnit (ev (MvPolynomial.X 0)) := isUnit_iff_exists_inv.mpr ⟨1, by rw [hev0, one_mul]⟩
  let evL : Localization.Away (MvPolynomial.X 0 : MvPolynomial (Fin (d + 1)) S) →+* S' :=
    Localization.awayLift ev (MvPolynomial.X 0) hunit
  let φ : HomogeneousLocalization.Away (MvPolynomial.homogeneousSubmodule (Fin (d + 1)) S) (MvPolynomial.X 0) →+* S' :=
    evL.comp (algebraMap _ (Localization.Away (MvPolynomial.X 0 : MvPolynomial (Fin (d + 1)) S)))
  have hφC : ∀ r : S, φ (algebraMap S _ r) = algebraMap S S' r := by
    intro r
    change evL ((algebraMap S (HomogeneousLocalization.Away (MvPolynomial.homogeneousSubmodule (Fin (d + 1)) S)
      (MvPolynomial.X 0)) r).val) = _
    rw [ProjSpace.val_algebraMap]
    change Localization.awayLift ev (MvPolynomial.X 0) hunit (algebraMap _ _ (MvPolynomial.C r)) = _
    rw [Localization.awayLift, IsLocalization.Away.lift_eq, hevC]
  have hφratio : ∀ i : Fin d, φ (ProjSpace.ratio S d 0 i.succ) = s i := by
    intro i
    change evL (ProjSpace.ratio S d 0 i.succ).val = _
    rw [ProjSpace.ratio, HomogeneousLocalization.Away.val_mk]
    change Localization.awayLift ev (MvPolynomial.X 0) hunit (Localization.mk _ ⟨MvPolynomial.X 0 ^ 1, 1, rfl⟩) = _
    rw [Localization.awayLift_mk ev (MvPolynomial.X 0) _ 1 (by rw [hev0, one_mul]) 1, one_pow, mul_one, hevs]
  have hφsurj : Function.Surjective φ := by
    intro y
    have hy : y ∈ Submodule.span S (Set.range s) := by rw [hs]; exact Submodule.mem_top
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun (R := S)).mp hy
    refine ⟨∑ i, algebraMap S _ (c i) * ProjSpace.ratio S d 0 i.succ, ?_⟩
    rw [map_sum, ← hc]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_mul, hφC, hφratio, Algebra.smul_def]

  let j : Spec (CommRingCat.of S') ⟶ Proj (MvPolynomial.homogeneousSubmodule (Fin (d + 1)) S) :=
    Spec.map (CommRingCat.ofHom φ) ≫
      Proj.awayι (MvPolynomial.homogeneousSubmodule (Fin (d + 1)) S) (MvPolynomial.X 0) (ProjSpace.X_mem_one S d 0) one_pos
  have hjπ : j ≫ ProjSpace.π S d = Spec.map (CommRingCat.ofHom (algebraMap S S')) := by
    simp only [j, Category.assoc]
    rw [ProjSpace.awayι_comp_π, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
    congr 2
    ext r
    exact hφC r
  haveI : IsClosedImmersion (Spec.map (CommRingCat.ofHom φ)) := IsClosedImmersion.spec_of_surjective _ hφsurj
  haveI : Mono j := mono_comp _ _
  haveI : IsFinite (j ≫ ProjSpace.π S d) := by
    rw [hjπ, IsFinite.SpecMap_iff, CommRingCat.hom_ofHom]
    exact RingHom.finite_algebraMap.mpr inferInstance
  haveI : IsFinite j := IsFinite.of_comp j (ProjSpace.π S d)
  refine ⟨d, j, ?_, hjπ⟩
  exact (IsClosedImmersion.iff_isProper_and_mono j).mpr ⟨inferInstance, inferInstance⟩

end FiniteBaseQPAux

open FiniteBaseQPAux in
theorem solution
    (S : Type) [CommRing S] (S' : Type) [CommRing S'] [Algebra S S'] [Module.Finite S S'] [Module.Free S S']
    (X : Scheme.{0}) (πX : X ⟶ Spec (CommRingCat.of S'))
    (hQP : ∃ (qpa : ℕ) (qpι : X ⟶ Proj (MvPolynomial.homogeneousSubmodule (Fin (qpa + 1)) S')),
      IsImmersion qpι ∧ qpι ≫ ProjSpace.π S' qpa = πX) :
    ∃ (qpn : ℕ) (qpι : X ⟶ Proj (MvPolynomial.homogeneousSubmodule (Fin (qpn + 1)) S)),
      IsImmersion qpι ∧ qpι ≫ ProjSpace.π S qpn = πX ≫ Spec.map (CommRingCat.ofHom (algebraMap S S')) := by
  obtain ⟨n, ι, hι, hιπ⟩ := hQP
  haveI := hι
  obtain ⟨d, j, hj, hjπ⟩ := exists_isClosedImmersion_proj_of_finite S S'

  obtain ⟨K, ιK, -, hιK, hιKπ⟩ :=
    AlgebraicGeometry.exists_isClosedImmersion_projSpace_pullback_of_isClosedImmersion
      (ProjSpace.π S n) (Spec.map (CommRingCat.ofHom (algebraMap S S'))) n (𝟙 _) inferInstance (Category.id_comp _)
      d j hj hjπ
  haveI := hιK

  have hpb := AlgebraicGeometry.ProjSpace.isPullback_map S S' n
  let e := hpb.isoPullback
  refine ⟨K, ι ≫ e.hom ≫ ιK, inferInstance, ?_⟩
  rw [Category.assoc, Category.assoc, hιKπ, ← Category.assoc e.hom, hpb.isoPullback_hom_fst,
    hpb.w, ← Category.assoc, hιπ]
