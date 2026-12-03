import Definitions.Def_AutomorphicForm_FactorizableTestFn
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.Sheaves.Init
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util
namespace P2MW.S_AutomorphicForm_continuous_and_hasCompactSupport_of_isFactorizableTestFn

set_option autoImplicit false

open NumberField NumberField.InfinitePlace NumberField.InfinitePlace.Completion IsDedekindDomain
p2m_open "NumberField.InfiniteAdeleRing AutomorphicForm Topology"
open scoped Classical

noncomputable section

namespace M4aP3B
namespace Rows
namespace TestFnTop

variable (F : Type) [Field F] [NumberField F]

omit [NumberField F] in
theorem continuous_ringEquiv_mixedSpace : Continuous (ringEquiv_mixedSpace F) := by
  refine continuous_prodMk.2 ⟨continuous_pi fun v => ?_, continuous_pi fun v => ?_⟩
  · exact (isometry_extensionEmbeddingOfIsReal v.2).continuous.comp (continuous_apply _)
  · exact (isometry_extensionEmbedding v.1).continuous.comp (continuous_apply _)

omit [NumberField F] in
theorem continuous_archEntries : Continuous (archEntries F) :=
  continuous_pi fun i => continuous_pi fun j =>
    (continuous_ringEquiv_mixedSpace F).comp (Units.continuous_val.matrix_elem i j)

theorem continuous_of_isArchTestFactor {fa : GL (Fin 2) (InfiniteAdeleRing F) → ℂ}
    (h : IsArchTestFactor F fa) : Continuous fa := by
  obtain ⟨⟨Φ, hΦ, hfa⟩, -⟩ := h
  rw [show fa = Φ ∘ archEntries F from funext hfa]
  exact hΦ.continuous.comp (continuous_archEntries F)

theorem continuous_of_isFactorizableTestFn {f : GL (Fin 2) (AdeleRing (𝓞 F) F) → ℂ}
    (hf : IsFactorizableTestFn F f) : Continuous f := by
  obtain ⟨fa, ff, hfa, hff, hfg⟩ := hf
  rw [show f = fun g => fa (AdelicLevel.glArch (𝓞 F) F g) * ff (AdelicLevel.glFin (𝓞 F) F g)
    from funext hfg]
  exact ((continuous_of_isArchTestFactor F hfa).comp (AdelicLevel.continuous_glArch (𝓞 F) F)).mul
    (hff.1.continuous.comp (AdelicLevel.continuous_glFin (𝓞 F) F))

def zip (p : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F) × Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 F) F)) :
    Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F) :=
  Matrix.of fun i j => (p.1 i j, p.2 i j)

theorem continuous_zip : Continuous (zip F) :=
  continuous_matrix fun i j => (continuous_fst.matrix_elem i j).prodMk (continuous_snd.matrix_elem i j)

theorem zip_glArch_glFin (g : GL (Fin 2) (AdeleRing (𝓞 F) F)) :
    zip F ((AdelicLevel.glArch (𝓞 F) F g : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F)),
      (AdelicLevel.glFin (𝓞 F) F g : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 F) F)))
      = (g : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) :=
  Matrix.ext fun _ _ => rfl

