module
public import Definitions.Def_WeierstrassCurve_ProjModel
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.RingQuot
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.Quasicategory.TwoTruncated
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplicialNerve
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Bicategory.Adjunction.Adj
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Bicategory.Grothendieck
import Mathlib.CategoryTheory.Bicategory.InducedBicategory
import Mathlib.CategoryTheory.Bicategory.LocallyGroupoid
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.Category.KleisliCat
import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.Enriched.Limits.HasConicalLimits
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Limits.Constructions.EventuallyConstant
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
import Mathlib.CategoryTheory.Sigma.Basic
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.BitVec
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.UniformSpace.CompareReals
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
namespace P2MW.S_WeierstrassProjModel_RelativeGroupLaw_exists_pullback_snd_schemeHomOverEquiv

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits NeronModelInfra WeierstrassProjModel

universe u

set_option maxHeartbeats 8000000 in
theorem solution
    {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)}
    (K : Type u) [CommRing K] [Algebra R K] :
    ∃ σ : SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap R K))) f ≃
          SchemeHomOver (𝟙 (Spec (CommRingCat.of K)))
            (pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap R K)))),
      ∀ (G : WeierstrassProjModel.RelativeGroupLaw R f),
        ∃ G' : WeierstrassProjModel.RelativeGroupLaw K
            (pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap R K)))),
          (∀ P Q, σ (G.mul (Spec.map (CommRingCat.ofHom (algebraMap R K))) P Q)
            = G'.mul (𝟙 _) (σ P) (σ Q))
          ∧ σ (G.one (Spec.map (CommRingCat.ofHom (algebraMap R K)))) = G'.one (𝟙 _) := by
  set tK := Spec.map (CommRingCat.ofHom (algebraMap R K)) with htK
  set pbs := pullback.snd f tK with hpbs

  let τ : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of K)),
      SchemeHomOver t pbs ≃ SchemeHomOver (t ≫ tK) f := fun {T} t =>
    { toFun := fun Q => ⟨Q.1 ≫ pullback.fst f tK, by
        rw [Category.assoc, pullback.condition, ← Category.assoc, Q.2]⟩
      invFun := fun P => ⟨pullback.lift P.1 t P.2, pullback.lift_snd _ _ _⟩
      left_inv := fun Q => Subtype.ext
        (pullback.hom_ext (pullback.lift_fst _ _ _)
          ((pullback.lift_snd _ _ _).trans Q.2.symm))
      right_inv := fun P => Subtype.ext (pullback.lift_fst _ _ _) }

  have τ_nat : ∀ {T T' : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of K))
      (t' : T' ⟶ Spec (CommRingCat.of K)) (ψ : T' ⟶ T) (hψ : ψ ≫ t = t')
      (Q : SchemeHomOver t pbs),
      τ t' (schemeHomOverComp ψ hψ Q)
        = schemeHomOverComp ψ (by rw [← Category.assoc, hψ]) (τ t Q) := by
    intro T T' t t' ψ hψ Q
    exact Subtype.ext (by simp only [τ, Equiv.coe_fn_mk, schemeHomOverComp_coe, Category.assoc])

  refine ⟨{ toFun := fun P => ⟨pullback.lift P.1 (𝟙 _)
              (P.2.trans (Category.id_comp tK).symm), pullback.lift_snd _ _ _⟩
            invFun := fun Q => ⟨Q.1 ≫ pullback.fst f tK, by
              rw [Category.assoc, pullback.condition, ← Category.assoc, Q.2,
                Category.id_comp]⟩
            left_inv := fun P => Subtype.ext (pullback.lift_fst _ _ _)
            right_inv := fun Q => Subtype.ext
              (pullback.hom_ext (pullback.lift_fst _ _ _)
                ((pullback.lift_snd _ _ _).trans Q.2.symm)) }, ?_⟩
  intro G

  refine ⟨{ mul := fun {T} t P Q => (τ t).symm (G.mul (t ≫ tK) (τ t P) (τ t Q))
            one := fun {T} t => (τ t).symm (G.one (t ≫ tK))
            inv := fun {T} t P => (τ t).symm (G.inv (t ≫ tK) (τ t P))
            mul_assoc := fun {T} t x y z => by
              simp only [Equiv.apply_symm_apply]
              exact congrArg (τ t).symm (G.mul_assoc _ _ _ _)
            one_mul := fun {T} t x => by
              simp only [Equiv.apply_symm_apply]
              rw [G.one_mul]; exact (τ t).symm_apply_apply x
            mul_one := fun {T} t x => by
              simp only [Equiv.apply_symm_apply]
              rw [G.mul_one]; exact (τ t).symm_apply_apply x
            inv_mul_cancel := fun {T} t x => by
              simp only [Equiv.apply_symm_apply]
              rw [G.inv_mul_cancel]
            mul_natural := fun {T T'} t t' ψ hψ x y => by
              apply (τ t').injective
              simp only [Equiv.apply_symm_apply]
              rw [τ_nat t t' ψ hψ, τ_nat t t' ψ hψ, τ_nat t t' ψ hψ,
                ← G.mul_natural (t ≫ tK) (t' ≫ tK) ψ (by rw [← Category.assoc, hψ])
                  (τ t x) (τ t y)]
              simp only [Equiv.apply_symm_apply] }, ?_, ?_⟩
  ·
    intro P Q
    apply (τ (𝟙 _)).injective
    simp only [Equiv.apply_symm_apply, Equiv.coe_fn_mk]

    have hτσ : ∀ (X : SchemeHomOver tK f),
        τ (𝟙 _) ⟨pullback.lift X.1 (𝟙 _) (X.2.trans (Category.id_comp tK).symm),
            pullback.lift_snd _ _ _⟩
          = schemeHomOverComp (𝟙 _) rfl X := fun X =>
      Subtype.ext (by
        simp only [Equiv.coe_fn_mk, schemeHomOverComp_coe, Category.id_comp]
        exact pullback.lift_fst _ _ _)
    rw [hτσ (G.mul tK P Q), hτσ P, hτσ Q]
    exact G.mul_natural tK (𝟙 _ ≫ tK) (𝟙 _) rfl P Q
  ·
    apply (τ (𝟙 _)).injective
    simp only [Equiv.apply_symm_apply, Equiv.coe_fn_mk]
    have hτσ₁ : τ (𝟙 _) ⟨pullback.lift (G.one tK).1 (𝟙 _)
            ((G.one tK).2.trans (Category.id_comp tK).symm), pullback.lift_snd _ _ _⟩
          = schemeHomOverComp (𝟙 _) rfl (G.one tK) :=
      Subtype.ext (by
        simp only [Equiv.coe_fn_mk, schemeHomOverComp_coe, Category.id_comp]
        exact pullback.lift_fst _ _ _)
    rw [hτσ₁]
    exact G.one_natural tK (𝟙 _ ≫ tK) (𝟙 _) rfl
