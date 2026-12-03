import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.Projective.Preserves
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsGalois_exists_units_quotientToInvariants_iso_res_apply_eq

set_option autoImplicit false
open CategoryTheory

namespace M4aHerbrand
namespace UnitsDescent

variable {E L M : Type} [Field E] [Field L] [Field M] [Algebra E L] [Algebra E M] [Algebra L M]

theorem apply_algebraMap_of_mem
    (S : Subgroup (M ≃ₐ[E] M)) [S.Normal] (ι : (M ≃ₐ[E] M) ⧸ S ≃* (L ≃ₐ[E] L))
    (hι : ∀ (g : M ≃ₐ[E] M) (y : L), algebraMap L M (ι (QuotientGroup.mk g) y) = g (algebraMap L M y))
    {s : M ≃ₐ[E] M} (hs : s ∈ S) (y : L) :
    s (algebraMap L M y) = algebraMap L M y := by
  rw [← hι s y, (QuotientGroup.eq_one_iff s).2 hs, map_one, AlgEquiv.one_apply]

theorem mem_of_forall_apply_algebraMap
    (S : Subgroup (M ≃ₐ[E] M)) [S.Normal] (ι : (M ≃ₐ[E] M) ⧸ S ≃* (L ≃ₐ[E] L))
    (hι : ∀ (g : M ≃ₐ[E] M) (y : L), algebraMap L M (ι (QuotientGroup.mk g) y) = g (algebraMap L M y))
    {g : M ≃ₐ[E] M} (hg : ∀ y : L, g (algebraMap L M y) = algebraMap L M y) :
    g ∈ S := by
  rw [← QuotientGroup.eq_one_iff, ← MulEquiv.map_eq_one_iff ι]
  ext y
  apply (algebraMap L M).injective
  rw [hι, hg, AlgEquiv.one_apply]

theorem exists_algebraMap_eq_of_forall [IsScalarTower E L M] [FiniteDimensional E M] [IsGalois E M]
    (S : Subgroup (M ≃ₐ[E] M)) [S.Normal] (ι : (M ≃ₐ[E] M) ⧸ S ≃* (L ≃ₐ[E] L))
    (hι : ∀ (g : M ≃ₐ[E] M) (y : L), algebraMap L M (ι (QuotientGroup.mk g) y) = g (algebraMap L M y))
    (m : M) (hm : ∀ s ∈ S, s m = m) : ∃ y : L, algebraMap L M y = m := by
  let K : IntermediateField E M := (IsScalarTower.toAlgHom E L M).fieldRange
  have hle : K.fixingSubgroup ≤ S := by
    intro g hg
    refine mem_of_forall_apply_algebraMap S ι hι fun y => ?_
    exact (mem_fixingSubgroup_iff (M ≃ₐ[E] M)).1 hg _ ⟨y, rfl⟩
  have hmem : m ∈ IntermediateField.fixedField S := (IntermediateField.mem_fixedField_iff S m).2 hm
  have hK : m ∈ K := by
    rw [← IsGalois.fixedField_fixingSubgroup K]
    exact IntermediateField.fixedField_antitone hle hmem
  obtain ⟨y, hy⟩ := hK
  exact ⟨y, hy⟩

section units
variable [MulDistribMulAction (M ≃ₐ[E] M) Mˣ]

theorem map_mem_invariants
    (hactM : ∀ (g : M ≃ₐ[E] M) (a : Mˣ), ((g • a : Mˣ) : M) = g (a : M))
    (S : Subgroup (M ≃ₐ[E] M)) [S.Normal] (ι : (M ≃ₐ[E] M) ⧸ S ≃* (L ≃ₐ[E] L))
    (hι : ∀ (g : M ≃ₐ[E] M) (y : L), algebraMap L M (ι (QuotientGroup.mk g) y) = g (algebraMap L M y))
    (a : Lˣ) :
    (Additive.ofMul (Units.map (algebraMap L M : L →* M) a) : Additive Mˣ) ∈
      Representation.invariants ((Rep.ofMulDistribMulAction (M ≃ₐ[E] M) Mˣ).ρ.comp S.subtype) := by
  intro s
  change Additive.ofMul ((s : M ≃ₐ[E] M) • Units.map (algebraMap L M : L →* M) a) = _
  refine congrArg Additive.ofMul (Units.ext ?_)
  rw [hactM, Units.coe_map, MonoidHom.coe_coe, apply_algebraMap_of_mem S ι hι s.2]