theorem isCompact_preimage_glArch_inter_preimage_glFin
    {Ka : Set (GL (Fin 2) (InfiniteAdeleRing F))} {Kf : Set (GL (Fin 2) (FiniteAdeleRing (𝓞 F) F))}
    (hKa : IsCompact Ka) (hKa' : IsClosed Ka) (hKf : IsCompact Kf) (hKf' : IsClosed Kf) :
    IsCompact (AdelicLevel.glArch (𝓞 F) F ⁻¹' Ka ∩ AdelicLevel.glFin (𝓞 F) F ⁻¹' Kf) := by
  set K := AdelicLevel.glArch (𝓞 F) F ⁻¹' Ka ∩ AdelicLevel.glFin (𝓞 F) F ⁻¹' Kf with hK
  have he : IsClosedEmbedding (Units.embedProduct (Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))) :=
    Units.isClosedEmbedding_embedProduct
  have hKclosed : IsClosed K :=
    (hKa'.preimage (AdelicLevel.continuous_glArch (𝓞 F) F)).inter
      (hKf'.preimage (AdelicLevel.continuous_glFin (𝓞 F) F))

  let Ψ : (Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F) × Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 F) F)) ×
      (Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F) × Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 F) F)) →
      Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F) × (Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))ᵐᵒᵖ :=
    fun q => (zip F q.1, MulOpposite.op (zip F q.2))
  have hΨ : Continuous Ψ :=
    ((continuous_zip F).comp continuous_fst).prodMk
      (MulOpposite.continuous_op.comp ((continuous_zip F).comp continuous_snd))
  have hC : IsCompact (Ψ '' (((Units.val '' Ka) ×ˢ (Units.val '' Kf)) ×ˢ
      (((fun u => ((u⁻¹ : GL (Fin 2) (InfiniteAdeleRing F)) : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F))) '' Ka) ×ˢ
       ((fun u => ((u⁻¹ : GL (Fin 2) (FiniteAdeleRing (𝓞 F) F)) : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 F) F))) '' Kf)))) :=
    (((hKa.image Units.continuous_val).prod (hKf.image Units.continuous_val)).prod
      ((hKa.image Units.continuous_coe_inv).prod (hKf.image Units.continuous_coe_inv))).image hΨ
  have hsub : Units.embedProduct _ '' K ⊆ Ψ '' (((Units.val '' Ka) ×ˢ (Units.val '' Kf)) ×ˢ
      (((fun u => ((u⁻¹ : GL (Fin 2) (InfiniteAdeleRing F)) : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F))) '' Ka) ×ˢ
       ((fun u => ((u⁻¹ : GL (Fin 2) (FiniteAdeleRing (𝓞 F) F)) : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 F) F))) '' Kf))) := by
    rintro _ ⟨g, ⟨hga, hgf⟩, rfl⟩
    refine ⟨(((AdelicLevel.glArch (𝓞 F) F g : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F)),
        (AdelicLevel.glFin (𝓞 F) F g : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 F) F))),
        (((AdelicLevel.glArch (𝓞 F) F g)⁻¹ : GL (Fin 2) (InfiniteAdeleRing F)),
         (((AdelicLevel.glFin (𝓞 F) F g)⁻¹ : GL (Fin 2) (FiniteAdeleRing (𝓞 F) F)) :
            Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 F) F)))),
      ⟨⟨⟨_, hga, rfl⟩, ⟨_, hgf, rfl⟩⟩, ⟨⟨_, hga, rfl⟩, ⟨_, hgf, rfl⟩⟩⟩, ?_⟩
    show (zip F _, MulOpposite.op (zip F _)) = _
    rw [Units.embedProduct_apply, zip_glArch_glFin, ← map_inv, ← map_inv, zip_glArch_glFin]
  exact he.isInducing.isCompact_iff.mpr (hC.of_isClosed_subset (he.isClosedMap K hKclosed) hsub)

theorem hasCompactSupport_of_isFactorizableTestFn {f : GL (Fin 2) (AdeleRing (𝓞 F) F) → ℂ}
    (hf : IsFactorizableTestFn F f) : HasCompactSupport f := by
  obtain ⟨fa, ff, hfa, hff, hfg⟩ := hf
  refine HasCompactSupport.intro'
    (isCompact_preimage_glArch_inter_preimage_glFin F hfa.2.isCompact (isClosed_tsupport fa)
      hff.2.isCompact (isClosed_tsupport ff))
    (((isClosed_tsupport fa).preimage (AdelicLevel.continuous_glArch (𝓞 F) F)).inter
      ((isClosed_tsupport ff).preimage (AdelicLevel.continuous_glFin (𝓞 F) F))) fun g hg => ?_
  rw [hfg]
  rcases not_and_or.mp hg with h | h
  · rw [image_eq_zero_of_notMem_tsupport h, zero_mul]
  · rw [image_eq_zero_of_notMem_tsupport h, mul_zero]

theorem continuous_and_hasCompactSupport_of_isFactorizableTestFn_impl (F : Type) [Field F] [NumberField F]
    (f : GL (Fin 2) (AdeleRing (𝓞 F) F) → ℂ) (hf : AutomorphicForm.IsFactorizableTestFn F f) :
    Continuous f ∧ HasCompactSupport f :=
  ⟨continuous_of_isFactorizableTestFn F hf, hasCompactSupport_of_isFactorizableTestFn F hf⟩

end M4aP3B.Rows.TestFnTop

end

p2m_open "NumberField NumberField.InfinitePlace.NumberField IsDedekindDomain"

theorem solution (F : Type) [Field F] [NumberField F]
    (f : GL (Fin 2) (AdeleRing (𝓞 F) F) → ℂ) (hf : AutomorphicForm.IsFactorizableTestFn F f) :
    Continuous f ∧ HasCompactSupport f := by
  exact M4aP3B.Rows.TestFnTop.continuous_and_hasCompactSupport_of_isFactorizableTestFn_impl F f hf
