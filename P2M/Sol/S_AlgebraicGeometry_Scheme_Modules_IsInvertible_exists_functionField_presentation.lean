module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.BoolRing
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.DerivedCategory.Basic
import Mathlib.Algebra.Homology.LocalCohomology
import Mathlib.Algebra.Homology.SpectralObject.Basic
import Mathlib.Algebra.Homology.SpectralSequence.Basic
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewPolynomial.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.RelativeGluing
import Mathlib.AlgebraicGeometry.Sites.Proetale
import Mathlib.AlgebraicTopology.Quasicategory.TwoTruncated
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplexCategory.SemiSimplexCategory
import Mathlib.AlgebraicTopology.SimplicialNerve
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.HomotopyCat
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.FreydMitchell
import Mathlib.CategoryTheory.Action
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
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Join.Basic
import Mathlib.CategoryTheory.Limits.FormalCoproducts.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Categorical.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Localization.Monoidal.Basic
import Mathlib.CategoryTheory.Localization.Resolution
import Mathlib.CategoryTheory.Monoidal.Bimod
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.CommComon_
import Mathlib.CategoryTheory.Monoidal.DayConvolution.DayFunctor
import Mathlib.CategoryTheory.Monoidal.Free.Basic
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Mod
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.FreydCategory.RightFreyd
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Presentable.ColimitPresentation
import Mathlib.CategoryTheory.Presentable.LocallyPresentable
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
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Basic
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.CliffordAlgebra.Basic
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.QuadraticForm.QuadraticModuleCat
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Category.SFinKer
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfection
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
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
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Order.Category.AlexDisc
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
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
namespace P2MW.S_AlgebraicGeometry_Scheme_Modules_IsInvertible_exists_functionField_presentation

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry TopologicalSpace Opposite

namespace P2mKPresSol

variable {X : Scheme.{u}} (M : X.Modules)

section Coord

variable (W : X.Opens)
  (E : (M.restrict W.ι) ≅ (SheafOfModules.unit W.toScheme.ringCatSheaf : W.toScheme.Modules))

noncomputable def trivApp (V : W.toScheme.Opens) : Γ(M, W.ι ''ᵁ V) →+ Γ(W.toScheme, V) :=
  ((Scheme.Modules.Hom.app E.hom V).hom : Γ(M.restrict W.ι, V) →+ Γ(W.toScheme, V))

theorem trivApp_apply (V : W.toScheme.Opens) (m : Γ(M, W.ι ''ᵁ V)) :
    trivApp M W E V m = ((Scheme.Modules.Hom.app E.hom V).hom : Γ(M.restrict W.ι, V) →+ Γ(W.toScheme, V)) m :=
  rfl

noncomputable def coord (V : W.toScheme.Opens) : Γ(M, W.ι ''ᵁ V) →+ Γ(X, W.ι ''ᵁ V) :=
  (W.ι.appIso V).inv.hom.toAddMonoidHom.comp (trivApp M W E V)

theorem coord_apply (V : W.toScheme.Opens) (m : Γ(M, W.ι ''ᵁ V)) :
    coord M W E V m = (W.ι.appIso V).inv.hom (trivApp M W E V m) :=
  rfl

theorem trivApp_injective (V : W.toScheme.Opens) : Function.Injective (trivApp M W E V) := by
  intro a b h
  have hid : Scheme.Modules.Hom.app E.hom V ≫ Scheme.Modules.Hom.app E.inv V = 𝟙 _ := by
    rw [← Scheme.Modules.Hom.comp_app, E.hom_inv_id, Scheme.Modules.Hom.id_app]
  have ha := congrArg (fun f => f.hom (show Γ(M.restrict W.ι, V) from a)) hid
  have hb := congrArg (fun f => f.hom (show Γ(M.restrict W.ι, V) from b)) hid
  simp only [AddCommGrpCat.hom_comp, AddMonoidHom.coe_comp, Function.comp_apply, AddCommGrpCat.hom_id,
    AddMonoidHom.id_apply] at ha hb
  rw [trivApp_apply, trivApp_apply] at h
  rw [← ha, ← hb]
  exact congrArg _ h

