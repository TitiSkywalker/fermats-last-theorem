import Definitions.Def_ModularCurve_FullLevelJacobian
import Definitions.Def_ModularCurve_JZeroSemistableSpecialization
import Mathlib.RingTheory.PiTensorProduct
import Definitions.Def_AlgebraicCurve_GluedPic0Functoriality
import Definitions.Def_CuspidalType_IsCuspidalOfType
import Definitions.Def_HeckeGalois_EichlerShimura
import Definitions.Def_ModularCurve_ComponentGroup
import Definitions.Def_ModularCurve_JqCoeff
import Definitions.Def_ModularCurve_XHOperators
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
import Definitions.Def_ModularCurve_UVCrossingModel
namespace P2MW.S_ModularCurve_FullLevel_exists_mul_mem_eq_sum_smul_of_adjoin_sup_eq_top_of_fractionRing

set_option autoImplicit false

open AlgebraicCurve ModularCurve ModularCurve.FullLevel IsLocalRing CongruenceSubgroup ModularCurve.UVCrossingModel
open scoped MatrixGroups

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

set_option synthInstance.maxHeartbeats 1600000 in
set_option maxHeartbeats 3200000 in

theorem solution
    (q : ℕ) [Fact q.Prime] (M' : ℕ) [NeZero M']
    (k₀ : IntermediateField ℚ (AlgebraicClosure ℚ)) :
    letI : Algebra ↥k₀ ↥(fieldBar q M') :=
      ((algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')).comp (algebraMap ↥k₀ (AlgebraicClosure ℚ))).toAlgebra
    ∀ (F₀ : IntermediateField ↥k₀ ↥(fieldBar q M')),

      (IntermediateField.adjoin ↥k₀ (Set.range (algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M'))) ⊔ F₀ = ⊤) →

      (∀ (K' : IntermediateField ↥k₀ (AlgebraicClosure ℚ)), FiniteDimensional ↥k₀ ↥K' →
        ∀ (m : ℕ) (c : Fin m → (AlgebraicClosure ℚ)) (a : Fin m → ↥(fieldBar q M')), (∀ i, a i ∈ IntermediateField.adjoin ↥k₀ (⇑(algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')) '' (↑K' : Set (AlgebraicClosure ℚ))) ⊔ F₀) →
          LinearIndependent ↥K' c → ∑ i, algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M') (c i) * a i = 0 → ∀ i, a i = 0) →
    ∀ (O : Subring ↥F₀),
      (∀ f : ↥F₀, ∃ g h : ↥F₀, g ∈ O ∧ h ∈ O ∧ h ≠ 0 ∧ f * h = g) →
    ∀ (𝒩₀ : Subring ↥(fieldBar q M')),
      (∀ f : ↥(fieldBar q M'), f ∈ 𝒩₀ ↔ ∃ hf : f ∈ F₀, (⟨f, hf⟩ : ↥F₀) ∈ O) →
      ∀ f : ↥(fieldBar q M'), ∃ (n : ℕ) (c : Fin n → AlgebraicClosure ℚ) (a : Fin n → ↥𝒩₀) (b : ↥𝒩₀),
        (b : ↥(fieldBar q M')) ≠ 0 ∧ f * (b : ↥(fieldBar q M')) = ∑ i, c i • ((a i : ↥𝒩₀) : ↥(fieldBar q M')) := by
  intro F₀ hK1 hLD O hO 𝒩₀ h𝒩₀ f
  classical
  letI : Algebra ↥k₀ ↥(fieldBar q M') :=
    ((algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')).comp (algebraMap ↥k₀ (AlgebraicClosure ℚ))).toAlgebra
  let φ : AlgebraicClosure ℚ →ₐ[↥k₀] ↥(fieldBar q M') :=
    { toRingHom := algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M'), commutes' := fun _ => rfl }
  have hφ : ∀ c, φ c = algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M') c := fun c => rfl
  set E₁ : IntermediateField ↥k₀ ↥(fieldBar q M') :=
    IntermediateField.adjoin ↥k₀ (Set.range (algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M'))) with hE₁

  have hE₁le : E₁ ≤ φ.fieldRange := by
    rw [hE₁, IntermediateField.adjoin_le_iff]
    rintro _ ⟨c, rfl⟩
    exact ⟨c, rfl⟩
  have hE₁mem : ∀ e : ↥(fieldBar q M'), e ∈ E₁ → ∃ c : AlgebraicClosure ℚ, algebraMap _ _ c = e := by
    intro e he
    obtain ⟨c, hc⟩ := AlgHom.mem_fieldRange.mp (hE₁le he)
    exact ⟨c, hc⟩
  haveI hE₁alg : Algebra.IsAlgebraic ↥k₀ ↥E₁ := by
    refine ⟨fun x => ?_⟩
    obtain ⟨c, hc⟩ := hE₁mem x x.2
    have hcalg : IsAlgebraic ↥k₀ c :=
      IsAlgebraic.extendScalars (R := ℚ) (algebraMap ℚ ↥k₀).injective ((AlgebraicClosure.isAlgebraic ℚ).isAlgebraic c)
    have : IsAlgebraic ↥k₀ (x : ↥(fieldBar q M')) := by rw [← hc, ← hφ]; exact hcalg.algHom φ
    exact IntermediateField.isAlgebraic_iff.mpr this

  let P : ↥(fieldBar q M') → Prop := fun g =>
    ∃ b : ↥(fieldBar q M'), b ∈ 𝒩₀ ∧ b ≠ 0 ∧ g * b ∈ Submodule.span (AlgebraicClosure ℚ) (𝒩₀ : Set ↥(fieldBar q M'))

  have hmul : ∀ z : ↥(fieldBar q M'), z ∈ Submodule.span (AlgebraicClosure ℚ) (𝒩₀ : Set ↥(fieldBar q M')) →
      ∀ b : ↥(fieldBar q M'), b ∈ 𝒩₀ → z * b ∈ Submodule.span (AlgebraicClosure ℚ) (𝒩₀ : Set ↥(fieldBar q M')) := by
    intro z hz b hb
    induction hz using Submodule.span_induction with
    | mem x hx => exact Submodule.subset_span (𝒩₀.mul_mem hx hb)
    | zero => rw [zero_mul]; exact Submodule.zero_mem _
    | add x y _ _ hx hy => rw [add_mul]; exact Submodule.add_mem _ hx hy
    | smul a x _ hx => rw [smul_mul_assoc]; exact Submodule.smul_mem _ a hx
  have hPadd : ∀ g g' : ↥(fieldBar q M'), P g → P g' → P (g + g') := by
    rintro g g' ⟨b, hb, hb0, hgb⟩ ⟨b', hb', hb0', hgb'⟩
    refine ⟨b * b', 𝒩₀.mul_mem hb hb', mul_ne_zero hb0 hb0', ?_⟩
    have : (g + g') * (b * b') = (g * b) * b' + (g' * b') * b := by ring
    rw [this]
    exact Submodule.add_mem _ (hmul _ hgb _ hb') (hmul _ hgb' _ hb)
  have hPmul : ∀ e : ↥(fieldBar q M'), e ∈ E₁.toSubalgebra → ∀ g : ↥(fieldBar q M'), g ∈ F₀.toSubalgebra → P (e * g) := by
    intro e he g hg
    obtain ⟨c, rfl⟩ := hE₁mem e he
    obtain ⟨g₁, h₁, hg₁O, hh₁O, hh₁0, hgh⟩ := hO ⟨g, hg⟩
    refine ⟨(h₁ : ↥(fieldBar q M')), (h𝒩₀ _).mpr ⟨h₁.2, by simpa using hh₁O⟩,
      fun h0 => hh₁0 (Subtype.ext (by simpa using h0)), ?_⟩
    have hval : g * (h₁ : ↥(fieldBar q M')) = (g₁ : ↥(fieldBar q M')) := by
      have := congrArg Subtype.val hgh; simpa using this
    rw [mul_assoc, hval, ← Algebra.smul_def]
    exact Submodule.smul_mem _ c (Submodule.subset_span ((h𝒩₀ _).mpr ⟨g₁.2, by simpa using hg₁O⟩))

  have hfmem : f ∈ (E₁.toSubalgebra ⊔ F₀.toSubalgebra) := by
    rw [← IntermediateField.sup_toSubalgebra_of_isAlgebraic E₁ F₀ (Or.inl hE₁alg), hE₁, hK1]
    trivial
  have hfP : P f := by
    rw [← Subalgebra.mem_toSubmodule, ← Subalgebra.mul_toSubmodule] at hfmem
    refine Submodule.mul_induction_on hfmem (fun e he g hg => hPmul e he g hg) (fun x y hx hy => hPadd x y hx hy)
  obtain ⟨b, hb, hb0, hfb⟩ := hfP
  obtain ⟨n, c, a, hsum⟩ := Submodule.mem_span_set'.mp hfb
  refine ⟨n, c, fun i => ⟨(a i : ↥(fieldBar q M')), (a i).2⟩, ⟨b, hb⟩, hb0, ?_⟩
  rw [← hsum]
