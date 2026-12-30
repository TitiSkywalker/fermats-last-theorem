module
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.RingQuot
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Encoding
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.FinEnum
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Set.PowersetCard
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.DedekindDomain.Instances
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
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Time.Duration
import Mathlib
public import Definitions.Def_NumberField_IdeleBox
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
namespace P2MW.S_NumberField_AdeleRing_relIndex_ideleBox_unitIdelesOutside

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000
set_option maxSynthPendingDepth 3

theorem solution
    (R : Type*) [CommRing R] [IsDedekindDomain R] (K : Type*) [Field K] [NumberField K] [Algebra R K]
    [IsFractionRing R K] (S : Finset (IsDedekindDomain.HeightOneSpectrum R))
    (H : (v : IsDedekindDomain.HeightOneSpectrum R) → Subgroup (v.adicCompletion K)ˣ)
    (Hinf : (w : NumberField.InfinitePlace K) → Subgroup (w.Completion)ˣ) :
    (NumberField.AdeleRing.ideleBox R K (↑S) H Hinf).relIndex (NumberField.AdeleRing.unitIdelesOutside R K (↑S))
      = (∏ v ∈ S, (H v).index) * ∏ w : NumberField.InfinitePlace K, (Hinf w).index := by
  classical
  set U := NumberField.AdeleRing.unitIdelesOutside R K (↑S) with hU
  set B := NumberField.AdeleRing.ideleBox R K (↑S) H Hinf with hB
  let A : (v : IsDedekindDomain.HeightOneSpectrum R) → ValuationSubring (v.adicCompletion K) :=
    fun v => v.adicCompletionIntegers K

  haveI hnormal : ∀ v : IsDedekindDomain.HeightOneSpectrum R, (H v).Normal := fun v => inferInstance
  haveI hnormalI : ∀ w : NumberField.InfinitePlace K, (Hinf w).Normal := fun w => inferInstance
  have hmul : ∀ (v : IsDedekindDomain.HeightOneSpectrum R) (c : (v.adicCompletion K)ˣ),
      RestrictedProduct.mulSingle A v (c : v.adicCompletion K)
        * RestrictedProduct.mulSingle A v ((c⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K) = 1 := by
    intro v c
    have h := RestrictedProduct.mulSingle_mul A v (c : v.adicCompletion K)
      ((c⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K)
    rw [Units.mul_inv, RestrictedProduct.mulSingle_one] at h
    exact h.symm
  have hmul' : ∀ (v : IsDedekindDomain.HeightOneSpectrum R) (c : (v.adicCompletion K)ˣ),
      RestrictedProduct.mulSingle A v ((c⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K)
        * RestrictedProduct.mulSingle A v (c : v.adicCompletion K) = 1 := by
    intro v c
    have h := RestrictedProduct.mulSingle_mul A v ((c⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K)
      (c : v.adicCompletion K)
    rw [Units.inv_mul, RestrictedProduct.mulSingle_one] at h
    exact h.symm
  let single : (v : IsDedekindDomain.HeightOneSpectrum R) → (v.adicCompletion K)ˣ →
      (IsDedekindDomain.FiniteAdeleRing R K)ˣ := fun v c =>
    ⟨RestrictedProduct.mulSingle A v (c : v.adicCompletion K),
      RestrictedProduct.mulSingle A v ((c⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K),
      hmul v c, hmul' v c⟩

  let liftF : (IsDedekindDomain.FiniteAdeleRing R K)ˣ → (NumberField.AdeleRing R K)ˣ :=
    fun u => (MulEquiv.prodUnits (M := NumberField.InfiniteAdeleRing K)
      (N := IsDedekindDomain.FiniteAdeleRing R K)).symm (1, u)
  let liftI : ((w : NumberField.InfinitePlace K) → (w.Completion)ˣ) → (NumberField.AdeleRing R K)ˣ :=
    fun d => (MulEquiv.prodUnits (M := NumberField.InfiniteAdeleRing K)
      (N := IsDedekindDomain.FiniteAdeleRing R K)).symm (MulEquiv.piUnits.symm d, 1)
  have hfinF : ∀ u, NumberField.AdeleRing.finitePartUnits R K (liftF u) = u := fun u => Units.ext rfl
  have hfinI : ∀ d, NumberField.AdeleRing.finitePartUnits R K (liftI d) = 1 := fun d => Units.ext rfl
  have hinfF : ∀ u (w : NumberField.InfinitePlace K),
      NumberField.AdeleRing.infiniteUnitsComponent R K w (liftF u) = 1 := fun u w => Units.ext rfl
  have hinfI : ∀ d (w : NumberField.InfinitePlace K),
      NumberField.AdeleRing.infiniteUnitsComponent R K w (liftI d) = d w := fun d w => Units.ext rfl
  have hcompF : ∀ u (v : IsDedekindDomain.HeightOneSpectrum R),
      NumberField.AdeleRing.finiteUnitsComponent R K v (liftF u)
        = IsDedekindDomain.FiniteAdeleRing.unitsComponent R K v u := fun u v => Units.ext rfl
  have hcompI : ∀ d (v : IsDedekindDomain.HeightOneSpectrum R),
      NumberField.AdeleRing.finiteUnitsComponent R K v (liftI d) = 1 := fun d v => Units.ext rfl
  have hsame : ∀ (v : IsDedekindDomain.HeightOneSpectrum R) (c : (v.adicCompletion K)ˣ),
      NumberField.AdeleRing.finiteUnitsComponent R K v (liftF (single v c)) = c := by
    intro v c
    rw [hcompF]
    apply Units.ext
    show RestrictedProduct.mulSingle A v (c : v.adicCompletion K) v = c
    exact RestrictedProduct.mulSingle_eq_same A v _
  have hne : ∀ (v w : IsDedekindDomain.HeightOneSpectrum R) (c : (v.adicCompletion K)ˣ), w ≠ v →
      NumberField.AdeleRing.finiteUnitsComponent R K w (liftF (single v c)) = 1 := by
    intro v w c hwv
    rw [hcompF]
    apply Units.ext
    show RestrictedProduct.mulSingle A v (c : v.adicCompletion K) w = ((1 : (w.adicCompletion K)ˣ) : _)
    rw [Units.val_one]
    exact RestrictedProduct.mulSingle_eq_of_ne A _ hwv
  have hmemU : ∀ x : (NumberField.AdeleRing R K)ˣ, x ∈ U ↔
      NumberField.AdeleRing.finitePartUnits R K x
        ∈ IsDedekindDomain.FiniteAdeleRing.unitIdelesOutside R K (↑S) := fun x => Iff.rfl
  have hsingleU : ∀ v ∈ S, ∀ (c : (v.adicCompletion K)ˣ), liftF (single v c) ∈ U := by
    intro v hv c
    rw [hmemU, hfinF]
    intro w hw
    have hwv : w ≠ v := fun h => hw (by rw [h]; exact Finset.mem_coe.2 hv)
    constructor
    · show RestrictedProduct.mulSingle A v (c : v.adicCompletion K) w ∈ w.adicCompletionIntegers K
      rw [RestrictedProduct.mulSingle_eq_of_ne A _ hwv]
      exact one_mem _
    · show RestrictedProduct.mulSingle A v ((c⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K) w
        ∈ w.adicCompletionIntegers K
      rw [RestrictedProduct.mulSingle_eq_of_ne A _ hwv]
      exact one_mem _
  have hliftIU : ∀ d, liftI d ∈ U := by
    intro d
    rw [hmemU, hfinI]
    exact one_mem _

  let φ : ↥U →* (((v : ↥S) → (v.1.adicCompletion K)ˣ ⧸ H v.1) ×
      ((w : NumberField.InfinitePlace K) → (w.Completion)ˣ ⧸ Hinf w)) :=
    MonoidHom.prod
      (MonoidHom.pi fun v : ↥S => (QuotientGroup.mk' (H v.1)).comp
        ((NumberField.AdeleRing.finiteUnitsComponent R K v.1).comp U.subtype))
      (MonoidHom.pi fun w : NumberField.InfinitePlace K => (QuotientGroup.mk' (Hinf w)).comp
        ((NumberField.AdeleRing.infiniteUnitsComponent R K w).comp U.subtype))
  have hφ1 : ∀ (x : ↥U) (v : ↥S), (φ x).1 v = QuotientGroup.mk
      (NumberField.AdeleRing.finiteUnitsComponent R K v.1 (x : (NumberField.AdeleRing R K)ˣ)) :=
    fun x v => rfl
  have hφ2 : ∀ (x : ↥U) (w : NumberField.InfinitePlace K), (φ x).2 w = QuotientGroup.mk
      (NumberField.AdeleRing.infiniteUnitsComponent R K w (x : (NumberField.AdeleRing R K)ˣ)) :=
    fun x w => rfl

  have hker : (⊥ : Subgroup (((v : ↥S) → (v.1.adicCompletion K)ˣ ⧸ H v.1) ×
      ((w : NumberField.InfinitePlace K) → (w.Completion)ˣ ⧸ Hinf w))).comap φ = B.subgroupOf U := by
    ext x
    rw [Subgroup.mem_comap, Subgroup.mem_bot, Subgroup.mem_subgroupOf, Prod.ext_iff, funext_iff, funext_iff]
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨⟨fun v hv => ?_, x.2⟩, fun w => ?_⟩
      · have h' := h1 ⟨v, hv⟩
        rw [hφ1, Prod.fst_one, Pi.one_apply, QuotientGroup.eq_one_iff] at h'
        exact h'
      · have h' := h2 w
        rw [hφ2, Prod.snd_one, Pi.one_apply, QuotientGroup.eq_one_iff] at h'
        exact h'
    · rintro ⟨⟨h, -⟩, hinf⟩
      refine ⟨fun v => ?_, fun w => ?_⟩
      · rw [hφ1, Prod.fst_one, Pi.one_apply, QuotientGroup.eq_one_iff]
        exact h v.1 v.2
      · rw [hφ2, Prod.snd_one, Pi.one_apply, QuotientGroup.eq_one_iff]
        exact hinf w

  have hsurj : Function.Surjective φ := by
    rintro ⟨q, r⟩
    let c : (v : ↥S) → (v.1.adicCompletion K)ˣ := fun v => Quotient.out (q v)
    let d : (w : NumberField.InfinitePlace K) → (w.Completion)ˣ := fun w => Quotient.out (r w)
    have hxU : (liftI d * ∏ v ∈ S.attach, liftF (single v.1 (c v))) ∈ U :=
      U.mul_mem (hliftIU d) (Subgroup.prod_mem _ (fun v _ => hsingleU v.1 v.2 (c v)))
    refine ⟨⟨liftI d * ∏ v ∈ S.attach, liftF (single v.1 (c v)), hxU⟩, Prod.ext ?_ ?_⟩
    · funext w
      rw [hφ1]
      have hw : NumberField.AdeleRing.finiteUnitsComponent R K w.1
          (liftI d * ∏ v ∈ S.attach, liftF (single v.1 (c v))) = c w := by
        rw [map_mul, hcompI, one_mul, map_prod, Finset.prod_eq_single w]
        · exact hsame w.1 (c w)
        · intro v _ hvw
          exact hne v.1 w.1 (c v) (fun h => hvw (Subtype.ext h.symm))
        · intro h
          exact absurd (Finset.mem_attach S w) h
      show QuotientGroup.mk (NumberField.AdeleRing.finiteUnitsComponent R K w.1
        (liftI d * ∏ v ∈ S.attach, liftF (single v.1 (c v)))) = q w
      rw [hw]
      exact QuotientGroup.out_eq' (q w)
    · funext w
      rw [hφ2]
      have hw : NumberField.AdeleRing.infiniteUnitsComponent R K w
          (liftI d * ∏ v ∈ S.attach, liftF (single v.1 (c v))) = d w := by
        rw [map_mul, hinfI, map_prod, Finset.prod_eq_one (fun v _ => hinfF _ w), mul_one]
      show QuotientGroup.mk (NumberField.AdeleRing.infiniteUnitsComponent R K w
        (liftI d * ∏ v ∈ S.attach, liftF (single v.1 (c v)))) = r w
      rw [hw]
      exact QuotientGroup.out_eq' (r w)

  show (B.subgroupOf U).index = (∏ v ∈ S, (H v).index) * ∏ w : NumberField.InfinitePlace K, (Hinf w).index
  rw [← hker, Subgroup.index_comap_of_surjective _ hsurj, Subgroup.index_bot, Nat.card_prod, Nat.card_pi,
    Nat.card_pi]
  exact congrArg₂ (· * ·) (Finset.prod_coe_sort S (fun v => (H v).index)) rfl
