import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Module.Submodule.Union
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.ConnectedComponents
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.ZFC.PSet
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
import Mathlib.Topology.Order.Completion
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Functor
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Proper
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Sigma.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Basic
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Completion
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.MvPolynomial.Ideal
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.MetricSpace.Cover
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_ProjSpace
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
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
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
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
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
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
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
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
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
namespace P2MW.S_AlgebraicGeometry_exists_orderedAffineCover_card_eq_of_isAffineHom_of_topologicalKrullDim_lt

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry TopologicalSpace Opposite

attribute [local instance] MvPolynomial.gradedAlgebra

namespace P2mCoverTop

open Set Order Topology

variable {V : Type*} [TopologicalSpace V]

theorem eq_empty_of_topologicalKrullDim_lt_zero {B : Set V}
    (h : topologicalKrullDim B < (0 : ℕ)) : B = ∅ := by
  by_contra hne
  obtain ⟨b, hb⟩ := nonempty_iff_ne_empty.mpr hne
  have : Nonempty (IrreducibleCloseds B) :=
    ⟨⟨closure {⟨b, hb⟩}, isIrreducible_singleton.closure, isClosed_closure⟩⟩
  have h0 : (0 : WithBot ℕ∞) ≤ topologicalKrullDim B := krullDim_nonneg
  exact (lt_irrefl _) (h0.trans_lt (by simpa using h))

