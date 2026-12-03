import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Group.Action.Sigma
import Mathlib.Algebra.Group.Action.Sum
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.PUnit
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Category.Quiv
import Mathlib.CategoryTheory.EffectiveEpi.Comp
import Mathlib.CategoryTheory.ExtremalEpi
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.OfHasFiniteProducts
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Subcategory
import Mathlib.CategoryTheory.Pi.Monoidal
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Graph
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.GrpLimits
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.PathCategory.MorphismProperty
import Mathlib.CategoryTheory.Preadditive.Projective.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.CategoryTheory.Subobject.Lattice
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
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util
import Definitions.Def_Compat_Mathlib430
namespace P2MW.S_Rep_additive_tensor_ofMulAction_sigma

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000
set_option Elab.async false

p2m_open "CategoryTheory CategoryTheory.MonoidalCategory Module"
open scoped Classical

set_option linter.unusedSimpArgs false

namespace PsiSum

variable {k : Type} [Field k] {G : Type} [Group G]

section split
variable (k G)
variable (X Y : Type) [MulAction G X] [MulAction G Y]

lemma lcomapDomain_inl_single_inl (x : X) (r : k) :
    Finsupp.lcomapDomain (M := k) (R := k) (Sum.inl : X → X ⊕ Y) Sum.inl_injective
      (Finsupp.single (Sum.inl x) r) = Finsupp.single x r := by
  ext a; simp [Finsupp.lcomapDomain, Finsupp.comapDomain_apply, Finsupp.single_apply]

lemma lcomapDomain_inl_single_inr (y : Y) (r : k) :
    Finsupp.lcomapDomain (M := k) (R := k) (Sum.inl : X → X ⊕ Y) Sum.inl_injective
      (Finsupp.single (Sum.inr y) r) = 0 := by
  ext a; simp [Finsupp.lcomapDomain, Finsupp.comapDomain_apply, Finsupp.single_apply]

lemma lcomapDomain_inr_single_inr (y : Y) (r : k) :
    Finsupp.lcomapDomain (M := k) (R := k) (Sum.inr : Y → X ⊕ Y) Sum.inr_injective
      (Finsupp.single (Sum.inr y) r) = Finsupp.single y r := by
  ext a; simp [Finsupp.lcomapDomain, Finsupp.comapDomain_apply, Finsupp.single_apply]

lemma lcomapDomain_inr_single_inl (x : X) (r : k) :
    Finsupp.lcomapDomain (M := k) (R := k) (Sum.inr : Y → X ⊕ Y) Sum.inr_injective
      (Finsupp.single (Sum.inl x) r) = 0 := by
  ext a; simp [Finsupp.lcomapDomain, Finsupp.comapDomain_apply, Finsupp.single_apply]

noncomputable def inlH : Rep.ofMulActionFinsupp k G X ⟶ Rep.ofMulActionFinsupp k G (X ⊕ Y) :=
  Rep.ofHom ⟨Finsupp.lmapDomain k k Sum.inl, fun g => by
    apply Finsupp.lhom_ext; intro x r
    simp [Representation.ofMulActionFinsupp_single, Finsupp.mapDomain_single]⟩

noncomputable def inrH : Rep.ofMulActionFinsupp k G Y ⟶ Rep.ofMulActionFinsupp k G (X ⊕ Y) :=
  Rep.ofHom ⟨Finsupp.lmapDomain k k Sum.inr, fun g => by
    apply Finsupp.lhom_ext; intro y r
    simp [Representation.ofMulActionFinsupp_single, Finsupp.mapDomain_single]⟩

noncomputable def fstH : Rep.ofMulActionFinsupp k G (X ⊕ Y) ⟶ Rep.ofMulActionFinsupp k G X :=
  Rep.ofHom ⟨Finsupp.lcomapDomain Sum.inl Sum.inl_injective, fun g => by
    apply Finsupp.lhom_ext; rintro (x|y) r
    · simp [Representation.ofMulActionFinsupp_single, lcomapDomain_inl_single_inl]
    · simp [Representation.ofMulActionFinsupp_single, lcomapDomain_inl_single_inr]⟩

