import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FinitePresentation
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Preserves.Over
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Presentable.Finite
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_CommRingCat_isPushout_of_isPullback_of_isPullback_of_isPushout_of_surjective

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits

universe u

namespace RBCProof

theorem pb_exists {P X Y Z : CommRingCat.{u}} {fst : P ⟶ X} {snd : P ⟶ Y} {f : X ⟶ Z} {g : Y ⟶ Z}
    (h : IsPullback fst snd f g) (x : X) (y : Y) (hxy : f x = g y) : ∃ p : P, fst p = x ∧ snd p = y := by
  let e := h.isLimit.conePointUniqueUpToIso (CommRingCat.pullbackConeIsLimit f g)
  have h1 := h.isLimit.conePointUniqueUpToIso_inv_comp (CommRingCat.pullbackConeIsLimit f g) WalkingCospan.left
  have h2 := h.isLimit.conePointUniqueUpToIso_inv_comp (CommRingCat.pullbackConeIsLimit f g) WalkingCospan.right
  let v : RingHom.eqLocus (f.hom.comp (RingHom.fst X Y)) (g.hom.comp (RingHom.snd X Y)) := ⟨(x, y), hxy⟩
  refine ⟨e.inv v, ?_, ?_⟩
  · have := congrArg (fun k : _ ⟶ X => k v) h1
    simp [CommRingCat.pullbackCone] at this
    exact this
  · have := congrArg (fun k : _ ⟶ Y => k v) h2
    simp [CommRingCat.pullbackCone] at this
    exact this

theorem pb_ext {P X Y Z : CommRingCat.{u}} {fst : P ⟶ X} {snd : P ⟶ Y} {f : X ⟶ Z} {g : Y ⟶ Z}
    (h : IsPullback fst snd f g) (p q : P) (h1 : fst p = fst q) (h2 : snd p = snd q) : p = q := by
  let e := h.isLimit.conePointUniqueUpToIso (CommRingCat.pullbackConeIsLimit f g)
  have k1 := h.isLimit.conePointUniqueUpToIso_hom_comp (CommRingCat.pullbackConeIsLimit f g) WalkingCospan.left
  have k2 := h.isLimit.conePointUniqueUpToIso_hom_comp (CommRingCat.pullbackConeIsLimit f g) WalkingCospan.right
  have hinj : Function.Injective e.hom := e.commRingCatIsoToRingEquiv.injective
  apply hinj
  have k1p := congrArg (fun k : P ⟶ X => k p) k1
  have k1q := congrArg (fun k : P ⟶ X => k q) k1
  have k2p := congrArg (fun k : P ⟶ Y => k p) k2
  have k2q := congrArg (fun k : P ⟶ Y => k q) k2
  simp only [CommRingCat.pullbackCone, PullbackCone.mk_π_app_left, PullbackCone.mk_π_app_right, CommRingCat.hom_comp,
    CommRingCat.hom_ofHom, RingHom.coe_comp, Function.comp_apply] at k1p k1q k2p k2q
  apply Subtype.ext
  apply Prod.ext
  · exact k1p.trans (h1.trans k1q.symm)
  · exact k2p.trans (h2.trans k2q.symm)

theorem po_surj {C C₀ A A₀ : CommRingCat.{u}} {φ : C ⟶ C₀} {u : C ⟶ A} {u₀ : C₀ ⟶ A₀} {q : A ⟶ A₀}
    (h : IsPushout φ u u₀ q) (hφ : Function.Surjective φ) : Function.Surjective q := by
  have htop := CommRingCat.closure_range_union_range_eq_top_of_isPushout h
  have hsub : Set.range u₀ ∪ Set.range q ⊆ (q.hom.range : Set A₀) := by
    rintro z (⟨c₀, rfl⟩ | ⟨a, rfl⟩)
    · obtain ⟨c, rfl⟩ := hφ c₀
      refine ⟨u c, ?_⟩
      have := congrArg (fun k : C ⟶ A₀ => k c) h.w
      simpa using this.symm
    · exact ⟨a, rfl⟩
  have hle : Subring.closure (Set.range u₀ ∪ Set.range q) ≤ q.hom.range := Subring.closure_le.mpr hsub
  rw [htop, top_le_iff] at hle
  intro z
  have hz : z ∈ q.hom.range := hle ▸ Subring.mem_top z
  exact hz

