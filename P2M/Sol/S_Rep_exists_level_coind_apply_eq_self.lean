import Mathlib.AlgebraicGeometry.Morphisms.FormallyUnramified
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_GroupCohomology_LevelSubgroup
import P2M.Util

namespace P2MW.S_Rep_exists_level_coind_apply_eq_self

set_option autoImplicit false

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

theorem solution {k G : Type u} [CommRing k] [Group G]
    (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (S : Subgroup G) [S.FiniteIndex]
    (hS : ∃ F₀ : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F₀ ∧ F₀.fixingSubgroup.comap r ≤ S)
    (N : Rep.{u} k S)
    (hsm : ∀ n : N, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s : S, r s ∈ F.fixingSubgroup → N.ρ s n = n)
    (f : Rep.coind S.subtype N) :
    ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ u : G, r u ∈ F.fixingSubgroup → (Rep.coind S.subtype N).ρ u f = f := by
  classical
  obtain ⟨F₀, hF₀, hle₀⟩ := hS
  haveI := hF₀
  obtain ⟨F₁, hF₁, hG₁, h01⟩ := P2mS26U5.exists_isGalois_ge F₀
  haveI := hF₁; haveI := hG₁
  have hU₁S : F₁.fixingSubgroup.comap r ≤ S :=
    (Subgroup.comap_mono (IntermediateField.fixingSubgroup_antitone h01)).trans hle₀

  let Q := Quotient (QuotientGroup.rightRel S)
  haveI : Finite Q := Finite.of_equiv _ (QuotientGroup.quotientRightRelEquivQuotientLeftRel S).symm
  choose Fv hFv hfix using fun q : Q => hsm ((f : G → N) q.out)
  haveI := hFv
  haveI : FiniteDimensional ℚ (⨆ q, Fv q : IntermediateField ℚ (AlgebraicClosure ℚ)) :=
    IntermediateField.finiteDimensional_iSup_of_finite
  obtain ⟨F, hF, hG, hle⟩ := P2mS26U5.exists_isGalois_ge (F₁ ⊔ ⨆ q, Fv q)
  haveI := hF; haveI := hG
  refine ⟨F, hF, fun u hu => ?_⟩
  have hN : (F.fixingSubgroup.comap r).Normal := inferInstance
  apply Subtype.ext
  funext x
  show (f : G → N) (x * u) = (f : G → N) x

  set q : Q := Quotient.mk _ x with hq
  have hxt : x * (q.out)⁻¹ ∈ S := by
    have : @Setoid.r _ (QuotientGroup.rightRel S) q.out x := Quotient.mk_out x
    exact QuotientGroup.rightRel_apply.1 this
  have hx : x = (x * (q.out)⁻¹) * q.out := by group

  have hcu : x * u * x⁻¹ ∈ F.fixingSubgroup.comap r := hN.conj_mem u hu x
  have hcuS : x * u * x⁻¹ ∈ S :=
    hU₁S (IntermediateField.fixingSubgroup_antitone (le_sup_left.trans hle) hcu)
  have htu : q.out * u * (q.out)⁻¹ ∈ F.fixingSubgroup.comap r := hN.conj_mem u hu q.out
  have htuS : q.out * u * (q.out)⁻¹ ∈ S :=
    hU₁S (IntermediateField.fixingSubgroup_antitone (le_sup_left.trans hle) htu)

  have e1 : (f : G → N) (x * u) = N.ρ ⟨x * u * x⁻¹, hcuS⟩ ((f : G → N) x) := by
    have := f.2 ⟨x * u * x⁻¹, hcuS⟩ x
    rw [Subgroup.coe_subtype] at this
    rw [← this]
    show (f : G → N) (x * u) = (f : G → N) (x * u * x⁻¹ * x)
    rw [inv_mul_cancel_right]

  have e2 : (f : G → N) x = N.ρ ⟨x * (q.out)⁻¹, hxt⟩ ((f : G → N) q.out) := by
    have := f.2 ⟨x * (q.out)⁻¹, hxt⟩ q.out
    rw [← this]
    show (f : G → N) x = (f : G → N) (x * (q.out)⁻¹ * q.out)
    rw [← hx]

  have e3 : N.ρ ⟨q.out * u * (q.out)⁻¹, htuS⟩ ((f : G → N) q.out) = (f : G → N) q.out :=
    hfix q ⟨_, htuS⟩ (IntermediateField.fixingSubgroup_antitone ((le_iSup Fv q).trans (le_sup_right.trans hle)) htu)

  have e4 : (⟨x * u * x⁻¹, hcuS⟩ : S) * ⟨x * (q.out)⁻¹, hxt⟩
      = ⟨x * (q.out)⁻¹, hxt⟩ * ⟨q.out * u * (q.out)⁻¹, htuS⟩ := by
    apply Subtype.ext
    simp only [Subgroup.coe_mul]
    group
  rw [e1, e2, ← Module.End.mul_apply, ← map_mul, e4, map_mul, Module.End.mul_apply, e3]

end S_Rep_exists_level_coind_apply_eq_self
end P2MW

-- merged from Theorems/Thm_Rep_exists_level_coind_apply_eq_self.lean
section
set_option autoImplicit false

universe u

open CategoryTheory
theorem Rep.exists_level_coind_apply_eq_self {k G : Type u} [CommRing k] [Group G]
    (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (S : Subgroup G) [S.FiniteIndex]
    (hS : ∃ F₀ : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F₀ ∧ F₀.fixingSubgroup.comap r ≤ S)
    (N : Rep.{u} k S)
    (hsm : ∀ n : N, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s : S, r s ∈ F.fixingSubgroup → N.ρ s n = n)
    (f : Rep.coind S.subtype N) :
    ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ u : G, r u ∈ F.fixingSubgroup → (Rep.coind S.subtype N).ρ u f = f := by p2m_exact_reverting @_root_.P2MW.S_Rep_exists_level_coind_apply_eq_self.solution

end
