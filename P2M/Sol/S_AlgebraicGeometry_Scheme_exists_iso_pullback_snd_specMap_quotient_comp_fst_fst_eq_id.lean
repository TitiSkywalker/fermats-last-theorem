import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Affine
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
import Definitions.Def_AlgebraicGeometry_TwoChartCech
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
namespace P2MW.S_AlgebraicGeometry_Scheme_exists_iso_pullback_snd_specMap_quotient_comp_fst_fst_eq_id

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {k : Type u} [Field k] {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of k))
    (B : Type u) [CommRing B] [Algebra k B] (i : Spec (CommRingCat.of B) ⟶ A)
    (hi : i ≫ f = Spec.map (CommRingCat.ofHom (algebraMap k B)))
    (𝔪 : Ideal B) [𝔪.IsMaximal] (χ : B →ₐ[k] k) (hχ : ∀ b : B, b ∈ 𝔪 ↔ χ b = 0) :
    ∃ (Φ : A ⟶ pullback (pullback.snd f (i ≫ f)) (Scheme.TwoAffineOpenCover.specMap B (B ⧸ 𝔪))),
      IsIso Φ ∧
      Φ ≫ pullback.fst (pullback.snd f (i ≫ f)) (Scheme.TwoAffineOpenCover.specMap B (B ⧸ 𝔪)) ≫ pullback.fst f (i ≫ f) = 𝟙 A ∧
      Φ ≫ pullback.fst (pullback.snd f (i ≫ f)) (Scheme.TwoAffineOpenCover.specMap B (B ⧸ 𝔪)) ≫ pullback.snd f (i ≫ f) =
        f ≫ Spec.map (CommRingCat.ofHom χ.toRingHom) ∧
      Φ ≫ pullback.snd (pullback.snd f (i ≫ f)) (Scheme.TwoAffineOpenCover.specMap B (B ⧸ 𝔪)) =
        f ≫ Spec.map (CommRingCat.ofHom (Ideal.Quotient.lift 𝔪 χ.toRingHom (fun b hb => (hχ b).mp hb))) ∧
      ∀ N : (pullback f f).Modules,
        Nonempty ((Scheme.Modules.pullback Φ).obj
          ((Scheme.Modules.pullback (pullback.fst (pullback.snd f (i ≫ f)) (Scheme.TwoAffineOpenCover.specMap B (B ⧸ 𝔪)))).obj
            ((Scheme.Modules.pullback
              (pullback.lift (pullback.fst f (i ≫ f)) (pullback.snd f (i ≫ f) ≫ i)
                (by rw [Category.assoc]; exact pullback.condition))).obj N)) ≅
          (Scheme.Modules.pullback
            (pullback.lift (𝟙 A) (f ≫ Spec.map (CommRingCat.ofHom χ.toRingHom) ≫ i)
              (by rw [Category.id_comp, Category.assoc, Category.assoc, hi, ← Spec.map_comp, ← CommRingCat.ofHom_comp,
                    show χ.toRingHom.comp (algebraMap k B) = RingHom.id k from RingHom.ext fun x => χ.commutes x,
                    CommRingCat.ofHom_id, Spec.map_id, Category.comp_id]))).obj N) := by
  classical

  let P := pullback f (i ≫ f)
  let ϖ := pullback.snd f (i ≫ f)
  let σ := Scheme.TwoAffineOpenCover.specMap B (B ⧸ 𝔪)
  let χ' : B ⧸ 𝔪 →+* k := Ideal.Quotient.lift 𝔪 χ.toRingHom (fun b hb => (hχ b).mp hb)

  have key : (algebraMap k (B ⧸ 𝔪)).comp χ.toRingHom = Ideal.Quotient.mk 𝔪 := by
    ext b
    change algebraMap k (B ⧸ 𝔪) (χ b) = Ideal.Quotient.mk 𝔪 b
    rw [IsScalarTower.algebraMap_apply k B (B ⧸ 𝔪), Ideal.Quotient.algebraMap_eq, Ideal.Quotient.eq, hχ,
      map_sub, AlgHom.commutes, Algebra.algebraMap_self, RingHom.id_apply, sub_self]
  have hχ'mk : χ'.comp (Ideal.Quotient.mk 𝔪) = χ.toRingHom :=
    RingHom.ext fun b => Ideal.Quotient.lift_mk 𝔪 χ.toRingHom (fun b hb => (hχ b).mp hb)
  have hχ'alg : χ'.comp (algebraMap k (B ⧸ 𝔪)) = RingHom.id k := by
    ext x
    change χ' (algebraMap k (B ⧸ 𝔪) x) = x
    rw [IsScalarTower.algebraMap_apply k B (B ⧸ 𝔪), Ideal.Quotient.algebraMap_eq, Ideal.Quotient.lift_mk]
    exact χ.commutes x
  have halgχ' : (algebraMap k (B ⧸ 𝔪)).comp χ' = RingHom.id (B ⧸ 𝔪) := by
    apply Ideal.Quotient.ringHom_ext
    rw [RingHom.comp_assoc, hχ'mk, key, RingHom.id_comp]

  have hσk : σ ≫ Spec.map (CommRingCat.ofHom (algebraMap k B)) =
      Spec.map (CommRingCat.ofHom (algebraMap k (B ⧸ 𝔪))) := by
    show Spec.map (CommRingCat.ofHom (algebraMap B (B ⧸ 𝔪))) ≫ _ = _
    rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, ← IsScalarTower.algebraMap_eq k B (B ⧸ 𝔪)]
  have hstr : pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f) ≫ f =
      pullback.snd ϖ σ ≫ Spec.map (CommRingCat.ofHom (algebraMap k (B ⧸ 𝔪))) := by
    calc pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f) ≫ f
        = pullback.fst ϖ σ ≫ pullback.snd f (i ≫ f) ≫ (i ≫ f) := by rw [pullback.condition]
      _ = pullback.fst ϖ σ ≫ pullback.snd f (i ≫ f) ≫ Spec.map (CommRingCat.ofHom (algebraMap k B)) :=
          congrArg (fun t => pullback.fst ϖ σ ≫ (pullback.snd f (i ≫ f) ≫ t)) hi
      _ = (pullback.fst ϖ σ ≫ ϖ) ≫ Spec.map (CommRingCat.ofHom (algebraMap k B)) := (Category.assoc _ _ _).symm
      _ = (pullback.snd ϖ σ ≫ σ) ≫ Spec.map (CommRingCat.ofHom (algebraMap k B)) := by rw [pullback.condition]
      _ = pullback.snd ϖ σ ≫ Spec.map (CommRingCat.ofHom (algebraMap k (B ⧸ 𝔪))) := by rw [Category.assoc, hσk]

  have h1 : 𝟙 A ≫ f = (f ≫ Spec.map (CommRingCat.ofHom χ.toRingHom)) ≫ (i ≫ f) := by
    rw [Category.id_comp, Category.assoc, hi, ← Spec.map_comp, ← CommRingCat.ofHom_comp,
      show χ.toRingHom.comp (algebraMap k B) = RingHom.id k from RingHom.ext fun x => χ.commutes x,
      CommRingCat.ofHom_id, Spec.map_id, Category.comp_id]
  let Φ₁ : A ⟶ P := pullback.lift (𝟙 A) (f ≫ Spec.map (CommRingCat.ofHom χ.toRingHom)) h1
  have h2 : Φ₁ ≫ ϖ = (f ≫ Spec.map (CommRingCat.ofHom χ')) ≫ σ := by
    rw [pullback.lift_snd, Category.assoc]
    congr 1
    change Spec.map _ = Spec.map _ ≫ Spec.map (CommRingCat.ofHom (algebraMap B (B ⧸ 𝔪)))
    rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, Ideal.Quotient.algebraMap_eq 𝔪, hχ'mk]
  let Φ : A ⟶ pullback ϖ σ := pullback.lift Φ₁ (f ≫ Spec.map (CommRingCat.ofHom χ')) h2
  have e1 : Φ ≫ pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f) = 𝟙 A := by
    rw [← Category.assoc, pullback.lift_fst, pullback.lift_fst]
  have e2 : Φ ≫ pullback.fst ϖ σ ≫ pullback.snd f (i ≫ f) = f ≫ Spec.map (CommRingCat.ofHom χ.toRingHom) := by
    rw [← Category.assoc, pullback.lift_fst, pullback.lift_snd]
  have e3 : Φ ≫ pullback.snd ϖ σ = f ≫ Spec.map (CommRingCat.ofHom χ') := pullback.lift_snd _ _ _

  let Ψ : pullback ϖ σ ⟶ A := pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f)
  have hΨΦ : Ψ ≫ Φ = 𝟙 _ := by
    apply pullback.hom_ext
    · apply pullback.hom_ext
      · rw [Category.assoc, Category.assoc, Category.id_comp]
        show Ψ ≫ Φ ≫ pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f) = _
        rw [e1, Category.comp_id]
      · rw [Category.assoc, Category.assoc, Category.id_comp]
        show Ψ ≫ Φ ≫ pullback.fst ϖ σ ≫ pullback.snd f (i ≫ f) = _
        rw [e2]
        show (pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f)) ≫ f ≫ Spec.map _ = _
        rw [Category.assoc, ← Category.assoc (pullback.fst f (i ≫ f)), ← Category.assoc, hstr, Category.assoc,
          ← Spec.map_comp, ← CommRingCat.ofHom_comp, key]
        exact pullback.condition.symm
    · rw [Category.assoc, Category.id_comp, e3]
      show (pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f)) ≫ f ≫ Spec.map _ = _
      rw [Category.assoc, ← Category.assoc (pullback.fst f (i ≫ f)), ← Category.assoc, hstr, Category.assoc,
        ← Spec.map_comp, ← CommRingCat.ofHom_comp, halgχ', CommRingCat.ofHom_id, Spec.map_id, Category.comp_id]
  haveI : IsIso Φ := ⟨⟨Ψ, by rw [show Φ ≫ Ψ = Φ ≫ pullback.fst ϖ σ ≫ pullback.fst f (i ≫ f) from rfl, e1], hΨΦ⟩⟩
  refine ⟨Φ, inferInstance, e1, e2, e3, fun N => ?_⟩

  have hs : (Φ ≫ pullback.fst ϖ σ) ≫ pullback.lift (pullback.fst f (i ≫ f)) (pullback.snd f (i ≫ f) ≫ i)
        (by rw [Category.assoc]; exact pullback.condition) =
      pullback.lift (𝟙 A) (f ≫ Spec.map (CommRingCat.ofHom χ.toRingHom) ≫ i)
        (by rw [Category.id_comp, Category.assoc, Category.assoc, hi, ← Spec.map_comp, ← CommRingCat.ofHom_comp,
              show χ.toRingHom.comp (algebraMap k B) = RingHom.id k from RingHom.ext fun x => χ.commutes x,
              CommRingCat.ofHom_id, Spec.map_id, Category.comp_id]) := by
    apply pullback.hom_ext
    · simp only [Φ, Φ₁, Category.assoc, pullback.lift_fst, pullback.lift_fst_assoc, Category.comp_id]
    · simp only [Φ, Φ₁, Category.assoc, pullback.lift_fst, pullback.lift_snd, pullback.lift_fst_assoc, pullback.lift_snd_assoc]
  exact ⟨(Scheme.Modules.pullbackComp Φ (pullback.fst ϖ σ)).app _ ≪≫
    (Scheme.Modules.pullbackComp (Φ ≫ pullback.fst ϖ σ) _).app N ≪≫ (Scheme.Modules.pullbackCongr hs).app N⟩
