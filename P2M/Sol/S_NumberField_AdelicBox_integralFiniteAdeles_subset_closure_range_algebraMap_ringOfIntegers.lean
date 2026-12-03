import Definitions.Def_NumberField_AdelicBox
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
namespace P2MW.S_NumberField_AdelicBox_integralFiniteAdeles_subset_closure_range_algebraMap_ringOfIntegers

open NumberField NumberField.AdelicBox IsDedekindDomain Filter Topology MonoidWithZeroHom
open scoped Classical nonZeroDivisors Topology

noncomputable section

theorem solution (F : Type) [Field F] [NumberField F] :
    integralFiniteAdeles (𝓞 F) F
      ⊆ closure (Set.range (algebraMap (𝓞 F) (FiniteAdeleRing (𝓞 F) F))) := by
  intro z hz
  rw [mem_closure_iff_nhds]
  intro U hU
  have hUS : U ∩ integralFiniteAdeles (𝓞 F) F ∈ 𝓝 z :=
    Filter.inter_mem hU ((isOpen_integralFiniteAdeles F).mem_nhds hz)
  obtain ⟨z', hz'⟩ := RestrictedProduct.exists_structureMap_eq_of_forall
    (R := fun v : HeightOneSpectrum (𝓞 F) => v.adicCompletion F)
    (A := fun v => (v.adicCompletionIntegers F : Set (v.adicCompletion F))) hz
  have hemb := RestrictedProduct.isEmbedding_structureMap
    (R := fun v : HeightOneSpectrum (𝓞 F) => v.adicCompletion F)
    (A := fun v => (v.adicCompletionIntegers F : Set (v.adicCompletion F)))
    (𝓕 := Filter.cofinite)
  have hpull : RestrictedProduct.structureMap _ _ _ ⁻¹' (U ∩ integralFiniteAdeles (𝓞 F) F)
      ∈ 𝓝 z' := by
    rw [hemb.nhds_eq_comap, hz']; exact Filter.preimage_mem_comap hUS
  rw [nhds_pi, Filter.mem_pi] at hpull
  obtain ⟨T, hTfin, W, hW, hWsub⟩ := hpull

  have hWγ : ∀ v ∈ T, ∃ γ : WithZero (Multiplicative ℤ), γ ≠ 0 ∧
      ∀ w : v.adicCompletionIntegers F,
        Valued.v ((w : v.adicCompletion F) - (z' v : v.adicCompletion F)) < γ → w ∈ W v := by
    intro v _
    have hWv : W v ∈ 𝓝 (z' v) := hW v
    rw [nhds_subtype] at hWv
    obtain ⟨O, hO, hOW⟩ := hWv
    obtain ⟨γ₀, hγ₀⟩ := Valued.mem_nhds.mp hO
    refine ⟨ValueGroup₀.embedding γ₀.1, ValueGroup₀.embedding_unit_ne_zero γ₀, fun w hw => ?_⟩
    refine hOW (hγ₀ ?_)
    simp only [Set.mem_setOf_eq]
    rwa [Valuation.restrict_lt_iff_lt_embedding]
  choose γ hγne hγ using hWγ

  have hNv : ∀ v (hv : v ∈ T), ∃ r : 𝓞 F, r ≠ 0 ∧ v.intValuation r < γ v hv := by
    intro v hv
    obtain ⟨m, hm⟩ := WithZero.ne_zero_iff_exists.mp (hγne v hv)
    obtain ⟨π, hπI, hπ0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot v.ne_bot
    obtain ⟨k, hk⟩ := WithZero.ne_zero_iff_exists.mp (v.intValuation_ne_zero π hπ0)
    have hk_le : Multiplicative.toAdd k ≤ -1 := by
      have hlt : v.intValuation π < 1 :=
        (HeightOneSpectrum.intValuation_lt_one_iff_mem v π).mpr hπI
      rw [← hk, ← WithZero.coe_one, WithZero.coe_lt_coe] at hlt
      have := Multiplicative.toAdd_lt.mpr hlt
      rw [toAdd_one] at this; omega
    let N : ℕ := (1 - Multiplicative.toAdd m).toNat + 1
    refine ⟨π ^ N, pow_ne_zero _ hπ0, ?_⟩
    rw [map_pow, ← hk, ← WithZero.coe_pow, ← hm, WithZero.coe_lt_coe,
      ← Multiplicative.toAdd_lt, toAdd_pow, nsmul_eq_mul]
    have hN1 : (1 : ℤ) ≤ (N : ℤ) := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr (Nat.succ_ne_zero _)
    have hNm : (N : ℤ) ≥ 1 - Multiplicative.toAdd m := by
      simp only [N]; push_cast
      rcases le_or_gt (1 - Multiplicative.toAdd m) 0 with hle | hgt
      · simp only [Int.toNat_of_nonpos hle]; omega
      · rw [Int.toNat_of_nonneg hgt.le]; omega
    calc (N : ℤ) * Multiplicative.toAdd k
        ≤ (N : ℤ) * (-1) := by nlinarith [hk_le, hN1]
      _ = -(N : ℤ) := by ring
      _ ≤ Multiplicative.toAdd m - 1 := by linarith [hNm]
      _ < Multiplicative.toAdd m := by omega
  choose r hr0 hrval using hNv
  let Tf := hTfin.toFinset
  have hTmem : ∀ v ∈ Tf, v ∈ T := fun v hv => hTfin.mem_toFinset.mp hv
  set s : 𝓞 F := ∏ v ∈ Tf.attach, r v.1 (hTmem v.1 v.2) with hs_def
  have hs_ne : s ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun v _ => hr0 v.1 (hTmem v.1 v.2))
  have hsval : ∀ v (hv : v ∈ T), v.intValuation s < γ v hv := by
    intro v hv
    have hvTf : v ∈ Tf := hTfin.mem_toFinset.mpr hv
    rw [hs_def, map_prod]
    have hmem : (⟨v, hvTf⟩ : {x // x ∈ Tf}) ∈ Tf.attach := Finset.mem_attach _ _
    calc (∏ w ∈ Tf.attach, v.intValuation (r w.1 (hTmem w.1 w.2)))
        ≤ v.intValuation (r v (hTmem v hvTf)) := by
          rw [← Finset.mul_prod_erase _ _ hmem]
          exact mul_le_of_le_one_right zero_le'
            (Finset.prod_le_one (fun w _ => zero_le') (fun w _ => v.intValuation_le_one _))
      _ < γ v hv := hrval v (hTmem v hvTf)

  obtain ⟨a, ha⟩ := exists_forall_valued_sub_le (R := 𝓞 F) (K := F) hz hs_ne
  refine ⟨algebraMap (𝓞 F) (FiniteAdeleRing (𝓞 F) F) a, ?_, a, rfl⟩
  have hιa_S : ∀ w : HeightOneSpectrum (𝓞 F),
      (algebraMap (𝓞 F) (FiniteAdeleRing (𝓞 F) F) a) w ∈
        (w.adicCompletionIntegers F : Set (w.adicCompletion F)) :=
    fun w => algebraMap_mem_adicCompletionIntegers (𝓞 F) F w a
  obtain ⟨a', ha'⟩ := RestrictedProduct.exists_structureMap_eq_of_forall
    (R := fun v : HeightOneSpectrum (𝓞 F) => v.adicCompletion F)
    (A := fun v => (v.adicCompletionIntegers F : Set (v.adicCompletion F))) hιa_S
  suffices h : a' ∈ T.pi W by
    have := hWsub h; rw [Set.mem_preimage, ha'] at this; exact this.1
  intro v hv
  apply hγ v hv
  have ha'v : (a' v : v.adicCompletion F)
      = (algebraMap (𝓞 F) (FiniteAdeleRing (𝓞 F) F) a) v := by rw [← ha']; rfl
  have hz'v : (z' v : v.adicCompletion F) = z v := by rw [← hz']; rfl
  rw [ha'v, hz'v]
  calc Valued.v ((algebraMap (𝓞 F) (FiniteAdeleRing (𝓞 F) F) a) v - z v)
      = Valued.v (z v - algebraMap F (v.adicCompletion F) (algebraMap (𝓞 F) F a)) := by
        rw [Valuation.map_sub_swap]; congr 2
    _ ≤ Valued.v (algebraMap F (v.adicCompletion F) (algebraMap (𝓞 F) F s)) := ha v
    _ < γ v hv := by rw [valued_algebraMap]; exact hsval v hv
