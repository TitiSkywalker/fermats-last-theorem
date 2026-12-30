module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_WeierstrassCurve_CyclicQuotientJ
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
import Lean.Elab.BuiltinDo.For
import Lean.Elab.BuiltinDo.If
import Lean.Elab.BuiltinDo.Jump
import Lean.Elab.BuiltinDo.Let
import Lean.Elab.BuiltinDo.Match
import Lean.Elab.BuiltinDo.MatchExpr
import Lean.Elab.BuiltinDo.Misc
import Lean.Elab.BuiltinDo.Repeat
import Lean.Elab.BuiltinDo.TryCatch
import Lean.Elab.BuiltinEvalCommand
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
import Lean.Elab.DocString
import Lean.Elab.ErrorExplanation
import Lean.Elab.Extra
import Lean.Elab.GenInjective
import Lean.Elab.GuardMsgs
import Lean.Elab.Idbg
import Lean.Elab.Inductive
import Lean.Elab.InfoTrees
import Lean.Elab.InheritDoc
import Lean.Elab.LetRec
import Lean.Elab.Macro
import Lean.Elab.MacroRules
import Lean.Elab.MatchExpr
import Lean.Elab.Mixfix
import Lean.Elab.Print
import Lean.Elab.Quotation
import Lean.Elab.RecommendedSpelling
import Lean.Elab.StructInst
import Lean.Elab.Structure
import Lean.Elab.Tactic.AsAuxLemma
import Lean.Elab.Tactic.BVDecide.BVTrace
import Lean.Elab.Tactic.BVDecide.Normalize
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
import Lean.Elab.Tactic.Conv.Rewrite
import Lean.Elab.Tactic.Conv.Unfold
import Lean.Elab.Tactic.Decide
import Lean.Elab.Tactic.DiscrTreeKey
import Lean.Elab.Tactic.Do.Internal.VCGen.Frontend
import Lean.Elab.Tactic.Do.ProofMode.Cases
import Lean.Elab.Tactic.Do.ProofMode.Clear
import Lean.Elab.Tactic.Do.ProofMode.Constructor
import Lean.Elab.Tactic.Do.ProofMode.Delab
import Lean.Elab.Tactic.Do.ProofMode.Exfalso
import Lean.Elab.Tactic.Do.ProofMode.Have
import Lean.Elab.Tactic.Do.ProofMode.LeftRight
import Lean.Elab.Tactic.Do.ProofMode.Refine
import Lean.Elab.Tactic.Do.ProofMode.RenameI
import Lean.Elab.Tactic.Do.ProofMode.Revert
import Lean.Elab.Tactic.Do.ProofMode.Specialize
import Lean.Elab.Tactic.Do.Spec
import Lean.Elab.Tactic.Do.Syntax
import Lean.Elab.Tactic.ExposeNames
import Lean.Elab.Tactic.Ext
import Lean.Elab.Tactic.Generalize
import Lean.Elab.Tactic.Grind.BuiltinTactic
import Lean.Elab.Tactic.Grind.Cbv
import Lean.Elab.Tactic.Grind.DSimp
import Lean.Elab.Tactic.Grind.DSimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Have
import Lean.Elab.Tactic.Grind.Lint
import Lean.Elab.Tactic.Grind.RegisterSymDSimp
import Lean.Elab.Tactic.Grind.RegisterSymSimp
import Lean.Elab.Tactic.Grind.Rewrite
import Lean.Elab.Tactic.Grind.ShowState
import Lean.Elab.Tactic.Grind.SimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Sym
import Lean.Elab.Tactic.Grind.Trace
import Lean.Elab.Tactic.Guard
import Lean.Elab.Tactic.Impossible
import Lean.Elab.Tactic.Injection
import Lean.Elab.Tactic.Match
import Lean.Elab.Tactic.NormCast
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
import Lean.Elab.Tactic.Delta
import Lean.Elab.Tactic.Do.Internal.VCGen.Driver
import Lean.Elab.Tactic.Do.Internal.VCGen.FrameProcAttr
import Lean.Elab.Tactic.Do.ProofMode.Assumption
import Lean.Elab.Tactic.Do.ProofMode.Frame
import Lean.Elab.Tactic.Do.ProofMode.Intro
import Lean.Elab.Tactic.Do.ProofMode.Pure
import Lean.Elab.Tactic.Do.VCGen
import Lean.Elab.Tactic.Do.VCGen.SuggestInvariant
import Lean.Elab.Tactic.Grind.Filter
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
public import Definitions.Def_WeierstrassCurve_VeluPointMap2
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_stepCurve_stepSubgroup_two_eq

open WeierstrassCurve WeierstrassCurve.Affine

namespace P2MKcStepTwo

