import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Geometrically.Integral
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.ChartedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Geometrically.Irreducible
import Mathlib.AlgebraicGeometry.Geometrically.Reduced
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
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
import Mathlib.Geometry.Manifold.StructureGroupoid
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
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
import Mathlib.Order.Category.BddLat
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.IsLocalHomeomorph
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_isClosedImmersion_isPullback_of_forall_iff_of_openCover

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry
open CategoryTheory.Limits TopologicalSpace

namespace CZG

variable {X : Scheme.{u}} {ι : Type u} (U : ι → Scheme.{u}) (g : ∀ i, U i ⟶ X) [∀ i, IsOpenImmersion (g i)]
  [∀ i, QuasiCompact (g i)]
  (Z : ι → Scheme.{u}) (z : ∀ i, Z i ⟶ U i) [∀ i, IsClosedImmersion (z i)]

noncomputable abbrev J (i : ι) : X.IdealSheafData := (z i ≫ g i).ker

theorem vanish {T : Scheme.{u}} (q : T ⟶ X) (V : X.affineOpens) (s : Γ(X, V))
    (hcov : ∀ x : ↥(q ⁻¹ᵁ V.1), ∃ (i : ι) (W : T.Opens), x.1 ∈ W ∧ s ∈ (J U g Z z i).ideal V ∧
      ∃ Q : (W : Scheme.{u}) ⟶ Z i, W.ι ≫ q = Q ≫ z i ≫ g i) :
    q.app V s = 0 := by
  classical
  choose i W hxW hs hQ using hcov
  choose Q hQ using hQ
  refine TopCat.Sheaf.eq_of_locally_eq' T.sheaf
    (fun x : ↥(q ⁻¹ᵁ V.1) => (W x).ι ''ᵁ ((W x).ι ⁻¹ᵁ (q ⁻¹ᵁ V.1))) (q ⁻¹ᵁ V.1)
    (fun x => homOfLE (x := (W x).ι ''ᵁ ((W x).ι ⁻¹ᵁ (q ⁻¹ᵁ V.1))) (y := q ⁻¹ᵁ V.1)
      (by rintro _ ⟨w, hw, rfl⟩; exact hw)) ?_ (q.app V s) 0 (fun x => ?_)
  · intro y hy
    refine Opens.mem_iSup.mpr ⟨⟨y, hy⟩, ?_⟩
    exact ⟨⟨y, hxW ⟨y, hy⟩⟩, hy, rfl⟩
  · rw [map_zero]
    have h1 : ((z (i x) ≫ g (i x)).app V).hom s = 0 := by
      have := hs x
      rw [Scheme.Hom.ker_apply] at this
      exact this
    have h2 : (((W x).ι ≫ q).app V).hom s = 0 := by
      rw [Scheme.Hom.congr_app (hQ x) V, Scheme.Hom.comp_app (Q x) (z (i x) ≫ g (i x))]
      change (((W x : T.Opens) : Scheme.{u}).presheaf.map _).hom
        (((Q x).app _).hom ((((z (i x) ≫ g (i x)).app V)).hom s)) = 0
      rw [h1, map_zero, map_zero]
    have h3 : ((W x).ι.app (q ⁻¹ᵁ V.1)).hom ((q.app V).hom s) = 0 := by
      simp only [Scheme.Hom.comp_app, CommRingCat.hom_comp, RingHom.comp_apply] at h2
      exact h2
    rw [Scheme.Opens.ι_app] at h3
    exact h3

