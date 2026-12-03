import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.ZariskisMainTheorem
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.Morphisms.FlatDescent
import Mathlib.AlgebraicGeometry.Morphisms.QuasiFinite
import Mathlib.AlgebraicGeometry.Normalization
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.Order.Category.BddLat
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Etale.QuasiFinite
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_topologicalKrullDim_preimage_eq_of_isFinite_of_surjective

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

namespace DimFin

section Topology

open TopologicalSpace Topology Order

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

def imageIC (f : X → Y) (hf : Continuous f) (hc : IsClosedMap f) (T : IrreducibleCloseds X) :
    IrreducibleCloseds Y where
  carrier := f '' (T : Set X)
  isIrreducible' := T.isIrreducible.image f hf.continuousOn
  isClosed' := hc _ T.isClosed

@[scoped simp] theorem coe_imageIC (f : X → Y) (hf : Continuous f) (hc : IsClosedMap f) (T : IrreducibleCloseds X) :
    (imageIC f hf hc T : Set Y) = f '' (T : Set X) := rfl

theorem imageIC_strictMono [QuasiSober X] [T0Space Y] (f : X → Y) (hf : Continuous f) (hc : IsClosedMap f)
    (hfib : ∀ y, IsDiscrete (f ⁻¹' {y})) : StrictMono (imageIC f hf hc) := by
  intro T T' hlt
  have hle : imageIC f hf hc T ≤ imageIC f hf hc T' := by
    change f '' (T : Set X) ⊆ f '' (T' : Set X)
    exact Set.image_mono hlt.le
  refine lt_of_le_of_ne hle ?_
  intro heq
  have heq' : f '' (T : Set X) = f '' (T' : Set X) := congrArg (fun Z : IrreducibleCloseds Y => (Z : Set Y)) heq
  have hη : IsGenericPoint T.isIrreducible.genericPoint (T : Set X) :=
    T.isIrreducible.isGenericPoint_genericPoint T.isClosed
  have hη' : IsGenericPoint T'.isIrreducible.genericPoint (T' : Set X) :=
    T'.isIrreducible.isGenericPoint_genericPoint T'.isClosed
  have hfη : IsGenericPoint (f T.isIrreducible.genericPoint) (f '' (T : Set X)) := by
    have := hη.image hf
    rwa [(hc _ T.isClosed).closure_eq] at this
  have hfη' : IsGenericPoint (f T'.isIrreducible.genericPoint) (f '' (T' : Set X)) := by
    have := hη'.image hf
    rwa [(hc _ T'.isClosed).closure_eq] at this
  rw [heq'] at hfη
  have hff : f T.isIrreducible.genericPoint = f T'.isIrreducible.genericPoint := hfη.eq hfη'

  have hmem : T.isIrreducible.genericPoint ∈ (T' : Set X) := hlt.le hη.mem
  have hspec : T'.isIrreducible.genericPoint ⤳ T.isIrreducible.genericPoint := hη'.specializes hmem
  let F : Set X := f ⁻¹' {f T'.isIrreducible.genericPoint}
  have hηF : T.isIrreducible.genericPoint ∈ F := by show f _ ∈ ({_} : Set Y); rw [hff]; rfl
  have hη'F : T'.isIrreducible.genericPoint ∈ F := rfl
  haveI : DiscreteTopology F := isDiscrete_iff_discreteTopology.mp (hfib _)
  have hspecF : (⟨_, hη'F⟩ : F) ⤳ (⟨_, hηF⟩ : F) := (subtype_specializes_iff _ _).mpr hspec
  have heqpt : T'.isIrreducible.genericPoint = T.isIrreducible.genericPoint :=
    congrArg Subtype.val (specializes_iff_eq.mp hspecF)
  apply hlt.ne
  apply IrreducibleCloseds.ext
  rw [← hη.def, ← hη'.def, heqpt]

theorem exists_ltSeries_last_eq [QuasiSober Y] (f : X → Y) (hf : Continuous f) (hc : IsClosedMap f) :
    ∀ (n : ℕ) (l : LTSeries (IrreducibleCloseds Y)) (S : IrreducibleCloseds X),
      l.length = n → f '' (S : Set X) = (l.last : Set Y) →
      ∃ l' : LTSeries (IrreducibleCloseds X), l'.length = n ∧ l'.last = S := by
  intro n
  induction n with
  | zero =>
      intro l S _ _
      exact ⟨RelSeries.singleton _ S, rfl, RelSeries.last_singleton _⟩
  | succ n ih =>
      intro l S hl hS
      have hne : l.length ≠ 0 := by omega

      let T : IrreducibleCloseds Y := l.eraseLast.last
      have hTlt : T < l.last := l.eraseLast_last_rel_last hne

      have hη : IsGenericPoint T.isIrreducible.genericPoint (T : Set Y) :=
        T.isIrreducible.isGenericPoint_genericPoint T.isClosed
      have hηmem : T.isIrreducible.genericPoint ∈ f '' (S : Set X) := by
        rw [hS]; exact hTlt.le hη.mem
      obtain ⟨ξ, hξS, hξ⟩ := hηmem
      let S' : IrreducibleCloseds X := ⟨closure {ξ}, isIrreducible_singleton.closure, isClosed_closure⟩
      have hS' : f '' (S' : Set X) = (T : Set Y) := by
        show f '' closure {ξ} = (T : Set Y)
        rw [← hc.closure_image_eq_of_continuous hf, Set.image_singleton, hξ, hη.def]
      have hS'le : S' ≤ S := by
        change closure {ξ} ⊆ (S : Set X)
        exact closure_minimal (Set.singleton_subset_iff.mpr hξS) S.isClosed
      have hS'lt : S' < S := by
        refine lt_of_le_of_ne hS'le fun h => ?_
        have : (T : Set Y) = (l.last : Set Y) := by rw [← hS', ← hS, h]
        exact hTlt.ne (IrreducibleCloseds.ext this)
      obtain ⟨l'', hl'', hlast''⟩ := ih l.eraseLast S' (by simp [hl]) hS'
      refine ⟨l''.snoc S (hlast''.symm ▸ hS'lt), by simp [hl''], by simp⟩

theorem topologicalKrullDim_le_of_surjective [QuasiSober Y] (f : X → Y) (hf : Continuous f) (hc : IsClosedMap f)
    (hs : Function.Surjective f) : topologicalKrullDim Y ≤ topologicalKrullDim X := by
  unfold topologicalKrullDim
  refine iSup_le fun l => ?_

  have hη : IsGenericPoint l.last.isIrreducible.genericPoint (l.last : Set Y) :=
    l.last.isIrreducible.isGenericPoint_genericPoint l.last.isClosed
  obtain ⟨ξ, hξ⟩ := hs l.last.isIrreducible.genericPoint
  let S : IrreducibleCloseds X := ⟨closure {ξ}, isIrreducible_singleton.closure, isClosed_closure⟩
  have hS : f '' (S : Set X) = (l.last : Set Y) := by
    show f '' closure {ξ} = (l.last : Set Y)
    rw [← hc.closure_image_eq_of_continuous hf, Set.image_singleton, hξ, hη.def]
  obtain ⟨l', hl', -⟩ := exists_ltSeries_last_eq f hf hc l.length l S rfl hS
  rw [← hl']
  exact l'.length_le_krullDim

theorem topologicalKrullDim_le_of_isDiscrete_fibre [QuasiSober X] [T0Space Y] (f : X → Y) (hf : Continuous f)
    (hc : IsClosedMap f) (hfib : ∀ y, IsDiscrete (f ⁻¹' {y})) : topologicalKrullDim X ≤ topologicalKrullDim Y :=
  Order.krullDim_le_of_strictMono _ (imageIC_strictMono f hf hc hfib)

end Topology

end DimFin
p2m_reactivate "P2MW.S_AlgebraicGeometry_topologicalKrullDim_preimage_eq_of_isFinite_of_surjective.DimFin"

open DimFin in
theorem solution
    {k : Type u} [Field k] {X Y : Scheme.{u}}
    (f : X ⟶ Spec (CommRingCat.of k)) (g : Y ⟶ Spec (CommRingCat.of k))
    (p : X ⟶ Y) (hp : p ≫ g = f) [IsFinite p] [Surjective p]
    (s : ↥(Spec (CommRingCat.of k))) :
    topologicalKrullDim ↥(g.base ⁻¹' {s}) = topologicalKrullDim ↥(f.base ⁻¹' {s}) := by
  have e1 : g.base ⁻¹' {s} = Set.univ := Set.eq_univ_of_forall fun y => Subsingleton.elim _ _
  have e2 : f.base ⁻¹' {s} = Set.univ := Set.eq_univ_of_forall fun x => Subsingleton.elim _ _
  rw [e1, e2, IsHomeomorph.topologicalKrullDim_eq _ (Homeomorph.Set.univ Y).isHomeomorph,
    IsHomeomorph.topologicalKrullDim_eq _ (Homeomorph.Set.univ X).isHomeomorph]
  haveI : LocallyQuasiFinite p := ((IsFinite.iff_isProper_and_locallyQuasiFinite (f := p)).mp ‹_›).2
  refine le_antisymm ?_ ?_
  · exact topologicalKrullDim_le_of_surjective p p.continuous p.isClosedMap p.surjective
  · exact topologicalKrullDim_le_of_isDiscrete_fibre p p.continuous p.isClosedMap
      (fun y => p.isDiscrete_preimage_singleton y)

end S_AlgebraicGeometry_topologicalKrullDim_preimage_eq_of_isFinite_of_surjective
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_topologicalKrullDim_preimage_eq_of_isFinite_of_surjective.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.topologicalKrullDim_preimage_eq_of_isFinite_of_surjective
    {k : Type u} [Field k] {X Y : Scheme.{u}}
    (f : X ⟶ Spec (CommRingCat.of k)) (g : Y ⟶ Spec (CommRingCat.of k))
    (p : X ⟶ Y) (hp : p ≫ g = f) [IsFinite p] [Surjective p]
    (s : ↥(Spec (CommRingCat.of k))) :
    topologicalKrullDim ↥(g.base ⁻¹' {s}) = topologicalKrullDim ↥(f.base ⁻¹' {s}) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_topologicalKrullDim_preimage_eq_of_isFinite_of_surjective.solution

end
