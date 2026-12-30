module
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Localization
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Submodule
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Quotient
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplicesSubcomplex
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Presentable.Directed
import Mathlib.CategoryTheory.Subfunctor.SubmonoidFunctor
import Mathlib.Combinatorics.Colex
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Graph.Subgraph
import Mathlib.Combinatorics.Hypergraph.Basic
import Mathlib.Combinatorics.Matroid.Minor.Order
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Reduce
import Mathlib.Computability.TuringDegree
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Holor
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Semiquot
import Mathlib.Data.Sigma.Order
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Diffeology.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.GroupAction.Blocks
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.GroupTheory.PushoutI
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Irreducible
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.PartialEquiv
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Concept
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Interval.Lex
import Mathlib.Order.NonemptyFiniteChains
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Shrink
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Lex
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.DiscreteValuationRing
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.Specialization
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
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
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalODModule_lieZero_lieOne_map_eq_span_image

set_option autoImplicit false

universe u

noncomputable section

namespace P2mLieBC

open CerednikDrinfeld MvFormalGroup

variable {p : ℕ} [hp : Fact p.Prime]

theorem exists_pow_ne : ∃ ζ : GaloisField p 2, ζ ^ p ≠ ζ := by
  classical
  haveI : Fintype (GaloisField p 2) := Fintype.ofFinite _
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := (GaloisField p 2)ˣ)
  refine ⟨(g : GaloisField p 2), fun hfix => ?_⟩
  have hcardF : Fintype.card (GaloisField p 2) = p ^ 2 := by
    rw [← Nat.card_eq_fintype_card]; exact GaloisField.card p 2 two_ne_zero
  have hord : orderOf g = p ^ 2 - 1 := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hg, Nat.card_eq_fintype_card, Fintype.card_units, hcardF]
  have hgp : g ^ (p - 1) = 1 := by
    apply Units.ext
    have h1 : (g : GaloisField p 2) ^ (p - 1) * (g : GaloisField p 2) = (g : GaloisField p 2) := by
      rw [← pow_succ, Nat.sub_add_cancel hp.out.one_lt.le, hfix]
    rw [Units.val_pow_eq_pow_val, Units.val_one]
    exact (mul_left_eq_self₀.mp h1).resolve_right g.ne_zero
  have hdvd : orderOf g ∣ p - 1 := orderOf_dvd_of_pow_eq_one hgp
  rw [hord] at hdvd
  have hle := Nat.le_of_dvd (by have := hp.out.two_le; omega) hdvd
  have : p * p ≤ p := by
    have := hp.out.two_le
    rw [pow_two] at hle; omega
  nlinarith [hp.out.two_le]