noncomputable def sndH : Rep.ofMulActionFinsupp k G (X ⊕ Y) ⟶ Rep.ofMulActionFinsupp k G Y :=
  Rep.ofHom ⟨Finsupp.lcomapDomain Sum.inr Sum.inr_injective, fun g => by
    apply Finsupp.lhom_ext; rintro (x|y) r
    · simp [Representation.ofMulActionFinsupp_single, lcomapDomain_inr_single_inl]
    · simp [Representation.ofMulActionFinsupp_single, lcomapDomain_inr_single_inr]⟩

lemma inl_fst : inlH k G X Y ≫ fstH k G X Y = 𝟙 _ := by
  ext : 2
  apply Finsupp.lhom_ext; intro x r
  simp [inlH, fstH]

lemma inr_snd : inrH k G X Y ≫ sndH k G X Y = 𝟙 _ := by
  ext : 2
  apply Finsupp.lhom_ext; intro x r
  simp [inrH, sndH]

lemma inl_snd : inlH k G X Y ≫ sndH k G X Y = 0 := by
  ext : 2
  apply Finsupp.lhom_ext; intro x r
  simp [inlH, sndH, Rep.zero_hom]

lemma fst_inl_add_snd_inr :
    fstH k G X Y ≫ inlH k G X Y + sndH k G X Y ≫ inrH k G X Y = 𝟙 _ := by
  ext : 2
  apply Finsupp.lhom_ext; rintro (x|y) r
  · simp [inlH, fstH, inrH, sndH, Rep.add_hom]
  · simp [inlH, fstH, inrH, sndH, Rep.add_hom]

end split

abbrev pt : Rep.{0} k G := Rep.trivial k G PUnit.{1}

scoped instance : FiniteDimensional k (pt (k := k) (G := G)) := inferInstanceAs (Module.Finite k PUnit)

lemma epi_to_pt {Y : Rep.{0} k G} (f : Y ⟶ pt) : Epi f :=
  (Rep.epi_iff_surjective f).2 fun _ => ⟨0, Subsingleton.elim _ _⟩

lemma fd_tensor_perm (M : Rep.{0} k G) [FiniteDimensional k M] (X : Type) [MulAction G X]
    [Finite X] : FiniteDimensional k ((M ⊗ Rep.ofMulActionFinsupp k G X : Rep.{0} k G)) := by
  show Module.Finite k (TensorProduct k M (X →₀ k)); infer_instance

noncomputable def tensorPermIso (M : Rep.{0} k G) {A B : Type} [MulAction G A] [MulAction G B]
    (e : A ≃ B) (he : ∀ (g : G) (a : A), e (g • a) = g • e a) :
    (M ⊗ Rep.ofMulActionFinsupp k G A : Rep.{0} k G) ≅ M ⊗ Rep.ofMulActionFinsupp k G B :=
  Rep.mkIso (Representation.Equiv.mk
    (TensorProduct.congr (LinearEquiv.refl k M) (Finsupp.domLCongr e)) (by
      intro g
      apply TensorProduct.ext'
      intro m f
      have hmap : Finsupp.equivMapDomain e (Finsupp.mapDomain (fun x ↦ g • x) f) =
          Finsupp.mapDomain (fun y ↦ g • y) (Finsupp.equivMapDomain e f) := by
        rw [Finsupp.equivMapDomain_eq_mapDomain, Finsupp.equivMapDomain_eq_mapDomain,
          ← Finsupp.mapDomain_comp, ← Finsupp.mapDomain_comp]
        congr 1
        funext x
        exact he g x
      simp [Representation.tprod_apply, Representation.ofMulActionFinsupp_def, hmap]))

section sc
variable (M : Rep.{0} k G) (X Y : Type) [MulAction G X] [MulAction G Y]

