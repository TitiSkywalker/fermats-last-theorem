module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Submodule
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplicesSubcomplex
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Presentable.Directed
import Mathlib.CategoryTheory.Subfunctor.SubmonoidFunctor
import Mathlib.CategoryTheory.Subobject.Lattice
import Mathlib.Combinatorics.Colex
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Graph.Subgraph
import Mathlib.Combinatorics.Matroid.Minor.Order
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.Reduce
import Mathlib.Computability.TuringDegree
import Mathlib.Data.BitVec
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.Sigma.Order
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Diffeology.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.GroupAction.Blocks
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Irreducible
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.ModelTheory.PartialEquiv
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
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
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Lex
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.DiscreteQuotient
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.Specialization
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
public import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
public import Definitions.Def_CerednikDrinfeld_CartierModuleModel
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
namespace P2MW.S_CerednikDrinfeld_FormalODModule_mem_etaPiece_iff_of_isCanonicalLMap_apply_eq_nMk_of_charP

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

universe u

namespace E4Pf

open CerednikDrinfeld CerednikDrinfeld.GradedCartierModuleData

variable {p : ℕ} [Fact p.Prime] {B : Type} [CommRing B] {j : Zp2 p →+* B}

theorem nMk_eq_nMk_iff (D : GradedCartierModuleData p B j) (a b a' b' : D.M) :
    D.nMk (a, b) = D.nMk (a', b') ↔ ∃ t : D.M, D.verschiebung t = a - a' ∧ D.varpi t = b' - b := by
  rw [nMk_apply, nMk_apply, Submodule.mkQ_apply, Submodule.mkQ_apply, Submodule.Quotient.eq]
  change (a, D.toSigma b) - (a', D.toSigma b') ∈ LinearMap.range D.nRelMap ↔ _
  rw [LinearMap.mem_range]
  constructor
  · rintro ⟨s, hs⟩
    rw [nRelMap_apply, Prod.mk_sub_mk, Prod.mk.injEq] at hs
    refine ⟨D.ofSigma s, hs.1, ?_⟩
    have h2 : -D.varpi (D.ofSigma s) = b - b' := by
      have := congrArg D.ofSigma hs.2
      exact this
    rw [← neg_neg (D.varpi (D.ofSigma s)), h2, neg_sub]
  · rintro ⟨t, ht1, ht2⟩
    refine ⟨D.toSigma t, ?_⟩
    rw [nRelMap_apply, Prod.mk_sub_mk, Prod.mk.injEq]
    refine ⟨ht1, ?_⟩
    have : D.ofSigma (D.toSigma t) = t := rfl
    rw [this, ht2, neg_sub]
    rfl

omit [Fact (Nat.Prime p)] in
theorem fin_two_succ_succ (i : Fin 2) : i + 1 + 1 = i := by
  fin_cases i <;> rfl

theorem isCompl_piece_succ (D : GradedCartierModuleData p B j) (i : Fin 2) :
    IsCompl (D.piece (i + 1)) (D.piece i) := by
  fin_cases i
  · exact D.isCompl_piece.symm
  · exact D.isCompl_piece

theorem mem_piece_succ_of_mem (D : GradedCartierModuleData p B j) (f : D.M →+ D.M)
    (hf : ∀ (k : Fin 2) (x : D.M), x ∈ D.piece k → f x ∈ D.piece (k + 1))
    (hinj : ∀ x, f x = 0 → x = 0) (i : Fin 2) (t : D.M) (ht : f t ∈ D.piece i) :
    t ∈ D.piece (i + 1) := by
  have hc := isCompl_piece_succ D i
  obtain ⟨u, hu, w, hw, rfl⟩ := Submodule.mem_sup.mp (show t ∈ D.piece (i + 1) ⊔ D.piece i by
    rw [hc.sup_eq_top]; trivial)
  have hfw : f w ∈ D.piece (i + 1) := hf i w hw
  have hfu : f u ∈ D.piece i := by have := hf (i + 1) u hu; rwa [fin_two_succ_succ] at this
  have hfw' : f w ∈ D.piece i := by
    have : f w = f (u + w) - f u := by rw [map_add]; abel
    rw [this]; exact Submodule.sub_mem _ ht hfu
  have hw0 : f w = 0 := by
    have := Submodule.disjoint_def.mp hc.disjoint (f w) hfw hfw'
    exact this
  rw [hinj w hw0, add_zero]; exact hu