variable [MulDistribMulAction (L ≃ₐ[E] L) Lˣ]

noncomputable def toInvariants
    (hactL : ∀ (g : L ≃ₐ[E] L) (a : Lˣ), ((g • a : Lˣ) : L) = g (a : L))
    (hactM : ∀ (g : M ≃ₐ[E] M) (a : Mˣ), ((g • a : Mˣ) : M) = g (a : M))
    (S : Subgroup (M ≃ₐ[E] M)) [S.Normal] (ι : (M ≃ₐ[E] M) ⧸ S ≃* (L ≃ₐ[E] L))
    (hι : ∀ (g : M ≃ₐ[E] M) (y : L), algebraMap L M (ι (QuotientGroup.mk g) y) = g (algebraMap L M y)) :
    Representation.IntertwiningMap
      ((Rep.ofMulDistribMulAction (L ≃ₐ[E] L) Lˣ).ρ.comp ι.toMonoidHom)
      ((Rep.ofMulDistribMulAction (M ≃ₐ[E] M) Mˣ).ρ.quotientToInvariants S) where
  toLinearMap := LinearMap.codRestrict _ (MonoidHom.toAdditive (Units.map (algebraMap L M : L →* M))).toIntLinearMap
    (fun a => map_mem_invariants hactM S ι hι (Additive.toMul a))
  isIntertwining' := by
    intro q
    induction q using QuotientGroup.induction_on with
    | H g =>
      apply LinearMap.ext
      intro a
      apply Subtype.ext
      change (Additive.ofMul (Units.map (algebraMap L M : L →* M) (ι (QuotientGroup.mk g) • Additive.toMul (show Additive Lˣ from a))) : Additive Mˣ)
        = Additive.ofMul (g • Units.map (algebraMap L M : L →* M) (Additive.toMul (show Additive Lˣ from a)))
      refine congrArg Additive.ofMul (Units.ext ?_)
      rw [Units.coe_map, MonoidHom.coe_coe, hactL, hι, hactM, Units.coe_map, MonoidHom.coe_coe]

theorem toInvariants_apply
    (hactL : ∀ (g : L ≃ₐ[E] L) (a : Lˣ), ((g • a : Lˣ) : L) = g (a : L))
    (hactM : ∀ (g : M ≃ₐ[E] M) (a : Mˣ), ((g • a : Mˣ) : M) = g (a : M))
    (S : Subgroup (M ≃ₐ[E] M)) [S.Normal] (ι : (M ≃ₐ[E] M) ⧸ S ≃* (L ≃ₐ[E] L))
    (hι : ∀ (g : M ≃ₐ[E] M) (y : L), algebraMap L M (ι (QuotientGroup.mk g) y) = g (algebraMap L M y))
    (a : Additive Lˣ) :
    (toInvariants hactL hactM S ι hι a).1 = Additive.ofMul (Units.map (algebraMap L M : L →* M) (Additive.toMul a)) := rfl

