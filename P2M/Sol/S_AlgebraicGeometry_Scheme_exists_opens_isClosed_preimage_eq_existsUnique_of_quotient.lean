import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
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
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Finite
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
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Shift.Basic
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
import Mathlib.Order.Category.BddLat
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_exists_opens_isClosed_preimage_eq_existsUnique_of_quotient

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

namespace QuotRestrict

variable {X : Scheme.{u}}

theorem mem_preimage_iff {Y : Scheme.{u}} (f : X ⟶ Y) (W : Y.Opens) (x : X) : x ∈ f ⁻¹ᵁ W ↔ f.base x ∈ W := Iff.rfl

def pair (A B : X.Opens) : Bool → X.Opens := fun b => bif b then A else B

theorem isOpenCover_pair (A B : X.Opens) (h : A ⊔ B = ⊤) : IsOpenCover (pair A B) := by
  show ⨆ b, pair A B b = ⊤
  rw [iSup_bool_eq]
  exact h

noncomputable def cover2 (A B : X.Opens) (h : A ⊔ B = ⊤) : X.OpenCover :=
  X.openCoverOfIsOpenCover (pair A B) (isOpenCover_pair A B h)

theorem isEmpty_pullback_ι (A B : X.Opens) (hd : A ⊓ B = ⊥) : IsEmpty ↑(pullback A.ι B.ι) := by
  refine ⟨fun p => ?_⟩
  have h1 : (pullback.fst A.ι B.ι ≫ A.ι).base p = (pullback.snd A.ι B.ι ≫ B.ι).base p := by
    rw [pullback.condition]
  rw [Scheme.Hom.comp_apply, Scheme.Hom.comp_apply, Scheme.Opens.ι_apply, Scheme.Opens.ι_apply] at h1
  have hA : ((pullback.fst A.ι B.ι).base p).1 ∈ A := ((pullback.fst A.ι B.ι).base p).2
  have hB : ((pullback.snd A.ι B.ι).base p).1 ∈ B := ((pullback.snd A.ι B.ι).base p).2
  rw [← h1] at hB
  have hmem : ((pullback.fst A.ι B.ι).base p).1 ∈ A ⊓ B := ⟨hA, hB⟩
  rw [hd] at hmem
  exact hmem

noncomputable def glue2 (A B : X.Opens) (h : A ⊔ B = ⊤) (hd : A ⊓ B = ⊥) {T : Scheme.{u}}
    (fa : (A : Scheme.{u}) ⟶ T) (fb : (B : Scheme.{u}) ⟶ T) : X ⟶ T :=
  (cover2 A B h).glueMorphisms (fun b => match b with | true => fa | false => fb) (by
    haveI := isEmpty_pullback_ι A B hd
    haveI := isEmpty_pullback_ι B A (by rw [inf_comm]; exact hd)
    rintro (_ | _) (_ | _)
    · show pullback.fst B.ι B.ι ≫ fb = pullback.snd B.ι B.ι ≫ fb
      rw [fst_eq_snd_of_mono_eq]
    · exact (isInitialOfIsEmpty (X := pullback B.ι A.ι)).hom_ext _ _
    · exact (isInitialOfIsEmpty (X := pullback A.ι B.ι)).hom_ext _ _
    · show pullback.fst A.ι A.ι ≫ fa = pullback.snd A.ι A.ι ≫ fa
      rw [fst_eq_snd_of_mono_eq])

theorem ι_glue2_left (A B : X.Opens) (h : A ⊔ B = ⊤) (hd : A ⊓ B = ⊥) {T : Scheme.{u}}
    (fa : (A : Scheme.{u}) ⟶ T) (fb : (B : Scheme.{u}) ⟶ T) : A.ι ≫ glue2 A B h hd fa fb = fa :=
  Scheme.Cover.ι_glueMorphisms (cover2 A B h) _ _ true

theorem ι_glue2_right (A B : X.Opens) (h : A ⊔ B = ⊤) (hd : A ⊓ B = ⊥) {T : Scheme.{u}}
    (fa : (A : Scheme.{u}) ⟶ T) (fb : (B : Scheme.{u}) ⟶ T) : B.ι ≫ glue2 A B h hd fa fb = fb :=
  Scheme.Cover.ι_glueMorphisms (cover2 A B h) _ _ false

