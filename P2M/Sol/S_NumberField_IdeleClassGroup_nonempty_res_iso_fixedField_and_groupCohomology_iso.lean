import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Category.Quiv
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
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.PathCategory.MorphismProperty
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.WithZeroMulInt
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_M4aHerbrand_IdeleClassVocab
import Theorems.Thm_M4aHerbrand_ideleGaloisDescent_restrict_intermediateField
namespace P2MW.S_NumberField_IdeleClassGroup_nonempty_res_iso_fixedField_and_groupCohomology_iso

set_option autoImplicit false
open NumberField M4aHerbrand CategoryTheory

private theorem classAct_restrict (R E F : Type*) [CommRing R] [IsDedekindDomain R] [Field E] [Field F]
    [Algebra R F] [IsFractionRing R F] [Algebra E F]
    (D : M4aHerbrand.IdeleGaloisDescent R E F) (E' : IntermediateField E F)
    (D' : M4aHerbrand.IdeleGaloisDescent R E' F) (g : F ≃ₐ[E'] F) (c : M4aHerbrand.IdeleClassGroup R F) :
    D'.classAct g c = D.classAct (g.restrictScalars E) c :=
  (M4aHerbrand.ideleGaloisDescent_restrict_intermediateField R E F D E').2.1 D' g c

section Transport

variable {S G' V : Type} [Group S] [Group G'] [AddCommGroup V]

private def ofIsoOfForall (ρ₁ ρ₂ : Representation ℤ S V) (h : ∀ s, ρ₁ s = ρ₂ s) : Rep.of ρ₁ ≅ Rep.of ρ₂ where
  hom := Rep.ofHom (LinearMap.id.intertwiningMap_of_isIntertwiningMap (ρ := ρ₁) (σ := ρ₂) (fun s v => by simp [h s]))
  inv := Rep.ofHom (LinearMap.id.intertwiningMap_of_isIntertwiningMap (ρ := ρ₂) (σ := ρ₁) (fun s v => by simp [h s]))
  hom_inv_id := Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun _ => rfl))
  inv_hom_id := Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun _ => rfl))