theorem coord_injective (V : W.toScheme.Opens) : Function.Injective (coord M W E V) := by
  intro a b h
  apply trivApp_injective M W E V
  have hinj : Function.Injective (W.ι.appIso V).inv.hom :=
    (ConcreteCategory.bijective_of_isIso (W.ι.appIso V).inv).1
  exact hinj h

theorem map_trivApp {V V' : W.toScheme.Opens} (i : V' ≤ V) (m : Γ(M, W.ι ''ᵁ V)) :
    (W.toScheme.presheaf.map (homOfLE i).op).hom (trivApp M W E V m)
      = trivApp M W E V' ((M.presheaf.map (homOfLE (W.ι.image_mono i)).op).hom m) := by
  have hE := congrArg (fun f => f.hom (show Γ(M.restrict W.ι, V) from m))
    (E.hom.mapPresheaf.naturality (homOfLE i).op)
  simp only [Scheme.Modules.mapPresheaf_app, AddMonoidHom.coe_comp,
    Function.comp_apply] at hE
  exact hE.symm

theorem map_coord {V V' : W.toScheme.Opens} (i : V' ≤ V) (m : Γ(M, W.ι ''ᵁ V)) :
    (X.presheaf.map (homOfLE (W.ι.image_mono i)).op).hom (coord M W E V m)
      = coord M W E V' ((M.presheaf.map (homOfLE (W.ι.image_mono i)).op).hom m) := by
  rw [coord_apply, coord_apply, ← map_trivApp M W E i]
  have hA := congrArg (fun f => f.hom (trivApp M W E V m)) (W.ι.appIso_inv_naturality (homOfLE i).op)
  simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply] at hA
  rw [hA]
  rfl

theorem coord_smul (V : W.toScheme.Opens) (a : Γ(X, W.ι ''ᵁ V)) (m : Γ(M, W.ι ''ᵁ V)) :
    coord M W E V (a • m) = a * coord M W E V m := by

  set β : Γ(W.toScheme, V) := (W.ι.appIso V).hom.hom a with hβ
  have hαβ : (W.ι.appIso V).inv.hom β = a := by
    rw [hβ, ← CommRingCat.comp_apply, Iso.hom_inv_id]; rfl

  have hlin : trivApp M W E V (a • m) = β * trivApp M W E V m := by
    have := Scheme.Modules.Hom.app_smul E.hom (U := V) β (show Γ(M.restrict W.ι, V) from m)

    rw [trivApp_apply, trivApp_apply]
    rw [← hαβ]
    exact this
  rw [coord_apply, coord_apply, hlin, map_mul, hαβ]

end Coord

section InW

variable (W : X.Opens)

abbrev inW (U : X.Opens) : X.Opens := W.ι ''ᵁ (W.ι ⁻¹ᵁ U)

theorem inW_le (U : X.Opens) : inW W U ≤ U := W.ι.image_preimage_le U

theorem inW_eq (U : X.Opens) : inW W U = W ⊓ U := by
  rw [inW, Scheme.Hom.image_preimage_eq_opensRange_inf, Scheme.Opens.opensRange_ι]

theorem mem_inW {U : X.Opens} {x : X} (hxW : x ∈ W) (hxU : x ∈ U) : x ∈ inW W U := by
  rw [inW_eq]; exact ⟨hxW, hxU⟩

theorem preimage_mono_of_le {U U' : X.Opens} (h : U' ≤ U) : W.ι ⁻¹ᵁ U' ≤ W.ι ⁻¹ᵁ U :=
  W.ι.preimage_mono h

end InW

section Generic

variable [IsIntegral X]

