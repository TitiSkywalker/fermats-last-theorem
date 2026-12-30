module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Sheaf
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.HomotopyCategory.HomComplexCohomology
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Quotient
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.Sites.ElladicCohomology
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Reduce
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.BitVec
import Mathlib.Data.FP.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.Lean.Thunk
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.SetTheory.Descriptive.Tree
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_GroupCohomology_ContinuousH1
public import Definitions.Def_GroupCohomology_LocalBridge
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
import Lean.Elab.Tactic.Do.LetElim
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
import Lean.Util.Profiler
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
namespace P2MW.S_groupCohomology_isLocalBridge2_injective

set_option autoImplicit false
open CategoryTheory groupCohomology

namespace LB1EX

variable {k : Type} [CommRing k] {H : Type} [Group H] {D : Type} [Group D] (π : H →* D)
  {R P B : Rep.{0} k D} (f : R ⟶ P) (g : P ⟶ B)
  {X : Rep.{0} k D} {A : Rep.{0} k H} (ι : X →+ A)
  {p : ℕ} {M : Rep.{0} (ZMod p) H} (κ : B →+ M →+ A)

def homAdd {V W : Rep.{0} k D} (χ : V ⟶ W) : V →+ W := χ.hom.toLinearMap.toAddMonoidHom

lemma homAdd_apply {V W : Rep.{0} k D} (χ : V ⟶ W) (v : V) : homAdd χ v = χ.hom v := rfl

def ev (ψ : (ihom (Rep.res π P)).obj A) : P →+ A := LinearMap.toAddMonoidHom (show P →ₗ[k] A from ψ)

lemma ev_add (ψ ψ' : (ihom (Rep.res π P)).obj A) (x : P) : ev π (ψ + ψ') x = ev π ψ x + ev π ψ' x := rfl
lemma ev_sub (ψ ψ' : (ihom (Rep.res π P)).obj A) (x : P) : ev π (ψ - ψ') x = ev π ψ x - ev π ψ' x := rfl

noncomputable def cob (ψ : (ihom (Rep.res π P)).obj A) (h : H) : P →+ A := ev π ((d₀₁ ((ihom (Rep.res π P)).obj A)).hom ψ h)

lemma cob_apply (ψ : (ihom (Rep.res π P)).obj A) (h : H) (x : P) :
    cob π ψ h x = A.ρ h (ev π ψ (P.ρ (π h⁻¹) x)) - ev π ψ x := by
  change ev π (((ihom (Rep.res π P)).obj A).ρ h ψ - ψ) x = _
  rw [ev_sub]
  congr 1

lemma ρ_ρ_inv {V : Rep.{0} k D} (d : D) (v : V) : V.ρ d (V.ρ d⁻¹ v) = v := by
  rw [← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one, Module.End.one_apply]

lemma ρ_one_apply {V : Rep.{0} k D} (v : V) : V.ρ 1 v = v := by
  rw [map_one, Module.End.one_apply]

section hyps

variable (hfg : Function.Exact f.hom g.hom) (hg : Function.Surjective g.hom)
  (hιeq : ∀ (h : H) (x : X), ι (X.ρ (π h) x) = A.ρ h (ι x))
  (hκeq : ∀ (h : H) (b : B) (m : M), κ (B.ρ (π h) b) (M.ρ h m) = A.ρ h (κ b m))
  (hκ : ∀ c : B →+ A, ∃! m : M, ∀ b, κ b m = c b)

include hκ in