def liftIC {B : Set V} (t : Set V) (htB : t ⊆ B) (ht : IsIrreducible t) (htc : IsClosed t) :
    IrreducibleCloseds B where
  carrier := Subtype.val ⁻¹' t
  isIrreducible' := by
    have : (Subtype.val ⁻¹' t : Set B) = range (inclusion htB) := by
      rw [range_inclusion]; rfl
    rw [this, ← image_univ]
    haveI := Subtype.irreducibleSpace ht
    exact (IrreducibleSpace.isIrreducible_univ t).image _ (continuous_inclusion htB).continuousOn
  isClosed' := htc.preimage continuous_subtype_val

theorem topologicalKrullDim_inter_lt {B Z : Set V} (S : Finset (Set V))
    (hSc : ∀ t ∈ S, IsClosed t) (hSi : ∀ t ∈ S, IsIrreducible t) (hSB : B = ⋃₀ (S : Set (Set V)))
    (hZ : IsClosed Z) (havoid : ∀ t ∈ S, ¬ t ⊆ Z) (n : ℕ)
    (hdim : topologicalKrullDim B < (n + 1 : ℕ)) :
    topologicalKrullDim ↥(B ∩ Z) < n := by
  unfold topologicalKrullDim at hdim ⊢
  rw [Order.krullDim_lt_coe_iff]
  intro l
  have hsub : B ∩ Z ⊆ B := inter_subset_left
  let f : IrreducibleCloseds ↥(B ∩ Z) → IrreducibleCloseds B :=
    IrreducibleCloseds.map (inclusion hsub) (continuous_inclusion hsub)
  have hf : StrictMono f :=
    IrreducibleCloseds.map_strictMono_of_isInducing (IsEmbedding.inclusion hsub).isInducing
  let l' : LTSeries (IrreducibleCloseds B) := l.map f hf
  set c := l.last
  have hA : IsIrreducible (Subtype.val '' (c : Set ↥(B ∩ Z))) :=
    c.isIrreducible.image _ continuous_subtype_val.continuousOn
  have hAB : Subtype.val '' (c : Set ↥(B ∩ Z)) ⊆ B ∩ Z := Subtype.coe_image_subset _ _
  obtain ⟨t, htS, hAt⟩ : ∃ t ∈ S, Subtype.val '' (c : Set ↥(B ∩ Z)) ⊆ t :=
    isIrreducible_iff_sUnion_isClosed.mp hA S hSc (hSB ▸ hAB.trans inter_subset_left)
  have htB : t ⊆ B := hSB ▸ subset_sUnion_of_mem htS
  let T : IrreducibleCloseds B := liftIC t htB (hSi t htS) (hSc t htS)
  have hle : (f c : Set B) ⊆ (T : Set B) := by
    change closure (inclusion hsub '' (c : Set ↥(B ∩ Z))) ⊆ Subtype.val ⁻¹' t
    refine closure_minimal ?_ ((hSc t htS).preimage continuous_subtype_val)
    rintro _ ⟨y, hy, rfl⟩
    exact hAt ⟨y, hy, rfl⟩
  have hlast : l'.last < T := by
    rw [LTSeries.last_map]
    refine lt_of_le_of_ne hle fun heq => havoid t htS ?_
    have hcl : (f c : Set B) ⊆ Subtype.val ⁻¹' Z := by
      change closure (inclusion hsub '' (c : Set ↥(B ∩ Z))) ⊆ Subtype.val ⁻¹' Z
      refine closure_minimal ?_ (hZ.preimage continuous_subtype_val)
      rintro _ ⟨y, _, rfl⟩
      exact y.2.2
    intro v hv
    have hvT : (⟨v, htB hv⟩ : B) ∈ (T : Set B) := hv
    rw [← heq] at hvT
    exact hcl hvT
  have hlen := LTSeries.length_le_krullDim (l'.snoc T hlast)
  simp only [RelSeries.snoc_length, LTSeries.map_length, l'] at hlen
  have h := hlen.trans_lt hdim
  have h' : l.length + 1 < n + 1 := by exact_mod_cast h
  omega

end P2mCoverTop

namespace P2mCover

variable (k : Type u) [Field k] (N : ℕ)

noncomputable def linForm (c : Fin (N + 1) → k) : MvPolynomial (Fin (N + 1)) k :=
  ∑ i, c i • MvPolynomial.X i

theorem linForm_mem_one (c : Fin (N + 1) → k) : linForm k N c ∈ (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k) 1 :=
  Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (ProjSpace.X_mem_one k N i)

theorem linForm_add (c d : Fin (N + 1) → k) : linForm k N (c + d) = linForm k N c + linForm k N d := by
  simp only [linForm, Pi.add_apply, add_smul, Finset.sum_add_distrib]

theorem linForm_smul (a : k) (c : Fin (N + 1) → k) : linForm k N (a • c) = MvPolynomial.C a * linForm k N c := by
  simp only [linForm, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, MvPolynomial.C_mul', mul_smul]

theorem linForm_single (i : Fin (N + 1)) : linForm k N (Pi.single i 1) = MvPolynomial.X i := by
  classical
  rw [linForm, Finset.sum_eq_single i]
  · rw [Pi.single_eq_same, one_smul]
  · intro j _ hj; rw [Pi.single_eq_of_ne hj, zero_smul]
  · intro h; exact absurd (Finset.mem_univ i) h

theorem isAffineOpen_basicOpen_linForm (c : Fin (N + 1) → k) :
    IsAffineOpen (Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k) (linForm k N c)) :=
  Proj.isAffineOpen_basicOpen (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k) _ (linForm_mem_one k N c) one_pos

noncomputable def vanishingAt (y : Proj (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k)) : Submodule k (Fin (N + 1) → k) where
  carrier := {c | linForm k N c ∈ y.asHomogeneousIdeal}
  zero_mem' := by
    change linForm k N 0 ∈ y.asHomogeneousIdeal
    have : linForm k N 0 = 0 := by simp [linForm]
    rw [this]; exact zero_mem _
  add_mem' := fun {c d} hc hd => by
    change linForm k N (c + d) ∈ y.asHomogeneousIdeal
    rw [linForm_add]; exact add_mem hc hd
  smul_mem' := fun a c hc => by
    change linForm k N (a • c) ∈ y.asHomogeneousIdeal
    rw [linForm_smul]; exact Ideal.mul_mem_left _ _ hc

theorem mem_vanishingAt (y : Proj (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k)) (c : Fin (N + 1) → k) :
    c ∈ vanishingAt k N y ↔ linForm k N c ∈ y.asHomogeneousIdeal := Iff.rfl

theorem vanishingAt_ne_top (y : Proj (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k)) : vanishingAt k N y ≠ ⊤ := by
  intro h
  apply y.not_irrelevant_le
  intro p hp
  have hp' : p ∈ Ideal.span (Set.range (MvPolynomial.X : Fin (N + 1) → MvPolynomial _ k)) :=
    ProjSpace.irrelevant_le_span_X k N hp
  refine (Ideal.span_le.mpr ?_) hp'
  rintro _ ⟨i, rfl⟩
  have : (Pi.single i 1 : Fin (N + 1) → k) ∈ vanishingAt k N y := h ▸ Submodule.mem_top
  rw [mem_vanishingAt, linForm_single] at this
  exact this

theorem exists_forall_mem_basicOpen [Infinite k] {ι : Type*} [Finite ι] (y : ι → Proj (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k)) :
    ∃ c : Fin (N + 1) → k, ∀ i, y i ∈ Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k) (linForm k N c) := by
  obtain ⟨c, hc⟩ := Submodule.exists_forall_notMem_of_forall_ne_top (fun i => vanishingAt k N (y i))
    (fun i => vanishingAt_ne_top k N (y i))
  exact ⟨c, fun i => (Proj.mem_basicOpen (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k) _ _).mpr (hc i)⟩

variable {k N}
variable {X : Scheme.{u}} (φ : X ⟶ Proj (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k))

def hyp (c : Fin (N + 1) → k) : Set X := ((φ ⁻¹ᵁ Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k) (linForm k N c) : X.Opens) : Set X)ᶜ

theorem isClosed_hyp (c : Fin (N + 1) → k) : IsClosed (hyp φ c) :=
  (φ ⁻¹ᵁ Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k) (linForm k N c)).isOpen.isClosed_compl

theorem mem_hyp_iff (c : Fin (N + 1) → k) (x : X) :
    x ∈ hyp φ c ↔ φ x ∉ Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k) (linForm k N c) := Iff.rfl

