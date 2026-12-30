module
public import Definitions.Def_ModularCurve_UVCrossingModel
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
import Batteries.Data.NameSet
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.Precoverage
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.PushoutI
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.ModelTheory.Definability
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Concept
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.Sheaves.Presheaf
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_UVCrossingModel_span_inf_span_eq_and_pow_notMem_and_iInf_sup_span_pow_eq
set_option autoImplicit false
open IsLocalRing ModularCurve ModularCurve.UVCrossingModel

namespace ALGProof

open MvPowerSeries

variable {W : Type*} [CommRing W]

private noncomputable abbrev e (i : Fin 2) : Fin 2 →₀ ℕ := Finsupp.single i 1

private theorem X_eq_monomial (i : Fin 2) : (X i : MvPowerSeries (Fin 2) W) = monomial (e i) 1 := rfl

private theorem mem_span_C_X_iff (π : W) (i : Fin 2) (f : MvPowerSeries (Fin 2) W) :
    f ∈ Ideal.span ({C π, X i} : Set (MvPowerSeries (Fin 2) W)) ↔ ∀ m : Fin 2 →₀ ℕ, m i = 0 → π ∣ coeff m f := by
  classical
  constructor
  · intro hf m hm
    obtain ⟨a, b, rfl⟩ := Ideal.mem_span_pair.mp hf
    have hb : coeff m (b * X i) = 0 := (X_dvd_iff.mp (dvd_mul_left (X i) b)) m hm
    refine ⟨coeff m a, ?_⟩
    rw [map_add, hb, add_zero, coeff_mul_C, mul_comm]
  · intro h

    let g : MvPowerSeries (Fin 2) W := fun m => if hm : m i = 0 then Classical.choose (h m hm) else 0
    have hg : ∀ m : Fin 2 →₀ ℕ, m i = 0 → coeff m f = π * coeff m g := by
      intro m hm
      have : coeff m g = Classical.choose (h m hm) := by
        show g m = _
        simp only [g, dif_pos hm]
      rw [this]
      exact Classical.choose_spec (h m hm)
    have hdvd : (X i : MvPowerSeries (Fin 2) W) ∣ f - C π * g := by
      rw [X_dvd_iff]
      intro m hm
      rw [map_sub, coeff_C_mul, hg m hm, sub_self]
    obtain ⟨r, hr⟩ := hdvd
    refine Ideal.mem_span_pair.mpr ⟨g, r, ?_⟩
    have : f = C π * g + X i * r := by rw [← hr]; ring
    rw [this]; ring

private theorem crossing_mem_span_C_X (π : W) (E : ℕ) (hE : 1 ≤ E) (i : Fin 2) :
    (X 0 : MvPowerSeries (Fin 2) W) * X 1 - C (π ^ E) ∈ Ideal.span ({C π, X i} : Set (MvPowerSeries (Fin 2) W)) := by
  refine sub_mem ?_ ?_
  · fin_cases i
    · exact Ideal.mul_mem_right _ _ (Ideal.subset_span (by simp))
    · exact Ideal.mul_mem_left _ _ (Ideal.subset_span (by simp))
  · obtain ⟨E', rfl⟩ := Nat.exists_eq_add_of_le hE
    rw [pow_add, pow_one, map_mul]
    exact Ideal.mul_mem_right _ _ (Ideal.subset_span (by simp))

private theorem uvCrossingIdeal_le_span_C_X (π : W) (E : ℕ) (hE : 1 ≤ E) (i : Fin 2) :
    uvCrossingIdeal W (π ^ E) ≤ Ideal.span ({C π, X i} : Set (MvPowerSeries (Fin 2) W)) := by
  rw [uvCrossingIdeal, Ideal.span_singleton_le_iff_mem]
  exact crossing_mem_span_C_X π E hE i

private theorem branchIdeal_eq_map (π : W) (E : ℕ) (i : Fin 2) :
    Ideal.span ({const (π ^ E) π, mk (π ^ E) (X i)} : Set (UVCrossingModel W (π ^ E)))
      = (Ideal.span ({C π, X i} : Set (MvPowerSeries (Fin 2) W))).map (mk (π ^ E)) := by
  rw [Ideal.map_span, Set.image_pair]
  rfl

private theorem mk_mem_branchIdeal_iff (π : W) (E : ℕ) (hE : 1 ≤ E) (i : Fin 2) (f : MvPowerSeries (Fin 2) W) :
    mk (π ^ E) f ∈ Ideal.span ({const (π ^ E) π, mk (π ^ E) (X i)} : Set (UVCrossingModel W (π ^ E)))
      ↔ f ∈ Ideal.span ({C π, X i} : Set (MvPowerSeries (Fin 2) W)) := by
  rw [branchIdeal_eq_map]
  exact Ideal.mem_quotient_iff_mem (uvCrossingIdeal_le_span_C_X π E hE i)

