import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.LinearAlgebra.ExteriorPower.Basis
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib
import Definitions.Def_NeronModelInfra_TopFormOrder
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
namespace P2MW.S_NeronModelInfra_TopFormOrder_topFormMap_iotaMulti_ne_zero_and_forall_exists_smul_eq

set_option autoImplicit false

universe u

open NeronModelInfra.TopFormOrder

namespace BenchLTopLine

theorem subsingleton_kaehler_of_isFractionRing (R K : Type u) [CommRing R] [IsDomain R] [Field K] [Algebra R K]
    [IsFractionRing R K] : Subsingleton (Ω[K⁄R]) := by
  haveI : IsLocalizedModule (nonZeroDivisors R) (KaehlerDifferential.map R R R K) :=
    KaehlerDifferential.isLocalizedModule_map R R K (nonZeroDivisors R)
  haveI : Subsingleton (Ω[R⁄R]) := KaehlerDifferential.subsingleton_of_surjective R R Function.surjective_id
  refine ⟨fun x y => ?_⟩
  obtain ⟨⟨mx, sx⟩, hx⟩ := IsLocalizedModule.surj (nonZeroDivisors R) (KaehlerDifferential.map R R R K) x
  obtain ⟨⟨my, sy⟩, hy⟩ := IsLocalizedModule.surj (nonZeroDivisors R) (KaehlerDifferential.map R R R K) y
  have hmx : mx = 0 := Subsingleton.elim _ _
  have hmy : my = 0 := Subsingleton.elim _ _
  simp only [hmx, hmy, map_zero] at hx hy
  have hux : IsUnit (algebraMap R K sx) := IsLocalization.map_units K sx
  have huy : IsUnit (algebraMap R K sy) := IsLocalization.map_units K sy
  have ex : x = 0 := by
    have : algebraMap R K sx • x = 0 := by rw [algebraMap_smul]; exact hx
    exact (hux.smul_left_cancel).mp (this.trans (smul_zero _).symm)
  have ey : y = 0 := by
    have : algebraMap R K sy • y = 0 := by rw [algebraMap_smul]; exact hy
    exact (huy.smul_left_cancel).mp (this.trans (smul_zero _).symm)
  rw [ex, ey]

theorem orderEmbedding_fin_eq_id {d : ℕ} (f : Fin d ↪o Fin d) : (f : Fin d → Fin d) = id := by
  have hs : Function.Surjective f := Finite.surjective_of_injective f.injective
  have h1 : Set.range (f : Fin d → Fin d) = Set.range (id : Fin d → Fin d) := by
    rw [Set.range_id, Set.range_eq_univ.mpr hs]
  exact (f.strictMono.range_inj strictMono_id).mp h1