theorem po_ker {C C₀ A A₀ : CommRingCat.{u}} {φ : C ⟶ C₀} {u : C ⟶ A} {u₀ : C₀ ⟶ A₀} {q : A ⟶ A₀}
    (h : IsPushout φ u u₀ q) (hφ : Function.Surjective φ) :
    RingHom.ker q.hom = (RingHom.ker φ.hom).map u.hom := by
  apply le_antisymm
  ·
    set I : Ideal A := (RingHom.ker φ.hom).map u.hom with hI
    have hker : RingHom.ker φ.hom ≤ RingHom.ker ((Ideal.Quotient.mk I).comp u.hom) := by
      intro c hc
      rw [RingHom.mem_ker, RingHom.comp_apply, Ideal.Quotient.eq_zero_iff_mem]
      exact Ideal.mem_map_of_mem _ hc
    let c₀ : C₀ →+* A ⧸ I := φ.hom.liftOfSurjective hφ ⟨(Ideal.Quotient.mk I).comp u.hom, hker⟩
    have hc₀ : c₀.comp φ.hom = (Ideal.Quotient.mk I).comp u.hom := RingHom.liftOfSurjective_comp _ hφ _
    have hw : φ ≫ CommRingCat.ofHom c₀ = u ≫ CommRingCat.ofHom (Ideal.Quotient.mk I) := by
      ext c
      exact congrArg (fun k : C →+* A ⧸ I => k c) hc₀
    let d := h.desc (CommRingCat.ofHom c₀) (CommRingCat.ofHom (Ideal.Quotient.mk I)) hw
    have hd : q ≫ d = CommRingCat.ofHom (Ideal.Quotient.mk I) := h.inr_desc _ _ hw
    intro x hx
    rw [RingHom.mem_ker] at hx
    have := congrArg (fun k : A ⟶ CommRingCat.of (A ⧸ I) => k x) hd
    simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, hx, map_zero, CommRingCat.hom_ofHom] at this
    exact Ideal.Quotient.eq_zero_iff_mem.mp this.symm
  · rw [Ideal.map_le_iff_le_comap]
    intro c hc
    rw [RingHom.mem_ker] at hc
    rw [Ideal.mem_comap, RingHom.mem_ker]
    have := congrArg (fun k : C ⟶ A₀ => k c) h.w
    simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, hc, map_zero] at this
    exact this.symm