noncomputable def sumSC : ShortComplex (Rep.{0} k G) :=
  ShortComplex.mk (M ◁ inlH k G X Y) (M ◁ sndH k G X Y)
    (by rw [← MonoidalCategory.whiskerLeft_comp, inl_snd]; simp)

noncomputable def sumSplitting : (sumSC M X Y).Splitting where
  r := M ◁ fstH k G X Y
  s := M ◁ inrH k G X Y
  f_r := by
    show M ◁ inlH k G X Y ≫ M ◁ fstH k G X Y = 𝟙 _
    rw [← MonoidalCategory.whiskerLeft_comp, inl_fst, MonoidalCategory.whiskerLeft_id]
  s_g := by
    show M ◁ inrH k G X Y ≫ M ◁ sndH k G X Y = 𝟙 _
    rw [← MonoidalCategory.whiskerLeft_comp, inr_snd, MonoidalCategory.whiskerLeft_id]
  id := by
    show M ◁ fstH k G X Y ≫ M ◁ inlH k G X Y + M ◁ sndH k G X Y ≫ M ◁ inrH k G X Y = 𝟙 _
    rw [← MonoidalCategory.whiskerLeft_comp, ← MonoidalCategory.whiskerLeft_comp,
      ← MonoidalPreadditive.whiskerLeft_add, fst_inl_add_snd_inr, MonoidalCategory.whiskerLeft_id]

lemma sumSC_shortExact : (sumSC M X Y).ShortExact := (sumSplitting M X Y).shortExact

end sc

section additive
variable (ψ : Rep.{0} k G → ℤ)
  (hadd : ∀ (X : ShortComplex (Rep.{0} k G)), X.ShortExact → FiniteDimensional k X.X₂ →
    ψ X.X₂ = ψ X.X₁ + ψ X.X₃)
include hadd

lemma additive_pt : ψ pt = 0 := by
  have h := hadd (ShortComplex.mk (𝟙 (pt (k := k) (G := G))) (0 : pt ⟶ pt) (by simp))
    (ShortComplex.ShortExact.mk' ((ShortComplex.exact_iff_epi _ rfl).2 inferInstance)
      inferInstance (epi_to_pt _))
    inferInstance
  simpa using h

lemma additive_iso {A B : Rep.{0} k G} (e : A ≅ B) [FiniteDimensional k B] : ψ A = ψ B := by
  have h := hadd (ShortComplex.mk e.hom (0 : B ⟶ pt) (by simp))
    (ShortComplex.ShortExact.mk' ((ShortComplex.exact_iff_epi _ rfl).2 inferInstance)
      inferInstance (epi_to_pt _)) ‹_›
  rw [additive_pt ψ hadd] at h
  simpa using h.symm

variable (M : Rep.{0} k G) [FiniteDimensional k M]

lemma additive_sum (X Y : Type) [MulAction G X] [MulAction G Y] [Finite X] [Finite Y] :
    ψ (M ⊗ Rep.ofMulActionFinsupp k G (X ⊕ Y)) =
      ψ (M ⊗ Rep.ofMulActionFinsupp k G X) + ψ (M ⊗ Rep.ofMulActionFinsupp k G Y) :=
  hadd (sumSC M X Y) (sumSC_shortExact M X Y) (fd_tensor_perm M (X ⊕ Y))

lemma additive_equiv {A B : Type} [MulAction G A] [MulAction G B] [Finite B] (e : A ≃ B)
    (he : ∀ (g : G) (a : A), e (g • a) = g • e a) :
    ψ (M ⊗ Rep.ofMulActionFinsupp k G A) = ψ (M ⊗ Rep.ofMulActionFinsupp k G B) := by
  haveI := fd_tensor_perm M B
  exact additive_iso ψ hadd (tensorPermIso M e he)

lemma additive_empty (E : Type) [MulAction G E] [IsEmpty E] :
    ψ (M ⊗ Rep.ofMulActionFinsupp k G E) = 0 := by
  have h1 := additive_sum ψ hadd M E E
  have h2 : ψ (M ⊗ Rep.ofMulActionFinsupp k G (E ⊕ E)) = ψ (M ⊗ Rep.ofMulActionFinsupp k G E) :=
    additive_equiv ψ hadd M (Equiv.sumEmpty E E) (fun _ a => isEmptyElim a)
  omega

