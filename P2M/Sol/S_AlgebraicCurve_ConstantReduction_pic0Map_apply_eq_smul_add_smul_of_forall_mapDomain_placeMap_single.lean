import Definitions.Def_AlgebraicCurve_ConstantReduction
import Mathlib.RingTheory.HopfAlgebra.Basic
import Definitions.Def_AlgebraicCurve_BaseChangeGalois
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
namespace P2MW.S_AlgebraicCurve_ConstantReduction_pic0Map_apply_eq_smul_add_smul_of_forall_mapDomain_placeMap_single

set_option autoImplicit false

open AlgebraicCurve

theorem solution
    {L : Type*} [Field L] {A : ValuationSubring L}
    {F : Type*} [Field F] [Algebra L F]
    {Fbar : Type*} [Field Fbar] [Algebra (IsLocalRing.ResidueField ↥A) Fbar]
    (𝓡 : ConstantReduction A F Fbar)
    (T : Divisor L F →+ Divisor L F)
    (hT0 : ∀ D : Divisor L F, D ∈ Divisor.degZero (K := L) (F := F) → T D ∈ Divisor.degZero (K := L) (F := F))
    (TJ : Pic0 L F → Pic0 L F)
    (hTJ : ∀ D : Divisor.degZero (K := L) (F := F), TJ (Pic0.mk D) = Pic0.mk ⟨T (D : Divisor L F), hT0 D D.2⟩)
    (g : SemilinearAut (IsLocalRing.ResidueField ↥A) Fbar) (ℓ : ℕ)
    (hplace : ∀ P : Place L F, Finsupp.mapDomain 𝓡.placeMap (T (Finsupp.single P 1)) =
      Finsupp.single (g • 𝓡.placeMap P) 1 + ℓ • Finsupp.single (g⁻¹ • 𝓡.placeMap P) 1) :
    ∀ c : Pic0 L F, 𝓡.pic0Map (TJ c) = g • 𝓡.pic0Map c + ℓ • (g⁻¹ • 𝓡.pic0Map c) := by
  classical

  have key : 𝓡.divMap.comp T =
      (DistribSMul.toAddMonoidHom (Divisor (IsLocalRing.ResidueField ↥A) Fbar) g).comp 𝓡.divMap +
        ℓ • ((DistribSMul.toAddMonoidHom (Divisor (IsLocalRing.ResidueField ↥A) Fbar) g⁻¹).comp 𝓡.divMap) := by
    apply Finsupp.addHom_ext
    intro P n
    have hs : Finsupp.single P n = n • Finsupp.single P (1 : ℤ) := by rw [Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [hs, map_zsmul, map_zsmul]
    congr 1
    show 𝓡.divMap (T (Finsupp.single P 1)) =
      g • 𝓡.divMap (Finsupp.single P 1) + ℓ • (g⁻¹ • 𝓡.divMap (Finsupp.single P 1))
    rw [𝓡.divMap_apply, 𝓡.divMap_apply, Finsupp.mapDomain_single, hplace P, SemilinearAut.smul_single,
      SemilinearAut.smul_single]
  have hdiv : ∀ D : Divisor L F, Finsupp.mapDomain 𝓡.placeMap (T D) =
      g • Finsupp.mapDomain 𝓡.placeMap D + ℓ • (g⁻¹ • Finsupp.mapDomain 𝓡.placeMap D) := by
    intro D
    have := congrArg (fun f : Divisor L F →+ Divisor (IsLocalRing.ResidueField ↥A) Fbar => f D) key
    exact this

  intro c
  obtain ⟨D, rfl⟩ := Pic0.mk_surjective c
  rw [hTJ, 𝓡.pic0Map_mk, 𝓡.pic0Map_mk, SemilinearAut.pic0_smul_mk, SemilinearAut.pic0_smul_mk]
  have hD : (𝓡.degZeroMap ⟨T (D : Divisor L F), hT0 D D.2⟩ : Divisor.degZero (K := IsLocalRing.ResidueField ↥A) (F := Fbar)) =
      SemilinearAut.degZeroSMulHom g (𝓡.degZeroMap D) + ℓ • SemilinearAut.degZeroSMulHom g⁻¹ (𝓡.degZeroMap D) := by
    apply Subtype.ext
    simp only [𝓡.coe_degZeroMap, SemilinearAut.coe_degZeroSMulHom, AddSubgroup.coe_add, AddSubgroup.coe_nsmul]
    exact hdiv D
  rw [hD]
  show QuotientAddGroup.mk' _ _ = QuotientAddGroup.mk' _ _ + ℓ • QuotientAddGroup.mk' _ _
  rw [map_add, map_nsmul]