theorem half {P C' C'' C₀ A A' A'' A₀ : CommRingCat.{u}}
    {p' : P ⟶ C'} {p'' : P ⟶ C''} {φ' : C' ⟶ C₀} {φ'' : C'' ⟶ C₀} (hC : IsPullback p' p'' φ' φ'')
    {a' : A ⟶ A'} {a'' : A ⟶ A''} {q' : A' ⟶ A₀} {q'' : A'' ⟶ A₀} (hA : IsPullback a' a'' q' q'')
    (u : P ⟶ A) (u' : C' ⟶ A') (u'' : C'' ⟶ A'') (u₀ : C₀ ⟶ A₀)
    (hu' : p' ≫ u' = u ≫ a') (hu'' : p'' ≫ u'' = u ≫ a'') (hq' : φ' ≫ u₀ = u' ≫ q') (hq'' : φ'' ≫ u₀ = u'' ≫ q'')
    (hφ' : Function.Surjective φ'.hom) (hφ'' : Function.Surjective φ''.hom)
    (hco' : IsPushout φ' u' u₀ q') (hco'' : IsPushout φ'' u'' u₀ q'') :
    IsPushout p' u u' a' := by

  have hq''s : Function.Surjective q''.hom := po_surj hco'' hφ''
  have hq's : Function.Surjective q'.hom := po_surj hco' hφ'
  have hp's : Function.Surjective p'.hom := by
    intro c'
    obtain ⟨c'', hc''⟩ := hφ'' (φ' c')
    obtain ⟨j, hj, -⟩ := pb_exists hC c' c'' hc''.symm
    exact ⟨j, hj⟩
  have ha's : Function.Surjective a'.hom := by
    intro x'
    obtain ⟨x'', hx''⟩ := hq''s (q' x')
    obtain ⟨x, hx, -⟩ := pb_exists hA x' x'' hx''.symm
    exact ⟨x, hx⟩
  have ha''s : Function.Surjective a''.hom := by
    intro x''
    obtain ⟨x', hx'⟩ := hq's (q'' x'')
    obtain ⟨x, -, hx⟩ := pb_exists hA x' x'' hx'
    exact ⟨x, hx⟩

  have hker : RingHom.ker a'.hom ≤ (RingHom.ker p'.hom).map u.hom := by

    have key : ∀ x'' ∈ (RingHom.ker φ''.hom).map u''.hom, ∃ z ∈ (RingHom.ker p'.hom).map u.hom, a' z = 0 ∧ a'' z = x'' := by
      intro x'' hx''
      refine Submodule.span_induction (p := fun x'' _ => ∃ z ∈ (RingHom.ker p'.hom).map u.hom, a' z = 0 ∧ a'' z = x'') ?_ ?_ ?_ ?_ hx''
      · rintro y ⟨i, hi, rfl⟩
        obtain ⟨j, hj1, hj2⟩ := pb_exists hC (0 : C') i (by rw [map_zero]; exact (RingHom.mem_ker.mp hi).symm)
        refine ⟨u j, Ideal.mem_map_of_mem _ (by rw [RingHom.mem_ker]; exact hj1), ?_, ?_⟩
        · have := congrArg (fun k : P ⟶ A' => k j) hu'
          simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, hj1, map_zero] at this
          exact this.symm
        · have := congrArg (fun k : P ⟶ A'' => k j) hu''
          simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, hj2] at this
          exact this.symm
      · exact ⟨0, Ideal.zero_mem _, map_zero _, map_zero _⟩
      · rintro x y - - ⟨z, hz, hz1, hz2⟩ ⟨w, hw, hw1, hw2⟩
        exact ⟨z + w, Ideal.add_mem _ hz hw, by rw [map_add, hz1, hw1, add_zero], by rw [map_add, hz2, hw2]⟩
      · rintro r x - ⟨z, hz, hz1, hz2⟩
        obtain ⟨s, rfl⟩ := ha''s r
        exact ⟨s * z, Ideal.mul_mem_left _ _ hz, by rw [map_mul, hz1, mul_zero], by rw [smul_eq_mul, map_mul, hz2]⟩
    intro x hx
    rw [RingHom.mem_ker] at hx
    have hx'' : a'' x ∈ (RingHom.ker φ''.hom).map u''.hom := by
      rw [← po_ker hco'' hφ'', RingHom.mem_ker]
      have := congrArg (fun k : A ⟶ A₀ => k x) hA.w
      simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, hx, map_zero] at this
      exact this.symm
    obtain ⟨z, hz, hz1, hz2⟩ := key _ hx''
    have : x = z := pb_ext hA x z (by rw [hx, hz1]) (by rw [hz2])
    rw [this]; exact hz

  refine IsPushout.of_isColimit' ⟨hu'⟩ (PushoutCocone.IsColimit.mk hu' (fun s => CommRingCat.ofHom
      (a'.hom.liftOfSurjective ha's ⟨s.inr.hom, hker.trans ?_⟩)) ?_ ?_ ?_)
  ·
    rw [Ideal.map_le_iff_le_comap]
    intro j hj
    rw [RingHom.mem_ker] at hj
    rw [Ideal.mem_comap, RingHom.mem_ker]
    have := congrArg (fun k : P ⟶ s.pt => k j) s.condition
    simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, hj, map_zero] at this
    exact this.symm
  · intro s
    ext c'
    obtain ⟨j, rfl⟩ := hp's c'
    have h1 := congrArg (fun k : P ⟶ A' => k j) hu'
    have h2 := congrArg (fun k : P ⟶ s.pt => k j) s.condition
    simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply] at h1 h2
    simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, CommRingCat.hom_ofHom, h1,
      RingHom.liftOfSurjective_comp_apply]
    exact h2.symm
  · intro s
    ext x
    simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, CommRingCat.hom_ofHom,
      RingHom.liftOfSurjective_comp_apply]
  · intro s m h1 h2
    ext x'
    obtain ⟨x, rfl⟩ := ha's x'
    have := congrArg (fun k : A ⟶ s.pt => k x) h2
    simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply] at this
    simp only [CommRingCat.hom_ofHom, RingHom.liftOfSurjective_comp_apply, this]

