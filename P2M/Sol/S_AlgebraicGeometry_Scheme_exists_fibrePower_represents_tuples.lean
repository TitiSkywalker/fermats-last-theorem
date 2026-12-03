import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.RingTheory.RingHom.FinitePresentation
import Mathlib.RingTheory.Spectrum.Prime.Chevalley
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_exists_fibrePower_represents_tuples

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {B Y : Scheme.{u}} (πY : Y ⟶ B) (n : ℕ) :
    ∃ (P : Scheme.{u}) (πP : P ⟶ B) (q : Fin n → (P ⟶ Y)),
      (∀ l, q l ≫ πY = πP) ∧
      (∀ (T : Scheme.{u}) (t : T ⟶ B) (g : Fin n → (T ⟶ Y)), (∀ l, g l ≫ πY = t) →
        ∃! G : T ⟶ P, G ≫ πP = t ∧ ∀ l, G ≫ q l = g l) ∧
      (IsSeparated πY → IsSeparated πP) ∧
      (LocallyOfFiniteType πY → LocallyOfFiniteType πP) ∧
      (LocallyOfFinitePresentation πY → LocallyOfFinitePresentation πP) ∧
      (∀ U : Fin n → Y.Opens, (∀ l, IsClosed ((U l : Set Y))) → (∀ l, QuasiCompact ((U l).ι ≫ πY)) →
        IsClosed ((⨅ l, (q l) ⁻¹ᵁ (U l) : P.Opens) : Set P) ∧
        QuasiCompact ((⨅ l, (q l) ⁻¹ᵁ (U l)).ι ≫ πP)) := by
  classical

  have coe_iInf : ∀ {Z : Scheme.{u}} {k : ℕ} (V : Fin k → Z.Opens),
      ((⨅ j, V j : Z.Opens) : Set Z) = ⋂ j, (V j : Set Z) := by
    intro Z k V
    rw [← Finset.inf_univ_eq_iInf, TopologicalSpace.Opens.coe_finset_inf, Finset.inf_univ_eq_iInf,
      Set.iInf_eq_iInter]
    rfl

  have preimage_iInf : ∀ {Z Z' : Scheme.{u}} (g : Z ⟶ Z') {k : ℕ} (V : Fin k → Z'.Opens),
      g ⁻¹ᵁ (⨅ j, V j) = ⨅ j, g ⁻¹ᵁ (V j) := by
    intro Z Z' g k V
    apply TopologicalSpace.Opens.ext
    rw [coe_iInf, Scheme.Hom.coe_preimage, coe_iInf, Set.preimage_iInter]
    rfl

  have iInf_snoc : ∀ {Z : Scheme.{u}} {k : ℕ} (F : Fin (k + 1) → Z.Opens),
      (⨅ l, F l) = (⨅ i : Fin k, F i.castSucc) ⊓ F (Fin.last k) := by
    intro Z k F
    apply le_antisymm
    · exact le_inf (le_iInf fun i => iInf_le _ _) (iInf_le _ _)
    · exact le_iInf fun l => Fin.lastCases inf_le_right (fun i => inf_le_left.trans (iInf_le _ i)) l
  induction n with
  | zero =>
    refine ⟨B, 𝟙 B, fun l => l.elim0, fun l => l.elim0, ?_, fun _ => inferInstance, fun _ => inferInstance,
      fun _ => inferInstance, ?_⟩
    · intro T t g hg
      refine ⟨t, ⟨Category.comp_id t, fun l => l.elim0⟩, fun G hG => ?_⟩
      rw [← hG.1, Category.comp_id]
    · intro U hUc hUq
      have htop : (⨅ l, (Fin.elim0 l : B ⟶ Y) ⁻¹ᵁ (U l) : B.Opens) = ⊤ :=
        le_antisymm le_top (le_iInf fun l => l.elim0)
      rw [htop]
      refine ⟨by rw [TopologicalSpace.Opens.coe_top]; exact isClosed_univ, ?_⟩
      rw [Category.comp_id, ← Scheme.topIso_hom]
      infer_instance
  | succ n ih =>
    obtain ⟨P, πP, q, hq, huniv, hsep, hlft, hlfp, hpieces⟩ := ih
    refine ⟨pullback πP πY, pullback.fst πP πY ≫ πP,
      Fin.snoc (α := fun _ => (pullback πP πY ⟶ Y)) (fun i => pullback.fst πP πY ≫ q i) (pullback.snd πP πY),
      ?_, ?_, ?_, ?_, ?_, ?_⟩
    ·
      intro l
      refine Fin.lastCases ?_ (fun i => ?_) l
      · simp only [Fin.snoc_last]
        exact pullback.condition.symm
      · simp only [Fin.snoc_castSucc, Category.assoc, hq]
    ·
      intro T t g hg
      obtain ⟨G₀, ⟨hG₀t, hG₀q⟩, hG₀u⟩ := huniv T t (fun i => g i.castSucc) (fun i => hg i.castSucc)
      refine ⟨pullback.lift G₀ (g (Fin.last n)) (by rw [hG₀t, hg]), ⟨?_, ?_⟩, ?_⟩
      · rw [pullback.lift_fst_assoc, hG₀t]
      · intro l
        refine Fin.lastCases ?_ (fun i => ?_) l
        · simp only [Fin.snoc_last, pullback.lift_snd]
        · simp only [Fin.snoc_castSucc, pullback.lift_fst_assoc, hG₀q]
      · rintro G ⟨hGt, hGq⟩
        apply pullback.hom_ext
        · rw [pullback.lift_fst]
          apply hG₀u
          refine ⟨by rw [Category.assoc]; exact hGt, fun i => ?_⟩
          have h := hGq i.castSucc
          simp only [Fin.snoc_castSucc] at h
          rw [Category.assoc]
          exact h
        · rw [pullback.lift_snd]
          have h := hGq (Fin.last n)
          simp only [Fin.snoc_last] at h
          exact h
    · intro h; haveI := h; haveI := hsep h; infer_instance
    · intro h; haveI := h; haveI := hlft h; infer_instance
    · intro h; haveI := h; haveI := hlfp h; infer_instance
    ·
      intro U hUc hUq
      obtain ⟨hVc, hVq⟩ := hpieces (fun i => U i.castSucc) (fun i => hUc _) (fun i => hUq _)

      generalize hV : (⨅ i, (q i) ⁻¹ᵁ (U i.castSucc) : P.Opens) = V at hVc hVq
      have hW : (⨅ l, (Fin.snoc (α := fun _ => (pullback πP πY ⟶ Y)) (fun i => pullback.fst πP πY ≫ q i)
            (pullback.snd πP πY) l) ⁻¹ᵁ (U l) : (pullback πP πY).Opens) =
          pullback.fst πP πY ⁻¹ᵁ V ⊓ pullback.snd πP πY ⁻¹ᵁ (U (Fin.last n)) := by
        rw [iInf_snoc]
        simp only [Fin.snoc_castSucc, Fin.snoc_last]
        rw [← hV, preimage_iInf]
        rfl
      rw [hW]
      refine ⟨?_, ?_⟩
      · rw [TopologicalSpace.Opens.coe_inf, Scheme.Hom.coe_preimage, Scheme.Hom.coe_preimage]
        exact (hVc.preimage (pullback.fst πP πY).continuous).inter
          ((hUc (Fin.last n)).preimage (pullback.snd πP πY).continuous)
      ·
        haveI := hVq
        haveI := hUq (Fin.last n)
        let j := pullback.map (V.ι ≫ πP) ((U (Fin.last n)).ι ≫ πY) πP πY V.ι (U (Fin.last n)).ι (𝟙 B)
          (Category.comp_id _) (Category.comp_id _)
        have hrange : Set.range j =
            Set.range (pullback.fst πP πY ⁻¹ᵁ V ⊓ pullback.snd πP πY ⁻¹ᵁ (U (Fin.last n))).ι := by
          rw [Scheme.Opens.range_ι, TopologicalSpace.Opens.coe_inf, Scheme.Hom.coe_preimage,
            Scheme.Hom.coe_preimage]
          rw [Scheme.Pullback.range_map, Scheme.Opens.range_ι, Scheme.Opens.range_ι]
        have hfac : (pullback.fst πP πY ⁻¹ᵁ V ⊓ pullback.snd πP πY ⁻¹ᵁ (U (Fin.last n))).ι ≫
              pullback.fst πP πY ≫ πP =
            (IsOpenImmersion.isoOfRangeEq j _ hrange).inv ≫
              pullback.fst (V.ι ≫ πP) ((U (Fin.last n)).ι ≫ πY) ≫ (V.ι ≫ πP) := by
          calc (pullback.fst πP πY ⁻¹ᵁ V ⊓ pullback.snd πP πY ⁻¹ᵁ (U (Fin.last n))).ι ≫ pullback.fst πP πY ≫ πP
              = ((IsOpenImmersion.isoOfRangeEq j _ hrange).inv ≫ j) ≫ pullback.fst πP πY ≫ πP := by
                rw [IsOpenImmersion.isoOfRangeEq_inv_fac]
            _ = (IsOpenImmersion.isoOfRangeEq j _ hrange).inv ≫
                  pullback.fst (V.ι ≫ πP) ((U (Fin.last n)).ι ≫ πY) ≫ (V.ι ≫ πP) := by
                simp only [j, pullback.map, pullback.lift_fst_assoc, Category.assoc]
        rw [hfac]
        infer_instance

end S_AlgebraicGeometry_Scheme_exists_fibrePower_represents_tuples
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_exists_fibrePower_represents_tuples.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.Scheme.exists_fibrePower_represents_tuples
    {B Y : Scheme.{u}} (πY : Y ⟶ B) (n : ℕ) :
    ∃ (P : Scheme.{u}) (πP : P ⟶ B) (q : Fin n → (P ⟶ Y)),
      (∀ l, q l ≫ πY = πP) ∧
      (∀ (T : Scheme.{u}) (t : T ⟶ B) (g : Fin n → (T ⟶ Y)), (∀ l, g l ≫ πY = t) →
        ∃! G : T ⟶ P, G ≫ πP = t ∧ ∀ l, G ≫ q l = g l) ∧
      (IsSeparated πY → IsSeparated πP) ∧
      (LocallyOfFiniteType πY → LocallyOfFiniteType πP) ∧
      (LocallyOfFinitePresentation πY → LocallyOfFinitePresentation πP) ∧
      (∀ U : Fin n → Y.Opens, (∀ l, IsClosed ((U l : Set Y))) → (∀ l, QuasiCompact ((U l).ι ≫ πY)) →
        IsClosed ((⨅ l, (q l) ⁻¹ᵁ (U l) : P.Opens) : Set P) ∧
        QuasiCompact ((⨅ l, (q l) ⁻¹ᵁ (U l)).ι ≫ πP)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_exists_fibrePower_represents_tuples.solution

end