theorem hom_ext2 (A B : X.Opens) (h : A ⊔ B = ⊤) {T : Scheme.{u}} (F G : X ⟶ T)
    (ha : A.ι ≫ F = A.ι ≫ G) (hb : B.ι ≫ F = B.ι ≫ G) : F = G :=
  Scheme.Cover.hom_ext (cover2 A B h) F G (by rintro (_ | _); exacts [hb, ha])

def complOpen (A : X.Opens) (hA : IsClosed (A : Set X)) : X.Opens := ⟨(A : Set X)ᶜ, hA.isOpen_compl⟩

theorem sup_complOpen (A : X.Opens) (hA : IsClosed (A : Set X)) : A ⊔ complOpen A hA = ⊤ :=
  Opens.ext (by simp [complOpen])

theorem inf_complOpen (A : X.Opens) (hA : IsClosed (A : Set X)) : A ⊓ complOpen A hA = ⊥ :=
  Opens.ext (by simp [complOpen])

theorem main
    {M X : Scheme.{u}} {H : Type} [Group H] [Finite H] (ρ : H →* Aut M) (π : M ⟶ X)
    (hπ : ∀ h : H, (ρ h).hom ≫ π = π) (hint : IsIntegralHom π) (hsurj : Function.Surjective π.base)
    (horbit : ∀ x x' : M, π.base x = π.base x' ↔ ∃ h : H, (ρ h).hom.base x = x')
    (hcat : ∀ (T : Scheme.{u}) (f : M ⟶ T), (∀ h : H, (ρ h).hom ≫ f = f) → ∃! f' : X ⟶ T, π ≫ f' = f)
    (V : M.Opens) (hVcl : IsClosed (V : Set M)) (hV : ∀ h : H, (ρ h).hom ⁻¹ᵁ V = V) :
    ∃ (U : X.Opens) (hUV : π ⁻¹ᵁ U = V), IsClosed (U : Set X) ∧ Set.image π.base (V : Set M) = (U : Set X) ∧
      ∀ (T : Scheme.{u}) (f : (V : Scheme.{u}) ⟶ T),
        (∀ h : H, (ρ h).hom.resLE V V (by rw [hV h]) ≫ f = f) →
        ∃! f' : (U : Scheme.{u}) ⟶ T, π.resLE U V (by rw [hUV]) ≫ f' = f := by
  classical
  haveI := hint

  have hstab : ∀ (h : H) (m : M), (ρ h).hom.base m ∈ V ↔ m ∈ V := fun h m => by
    rw [← mem_preimage_iff, hV h]

  have hsat : ∀ m : M, π.base m ∈ π.base '' (V : Set M) → m ∈ V := by
    rintro m ⟨v, hv, hvm⟩
    obtain ⟨h, rfl⟩ := (horbit v m).mp hvm
    exact (hstab h v).mpr hv

  have hUcl : IsClosed (π.base '' (V : Set M)) := π.isClosedMap _ hVcl
  have hcompl : (π.base '' (V : Set M))ᶜ = π.base '' (V : Set M)ᶜ := by
    ext x
    constructor
    · intro hx
      obtain ⟨m, rfl⟩ := hsurj x
      exact ⟨m, fun hm => hx ⟨m, hm, rfl⟩, rfl⟩
    · rintro ⟨m, hm, rfl⟩ hx
      exact hm (hsat m hx)
  have hUop : IsOpen (π.base '' (V : Set M)) := by
    rw [← compl_compl (π.base '' (V : Set M)), hcompl]
    exact (π.isClosedMap _ V.isOpen.isClosed_compl).isOpen_compl
  let U : X.Opens := ⟨π.base '' (V : Set M), hUop⟩
  have hUV : π ⁻¹ᵁ U = V := by
    ext m
    exact ⟨fun hm => hsat m hm, fun hm => ⟨m, hm, rfl⟩⟩

  let Vc : M.Opens := complOpen V hVcl
  let Uc : X.Opens := complOpen U hUcl
  have hVc : ∀ h : H, (ρ h).hom ⁻¹ᵁ Vc = Vc := fun h => by
    ext m
    show (ρ h).hom.base m ∈ (V : Set M)ᶜ ↔ m ∈ (V : Set M)ᶜ
    rw [Set.mem_compl_iff, Set.mem_compl_iff, SetLike.mem_coe, SetLike.mem_coe, hstab]
  have hUcVc : π ⁻¹ᵁ Uc = Vc := by
    ext m
    show π.base m ∈ (π.base '' (V : Set M))ᶜ ↔ m ∈ (V : Set M)ᶜ
    rw [Set.mem_compl_iff, Set.mem_compl_iff, SetLike.mem_coe]
    exact ⟨fun hm hmV => hm ⟨m, hmV, rfl⟩, fun hm hx => hm (hsat m hx)⟩
  refine ⟨U, hUV, hUcl, rfl, ?_⟩
  intro T f hf

  let F : M ⟶ T ⨿ X := glue2 V Vc (sup_complOpen V hVcl) (inf_complOpen V hVcl)
    (f ≫ coprod.inl) (Vc.ι ≫ π ≫ coprod.inr)
  have hFV : V.ι ≫ F = f ≫ coprod.inl := ι_glue2_left _ _ _ _ _ _
  have hFVc : Vc.ι ≫ F = Vc.ι ≫ π ≫ coprod.inr := ι_glue2_right _ _ _ _ _ _
  have hFinv : ∀ h : H, (ρ h).hom ≫ F = F := by
    intro h
    apply hom_ext2 V Vc (sup_complOpen V hVcl)
    · rw [← Category.assoc, ← Scheme.Hom.resLE_comp_ι (ρ h).hom (show V ≤ (ρ h).hom ⁻¹ᵁ V by rw [hV h]),
        Category.assoc, hFV, ← Category.assoc, hf h]
    · rw [← Category.assoc, ← Scheme.Hom.resLE_comp_ι (ρ h).hom (show Vc ≤ (ρ h).hom ⁻¹ᵁ Vc by rw [hVc h]),
        Category.assoc, hFVc, ← Category.assoc, Scheme.Hom.resLE_comp_ι, Category.assoc, ← Category.assoc (ρ h).hom, hπ h]
  obtain ⟨Fbar, hFbar, hFbar_uniq⟩ := hcat _ F hFinv

  have hrange : Set.range (U.ι ≫ Fbar).base ⊆ Set.range (coprod.inl : T ⟶ T ⨿ X).base := by
    rintro _ ⟨u, rfl⟩
    obtain ⟨v, hv, hvu⟩ := u.2
    refine ⟨f.base ⟨v, hv⟩, ?_⟩
    have e1 : (U.ι ≫ Fbar).base u = Fbar.base (π.base v) := by
      rw [Scheme.Hom.comp_apply, Scheme.Opens.ι_apply, ← hvu]
    have e2 : Fbar.base (π.base v) = F.base (V.ι.base ⟨v, hv⟩) := by
      rw [← Scheme.Hom.comp_apply, hFbar, Scheme.Opens.ι_apply]
    have e3 : F.base (V.ι.base ⟨v, hv⟩) = (coprod.inl : T ⟶ T ⨿ X).base (f.base ⟨v, hv⟩) := by
      rw [← Scheme.Hom.comp_apply, hFV, Scheme.Hom.comp_apply]
    rw [e1, e2, e3]
  let f' : (U : Scheme.{u}) ⟶ T := IsOpenImmersion.lift coprod.inl (U.ι ≫ Fbar) hrange
  have hf' : f' ≫ coprod.inl = U.ι ≫ Fbar := IsOpenImmersion.lift_fac _ _ _
  have hresV : π.resLE U V (by rw [hUV]) ≫ U.ι = V.ι ≫ π := Scheme.Hom.resLE_comp_ι _ _
  have hresVc : π.resLE Uc Vc (by rw [hUcVc]) ≫ Uc.ι = Vc.ι ≫ π := Scheme.Hom.resLE_comp_ι _ _
  refine ⟨f', ?_, ?_⟩
  ·
    show π.resLE U V (by rw [hUV]) ≫ f' = f
    rw [← cancel_mono (coprod.inl : T ⟶ T ⨿ X), Category.assoc, hf', ← Category.assoc, hresV, Category.assoc, hFbar, hFV]
  ·
    intro f'' hf''
    let Fbar'' : X ⟶ T ⨿ X := glue2 U Uc (sup_complOpen U hUcl) (inf_complOpen U hUcl)
      (f'' ≫ coprod.inl) (Uc.ι ≫ coprod.inr)
    have h1 : U.ι ≫ Fbar'' = f'' ≫ coprod.inl := ι_glue2_left _ _ _ _ _ _
    have h2 : Uc.ι ≫ Fbar'' = Uc.ι ≫ coprod.inr := ι_glue2_right _ _ _ _ _ _
    have hπF : π ≫ Fbar'' = F := by
      apply hom_ext2 V Vc (sup_complOpen V hVcl)
      · rw [← Category.assoc, ← hresV, Category.assoc, h1, ← Category.assoc, hf'', hFV]
      · rw [← Category.assoc, ← hresVc, Category.assoc, h2, ← Category.assoc, hresVc, Category.assoc, hFVc]
    have heq : Fbar'' = Fbar := hFbar_uniq Fbar'' hπF
    rw [← cancel_mono (coprod.inl : T ⟶ T ⨿ X), hf', ← heq, h1]

end QuotRestrict

theorem solution
    {M X : Scheme.{u}} {H : Type} [Group H] [Finite H] (ρ : H →* Aut M) (π : M ⟶ X)
    (hπ : ∀ h : H, (ρ h).hom ≫ π = π) (hint : IsIntegralHom π) (hsurj : Function.Surjective π.base)
    (horbit : ∀ x x' : M, π.base x = π.base x' ↔ ∃ h : H, (ρ h).hom.base x = x')
    (hcat : ∀ (T : Scheme.{u}) (f : M ⟶ T), (∀ h : H, (ρ h).hom ≫ f = f) → ∃! f' : X ⟶ T, π ≫ f' = f)
    (V : M.Opens) (hVcl : IsClosed (V : Set M)) (hV : ∀ h : H, (ρ h).hom ⁻¹ᵁ V = V) :
    ∃ (U : X.Opens) (hUV : π ⁻¹ᵁ U = V), IsClosed (U : Set X) ∧ Set.image π.base (V : Set M) = (U : Set X) ∧
      ∀ (T : Scheme.{u}) (f : (V : Scheme.{u}) ⟶ T),
        (∀ h : H, (ρ h).hom.resLE V V (by rw [hV h]) ≫ f = f) →
        ∃! f' : (U : Scheme.{u}) ⟶ T, π.resLE U V (by rw [hUV]) ≫ f' = f :=
  QuotRestrict.main ρ π hπ hint hsurj horbit hcat V hVcl hV

end S_AlgebraicGeometry_Scheme_exists_opens_isClosed_preimage_eq_existsUnique_of_quotient
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_exists_opens_isClosed_preimage_eq_existsUnique_of_quotient.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.exists_opens_isClosed_preimage_eq_existsUnique_of_quotient
    {M X : Scheme.{u}} {H : Type} [Group H] [Finite H] (ρ : H →* Aut M) (π : M ⟶ X)
    (hπ : ∀ h : H, (ρ h).hom ≫ π = π) (hint : IsIntegralHom π) (hsurj : Function.Surjective π.base)
    (horbit : ∀ x x' : M, π.base x = π.base x' ↔ ∃ h : H, (ρ h).hom.base x = x')
    (hcat : ∀ (T : Scheme.{u}) (f : M ⟶ T), (∀ h : H, (ρ h).hom ≫ f = f) → ∃! f' : X ⟶ T, π ≫ f' = f)
    (V : M.Opens) (hVcl : IsClosed (V : Set M)) (hV : ∀ h : H, (ρ h).hom ⁻¹ᵁ V = V) :
    ∃ (U : X.Opens) (hUV : π ⁻¹ᵁ U = V), IsClosed (U : Set X) ∧ Set.image π.base (V : Set M) = (U : Set X) ∧
      ∀ (T : Scheme.{u}) (f : (V : Scheme.{u}) ⟶ T),
        (∀ h : H, (ρ h).hom.resLE V V (by rw [hV h]) ≫ f = f) →
        ∃! f' : (U : Scheme.{u}) ⟶ T, π.resLE U V (by rw [hUV]) ≫ f' = f := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_exists_opens_isClosed_preimage_eq_existsUnique_of_quotient.solution

end