private theorem coeff_monomial_one_mul (n m : Fin 2 →₀ ℕ) (φ : MvPowerSeries (Fin 2) W) :
    coeff m (monomial n (1 : W) * φ) = if n ≤ m then coeff (m - n) φ else 0 := by
  classical
  rw [coeff_monomial_mul]
  split_ifs <;> simp

private theorem exists_eq_C_mul_add_X_mul_X_mul (π : W) (f : MvPowerSeries (Fin 2) W)
    (h : ∀ m : Fin 2 →₀ ℕ, (m 0 = 0 ∨ m 1 = 0) → π ∣ coeff m f) :
    ∃ g r : MvPowerSeries (Fin 2) W, f = C π * g + X 0 * X 1 * r := by
  classical
  let g : MvPowerSeries (Fin 2) W := fun m => if hm : (m 0 = 0 ∨ m 1 = 0) then Classical.choose (h m hm) else 0
  let r : MvPowerSeries (Fin 2) W := fun m => coeff (m + e 0 + e 1) f
  have hg1 : ∀ m : Fin 2 →₀ ℕ, (m 0 = 0 ∨ m 1 = 0) → coeff m f = π * coeff m g := by
    intro m hm
    have : coeff m g = Classical.choose (h m hm) := by
      show g m = _
      simp only [g, dif_pos hm]
    rw [this]; exact Classical.choose_spec (h m hm)
  have hg2 : ∀ m : Fin 2 →₀ ℕ, ¬ (m 0 = 0 ∨ m 1 = 0) → coeff m g = 0 := by
    intro m hm
    show g m = 0
    simp only [g, dif_neg hm]
  refine ⟨g, r, ?_⟩
  ext m
  have hXX : (X 0 : MvPowerSeries (Fin 2) W) * X 1 = monomial (e 0 + e 1) 1 := by
    rw [X_eq_monomial, X_eq_monomial, monomial_mul_monomial, one_mul]
  rw [map_add, coeff_C_mul, hXX, coeff_monomial_one_mul]
  by_cases hm : m 0 = 0 ∨ m 1 = 0
  · rw [if_neg, add_zero, hg1 m hm]
    intro hle
    rcases hm with h0 | h1
    · have := hle 0; simp [e, h0] at this
    · have := hle 1; simp [e, h1] at this
  · push Not at hm
    have hmn : e 0 + e 1 ≤ m := by
      intro j
      fin_cases j
      · simp [e]; omega
      · simp [e]; omega
    rw [hg2 m (by push Not; exact hm), mul_zero, zero_add, if_pos hmn]
    show coeff m f = coeff (m - (e 0 + e 1) + e 0 + e 1) f
    rw [add_assoc, tsub_add_cancel_of_le hmn]

end ALGProof