theorem biInf_le (hagree : ∀ (i j : ι) {T : Scheme.{u}} (Pᵢ : T ⟶ U i) (Pⱼ : T ⟶ U j),
      Pᵢ ≫ g i = Pⱼ ≫ g j → ((∃ Q : T ⟶ Z i, Q ≫ z i = Pᵢ) ↔ (∃ Q : T ⟶ Z j, Q ≫ z j = Pⱼ)))
    (V : X.affineOpens) (c : Set ι) (hc : (V.1 : Set X) ⊆ ⋃ i ∈ c, Set.range (g i).base) (j : ι) :
    (⨅ i ∈ c, (J U g Z z i).ideal V) ≤ (J U g Z z j).ideal V := by
  intro s hs
  rw [Scheme.Hom.ker_apply, RingHom.mem_ker]
  apply vanish U g Z z (z j ≫ g j) V s
  intro x
  have hxV : (z j ≫ g j).base x.1 ∈ (V.1 : Set X) := x.2
  obtain ⟨i, hi⟩ := Set.mem_iUnion.mp (hc hxV)
  obtain ⟨hic, hxi⟩ := Set.mem_iUnion.mp hi
  refine ⟨i, (z j ≫ g j) ⁻¹ᵁ (g i).opensRange, hxi, (Submodule.mem_iInf _).mp ((Submodule.mem_iInf _).mp hs i) hic, ?_⟩

  set W : (Z j).Opens := (z j ≫ g j) ⁻¹ᵁ (g i).opensRange
  have hrange : Set.range (W.ι ≫ z j ≫ g j).base ⊆ Set.range (g i).base := by
    rintro _ ⟨w, rfl⟩
    exact w.2
  let Pᵢ : (W : Scheme.{u}) ⟶ U i := IsOpenImmersion.lift (g i) (W.ι ≫ z j ≫ g j) hrange
  have hP : Pᵢ ≫ g i = (W.ι ≫ z j) ≫ g j := by
    rw [IsOpenImmersion.lift_fac, Category.assoc]
  obtain ⟨Q, hQ⟩ := (hagree i j Pᵢ (W.ι ≫ z j) hP).mpr ⟨W.ι, rfl⟩
  refine ⟨Q, ?_⟩
  show W.ι ≫ z j ≫ g j = Q ≫ z i ≫ g i
  rw [← Category.assoc Q, hQ, hP, Category.assoc]

theorem iInf_eq_biInf (hagree : ∀ (i j : ι) {T : Scheme.{u}} (Pᵢ : T ⟶ U i) (Pⱼ : T ⟶ U j),
      Pᵢ ≫ g i = Pⱼ ≫ g j → ((∃ Q : T ⟶ Z i, Q ≫ z i = Pᵢ) ↔ (∃ Q : T ⟶ Z j, Q ≫ z j = Pⱼ)))
    (V : X.affineOpens) (c : Set ι) (hc : (V.1 : Set X) ⊆ ⋃ i ∈ c, Set.range (g i).base) :
    (⨅ i, (J U g Z z i).ideal V) = ⨅ i ∈ c, (J U g Z z i).ideal V :=
  le_antisymm (le_iInf₂ fun i _ => iInf_le _ i) (le_iInf fun j => biInf_le U g Z z hagree V c hc j)

omit Z z in
theorem exists_finite_cover (hcover : ∀ x : ↥X, ∃ i, x ∈ Set.range (g i).base) (V : X.affineOpens) :
    ∃ c : Set ι, c.Finite ∧ (V.1 : Set X) ⊆ ⋃ i ∈ c, Set.range (g i).base := by
  obtain ⟨t, -, htfin, ht⟩ := V.2.isCompact.elim_finite_subcover_image (b := (Set.univ : Set ι))
    (c := fun i => Set.range (g i).base) (fun i _ => (g i).isOpenEmbedding.isOpen_range)
    (fun x _ => by obtain ⟨i, hi⟩ := hcover x; exact Set.mem_iUnion₂.mpr ⟨i, Set.mem_univ _, hi⟩)
  exact ⟨t, htfin, ht⟩

