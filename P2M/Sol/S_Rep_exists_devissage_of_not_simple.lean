import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Morphisms.FormallyUnramified
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_GroupCohomology_LevelSubgroup
import P2M.Util

namespace P2MW.S_Rep_exists_devissage_of_not_simple

set_option autoImplicit false
set_option maxHeartbeats 1600000

universe u

open CategoryTheory

namespace P2mS26U5

open IntermediateField groupCohomology

section levels

variable {G : Type u} [Group G] {r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)}

theorem exists_isGalois_ge (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ F] :
    ∃ F' : IntermediateField ℚ (AlgebraicClosure ℚ),
      FiniteDimensional ℚ F' ∧ IsGalois ℚ F' ∧ F ≤ F' := by
  haveI : Normal ℚ (AlgebraicClosure ℚ) := by
    convert @IsAlgClosure.normal ℚ (AlgebraicClosure ℚ) _ _ (AlgebraicClosure.instAlgebra ℚ) inferInstance
    rfl
  let L : IntermediateField ℚ (AlgebraicClosure ℚ) := IntermediateField.normalClosure ℚ F (AlgebraicClosure ℚ)
  haveI : FiniteDimensional ℚ L := normalClosure.is_finiteDimensional ℚ F (AlgebraicClosure ℚ)
  haveI : Normal ℚ L := normalClosure.normal ℚ F (AlgebraicClosure ℚ)
  haveI : IsGalois ℚ L := ⟨⟩
  exact ⟨L, inferInstance, inferInstance, IntermediateField.le_normalClosure F⟩

theorem out_coe_eq (U : Subgroup G) (g : G) : ∃ u ∈ U, ((g : G ⧸ U).out : G) = g * u := by
  obtain ⟨u, hu⟩ := QuotientGroup.mk_out_eq_mul U g
  exact ⟨u, u.2, hu⟩

end levels

section smooth

variable {k G : Type u} [CommRing k] [Group G]
  {r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)} {M : Rep k G}
  (hsm : ∀ m : M, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s, r s ∈ F.fixingSubgroup → M.ρ s m = m)
include hsm

end smooth

section qti

variable {k G : Type u} [CommRing k] [Group G] (M : Rep k G) (U : Subgroup G) [U.Normal]

end qti

end P2mS26U5