open ALGProof MvPowerSeries in
theorem solution
    {W : Type*} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]
    (π : W) (hπ : Irreducible π) (E : ℕ) (hE : 1 ≤ E) :
    Ideal.span {const (π ^ E) π, U (π ^ E)} ⊓ Ideal.span {const (π ^ E) π, V (π ^ E)}
        = Ideal.span {const (π ^ E) π} ∧
    (∀ n : ℕ, V (π ^ E) ^ n ∉ Ideal.span {const (π ^ E) π, U (π ^ E)}) ∧
    (∀ n : ℕ, U (π ^ E) ^ n ∉ Ideal.span {const (π ^ E) π, V (π ^ E)}) ∧
    (⨅ n : ℕ, Ideal.span {const (π ^ E) π, U (π ^ E)} ⊔ Ideal.span {V (π ^ E) ^ n})
        = Ideal.span {const (π ^ E) π, U (π ^ E)} ∧
    (⨅ n : ℕ, Ideal.span {const (π ^ E) π, V (π ^ E)} ⊔ Ideal.span {U (π ^ E) ^ n})
        = Ideal.span {const (π ^ E) π, V (π ^ E)} := by
  classical
  have hU : U (π ^ E) = mk (π ^ E) (X 0) := rfl
  have hV : V (π ^ E) = mk (π ^ E) (X 1) := rfl

  have hπ1 : ¬ (π ∣ (1 : W)) := fun h => hπ.not_isUnit (isUnit_of_dvd_one h)

  have hpow : ∀ (i j : Fin 2), i ≠ j → ∀ n : ℕ,
      mk (π ^ E) (X j) ^ n ∉ Ideal.span ({const (π ^ E) π, mk (π ^ E) (X i)} : Set (UVCrossingModel W (π ^ E))) := by
    intro i j hij n hmem
    rw [← map_pow, ALGProof.mk_mem_branchIdeal_iff π E hE i] at hmem
    have h1 := (ALGProof.mem_span_C_X_iff π i _).mp hmem (Finsupp.single j n) (by simp [Finsupp.single_apply, hij.symm])
    rw [show (X j : MvPowerSeries (Fin 2) W) ^ n = monomial (Finsupp.single j n) 1 by
      rw [X_pow_eq], coeff_monomial_same] at h1
    exact hπ1 h1

  have hiInf : ∀ (i j : Fin 2), i ≠ j →
      (⨅ n : ℕ, Ideal.span ({const (π ^ E) π, mk (π ^ E) (X i)} : Set (UVCrossingModel W (π ^ E)))
          ⊔ Ideal.span {mk (π ^ E) (X j) ^ n})
        = Ideal.span {const (π ^ E) π, mk (π ^ E) (X i)} := by
    intro i j hij
    refine le_antisymm ?_ (le_iInf fun n => le_sup_left)
    intro x hx
    obtain ⟨f, rfl⟩ := mk_surjective (π ^ E) x
    rw [ALGProof.mk_mem_branchIdeal_iff π E hE i, ALGProof.mem_span_C_X_iff]
    intro m hm
    have hn := (Submodule.mem_iInf _).mp hx (m j + 1)
    rw [← map_pow] at hn
    obtain ⟨a', ha', b', hb', hab⟩ := Submodule.mem_sup.mp hn
    obtain ⟨a, rfl⟩ := mk_surjective (π ^ E) a'
    rw [ALGProof.mk_mem_branchIdeal_iff π E hE i] at ha'
    obtain ⟨c', rfl⟩ := Ideal.mem_span_singleton'.mp hb'
    obtain ⟨c, rfl⟩ := mk_surjective (π ^ E) c'

    have hk : f - a - c * X j ^ (m j + 1) ∈ Ideal.span ({C π, X i} : Set (MvPowerSeries (Fin 2) W)) := by
      apply ALGProof.uvCrossingIdeal_le_span_C_X π E hE i
      rw [← Ideal.Quotient.eq_zero_iff_mem]
      show mk (π ^ E) (f - a - c * X j ^ (m j + 1)) = 0
      rw [map_sub, map_sub, map_mul, ← hab, add_sub_cancel_left, sub_self]
    have hbm : coeff m (c * X j ^ (m j + 1)) = 0 :=
      (X_pow_dvd_iff.mp (dvd_mul_left _ c)) m (Nat.lt_succ_self _)
    have ham := (ALGProof.mem_span_C_X_iff π i a).mp ha' m hm
    have hkm := (ALGProof.mem_span_C_X_iff π i _).mp hk m hm
    rw [map_sub, map_sub, hbm, sub_zero] at hkm
    have : coeff m f = (coeff m f - coeff m a) + coeff m a := by ring
    rw [this]
    exact dvd_add hkm ham

  have hinf : Ideal.span ({const (π ^ E) π, mk (π ^ E) (X 0)} : Set (UVCrossingModel W (π ^ E)))
      ⊓ Ideal.span {const (π ^ E) π, mk (π ^ E) (X 1)} = Ideal.span {const (π ^ E) π} := by
    refine le_antisymm ?_ (le_inf (Ideal.span_mono (by simp)) (Ideal.span_mono (by simp)))
    intro x hx
    obtain ⟨f, rfl⟩ := mk_surjective (π ^ E) x
    obtain ⟨h0, h1⟩ := Submodule.mem_inf.mp hx
    rw [ALGProof.mk_mem_branchIdeal_iff π E hE, ALGProof.mem_span_C_X_iff] at h0 h1
    obtain ⟨g, r, hf⟩ := ALGProof.exists_eq_C_mul_add_X_mul_X_mul π f
      (fun m hm => hm.elim (h0 m) (h1 m))

    obtain ⟨E', hE'⟩ := Nat.exists_eq_add_of_le hE
    have : mk (π ^ E) f = const (π ^ E) π * mk (π ^ E) (g + C (π ^ E') * r) := by
      have hrel : mk (π ^ E) ((X 0 : MvPowerSeries (Fin 2) W) * X 1 - C (π ^ E)) = 0 :=
        Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton_self _)
      rw [hf, show const (π ^ E) π = mk (π ^ E) (C π) from rfl, ← map_mul, map_add (mk (π ^ E)),
        map_mul (mk (π ^ E)) (X 0 * X 1), show mk (π ^ E) ((X 0 : MvPowerSeries (Fin 2) W) * X 1)
          = mk (π ^ E) (C (π ^ E)) from (sub_eq_zero.mp (by rw [← map_sub]; exact hrel)), ← map_mul, ← map_add]
      congr 1
      rw [hE', pow_add, pow_one, map_mul]
      ring
    rw [this]
    exact Ideal.mul_mem_right _ _ (Ideal.mem_span_singleton_self _)
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [hU, hV]; exact hinf
  · rw [hU, hV]; exact hpow 0 1 (by decide)
  · rw [hU, hV]; exact hpow 1 0 (by decide)
  · rw [hU, hV]; exact hiInf 0 1 (by decide)
  · rw [hU, hV]; exact hiInf 1 0 (by decide)
