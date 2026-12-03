import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Geometrically.Basic
import Mathlib.AlgebraicGeometry.IdealSheaf.Functorial
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_maximalIdeal_stalk_pullback_eq_map_stalkMap_fst_sup_map_stalkMap_snd_of_section

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry TensorProduct

namespace ProdCotangentSpec

lemma map_maximalIdeal_of_iso {R S : CommRingCat.{u}} [IsLocalRing R] [IsLocalRing S] (e : R ≅ S) :
    (IsLocalRing.maximalIdeal R).map e.hom.hom = IsLocalRing.maximalIdeal S := by
  have hsurj : Function.Surjective e.hom.hom := e.commRingCatIsoToRingEquiv.surjective
  have hcomap : (IsLocalRing.maximalIdeal S).comap e.hom.hom = IsLocalRing.maximalIdeal R := by
    ext r
    simp only [Ideal.mem_comap, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, not_iff_not]
    constructor
    · intro hu
      have := hu.map e.inv.hom
      rwa [← CommRingCat.comp_apply, Iso.hom_inv_id, CommRingCat.id_apply] at this
    · exact fun hu ↦ hu.map _
  rw [← hcomap, Ideal.map_comap_of_surjective _ hsurj]

lemma map_stalk_eq {R₁ S₁ R₂ S₂ : CommRingCat.{u}} [IsLocalRing R₁] [IsLocalRing R₂]
    (u : R₁ ⟶ S₁) (v : R₂ ⟶ S₂) (eL : R₁ ≅ R₂) (eR : S₁ ≅ S₂) (h : eL.hom ≫ v ≫ eR.inv = u) :
    (IsLocalRing.maximalIdeal R₁).map u.hom =
      ((IsLocalRing.maximalIdeal R₂).map v.hom).map eR.inv.hom := by
  rw [← h, CommRingCat.hom_comp, CommRingCat.hom_comp, ← Ideal.map_map, ← Ideal.map_map,
    map_maximalIdeal_of_iso eL]

variable {k : Type u} [Field k] {A B : Type u} [CommRing A] [CommRing B] [Algebra k A] [Algebra k B]
  (εA : A →ₐ[k] k) (εB : B →ₐ[k] k)

noncomputable def ε : A ⊗[k] B →ₐ[k] k :=
  Algebra.TensorProduct.lift εA εB (fun _ _ ↦ Commute.all _ _)

lemma εA_surjective : Function.Surjective εA := fun c ↦ ⟨algebraMap k A c, by simp⟩
lemma εB_surjective : Function.Surjective εB := fun c ↦ ⟨algebraMap k B c, by simp⟩