noncomputable def glued (hcover : ∀ x : ↥X, ∃ i, x ∈ Set.range (g i).base)
    (hagree : ∀ (i j : ι) {T : Scheme.{u}} (Pᵢ : T ⟶ U i) (Pⱼ : T ⟶ U j),
      Pᵢ ≫ g i = Pⱼ ≫ g j → ((∃ Q : T ⟶ Z i, Q ≫ z i = Pᵢ) ↔ (∃ Q : T ⟶ Z j, Q ≫ z j = Pⱼ))) :
    X.IdealSheafData where
  ideal V := ⨅ i, (J U g Z z i).ideal V
  map_ideal_basicOpen V f := by
    classical
    obtain ⟨c, hcfin, hc⟩ := exists_finite_cover U g hcover V
    have hc' : ((X.affineBasicOpen f).1 : Set X) ⊆ ⋃ i ∈ c, Set.range (g i).base :=
      fun x hx => hc (X.basicOpen_le f hx)
    rw [iInf_eq_biInf U g Z z hagree V c hc, iInf_eq_biInf U g Z z hagree _ c hc']
    have h1 := congrFun (Scheme.IdealSheafData.ideal_biInf (J U g Z z) hcfin) V
    have h2 := congrFun (Scheme.IdealSheafData.ideal_biInf (J U g Z z) hcfin) (X.affineBasicOpen f)
    simp only [iInf_apply] at h1 h2
    rw [← h1, ← h2]
    exact (⨅ i ∈ c, J U g Z z i).map_ideal_basicOpen V f

theorem glued_ideal (hcover) (hagree) (V : X.affineOpens) :
    (glued U g Z z hcover hagree).ideal V = ⨅ i, (J U g Z z i).ideal V := rfl

theorem glued_le (hcover) (hagree) (i : ι) : glued U g Z z hcover hagree ≤ J U g Z z i :=
  fun V => iInf_le _ i

section glue
variable (hcover : ∀ x : ↥X, ∃ i, x ∈ Set.range (g i).base)
  (hagree : ∀ (i j : ι) {T : Scheme.{u}} (Pᵢ : T ⟶ U i) (Pⱼ : T ⟶ U j),
      Pᵢ ≫ g i = Pⱼ ≫ g j → ((∃ Q : T ⟶ Z i, Q ≫ z i = Pᵢ) ↔ (∃ Q : T ⟶ Z j, Q ≫ z j = Pⱼ)))

theorem glued_ideal_eq_of_le (i : ι) (V : X.affineOpens) (hV : (V.1 : Set X) ⊆ Set.range (g i).base) :
    (glued U g Z z hcover hagree).ideal V = (J U g Z z i).ideal V := by
  rw [glued_ideal, iInf_eq_biInf U g Z z hagree V {i} (by simpa using hV)]
  simp

theorem glued_le_ker {T : Scheme.{u}} (q : T ⟶ X)
    (hq : ∀ (i : ι) (W : T.Opens) (PV : (W : Scheme.{u}) ⟶ U i), W.ι ≫ q = PV ≫ g i →
      ∃ Q : (W : Scheme.{u}) ⟶ Z i, Q ≫ z i = PV) :
    glued U g Z z hcover hagree ≤ q.ker := by
  change _ ≤ Scheme.IdealSheafData.ofIdeals _
  rw [Scheme.IdealSheafData.le_ofIdeals_iff]
  intro V s hs
  change s ∈ RingHom.ker (q.app V).hom
  rw [RingHom.mem_ker]
  apply vanish U g Z z q V s
  intro x
  obtain ⟨i, hi⟩ := hcover (q.base x.1)
  set W : T.Opens := q ⁻¹ᵁ (g i).opensRange
  have hxW : x.1 ∈ W := hi
  have hrange : Set.range (W.ι ≫ q).base ⊆ Set.range (g i).base := by
    rintro _ ⟨w, rfl⟩
    exact w.2
  obtain ⟨Q, hQ⟩ := hq i W (IsOpenImmersion.lift (g i) (W.ι ≫ q) hrange) (IsOpenImmersion.lift_fac _ _ _).symm
  refine ⟨i, W, hxW, (Submodule.mem_iInf _).mp hs i, Q, ?_⟩
  rw [← IsOpenImmersion.lift_fac (g i) (W.ι ≫ q) hrange, ← hQ, Category.assoc]

omit U g Z z hcover hagree in

theorem exists_comp_eq_iff_ker_le {K T : Scheme.{u}} (k : K ⟶ X) [IsClosedImmersion k] (P : T ⟶ X) :
    (∃ Q : T ⟶ K, Q ≫ k = P) ↔ k.ker ≤ P.ker := by
  constructor
  · rintro ⟨Q, rfl⟩
    exact Scheme.Hom.le_ker_comp Q k
  · intro H
    exact ⟨IsClosedImmersion.lift k P H, IsClosedImmersion.lift_fac k P H⟩

theorem isPullback_chart (i : ι) :
    letI I := glued U g Z z hcover hagree
    IsPullback (z i) (IsClosedImmersion.lift I.subschemeι (z i ≫ g i)
      (by rw [Scheme.IdealSheafData.ker_subschemeι]; exact glued_le U g Z z hcover hagree i)) (g i) I.subschemeι := by
  set I := glued U g Z z hcover hagree
  apply AlgebraicGeometry.isPullback_of_isClosedImmersion
  · rw [IsClosedImmersion.lift_fac]
  ·
    rw [Scheme.IdealSheafData.ker_subschemeι]
    apply Scheme.IdealSheafData.ext
    funext W
    have h1 := Scheme.ker_ideal_of_isPullback_of_isOpenImmersion I.subschemeι
      (pullback.fst (g i) I.subschemeι) (pullback.snd (g i) I.subschemeι) (g i)
      (IsPullback.of_hasPullback (g i) I.subschemeι) W
    have hsq : IsPullback (z i) (𝟙 (Z i)) (g i) (z i ≫ g i) :=
      IsOpenImmersion.isPullback _ _ _ _ (by simp) (by
        rw [Scheme.Hom.opensRange_of_isIso (𝟙 (Z i))]
        exact eq_top_iff.mpr fun x _ => show (z i ≫ g i).base x ∈ (g i).opensRange from ⟨(z i).base x, rfl⟩)
    have h2 := Scheme.ker_ideal_of_isPullback_of_isOpenImmersion (z i ≫ g i) (z i) (𝟙 (Z i)) (g i) hsq W
    change (I.comap (g i)).ideal W = (z i).ker.ideal W
    rw [Scheme.IdealSheafData.comap, h1, h2, Scheme.IdealSheafData.ker_subschemeι,
      glued_ideal_eq_of_le U g Z z hcover hagree i]
    rintro _ ⟨w, _, rfl⟩
    exact ⟨w, rfl⟩

end glue

end CZG

theorem solution
    {X : Scheme.{u}} {ι : Type u} (U : ι → Scheme.{u}) (g : ∀ i, U i ⟶ X) [∀ i, IsOpenImmersion (g i)]
    [∀ i, QuasiCompact (g i)]
    (hcover : ∀ x : ↥X, ∃ i, x ∈ Set.range (g i).base)
    (Z : ι → Scheme.{u}) (z : ∀ i, Z i ⟶ U i) [∀ i, IsClosedImmersion (z i)]
    (hagree : ∀ (i j : ι) {T : Scheme.{u}} (Pᵢ : T ⟶ U i) (Pⱼ : T ⟶ U j),
      Pᵢ ≫ g i = Pⱼ ≫ g j → ((∃ Q : T ⟶ Z i, Q ≫ z i = Pᵢ) ↔ (∃ Q : T ⟶ Z j, Q ≫ z j = Pⱼ))) :
    ∃ (K : Scheme.{u}) (k : K ⟶ X), IsClosedImmersion k ∧
      (∀ i, ∃ zK : Z i ⟶ K, IsPullback (z i) zK (g i) k) ∧
      (∀ {T : Scheme.{u}} (P : T ⟶ X), (∃ Q : T ⟶ K, Q ≫ k = P) ↔
        ∀ (i : ι) (V : T.Opens) (PV : (V : Scheme.{u}) ⟶ U i), V.ι ≫ P = PV ≫ g i →
          ∃ Q : (V : Scheme.{u}) ⟶ Z i, Q ≫ z i = PV) ∧
      (∀ (K' : Scheme.{u}) (k' : K' ⟶ X), IsClosedImmersion k' →
        (∀ (i : ι) {T : Scheme.{u}} (P : T ⟶ U i),
          (∃ Q : T ⟶ K', Q ≫ k' = P ≫ g i) ↔ (∃ Q : T ⟶ Z i, Q ≫ z i = P)) →
        ∀ {T : Scheme.{u}} (P : T ⟶ X), (∃ Q : T ⟶ K', Q ≫ k' = P) ↔ (∃ Q : T ⟶ K, Q ≫ k = P)) := by
  classical
  let I := CZG.glued U g Z z hcover hagree
  refine ⟨I.subscheme, I.subschemeι, inferInstance, fun i => ⟨_, CZG.isPullback_chart U g Z z hcover hagree i⟩,
    fun {T} P => ?_, fun K' k' hk' hK' {T} P => ?_⟩
  ·
    constructor
    · rintro ⟨Q, hQ⟩ i V PV hPV
      have hsq := CZG.isPullback_chart U g Z z hcover hagree i
      refine ⟨hsq.lift PV (V.ι ≫ Q) (by rw [← hPV, Category.assoc, hQ]), hsq.lift_fst _ _ _⟩
    · intro hq
      exact (CZG.exists_comp_eq_iff_ker_le I.subschemeι P).mpr
        (by rw [Scheme.IdealSheafData.ker_subschemeι]; exact CZG.glued_le_ker U g Z z hcover hagree P hq)
  ·
    haveI := hk'
    have hker : k'.ker = I := by
      apply le_antisymm
      ·
        intro V
        refine le_iInf fun j => ?_
        obtain ⟨Q, hQ⟩ := (hK' j (z j)).mpr ⟨𝟙 _, Category.id_comp _⟩
        show k'.ker.ideal V ≤ (z j ≫ g j).ker.ideal V
        rw [← hQ]
        exact Scheme.Hom.le_ker_comp Q k' V
      · exact CZG.glued_le_ker U g Z z hcover hagree k' (fun i W PV hPV => (hK' i PV).mp ⟨W.ι, hPV⟩)
    rw [CZG.exists_comp_eq_iff_ker_le k' P, CZG.exists_comp_eq_iff_ker_le I.subschemeι P, hker,
      Scheme.IdealSheafData.ker_subschemeι]

end S_AlgebraicGeometry_exists_isClosedImmersion_isPullback_of_forall_iff_of_openCover
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_isClosedImmersion_isPullback_of_forall_iff_of_openCover.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.exists_isClosedImmersion_isPullback_of_forall_iff_of_openCover
    {X : Scheme.{u}} {ι : Type u} (U : ι → Scheme.{u}) (g : ∀ i, U i ⟶ X) [∀ i, IsOpenImmersion (g i)]
    [∀ i, QuasiCompact (g i)]
    (hcover : ∀ x : ↥X, ∃ i, x ∈ Set.range (g i).base)
    (Z : ι → Scheme.{u}) (z : ∀ i, Z i ⟶ U i) [∀ i, IsClosedImmersion (z i)]
    (hagree : ∀ (i j : ι) {T : Scheme.{u}} (Pᵢ : T ⟶ U i) (Pⱼ : T ⟶ U j),
      Pᵢ ≫ g i = Pⱼ ≫ g j → ((∃ Q : T ⟶ Z i, Q ≫ z i = Pᵢ) ↔ (∃ Q : T ⟶ Z j, Q ≫ z j = Pⱼ))) :
    ∃ (K : Scheme.{u}) (k : K ⟶ X), IsClosedImmersion k ∧
      (∀ i, ∃ zK : Z i ⟶ K, IsPullback (z i) zK (g i) k) ∧
      (∀ {T : Scheme.{u}} (P : T ⟶ X), (∃ Q : T ⟶ K, Q ≫ k = P) ↔
        ∀ (i : ι) (V : T.Opens) (PV : (V : Scheme.{u}) ⟶ U i), V.ι ≫ P = PV ≫ g i →
          ∃ Q : (V : Scheme.{u}) ⟶ Z i, Q ≫ z i = PV) ∧
      (∀ (K' : Scheme.{u}) (k' : K' ⟶ X), IsClosedImmersion k' →
        (∀ (i : ι) {T : Scheme.{u}} (P : T ⟶ U i),
          (∃ Q : T ⟶ K', Q ≫ k' = P ≫ g i) ↔ (∃ Q : T ⟶ Z i, Q ≫ z i = P)) →
        ∀ {T : Scheme.{u}} (P : T ⟶ X), (∃ Q : T ⟶ K', Q ≫ k' = P) ↔ (∃ Q : T ⟶ K, Q ≫ k = P)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_isClosedImmersion_isPullback_of_forall_iff_of_openCover.solution

end