theorem solution {k G : Type u} [Field k] [Group G]
    (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (N : Rep.{u} k G)
    (hsm : ∀ n : N, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s : G, r s ∈ F.fixingSubgroup → N.ρ s n = n)
    [FiniteDimensional k N]
    (h : ¬ ∀ W : Submodule k N, (∀ (s : G) (v : N), v ∈ W → N.ρ s v ∈ W) → W = ⊥ ∨ W = ⊤) :
    ∃ (A C : Rep.{u} k G) (φ : A ⟶ N) (ψ : N ⟶ C),
      (∀ n : A, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
          ∀ s : G, r s ∈ F.fixingSubgroup → A.ρ s n = n) ∧
      (∀ n : C, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
          ∀ s : G, r s ∈ F.fixingSubgroup → C.ρ s n = n) ∧
      FiniteDimensional k A ∧ FiniteDimensional k C ∧
      Function.Injective φ.hom ∧ Function.Surjective ψ.hom ∧ (∀ b : N, ψ.hom b = 0 ↔ ∃ a : A, φ.hom a = b) ∧
      Module.finrank k A < Module.finrank k N ∧ Module.finrank k C < Module.finrank k N ∧
      Module.finrank k A + Module.finrank k C = Module.finrank k N ∧
      Nat.card (MonoidHom.mrange A.ρ) ≤ Nat.card (MonoidHom.mrange N.ρ) ∧
      Nat.card (MonoidHom.mrange C.ρ) ≤ Nat.card (MonoidHom.mrange N.ρ) := by
  classical
  obtain ⟨W, hW1⟩ := not_forall.1 h
  obtain ⟨hW, hW2⟩ := Classical.not_imp.1 hW1
  obtain ⟨hWbot, hWtop⟩ := not_or.1 hW2
  have le_comap : ∀ g : G, W ≤ W.comap (N.ρ g) := fun g v hv => hW g v hv
  let A : Rep.{u} k G := Rep.of (N.ρ.subrepresentation W le_comap)
  let C : Rep.{u} k G := Rep.of (N.ρ.quotient W le_comap)
  let φ : A ⟶ N := Rep.ofHom (W.subtype.intertwiningMap_of_isIntertwiningMap
    (N.ρ.subrepresentation W le_comap) N.ρ (fun _ _ => rfl))
  let ψ : N ⟶ C := Rep.ofHom (W.mkQ.intertwiningMap_of_isIntertwiningMap
    N.ρ (N.ρ.quotient W le_comap) (fun _ _ => rfl))
  have hφ : ∀ a : A, φ.hom a = (a : N) := fun _ => rfl
  have hψ : ∀ n : N, ψ.hom n = Submodule.Quotient.mk n := fun _ => rfl

  have hfinite : Finite (MonoidHom.mrange N.ρ) := by
    let b := Module.finBasis k N
    choose Fi hFi hfix using fun i => hsm (b i)
    haveI := hFi
    haveI : FiniteDimensional ℚ (⨆ i, Fi i : IntermediateField ℚ (AlgebraicClosure ℚ)) :=
      IntermediateField.finiteDimensional_iSup_of_finite
    obtain ⟨F, hF, hG, hle⟩ := P2mS26U5.exists_isGalois_ge (⨆ i, Fi i)
    haveI := hF; haveI := hG
    let U : Subgroup G := F.fixingSubgroup.comap r
    haveI : U.Normal := inferInstance
    haveI : U.FiniteIndex := inferInstance
    haveI : Finite (G ⧸ U) := Subgroup.finite_quotient_of_finiteIndex
    have htriv : ∀ u ∈ U, N.ρ u = 1 := fun u hu => by
      refine b.ext fun i => ?_
      rw [Module.End.one_apply]
      exact hfix i u (IntermediateField.fixingSubgroup_antitone ((le_iSup Fi i).trans hle) hu)
    refine Finite.of_surjective (fun q : G ⧸ U => (⟨N.ρ q.out, q.out, rfl⟩ : MonoidHom.mrange N.ρ)) ?_
    rintro ⟨_, g, rfl⟩
    refine ⟨(g : G ⧸ U), Subtype.ext ?_⟩
    show N.ρ ((g : G ⧸ U).out) = N.ρ g
    obtain ⟨u, hu, hgu⟩ := P2mS26U5.out_coe_eq U g
    rw [hgu, map_mul, htriv u hu, mul_one]
  haveI := hfinite
  refine ⟨A, C, φ, ψ, ?_, ?_, inferInstance, inferInstance, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  ·
    intro a
    obtain ⟨F, hF, h⟩ := hsm (a : N)
    exact ⟨F, hF, fun s hs => Subtype.ext (h s hs)⟩
  ·
    intro c
    induction c using Submodule.Quotient.induction_on with | _ n =>
    obtain ⟨F, hF, h⟩ := hsm n
    refine ⟨F, hF, fun s hs => ?_⟩
    show Submodule.Quotient.mk (N.ρ s n) = Submodule.Quotient.mk n
    rw [h s hs]
  ·
    intro a a' h; exact Subtype.ext h
  ·
    intro c; induction c using Submodule.Quotient.induction_on with | _ n => exact ⟨n, rfl⟩
  ·
    intro n
    rw [hψ, Submodule.Quotient.mk_eq_zero]
    exact ⟨fun hn => ⟨⟨n, hn⟩, rfl⟩, fun ⟨a, ha⟩ => ha ▸ a.2⟩
  · exact Submodule.finrank_lt hWtop
  · have h1 := Submodule.finrank_quotient_add_finrank W
    have h2 : 0 < Module.finrank k W := by
      rw [pos_iff_ne_zero, Ne, Submodule.finrank_eq_zero]; exact hWbot
    show Module.finrank k (N ⧸ W) < Module.finrank k N
    omega
  · show Module.finrank k W + Module.finrank k (N ⧸ W) = Module.finrank k N
    rw [add_comm]; exact Submodule.finrank_quotient_add_finrank W
  ·
    refine Nat.card_le_card_of_surjective (fun x : MonoidHom.mrange N.ρ =>
      (⟨(x.1).restrict (p := W) (q := W) (fun w hw => by
          obtain ⟨s, hs⟩ := x.2; rw [← hs]; exact hW s w hw), by
          obtain ⟨s, hs⟩ := x.2
          refine ⟨s, LinearMap.ext fun w => Subtype.ext ?_⟩
          show (N.ρ s) w = x.1 w
          rw [← hs]⟩ : MonoidHom.mrange A.ρ)) ?_
    rintro ⟨_, s, rfl⟩
    refine ⟨⟨N.ρ s, s, rfl⟩, Subtype.ext (LinearMap.ext fun w => Subtype.ext rfl)⟩
  · refine Nat.card_le_card_of_surjective (fun x : MonoidHom.mrange N.ρ =>
      (⟨W.mapQ W x.1 (fun w hw => by obtain ⟨s, hs⟩ := x.2; rw [← hs]; exact hW s w hw), by
          obtain ⟨s, hs⟩ := x.2
          refine ⟨s, LinearMap.ext fun c => ?_⟩
          induction c using Submodule.Quotient.induction_on with | _ n =>
          show Submodule.Quotient.mk (N.ρ s n) = Submodule.Quotient.mk (x.1 n)
          rw [← hs]⟩ : MonoidHom.mrange C.ρ)) ?_
    rintro ⟨_, s, rfl⟩
    refine ⟨⟨N.ρ s, s, rfl⟩, Subtype.ext (LinearMap.ext fun c => ?_)⟩
    induction c using Submodule.Quotient.induction_on with | _ n => rfl

end S_Rep_exists_devissage_of_not_simple
end P2MW

-- merged from Theorems/Thm_Rep_exists_devissage_of_not_simple.lean
section
set_option autoImplicit false

universe u

open CategoryTheory
theorem Rep.exists_devissage_of_not_simple {k G : Type u} [Field k] [Group G]
    (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (N : Rep.{u} k G)
    (hsm : ∀ n : N, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s : G, r s ∈ F.fixingSubgroup → N.ρ s n = n)
    [FiniteDimensional k N]
    (h : ¬ ∀ W : Submodule k N, (∀ (s : G) (v : N), v ∈ W → N.ρ s v ∈ W) → W = ⊥ ∨ W = ⊤) :
    ∃ (A C : Rep.{u} k G) (φ : A ⟶ N) (ψ : N ⟶ C),
      (∀ n : A, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
          ∀ s : G, r s ∈ F.fixingSubgroup → A.ρ s n = n) ∧
      (∀ n : C, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
          ∀ s : G, r s ∈ F.fixingSubgroup → C.ρ s n = n) ∧
      FiniteDimensional k A ∧ FiniteDimensional k C ∧
      Function.Injective φ.hom ∧ Function.Surjective ψ.hom ∧ (∀ b : N, ψ.hom b = 0 ↔ ∃ a : A, φ.hom a = b) ∧
      Module.finrank k A < Module.finrank k N ∧ Module.finrank k C < Module.finrank k N ∧
      Module.finrank k A + Module.finrank k C = Module.finrank k N ∧
      Nat.card (MonoidHom.mrange A.ρ) ≤ Nat.card (MonoidHom.mrange N.ρ) ∧
      Nat.card (MonoidHom.mrange C.ρ) ≤ Nat.card (MonoidHom.mrange N.ρ) := by p2m_exact_reverting @_root_.P2MW.S_Rep_exists_devissage_of_not_simple.solution

end
