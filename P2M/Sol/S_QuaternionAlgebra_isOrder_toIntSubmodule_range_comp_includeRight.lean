import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_QuaternionAlgebra_Order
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
namespace P2MW.S_QuaternionAlgebra_isOrder_toIntSubmodule_range_comp_includeRight

set_option autoImplicit false

open scoped Quaternion TensorProduct
open IsDedekindDomain NumberField

namespace A1ix

theorem includeRight_injective (O : Type*) [Ring O] [Module.Free ℤ O] :
    Function.Injective (Algebra.TensorProduct.includeRight : O →ₐ[ℤ] ℚ ⊗[ℤ] O) := by
  have h1 : Function.Injective ((Algebra.linearMap ℤ ℚ).rTensor O) :=
    Module.Flat.rTensor_preserves_injective_linearMap _ (fun x y hxy => by
      have : ((x : ℤ) : ℚ) = ((y : ℤ) : ℚ) := hxy
      exact_mod_cast this)
  have h2 : Function.Injective (TensorProduct.lid ℤ O).symm := (TensorProduct.lid ℤ O).symm.injective
  have heq : ∀ o : O, (Algebra.TensorProduct.includeRight : O →ₐ[ℤ] ℚ ⊗[ℤ] O) o =
      ((Algebra.linearMap ℤ ℚ).rTensor O) ((TensorProduct.lid ℤ O).symm o) := fun o => by
    simp [Algebra.TensorProduct.includeRight_apply, LinearMap.rTensor_tmul]
  intro x y hxy
  rw [heq, heq] at hxy
  exact h2 (h1 hxy)

theorem span_range_includeRight (O : Type*) [Ring O] :
    Submodule.span ℚ (Set.range (Algebra.TensorProduct.includeRight : O →ₐ[ℤ] ℚ ⊗[ℤ] O)) = ⊤ := by
  refine top_unique fun x _ => ?_
  induction x using TensorProduct.induction_on with
  | zero => exact Submodule.zero_mem _
  | tmul q o =>
    have : q ⊗ₜ[ℤ] o = q • ((Algebra.TensorProduct.includeRight : O →ₐ[ℤ] ℚ ⊗[ℤ] O) o) := by
      rw [Algebra.TensorProduct.includeRight_apply, TensorProduct.smul_tmul', smul_eq_mul, mul_one]
    rw [this]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨o, rfl⟩)
  | add x y hx hy => exact Submodule.add_mem _ (hx trivial) (hy trivial)

end A1ix

open A1ix in
theorem solution
    (O : Type*) [Ring O] [Module.Free ℤ O] [Module.Finite ℤ O]
    {a b : ℚ} (e : ℚ ⊗[ℤ] O ≃ₐ[ℚ] ℍ[ℚ, a, b]) :
    Function.Injective
        ((e : ℚ ⊗[ℤ] O →+* ℍ[ℚ, a, b]).comp
          (Algebra.TensorProduct.includeRight : O →ₐ[ℤ] ℚ ⊗[ℤ] O).toRingHom) ∧
      QuaternionAlgebra.IsOrder (AddSubgroup.toIntSubmodule
        ((e : ℚ ⊗[ℤ] O →+* ℍ[ℚ, a, b]).comp
          (Algebra.TensorProduct.includeRight : O →ₐ[ℤ] ℚ ⊗[ℤ] O).toRingHom).range.toAddSubgroup) := by
  classical
  set θ : O →+* ℍ[ℚ, a, b] := (e : ℚ ⊗[ℤ] O →+* ℍ[ℚ, a, b]).comp
      (Algebra.TensorProduct.includeRight : O →ₐ[ℤ] ℚ ⊗[ℤ] O).toRingHom with hθ
  have hθapp : ∀ o, θ o = e ((Algebra.TensorProduct.includeRight : O →ₐ[ℤ] ℚ ⊗[ℤ] O) o) := fun _ => rfl
  have hinj : Function.Injective θ := fun x y hxy => by
    rw [hθapp, hθapp] at hxy
    exact includeRight_injective O (e.injective hxy)
  refine ⟨hinj, ?_⟩
  set Λ : Submodule ℤ ℍ[ℚ, a, b] := AddSubgroup.toIntSubmodule θ.range.toAddSubgroup with hΛ
  have hmemΛ : ∀ x, x ∈ Λ ↔ x ∈ Set.range θ := fun x => by
    rw [hΛ]; exact ⟨fun ⟨o, ho⟩ => ⟨o, ho⟩, fun ⟨o, ho⟩ => ⟨o, ho⟩⟩

  have hΛmap : Λ = Submodule.map (θ.toIntLinearMap) ⊤ := by
    ext x
    rw [hmemΛ, Submodule.map_top, LinearMap.mem_range]
    rfl
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact (hmemΛ 1).mpr ⟨1, map_one θ⟩
  · intro x y hx hy
    obtain ⟨u, rfl⟩ := (hmemΛ x).mp hx
    obtain ⟨w, rfl⟩ := (hmemΛ y).mp hy
    exact (hmemΛ _).mpr ⟨u * w, map_mul θ u w⟩
  ·
    refine top_unique ?_
    have hsub : (e.toLinearMap : ℚ ⊗[ℤ] O →ₗ[ℚ] ℍ[ℚ, a, b]) ''
        Set.range (Algebra.TensorProduct.includeRight : O →ₐ[ℤ] ℚ ⊗[ℤ] O) ⊆ (Λ : Set ℍ[ℚ, a, b]) := by
      rintro _ ⟨_, ⟨o, rfl⟩, rfl⟩
      exact (hmemΛ _).mpr ⟨o, rfl⟩
    calc (⊤ : Submodule ℚ ℍ[ℚ, a, b])
        = Submodule.map (e.toLinearMap : ℚ ⊗[ℤ] O →ₗ[ℚ] ℍ[ℚ, a, b]) ⊤ := by
          rw [Submodule.map_top, LinearMap.range_eq_top.mpr e.surjective]
      _ = Submodule.span ℚ ((e.toLinearMap : ℚ ⊗[ℤ] O →ₗ[ℚ] ℍ[ℚ, a, b]) ''
            Set.range (Algebra.TensorProduct.includeRight : O →ₐ[ℤ] ℚ ⊗[ℤ] O)) := by
          rw [← span_range_includeRight O, Submodule.map_span]
      _ ≤ Submodule.span ℚ (Λ : Set ℍ[ℚ, a, b]) := Submodule.span_mono hsub
  · rw [hΛmap]
    exact Submodule.FG.map _ Module.Finite.fg_top