variable {L : Type*} [Field L] [DecidableEq L]

theorem mem_zmultiples_of_nsmul_eq_zero {G : Type*} [AddCommGroup G] (H : AddSubgroup G)
    [IsAddCyclic H] [Finite H] {ℓ : ℕ} (hℓ : ℓ.Prime) {Q : G} (hQH : Q ∈ H) (hQ : addOrderOf Q = ℓ)
    {P : G} (hP : P ∈ H) (hP0 : ℓ • P = 0) : P ∈ AddSubgroup.zmultiples Q := by
  classical
  haveI : Fintype H := Fintype.ofFinite H
  let Q' : H := ⟨Q, hQH⟩
  have hQ' : addOrderOf Q' = ℓ :=
    (addOrderOf_injective H.subtype Subtype.coe_injective Q').symm.trans hQ
  set T : Finset H := Finset.univ.filter fun a : H => ℓ • a = 0 with hT
  have hTle : T.card ≤ ℓ := IsAddCyclic.card_nsmul_eq_zero_le hℓ.pos
  set Z : Finset H := (AddSubgroup.zmultiples Q' : Set H).toFinset with hZ
  have hZcard : Z.card = ℓ := by
    rw [hZ, Set.toFinset_card, ← Nat.card_eq_fintype_card]
    exact (Nat.card_zmultiples Q').trans hQ'
  have hZT : Z ⊆ T := by
    intro a ha
    rw [hZ, Set.mem_toFinset] at ha
    obtain ⟨k, rfl⟩ := AddSubgroup.mem_zmultiples_iff.1 ha
    simp only [hT, Finset.mem_filter, Finset.mem_univ, true_and]
    rw [smul_comm, addOrderOf_dvd_iff_nsmul_eq_zero.1 (hQ' ▸ dvd_rfl), smul_zero]
  have hZeqT : Z = T := Finset.eq_of_subset_of_card_le hZT (by rw [hZcard]; exact hTle)
  have hPT : (⟨P, hP⟩ : H) ∈ T := by
    simp only [hT, Finset.mem_filter, Finset.mem_univ, true_and]
    exact Subtype.ext (by rw [AddSubgroup.coe_nsmul]; exact hP0)
  rw [← hZeqT, hZ, Set.mem_toFinset] at hPT
  obtain ⟨k, hk⟩ := AddSubgroup.mem_zmultiples_iff.1 hPT
  exact AddSubgroup.mem_zmultiples_iff.2 ⟨k, congrArg Subtype.val hk⟩

section Setup

variable (E : WeierstrassCurve L) (h2 : (2 : L) ≠ 0)
  (H : AddSubgroup E.toAffine.Point) [IsAddCyclic H] [Finite H]
  {x₀ y₀ : L} (hns : E.toAffine.Nonsingular x₀ y₀) (hQH : (.some x₀ y₀ hns : E.toAffine.Point) ∈ H)
  (hgy : E.veluGy x₀ y₀ = 0)

local notation "Q" => (Affine.Point.some x₀ y₀ hns : E.toAffine.Point)

omit [DecidableEq L] in
include hgy in
theorem negY_eq : E.toAffine.negY x₀ y₀ = y₀ := by
  rw [Affine.negY]
  rw [veluGy] at hgy
  linear_combination hgy

include hgy in
theorem two_smul_Q : (2 : ℕ) • Q = 0 := by
  rw [two_nsmul, ← eq_neg_iff_add_eq_zero, Affine.Point.neg_some]
  congr 1
  exact (negY_eq E hgy).symm

include hgy in
theorem addOrderOf_Q : addOrderOf Q = 2 := by
  refine addOrderOf_eq_prime_iff.2 ⟨two_smul_Q E hns hgy, Affine.Point.some_ne_zero hns⟩

include hgy in

theorem mem_zmultiples_Q_iff (P : E.toAffine.Point) :
    P ∈ AddSubgroup.zmultiples Q ↔ P = 0 ∨ P = Q := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  constructor
  · intro hP
    obtain ⟨k, rfl⟩ := AddSubgroup.mem_zmultiples_iff.1 hP
    have hk : (k % 2) • Q = k • Q := by
      have := mod_addOrderOf_zsmul Q k
      rwa [addOrderOf_Q E hns hgy, Nat.cast_ofNat] at this
    rcases Int.emod_two_eq_zero_or_one k with h | h
    · left; rw [← hk, h, zero_smul]
    · right; rw [← hk, h, one_smul]
  · rintro (rfl | rfl)
    · exact AddSubgroup.zero_mem _
    · exact AddSubgroup.mem_zmultiples _

include hgy in

theorem some_mem_zmultiples_iff {x y : L} (h : E.toAffine.Nonsingular x y) :
    (Affine.Point.some x y h) ∈ AddSubgroup.zmultiples Q ↔ x = x₀ := by
  rw [mem_zmultiples_Q_iff E hns hgy]
  constructor
  · rintro (h0 | hQ)
    · exact absurd h0 (Affine.Point.some_ne_zero h)
    · exact (Affine.Point.some.inj hQ).1
  · intro hx
    subst hx
    right
    rcases Affine.Y_eq_of_X_eq h.1 hns.1 rfl with hy | hy
    · subst hy; rfl
    · rw [negY_eq E hgy] at hy; subst hy; rfl

include hQH hgy in
theorem kernelXSet_eq : E.kernelXSet H 2 = {x₀} := by
  ext x
  simp only [Set.mem_image, Set.mem_setOf_eq, Set.mem_singleton_iff]
  constructor
  · rintro ⟨P, ⟨hP, hne, hP0⟩, rfl⟩
    have hmem := mem_zmultiples_of_nsmul_eq_zero H Nat.prime_two hQH (addOrderOf_Q E hns hgy) hP hP0
    rcases (mem_zmultiples_Q_iff E hns hgy P).1 hmem with rfl | rfl
    · exact absurd rfl hne
    · rfl
  · intro hx
    rw [hx]
    exact ⟨Q, ⟨hQH, Affine.Point.some_ne_zero hns, two_smul_Q E hns hgy⟩, rfl⟩

omit [DecidableEq L] in
include h2 hgy in
theorem twoTorsionY_eq : E.twoTorsionY x₀ = y₀ := by
  rw [twoTorsionY]
  rw [veluGy] at hgy
  field_simp
  linear_combination hgy

omit [DecidableEq L] in
theorem absSum_singleton (a : L) (g : L → L) : absSum {a} g = g a := by
  rw [absSum_of_finite (Set.finite_singleton a), Set.Finite.toFinset_singleton, Finset.sum_singleton]

include h2 hQH hgy in
theorem stepCurve_eq : E.stepCurve H 2 = E.veluQuotient2 x₀ y₀ := by
  rw [stepCurve_two, kernelXSet_eq E H hns hQH hgy]
  have hG : E.xVeluG x₀ = E.veluGx x₀ y₀ := by rw [xVeluG, twoTorsionY_eq E h2 hgy]
  ext
  · rfl
  · rfl
  · rfl
  · rw [twoVeluCurve_a₄, veluQuotient2_a₄, absSum_singleton, hG]
  · rw [twoVeluCurve_a₆, veluQuotient2_a₆, absSum_singleton, absSum_singleton, hG]

include h2 hQH hgy in
theorem stepX_eq (x : L) : E.stepX H 2 x = E.velu2X x₀ y₀ x := by
  rw [stepX_two, kernelXSet_eq E H hns hQH hgy, twoVeluX, absSum_singleton, xVeluG,
    twoTorsionY_eq E h2 hgy, velu2X]

include hQH hgy in
theorem coKernelXSet_eq :
    E.coKernelXSet H 2 = {x | ∃ (x' y' : L) (h : E.toAffine.Nonsingular x' y'),
      Affine.Point.some x' y' h ∈ H ∧ x' ≠ x₀ ∧ x' = x} := by
  ext x
  simp only [Set.mem_image, Set.mem_setOf_eq]
  constructor
  · rintro ⟨P, ⟨hP, hP0⟩, rfl⟩
    rcases P with _ | ⟨x', y', h⟩
    · exact absurd (smul_zero _) hP0
    refine ⟨x', y', h, hP, fun hx => hP0 ?_, rfl⟩
    have hmem := (some_mem_zmultiples_iff E hns hgy h).2 hx
    obtain ⟨k, hk⟩ := AddSubgroup.mem_zmultiples_iff.1 hmem
    rw [← hk, smul_comm, two_smul_Q E hns hgy, smul_zero]
  · rintro ⟨x', y', h, hP, hx, rfl⟩
    refine ⟨.some x' y' h, ⟨hP, fun hP0 => hx ?_⟩, rfl⟩
    have hmem := mem_zmultiples_of_nsmul_eq_zero H Nat.prime_two hQH (addOrderOf_Q E hns hgy) hP hP0
    exact (some_mem_zmultiples_iff E hns hgy h).1 hmem

variable (hΔ : (E.veluQuotient2 x₀ y₀).Δ ≠ 0)
  (φ : E.toAffine.Point →+ (E.veluQuotient2 x₀ y₀).toAffine.Point)
  (hφ : ⇑φ = veluPointMap2 h2 hns.1 hgy hΔ)

include hQH hφ in
theorem subgroupOfX_eq :
    subgroupOfX (E.veluQuotient2 x₀ y₀) (E.velu2X x₀ y₀ '' E.coKernelXSet H 2) = H.map φ := by
  rw [coKernelXSet_eq E H hns hQH hgy, subgroupOfX]
  apply le_antisymm
  · rw [AddSubgroup.closure_le]
    rintro P' ⟨hne, ⟨x, ⟨xP, yP, hPns, hP, hxP, rfl⟩, hx⟩⟩
    have hφP : φ (.some xP yP hPns) = .some (E.velu2X x₀ y₀ xP) (E.velu2Y x₀ y₀ xP yP)
        (velu2_map_nonsingular h2 hPns.1 hns.1 hgy hxP hΔ) := by
      rw [hφ, veluPointMap2_some_of_ne _ _ _ _ _ hxP]
    rcases P' with _ | ⟨x', y', hP'⟩
    · exact absurd rfl hne
    change E.velu2X x₀ y₀ xP = x' at hx
    rcases Affine.Y_eq_of_X_eq hP'.1 (velu2_map_nonsingular h2 hPns.1 hns.1 hgy hxP hΔ).1 hx.symm
      with hy | hy
    · have : (Affine.Point.some x' y' hP') = φ (.some xP yP hPns) := by
        rw [hφP]
        cases hx; cases hy; rfl
      rw [this]
      exact AddSubgroup.mem_map_of_mem φ hP
    · have : (Affine.Point.some x' y' hP') = -φ (.some xP yP hPns) := by
        rw [hφP, Affine.Point.neg_some]
        cases hx; cases hy; rfl
      rw [this]
      exact (H.map φ).neg_mem (AddSubgroup.mem_map_of_mem φ hP)
  · intro P' hP'
    obtain ⟨P, hP, rfl⟩ := AddSubgroup.mem_map.1 hP'
    rcases P with _ | ⟨xP, yP, hPns⟩
    · change φ 0 ∈ _
      rw [map_zero]; exact AddSubgroup.zero_mem _
    by_cases hxP : xP = x₀
    · have : φ (.some xP yP hPns) = 0 := by
        rw [hφ, veluPointMap2_some_of_eq _ _ _ _ _ hxP]; rfl
      rw [this]; exact AddSubgroup.zero_mem _
    · have hφP : φ (.some xP yP hPns) = .some (E.velu2X x₀ y₀ xP) (E.velu2Y x₀ y₀ xP yP)
          (velu2_map_nonsingular h2 hPns.1 hns.1 hgy hxP hΔ) := by
        rw [hφ, veluPointMap2_some_of_ne _ _ _ _ _ hxP]
      refine AddSubgroup.subset_closure ⟨?_, ?_⟩
      · rw [hφP]; exact Affine.Point.some_ne_zero _
      · refine ⟨xP, ⟨xP, yP, hPns, hP, hxP, rfl⟩, ?_⟩
        rw [hφP]; rfl

end Setup

theorem sigma_eq_of_eq {V₁ V₂ : WeierstrassCurve L} (h : V₁ = V₂) {Y₁ Y₂ : Set L} (hY : Y₁ = Y₂) :
    (⟨V₁, subgroupOfX V₁ Y₁⟩ : Σ V : WeierstrassCurve L, AddSubgroup V.toAffine.Point) =
      ⟨V₂, subgroupOfX V₂ Y₂⟩ := by
  subst h hY; rfl

end P2MKcStepTwo

open P2MKcStepTwo in
universe u in
theorem solution
    {L : Type u} [Field L] [DecidableEq L] (E : WeierstrassCurve L) (h2 : (2 : L) ≠ 0)
    (H : AddSubgroup E.toAffine.Point) [IsAddCyclic H] [Finite H]
    {x₀ y₀ : L} (hns : E.toAffine.Nonsingular x₀ y₀) (hQH : (.some x₀ y₀ hns : E.toAffine.Point) ∈ H)
    (hgy : E.veluGy x₀ y₀ = 0) (hΔ : (E.veluQuotient2 x₀ y₀).Δ ≠ 0)
    (φ : E.toAffine.Point →+ (E.veluQuotient2 x₀ y₀).toAffine.Point)
    (hφ : ⇑φ = veluPointMap2 h2 hns.1 hgy hΔ) :
    (⟨E.stepCurve H 2, E.stepSubgroup H 2⟩ : Σ V : WeierstrassCurve L, AddSubgroup V.toAffine.Point) =
      ⟨E.veluQuotient2 x₀ y₀, H.map φ⟩ := by
  rw [← subgroupOfX_eq E h2 H hns hQH hgy hΔ φ hφ, stepSubgroup]
  refine sigma_eq_of_eq (stepCurve_eq E h2 H hns hQH hgy) ?_
  refine Set.image_congr fun x _ => ?_
  exact stepX_eq E h2 H hns hQH hgy x