theorem isUnit_teichmuller_sub {ζ : GaloisField p 2} (h : ζ ^ p ≠ ζ) :
    IsUnit (WittVector.teichmuller p ζ - WittVector.frobenius (WittVector.teichmuller p ζ) : Zp2 p) := by
  apply WittVector.isUnit_of_coeff_zero_ne_zero
  have hz' : WittVector.frobenius (WittVector.teichmuller p ζ) = WittVector.teichmuller p (ζ ^ p) := by
    rw [WittVector.frobenius_eq_map_frobenius, WittVector.map_teichmuller, frobenius_def, map_pow]
  have := WittVector.add_coeff_zero
    (WittVector.teichmuller p ζ - WittVector.frobenius (WittVector.teichmuller p ζ) : Zp2 p)
    (WittVector.frobenius (WittVector.teichmuller p ζ))
  rw [sub_add_cancel, hz', WittVector.teichmuller_coeff_zero, WittVector.teichmuller_coeff_zero] at this
  rw [hz', eq_sub_of_add_eq this.symm]
  exact sub_ne_zero.mpr (Ne.symm h)

section main

variable {B S : Type u} [CommRing B] [CommRing S]

theorem linearPart_seriesMap (g : B →+* S) (φ : SpecialFormal.Series B) :
    MvFormalGroup.linearPart (φ.map g) = (MvFormalGroup.linearPart φ).map g := by
  ext i k
  simp [MvFormalGroup.linearPart, SpecialFormal.Series.map]

theorem lieAct_map_apply (g : B →+* S) (X : FormalODModule p B) (a : Zp2 p) (m : X.Lie) :
    (X.map g).lieAct a (fun i => g (m i)) = fun i => g (X.lieAct a m i) := by
  funext i
  show ((MvFormalGroup.linearPart ((X.map g).act a)).mulVec (fun i => g (m i))) i =
    g ((MvFormalGroup.linearPart (X.act a)).mulVec m i)
  rw [FormalODModule.map_act, linearPart_seriesMap, RingHom.map_mulVec]
  rfl

theorem mem_lieZero_iff (j : Zp2 p →+* B) (X : FormalODModule p B) (m : X.Lie) :
    m ∈ X.lieZero j ↔ ∀ a, X.lieAct a m = j a • m := by
  simp only [FormalODModule.lieZero, Submodule.mem_iInf, LinearMap.mem_ker, LinearMap.sub_apply,
    LinearMap.smul_apply, LinearMap.id_apply, sub_eq_zero]

theorem mem_lieOne_iff (j : Zp2 p →+* B) (X : FormalODModule p B) (m : X.Lie) :
    m ∈ X.lieOne j ↔ ∀ a, X.lieAct a m = j (WittVector.frobenius a) • m := by
  simp only [FormalODModule.lieOne, Submodule.mem_iInf, LinearMap.mem_ker, LinearMap.sub_apply,
    LinearMap.smul_apply, LinearMap.id_apply, sub_eq_zero]

variable (j : Zp2 p →+* B) (g : B →+* S) (X : FormalODModule p B)

abbrev gv : X.Lie → (X.map g).Lie := fun m i => g (m i)

theorem image_lieZero_subset : (gv g X) '' (X.lieZero j : Set X.Lie) ⊆ ((X.map g).lieZero (g.comp j) : Set _) := by
  rintro _ ⟨m, hm, rfl⟩
  rw [SetLike.mem_coe, mem_lieZero_iff] at hm ⊢
  intro a
  rw [lieAct_map_apply, hm a]
  funext i; simp

theorem image_lieOne_subset : (gv g X) '' (X.lieOne j : Set X.Lie) ⊆ ((X.map g).lieOne (g.comp j) : Set _) := by
  rintro _ ⟨m, hm, rfl⟩
  rw [SetLike.mem_coe, mem_lieOne_iff] at hm ⊢
  intro a
  rw [lieAct_map_apply, hm a]
  funext i; simp [Pi.smul_apply]

theorem span_le_zero : Submodule.span S ((gv g X) '' (X.lieZero j : Set X.Lie)) ≤ (X.map g).lieZero (g.comp j) :=
  Submodule.span_le.mpr (image_lieZero_subset j g X)

theorem span_le_one : Submodule.span S ((gv g X) '' (X.lieOne j : Set X.Lie)) ≤ (X.map g).lieOne (g.comp j) :=
  Submodule.span_le.mpr (image_lieOne_subset j g X)

theorem lieZero_inf_lieOne_eq_bot {T : Type u} [CommRing T] (k : Zp2 p →+* T) (Y : FormalODModule p T) :
    Y.lieZero k ⊓ Y.lieOne k = ⊥ := by
  rw [eq_bot_iff]
  intro m hm
  rw [Submodule.mem_inf] at hm
  obtain ⟨h0, h1⟩ := hm
  rw [mem_lieZero_iff] at h0
  rw [mem_lieOne_iff] at h1
  obtain ⟨ζ, hζ⟩ := exists_pow_ne (p := p)
  set z : Zp2 p := WittVector.teichmuller p ζ
  have hu := isUnit_teichmuller_sub (p := p) hζ
  have hku : IsUnit (k (z - WittVector.frobenius z)) := hu.map k
  have hm0 : k (z - WittVector.frobenius z) • m = 0 := by
    rw [map_sub, sub_smul, ← h0 z, ← h1 z, sub_self]
  rw [Submodule.mem_bot]
  exact (hku.smul_left_cancel).mp (by rw [hm0, smul_zero])

theorem span_sup_span_eq_top (hc : IsCompl (X.lieZero j) (X.lieOne j)) :
    Submodule.span S ((gv g X) '' (X.lieZero j : Set X.Lie)) ⊔
      Submodule.span S ((gv g X) '' (X.lieOne j : Set X.Lie)) = ⊤ := by
  rw [eq_top_iff]

  have hbasis : ∀ v : (X.map g).Lie, v ∈ Submodule.span S (Set.range fun i : Fin 2 => (gv g X) (Pi.single i 1)) := by
    intro v
    have : v = ∑ i : Fin 2, v i • (gv g X) (Pi.single i 1) := by
      funext k
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
      rw [Fin.sum_univ_two]
      fin_cases k <;> simp [gv]
    rw [this]
    exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
  intro v _
  refine Submodule.span_le.mpr ?_ (hbasis v)
  rintro _ ⟨i, rfl⟩

  have htop : (Pi.single i (1 : B) : X.Lie) ∈ X.lieZero j ⊔ X.lieOne j := by
    rw [hc.sup_eq_top]; exact Submodule.mem_top
  obtain ⟨x0, hx0, x1, hx1, hsum⟩ := Submodule.mem_sup.mp htop
  have : (gv g X) (Pi.single i 1) = (gv g X) x0 + (gv g X) x1 := by
    rw [← hsum]; funext k; simp [gv, Pi.add_apply]
  show gv g X (Pi.single i 1) ∈ _
  rw [this]
  exact Submodule.add_mem_sup (Submodule.subset_span ⟨x0, hx0, rfl⟩) (Submodule.subset_span ⟨x1, hx1, rfl⟩)

theorem eq_of_le_of_sup_top_of_inf_bot {M : Type*} [AddCommGroup M] [Module S M]
    {L0 L1 E0 E1 : Submodule S M} (h0 : L0 ≤ E0) (h1 : L1 ≤ E1) (hsup : L0 ⊔ L1 = ⊤) (hinf : E0 ⊓ E1 = ⊥) :
    L0 = E0 := by
  refine le_antisymm h0 fun x hx => ?_
  have : x ∈ L0 ⊔ L1 := by rw [hsup]; exact Submodule.mem_top
  obtain ⟨l0, hl0, l1, hl1, rfl⟩ := Submodule.mem_sup.mp this
  have hl1E0 : l1 ∈ E0 := by
    have := Submodule.sub_mem E0 hx (h0 hl0)
    rwa [add_sub_cancel_left] at this
  have : l1 ∈ E0 ⊓ E1 := Submodule.mem_inf.mpr ⟨hl1E0, h1 hl1⟩
  rw [hinf, Submodule.mem_bot] at this
  rw [this, add_zero]; exact hl0

end main

end P2mLieBC

end

open CerednikDrinfeld P2mLieBC in
theorem solution
    (p : ℕ) [Fact p.Prime] {B S : Type u} [CommRing B] [CommRing S] (j : CerednikDrinfeld.Zp2 p →+* B)
    (g : B →+* S) (X : CerednikDrinfeld.FormalODModule p B) :
    (Submodule.span S ((fun m : X.Lie => fun i => g (m i)) '' (X.lieZero j : Set X.Lie)) ≤
        (X.map g).lieZero (g.comp j) ∧
      Submodule.span S ((fun m : X.Lie => fun i => g (m i)) '' (X.lieOne j : Set X.Lie)) ≤
        (X.map g).lieOne (g.comp j)) ∧
    (IsCompl (X.lieZero j) (X.lieOne j) →
      Submodule.span S ((fun m : X.Lie => fun i => g (m i)) '' (X.lieZero j : Set X.Lie)) =
          (X.map g).lieZero (g.comp j) ∧
        Submodule.span S ((fun m : X.Lie => fun i => g (m i)) '' (X.lieOne j : Set X.Lie)) =
          (X.map g).lieOne (g.comp j)) := by
  refine ⟨⟨span_le_zero j g X, span_le_one j g X⟩, fun hc => ?_⟩
  have hsup := span_sup_span_eq_top j g X hc
  have hinf := lieZero_inf_lieOne_eq_bot (p := p) (g.comp j) (X.map g)
  refine ⟨eq_of_le_of_sup_top_of_inf_bot (span_le_zero j g X) (span_le_one j g X) hsup hinf, ?_⟩
  have hsup' : Submodule.span S ((gv g X) '' (X.lieOne j : Set X.Lie)) ⊔
      Submodule.span S ((gv g X) '' (X.lieZero j : Set X.Lie)) = ⊤ := by rw [sup_comm]; exact hsup
  have hinf' : (X.map g).lieOne (g.comp j) ⊓ (X.map g).lieZero (g.comp j) = ⊥ := by rw [inf_comm]; exact hinf
  exact eq_of_le_of_sup_top_of_inf_bot (span_le_one j g X) (span_le_zero j g X) hsup' hinf'