theorem genericPoint_mem (U : X.Opens) [h : Nonempty U] : genericPoint X ∈ U :=
  ((genericPoint_spec X).mem_open_set_iff U.isOpen).mpr (by simpa using h)

theorem genericPoint_mem_of_mem {U : X.Opens} {x : X} (hx : x ∈ U) : genericPoint X ∈ U :=
  haveI : Nonempty U := ⟨⟨x, hx⟩⟩
  genericPoint_mem U

theorem eq_zero_of_res_eq_zero {U V : X.Opens} (i : V ≤ U) (hV : genericPoint X ∈ V) (f : Γ(X, U))
    (h : (X.presheaf.map (homOfLE i).op).hom f = 0) : f = 0 := by
  apply germ_injective_of_isIntegral (X := X) (U := U) (genericPoint X) (i hV)
  rw [map_zero, ← TopCat.Presheaf.germ_res_apply X.presheaf (homOfLE i) (genericPoint X) hV f]

  change (X.presheaf.germ V (genericPoint X) hV).hom ((X.presheaf.map (homOfLE i).op).hom f) = 0
  rw [h, map_zero]

end Generic

section Pres

variable [IsIntegral X] (W₀ : X.Opens) (hξ : genericPoint X ∈ W₀)
  (E₀ : (M.restrict W₀.ι) ≅ (SheafOfModules.unit W₀.toScheme.ringCatSheaf : W₀.toScheme.Modules))

noncomputable abbrev resIn (U : X.Opens) : Γ(M, U) →+ Γ(M, inW W₀ U) :=
  (M.presheaf.map (homOfLE (inW_le W₀ U)).op).hom

noncomputable def pres (U : X.Opens) : Γ(M, U) →+ (X.functionField : Type u) := by
  classical
  exact if hU : genericPoint X ∈ U then
    (X.presheaf.germ (inW W₀ U) (genericPoint X) (mem_inW W₀ hξ hU)).hom.toAddMonoidHom.comp
      ((coord M W₀ E₀ (W₀.ι ⁻¹ᵁ U)).comp (resIn M W₀ U))
  else 0

theorem pres_apply {U : X.Opens} (hU : genericPoint X ∈ U) (m : Γ(M, U)) :
    pres M W₀ hξ E₀ U m = (X.presheaf.germ (inW W₀ U) (genericPoint X) (mem_inW W₀ hξ hU)).hom
      (coord M W₀ E₀ (W₀.ι ⁻¹ᵁ U) (resIn M W₀ U m)) := by
  classical
  simp only [pres, dif_pos hU]
  rfl

theorem pres_natural (U V : X.Opens) (h : V ≤ U) (hV : Nonempty V) (m : Γ(M, U)) :
    pres M W₀ hξ E₀ V (M.presheaf.map (homOfLE h).op m) = pres M W₀ hξ E₀ U m := by
  have hVξ : genericPoint X ∈ V := genericPoint_mem V
  have hUξ : genericPoint X ∈ U := h hVξ
  rw [pres_apply M W₀ hξ E₀ hVξ, pres_apply M W₀ hξ E₀ hUξ]

  have i : W₀.ι ⁻¹ᵁ V ≤ W₀.ι ⁻¹ᵁ U := preimage_mono_of_le W₀ h
  have hres : resIn M W₀ V ((M.presheaf.map (homOfLE h).op) m)
      = (M.presheaf.map (homOfLE (W₀.ι.image_mono i)).op).hom (resIn M W₀ U m) := by
    change ((M.presheaf.map (homOfLE h).op) ≫ M.presheaf.map (homOfLE (inW_le W₀ V)).op).hom m
      = (M.presheaf.map (homOfLE (inW_le W₀ U)).op ≫ M.presheaf.map (homOfLE (W₀.ι.image_mono i)).op).hom m
    rw [← Functor.map_comp, ← Functor.map_comp]
    rfl
  rw [hres, ← map_coord M W₀ E₀ i]
  exact TopCat.Presheaf.germ_res_apply X.presheaf (homOfLE (W₀.ι.image_mono i)) (genericPoint X)
    (mem_inW W₀ hξ hVξ) _