theorem main [Infinite k] [NoetherianSpace X] (n : ℕ) :
    ∀ (B : Set X) (_hB : IsClosed B) (_hdim : topologicalKrullDim B < n),
      ∃ c : Fin n → (Fin (N + 1) → k), B ∩ ⋂ i, hyp φ (c i) = ∅ := by
  induction n with
  | zero =>
    intro B hB hdim
    refine ⟨fun i => Fin.elim0 i, ?_⟩
    rw [P2mCoverTop.eq_empty_of_topologicalKrullDim_lt_zero hdim, Set.empty_inter]
  | succ n ih =>
    intro B hB hdim
    obtain ⟨S, hSf, hSc, hSi, hSB⟩ := NoetherianSpace.exists_finite_set_isClosed_irreducible hB
    lift S to Finset (Set X) using hSf
    have hpt : ∀ t : S, ∃ x : X, x ∈ (t : Set X) := fun t => (hSi t t.2).nonempty
    choose pt hpt using hpt
    obtain ⟨cl, hcl⟩ := exists_forall_mem_basicOpen k N (fun t : S => φ (pt t))
    set Z : Set X := hyp φ cl with hZdef
    have hZ : IsClosed Z := isClosed_hyp φ cl
    have havoid : ∀ t ∈ S, ¬ t ⊆ Z := fun t ht h =>
      (mem_hyp_iff φ cl _).mp (h (hpt ⟨t, ht⟩)) (hcl ⟨t, ht⟩)
    have hdim' : topologicalKrullDim ↥(B ∩ Z) < n :=
      P2mCoverTop.topologicalKrullDim_inter_lt S hSc hSi (by simpa using hSB) hZ havoid n
        (by simpa using hdim)
    obtain ⟨c', hc'⟩ := ih (B ∩ Z) (hB.inter hZ) hdim'
    refine ⟨Fin.snoc c' cl, ?_⟩
    rw [Set.eq_empty_iff_forall_notMem] at hc' ⊢
    rintro x ⟨hxB, hx⟩
    rw [Set.mem_iInter] at hx
    apply hc' x
    refine ⟨⟨hxB, ?_⟩, ?_⟩
    · have h := hx (Fin.last n)
      simpa only [Fin.snoc_last] using h
    · rw [Set.mem_iInter]
      intro i
      have h := hx i.castSucc
      simpa only [Fin.snoc_castSucc] using h

theorem exists_cover [Infinite k] [NoetherianSpace X] [IsAffineHom φ] {n : ℕ}
    (hdim : topologicalKrullDim X < n) :
    ∃ 𝒦 : X.OrderedAffineCover, Fintype.card 𝒦.ι = n ∧
      ∀ i : 𝒦.ι, ∃ ℓ : MvPolynomial (Fin (N + 1)) k, ℓ ∈ (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k) 1 ∧
        𝒦.U i = φ ⁻¹ᵁ Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k) ℓ := by
  have hdimB : topologicalKrullDim (Set.univ : Set X) < n := by
    rwa [IsHomeomorph.topologicalKrullDim_eq (Homeomorph.Set.univ X) (Homeomorph.Set.univ X).isHomeomorph]
  obtain ⟨c, hc⟩ := main φ n Set.univ isClosed_univ hdimB
  refine ⟨{ ι := ULift.{u} (Fin n)
            instLinearOrder := LinearOrder.lift' ULift.down ULift.down_injective
            U := fun i => φ ⁻¹ᵁ Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k) (linForm k N (c i.down))
            isAffineOpen := fun i => (isAffineOpen_basicOpen_linForm k N (c i.down)).preimage φ
            iSup_eq_top := ?_ }, ?_, ?_⟩
  · rw [eq_top_iff]
    intro x _
    rw [Set.univ_inter, Set.eq_empty_iff_forall_notMem] at hc
    have hx := hc x
    rw [Set.mem_iInter, not_forall] at hx
    obtain ⟨i, hi⟩ := hx
    rw [mem_hyp_iff, not_not] at hi
    exact Opens.mem_iSup.mpr ⟨⟨i⟩, hi⟩
  · change Fintype.card (ULift.{u} (Fin n)) = n
    rw [Fintype.card_ulift, Fintype.card_fin]
  · intro i
    exact ⟨linForm k N (c i.down), linForm_mem_one k N _, rfl⟩

end P2mCover

theorem solution
    {k : Type u} [Field k] [Infinite k] {N : ℕ} {X : Scheme.{u}} [NoetherianSpace X]
    (φ : X ⟶ Proj (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k)) [IsAffineHom φ]
    {n : ℕ} (hdim : topologicalKrullDim X < n) :
    ∃ 𝒦 : X.OrderedAffineCover, Fintype.card 𝒦.ι = n ∧
      ∀ i : 𝒦.ι, ∃ ℓ : MvPolynomial (Fin (N + 1)) k,
        ℓ ∈ MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k 1 ∧
        𝒦.U i = φ ⁻¹ᵁ Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (N + 1)) k) ℓ :=
  P2mCover.exists_cover φ hdim
