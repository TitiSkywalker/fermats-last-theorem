import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Opposite
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.IsoCat
import Mathlib.CategoryTheory.Sites.Coherent.SheafComparison
import Mathlib.CategoryTheory.SmallObject.Construction
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.EffectiveEpi
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.AlgebraicGeometry.Sites.SheafQuasiCompact
import Mathlib.AlgebraicTopology.RelativeCellComplex.AttachCells
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Preadditive.Opposite
import Mathlib.CategoryTheory.Sites.Coherent.Comparison
import Mathlib.CategoryTheory.Sites.Coherent.ExtensiveSheaves
import Mathlib.CategoryTheory.Sites.Coherent.ReflectsPrecoherent
import Mathlib.CategoryTheory.Sites.Coherent.ReflectsPreregular
import Mathlib.CategoryTheory.Sites.DenseSubsite.InducedTopology
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Satisfiability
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_bijective_pi_map_of_fppf_sheaf

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry Opposite

theorem FinProdAux.isIso_sigmaSpec {ι : Type u} [Finite ι] (A : ι → CommRingCat.{u}) :
    IsIso (AlgebraicGeometry.sigmaSpec A) := inferInstance

theorem solution
    (E : Sheaf Scheme.fppfTopology.{u} AddCommGrpCat.{u + 1}) {ι : Type u} [Finite ι] (A : ι → CommRingCat.{u}) :
    Function.Bijective (fun (x : ToType (E.obj.obj (op (Spec (CommRingCat.of (∀ i, A i)))))) (i : ι) =>
      E.obj.map (Spec.map (CommRingCat.ofHom (Pi.evalRingHom (fun i => A i) i))).op x) := by
  classical

  let F : Scheme.{u}ᵒᵖ ⥤ Type (u + 1) := E.obj ⋙ forget AddCommGrpCat.{u + 1}
  have hF : Presieve.IsSheaf Scheme.fppfTopology.{u} F :=
    (isSheaf_iff_isSheaf_of_type _ _).mp
      ((Presheaf.isSheaf_iff_isSheaf_forget Scheme.fppfTopology.{u} E.obj (forget AddCommGrpCat.{u + 1})).mp
        E.property)
  have hle : Scheme.zariskiTopology.{u} ≤ Scheme.fppfTopology.{u} :=
    Precoverage.toGrothendieck_mono Scheme.zariskiPrecoverage_le_fppfPrecoverage
  have hZ : Presieve.IsSheaf Scheme.zariskiTopology.{u} F := Presieve.isSheaf_of_le F hle hF
  haveI : PreservesLimitsOfShape (Discrete ι) F := preservesLimitsOfShape_discrete_of_isSheaf_zariskiTopology hZ

  let X : ι → Scheme.{u} := fun i => Spec (A i)
  let c : Cofan X := Cofan.mk (Spec (CommRingCat.of (∀ i, A i)))
    (fun i => Spec.map (CommRingCat.ofHom (Pi.evalRingHom (fun i => A i) i)))
  haveI hiso : IsIso (AlgebraicGeometry.sigmaSpec A) := FinProdAux.isIso_sigmaSpec A
  have hc : IsColimit c := (coproductIsCoproduct X).ofIsoColimit
    (Cocone.ext (@asIso _ _ _ _ (AlgebraicGeometry.sigmaSpec A) hiso) (by rintro ⟨i⟩; exact ι_sigmaSpec A i))

  have hl : IsLimit (F.mapCone c.op) := isLimitOfPreserves F (Cofan.IsColimit.op hc)
  let t := Types.isLimitEquivSections hl

  have hsec : ∀ (v : ∀ i, F.obj (op (X i))),
      (fun j : Discrete ι => (v j.as : ((Discrete.functor fun i => op (X i)) ⋙ F).obj j)) ∈
        ((Discrete.functor fun i => op (X i)) ⋙ F).sections := by
    intro v j j' f
    obtain ⟨i⟩ := j
    obtain ⟨i'⟩ := j'
    obtain rfl : i = i' := Discrete.eq_of_hom f
    rw [show f = 𝟙 _ from Subsingleton.elim _ _, CategoryTheory.Functor.map_id]
    rfl
  change Function.Bijective (fun (x : F.obj (op c.pt)) (i : ι) => F.map (c.inj i).op x)
  have key : ∀ (x : F.obj (op c.pt)) (i : ι), F.map (c.inj i).op x = (t x).1 ⟨i⟩ := fun x i =>
    (Types.isLimitEquivSections_apply hl ⟨i⟩ x).symm
  constructor
  · intro x y hxy
    apply t.injective
    refine Subtype.ext (funext fun ⟨i⟩ => ?_)
    rw [← key, ← key]
    exact congrFun hxy i
  · intro v
    refine ⟨t.symm ⟨_, hsec v⟩, funext fun i => ?_⟩
    show F.map (c.inj i).op (t.symm ⟨_, hsec v⟩) = v i
    rw [key, Equiv.apply_symm_apply]

end S_AlgebraicGeometry_Scheme_bijective_pi_map_of_fppf_sheaf
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_bijective_pi_map_of_fppf_sheaf.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry Opposite

theorem AlgebraicGeometry.Scheme.bijective_pi_map_of_fppf_sheaf
    (E : Sheaf Scheme.fppfTopology.{u} AddCommGrpCat.{u + 1}) {ι : Type u} [Finite ι] (A : ι → CommRingCat.{u}) :
    Function.Bijective (fun (x : ToType (E.obj.obj (op (Spec (CommRingCat.of (∀ i, A i)))))) (i : ι) =>
      E.obj.map (Spec.map (CommRingCat.ofHom (Pi.evalRingHom (fun i => A i) i))).op x) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_bijective_pi_map_of_fppf_sheaf.solution

end
