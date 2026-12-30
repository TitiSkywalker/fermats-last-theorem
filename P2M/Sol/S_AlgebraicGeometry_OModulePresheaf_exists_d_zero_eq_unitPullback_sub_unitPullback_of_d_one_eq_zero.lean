module
import Mathlib.Algebra.Category.BoolRing
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.DerivedCategory.Basic
import Mathlib.Algebra.Homology.LocalCohomology
import Mathlib.Algebra.Homology.SpectralObject.Basic
import Mathlib.Algebra.Homology.SpectralSequence.Basic
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Archimedean.Class
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Tropical.Lattice
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Sites.AffineEtale
import Mathlib.AlgebraicGeometry.Sites.Proetale
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicTopology.EilenbergSteenrod
import Mathlib.AlgebraicTopology.Quasicategory.TwoTruncated
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplexCategory.SemiSimplexCategory
import Mathlib.AlgebraicTopology.SimplicialNerve
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.HomotopyCat
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.End
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Bicategory.Grothendieck
import Mathlib.CategoryTheory.Bicategory.InducedBicategory
import Mathlib.CategoryTheory.Bicategory.Opposites
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.Category.Cat.Limit
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.Category.PartialFun
import Mathlib.CategoryTheory.Category.RelCat
import Mathlib.CategoryTheory.Category.TwoP
import Mathlib.CategoryTheory.CodiscreteCategory
import Mathlib.CategoryTheory.Dialectica.Basic
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.FiberedCategory.HasFibers
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.FreeGroupoid
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Join.Basic
import Mathlib.CategoryTheory.Limits.FormalCoproducts.Basic
import Mathlib.CategoryTheory.Limits.Indization.Category
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Categorical.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Localization.Monoidal.Basic
import Mathlib.CategoryTheory.Localization.Resolution
import Mathlib.CategoryTheory.Monoidal.Bimod
import Mathlib.CategoryTheory.Monoidal.CommComon_
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.DayConvolution.DayFunctor
import Mathlib.CategoryTheory.Monoidal.Free.Basic
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Mod
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.FreydCategory.RightFreyd
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Presentable.ColimitPresentation
import Mathlib.CategoryTheory.Shift.Opposite
import Mathlib.CategoryTheory.Shift.Pullback
import Mathlib.CategoryTheory.Shift.Twist
import Mathlib.CategoryTheory.Sigma.Basic
import Mathlib.CategoryTheory.Sites.Descent.DescentDataAsCoalgebra
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.CategoryTheory.Sites.Point.Category
import Mathlib.CategoryTheory.SmallRepresentatives
import Mathlib.CategoryTheory.Square
import Mathlib.CategoryTheory.Subterminal
import Mathlib.CategoryTheory.Sums.Basic
import Mathlib.CategoryTheory.Triangulated.SpectralObject
import Mathlib.CategoryTheory.Widesubcategory
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Graph.Lattice
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.PEquiv
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Sigma.Order
import Mathlib.Data.Sum.Lattice
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.StructureGroupoid
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.QuadraticForm.QuadraticModuleCat
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.ModelTheory.Definability
import Mathlib.ModelTheory.Substructures
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Concept
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Interval.Lex
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Quotient
import Mathlib.Order.Shrink
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Category.SFinKer
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.Born
import Mathlib.Topology.Category.CompactlyGenerated
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Locale
import Mathlib.Topology.Category.Sequential
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.Category
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Order.Category.AlexDisc
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.WithTopology
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverComap
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCochainPullback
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
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_exists_d_zero_eq_unitPullback_sub_unitPullback_of_d_one_eq_zero

set_option autoImplicit false

universe u

namespace LamIndepAux

open CategoryTheory Opposite TopologicalSpace AlgebraicGeometry

section Sheaf

variable {R : Type u} [CommRing R] {X Y : Scheme.{u}} {πY : Y ⟶ Spec (.of R)}
  (h : X ⟶ Y) (𝒦 : Y.OrderedAffineCover) {m : ℕ} (z : (OModulePresheaf.unit πY).cochain 𝒦 m)

noncomputable def pb (T : 𝒦.Idx m) (W : X.Opens) (hW : W ≤ h ⁻¹ᵁ 𝒦.inter T) : Γ(X, W) :=
  (X.presheaf.map (homOfLE hW).op).hom ((h.app (𝒦.inter T)).hom (z T))

