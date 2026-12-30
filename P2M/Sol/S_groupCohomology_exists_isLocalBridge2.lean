module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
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
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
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
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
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
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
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
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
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
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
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
namespace P2MW.S_groupCohomology_exists_isLocalBridge2

set_option autoImplicit false
open CategoryTheory groupCohomology

namespace LB1EX

variable {k : Type} [CommRing k] {H : Type} [Group H] {D : Type} [Group D] (π : H →* D)
  {R P B : Rep.{0} k D} (f : R ⟶ P) (g : P ⟶ B)
  {X : Rep.{0} k D} {A : Rep.{0} k H} (ι : X →+ A)
  {p : ℕ} {M : Rep.{0} (ZMod p) H} (κ : B →+ M →+ A)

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

noncomputable def nOf (ψ : (ihom (Rep.res π P)).obj A) (h : H) : M := by
  classical
  exact if hex : ∃ m : M, ∀ x : P, κ (g.hom x) m = cob π ψ h x then hex.choose else 0

lemma ev_ρ (h : H) (t : (ihom (Rep.res π P)).obj A) (x : P) :
    ev π (((ihom (Rep.res π P)).obj A).ρ h t) x = A.ρ h (ev π t (P.ρ (π h⁻¹) x)) := rfl

def evD {V W : Rep.{0} k D} (t : (ihom V).obj W) : V →+ W := LinearMap.toAddMonoidHom (show V →ₗ[k] W from t)

lemma evD_add {V W : Rep.{0} k D} (s t : (ihom V).obj W) (x : V) : evD (s + t) x = evD s x + evD t x := rfl
lemma evD_sub {V W : Rep.{0} k D} (s t : (ihom V).obj W) (x : V) : evD (s - t) x = evD s x - evD t x := rfl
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