theorem toInvariants_bijective [IsScalarTower E L M] [FiniteDimensional E M] [IsGalois E M]
    (hactL : ∀ (g : L ≃ₐ[E] L) (a : Lˣ), ((g • a : Lˣ) : L) = g (a : L))
    (hactM : ∀ (g : M ≃ₐ[E] M) (a : Mˣ), ((g • a : Mˣ) : M) = g (a : M))
    (S : Subgroup (M ≃ₐ[E] M)) [S.Normal] (ι : (M ≃ₐ[E] M) ⧸ S ≃* (L ≃ₐ[E] L))
    (hι : ∀ (g : M ≃ₐ[E] M) (y : L), algebraMap L M (ι (QuotientGroup.mk g) y) = g (algebraMap L M y)) :
    Function.Bijective (toInvariants hactL hactM S ι hι) := by
  constructor
  · intro a b h
    have h' := congrArg (fun x => ((Additive.toMul (Subtype.val x) : Mˣ) : M)) h
    simp only [toInvariants_apply, toMul_ofMul, Units.coe_map, MonoidHom.coe_coe] at h'

    exact Additive.toMul.injective (Units.ext ((algebraMap L M).injective h'))
  · rintro ⟨v', hv⟩
    let v : Mˣ := Additive.toMul (show Additive Mˣ from v')
    have hfix : ∀ s ∈ S, s (v : M) = v := by
      intro s hs
      have h1 := hv ⟨s, hs⟩
      change Additive.ofMul (s • v) = Additive.ofMul v at h1
      have h2 := congrArg (fun x : Additive Mˣ => ((Additive.toMul x : Mˣ) : M)) h1
      simpa only [toMul_ofMul, hactM] using h2
    obtain ⟨y, hy⟩ := exists_algebraMap_eq_of_forall S ι hι _ hfix
    have hy0 : y ≠ 0 := by
      rintro rfl
      rw [map_zero] at hy
      exact v.ne_zero hy.symm
    refine ⟨Additive.ofMul (Units.mk0 y hy0), Subtype.ext ?_⟩
    rw [toInvariants_apply]
    change Additive.ofMul _ = Additive.ofMul v
    refine congrArg Additive.ofMul (Units.ext ?_)
    simp at hy ⊢
    exact hy

noncomputable def iso [IsScalarTower E L M] [FiniteDimensional E M] [IsGalois E M]
    (hactL : ∀ (g : L ≃ₐ[E] L) (a : Lˣ), ((g • a : Lˣ) : L) = g (a : L))
    (hactM : ∀ (g : M ≃ₐ[E] M) (a : Mˣ), ((g • a : Mˣ) : M) = g (a : M))
    (S : Subgroup (M ≃ₐ[E] M)) [S.Normal] (ι : (M ≃ₐ[E] M) ⧸ S ≃* (L ≃ₐ[E] L))
    (hι : ∀ (g : M ≃ₐ[E] M) (y : L), algebraMap L M (ι (QuotientGroup.mk g) y) = g (algebraMap L M y)) :
    (Rep.ofMulDistribMulAction (M ≃ₐ[E] M) Mˣ).quotientToInvariants S ≅
      Rep.res ι.toMonoidHom (Rep.ofMulDistribMulAction (L ≃ₐ[E] L) Lˣ) :=
  (Rep.mkIso ((toInvariants hactL hactM S ι hι).ofBijective
    (toInvariants_bijective hactL hactM S ι hι))).symm

theorem iso_inv_hom_apply [IsScalarTower E L M] [FiniteDimensional E M] [IsGalois E M]
    (hactL : ∀ (g : L ≃ₐ[E] L) (a : Lˣ), ((g • a : Lˣ) : L) = g (a : L))
    (hactM : ∀ (g : M ≃ₐ[E] M) (a : Mˣ), ((g • a : Mˣ) : M) = g (a : M))
    (S : Subgroup (M ≃ₐ[E] M)) [S.Normal] (ι : (M ≃ₐ[E] M) ⧸ S ≃* (L ≃ₐ[E] L))
    (hι : ∀ (g : M ≃ₐ[E] M) (y : L), algebraMap L M (ι (QuotientGroup.mk g) y) = g (algebraMap L M y))
    (a : Lˣ) :
    ((iso hactL hactM S ι hι).inv.hom (Additive.ofMul a)).1
      = Additive.ofMul (Units.map (algebraMap L M : L →* M) a) := rfl

end units

end M4aHerbrand.UnitsDescent

theorem solution
    (E L M : Type) [Field E] [Field L] [Field M] [Algebra E L] [Algebra E M] [Algebra L M]
    [IsScalarTower E L M] [FiniteDimensional E M] [IsGalois E M]
    [MulDistribMulAction (L ≃ₐ[E] L) Lˣ]
    (hactL : ∀ (g : L ≃ₐ[E] L) (a : Lˣ), ((g • a : Lˣ) : L) = g (a : L))
    [MulDistribMulAction (M ≃ₐ[E] M) Mˣ]
    (hactM : ∀ (g : M ≃ₐ[E] M) (a : Mˣ), ((g • a : Mˣ) : M) = g (a : M))
    (S : Subgroup (M ≃ₐ[E] M)) [S.Normal] (ι : (M ≃ₐ[E] M) ⧸ S ≃* (L ≃ₐ[E] L))
    (hι : ∀ (g : M ≃ₐ[E] M) (y : L), algebraMap L M (ι (QuotientGroup.mk g) y) = g (algebraMap L M y)) :
    ∃ e : (Rep.ofMulDistribMulAction (M ≃ₐ[E] M) Mˣ).quotientToInvariants S ≅
        Rep.res ι.toMonoidHom (Rep.ofMulDistribMulAction (L ≃ₐ[E] L) Lˣ),
      ∀ a : Lˣ, (e.inv.hom (Additive.ofMul a)).1 = Additive.ofMul (Units.map (algebraMap L M : L →* M) a) :=
  ⟨M4aHerbrand.UnitsDescent.iso hactL hactM S ι hι, fun a => M4aHerbrand.UnitsDescent.iso_inv_hom_apply hactL hactM S ι hι a⟩

end S_IsGalois_exists_units_quotientToInvariants_iso_res_apply_eq
end P2MW

-- merged from Theorems/Thm_IsGalois_exists_units_quotientToInvariants_iso_res_apply_eq.lean
section
set_option autoImplicit false
open CategoryTheory

theorem IsGalois.exists_units_quotientToInvariants_iso_res_apply_eq
    (E L M : Type) [Field E] [Field L] [Field M] [Algebra E L] [Algebra E M] [Algebra L M]
    [IsScalarTower E L M] [FiniteDimensional E M] [IsGalois E M]
    [MulDistribMulAction (L ≃ₐ[E] L) Lˣ]
    (hactL : ∀ (g : L ≃ₐ[E] L) (a : Lˣ), ((g • a : Lˣ) : L) = g (a : L))
    [MulDistribMulAction (M ≃ₐ[E] M) Mˣ]
    (hactM : ∀ (g : M ≃ₐ[E] M) (a : Mˣ), ((g • a : Mˣ) : M) = g (a : M))
    (S : Subgroup (M ≃ₐ[E] M)) [S.Normal] (ι : (M ≃ₐ[E] M) ⧸ S ≃* (L ≃ₐ[E] L))
    (hι : ∀ (g : M ≃ₐ[E] M) (y : L), algebraMap L M (ι (QuotientGroup.mk g) y) = g (algebraMap L M y)) :
    ∃ e : (Rep.ofMulDistribMulAction (M ≃ₐ[E] M) Mˣ).quotientToInvariants S ≅
        Rep.res ι.toMonoidHom (Rep.ofMulDistribMulAction (L ≃ₐ[E] L) Lˣ),
      ∀ a : Lˣ, (e.inv.hom (Additive.ofMul a)).1 = Additive.ofMul (Units.map (algebraMap L M : L →* M) a) := by p2m_exact_reverting @_root_.P2MW.S_IsGalois_exists_units_quotientToInvariants_iso_res_apply_eq.solution

end