lemma ε_eq_comp : (ε εA εB : A ⊗[k] B →ₐ[k] k) =
    (Algebra.TensorProduct.lmul' k (S := k)).comp (Algebra.TensorProduct.map εA εB) := by
  ext a
  · simp [ε]
  · simp [ε]

theorem ker_ε :
    RingHom.ker (ε εA εB : A ⊗[k] B →ₐ[k] k) =
      (RingHom.ker εA).map (Algebra.TensorProduct.includeLeft : A →ₐ[k] A ⊗[k] B) ⊔
        (RingHom.ker εB).map (Algebra.TensorProduct.includeRight : B →ₐ[k] A ⊗[k] B) := by
  rw [← Algebra.TensorProduct.map_ker εA εB (εA_surjective εA) (εB_surjective εB)]
  ext t
  simp only [RingHom.mem_ker]
  rw [ε_eq_comp]
  change Algebra.TensorProduct.lmul' k (Algebra.TensorProduct.map εA εB t) = 0 ↔ _
  constructor
  · intro h
    have key : ∀ w : k ⊗[k] k, Algebra.TensorProduct.lmul' k (S := k) w =
        Algebra.TensorProduct.lid k k w := by
      intro w
      induction w using TensorProduct.induction_on with
      | zero => simp
      | tmul a b => simp [Algebra.TensorProduct.lmul'_apply_tmul, Algebra.TensorProduct.lid_tmul]
      | add u v hu hv => simp [map_add, hu, hv]
    have hinj : Function.Injective (Algebra.TensorProduct.lmul' k (S := k) : k ⊗[k] k → k) := by
      intro u v huv
      rw [key, key] at huv
      exact (Algebra.TensorProduct.lid k k).injective huv
    exact hinj (by rw [h, map_zero])
  · intro h
    change (Algebra.TensorProduct.map εA εB) t = 0 at h
    rw [h, map_zero]

scoped instance isMaximal_ker_ε : (RingHom.ker (ε εA εB : A ⊗[k] B →ₐ[k] k)).IsMaximal :=
  RingHom.ker_isMaximal_of_surjective _ fun c ↦ ⟨algebraMap k _ c, AlgHom.commutes _ c⟩

noncomputable def qpt : PrimeSpectrum (A ⊗[k] B) :=
  ⟨RingHom.ker (ε εA εB : A ⊗[k] B →ₐ[k] k), inferInstance⟩

lemma comap_includeLeft_ker :
    (RingHom.ker (ε εA εB : A ⊗[k] B →ₐ[k] k)).comap
      (Algebra.TensorProduct.includeLeftRingHom : A →+* A ⊗[k] B) = RingHom.ker εA := by
  ext a
  simp [RingHom.mem_ker, ε, Algebra.TensorProduct.includeLeftRingHom_apply]

lemma comap_includeRight_ker :
    (RingHom.ker (ε εA εB : A ⊗[k] B →ₐ[k] k)).comap
      ((Algebra.TensorProduct.includeRight : B →ₐ[k] A ⊗[k] B).toRingHom) = RingHom.ker εB := by
  ext b
  simp [RingHom.mem_ker, ε]

noncomputable abbrev p₁ : Spec (CommRingCat.of (A ⊗[k] B)) ⟶ Spec (CommRingCat.of A) :=
  Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeLeftRingHom : A →+* A ⊗[k] B))

noncomputable abbrev p₂ : Spec (CommRingCat.of (A ⊗[k] B)) ⟶ Spec (CommRingCat.of B) :=
  Spec.map (CommRingCat.ofHom (R := B) (S := A ⊗[k] B)
    (Algebra.TensorProduct.includeRight : B →ₐ[k] A ⊗[k] B).toRingHom)

set_option backward.isDefEq.respectTransparency false in

theorem maximalIdeal_stalk_eq :
    IsLocalRing.maximalIdeal ((Spec (CommRingCat.of (A ⊗[k] B))).presheaf.stalk (qpt εA εB)) =
      (IsLocalRing.maximalIdeal ((Spec (CommRingCat.of A)).presheaf.stalk (p₁ (k := k) (A := A) (B := B)
          (qpt εA εB)))).map ((p₁ (k := k) (A := A) (B := B)).stalkMap (qpt εA εB)).hom ⊔
      (IsLocalRing.maximalIdeal ((Spec (CommRingCat.of B)).presheaf.stalk (p₂ (k := k) (A := A) (B := B)
          (qpt εA εB)))).map ((p₂ (k := k) (A := A) (B := B)).stalkMap (qpt εA εB)).hom := by
  set q := qpt εA εB with hq
  set T : CommRingCat.{u} := CommRingCat.of (A ⊗[k] B) with hT
  set f₁ : CommRingCat.of A ⟶ T := CommRingCat.ofHom Algebra.TensorProduct.includeLeftRingHom with hf₁
  set f₂ : CommRingCat.of B ⟶ T := CommRingCat.ofHom (R := B) (S := A ⊗[k] B)
    (Algebra.TensorProduct.includeRight : B →ₐ[k] A ⊗[k] B).toRingHom with hf₂
  have h₁ := Scheme.localRingHom_comp_stalkIso f₁ q
  have h₂ := Scheme.localRingHom_comp_stalkIso f₂ q
  change IsLocalRing.maximalIdeal ((Spec T).presheaf.stalk q) =
    (IsLocalRing.maximalIdeal ((Spec (CommRingCat.of A)).presheaf.stalk (q.comap f₁.hom))).map
        ((Spec.map f₁).stalkMap q).hom ⊔
      (IsLocalRing.maximalIdeal ((Spec (CommRingCat.of B)).presheaf.stalk (q.comap f₂.hom))).map
        ((Spec.map f₂).stalkMap q).hom
  rw [map_stalk_eq _ _ _ _ h₁, map_stalk_eq _ _ _ _ h₂]

  have hT : IsLocalRing.maximalIdeal ((Spec T).presheaf.stalk q) =
      (IsLocalRing.maximalIdeal (Localization.AtPrime q.asIdeal)).map (Spec.stalkIso T q).inv.hom :=
    (map_maximalIdeal_of_iso (Spec.stalkIso T q).symm).symm
  rw [hT, ← Localization.AtPrime.map_eq_maximalIdeal]

  have hcore : q.asIdeal.map (algebraMap (A ⊗[k] B) (Localization.AtPrime q.asIdeal)) =
      (IsLocalRing.maximalIdeal (Localization.AtPrime (q.comap f₁.hom).asIdeal)).map
          (Localization.localRingHom (q.comap f₁.hom).asIdeal q.asIdeal f₁.hom rfl) ⊔
        (IsLocalRing.maximalIdeal (Localization.AtPrime (q.comap f₂.hom).asIdeal)).map
          (Localization.localRingHom (q.comap f₂.hom).asIdeal q.asIdeal f₂.hom rfl) := by
    rw [← Localization.AtPrime.map_eq_maximalIdeal, ← Localization.AtPrime.map_eq_maximalIdeal,
      Ideal.map_map, Ideal.map_map]
    erw [IsLocalization.map_comp, IsLocalization.map_comp]
    rw [← Ideal.map_map, ← Ideal.map_map]
    have e₁ : (q.comap f₁.hom).asIdeal.map f₁.hom =
        (RingHom.ker εA).map (Algebra.TensorProduct.includeLeft : A →ₐ[k] A ⊗[k] B) := by
      change ((RingHom.ker (ε εA εB : A ⊗[k] B →ₐ[k] k)).comap
        (Algebra.TensorProduct.includeLeftRingHom : A →+* A ⊗[k] B)).map _ = _
      rw [comap_includeLeft_ker]
      rfl
    have e₂ : (q.comap f₂.hom).asIdeal.map f₂.hom =
        (RingHom.ker εB).map (Algebra.TensorProduct.includeRight : B →ₐ[k] A ⊗[k] B) := by
      change ((RingHom.ker (ε εA εB : A ⊗[k] B →ₐ[k] k)).comap
        ((Algebra.TensorProduct.includeRight : B →ₐ[k] A ⊗[k] B).toRingHom)).map _ = _
      rw [comap_includeRight_ker]
      rfl
    rw [e₁, e₂, ← Ideal.map_sup]
    congr 1
    exact ker_ε εA εB
  rw [hcore, Ideal.map_sup]
  rfl

end ProdCotangentSpec
p2m_reactivate "P2MW.S_AlgebraicGeometry_maximalIdeal_stalk_pullback_eq_map_stalkMap_fst_sup_map_stalkMap_snd_of_section.ProdCotangentSpec"

namespace ProdCotangentSpec

open CategoryTheory.Limits

variable {k : Type u} [Field k] {A B : Type u} [CommRing A] [CommRing B] [Algebra k A] [Algebra k B]
  (εA : A →ₐ[k] k) (εB : B →ₐ[k] k)

lemma transport {P₀ S₀ X₁ X₂ : CommRingCat.{u}} [IsLocalRing P₀] [IsLocalRing S₀] [IsLocalRing X₁]
    [IsLocalRing X₂] (θ : P₀ ⟶ S₀) [IsIso θ] (u₁ : X₁ ⟶ P₀) (u₂ : X₂ ⟶ P₀)
    (h : IsLocalRing.maximalIdeal S₀ = (IsLocalRing.maximalIdeal X₁).map (u₁ ≫ θ).hom ⊔
        (IsLocalRing.maximalIdeal X₂).map (u₂ ≫ θ).hom) :
    IsLocalRing.maximalIdeal P₀ =
      (IsLocalRing.maximalIdeal X₁).map u₁.hom ⊔ (IsLocalRing.maximalIdeal X₂).map u₂.hom := by
  have hbij : Function.Bijective θ.hom := (asIso θ).commRingCatIsoToRingEquiv.bijective
  have hθ : (IsLocalRing.maximalIdeal P₀).map θ.hom = IsLocalRing.maximalIdeal S₀ :=
    map_maximalIdeal_of_iso (asIso θ)
  apply_fun Ideal.comap θ.hom at hθ
  rw [Ideal.comap_map_of_bijective _ hbij] at hθ
  rw [hθ, h, CommRingCat.hom_comp, CommRingCat.hom_comp, ← Ideal.map_map, ← Ideal.map_map,
    ← Ideal.map_sup, Ideal.comap_map_of_bijective _ hbij]

set_option backward.isDefEq.respectTransparency false in

theorem spec_case
    (hx : Spec.map (CommRingCat.ofHom εA.toRingHom) ≫
        Spec.map (CommRingCat.ofHom (algebraMap k A)) = 𝟙 _)
    (hy : Spec.map (CommRingCat.ofHom εB.toRingHom) ≫
        Spec.map (CommRingCat.ofHom (algebraMap k B)) = 𝟙 _) :
    IsLocalRing.maximalIdeal ((pullback (Spec.map (CommRingCat.ofHom (algebraMap k A)))
        (Spec.map (CommRingCat.ofHom (algebraMap k B)))).presheaf.stalk
        (pullback.lift (Spec.map (CommRingCat.ofHom εA.toRingHom))
          (Spec.map (CommRingCat.ofHom εB.toRingHom)) (hx.trans hy.symm) (IsLocalRing.closedPoint k))) =
      (IsLocalRing.maximalIdeal ((Spec (CommRingCat.of A)).presheaf.stalk
          (pullback.fst (Spec.map (CommRingCat.ofHom (algebraMap k A)))
            (Spec.map (CommRingCat.ofHom (algebraMap k B)))
            (pullback.lift (Spec.map (CommRingCat.ofHom εA.toRingHom))
              (Spec.map (CommRingCat.ofHom εB.toRingHom)) (hx.trans hy.symm)
                (IsLocalRing.closedPoint k))))).map
        ((pullback.fst (Spec.map (CommRingCat.ofHom (algebraMap k A)))
            (Spec.map (CommRingCat.ofHom (algebraMap k B)))).stalkMap
          (pullback.lift (Spec.map (CommRingCat.ofHom εA.toRingHom))
            (Spec.map (CommRingCat.ofHom εB.toRingHom)) (hx.trans hy.symm)
              (IsLocalRing.closedPoint k))).hom ⊔
      (IsLocalRing.maximalIdeal ((Spec (CommRingCat.of B)).presheaf.stalk
          (pullback.snd (Spec.map (CommRingCat.ofHom (algebraMap k A)))
            (Spec.map (CommRingCat.ofHom (algebraMap k B)))
            (pullback.lift (Spec.map (CommRingCat.ofHom εA.toRingHom))
              (Spec.map (CommRingCat.ofHom εB.toRingHom)) (hx.trans hy.symm)
                (IsLocalRing.closedPoint k))))).map
        ((pullback.snd (Spec.map (CommRingCat.ofHom (algebraMap k A)))
            (Spec.map (CommRingCat.ofHom (algebraMap k B)))).stalkMap
          (pullback.lift (Spec.map (CommRingCat.ofHom εA.toRingHom))
            (Spec.map (CommRingCat.ofHom εB.toRingHom)) (hx.trans hy.symm)
              (IsLocalRing.closedPoint k))).hom := by

  set fX := Spec.map (CommRingCat.ofHom (algebraMap k A)) with hfX
  set fY := Spec.map (CommRingCat.ofHom (algebraMap k B)) with hfY
  set x := Spec.map (CommRingCat.ofHom εA.toRingHom) with hxdef
  set y := Spec.map (CommRingCat.ofHom εB.toRingHom) with hydef
  let ι : Spec (CommRingCat.of (A ⊗[k] B)) ⟶ pullback fX fY := (pullbackSpecIso k A B).inv
  let σ : Spec (CommRingCat.of k) ⟶ Spec (CommRingCat.of (A ⊗[k] B)) :=
    Spec.map (CommRingCat.ofHom (ε εA εB : A ⊗[k] B →ₐ[k] k).toRingHom)
  have hι₁ : ι ≫ pullback.fst fX fY = p₁ (k := k) (A := A) (B := B) := pullbackSpecIso_inv_fst k A B
  have hι₂ : ι ≫ pullback.snd fX fY = p₂ (k := k) (A := A) (B := B) := pullbackSpecIso_inv_snd k A B
  have hσ₁ : σ ≫ p₁ (k := k) (A := A) (B := B) = x := by
    change Spec.map _ ≫ Spec.map _ = Spec.map _
    rw [← Spec.map_comp]
    congr 1
    ext a
    change (ε εA εB) (a ⊗ₜ 1) = εA a
    simp [ε]
  have hσ₂ : σ ≫ p₂ (k := k) (A := A) (B := B) = y := by
    change Spec.map _ ≫ Spec.map _ = Spec.map _
    rw [← Spec.map_comp]
    congr 1
    ext b
    change (ε εA εB) (1 ⊗ₜ b) = εB b
    simp [ε]
  have hσι : σ ≫ ι = pullback.lift x y (hx.trans hy.symm) := by
    apply pullback.hom_ext
    · rw [pullback.lift_fst, Category.assoc, hι₁, hσ₁]
    · rw [pullback.lift_snd, Category.assoc, hι₂, hσ₂]
  have hσpt : σ (IsLocalRing.closedPoint k) = qpt εA εB := by
    apply PrimeSpectrum.ext
    change Ideal.comap (ε εA εB : A ⊗[k] B →ₐ[k] k).toRingHom (IsLocalRing.closedPoint k).asIdeal = _
    rw [show (IsLocalRing.closedPoint k).asIdeal = ⊥ from
      (IsLocalRing.isField_iff_maximalIdeal_eq.mp (Field.toIsField k)), ← RingHom.ker_eq_comap_bot]
    rfl
  have hz : pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k) = ι (qpt εA εB) := by
    rw [← hσι, Scheme.Hom.comp_apply, hσpt]

  generalize pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k) = z at hz ⊢
  subst hz

  refine transport (ι.stalkMap (qpt εA εB)) _ _ ?_
  rw [← Scheme.Hom.stalkMap_comp, ← Scheme.Hom.stalkMap_comp,
    Scheme.Hom.stalkMap_congr_hom _ _ hι₁, Scheme.Hom.stalkMap_congr_hom _ _ hι₂,
    CommRingCat.hom_comp, CommRingCat.hom_comp, ← Ideal.map_map, ← Ideal.map_map,
    map_maximalIdeal_of_iso, map_maximalIdeal_of_iso]
  exact maximalIdeal_stalk_eq εA εB