lemma κ_inj {m m' : M} (h : ∀ b, κ b m = κ b m') : m = m' :=
  (hκ (κ.flip m')).unique h (fun _ => rfl)

include hfg hg hκ in

lemma exists_forall_κ_eq (c : P →+ A) (hc : ∀ x : R, c (f.hom x) = 0) : ∃ m : M, ∀ x : P, κ (g.hom x) m = c x := by
  classical

  have hker : ∀ y y' : P, g.hom y = g.hom y' → c y = c y' := by
    intro y y' hyy'
    have h0 : g.hom (y - y') = 0 := by rw [map_sub, hyy', sub_self]
    obtain ⟨x, hx⟩ := (hfg _).1 h0
    have := hc x
    rw [hx, map_sub, sub_eq_zero] at this
    exact this
  let s : B → P := Function.surjInv hg
  have hs : ∀ b, g.hom (s b) = b := Function.surjInv_eq hg
  let cB : B →+ A :=
    { toFun := fun b => c (s b)
      map_zero' := by rw [hker (s 0) 0 (by rw [hs, map_zero]), map_zero]
      map_add' := fun b b' => by rw [← map_add, hker (s (b + b')) (s b + s b') (by rw [hs, map_add, hs, hs])] }
  obtain ⟨m, hm, -⟩ := hκ cB
  exact ⟨m, fun x => by rw [hm]; exact hker _ _ (hs _)⟩

include hκeq in

lemma κ_ρ (h : H) (b : B) (m : M) : κ b (M.ρ h m) = A.ρ h (κ (B.ρ (π h⁻¹) b) m) := by
  rw [← hκeq, map_inv, ρ_ρ_inv]

lemma ev_ext {s t : (ihom (Rep.res π P)).obj A} (hst : ∀ x : P, ev π s x = ev π t x) : s = t := LinearMap.ext hst

lemma ev_ρ (h : H) (t : (ihom (Rep.res π P)).obj A) (x : P) :
    ev π (((ihom (Rep.res π P)).obj A).ρ h t) x = A.ρ h (ev π t (P.ρ (π h⁻¹) x)) := rfl

def evD {V W : Rep.{0} k D} (t : (ihom V).obj W) : V →+ W := LinearMap.toAddMonoidHom (show V →ₗ[k] W from t)

lemma evD_add {V W : Rep.{0} k D} (s t : (ihom V).obj W) (x : V) : evD (s + t) x = evD s x + evD t x := rfl
lemma evD_sub {V W : Rep.{0} k D} (s t : (ihom V).obj W) (x : V) : evD (s - t) x = evD s x - evD t x := rfl
lemma evD_zero {V W : Rep.{0} k D} (x : V) : evD (0 : (ihom V).obj W) x = 0 := rfl
lemma evD_ρ {V W : Rep.{0} k D} (d : D) (t : (ihom V).obj W) (x : V) :
    evD (((ihom V).obj W).ρ d t) x = W.ρ d (evD t (V.ρ d⁻¹ x)) := rfl

lemma cocycle_evD (a : D → (ihom R).obj X) (ha : a ∈ cocycles₁ ((ihom R).obj X)) (d₁ d₂ : D) (x : R) :
    X.ρ d₁ (evD (a d₂) (R.ρ d₁⁻¹ x)) - evD (a (d₁ * d₂)) x + evD (a d₁) x = 0 := by
  have h := (mem_cocycles₁_iff a).1 ha d₁ d₂
  have := congrArg (fun t => evD t x) h
  simp only [evD_add, evD_ρ] at this
  rw [this]
  abel

noncomputable def cob₂ (Φ : H → (ihom (Rep.res π P)).obj A) (g₁ g₂ : H) : P →+ A := ev π ((d₁₂ ((ihom (Rep.res π P)).obj A)).hom Φ (g₁, g₂))

lemma cob₂_apply (Φ : H → (ihom (Rep.res π P)).obj A) (g₁ g₂ : H) (x : P) :
    cob₂ π Φ g₁ g₂ x = A.ρ g₁ (ev π (Φ g₂) (P.ρ (π g₁⁻¹) x)) - ev π (Φ (g₁ * g₂)) x + ev π (Φ g₁) x := by
  change ev π (((ihom (Rep.res π P)).obj A).ρ g₁ (Φ g₂) - Φ (g₁ * g₂) + Φ g₁) x = _
  rfl

lemma cob₂_sub (Φ Φ' : H → (ihom (Rep.res π P)).obj A) (g₁ g₂ : H) (x : P) :
    cob₂ π (Φ - Φ') g₁ g₂ x = cob₂ π Φ g₁ g₂ x - cob₂ π Φ' g₁ g₂ x := by
  simp only [cob₂, map_sub, Pi.sub_apply, ev_sub]

include hιeq in

lemma cob₂_apply_f (a : D → (ihom R).obj X) (ha : a ∈ cocycles₁ ((ihom R).obj X)) (ψ : D → (ihom (Rep.res π P)).obj A)
    (hψ : ∀ (d : D) (x : R), ev π (ψ d) (f.hom x) = ι (evD (a d) x)) (g₁ g₂ : H) (x : R) :
    cob₂ π (ψ ∘ π) g₁ g₂ (f.hom x) = 0 := by
  simp only [cob₂_apply, Function.comp_apply]
  rw [← Rep.hom_comm_apply f, hψ, hψ, hψ, ← hιeq, ← map_sub ι, ← map_add ι, map_mul, map_inv, cocycle_evD a ha, map_zero]

noncomputable def mOf₂ (Φ : H → (ihom (Rep.res π P)).obj A) (gg : H × H) : M := by
  classical
  exact if hex : ∃ m : M, ∀ x : P, κ (g.hom x) m = cob₂ π Φ gg.1 gg.2 x then hex.choose else 0

include hfg hg hκ hιeq in
lemma κ_mOf₂ (a : D → (ihom R).obj X) (ha : a ∈ cocycles₁ ((ihom R).obj X)) (ψ : D → (ihom (Rep.res π P)).obj A)
    (hψ : ∀ (d : D) (x : R), ev π (ψ d) (f.hom x) = ι (evD (a d) x)) (g₁ g₂ : H) (x : P) :
    κ (g.hom x) (mOf₂ π g κ (ψ ∘ π) (g₁, g₂)) = cob₂ π (ψ ∘ π) g₁ g₂ x := by
  classical
  have hex : ∃ m : M, ∀ x : P, κ (g.hom x) m = cob₂ π (ψ ∘ π) g₁ g₂ x :=
    exists_forall_κ_eq f g κ hfg hg hκ (cob₂ π (ψ ∘ π) g₁ g₂) (cob₂_apply_f π f ι hιeq a ha ψ hψ g₁ g₂)
  simp only [mOf₂, dif_pos hex]
  exact hex.choose_spec x

include hg hκ hκeq in

lemma mem_cocycles₂_of_forall_κ (Φ : H → (ihom (Rep.res π P)).obj A) (m : H × H → M)
    (hm : ∀ (g₁ g₂ : H) (x : P), κ (g.hom x) (m (g₁, g₂)) = cob₂ π Φ g₁ g₂ x) : m ∈ cocycles₂ M := by
  rw [mem_cocycles₂_iff]
  intro g₁ g₂ g₃
  apply κ_inj κ hκ
  intro b
  obtain ⟨x, rfl⟩ := hg b
  have hΦ := (mem_cocycles₂_iff _).1 (d₁₂_apply_mem_cocycles₂ (A := (ihom (Rep.res π P)).obj A) Φ) g₁ g₂ g₃
  have hΦx := congrArg (fun t => ev π t x) hΦ
  simp only [ev_add, ev_ρ] at hΦx
  rw [map_add, map_add, hm, hm, hm, κ_ρ π κ hκeq, ← Rep.hom_comm_apply g, hm]
  exact hΦx

include hg hκ in

lemma isLevelConstant₂_of_forall_κ (r : H →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    (hπlev : ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧ ∀ s : H, r s ∈ F.fixingSubgroup → π s = 1)
    (ψ : D → (ihom (Rep.res π P)).obj A)
    (hψlev : ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s : H, r s ∈ F.fixingSubgroup → ∀ (d : D) (x : P), A.ρ s (ev π (ψ d) x) = ev π (ψ d) x)
    (m : H × H → M) (hm : ∀ (g₁ g₂ : H) (x : P), κ (g.hom x) (m (g₁, g₂)) = cob₂ π (ψ ∘ π) g₁ g₂ x) :
    IsLevelConstant₂ r m := by
  obtain ⟨F₁, hF₁, h₁⟩ := hπlev
  obtain ⟨F₂, hF₂, h₂⟩ := hψlev
  haveI := hF₁
  haveI := hF₂
  refine ⟨F₁ ⊔ F₂, inferInstance, fun g₁ g₂ s s' hs hs' => ?_⟩
  have hs₁ : π s = 1 := h₁ s (IntermediateField.fixingSubgroup_antitone le_sup_left hs)
  have hs'₁ : π s' = 1 := h₁ s' (IntermediateField.fixingSubgroup_antitone le_sup_left hs')
  have hs₂ := h₂ s (IntermediateField.fixingSubgroup_antitone le_sup_right hs)
  apply κ_inj κ hκ
  intro b
  obtain ⟨x, rfl⟩ := hg b
  rw [hm, hm, cob₂_apply, cob₂_apply]
  simp only [Function.comp_apply, map_mul π, map_inv π, hs₁, hs'₁, mul_one, inv_one, one_mul, map_mul (A.ρ),
    Module.End.mul_apply, hs₂]

lemma isLevelConstant₁_comp_π (r : H →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    (hπlev : ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧ ∀ s : H, r s ∈ F.fixingSubgroup → π s = 1)
    {Y : Type} (e : D → Y) : IsLevelConstant₁ r (e ∘ π) := by
  obtain ⟨F, hF, h⟩ := hπlev
  exact ⟨F, hF, fun g s hs => by simp only [Function.comp_apply, map_mul, h s hs, mul_one]⟩

include hκeq in
lemma κ_g_ρ (u : H) (m : M) (x : P) : κ (g.hom x) (M.ρ u m) = A.ρ u (κ (g.hom (P.ρ (π u⁻¹) x)) m) := by
  rw [κ_ρ π κ hκeq, Rep.hom_comm_apply g]

lemma evD_ext {V W : Rep.{0} k D} {s t : (ihom V).obj W} (hst : ∀ x : V, evD s x = evD t x) : s = t := LinearMap.ext hst

include hκeq in

lemma cob₂_θ (e₀ : H → M) (θ : H → (ihom (Rep.res π P)).obj A) (hθ : ∀ (h : H) (x : P), ev π (θ h) x = κ (g.hom x) (e₀ h))
    (g₁ g₂ : H) (x : P) : cob₂ π θ g₁ g₂ x = κ (g.hom x) ((d₁₂ M).hom e₀ (g₁, g₂)) := by
  rw [cob₂_apply, hθ, hθ, hθ, d₁₂_hom_apply, map_add, map_sub, κ_g_ρ π g κ hκeq]

lemma sub_mem_cocycles₁ (Φ θ : H → (ihom (Rep.res π P)).obj A) (h : ∀ (g₁ g₂ : H) (x : P), cob₂ π Φ g₁ g₂ x = cob₂ π θ g₁ g₂ x) :
    Φ - θ ∈ cocycles₁ ((ihom (Rep.res π P)).obj A) := by
  rw [cocycles₁, LinearMap.mem_ker]
  funext gg
  obtain ⟨g₁, g₂⟩ := gg
  apply ev_ext π
  intro x
  change cob₂ π (Φ - θ) g₁ g₂ x = ev π (0 : (ihom (Rep.res π P)).obj A) x
  rw [cob₂_sub, h, sub_self]
  rfl

omit [CommRing k] in
lemma IsLevelConstant₁.sub' {Y : Type} [AddGroup Y] (r : H →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) {u v : H → Y}
    (hu : IsLevelConstant₁ r u) (hv : IsLevelConstant₁ r v) : IsLevelConstant₁ r (u - v) := by
  obtain ⟨F₁, hF₁, h₁⟩ := hu
  obtain ⟨F₂, hF₂, h₂⟩ := hv
  haveI := hF₁
  haveI := hF₂
  refine ⟨F₁ ⊔ F₂, inferInstance, fun h s hs => ?_⟩
  rw [Pi.sub_apply, Pi.sub_apply, h₁ h s (IntermediateField.fixingSubgroup_antitone le_sup_left hs),
    h₂ h s (IntermediateField.fixingSubgroup_antitone le_sup_right hs)]

end hyps

def toIntLinearMapOfModules {V W : Type} [AddCommGroup V] [AddCommGroup W] (instV : Module ℤ V) (instW : Module ℤ W)
    (u : V →+ W) : @LinearMap ℤ ℤ _ _ (RingHom.id ℤ) V W _ _ instV instW :=
  @LinearMap.mk ℤ ℤ _ _ (RingHom.id ℤ) V W _ _ instV instW ⟨u, u.map_add⟩ (fun c m => by
    letI := instV
    letI := instW
    exact map_intCast_smul u ℤ ℤ c m)

section desc

variable (W : Rep.{0} k D) {N : Type} [AddCommGroup N]

end desc

end LB1EX

open LB1EX in

theorem solution
    {H : Type} [Group H] (r : H →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    {D : Type} [Group D] (π : H →* D) (hπ : Function.Surjective π)
    (hπlev : ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧ ∀ s : H, r s ∈ F.fixingSubgroup → π s = 1)
    {R P B : Rep ℤ D} (f : R ⟶ P) (g : P ⟶ B) (hf : Function.Injective f.hom)
    (hfg : Function.Exact f.hom g.hom) (hg : Function.Surjective g.hom)
    {X : Rep ℤ D} {A : Rep ℤ H} (ι : X →+ A) (hι : Function.Injective ι)
    (hιeq : ∀ (h : H) (x : X), ι (X.ρ (π h) x) = A.ρ h (ι x))
    (hιfix : ∀ a : A, (∀ s : H, π s = 1 → A.ρ s a = a) → ∃ x : X, ι x = a)
    {p : ℕ} {M : Rep (ZMod p) H} (κ : B →+ M →+ A)
    (hκeq : ∀ (h : H) (b : B) (m : M), κ (B.ρ (π h) b) (M.ρ h m) = A.ρ h (κ b m))
    (hκ : ∀ c : B →+ A, ∃! m : M, ∀ b, κ b m = c b)
    (hdiv : ∀ φ : R →+ X, ∃ ψ : (ihom (Rep.res π P)).obj A,
      (∀ x : R, LinearMap.toAddMonoidHom ψ (f.hom x) = ι (φ x)) ∧
      ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
        ∀ s : H, r s ∈ F.fixingSubgroup → ∀ x : P, A.ρ s (LinearMap.toAddMonoidHom ψ x) = LinearMap.toAddMonoidHom ψ x)
    (h90 : ∀ u : cocycles₁ ((ihom (Rep.res π P)).obj A), IsLevelConstant₁ r (u : H → (ihom (Rep.res π P)).obj A) →
      ∃ χ : (ihom (Rep.res π P)).obj A,
        (∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
          ∀ s : H, r s ∈ F.fixingSubgroup → ∀ x : P, A.ρ s (LinearMap.toAddMonoidHom χ x) = LinearMap.toAddMonoidHom χ x) ∧
        (d₀₁ ((ihom (Rep.res π P)).obj A)).hom χ = (u : H → (ihom (Rep.res π P)).obj A))
    {Λ : H1 ((ihom R).obj X) →+ continuousH2 r M} (hΛ : IsLocalBridge₂ r π f g ι κ Λ) :
    Function.Injective Λ := by
  classical
  have _ := hι
  have _ := hf

  haveI : Finite D := by
    obtain ⟨F₀, hF₀, hπ₀⟩ := hπlev
    haveI := hF₀
    let Φ : H → (F₀ →ₐ[ℚ] AlgebraicClosure ℚ) := fun h => ((r h : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
      AlgebraicClosure ℚ →ₐ[ℚ] AlgebraicClosure ℚ).comp F₀.val
    have hΦ : ∀ h h' : H, Φ h = Φ h' → π h = π h' := by
      intro h h' hh
      have hmem : r (h⁻¹ * h') ∈ F₀.fixingSubgroup := by
        rw [IntermediateField.mem_fixingSubgroup_iff]
        intro x hx
        have := congrArg (fun ψ : F₀ →ₐ[ℚ] AlgebraicClosure ℚ => ψ ⟨x, hx⟩) hh
        simp only [Φ, AlgHom.coe_comp, Function.comp_apply] at this
        change (r h) x = (r h') x at this
        rw [map_mul, map_inv, AlgEquiv.mul_apply, ← this]
        exact (r h).symm_apply_apply x
      have := hπ₀ _ hmem
      rwa [map_mul, map_inv, inv_mul_eq_one] at this
    choose σ hσ using hπ
    refine Finite.of_injective (fun d => Φ (σ d)) (fun d d' hdd => ?_)
    rw [← hσ d, ← hσ d', hΦ _ _ hdd]

  choose Ψ hΨ FΨ hFΨ using hdiv
  have hΨ' : ∀ (φ : R →+ X) (x : R), ev π (Ψ φ) (f.hom x) = ι (φ x) := hΨ
  rw [injective_iff_map_eq_zero]
  intro y hy
  induction y using H1_induction_on with
  | h a =>

  let ψ : D → (ihom (Rep.res π P)).obj A := fun d => Ψ (evD ((a : D → (ihom R).obj X) d))
  have hψ : ∀ (d : D) (x : R), ev π (ψ d) (f.hom x) = ι (evD ((a : D → (ihom R).obj X) d) x) := fun d x => hΨ' _ x
  have hψlev : ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s : H, r s ∈ F.fixingSubgroup → ∀ (d : D) (x : P), A.ρ s (ev π (ψ d) x) = ev π (ψ d) x := by
    haveI : ∀ d : D, FiniteDimensional ℚ (FΨ (evD ((a : D → (ihom R).obj X) d))) := fun d => (hFΨ _).1
    refine ⟨⨆ d, FΨ (evD ((a : D → (ihom R).obj X) d)), inferInstance, fun s hs d x => (hFΨ (evD ((a : D → (ihom R).obj X) d))).2 s ?_ x⟩
    exact IntermediateField.fixingSubgroup_antitone (le_iSup (fun d => FΨ (evD ((a : D → (ihom R).obj X) d))) d) hs
  have hm := κ_mOf₂ π f g ι κ hfg hg hιeq hκ a a.2 ψ hψ
  have hmem : mOf₂ π g κ (ψ ∘ π) ∈ levelCocycles₂ r M :=
    ⟨mem_cocycles₂_of_forall_κ π g κ hg hκeq hκ _ _ hm, isLevelConstant₂_of_forall_κ π g κ hg hκ r hπlev ψ hψlev _ hm⟩

  have h0 : continuousH2π r M ⟨_, hmem⟩ = 0 := (hΛ a ψ hψ hψlev _ hm hmem).symm.trans hy
  obtain ⟨e₀, he₀lev, he₀⟩ := (mem_levelCoboundaries₂_iff r M _).1 ((continuousH2π_eq_zero_iff r M _).1 h0)

  let θ : H → (ihom (Rep.res π P)).obj A := fun h => toIntLinearMapOfModules _ _ ((κ.flip (e₀ h)).comp (homAdd g))
  have hθ : ∀ (h : H) (x : P), ev π (θ h) x = κ (g.hom x) (e₀ h) := fun h x => rfl
  have hu : ψ ∘ π - θ ∈ cocycles₁ ((ihom (Rep.res π P)).obj A) :=
    sub_mem_cocycles₁ π (ψ ∘ π) θ (fun g₁ g₂ x => by
      rw [cob₂_θ π g κ hκeq e₀ θ hθ, he₀, hm])
  have hulev : IsLevelConstant₁ r (ψ ∘ π - θ) :=
    IsLevelConstant₁.sub' r (isLevelConstant₁_comp_π π r hπlev ψ) (he₀lev.comp (fun m : M => (toIntLinearMapOfModules _ _ ((κ.flip m).comp (homAdd g)) : (ihom (Rep.res π P)).obj A)))
  obtain ⟨χ, -, hdχ⟩ := h90 ⟨_, hu⟩ hulev

  have hgf : ∀ x : R, g.hom (f.hom x) = 0 := fun x => (hfg (f.hom x)).2 ⟨x, rfl⟩
  have star : ∀ (h : H) (x : R), ι (evD ((a : D → (ihom R).obj X) (π h)) x) =
      A.ρ h (ev π χ (f.hom (R.ρ (π h)⁻¹ x))) - ev π χ (f.hom x) := by
    intro h x
    have h1 := congrFun hdχ h
    have h2 := congrArg (fun tt => ev π tt (f.hom x)) h1
    simp only at h2
    change cob π χ h (f.hom x) = ev π (ψ (π h) - θ h) (f.hom x) at h2
    rw [ev_sub, hψ, hθ, hgf, map_zero, AddMonoidHom.zero_apply, sub_zero, cob_apply, ← Rep.hom_comm_apply f, map_inv] at h2
    exact h2.symm

  have hfix : ∀ (x : R) (s : H), π s = 1 → A.ρ s (ev π χ (f.hom x)) = ev π χ (f.hom x) := by
    intro x s hs
    have := star s x
    rw [hs, inv_one, ρ_one_apply, show (a : D → (ihom R).obj X) 1 = 0 from cocycles₁_map_one a, evD_zero, map_zero] at this
    exact (sub_eq_zero.1 this.symm)
  choose tf htf using fun x : R => hιfix (ev π χ (f.hom x)) (hfix x)
  have tf_add : ∀ x y, tf (x + y) = tf x + tf y := fun x y => hι (by
    rw [map_add, htf, htf, htf, ← homAdd_apply f, ← homAdd_apply f, ← homAdd_apply f, map_add (homAdd f), map_add (ev π χ)])
  let t : (ihom R).obj X := toIntLinearMapOfModules _ _ (AddMonoidHom.mk' tf tf_add)
  have ht : ∀ x : R, evD t x = tf x := fun x => rfl

  refine (H1π_eq_zero_iff a).2 ⟨t, funext fun d => ?_⟩
  obtain ⟨h, rfl⟩ := hπ d
  apply evD_ext
  intro x
  apply hι
  rw [d₀₁_hom_apply, evD_sub, evD_ρ, map_sub, hιeq, ht, ht, htf, htf, star]