theorem pres_smul (U : X.Opens) [Nonempty U] (a : Γ(X, U)) (m : Γ(M, U)) :
    pres M W₀ hξ E₀ U (a • m) = algebraMap Γ(X, U) X.functionField a * pres M W₀ hξ E₀ U m := by
  have hUξ : genericPoint X ∈ U := genericPoint_mem U
  rw [pres_apply M W₀ hξ E₀ hUξ, pres_apply M W₀ hξ E₀ hUξ]
  have hres : resIn M W₀ U (a • m) = (X.presheaf.map (homOfLE (inW_le W₀ U)).op).hom a • resIn M W₀ U m :=
    Scheme.Modules.map_smul M (homOfLE (inW_le W₀ U)) a m
  rw [hres, coord_smul, map_mul]
  congr 1

  exact TopCat.Presheaf.germ_res_apply X.presheaf (homOfLE (inW_le W₀ U)) (genericPoint X)
    (mem_inW W₀ hξ hUξ) a

end Pres

section Inj

variable [IsIntegral X] (W₀ : X.Opens) (hξ : genericPoint X ∈ W₀)

noncomputable def restrictIsoOfPullbackIso (W : X.Opens)
    (e : (Scheme.Modules.pullback W.ι).obj M ≅ SheafOfModules.unit W.toScheme.ringCatSheaf) :
    (M.restrict W.ι) ≅ (SheafOfModules.unit W.toScheme.ringCatSheaf : W.toScheme.Modules) :=
  (Scheme.Modules.restrictFunctorIsoPullback W.ι).app M ≪≫ e

include hξ in

theorem resIn_eq_zero_of_resIn_eq_zero (W : X.Opens)
    (E : (M.restrict W.ι) ≅ (SheafOfModules.unit W.toScheme.ringCatSheaf : W.toScheme.Modules))
    (U : X.Opens) (m : Γ(M, U)) {x : X} (hxW : x ∈ W) (hxU : x ∈ U)
    (h0 : resIn M W₀ U m = 0) : resIn M W U m = 0 := by

  have i : W.ι ⁻¹ᵁ (inW W₀ U) ≤ W.ι ⁻¹ᵁ U := preimage_mono_of_le W (inW_le W₀ U)
  have hξ'' : genericPoint X ∈ inW W (inW W₀ U) :=
    mem_inW W (genericPoint_mem_of_mem hxW) (mem_inW W₀ hξ (genericPoint_mem_of_mem hxU))
  have hres : (M.presheaf.map (homOfLE (W.ι.image_mono i)).op).hom (resIn M W U m)
      = (M.presheaf.map (homOfLE (inW_le W (inW W₀ U))).op).hom (resIn M W₀ U m) := by
    change (M.presheaf.map (homOfLE (inW_le W U)).op ≫ M.presheaf.map (homOfLE (W.ι.image_mono i)).op).hom m
      = (M.presheaf.map (homOfLE (inW_le W₀ U)).op ≫ M.presheaf.map (homOfLE (inW_le W (inW W₀ U))).op).hom m
    rw [← Functor.map_comp, ← Functor.map_comp]
    rfl
  have hf : (X.presheaf.map (homOfLE (W.ι.image_mono i)).op).hom (coord M W E (W.ι ⁻¹ᵁ U) (resIn M W U m)) = 0 := by
    rw [map_coord M W E i, hres, h0, map_zero, map_zero]
  have hf0 : coord M W E (W.ι ⁻¹ᵁ U) (resIn M W U m) = 0 :=
    eq_zero_of_res_eq_zero (W.ι.image_mono i) hξ'' _ hf
  apply coord_injective M W E (W.ι ⁻¹ᵁ U)
  rw [hf0, map_zero]

include hξ in