private theorem map_eq_id (ρ : Representation ℤ S V) (f : S →* S) (hf : f = MonoidHom.id S)
    (X : Rep.res f (Rep.of ρ) ⟶ Rep.of ρ) (hX : X.hom.toLinearMap = LinearMap.id) (n : ℕ) :
    groupCohomology.map f X n = 𝟙 (groupCohomology (Rep.of ρ) n) := by
  subst hf
  have hX' : X = 𝟙 (Rep.of ρ) := Rep.hom_ext (Representation.IntertwiningMap.ext hX)
  rw [hX']
  exact groupCohomology.map_id n

private theorem nonempty_groupCohomology_res_iso (ι : S ≃* G') (ρ : Representation ℤ G' V) (n : ℕ) :
    Nonempty (groupCohomology (Rep.res ι.toMonoidHom (Rep.of ρ)) n ≅ groupCohomology (Rep.of ρ) n) := by
  let ψ₀ : Representation.IntertwiningMap ((ρ.comp ι.toMonoidHom).comp ι.symm.toMonoidHom) ρ :=
    LinearMap.id.intertwiningMap_of_isIntertwiningMap (ρ := (ρ.comp ι.toMonoidHom).comp ι.symm.toMonoidHom)
      (σ := ρ) (fun g' v => by
        show ρ (ι (ι.symm g')) v = ρ g' v
        rw [MulEquiv.apply_symm_apply])
  let ψ : Rep.res ι.symm.toMonoidHom (Rep.res ι.toMonoidHom (Rep.of ρ)) ⟶ Rep.of ρ := Rep.ofHom ψ₀
  refine ⟨{ hom := groupCohomology.map ι.symm.toMonoidHom ψ n
            inv := groupCohomology.map ι.toMonoidHom (𝟙 (Rep.res ι.toMonoidHom (Rep.of ρ))) n
            hom_inv_id := ?_
            inv_hom_id := ?_ }⟩
  · rw [← groupCohomology.map_comp]
    exact map_eq_id (ρ.comp ι.toMonoidHom) _ (MonoidHom.ext fun s => ι.symm_apply_apply s) _
      (LinearMap.ext fun _ => rfl) n
  · rw [← groupCohomology.map_comp]
    exact map_eq_id ρ _ (MonoidHom.ext fun g' => ι.apply_symm_apply g') _ (LinearMap.ext fun _ => rfl) n

private theorem transport {G C : Type} [Group G] [CommGroup C] [MulDistribMulAction G C]
    [MulDistribMulAction G' C] (T : Subgroup G) (ι : T ≃* G')
    (hpt : ∀ (s : T) (c : C), ι s • c = (s : G) • c) :
    Nonempty (Rep.res T.subtype (Rep.ofMulDistribMulAction G C) ≅
        Rep.res ι.toMonoidHom (Rep.ofMulDistribMulAction G' C)) ∧
      ∀ n : ℕ, Nonempty (groupCohomology (Rep.res T.subtype (Rep.ofMulDistribMulAction G C)) n ≅
        groupCohomology (Rep.ofMulDistribMulAction G' C) n) := by
  have hrep : ∀ s : T, ((Representation.ofMulDistribMulAction G C).comp T.subtype) s =
      ((Representation.ofMulDistribMulAction G' C).comp ι.toMonoidHom) s := by
    intro s
    refine LinearMap.ext fun v => ?_
    exact congrArg Additive.ofMul (hpt s (Additive.toMul v)).symm
  have e : Rep.of ((Representation.ofMulDistribMulAction G C).comp T.subtype) ≅
      Rep.of ((Representation.ofMulDistribMulAction G' C).comp ι.toMonoidHom) :=
    ofIsoOfForall _ _ hrep
  refine ⟨⟨e⟩, fun n => ?_⟩
  obtain ⟨t⟩ := nonempty_groupCohomology_res_iso ι (Representation.ofMulDistribMulAction G' C) n
  exact ⟨((groupCohomology.functor ℤ T n).mapIso e).trans t⟩

end Transport

theorem solution
    (E F : Type) [Field E] [NumberField E] [Field F] [NumberField F] [Algebra E F] [IsGalois E F]
    (D : IdeleGaloisDescent (𝓞 F) E F)
    [MulDistribMulAction (F ≃ₐ[E] F) (IdeleClassGroup (𝓞 F) F)]
    (hact : ∀ (g : F ≃ₐ[E] F) (c : IdeleClassGroup (𝓞 F) F), g • c = D.classAct g c)
    (S : Subgroup (F ≃ₐ[E] F))
    (D' : IdeleGaloisDescent (𝓞 F) (IntermediateField.fixedField S) F)
    [MulDistribMulAction (F ≃ₐ[IntermediateField.fixedField S] F) (IdeleClassGroup (𝓞 F) F)]
    (hact' : ∀ (g : F ≃ₐ[IntermediateField.fixedField S] F) (c : IdeleClassGroup (𝓞 F) F),
      g • c = D'.classAct g c)
    (ι : S ≃* (F ≃ₐ[IntermediateField.fixedField S] F))
    (hι : ∀ (s : S) (x : F), ι s x = (s : F ≃ₐ[E] F) x) :
    Nonempty (Rep.res S.subtype (Rep.ofMulDistribMulAction (F ≃ₐ[E] F) (IdeleClassGroup (𝓞 F) F)) ≅
        Rep.res ι.toMonoidHom (Rep.ofMulDistribMulAction (F ≃ₐ[IntermediateField.fixedField S] F)
          (IdeleClassGroup (𝓞 F) F))) ∧
      ∀ n : ℕ, Nonempty (groupCohomology (Rep.res S.subtype
          (Rep.ofMulDistribMulAction (F ≃ₐ[E] F) (IdeleClassGroup (𝓞 F) F))) n ≅
        groupCohomology (Rep.ofMulDistribMulAction (F ≃ₐ[IntermediateField.fixedField S] F)
          (IdeleClassGroup (𝓞 F) F)) n) := by
  have hpt : ∀ (s : S) (c : IdeleClassGroup (𝓞 F) F), ι s • c = (s : F ≃ₐ[E] F) • c := by
    intro s c
    rw [hact', hact, classAct_restrict (𝓞 F) E F D (IntermediateField.fixedField S) D' (ι s) c,
      show (ι s).restrictScalars E = (s : F ≃ₐ[E] F) from AlgEquiv.ext fun x => hι s x]
  exact transport S ι hpt