theorem map_pb (T : 𝒦.Idx m) {W W' : X.Opens} (hW : W ≤ h ⁻¹ᵁ 𝒦.inter T) (hW' : W' ≤ W) (hW'' : W' ≤ h ⁻¹ᵁ 𝒦.inter T) :
    (X.presheaf.map (homOfLE hW').op).hom (pb h 𝒦 z T W hW) = pb h 𝒦 z T W' hW'' := by
  unfold pb
  rw [← CommRingCat.comp_apply, ← X.presheaf.map_comp]
  rfl

theorem pb_congr {T T' : 𝒦.Idx m} (e : T = T') (W : X.Opens) (hW : W ≤ h ⁻¹ᵁ 𝒦.inter T) (hW' : W ≤ h ⁻¹ᵁ 𝒦.inter T') :
    pb h 𝒦 z T W hW = pb h 𝒦 z T' W hW' := by
  subst e; rfl

theorem map_app_map_eq_pb (S : 𝒦.Idx (m + 1)) (i : Fin (m + 2)) (W : X.Opens) (hW : W ≤ h ⁻¹ᵁ 𝒦.inter S) :
    (X.presheaf.map (homOfLE hW).op).hom ((h.app (𝒦.inter S)).hom
      ((Y.presheaf.map (homOfLE (𝒦.inter_le_inter_face S i)).op).hom (z (𝒦.face S i)))) =
      pb h 𝒦 z (𝒦.face S i) W (hW.trans (h.preimage_mono (𝒦.inter_le_inter_face S i))) := by
  unfold pb
  rw [← CommRingCat.comp_apply, ← CommRingCat.comp_apply, Scheme.Hom.naturality_assoc, ← X.presheaf.map_comp,
    ← CommRingCat.comp_apply]
  rfl

end Sheaf

section Pairs

variable {R : Type u} [CommRing R] {X Y : Scheme.{u}} {πY : Y ⟶ Spec (.of R)}
  (h : X ⟶ Y) (𝒦 : Y.OrderedAffineCover) (z : (OModulePresheaf.unit πY).cochain 𝒦 1)

def pair {i j : 𝒦.ι} (hij : i < j) : 𝒦.Idx 1 :=
  ⟨![i, j], Fin.strictMono_iff_lt_succ.2 (fun k => by fin_cases k; exact hij)⟩

theorem pair_val {i j : 𝒦.ι} (hij : i < j) : (pair 𝒦 hij).1 = ![i, j] := rfl

theorem inf_le_inter_pair {i j : 𝒦.ι} (hij : i < j) : 𝒦.U i ⊓ 𝒦.U j ≤ 𝒦.inter (pair 𝒦 hij) :=
  le_iInf fun k => by fin_cases k; exacts [inf_le_left, inf_le_right]

def triple {a b c : 𝒦.ι} (hab : a < b) (hbc : b < c) : 𝒦.Idx 2 :=
  ⟨![a, b, c], Fin.strictMono_iff_lt_succ.2 (fun k => by fin_cases k; exacts [hab, hbc])⟩

theorem inf_le_inter_triple {a b c : 𝒦.ι} (hab : a < b) (hbc : b < c) : 𝒦.U a ⊓ 𝒦.U b ⊓ 𝒦.U c ≤ 𝒦.inter (triple 𝒦 hab hbc) :=
  le_iInf fun k => by
    fin_cases k
    exacts [inf_le_left.trans inf_le_left, inf_le_left.trans inf_le_right, inf_le_right]

theorem face_triple_zero {a b c : 𝒦.ι} (hab : a < b) (hbc : b < c) : 𝒦.face (triple 𝒦 hab hbc) 0 = pair 𝒦 hbc := by
  apply Subtype.ext; funext k; fin_cases k <;> rfl

theorem face_triple_one {a b c : 𝒦.ι} (hab : a < b) (hbc : b < c) : 𝒦.face (triple 𝒦 hab hbc) 1 = pair 𝒦 (hab.trans hbc) := by
  apply Subtype.ext; funext k; fin_cases k <;> rfl

theorem face_triple_two {a b c : 𝒦.ι} (hab : a < b) (hbc : b < c) : 𝒦.face (triple 𝒦 hab hbc) 2 = pair 𝒦 hab := by
  apply Subtype.ext; funext k; fin_cases k <;> rfl

noncomputable def P {i j : 𝒦.ι} (hij : i < j) (W : X.Opens) (hW : W ≤ h ⁻¹ᵁ (𝒦.U i ⊓ 𝒦.U j)) : Γ(X, W) :=
  pb h 𝒦 z (pair 𝒦 hij) W (hW.trans (h.preimage_mono (inf_le_inter_pair 𝒦 hij)))

theorem map_P {i j : 𝒦.ι} (hij : i < j) {W W' : X.Opens} (hW : W ≤ h ⁻¹ᵁ (𝒦.U i ⊓ 𝒦.U j)) (hW' : W' ≤ W)
    (hW'' : W' ≤ h ⁻¹ᵁ (𝒦.U i ⊓ 𝒦.U j)) :
    (X.presheaf.map (homOfLE hW').op).hom (P h 𝒦 z hij W hW) = P h 𝒦 z hij W' hW'' :=
  map_pb h 𝒦 z _ _ hW' _

theorem P_add_P (hz : (OModulePresheaf.unit πY).d 𝒦 1 z = 0) {a b c : 𝒦.ι} (hab : a < b) (hbc : b < c)
    (W : X.Opens) (hW : W ≤ h ⁻¹ᵁ (𝒦.U a ⊓ 𝒦.U b ⊓ 𝒦.U c)) :
    P h 𝒦 z hab W (hW.trans (h.preimage_mono inf_le_left)) + P h 𝒦 z hbc W (hW.trans (h.preimage_mono (inf_le_inf_right _ inf_le_right))) =
      P h 𝒦 z (hab.trans hbc) W (hW.trans (h.preimage_mono (inf_le_inf_right _ inf_le_left))) := by
  have hle : W ≤ h ⁻¹ᵁ 𝒦.inter (triple 𝒦 hab hbc) := hW.trans (h.preimage_mono (inf_le_inter_triple 𝒦 hab hbc))
  have hd := congrFun hz (triple 𝒦 hab hbc)
  rw [OModulePresheaf.d_apply, Pi.zero_apply, Fin.sum_univ_three] at hd
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two, pow_zero, pow_one, neg_one_sq, one_zsmul, neg_one_zsmul] at hd
  change (Y.presheaf.map (homOfLE (𝒦.inter_le_inter_face _ 0)).op).hom (z (𝒦.face (triple 𝒦 hab hbc) 0)) +
        -(Y.presheaf.map (homOfLE (𝒦.inter_le_inter_face _ 1)).op).hom (z (𝒦.face (triple 𝒦 hab hbc) 1)) +
        (Y.presheaf.map (homOfLE (𝒦.inter_le_inter_face _ 2)).op).hom (z (𝒦.face (triple 𝒦 hab hbc) 2))
      = (0 : Γ(Y, 𝒦.inter (triple 𝒦 hab hbc))) at hd
  have hd' := congrArg (fun y => (X.presheaf.map (homOfLE hle).op).hom ((h.app (𝒦.inter (triple 𝒦 hab hbc))).hom y)) hd
  simp only [map_add, map_neg, map_zero] at hd'
  rw [map_app_map_eq_pb, map_app_map_eq_pb, map_app_map_eq_pb,
    pb_congr h 𝒦 z (face_triple_zero 𝒦 hab hbc) W _ ((hW.trans (h.preimage_mono (inf_le_inf_right _ inf_le_right))).trans
      (h.preimage_mono (inf_le_inter_pair 𝒦 hbc))),
    pb_congr h 𝒦 z (face_triple_one 𝒦 hab hbc) W _ ((hW.trans (h.preimage_mono (inf_le_inf_right _ inf_le_left))).trans
      (h.preimage_mono (inf_le_inter_pair 𝒦 (hab.trans hbc)))),
    pb_congr h 𝒦 z (face_triple_two 𝒦 hab hbc) W _ ((hW.trans (h.preimage_mono inf_le_left)).trans
      (h.preimage_mono (inf_le_inter_pair 𝒦 hab)))] at hd'
  unfold P
  linear_combination hd'

noncomputable def Z (i j : 𝒦.ι) (W : X.Opens) (hW : W ≤ h ⁻¹ᵁ (𝒦.U i ⊓ 𝒦.U j)) : Γ(X, W) := by
  classical
  exact if hij : i < j then P h 𝒦 z hij W hW
    else if hji : j < i then -P h 𝒦 z hji W (hW.trans (h.preimage_mono (le_of_eq (inf_comm _ _))))
    else 0

theorem Z_of_lt {i j : 𝒦.ι} (hij : i < j) (W : X.Opens) (hW : W ≤ h ⁻¹ᵁ (𝒦.U i ⊓ 𝒦.U j)) :
    Z h 𝒦 z i j W hW = P h 𝒦 z hij W hW := by
  classical
  simp only [Z, dif_pos hij]

theorem Z_of_gt {i j : 𝒦.ι} (hji : j < i) (W : X.Opens) (hW : W ≤ h ⁻¹ᵁ (𝒦.U i ⊓ 𝒦.U j)) :
    Z h 𝒦 z i j W hW = -P h 𝒦 z hji W (hW.trans (h.preimage_mono (le_of_eq (inf_comm _ _)))) := by
  classical
  simp only [Z, dif_neg (not_lt_of_gt hji), dif_pos hji]

theorem Z_self (i : 𝒦.ι) (W : X.Opens) (hW : W ≤ h ⁻¹ᵁ (𝒦.U i ⊓ 𝒦.U i)) : Z h 𝒦 z i i W hW = 0 := by
  classical
  simp only [Z, dif_neg (lt_irrefl i)]

theorem Z_of_eq {i j : 𝒦.ι} (e : i = j) (W : X.Opens) (hW : W ≤ h ⁻¹ᵁ (𝒦.U i ⊓ 𝒦.U j)) : Z h 𝒦 z i j W hW = 0 := by
  subst e; exact Z_self h 𝒦 z i W hW

theorem map_Z (i j : 𝒦.ι) {W W' : X.Opens} (hW : W ≤ h ⁻¹ᵁ (𝒦.U i ⊓ 𝒦.U j)) (hW' : W' ≤ W) (hW'' : W' ≤ h ⁻¹ᵁ (𝒦.U i ⊓ 𝒦.U j)) :
    (X.presheaf.map (homOfLE hW').op).hom (Z h 𝒦 z i j W hW) = Z h 𝒦 z i j W' hW'' := by
  classical
  rcases lt_trichotomy i j with hij | rfl | hji
  · rw [Z_of_lt h 𝒦 z hij, Z_of_lt h 𝒦 z hij, map_P]
  · simp only [Z_self, map_zero]
  · rw [Z_of_gt h 𝒦 z hji, Z_of_gt h 𝒦 z hji, map_neg, map_P]

theorem Z_swap (i j : 𝒦.ι) (W : X.Opens) (hW : W ≤ h ⁻¹ᵁ (𝒦.U i ⊓ 𝒦.U j)) (hW' : W ≤ h ⁻¹ᵁ (𝒦.U j ⊓ 𝒦.U i)) :
    Z h 𝒦 z j i W hW' = -Z h 𝒦 z i j W hW := by
  rcases lt_trichotomy i j with hij | rfl | hji
  · rw [Z_of_lt h 𝒦 z hij, Z_of_gt h 𝒦 z hij]
  · simp only [Z_self, neg_zero]
  · rw [Z_of_gt h 𝒦 z hji, Z_of_lt h 𝒦 z hji, neg_neg]

theorem Z_add_Z (hz : (OModulePresheaf.unit πY).d 𝒦 1 z = 0) (i j l : 𝒦.ι) (W : X.Opens)
    (hW : W ≤ h ⁻¹ᵁ (𝒦.U i ⊓ 𝒦.U j ⊓ 𝒦.U l)) :
    Z h 𝒦 z i j W (hW.trans (h.preimage_mono inf_le_left)) +
        Z h 𝒦 z j l W (hW.trans (h.preimage_mono (inf_le_inf_right _ inf_le_right))) =
      Z h 𝒦 z i l W (hW.trans (h.preimage_mono (inf_le_inf_right _ inf_le_left))) := by

  have key : ∀ (a b c : 𝒦.ι) (hab : a < b) (hbc : b < c) (V : X.Opens) (hV : V ≤ h ⁻¹ᵁ (𝒦.U a ⊓ 𝒦.U b ⊓ 𝒦.U c))
      (h₁ : V ≤ h ⁻¹ᵁ (𝒦.U a ⊓ 𝒦.U b)) (h₂ : V ≤ h ⁻¹ᵁ (𝒦.U b ⊓ 𝒦.U c)) (h₃ : V ≤ h ⁻¹ᵁ (𝒦.U a ⊓ 𝒦.U c)),
      Z h 𝒦 z a b V h₁ + Z h 𝒦 z b c V h₂ = Z h 𝒦 z a c V h₃ := by
    intro a b c hab hbc V hV h₁ h₂ h₃
    rw [Z_of_lt h 𝒦 z hab, Z_of_lt h 𝒦 z hbc, Z_of_lt h 𝒦 z (hab.trans hbc)]
    exact P_add_P h 𝒦 z hz hab hbc V hV
  have hWij : W ≤ h ⁻¹ᵁ (𝒦.U i ⊓ 𝒦.U j) := hW.trans (h.preimage_mono inf_le_left)
  have hWjl : W ≤ h ⁻¹ᵁ (𝒦.U j ⊓ 𝒦.U l) := hW.trans (h.preimage_mono (inf_le_inf_right _ inf_le_right))
  have hWil : W ≤ h ⁻¹ᵁ (𝒦.U i ⊓ 𝒦.U l) := hW.trans (h.preimage_mono (inf_le_inf_right _ inf_le_left))
  have hWji : W ≤ h ⁻¹ᵁ (𝒦.U j ⊓ 𝒦.U i) := hWij.trans (le_of_eq (by rw [inf_comm]))
  have hWlj : W ≤ h ⁻¹ᵁ (𝒦.U l ⊓ 𝒦.U j) := hWjl.trans (le_of_eq (by rw [inf_comm]))
  have hWli : W ≤ h ⁻¹ᵁ (𝒦.U l ⊓ 𝒦.U i) := hWil.trans (le_of_eq (by rw [inf_comm]))
  have perm : ∀ (a b c : 𝒦.ι), W ≤ h ⁻¹ᵁ (𝒦.U i ⊓ 𝒦.U j ⊓ 𝒦.U l) →
      ({a, b, c} : Set 𝒦.ι) ⊆ {i, j, l} → W ≤ h ⁻¹ᵁ (𝒦.U a ⊓ 𝒦.U b ⊓ 𝒦.U c) := by
    intro a b c hW habc
    refine hW.trans (h.preimage_mono ?_)
    have mem : ∀ x ∈ ({i, j, l} : Set 𝒦.ι), 𝒦.U i ⊓ 𝒦.U j ⊓ 𝒦.U l ≤ 𝒦.U x := by
      intro x hx
      rcases hx with rfl | rfl | rfl
      exacts [inf_le_left.trans inf_le_left, inf_le_left.trans inf_le_right, inf_le_right]
    exact le_inf (le_inf (mem a (habc (by simp))) (mem b (habc (by simp)))) (mem c (habc (by simp)))
  rcases lt_trichotomy i j with hij | rfl | hji
  · rcases lt_trichotomy j l with hjl | rfl | hlj
    · exact key i j l hij hjl W hW hWij hWjl hWil
    · rw [Z_self, add_zero]
    · rcases lt_trichotomy i l with hil | rfl | hli
      ·
        have e := key i l j hil hlj W (perm i l j hW (by intro x hx; simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx ⊢; tauto)) hWil hWlj hWij
        rw [Z_swap h 𝒦 z j l W hWjl hWlj] at e
        linear_combination -e
      ·
        rw [Z_self, Z_swap h 𝒦 z i j W hWij hWji, add_neg_cancel]
      ·
        have e := key l i j hli hij W (perm l i j hW (by intro x hx; simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx ⊢; tauto)) hWli hWij hWlj
        rw [Z_swap h 𝒦 z i l W hWil hWli, Z_swap h 𝒦 z j l W hWjl hWlj] at e
        linear_combination e
  · rw [Z_self, zero_add]
  · rcases lt_trichotomy j l with hjl | rfl | hlj
    · rcases lt_trichotomy i l with hil | rfl | hli
      ·
        have e := key j i l hji hil W (perm j i l hW (by intro x hx; simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx ⊢; tauto)) hWji hWil hWjl
        rw [Z_swap h 𝒦 z i j W hWij hWji] at e
        linear_combination -e
      ·
        rw [Z_self, Z_swap h 𝒦 z i j W hWij hWji, add_neg_cancel]
      ·
        have e := key j l i hjl hli W (perm j l i hW (by intro x hx; simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx ⊢; tauto)) hWjl hWli hWji
        rw [Z_swap h 𝒦 z i j W hWij hWji, Z_swap h 𝒦 z i l W hWil hWli] at e
        linear_combination e
    · rw [Z_self, add_zero]
    ·
      have e := key l j i hlj hji W (perm l j i hW (by intro x hx; simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx ⊢; tauto)) hWlj hWji hWli
      rw [Z_swap h 𝒦 z i j W hWij hWji, Z_swap h 𝒦 z j l W hWjl hWlj, Z_swap h 𝒦 z i l W hWil hWli] at e
      linear_combination -e

end Pairs

section Branches

variable {R R' : Type u} [CommRing R] [CommRing R'] {X Y : Scheme.{u}}
  (πX : X ⟶ Spec (CommRingCat.of R')) {πY : Y ⟶ Spec (.of R)}
  (h : X ⟶ Y) (𝒲 : X.OrderedAffineCover) (𝒦 : Y.OrderedAffineCover) (lam : 𝒲.ι → 𝒦.ι)

theorem inter_le_two (hlam : ∀ w, 𝒲.U w ≤ h ⁻¹ᵁ 𝒦.U (lam w)) (s : 𝒲.Idx 1) : 𝒲.inter s ≤ h ⁻¹ᵁ (𝒦.U (lam (s.1 0)) ⊓ 𝒦.U (lam (s.1 1))) := by
  rw [Scheme.Hom.preimage_inf]
  exact le_inf ((𝒲.inter_le s 0).trans (hlam _)) ((𝒲.inter_le s 1).trans (hlam _))

theorem unitPullback_one_eq_Z (hlam : ∀ w, 𝒲.U w ≤ h ⁻¹ᵁ 𝒦.U (lam w)) (z : (OModulePresheaf.unit πY).cochain 𝒦 1)
    (s : 𝒲.Idx 1) :
    OModulePresheaf.unitPullback (πX := πX) h 𝒲 𝒦 lam hlam 1 z s =
      Z h 𝒦 z (lam (s.1 0)) (lam (s.1 1)) (𝒲.inter s) (inter_le_two h 𝒲 𝒦 lam hlam s) := by
  classical
  have hs01 : s.1 0 < s.1 1 := s.2 (by decide)
  rcases lt_trichotomy (lam (s.1 0)) (lam (s.1 1)) with hlt | heq | hgt
  ·
    have hinj : Function.Injective (lam ∘ s.1) := by
      intro a b hab
      fin_cases a <;> fin_cases b
      · rfl
      · exact absurd hab (ne_of_lt hlt)
      · exact absurd hab (ne_of_gt hlt)
      · rfl
    have hsort : Tuple.sort (lam ∘ s.1) = Equiv.refl _ := by
      rw [Tuple.sort_eq_refl_iff_monotone]
      intro a b hab
      fin_cases a <;> fin_cases b
      · exact le_rfl
      · exact le_of_lt hlt
      · exact absurd hab (by decide)
      · exact le_rfl
    have hidx : 𝒲.sortIdx 𝒦 lam s hinj = pair 𝒦 hlt := by
      apply Subtype.ext
      rw [Scheme.OrderedAffineCover.sortIdx_val, hsort, pair_val]
      funext k; fin_cases k <;> rfl
    rw [OModulePresheaf.unitPullback_apply_of_injective (πX := πX) h 𝒲 𝒦 lam hlam 1 z s hinj, hsort, Equiv.Perm.sign_refl,
      Units.val_one, one_smul, Z_of_lt h 𝒦 z hlt]
    exact pb_congr h 𝒦 z hidx _ _ _
  ·
    have hninj : ¬ Function.Injective (lam ∘ s.1) := fun hinj => absurd (hinj (a₁ := 0) (a₂ := 1) heq) (by decide)
    rw [OModulePresheaf.unitPullback_apply_of_not_injective (πX := πX) h 𝒲 𝒦 lam hlam 1 z s hninj]
    exact (Z_of_eq h 𝒦 z heq _ _).symm
  ·
    have hinj : Function.Injective (lam ∘ s.1) := by
      intro a b hab
      fin_cases a <;> fin_cases b
      · rfl
      · exact absurd hab (ne_of_gt hgt)
      · exact absurd hab (ne_of_lt hgt)
      · rfl
    have hsort : Tuple.sort (lam ∘ s.1) = Equiv.swap 0 1 := by
      symm
      rw [Tuple.eq_sort_iff]
      refine ⟨?_, ?_⟩
      · intro a b hab
        fin_cases a <;> fin_cases b
        · exact le_rfl
        · exact le_of_lt (hgt)
        · exact absurd hab (by decide)
        · exact le_rfl
      · intro a b hab hfab
        exact absurd ((Equiv.swap (0 : Fin 2) 1).injective (hinj hfab)) (ne_of_lt hab)
    have hidx : 𝒲.sortIdx 𝒦 lam s hinj = pair 𝒦 hgt := by
      apply Subtype.ext
      rw [Scheme.OrderedAffineCover.sortIdx_val, hsort, pair_val]
      funext k; fin_cases k <;> rfl
    rw [OModulePresheaf.unitPullback_apply_of_injective (πX := πX) h 𝒲 𝒦 lam hlam 1 z s hinj, hsort,
      Equiv.Perm.sign_swap (by decide), Units.val_neg, Units.val_one, neg_one_smul, Z_of_gt h 𝒦 z hgt]
    congr 1
    exact pb_congr h 𝒦 z hidx _ _ _

end Branches

end LamIndepAux

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry LamIndepAux
open scoped TensorProduct

theorem solution
    {R R' : Type u} [CommRing R] [CommRing R'] {X Y : Scheme.{u}}
    (πX : X ⟶ Spec (CommRingCat.of R')) (πY : Y ⟶ Spec (CommRingCat.of R))
    (h : X ⟶ Y) (𝒲 : X.OrderedAffineCover) (𝒦 : Y.OrderedAffineCover) (lam lam' : 𝒲.ι → 𝒦.ι)
    (hlam : ∀ w, 𝒲.U w ≤ h ⁻¹ᵁ 𝒦.U (lam w)) (hlam' : ∀ w, 𝒲.U w ≤ h ⁻¹ᵁ 𝒦.U (lam' w))
    (z : (OModulePresheaf.unit πY).cochain 𝒦 1) (hz : (OModulePresheaf.unit πY).d 𝒦 1 z = 0) :
    ∃ b : (OModulePresheaf.unit πX).cochain 𝒲 0,
      (OModulePresheaf.unit πX).d 𝒲 0 b =
        OModulePresheaf.unitPullback (πX := πX) h 𝒲 𝒦 lam hlam 1 z - OModulePresheaf.unitPullback (πX := πX) h 𝒲 𝒦 lam' hlam' 1 z := by
  classical

  have hle0 : ∀ t : 𝒲.Idx 0, 𝒲.inter t ≤ h ⁻¹ᵁ (𝒦.U (lam (t.1 0)) ⊓ 𝒦.U (lam' (t.1 0))) := fun t => by
    rw [Scheme.Hom.preimage_inf]
    exact le_inf ((𝒲.inter_le t 0).trans (hlam _)) ((𝒲.inter_le t 0).trans (hlam' _))
  refine ⟨fun t => -Z h 𝒦 z (lam (t.1 0)) (lam' (t.1 0)) (𝒲.inter t) (hle0 t), ?_⟩
  funext s

  have hW : 𝒲.inter s ≤ h ⁻¹ᵁ (𝒦.U (lam (s.1 0)) ⊓ 𝒦.U (lam' (s.1 0)) ⊓ 𝒦.U (lam (s.1 1)) ⊓ 𝒦.U (lam' (s.1 1))) := by
    rw [Scheme.Hom.preimage_inf, Scheme.Hom.preimage_inf, Scheme.Hom.preimage_inf]
    exact le_inf (le_inf (le_inf ((𝒲.inter_le s 0).trans (hlam _)) ((𝒲.inter_le s 0).trans (hlam' _)))
      ((𝒲.inter_le s 1).trans (hlam _))) ((𝒲.inter_le s 1).trans (hlam' _))
  rw [OModulePresheaf.d_apply, Fin.sum_univ_two, Pi.sub_apply, unitPullback_one_eq_Z πX h 𝒲 𝒦 lam hlam z s,
    unitPullback_one_eq_Z πX h 𝒲 𝒦 lam' hlam' z s]
  simp only [Fin.val_zero, Fin.val_one, pow_zero, pow_one, one_zsmul, neg_one_zsmul]

  have hb : ∀ (j : Fin 2), (OModulePresheaf.unit πX).res (𝒲.inter_le_inter_face s j)
      (-Z h 𝒦 z (lam ((𝒲.face s j).1 0)) (lam' ((𝒲.face s j).1 0)) (𝒲.inter (𝒲.face s j)) (hle0 (𝒲.face s j))) =
      -Z h 𝒦 z (lam ((𝒲.face s j).1 0)) (lam' ((𝒲.face s j).1 0)) (𝒲.inter s)
        ((𝒲.inter_le_inter_face s j).trans (hle0 (𝒲.face s j))) := by
    intro j
    show (X.presheaf.map (homOfLE (𝒲.inter_le_inter_face s j)).op).hom (-_) = _
    rw [map_neg, map_Z]
  rw [hb 0, hb 1]

  change -Z h 𝒦 z (lam (s.1 1)) (lam' (s.1 1)) (𝒲.inter s) _ + - -Z h 𝒦 z (lam (s.1 0)) (lam' (s.1 0)) (𝒲.inter s) _ =
    Z h 𝒦 z (lam (s.1 0)) (lam (s.1 1)) (𝒲.inter s) _ - Z h 𝒦 z (lam' (s.1 0)) (lam' (s.1 1)) (𝒲.inter s) _

  have ha : 𝒲.inter s ≤ h ⁻¹ᵁ 𝒦.U (lam (s.1 0)) := (𝒲.inter_le s 0).trans (hlam _)
  have hb : 𝒲.inter s ≤ h ⁻¹ᵁ 𝒦.U (lam (s.1 1)) := (𝒲.inter_le s 1).trans (hlam _)
  have ha' : 𝒲.inter s ≤ h ⁻¹ᵁ 𝒦.U (lam' (s.1 0)) := (𝒲.inter_le s 0).trans (hlam' _)
  have hb' : 𝒲.inter s ≤ h ⁻¹ᵁ 𝒦.U (lam' (s.1 1)) := (𝒲.inter_le s 1).trans (hlam' _)
  have h3 : ∀ (x y w : 𝒦.ι), 𝒲.inter s ≤ h ⁻¹ᵁ 𝒦.U x → 𝒲.inter s ≤ h ⁻¹ᵁ 𝒦.U y → 𝒲.inter s ≤ h ⁻¹ᵁ 𝒦.U w →
      𝒲.inter s ≤ h ⁻¹ᵁ (𝒦.U x ⊓ 𝒦.U y ⊓ 𝒦.U w) := by
    intro x y w hx hy hw
    rw [Scheme.Hom.preimage_inf, Scheme.Hom.preimage_inf]
    exact le_inf (le_inf hx hy) hw
  have h2 : ∀ (x y : 𝒦.ι), 𝒲.inter s ≤ h ⁻¹ᵁ 𝒦.U x → 𝒲.inter s ≤ h ⁻¹ᵁ 𝒦.U y → 𝒲.inter s ≤ h ⁻¹ᵁ (𝒦.U x ⊓ 𝒦.U y) := by
    intro x y hx hy
    rw [Scheme.Hom.preimage_inf]
    exact le_inf hx hy
  have e1 := Z_add_Z h 𝒦 z hz (lam (s.1 0)) (lam' (s.1 0)) (lam (s.1 1)) (𝒲.inter s) (h3 _ _ _ ha ha' hb)
  have e2 := Z_add_Z h 𝒦 z hz (lam' (s.1 0)) (lam' (s.1 1)) (lam (s.1 1)) (𝒲.inter s) (h3 _ _ _ ha' hb' hb)
  have e3 := Z_swap h 𝒦 z (lam (s.1 1)) (lam' (s.1 1)) (𝒲.inter s) (h2 _ _ hb hb') (h2 _ _ hb' hb)
  linear_combination e1 + e2 - e3
