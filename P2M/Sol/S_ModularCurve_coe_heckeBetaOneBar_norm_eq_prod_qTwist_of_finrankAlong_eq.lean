import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.FunctionField
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.GradedAlgebra.Noetherian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.TotallySplit
import Mathlib.Tactic.Polynomial.Basic
import Mathlib
import Definitions.Def_ModularCurve_X1HeckeOperator
import Definitions.Def_ModularCurve_JqCoeff
import Definitions.Def_ModularCurve_PhiGen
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
namespace P2MW.S_ModularCurve_coe_heckeBetaOneBar_norm_eq_prod_qTwist_of_finrankAlong_eq

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 6400000

open AlgebraicCurve

theorem solution
    (L : Type*) [Field L] [Algebra ℚ L] (N ℓ : ℕ) [NeZero N] [NeZero ℓ]
    (hF : ModularCurve.jqModC L ∈ ModularCurve.laurentBaseChange L (ModularCurve.x1FunctionField N))
    (hβdef : ModularCurve.HeckeBetaOneDefined N ℓ)
    (hdeg : AlgebraicCurve.finrankAlong L (ModularCurve.heckeBetaOneBar L N ℓ) = ℓ)
    (ζ : Lˣ) (hζ : IsPrimitiveRoot (ζ : L) ℓ)
    (y : ↥(ModularCurve.laurentBaseChange L (ModularCurve.x1x0FunctionFieldC ℚ N (N * ℓ)))) :
    letI := AlgebraicCurve.algebraAlong (ModularCurve.heckeBetaOneBar L N ℓ)
    ((ModularCurve.heckeBetaOneBar L N ℓ
        (Algebra.norm (↥(ModularCurve.laurentBaseChange L (ModularCurve.x1FunctionField N))) y) :
          ↥(ModularCurve.laurentBaseChange L (ModularCurve.x1x0FunctionFieldC ℚ N (N * ℓ)))) : LaurentSeries L) =
      ∏ i : Fin ℓ, ModularCurve.qTwist (ζ ^ (i : ℕ)) ((y : ↥(ModularCurve.laurentBaseChange L
        (ModularCurve.x1x0FunctionFieldC ℚ N (N * ℓ)))) : LaurentSeries L) := by
  classical

  let F : IntermediateField L (LaurentSeries L) := ModularCurve.laurentBaseChange L (ModularCurve.x1FunctionField N)
  let F' : IntermediateField L (LaurentSeries L) :=
    ModularCurve.laurentBaseChange L (ModularCurve.x1x0FunctionFieldC ℚ N (N * ℓ))
  let β : ↥F →ₐ[L] ↥F' := ModularCurve.heckeBetaOneBar L N ℓ
  letI instAlg : Algebra ↥F ↥F' := AlgebraicCurve.algebraAlong β
  letI instMod : Module ↥F ↥F' := Algebra.toModule
  haveI : IsScalarTower L ↥F ↥F' := AlgebraicCurve.isScalarTower_along β
  change ((β (Algebra.norm ↥F y) : ↥F') : LaurentSeries L) =
    ∏ i : Fin ℓ, ModularCurve.qTwist (ζ ^ (i : ℕ)) ((y : ↥F') : LaurentSeries L)
  have hβcoe : ∀ x : ↥F, ((β x : ↥F') : LaurentSeries L) = ModularCurve.qExpand L ℓ (x : LaurentSeries L) :=
    fun x => ModularCurve.coe_heckeBetaOneBar N ℓ hβdef x
  have halg : ∀ x : ↥F, algebraMap ↥F ↥F' x = β x := fun _ => rfl

  haveI : FiniteDimensional ↥F ↥F' := Module.finite_of_finrank_pos (by
    change 0 < AlgebraicCurve.finrankAlong L β
    rw [hdeg]
    exact Nat.pos_of_ne_zero (NeZero.ne ℓ))
  haveI : CharZero L := charZero_of_injective_algebraMap (algebraMap ℚ L).injective
  haveI : PerfectField ↥F := PerfectField.ofCharZero
  haveI : Algebra.IsAlgebraic ↥F ↥F' := Algebra.IsAlgebraic.of_finite ↥F ↥F'
  haveI : Algebra.IsSeparable ↥F ↥F' := Algebra.IsAlgebraic.isSeparable_of_perfectField

  let Ω := AlgebraicClosure (LaurentSeries L)
  let ι : LaurentSeries L →+* Ω := algebraMap (LaurentSeries L) Ω
  have hι : Function.Injective ι := (algebraMap (LaurentSeries L) Ω).injective
  letI algFΩ : Algebra ↥F Ω :=
    (ι.comp ((algebraMap ↥F' (LaurentSeries L)).comp (β : ↥F →ₐ[L] ↥F').toRingHom)).toAlgebra
  have halgΩ : ∀ x : ↥F, algebraMap ↥F Ω x = ι ((β x : ↥F') : LaurentSeries L) := fun _ => rfl

  have hζℓ : ζ ^ ℓ = 1 := Units.ext (by rw [Units.val_pow_eq_pow_val, Units.val_one]; exact hζ.pow_eq_one)

  let σ : Fin ℓ → (↥F' →ₐ[↥F] Ω) := fun i =>
    { toFun := fun z => ι (ModularCurve.qTwist (ζ ^ (i : ℕ)) (z : LaurentSeries L))
      map_one' := by simp
      map_mul' := fun a b => by simp
      map_zero' := by simp
      map_add' := fun a b => by simp
      commutes' := fun x => by
        have hpow : (ζ ^ (i : ℕ)) ^ (ℓ : ℤ) = 1 := by
          rw [zpow_natCast, ← pow_mul, mul_comm, pow_mul, hζℓ, one_pow]
        rw [halgΩ, halg, hβcoe, ModularCurve.qTwist_qExpand, hpow, ModularCurve.qTwist_one_apply] }
  have hσ : ∀ i (z : ↥F'), σ i z = ι (ModularCurve.qTwist (ζ ^ (i : ℕ)) (z : LaurentSeries L)) :=
    fun _ _ => rfl

  let t : ↥F' := ModularCurve.heckeAlphaOneBar L N ℓ ⟨ModularCurve.jqModC L, hF⟩
  have ht : (t : LaurentSeries L) = ModularCurve.jqModC L := ModularCurve.coe_heckeAlphaOneBar N ℓ _
  have hjcoeff : (ModularCurve.jqModC L).coeff (-1) = 1 := by
    have h : (HahnSeries.single (-1 : ℤ) (1 : L) *
        HahnSeries.ofPowerSeries ℤ L (ModularCurve.jNum.map (Int.castRingHom L))).coeff (0 + (-1)) =
        1 * (HahnSeries.ofPowerSeries ℤ L (ModularCurve.jNum.map (Int.castRingHom L))).coeff 0 :=
      HahnSeries.coeff_single_mul_add
    rw [zero_add, one_mul] at h
    rw [ModularCurve.jqModC, h]
    have h0 : (HahnSeries.ofPowerSeries ℤ L (ModularCurve.jNum.map (Int.castRingHom L))).coeff ((0 : ℕ) : ℤ) =
        PowerSeries.coeff 0 (ModularCurve.jNum.map (Int.castRingHom L)) :=
      HahnSeries.ofPowerSeries_apply_coeff _ 0
    rw [Nat.cast_zero] at h0
    rw [h0, PowerSeries.coeff_map, PowerSeries.coeff_zero_eq_constantCoeff, ModularCurve.constantCoeff_jNum, map_one]
  have hinj : Function.Injective σ := by
    intro i j h
    have h1 : σ i t = σ j t := by rw [h]
    rw [hσ, hσ, ht] at h1
    have h2 := congrArg (fun f : LaurentSeries L => f.coeff (-1)) (hι h1)
    simp only [ModularCurve.qTwist_coeff, hjcoeff, mul_one] at h2

    have h3 : (ζ ^ (i : ℕ)) = ζ ^ (j : ℕ) := by
      have := Units.val_injective (by simpa using h2 : (((ζ ^ (i : ℕ)) ^ (-1 : ℤ) : Lˣ) : L) = (((ζ ^ (j : ℕ)) ^ (-1 : ℤ) : Lˣ) : L))
      simpa using this
    have h4 : ((ζ : L)) ^ (i : ℕ) = (ζ : L) ^ (j : ℕ) := by
      have := congrArg Units.val h3
      simpa [Units.val_pow_eq_pow_val] using this
    exact Fin.ext (hζ.pow_inj i.2 j.2 h4)

  have hcard : Fintype.card (↥F' →ₐ[↥F] Ω) = Fintype.card (Fin ℓ) := by
    rw [AlgHom.card ↥F ↥F' Ω, Fintype.card_fin]
    exact hdeg
  let e : Fin ℓ ≃ (↥F' →ₐ[↥F] Ω) :=
    Equiv.ofBijective σ ((Fintype.bijective_iff_injective_and_card σ).2 ⟨hinj, hcard.symm⟩)

  have key := Algebra.norm_eq_prod_embeddings ↥F Ω y
  apply hι
  rw [← halgΩ, key, map_prod, ← e.prod_comp]
  rfl