theorem eq_zero_of_resIn_eq_zero (hM : Scheme.Modules.IsInvertible M) (U : X.Opens) (m : Γ(M, U))
    (h0 : resIn M W₀ U m = 0) : m = 0 := by
  choose W hxW e using fun x : X => hM.1 x
  let E := fun x : X => restrictIsoOfPullbackIso M (W x) (e x).some
  let F : TopCat.Sheaf Ab X := ⟨M.presheaf, Scheme.Modules.isSheaf M⟩
  have hcover : U ≤ ⨆ x : U, inW (W x.1) U := fun y hy =>
    Opens.mem_iSup.mpr ⟨⟨y, hy⟩, mem_inW (W y) (hxW y) hy⟩
  refine TopCat.Sheaf.eq_of_locally_eq' F (fun x : U => inW (W x.1) U) U (fun x => homOfLE (inW_le (W x.1) U))
    hcover m 0 fun x => ?_
  rw [map_zero]
  exact resIn_eq_zero_of_resIn_eq_zero M W₀ hξ (W x.1) (E x.1) U m (hxW x.1) x.2 h0

end Inj

theorem main [IsIntegral X] (hM : Scheme.Modules.IsInvertible M) :
    ∃ φ : ∀ U : X.Opens, Γ(M, U) →+ (X.functionField : Type u),
      (∀ (U V : X.Opens) (h : V ≤ U), Nonempty V →
          ∀ m : Γ(M, U), φ V (M.presheaf.map (homOfLE h).op m) = φ U m) ∧
      (∀ (U : X.Opens) [Nonempty U] (a : Γ(X, U)) (m : Γ(M, U)),
          φ U (a • m) = algebraMap Γ(X, U) X.functionField a * φ U m) ∧
      (∀ U : X.Opens, Nonempty U → Function.Injective (φ U)) := by
  obtain ⟨W₀, hξ, ⟨e₀⟩⟩ := hM.1 (genericPoint X)
  let E₀ := restrictIsoOfPullbackIso M W₀ e₀
  refine ⟨pres M W₀ hξ E₀, fun U V h hV m => pres_natural M W₀ hξ E₀ U V h hV m,
    fun U _ a m => pres_smul M W₀ hξ E₀ U a m, fun U hU => ?_⟩
  rw [injective_iff_map_eq_zero]
  intro m hm
  haveI := hU
  have hUξ : genericPoint X ∈ U := genericPoint_mem U
  rw [pres_apply M W₀ hξ E₀ hUξ] at hm
  have h1 : coord M W₀ E₀ (W₀.ι ⁻¹ᵁ U) (resIn M W₀ U m) = 0 := by
    apply germ_injective_of_isIntegral (X := X) (genericPoint X) (mem_inW W₀ hξ hUξ)
    rw [map_zero]
    exact hm
  have h2 : resIn M W₀ U m = 0 := by
    apply coord_injective M W₀ E₀ (W₀.ι ⁻¹ᵁ U)
    rw [h1, map_zero]
  exact eq_zero_of_resIn_eq_zero M W₀ hξ hM U m h2

end P2mKPresSol

theorem solution
    {X : Scheme.{u}} [IsIntegral X] (M : X.Modules) (hM : Scheme.Modules.IsInvertible M) :
    ∃ φ : ∀ U : X.Opens, Γ(M, U) →+ (X.functionField : Type u),
      (∀ (U V : X.Opens) (h : V ≤ U), Nonempty V →
          ∀ m : Γ(M, U), φ V (M.presheaf.map (homOfLE h).op m) = φ U m) ∧
      (∀ (U : X.Opens) [Nonempty U] (a : Γ(X, U)) (m : Γ(M, U)),
          φ U (a • m) = algebraMap Γ(X, U) X.functionField a * φ U m) ∧
      (∀ U : X.Opens, Nonempty U → Function.Injective (φ U)) :=
  P2mKPresSol.main M hM