end ProdCotangentSpec
p2m_reactivate "P2MW.S_AlgebraicGeometry_maximalIdeal_stalk_pullback_eq_map_stalkMap_fst_sup_map_stalkMap_snd_of_section.ProdCotangentSpec"

namespace ProdCotangentGeneral

open CategoryTheory.Limits ProdCotangentSpec

set_option backward.isDefEq.respectTransparency false in

theorem main {k : Type u} [Field k] {X Y : Scheme.{u}}
    (fX : X ⟶ Spec (CommRingCat.of k)) (fY : Y ⟶ Spec (CommRingCat.of k))
    (x : Spec (CommRingCat.of k) ⟶ X) (hx : x ≫ fX = 𝟙 _)
    (y : Spec (CommRingCat.of k) ⟶ Y) (hy : y ≫ fY = 𝟙 _) :
    IsLocalRing.maximalIdeal ((pullback fX fY).presheaf.stalk
        (pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k))) =
      (IsLocalRing.maximalIdeal (X.presheaf.stalk
          (pullback.fst fX fY (pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k))))).map
        ((pullback.fst fX fY).stalkMap
          (pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k))).hom ⊔
      (IsLocalRing.maximalIdeal (Y.presheaf.stalk
          (pullback.snd fX fY (pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k))))).map
        ((pullback.snd fX fY).stalkMap
          (pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k))).hom := by

  obtain ⟨_, ⟨U', hU, rfl⟩, hxU, -⟩ :=
    X.isBasis_affineOpens.exists_subset_of_mem_open (Set.mem_univ (x (IsLocalRing.closedPoint k)))
      isOpen_univ
  obtain ⟨_, ⟨V', hV, rfl⟩, hyV, -⟩ :=
    Y.isBasis_affineOpens.exists_subset_of_mem_open (Set.mem_univ (y (IsLocalRing.closedPoint k)))
      isOpen_univ
  let U : X.Opens := U'
  let V : Y.Opens := V'
  replace hU : IsAffineOpen U := hU
  replace hV : IsAffineOpen V := hV
  replace hxU : x (IsLocalRing.closedPoint k) ∈ U := hxU
  replace hyV : y (IsLocalRing.closedPoint k) ∈ V := hyV

  let iU : Spec Γ(X, U) ⟶ X := hU.isoSpec.inv ≫ U.ι
  let iV : Spec Γ(Y, V) ⟶ Y := hV.isoSpec.inv ≫ V.ι
  haveI : IsOpenImmersion iU := IsOpenImmersion.comp _ _
  haveI : IsOpenImmersion iV := IsOpenImmersion.comp _ _

  obtain ⟨ψA, hψA⟩ := Spec.map_surjective (iU ≫ fX)
  obtain ⟨ψB, hψB⟩ := Spec.map_surjective (iV ≫ fY)

  have hxr : Set.range x ⊆ Set.range iU := by
    rintro _ ⟨p, rfl⟩
    obtain rfl : IsLocalRing.closedPoint k = p := Subsingleton.elim _ _
    have : Set.range iU = (U : Set X) := by
      change Set.range (hU.isoSpec.inv ≫ U.ι) = _
      rw [Scheme.Hom.comp_base, TopCat.coe_comp, Set.range_comp,
        Set.range_eq_univ.mpr (by exact (hU.isoSpec.inv).surjective), Set.image_univ, Scheme.Opens.range_ι]
    rw [this]; exact hxU
  have hyr : Set.range y ⊆ Set.range iV := by
    rintro _ ⟨p, rfl⟩
    obtain rfl : IsLocalRing.closedPoint k = p := Subsingleton.elim _ _
    have : Set.range iV = (V : Set Y) := by
      change Set.range (hV.isoSpec.inv ≫ V.ι) = _
      rw [Scheme.Hom.comp_base, TopCat.coe_comp, Set.range_comp,
        Set.range_eq_univ.mpr (by exact (hV.isoSpec.inv).surjective), Set.image_univ, Scheme.Opens.range_ι]
    rw [this]; exact hyV
  let x' : Spec (CommRingCat.of k) ⟶ Spec Γ(X, U) := IsOpenImmersion.lift iU x hxr
  let y' : Spec (CommRingCat.of k) ⟶ Spec Γ(Y, V) := IsOpenImmersion.lift iV y hyr
  have hx' : x' ≫ iU = x := IsOpenImmersion.lift_fac _ _ _
  have hy' : y' ≫ iV = y := IsOpenImmersion.lift_fac _ _ _
  obtain ⟨χA, hχA⟩ := Spec.map_surjective x'
  obtain ⟨χB, hχB⟩ := Spec.map_surjective y'

  have hψχA : ψA ≫ χA = 𝟙 _ := by
    rw [← Spec.map_eq_id, Spec.map_comp, hχA, hψA, ← Category.assoc, hx', hx]
  have hψχB : ψB ≫ χB = 𝟙 _ := by
    rw [← Spec.map_eq_id, Spec.map_comp, hχB, hψB, ← Category.assoc, hy', hy]
  letI : Algebra k Γ(X, U) := ψA.hom.toAlgebra
  letI : Algebra k Γ(Y, V) := ψB.hom.toAlgebra
  let εA : Γ(X, U) →ₐ[k] k :=
    { χA.hom with
      commutes' := fun c ↦ by
        change χA.hom (ψA.hom c) = c
        rw [← CommRingCat.comp_apply, hψχA]; rfl }
  let εB : Γ(Y, V) →ₐ[k] k :=
    { χB.hom with
      commutes' := fun c ↦ by
        change χB.hom (ψB.hom c) = c
        rw [← CommRingCat.comp_apply, hψχB]; rfl }
  let fX₀ := Spec.map (CommRingCat.ofHom (algebraMap k Γ(X, U)))
  let fY₀ := Spec.map (CommRingCat.ofHom (algebraMap k Γ(Y, V)))
  let x₀ := Spec.map (CommRingCat.ofHom εA.toRingHom)
  let y₀ := Spec.map (CommRingCat.ofHom εB.toRingHom)
  have hψA' : fX₀ = iU ≫ fX := hψA
  have hψB' : fY₀ = iV ≫ fY := hψB
  have hχA' : x₀ = x' := hχA
  have hχB' : y₀ = y' := hχB
  have hx₀ : x₀ ≫ fX₀ = 𝟙 _ := by
    rw [hχA', hψA', ← Category.assoc, hx', hx]
  have hy₀ : y₀ ≫ fY₀ = 𝟙 _ := by
    rw [hχB', hψB', ← Category.assoc, hy', hy]

  have haff := spec_case εA εB hx₀ hy₀

  let j : pullback fX₀ fY₀ ⟶ pullback fX fY :=
    pullback.map fX₀ fY₀ fX fY iU iV (𝟙 _) ((Category.comp_id _).trans hψA')
      ((Category.comp_id _).trans hψB')
  haveI : IsOpenImmersion j := Scheme.pullback_map_isOpenImmersion _ _ _ _ _ _ _ _ _
  have hj₁ : j ≫ pullback.fst fX fY = pullback.fst fX₀ fY₀ ≫ iU := pullback.lift_fst _ _ _
  have hj₂ : j ≫ pullback.snd fX fY = pullback.snd fX₀ fY₀ ≫ iV := pullback.lift_snd _ _ _
  have hz : pullback.lift x y (hx.trans hy.symm) = pullback.lift x₀ y₀ (hx₀.trans hy₀.symm) ≫ j := by
    apply pullback.hom_ext
    · rw [pullback.lift_fst, Category.assoc, hj₁, pullback.lift_fst_assoc, hχA', hx']
    · rw [pullback.lift_snd, Category.assoc, hj₂, pullback.lift_snd_assoc, hχB', hy']
  have hzpt : pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k) =
      j (pullback.lift x₀ y₀ (hx₀.trans hy₀.symm) (IsLocalRing.closedPoint k)) := by
    rw [hz, Scheme.Hom.comp_apply]
  generalize pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k) = z at hzpt ⊢
  subst hzpt
  let z₀ := pullback.lift x₀ y₀ (hx₀.trans hy₀.symm) (IsLocalRing.closedPoint k)

  refine transport (j.stalkMap z₀) _ _ ?_
  rw [← Scheme.Hom.stalkMap_comp, ← Scheme.Hom.stalkMap_comp,
    Scheme.Hom.stalkMap_congr_hom _ _ hj₁, Scheme.Hom.stalkMap_congr_hom _ _ hj₂,
    Scheme.Hom.stalkMap_comp (pullback.fst fX₀ fY₀) iU z₀,
    Scheme.Hom.stalkMap_comp (pullback.snd fX₀ fY₀) iV z₀]
  rw [CommRingCat.hom_comp, CommRingCat.hom_comp, CommRingCat.hom_comp, CommRingCat.hom_comp,
    ← Ideal.map_map, ← Ideal.map_map, ← Ideal.map_map, ← Ideal.map_map,
    map_maximalIdeal_of_iso, map_maximalIdeal_of_iso]
  erw [map_maximalIdeal_of_iso (asIso (iU.stalkMap ((pullback.fst fX₀ fY₀) z₀))),
    map_maximalIdeal_of_iso (asIso (iV.stalkMap ((pullback.snd fX₀ fY₀) z₀)))]
  exact haff

end ProdCotangentGeneral
p2m_reactivate "P2MW.S_AlgebraicGeometry_maximalIdeal_stalk_pullback_eq_map_stalkMap_fst_sup_map_stalkMap_snd_of_section.ProdCotangentSpec"

theorem solution
    {k : Type u} [Field k] {X Y : Scheme.{u}}
    (fX : X ⟶ Spec (CommRingCat.of k)) (fY : Y ⟶ Spec (CommRingCat.of k))
    (x : Spec (CommRingCat.of k) ⟶ X) (hx : x ≫ fX = 𝟙 _)
    (y : Spec (CommRingCat.of k) ⟶ Y) (hy : y ≫ fY = 𝟙 _) :
    IsLocalRing.maximalIdeal ((Limits.pullback fX fY).presheaf.stalk
        (Limits.pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k))) =
      (IsLocalRing.maximalIdeal (X.presheaf.stalk
          (Limits.pullback.fst fX fY (Limits.pullback.lift x y (hx.trans hy.symm)
            (IsLocalRing.closedPoint k))))).map
        ((Limits.pullback.fst fX fY).stalkMap
          (Limits.pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k))).hom ⊔
      (IsLocalRing.maximalIdeal (Y.presheaf.stalk
          (Limits.pullback.snd fX fY (Limits.pullback.lift x y (hx.trans hy.symm)
            (IsLocalRing.closedPoint k))))).map
        ((Limits.pullback.snd fX fY).stalkMap
          (Limits.pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k))).hom :=
  ProdCotangentGeneral.main fX fY x hx y hy

end S_AlgebraicGeometry_maximalIdeal_stalk_pullback_eq_map_stalkMap_fst_sup_map_stalkMap_snd_of_section
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_maximalIdeal_stalk_pullback_eq_map_stalkMap_fst_sup_map_stalkMap_snd_of_section.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.maximalIdeal_stalk_pullback_eq_map_stalkMap_fst_sup_map_stalkMap_snd_of_section
    {k : Type u} [Field k] {X Y : Scheme.{u}}
    (fX : X ⟶ Spec (CommRingCat.of k)) (fY : Y ⟶ Spec (CommRingCat.of k))
    (x : Spec (CommRingCat.of k) ⟶ X) (hx : x ≫ fX = 𝟙 _)
    (y : Spec (CommRingCat.of k) ⟶ Y) (hy : y ≫ fY = 𝟙 _) :
    IsLocalRing.maximalIdeal ((pullback fX fY).presheaf.stalk
        (pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k))) =
      (IsLocalRing.maximalIdeal (X.presheaf.stalk
          (pullback.fst fX fY (pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k))))).map
        ((pullback.fst fX fY).stalkMap
          (pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k))).hom ⊔
      (IsLocalRing.maximalIdeal (Y.presheaf.stalk
          (pullback.snd fX fY (pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k))))).map
        ((pullback.snd fX fY).stalkMap
          (pullback.lift x y (hx.trans hy.symm) (IsLocalRing.closedPoint k))).hom := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_maximalIdeal_stalk_pullback_eq_map_stalkMap_fst_sup_map_stalkMap_snd_of_section.solution

end