end additive

def sigmaOptionEquiv {α : Type} (X : Option α → Type) :
    (Σ o : Option α, X o) ≃ (X none ⊕ Σ a : α, X (some a)) where
  toFun p := match p with
    | ⟨none, x⟩ => Sum.inl x
    | ⟨some a, x⟩ => Sum.inr ⟨a, x⟩
  invFun s := match s with
    | Sum.inl x => ⟨none, x⟩
    | Sum.inr ⟨a, x⟩ => ⟨some a, x⟩
  left_inv := by rintro ⟨_ | a, x⟩ <;> rfl
  right_inv := by rintro (x | ⟨a, x⟩) <;> rfl

theorem sigma_aux (ψ : Rep.{0} k G → ℤ)
    (hadd : ∀ (X : ShortComplex (Rep.{0} k G)), X.ShortExact → FiniteDimensional k X.X₂ →
      ψ X.X₂ = ψ X.X₁ + ψ X.X₃)
    (M : Rep.{0} k G) [FiniteDimensional k M] (ι : Type) [Fintype ι] :
    ∀ (X : ι → Type) [∀ i, MulAction G (X i)] [∀ i, Finite (X i)],
      ψ (M ⊗ Rep.ofMulActionFinsupp k G (Σ i, X i)) = ∑ i, ψ (M ⊗ Rep.ofMulActionFinsupp k G (X i)) := by
  refine Fintype.induction_empty_option
    (P := fun (α : Type) [Fintype α] => ∀ (X : α → Type) [∀ i, MulAction G (X i)]
      [∀ i, Finite (X i)],
      ψ (M ⊗ Rep.ofMulActionFinsupp k G (Σ i, X i)) = ∑ i, ψ (M ⊗ Rep.ofMulActionFinsupp k G (X i))) ?_ ?_ ?_ ι
  ·
    intro α β _ e ih X _ _
    letI : Fintype α := Fintype.ofEquiv β e.symm
    have h1 := ih (fun a => X (e a))
    have h2 : ψ (M ⊗ Rep.ofMulActionFinsupp k G (Σ a, X (e a))) = ψ (M ⊗ Rep.ofMulActionFinsupp k G (Σ b, X b)) :=
      additive_equiv ψ hadd M (Equiv.sigmaCongrLeft e) (by rintro g ⟨a, x⟩; rfl)
    rw [← h2, h1]
    exact Fintype.sum_equiv e _ _ (fun a => rfl)
  ·
    intro X _ _
    rw [additive_empty ψ hadd M]
    simp
  ·
    intro α _ ih X _ _
    rw [additive_equiv ψ hadd M (sigmaOptionEquiv X) (by rintro g ⟨_ | a, x⟩ <;> rfl),
      additive_sum ψ hadd M, ih (fun a => X (some a)), Fintype.sum_option]

end PsiSum
p2m_reactivate "P2MW.S_Rep_additive_tensor_ofMulAction_sigma.PsiSum"

theorem solution
    {k : Type} [Field k] {G : Type} [Group G]
    (ψ : Rep.{0} k G → ℤ)
    (hadd : ∀ (X : ShortComplex (Rep.{0} k G)), X.ShortExact →
      FiniteDimensional k X.X₂ → ψ X.X₂ = ψ X.X₁ + ψ X.X₃)
    (M : Rep.{0} k G) [FiniteDimensional k M]
    {ι : Type} [Fintype ι] (X : ι → Type) [∀ i, MulAction G (X i)] [∀ i, Finite (X i)] :
    ψ (M ⊗ Rep.ofMulActionFinsupp k G (Σ i, X i)) = ∑ i, ψ (M ⊗ Rep.ofMulActionFinsupp k G (X i)) :=
  PsiSum.sigma_aux ψ hadd M ι X