end BenchLTopLine
theorem solution
    (R K O F : Type u) [CommRing R] [IsDomain R] [Field K] [Algebra R K] [IsFractionRing R K]
    [CommRing O] [IsDomain O] [Algebra R O] [Field F] [Algebra O F] [IsFractionRing O F]
    [Algebra K F] [Algebra R F] [IsScalarTower R O F] [IsScalarTower R K F]
    (d : ℕ) (b : Module.Basis (Fin d) O (Ω[O⁄R])) :
    letI := moduleAlong O F (⋀[F]^d (Ω[F⁄K]))
    topFormMap R K O F d (exteriorPower.ιMulti O d b) ≠ 0 ∧
      ∀ ω : ⋀[F]^d (Ω[F⁄K]), ∃ a : F, ω = a • topFormMap R K O F d (exteriorPower.ιMulti O d b) := by
  letI instO := moduleAlong O F (⋀[F]^d (Ω[F⁄K]))

  set v : Fin d → Ω[F⁄K] := fun i => KaehlerDifferential.map R K O F (b i) with hv
  have hρ : topFormMap R K O F d (exteriorPower.ιMulti O d b) = exteriorPower.ιMulti F d v := by
    show exteriorPower.alternatingMapLinearEquiv (ιMultiAlong R K O F d) (exteriorPower.ιMulti O d b) = _
    rw [exteriorPower.alternatingMapLinearEquiv_apply_ιMulti]
    rfl

  haveI : IsLocalizedModule (nonZeroDivisors O) (KaehlerDifferential.map R R O F) :=
    KaehlerDifferential.isLocalizedModule_map R O F (nonZeroDivisors O)
  let b₁ : Module.Basis (Fin d) F (Ω[F⁄R]) :=
    b.ofIsLocalizedModule F (nonZeroDivisors O) (KaehlerDifferential.map R R O F)
  have hinj : Function.Injective (KaehlerDifferential.map R K F F) := by
    haveI := BenchLTopLine.subsingleton_kaehler_of_isFractionRing R K
    rw [← LinearMap.ker_eq_bot, LinearMap.exact_iff.mp (KaehlerDifferential.exact_mapBaseChange_map R K F),
      LinearMap.range_eq_bot]
    refine LinearMap.ext fun x => ?_
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul a y => rw [Subsingleton.elim y 0, TensorProduct.tmul_zero, map_zero, LinearMap.zero_apply]
    | add x y hx hy => simp only [map_add, hx, hy, LinearMap.zero_apply, add_zero]
  let e : Ω[F⁄R] ≃ₗ[F] Ω[F⁄K] :=
    LinearEquiv.ofBijective (KaehlerDifferential.map R K F F) ⟨hinj, KaehlerDifferential.map_surjective R K F⟩
  let b₂ : Module.Basis (Fin d) F (Ω[F⁄K]) := b₁.map e
  have hcomp : ∀ x : Ω[O⁄R], KaehlerDifferential.map R K F F (KaehlerDifferential.map R R O F x) =
      KaehlerDifferential.map R K O F x := by
    intro x
    have hx : x ∈ Submodule.span O (Set.range (KaehlerDifferential.D R O)) := by
      rw [KaehlerDifferential.span_range_derivation]; trivial
    induction hx using Submodule.span_induction with
    | mem x hx =>
        obtain ⟨o, rfl⟩ := hx
        rw [KaehlerDifferential.map_D, KaehlerDifferential.map_D, KaehlerDifferential.map_D]
        rfl
    | zero => simp
    | add x y _ _ hx hy => rw [map_add, map_add, map_add, hx, hy]
    | smul o x _ hx =>
        rw [LinearMap.map_smul, LinearMap.map_smul, ← hx, ← algebraMap_smul F o (KaehlerDifferential.map R R O F x),
          LinearMap.map_smul, algebraMap_smul]
  have hb₂ : (b₂ : Fin d → Ω[F⁄K]) = v := by
    funext i
    simp only [b₂, b₁, Module.Basis.map_apply, Module.Basis.ofIsLocalizedModule_apply]
    exact hcomp (b i)

  let B := b₂.exteriorPower d
  let s₀ : Set.powersetCard (Fin d) d := ⟨Finset.univ, by simp [Set.powersetCard]⟩
  have hs : ∀ s : Set.powersetCard (Fin d) d, s = s₀ := by
    intro s
    apply Subtype.ext
    show s.val = Finset.univ
    exact Finset.eq_univ_of_card s.val (by rw [Fintype.card_fin]; exact s.prop)
  have hB : B s₀ = exteriorPower.ιMulti F d v := by
    rw [show B s₀ = exteriorPower.ιMulti_family F d b₂ s₀ from exteriorPower.basis_apply F d b₂ s₀]
    unfold exteriorPower.ιMulti_family
    rw [hb₂]
    congr 1
    funext i
    show v ((Set.powersetCard.ofFinEmbEquiv.symm s₀ : Fin d ↪o Fin d) i) = v i
    rw [BenchLTopLine.orderEmbedding_fin_eq_id]
    rfl
  rw [hρ]
  refine ⟨?_, fun ω => ?_⟩
  · rw [← hB]; exact B.ne_zero s₀
  · refine ⟨B.repr ω s₀, ?_⟩
    rw [← hB]
    conv_lhs => rw [← B.sum_repr ω]
    rw [Fintype.sum_eq_single s₀ (fun s hs' => absurd (hs s) hs')]
