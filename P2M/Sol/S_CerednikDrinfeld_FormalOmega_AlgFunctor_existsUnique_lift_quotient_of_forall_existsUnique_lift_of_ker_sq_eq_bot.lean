module
import Batteries.Data.NameSet
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.Additive
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewPolynomial.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.FreydMitchell
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Enriched.Limits.HasConicalLimits
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Limits.Constructions.EventuallyConstant
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Hypergraph.Basic
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Definability
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Binomial
import Mathlib.RingTheory.HopfAlgebra.Quotient
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Basic
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneCharts
import Definitions.Def_CerednikDrinfeld_Ribbon
public import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_AlgFunctor_existsUnique_lift_quotient_of_forall_existsUnique_lift_of_ker_sq_eq_bot

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra CerednikDrinfeld CerednikDrinfeld.FormalOmega

namespace RedPrime

theorem ker_factor_sq_eq_bot {R A : Type} [CommRing R] [CommRing A] [Algebra R A] {K' K : Ideal A} (hle : K' ≤ K)
    (hsq : K * K ≤ K') :
    RingHom.ker (Ideal.Quotient.factorₐ R hle : A ⧸ K' →+* A ⧸ K) ^ 2 = ⊥ := by
  have hker : RingHom.ker (Ideal.Quotient.factorₐ R hle : A ⧸ K' →+* A ⧸ K) ≤ K.map (Ideal.Quotient.mk K') := by
    intro x hx
    obtain ⟨y, rfl⟩ := Ideal.Quotient.mk_surjective x
    rw [RingHom.mem_ker, Ideal.Quotient.coe_factorₐ, Ideal.Quotient.factor_mk, Ideal.Quotient.eq_zero_iff_mem] at hx
    exact Ideal.mem_map_of_mem _ hx
  refine le_bot_iff.1 ?_
  calc RingHom.ker (Ideal.Quotient.factorₐ R hle : A ⧸ K' →+* A ⧸ K) ^ 2
      ≤ (K.map (Ideal.Quotient.mk K')) ^ 2 := Ideal.pow_right_mono hker 2
    _ = (K ^ 2).map (Ideal.Quotient.mk K') := (Ideal.map_pow _ _ _).symm
    _ ≤ K'.map (Ideal.Quotient.mk K') := Ideal.map_mono (by rw [pow_two]; exact hsq)
    _ = ⊥ := Ideal.map_quotient_self _

end RedPrime

open RedPrime in
theorem solution
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪)

    (M : Scheme.{0}) (fM : M ⟶ Spec (CommRingCat.of 𝒪))

    (C : Type) [CommRing C] [Algebra 𝒪 C] (hC : IsNilpotent (algebraMap 𝒪 C π))

    (PR : CerednikDrinfeld.FormalOmega.AlgFunctor C)
    (toM : ∀ (S : Type) [CommRing S] [Algebra C S],
      PR.obj S → SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap C S))) (Limits.pullback.snd fM (Spec.map (CommRingCat.ofHom (algebraMap 𝒪 C)))))

    (hR0 : (∀ (S S' : Type) [CommRing S] [Algebra C S] [CommRing S'] [Algebra C S'] (φ : S →ₐ[C] S') (x : PR.obj S),
          (toM S' (PR.map φ x)).1 = Spec.map (CommRingCat.ofHom (φ : S →+* S')) ≫ (toM S x).1))

    (het : (∀ (S S₀ : Type) [CommRing S] [IsNoetherianRing S] [Algebra C S] [CommRing S₀] [Algebra C S₀] (p : S →ₐ[C] S₀),
          Function.Surjective p → RingHom.ker (p : S →+* S₀) ^ 2 = ⊥ →
          ∀ (x₀ : PR.obj S₀) (t : SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap C S))) (Limits.pullback.snd fM (Spec.map (CommRingCat.ofHom (algebraMap 𝒪 C))))),
          Spec.map (CommRingCat.ofHom (p : S →+* S₀)) ≫ t.1 = (toM S₀ x₀).1 →
          ∃! x : PR.obj S, PR.map p x = x₀ ∧ toM S x = t)) :

    (∀ (T : Type) [CommRing T] [IsNoetherianRing T] [Algebra C T]
          (xb : PR.obj (T ⧸ Ideal.span {algebraMap C T (algebraMap 𝒪 C π)}))
          (t : SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap C T))) (Limits.pullback.snd fM (Spec.map (CommRingCat.ofHom (algebraMap 𝒪 C))))),
          Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (Ideal.span {algebraMap C T (algebraMap 𝒪 C π)}))) ≫ t.1 =
            (toM _ xb).1 →
          ∃! x : PR.obj T,
            PR.map (Ideal.Quotient.mkₐ C (Ideal.span {algebraMap C T (algebraMap 𝒪 C π)})) x = xb ∧ toM T x = t) := by
  intro T _ _ _

  set I : Ideal T := Ideal.span {algebraMap C T (algebraMap 𝒪 C π)} with hI
  intro xb t ht

  have hle : ∀ k : ℕ, I ^ (k + 1) ≤ I := fun k => Ideal.pow_le_self (Nat.succ_ne_zero k)
  let f : ∀ k : ℕ, (T ⧸ I ^ (k + 1)) →ₐ[C] (T ⧸ I) := fun k => Ideal.Quotient.factorₐ C (hle k)
  have tk_over : ∀ (K : Ideal T),
      (Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk K)) ≫ t.1) ≫
          Limits.pullback.snd fM (Spec.map (CommRingCat.ofHom (algebraMap 𝒪 C))) =
        Spec.map (CommRingCat.ofHom (algebraMap C (T ⧸ K))) := by
    intro K
    rw [Category.assoc, t.2, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
  let tk : ∀ (K : Ideal T), SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap C (T ⧸ K))))
      (Limits.pullback.snd fM (Spec.map (CommRingCat.ofHom (algebraMap 𝒪 C)))) :=
    fun K => ⟨Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk K)) ≫ t.1, tk_over K⟩

  have claim : ∀ k : ℕ, ∃! y : PR.obj (T ⧸ I ^ (k + 1)), PR.map (f k) y = xb ∧ toM _ y = tk (I ^ (k + 1)) := by
    intro k
    induction k with
    | zero =>

      have hsq : I * I ≤ I ^ (0 + 1) := by rw [zero_add, pow_one]; exact Ideal.mul_le_left
      have hsurj : Function.Surjective (f 0) := Ideal.Quotient.factor_surjective (hle 0)
      have hcompat : Spec.map (CommRingCat.ofHom (f 0 : T ⧸ I ^ (0 + 1) →+* T ⧸ I)) ≫ (tk (I ^ (0 + 1))).1 = (toM _ xb).1 := by
        rw [← ht]
        show Spec.map (CommRingCat.ofHom (f 0 : T ⧸ I ^ (0 + 1) →+* T ⧸ I)) ≫
            Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (I ^ (0 + 1)))) ≫ t.1 = _
        rw [← Category.assoc, ← Spec.map_comp, ← CommRingCat.ofHom_comp, Ideal.Quotient.coe_factorₐ,
          Ideal.Quotient.factor_comp_mk]
      exact het (T ⧸ I ^ (0 + 1)) (T ⧸ I) (f 0) hsurj (ker_factor_sq_eq_bot (hle 0) hsq) xb (tk (I ^ (0 + 1))) hcompat
    | succ k ih =>
      obtain ⟨xk, ⟨hxk₁, hxk₂⟩, huk⟩ := ih
      have hle' : I ^ (k + 1 + 1) ≤ I ^ (k + 1) := Ideal.pow_le_pow_right (Nat.le_succ _)
      let q : (T ⧸ I ^ (k + 1 + 1)) →ₐ[C] (T ⧸ I ^ (k + 1)) := Ideal.Quotient.factorₐ C hle'
      have hfq : (f k).comp q = f (k + 1) := Ideal.Quotient.factorₐ_comp C hle' (hle k)
      have hsq : I ^ (k + 1) * I ^ (k + 1) ≤ I ^ (k + 1 + 1) := by
        rw [← pow_add]; exact Ideal.pow_le_pow_right (by omega)
      have hsurj : Function.Surjective q := Ideal.Quotient.factor_surjective hle'
      have hq_tk : Spec.map (CommRingCat.ofHom (q : T ⧸ I ^ (k + 1 + 1) →+* T ⧸ I ^ (k + 1))) ≫ (tk (I ^ (k + 1 + 1))).1 =
          (tk (I ^ (k + 1))).1 := by
        show Spec.map (CommRingCat.ofHom (q : T ⧸ I ^ (k + 1 + 1) →+* T ⧸ I ^ (k + 1))) ≫
            Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (I ^ (k + 1 + 1)))) ≫ t.1 =
          Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (I ^ (k + 1)))) ≫ t.1
        rw [← Category.assoc, ← Spec.map_comp, ← CommRingCat.ofHom_comp, Ideal.Quotient.coe_factorₐ,
          Ideal.Quotient.factor_comp_mk]
      have hcompat : Spec.map (CommRingCat.ofHom (q : T ⧸ I ^ (k + 1 + 1) →+* T ⧸ I ^ (k + 1))) ≫ (tk (I ^ (k + 1 + 1))).1 =
          (toM _ xk).1 := by rw [hq_tk, hxk₂]
      obtain ⟨y, ⟨hy₁, hy₂⟩, huy⟩ :=
        het (T ⧸ I ^ (k + 1 + 1)) (T ⧸ I ^ (k + 1)) q hsurj (ker_factor_sq_eq_bot hle' hsq) xk (tk (I ^ (k + 1 + 1))) hcompat
      refine ⟨y, ⟨?_, hy₂⟩, ?_⟩
      · rw [← hfq, PR.map_comp, hy₁, hxk₁]
      · rintro y' ⟨hy'₁, hy'₂⟩

        have h1 : PR.map (f k) (PR.map q y') = xb := by rw [← PR.map_comp, hfq, hy'₁]
        have h2 : toM _ (PR.map q y') = tk (I ^ (k + 1)) := by
          apply Subtype.ext
          rw [hR0, hy'₂, hq_tk]
        have := huk (PR.map q y') ⟨h1, h2⟩
        exact huy y' ⟨this, hy'₂⟩

  obtain ⟨m, hm⟩ := hC
  have hIm : I ^ (m + 1) = ⊥ := by
    have h0 : (algebraMap C T (algebraMap 𝒪 C π)) ^ m = 0 := by rw [← map_pow, hm, map_zero]
    have : I ^ m = ⊥ := by rw [hI, Ideal.span_singleton_pow, h0, Ideal.span_singleton_eq_bot]
    exact le_bot_iff.1 ((Ideal.pow_le_pow_right (Nat.le_succ m)).trans this.le)

  let mk : T →ₐ[C] (T ⧸ I ^ (m + 1)) := Ideal.Quotient.mkₐ C (I ^ (m + 1))
  have hbij : Function.Bijective mk := by
    refine ⟨?_, Ideal.Quotient.mkₐ_surjective C _⟩
    intro x y hxy
    have h : Ideal.Quotient.mk (I ^ (m + 1)) x = Ideal.Quotient.mk (I ^ (m + 1)) y := hxy
    rw [Ideal.Quotient.eq, hIm, Ideal.mem_bot, sub_eq_zero] at h
    exact h
  let e : T ≃ₐ[C] (T ⧸ I ^ (m + 1)) := AlgEquiv.ofBijective mk hbij
  have he : (e : T →ₐ[C] (T ⧸ I ^ (m + 1))) = mk := rfl
  have hmk : (f m).comp mk = Ideal.Quotient.mkₐ C I := Ideal.Quotient.factorₐ_comp_mk C (hle m)
  obtain ⟨xm, ⟨hxm₁, hxm₂⟩, hum⟩ := claim m
  refine ⟨PR.map (e.symm : (T ⧸ I ^ (m + 1)) →ₐ[C] T) xm, ⟨?_, ?_⟩, ?_⟩
  ·
    have hee : PR.map (e : T →ₐ[C] (T ⧸ I ^ (m + 1))) (PR.map (e.symm : (T ⧸ I ^ (m + 1)) →ₐ[C] T) xm) = xm := by
      rw [← PR.map_comp, AlgEquiv.comp_symm, PR.map_id]
    rw [← hmk, ← he, PR.map_comp, hee, hxm₁]
  ·
    apply Subtype.ext
    rw [hR0, hxm₂]
    show Spec.map (CommRingCat.ofHom ((e.symm : (T ⧸ I ^ (m + 1)) →ₐ[C] T) : (T ⧸ I ^ (m + 1)) →+* T)) ≫
        Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (I ^ (m + 1)))) ≫ t.1 = t.1
    rw [← Category.assoc, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
    have : ((e.symm : (T ⧸ I ^ (m + 1)) →ₐ[C] T) : (T ⧸ I ^ (m + 1)) →+* T).comp (Ideal.Quotient.mk (I ^ (m + 1))) =
        RingHom.id T :=
      RingHom.ext fun x => e.symm_apply_apply x
    rw [this, CommRingCat.ofHom_id, Spec.map_id, Category.id_comp]
  ·
    rintro x' ⟨hx'₁, hx'₂⟩
    have h1 : PR.map (f m) (PR.map mk x') = xb := by rw [← PR.map_comp, hmk, hx'₁]
    have h2 : toM _ (PR.map mk x') = tk (I ^ (m + 1)) := by
      apply Subtype.ext
      rw [hR0, hx'₂]
      rfl
    have h3 : PR.map mk x' = xm := hum _ ⟨h1, h2⟩
    rw [← h3, ← he, ← PR.map_comp, AlgEquiv.symm_comp, PR.map_id]