theorem crit_eta (D : GradedCartierModuleData p B j) (L : D.M →+ D.NMod)
    (hLV : ∀ x : D.M, L (D.verschiebung x) = D.nMk (D.varpi x, 0))
    (hVinj : Function.Injective D.verschiebung) (htors : ∀ t : D.M, D.varpi t = 0 → t = 0)
    (i : Fin 2) (hi : ∀ m ∈ D.piece i, ∃ g, D.verschiebung g = D.varpi m)
    (hLi : ∀ x y : D.M, x ∈ D.piece i → D.verschiebung y = D.varpi x → L x = D.nMk (y, 0)) :
    (∀ z : D.NMod, z ∈ D.etaPiece L hLV i ↔
        ∃ m : D.M, m ∈ D.piece i ∧ D.varpi m = D.verschiebung m ∧ z = D.nMk (m, 0)) ∧
    (∀ m m' : D.M, m ∈ D.piece i → m' ∈ D.piece i → D.nMk (m, 0) = D.nMk (m', 0) → m = m') := by
  refine ⟨fun z => ⟨fun hz => ?_, ?_⟩, fun m m' _ _ h => ?_⟩
  ·
    obtain ⟨hfix, hpiece⟩ := AddSubgroup.mem_inf.mp hz
    obtain ⟨⟨a, b⟩, hab, rfl⟩ := AddSubgroup.mem_map.mp hpiece
    obtain ⟨ha, hb⟩ := AddSubgroup.mem_prod.mp hab
    rw [mem_eta_iff, phi_nMk] at hfix
    obtain ⟨g, hg⟩ := hi a ha
    rw [hLi a g ha hg, ← map_add, Prod.mk_add_mk, add_zero] at hfix
    obtain ⟨t, ht1, ht2⟩ := (nMk_eq_nMk_iff D _ _ _ _).mp hfix
    rw [sub_zero] at ht2

    have htp : t ∈ D.piece (i + 1) :=
      mem_piece_succ_of_mem D D.varpi.toAddMonoidHom (fun k x hx => D.varpi_mem k x hx) htors i t
        (by simpa [ht2] using hb)
    refine ⟨a + D.verschiebung t, Submodule.add_mem _ ha
      (by have := D.verschiebung_mem (i + 1) t htp; rwa [fin_two_succ_succ] at this), ?_, ?_⟩
    ·
      have e : g + b = a + D.verschiebung t := by rw [ht1]; abel
      rw [map_add, map_add, D.varpi_verschiebung, ht2, ← hg, ← map_add, e, map_add]
    · exact ((nMk_eq_nMk_iff D _ _ _ _).mpr ⟨t, by abel, by rw [ht2, sub_zero]⟩).symm
  ·
    rintro ⟨m, hm, hPV, rfl⟩
    refine AddSubgroup.mem_inf.mpr ⟨?_, AddSubgroup.mem_map.mpr ⟨(m, 0), AddSubgroup.mem_prod.mpr ⟨hm, zero_mem _⟩, rfl⟩⟩
    rw [mem_eta_iff, phi_nMk, hLi m m hm hPV.symm, ← map_add, Prod.mk_add_mk, add_zero, add_zero]
  ·
    obtain ⟨t, ht1, ht2⟩ := (nMk_eq_nMk_iff D _ _ _ _).mp h
    rw [sub_zero] at ht2
    have := htors t ht2
    rw [this, map_zero] at ht1
    exact (sub_eq_zero.mp ht1.symm)

end E4Pf

open E4Pf in

theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type} [CommRing B] [CharP B p] (j : Zp2 p →+* B)
    (X : FormalODModule p B)
    (hc : IsCompl (X.gradedPiece j 0) (X.gradedPiece j 1))
    (L : (X.toGradedCartierModuleData j hc).M →+ (X.toGradedCartierModuleData j hc).NMod)
    (hL : (X.toGradedCartierModuleData j hc).IsCanonicalLMap L)
    (htors : ∀ m : MvFormalGroup.CartierModule p X.F, MvFormalGroup.CartierModule.endAct X.varpiEnd m = 0 → m = 0)
    (i : Fin 2) (hi : ∀ m ∈ X.gradedPiece j (i : ℕ),
      ∃ g : MvFormalGroup.CartierModule p X.F, MvFormalGroup.CartierModule.verschiebungInt g = MvFormalGroup.CartierModule.endAct X.varpiEnd m)
    (hLi : ∀ x y : MvFormalGroup.CartierModule p X.F, x ∈ X.gradedPiece j (i : ℕ) →
      MvFormalGroup.CartierModule.verschiebungInt y = MvFormalGroup.CartierModule.endAct X.varpiEnd x → L x = (X.toGradedCartierModuleData j hc).nMk (y, 0)) :
    (∀ z : (X.toGradedCartierModuleData j hc).NMod,
      z ∈ (X.toGradedCartierModuleData j hc).etaPiece L hL.isCartierLMap.map_verschiebung i ↔
        ∃ m : MvFormalGroup.CartierModule p X.F, m ∈ X.gradedPiece j (i : ℕ) ∧
          MvFormalGroup.CartierModule.endAct X.varpiEnd m = MvFormalGroup.CartierModule.verschiebungInt m ∧ z = (X.toGradedCartierModuleData j hc).nMk (m, 0)) ∧
    (∀ m m' : MvFormalGroup.CartierModule p X.F, m ∈ X.gradedPiece j (i : ℕ) → m' ∈ X.gradedPiece j (i : ℕ) →
      (X.toGradedCartierModuleData j hc).nMk (m, 0) = (X.toGradedCartierModuleData j hc).nMk (m', 0) → m = m') := by
  have htors' : ∀ t : (X.toGradedCartierModuleData j hc).M, (X.toGradedCartierModuleData j hc).varpi t = 0 → t = 0 := fun t ht => htors t ht
  exact crit_eta (X.toGradedCartierModuleData j hc) L hL.isCartierLMap.map_verschiebung (hL.exists_lift.elim fun S h => by
      obtain ⟨_, jS, φ, _, _, Dl, _, fl, hfl, _, _, _⟩ := h
      obtain ⟨γl, _, hγ⟩ := hfl.2.2.2.2.2
      exact hγ.verschiebung_injective) htors' i hi hLi