end RBCProof

theorem solution
    {P C' C'' C₀ A A' A'' A₀ : CommRingCat.{u}}
    {p' : P ⟶ C'} {p'' : P ⟶ C''} {φ' : C' ⟶ C₀} {φ'' : C'' ⟶ C₀} (hC : IsPullback p' p'' φ' φ'')
    {a' : A ⟶ A'} {a'' : A ⟶ A''} {q' : A' ⟶ A₀} {q'' : A'' ⟶ A₀} (hA : IsPullback a' a'' q' q'')
    (u : P ⟶ A) (u' : C' ⟶ A') (u'' : C'' ⟶ A'') (u₀ : C₀ ⟶ A₀)
    (hu' : p' ≫ u' = u ≫ a') (hu'' : p'' ≫ u'' = u ≫ a'') (hq' : φ' ≫ u₀ = u' ≫ q') (hq'' : φ'' ≫ u₀ = u'' ≫ q'')
    (hφ' : Function.Surjective φ'.hom) (hφ'' : Function.Surjective φ''.hom)
    (hco' : IsPushout φ' u' u₀ q') (hco'' : IsPushout φ'' u'' u₀ q'') :
    IsPushout p' u u' a' ∧ IsPushout p'' u u'' a'' :=
  ⟨RBCProof.half hC hA u u' u'' u₀ hu' hu'' hq' hq'' hφ' hφ'' hco' hco'',
   RBCProof.half hC.flip hA.flip u u'' u' u₀ hu'' hu' hq'' hq' hφ'' hφ' hco'' hco'⟩

end S_CommRingCat_isPushout_of_isPullback_of_isPullback_of_isPushout_of_surjective
end P2MW

-- merged from Theorems/Thm_CommRingCat_isPushout_of_isPullback_of_isPullback_of_isPushout_of_surjective.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits

universe u

theorem CommRingCat.isPushout_of_isPullback_of_isPullback_of_isPushout_of_surjective
    {P C' C'' C₀ A A' A'' A₀ : CommRingCat.{u}}
    {p' : P ⟶ C'} {p'' : P ⟶ C''} {φ' : C' ⟶ C₀} {φ'' : C'' ⟶ C₀} (hC : IsPullback p' p'' φ' φ'')
    {a' : A ⟶ A'} {a'' : A ⟶ A''} {q' : A' ⟶ A₀} {q'' : A'' ⟶ A₀} (hA : IsPullback a' a'' q' q'')
    (u : P ⟶ A) (u' : C' ⟶ A') (u'' : C'' ⟶ A'') (u₀ : C₀ ⟶ A₀)
    (hu' : p' ≫ u' = u ≫ a') (hu'' : p'' ≫ u'' = u ≫ a'') (hq' : φ' ≫ u₀ = u' ≫ q') (hq'' : φ'' ≫ u₀ = u'' ≫ q'')
    (hφ' : Function.Surjective φ'.hom) (hφ'' : Function.Surjective φ''.hom)
    (hco' : IsPushout φ' u' u₀ q') (hco'' : IsPushout φ'' u'' u₀ q'') :
    IsPushout p' u u' a' ∧ IsPushout p'' u u'' a'' := by p2m_exact_reverting @_root_.P2MW.S_CommRingCat_isPushout_of_isPullback_of_isPullback_of_isPushout_of_surjective.solution

end