lemma cob₂_add (Φ Φ' : H → (ihom (Rep.res π P)).obj A) (g₁ g₂ : H) (x : P) :
    cob₂ π (Φ + Φ') g₁ g₂ x = cob₂ π Φ g₁ g₂ x + cob₂ π Φ' g₁ g₂ x := by
  simp only [cob₂, map_add, Pi.add_apply, ev_add]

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

include hg hκ hκeq in

lemma sub_eq_d₁₂ (ψ ψ' : D → (ihom (Rep.res π P)).obj A) (m m' : H × H → M)
    (hm : ∀ (g₁ g₂ : H) (x : P), κ (g.hom x) (m (g₁, g₂)) = cob₂ π (ψ ∘ π) g₁ g₂ x)
    (hm' : ∀ (g₁ g₂ : H) (x : P), κ (g.hom x) (m' (g₁, g₂)) = cob₂ π (ψ' ∘ π) g₁ g₂ x)
    (e : D → M) (he : ∀ (d : D) (x : P), κ (g.hom x) (e d) = ev π (ψ d - ψ' d) x) :
    m - m' = (d₁₂ M).hom (e ∘ π) := by
  funext gg
  obtain ⟨g₁, g₂⟩ := gg
  apply κ_inj κ hκ
  intro b
  obtain ⟨x, rfl⟩ := hg b
  rw [Pi.sub_apply, map_sub, hm, hm', d₁₂_hom_apply, map_add, map_sub, κ_ρ π κ hκeq, ← Rep.hom_comm_apply g]
  simp only [Function.comp_apply, he, ev_sub, cob₂_apply, map_sub]
  abel

lemma isLevelConstant₁_comp_π (r : H →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    (hπlev : ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧ ∀ s : H, r s ∈ F.fixingSubgroup → π s = 1)
    (e : D → M) : IsLevelConstant₁ r (e ∘ π) := by
  obtain ⟨F, hF, h⟩ := hπlev
  exact ⟨F, hF, fun g s hs => by simp only [Function.comp_apply, map_mul, h s hs, mul_one]⟩

noncomputable def br (τ : (ihom (Rep.res π P)).obj A) (u : H) : P →+ A := ev π (((ihom (Rep.res π P)).obj A).ρ u τ)

lemma br_apply (τ : (ihom (Rep.res π P)).obj A) (u : H) (y : P) : br π τ u y = A.ρ u (ev π τ (P.ρ (π u⁻¹) y)) := rfl

lemma br_one (τ : (ihom (Rep.res π P)).obj A) (y : P) : br π τ 1 y = ev π τ y := by
  simp only [br_apply, inv_one, map_one, Module.End.one_apply]

lemma ev_ρ_eq_br (τ : (ihom (Rep.res π P)).obj A) (u : H) (y : P) : ev π (((ihom (Rep.res π P)).obj A).ρ u τ) y = br π τ u y := rfl

lemma ρ_ev_eq_br (τ : (ihom (Rep.res π P)).obj A) (u : H) (y : P) : A.ρ u (ev π τ (P.ρ (π u⁻¹) y)) = br π τ u y := rfl

lemma ρ_ev_ρ_sub (τ : (ihom (Rep.res π P)).obj A) (u s : H) (hs : ∀ y : P, A.ρ s (ev π τ y) = ev π τ y)
    (hsu : ∀ y : P, A.ρ (u⁻¹ * s * u) (ev π τ y) = ev π τ y) (x : P) :
    A.ρ s (ev π (((ihom (Rep.res π P)).obj A).ρ u τ - τ) x) = ev π (((ihom (Rep.res π P)).obj A).ρ u τ - τ) x := by
  rw [ev_sub, map_sub, hs, ev_ρ_eq_br, br_apply, ← Module.End.mul_apply, ← map_mul,
    show s * u = u * (u⁻¹ * s * u) by group, map_mul, Module.End.mul_apply, hsu]

lemma ρ_br (τ : (ihom (Rep.res π P)).obj A) (u v : H) (y : P) : A.ρ u (br π τ v (P.ρ (π u⁻¹) y)) = br π τ (u * v) y := by
  simp only [br_apply, mul_inv_rev, map_mul, Module.End.mul_apply]

include hκeq in
lemma κ_g_ρ (u : H) (m : M) (x : P) : κ (g.hom x) (M.ρ u m) = A.ρ u (κ (g.hom (P.ρ (π u⁻¹) x)) m) := by
  rw [κ_ρ π κ hκeq, Rep.hom_comm_apply g]

include hfg hg hκ in
lemma κ_nOf_of_cob_f (ψ : (ihom (Rep.res π P)).obj A) (h : H) (hc : ∀ x : R, cob π ψ h (f.hom x) = 0) (x : P) :
    κ (g.hom x) (nOf π g κ ψ h) = cob π ψ h x := by
  classical
  have hex : ∃ m : M, ∀ x : P, κ (g.hom x) m = cob π ψ h x := exists_forall_κ_eq f g κ hfg hg hκ (cob π ψ h) hc
  simp only [nOf, dif_pos hex]
  exact hex.choose_spec x

include hιeq in

lemma cob_apply_f_of_ker (t : (ihom R).obj X) (τ : (ihom (Rep.res π P)).obj A) (hτ : ∀ x : R, ev π τ (f.hom x) = ι (evD t x))
    (kk : H) (hkk : π kk = 1) (x : R) : cob π τ kk (f.hom x) = 0 := by
  rw [cob_apply, map_inv, hkk, inv_one, ρ_one_apply, hτ, ← hιeq, hkk, ρ_one_apply, sub_self]

include hfg hg hκ hιeq in

lemma κ_ε (t : (ihom R).obj X) (τ : (ihom (Rep.res π P)).obj A) (hτ : ∀ x : R, ev π τ (f.hom x) = ι (evD t x))
    (kk : H) (hkk : π kk = 1) (y : P) : κ (g.hom y) (nOf π g κ τ kk) = br π τ kk y - ev π τ y := by
  rw [κ_nOf_of_cob_f π f g κ hfg hg hκ τ kk (cob_apply_f_of_ker π f ι hιeq t τ hτ kk hkk), cob_apply, br_apply]

include hfg hg hκ hιeq hκeq in

lemma κ_e (t : (ihom R).obj X) (τ : (ihom (Rep.res π P)).obj A) (hτ : ∀ x : R, ev π τ (f.hom x) = ι (evD t x))
    (σ : D → H) (hσ : ∀ h : H, π (σ (π h)) = π h) (u : H) (x : P) :
    κ (g.hom x) (M.ρ u (nOf π g κ τ (u⁻¹ * σ (π u)))) = br π τ (σ (π u)) x - br π τ u x := by
  have hkk : π (u⁻¹ * σ (π u)) = 1 := by rw [map_mul, hσ, map_inv, inv_mul_cancel]
  rw [κ_g_ρ π g κ hκeq, κ_ε π f g ι κ hfg hg hιeq hκ t τ hτ _ hkk, map_sub, ρ_br, mul_inv_cancel_left, ← br_one π τ, ρ_br, mul_one]

include hfg hg hκ hιeq hκeq in

lemma eq_d₁₂_of_σ (t : (ihom R).obj X) (τ : (ihom (Rep.res π P)).obj A) (hτ : ∀ x : R, ev π τ (f.hom x) = ι (evD t x))
    (σ : D → H) (hσ : ∀ h : H, π (σ (π h)) = π h) (ψ : D → (ihom (Rep.res π P)).obj A)
    (hψ : ∀ h : H, ψ (π h) = ((ihom (Rep.res π P)).obj A).ρ (σ (π h)) τ - τ)
    (m : H × H → M) (hm : ∀ (g₁ g₂ : H) (x : P), κ (g.hom x) (m (g₁, g₂)) = cob₂ π (ψ ∘ π) g₁ g₂ x) :
    m = (d₁₂ M).hom (fun u => M.ρ u (nOf π g κ τ (u⁻¹ * σ (π u)))) := by
  funext gg
  obtain ⟨g₁, g₂⟩ := gg
  apply κ_inj κ hκ
  intro b
  obtain ⟨x, rfl⟩ := hg b
  rw [hm, d₁₂_hom_apply, map_add, map_sub, κ_g_ρ π g κ hκeq g₁, κ_e π f g ι κ hfg hg hιeq hκeq hκ t τ hτ σ hσ,
    κ_e π f g ι κ hfg hg hιeq hκeq hκ t τ hτ σ hσ, κ_e π f g ι κ hfg hg hιeq hκeq hκ t τ hτ σ hσ, map_sub, ρ_br, ρ_br, cob₂_apply]
  simp only [Function.comp_apply, hψ, ev_sub, map_sub, ev_ρ_eq_br, ρ_ev_eq_br, ρ_br]
  abel

include hg hκ in

lemma isLevelConstant₁_e (r : H →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    (hπlev : ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧ ∀ s : H, r s ∈ F.fixingSubgroup → π s = 1)
    (τ : (ihom (Rep.res π P)).obj A)
    (hτlev : ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s : H, r s ∈ F.fixingSubgroup → ∀ x : P, A.ρ s (ev π τ x) = ev π τ x)
    (σ : D → H)
    (hκe : ∀ (u : H) (x : P), κ (g.hom x) (M.ρ u (nOf π g κ τ (u⁻¹ * σ (π u)))) = br π τ (σ (π u)) x - br π τ u x) :
    IsLevelConstant₁ r (fun u => M.ρ u (nOf π g κ τ (u⁻¹ * σ (π u)))) := by
  obtain ⟨F₁, hF₁, h₁⟩ := hπlev
  obtain ⟨F₂, hF₂, h₂⟩ := hτlev
  haveI := hF₁
  haveI := hF₂
  refine ⟨F₁ ⊔ F₂, inferInstance, fun u s hs => ?_⟩
  have hs₁ : π s = 1 := h₁ s (IntermediateField.fixingSubgroup_antitone le_sup_left hs)
  have hs₂ := h₂ s (IntermediateField.fixingSubgroup_antitone le_sup_right hs)
  apply κ_inj κ hκ
  intro b
  obtain ⟨x, rfl⟩ := hg b
  rw [hκe, hκe, map_mul, hs₁, mul_one, ← ρ_br, br_apply π τ s, map_inv, hs₁, inv_one, ρ_one_apply, hs₂, ← br_apply]

end hyps

def modAdd {U V : ModuleCat.{0} k} (F : U ⟶ V) : U →+ V := F.hom.toAddMonoidHom

section desc

variable (W : Rep.{0} k D) {N : Type} [AddCommGroup N]

def bdry : AddSubgroup (cocycles₁ W) := (LinearMap.range (shortComplexH1 W).moduleCatToCycles).toAddSubgroup

noncomputable def descH1 (F : cocycles₁ W →+ N) (hF : ∀ y : W, F ⟨(d₀₁ W).hom y, d₀₁_apply_mem_cocycles₁ y⟩ = 0) : H1 W →+ N :=
  (QuotientAddGroup.lift (bdry W) F (by
      rintro _ ⟨y, rfl⟩
      exact hF y)).comp (modAdd (H1Iso W).hom)

lemma descH1_H1π (F : cocycles₁ W →+ N) (hF : ∀ y : W, F ⟨(d₀₁ W).hom y, d₀₁_apply_mem_cocycles₁ y⟩ = 0) (c : cocycles₁ W) :
    descH1 W F hF ((H1π W).hom c) = F c := by
  have h2 : H1π W ≫ (H1Iso W).hom = (shortComplexH1 W).moduleCatLeftHomologyData.π := by
    rw [groupCohomology.H1π, Category.assoc, π_comp_H1Iso_hom, Iso.inv_hom_id_assoc]
  have key : modAdd (H1Iso W).hom ((H1π W).hom c) = ((shortComplexH1 W).moduleCatLeftHomologyData.π).hom c :=
    congrArg (fun G => modAdd G c) h2
  have hker : bdry W ≤ F.ker := by
    rintro _ ⟨y, rfl⟩
    exact hF y
  have key' := congrArg (QuotientAddGroup.lift (bdry W) F hker) key
  exact key'.trans rfl

end desc

end LB1EX

open LB1EX in

theorem solution
    {H : Type} [Group H] (r : H →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    {D : Type} [Group D] [Finite D] (π : H →* D)
    (hπlev : ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧ ∀ s : H, r s ∈ F.fixingSubgroup → π s = 1)
    {R P B : Rep ℤ D} (f : R ⟶ P) (g : P ⟶ B)
    (hfg : Function.Exact f.hom g.hom) (hg : Function.Surjective g.hom)
    {X : Rep ℤ D} {A : Rep ℤ H} (ι : X →+ A) (hι : Function.Injective ι)
    (hιeq : ∀ (h : H) (x : X), ι (X.ρ (π h) x) = A.ρ h (ι x))
    {p : ℕ} {M : Rep (ZMod p) H} (κ : B →+ M →+ A)
    (hκeq : ∀ (h : H) (b : B) (m : M), κ (B.ρ (π h) b) (M.ρ h m) = A.ρ h (κ b m))
    (hκ : ∀ c : B →+ A, ∃! m : M, ∀ b, κ b m = c b)
    (hdiv : ∀ φ : R →+ X, ∃ ψ : (ihom (Rep.res π P)).obj A,
      (∀ x : R, LinearMap.toAddMonoidHom ψ (f.hom x) = ι (φ x)) ∧
      ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
        ∀ s : H, r s ∈ F.fixingSubgroup → ∀ x : P, A.ρ s (LinearMap.toAddMonoidHom ψ x) = LinearMap.toAddMonoidHom ψ x) :
    ∃ Λ : H1 ((ihom R).obj X) →+ continuousH2 r M, IsLocalBridge₂ r π f g ι κ Λ := by
  classical
  have _ := hι

  choose Ψ hΨ FΨ hFΨ using hdiv
  have hΨ' : ∀ (φ : R →+ X) (x : R), ev π (Ψ φ) (f.hom x) = ι (φ x) := hΨ

  let ψOf : (D → (ihom R).obj X) → D → (ihom (Rep.res π P)).obj A := fun a d => Ψ (evD (a d))
  have hψOf : ∀ (a : D → (ihom R).obj X) (d : D) (x : R), ev π (ψOf a d) (f.hom x) = ι (evD (a d) x) :=
    fun a d x => hΨ' _ x
  have hψOflev : ∀ a : D → (ihom R).obj X, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s : H, r s ∈ F.fixingSubgroup → ∀ (d : D) (x : P), A.ρ s (ev π (ψOf a d) x) = ev π (ψOf a d) x := by
    intro a
    haveI : ∀ d : D, FiniteDimensional ℚ (FΨ (evD (a d))) := fun d => (hFΨ _).1
    refine ⟨⨆ d, FΨ (evD (a d)), inferInstance, fun s hs d x => (hFΨ (evD (a d))).2 s ?_ x⟩
    exact IntermediateField.fixingSubgroup_antitone (le_iSup (fun d => FΨ (evD (a d))) d) hs
  let mOf : (D → (ihom R).obj X) → H × H → M := fun a => mOf₂ π g κ (ψOf a ∘ π)
  have hmOf : ∀ (a : cocycles₁ ((ihom R).obj X)) (g₁ g₂ : H) (x : P),
      κ (g.hom x) (mOf a (g₁, g₂)) = cob₂ π (ψOf a ∘ π) g₁ g₂ x :=
    fun a => κ_mOf₂ π f g ι κ hfg hg hιeq hκ a a.2 (ψOf a) (hψOf a)
  have hmem : ∀ a : cocycles₁ ((ihom R).obj X), mOf a ∈ levelCocycles₂ r M := fun a =>
    ⟨mem_cocycles₂_of_forall_κ π g κ hg hκeq hκ _ _ (hmOf a),
      isLevelConstant₂_of_forall_κ π g κ hg hκ r hπlev (ψOf a) (hψOflev a) _ (hmOf a)⟩
  let cls : cocycles₁ ((ihom R).obj X) → continuousH2 r M := fun a => continuousH2π r M ⟨mOf a, hmem a⟩

  have bridge : ∀ (a : cocycles₁ ((ihom R).obj X)) (ψ : D → (ihom (Rep.res π P)).obj A)
      (_ : ∀ (d : D) (x : R), LinearMap.toAddMonoidHom (ψ d) (f.hom x) =
        ι (LinearMap.toAddMonoidHom ((a : D → (ihom R).obj X) d) x))
      (_ : ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
        ∀ s : H, r s ∈ F.fixingSubgroup → ∀ (d : D) (x : P),
          A.ρ s (LinearMap.toAddMonoidHom (ψ d) x) = LinearMap.toAddMonoidHom (ψ d) x)
      (m : H × H → M)
      (_ : ∀ (g₁ g₂ : H) (x : P), κ (g.hom x) (m (g₁, g₂)) =
        LinearMap.toAddMonoidHom ((d₁₂ ((ihom (Rep.res π P)).obj A)).hom (ψ ∘ π) (g₁, g₂)) x)
      (hm : m ∈ levelCocycles₂ r M), continuousH2π r M ⟨m, hm⟩ = cls a := by
    intro a ψ hψ _ m hm' hm
    have hex : ∀ d : D, ∃ e : M, ∀ x : P, κ (g.hom x) e = ev π (ψ d - ψOf a d) x := fun d =>
      exists_forall_κ_eq f g κ hfg hg hκ (ev π (ψ d - ψOf a d)) (fun x => by
        rw [ev_sub, sub_eq_zero]
        exact (hψ d x).trans (hψOf a d x).symm)
    choose e he using hex
    rw [← sub_eq_zero, ← map_sub, continuousH2π_eq_zero_iff]
    refine (mem_levelCoboundaries₂_iff r M _).2 ⟨e ∘ π, isLevelConstant₁_comp_π π r hπlev e, ?_⟩
    exact (sub_eq_d₁₂ π g κ hg hκeq hκ ψ (ψOf a) m (mOf a) hm' (hmOf a) e he).symm

  have cls_add : ∀ a a' : cocycles₁ ((ihom R).obj X), cls (a + a') = cls a + cls a' := by
    intro a a'
    obtain ⟨F₁, hF₁, h₁⟩ := hψOflev a
    obtain ⟨F₂, hF₂, h₂⟩ := hψOflev a'
    haveI := hF₁
    haveI := hF₂
    have h := bridge (a + a') (ψOf a + ψOf a') (fun d x => by
        show ev π (ψOf a d + ψOf a' d) (f.hom x) = ι (evD ((a : D → (ihom R).obj X) d + (a' : D → (ihom R).obj X) d) x)
        rw [ev_add, hψOf, hψOf, evD_add, map_add])
      ⟨F₁ ⊔ F₂, inferInstance, fun s hs d x => by
        show A.ρ s (ev π (ψOf a d) x + ev π (ψOf a' d) x) = ev π (ψOf a d) x + ev π (ψOf a' d) x
        rw [map_add, h₁ s (IntermediateField.fixingSubgroup_antitone le_sup_left hs),
          h₂ s (IntermediateField.fixingSubgroup_antitone le_sup_right hs)]⟩
      (mOf a + mOf a') (fun g₁ g₂ x => by
        show κ (g.hom x) (mOf a (g₁, g₂) + mOf a' (g₁, g₂)) = cob₂ π (ψOf a ∘ π + ψOf a' ∘ π) g₁ g₂ x
        rw [map_add, hmOf, hmOf, cob₂_add])
      ((levelCocycles₂ r M).add_mem (hmem a) (hmem a'))
    rw [← h]
    exact map_add (continuousH2π r M) ⟨mOf a, hmem a⟩ ⟨mOf a', hmem a'⟩

  have cls_cob : ∀ (tt : (ihom R).obj X) (hc : (d₀₁ ((ihom R).obj X)).hom tt ∈ cocycles₁ ((ihom R).obj X)),
      cls ⟨(d₀₁ ((ihom R).obj X)).hom tt, hc⟩ = 0 := by
    intro tt hc
    let τ := Ψ (evD tt)
    have hτ : ∀ x : R, ev π τ (f.hom x) = ι (evD tt x) := hΨ' _
    let F₀ := FΨ (evD tt)
    haveI : FiniteDimensional ℚ F₀ := (hFΨ _).1
    haveI : IsAlgClosure ℚ (AlgebraicClosure ℚ) := by convert AlgebraicClosure.instIsAlgClosure ℚ; rfl; rfl
    haveI : IsGalois ℚ (AlgebraicClosure ℚ) := IsAlgClosure.isGalois ℚ _
    let N : IntermediateField ℚ (AlgebraicClosure ℚ) := IntermediateField.normalClosure ℚ F₀ (AlgebraicClosure ℚ)
    haveI : FiniteDimensional ℚ N := normalClosure.is_finiteDimensional ℚ F₀ (AlgebraicClosure ℚ)
    have hNle : F₀ ≤ N := IntermediateField.le_normalClosure F₀
    haveI : IsGalois ℚ N := IsGalois.normalClosure ℚ F₀ (AlgebraicClosure ℚ)
    haveI hNn : N.fixingSubgroup.Normal := IsGalois.fixingSubgroup_normal_of_isGalois (K := ℚ) (L := AlgebraicClosure ℚ) (E := N)
    have hτN : ∀ s : H, r s ∈ N.fixingSubgroup → ∀ x : P, A.ρ s (ev π τ x) = ev π τ x :=
      fun s hs => (hFΨ (evD tt)).2 s (IntermediateField.fixingSubgroup_antitone hNle hs)

    have hsec : ∀ d : D, ∃ h : H, d ∈ Set.range π → π h = d := fun d => by
      by_cases hd : d ∈ Set.range π
      · obtain ⟨h, rfl⟩ := hd
        exact ⟨h, fun _ => rfl⟩
      · exact ⟨1, fun h => (hd h).elim⟩
    choose σ hσ' using hsec
    have hσ : ∀ h : H, π (σ (π h)) = π h := fun h => hσ' (π h) ⟨h, rfl⟩

    let ψσ : D → (ihom (Rep.res π P)).obj A := fun d =>
      if d ∈ Set.range π then ((ihom (Rep.res π P)).obj A).ρ (σ d) τ - τ else ψOf ((d₀₁ ((ihom R).obj X)).hom tt) d
    have hψσπ : ∀ h : H, ψσ (π h) = ((ihom (Rep.res π P)).obj A).ρ (σ (π h)) τ - τ := fun h => if_pos ⟨h, rfl⟩
    have hψσ : ∀ (d : D) (x : R), ev π (ψσ d) (f.hom x) = ι (evD ((d₀₁ ((ihom R).obj X)).hom tt d) x) := by
      intro d x
      by_cases hd : d ∈ Set.range π
      · obtain ⟨h, rfl⟩ := hd
        rw [hψσπ, ev_sub, ev_ρ_eq_br, br_apply, ← Rep.hom_comm_apply f, hτ, hτ, ← hιeq, ← map_sub, d₀₁_hom_apply, evD_sub,
          evD_ρ, map_inv, hσ]
      · simp only [ψσ, if_neg hd]
        exact hψOf _ d x
    have hψσlev : ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
        ∀ s : H, r s ∈ F.fixingSubgroup → ∀ (d : D) (x : P), A.ρ s (ev π (ψσ d) x) = ev π (ψσ d) x := by
      obtain ⟨F₁, hF₁, h₁⟩ := hψOflev ((d₀₁ ((ihom R).obj X)).hom tt)
      haveI := hF₁
      refine ⟨N ⊔ F₁, inferInstance, fun s hs d x => ?_⟩
      have hsN : r s ∈ N.fixingSubgroup := IntermediateField.fixingSubgroup_antitone le_sup_left hs
      by_cases hd : d ∈ Set.range π
      · obtain ⟨h, rfl⟩ := hd
        have hconj : r ((σ (π h))⁻¹ * s * σ (π h)) ∈ N.fixingSubgroup := by
          rw [map_mul, map_mul, map_inv]
          have := hNn.conj_mem (r s) hsN (r (σ (π h)))⁻¹
          rwa [inv_inv] at this
        rw [hψσπ]
        exact ρ_ev_ρ_sub π τ (σ (π h)) s (hτN s hsN) (hτN _ hconj) x
      · simp only [ψσ, if_neg hd]
        exact h₁ s (IntermediateField.fixingSubgroup_antitone le_sup_right hs) d x
    have hmσ := κ_mOf₂ π f g ι κ hfg hg hιeq hκ _ hc ψσ hψσ
    have hmσmem : mOf₂ π g κ (ψσ ∘ π) ∈ levelCocycles₂ r M :=
      ⟨mem_cocycles₂_of_forall_κ π g κ hg hκeq hκ _ _ hmσ, isLevelConstant₂_of_forall_κ π g κ hg hκ r hπlev ψσ hψσlev _ hmσ⟩
    rw [← bridge ⟨_, hc⟩ ψσ hψσ hψσlev _ hmσ hmσmem, continuousH2π_eq_zero_iff]
    refine (mem_levelCoboundaries₂_iff r M _).2 ⟨_, isLevelConstant₁_e π g κ hg hκ r hπlev τ ⟨N, inferInstance, hτN⟩ σ
      (κ_e π f g ι κ hfg hg hιeq hκeq hκ tt τ hτ σ hσ), ?_⟩
    exact (eq_d₁₂_of_σ π f g ι κ hfg hg hιeq hκeq hκ tt τ hτ σ hσ ψσ hψσπ _ hmσ).symm

  refine ⟨descH1 ((ihom R).obj X) (AddMonoidHom.mk' cls cls_add) (fun y => cls_cob y _), ?_⟩
  intro a ψ hψ hψlev m hm' hm
  rw [descH1_H1π]
  exact (bridge a ψ hψ hψlev m hm' hm).symm
