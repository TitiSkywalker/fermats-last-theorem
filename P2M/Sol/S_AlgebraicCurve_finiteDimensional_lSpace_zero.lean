import Definitions.Def_AlgebraicCurve_AdelicIndex
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.FilteredAlgebra.Basic
import Definitions.Def_AlgebraicCurve_IsCurveOver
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
namespace P2MW.S_AlgebraicCurve_finiteDimensional_lSpace_zero

set_option autoImplicit false

noncomputable section

universe u v

open AlgebraicCurve

theorem solution
    (K : Type u) (F : Type v) [Field K] [Field F] [Algebra K F]
    [IsCurveOver K F] [Algebra.EssFiniteType K F] [Nonempty (Place K F)] :
    FiniteDimensional K (LSpace (0 : Divisor K F)) := by
  classical

  have hord : ∀ f : F, f ∈ LSpace (0 : Divisor K F) → f ≠ 0 →
      ∀ v : Place K F, v.ord f = 0 := by
    intro f hf hf0
    have hnn : ∀ v : Place K F, 0 ≤ v.ord f := by
      rcases (mem_lSpace_iff_ord).mp hf with h0 | h
      · exact absurd h0 hf0
      · intro v; simpa using h v
    obtain ⟨D, hDord, hDdeg⟩ :=
      HasPrincipalDivisors.exists_divisor (K := K) (F := F) f hf0
    have hdeg_sum : Divisor.degree D = D.sum (fun w n => n * (w.deg : ℤ)) := by
      simp [Divisor.degree, Finsupp.liftAddHom_apply, AddMonoidHom.coe_mulRight]
    have hdegpos : ∀ w : Place K F, 0 < (w.deg : ℤ) := by
      intro w
      haveI : Module.Finite K w.ResidueField := IsCurveOver.finiteResidue w
      exact_mod_cast Module.finrank_pos
    have hterm : ∀ w ∈ D.support, D w * (w.deg : ℤ) = 0 := by
      refine (Finset.sum_eq_zero_iff_of_nonneg ?_).mp ?_
      · intro w _
        exact mul_nonneg (hDord w ▸ hnn w) (le_of_lt (hdegpos w))
      · have h := hDdeg
        rw [hdeg_sum] at h
        exact h
    have hD0 : ∀ w : Place K F, D w = 0 := by
      intro w
      by_cases hw : w ∈ D.support
      · rcases mul_eq_zero.mp (hterm w hw) with h | h
        · exact h
        · exact absurd h (ne_of_gt (hdegpos w))
      · exact Finsupp.notMem_support_iff.mp hw
    intro v
    rw [← hDord v]; exact hD0 v

  obtain ⟨v₀⟩ := ‹Nonempty (Place K F)›
  have hmem : ∀ f : LSpace (0 : Divisor K F), (f : F) ∈ v₀.toValuationSubring := by
    intro f
    by_cases hf0 : (f : F) = 0
    · rw [hf0]; exact zero_mem _
    · obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible v₀.toValuationSubring
      obtain ⟨u, hu⟩ := v₀.exists_unit_mul_zpow hf0 hπ
      rw [hord f f.2 hf0 v₀, zpow_zero, mul_one] at hu
      rw [hu]; exact (u : v₀.toValuationSubring).2

  let φ : LSpace (0 : Divisor K F) →ₗ[K] v₀.ResidueField :=
    { toFun := fun f => IsLocalRing.residue _ (⟨f, hmem f⟩ : v₀.toValuationSubring)
      map_add' := by
        intro f g
        have h : (⟨((f + g : LSpace (0 : Divisor K F)) : F), hmem (f + g)⟩ :
            v₀.toValuationSubring) = ⟨f, hmem f⟩ + ⟨g, hmem g⟩ := rfl
        rw [h, map_add]
      map_smul' := by
        intro k f
        have h : (⟨((k • f : LSpace (0 : Divisor K F)) : F), hmem (k • f)⟩ :
            v₀.toValuationSubring) = algebraMap K v₀.toValuationSubring k * ⟨f, hmem f⟩ := by
          apply Subtype.ext
          show (k • (f : F)) = _
          rw [Algebra.smul_def]; rfl
        rw [h, map_mul]
        show algebraMap K v₀.ResidueField k * _ = k • _
        rw [Algebra.smul_def] }

  have hker : ∀ f : LSpace (0 : Divisor K F), φ f = 0 → f = 0 := by
    intro f hφf
    by_contra hf
    have hf0 : (f : F) ≠ 0 := fun h => hf (Subtype.ext h)
    obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible v₀.toValuationSubring
    obtain ⟨u, hu⟩ := v₀.exists_unit_mul_zpow hf0 hπ
    rw [hord f f.2 hf0 v₀, zpow_zero, mul_one] at hu
    have huf : (⟨f, hmem f⟩ : v₀.toValuationSubring) = (u : v₀.toValuationSubring) :=
      Subtype.ext hu
    have : IsUnit (φ f) := by
      show IsUnit (IsLocalRing.residue _ (⟨f, hmem f⟩ : v₀.toValuationSubring))
      rw [huf]
      exact (IsLocalRing.residue _).isUnit_map u.isUnit
    rw [hφf] at this
    exact this.ne_zero rfl

  haveI : Module.Finite K v₀.ResidueField := IsCurveOver.finiteResidue v₀
  exact FiniteDimensional.of_injective φ ((injective_iff_map_eq_zero φ).mpr hker)
