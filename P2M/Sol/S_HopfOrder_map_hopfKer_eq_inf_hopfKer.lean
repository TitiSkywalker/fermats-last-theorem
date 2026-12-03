import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Flat.Domain
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib
import Definitions.Def_HopfAlgebra_HopfKer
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
namespace P2MW.S_HopfOrder_map_hopfKer_eq_inf_hopfKer

set_option autoImplicit false
set_option maxHeartbeats 800000

open scoped TensorProduct

theorem solution
    {R : Type*} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
    {A : Type*} [CommRing A] [HopfAlgebra K A] [Algebra R A] [IsScalarTower R K A]
    {Ā : Type*} [CommRing Ā] [HopfAlgebra K Ā] [Algebra R Ā] [IsScalarTower R K Ā]
    (S : Subalgebra R A)
    {H : Type*} [CommRing H] [HopfAlgebra R H] [Module.Free R H]
    (e : H →ₐ[R] A) (he : Function.Injective e) (heS : e.range = S)
    (he_comul : ∀ h : H, Coalgebra.comul (R := K) (e h) =
        Algebra.TensorProduct.productMap
          (((Algebra.TensorProduct.includeLeft : A →ₐ[K] A ⊗[K] A).restrictScalars R).comp e)
          (((Algebra.TensorProduct.includeRight : A →ₐ[K] A ⊗[K] A).restrictScalars R).comp e)
          (Coalgebra.comul (R := R) h))
    (π : A →ₐc[K] Ā)
    {Hbar : Type*} [CommRing Hbar] [HopfAlgebra R Hbar] [Module.Free R Hbar]
    (q : H →ₐc[R] Hbar) (ebar : Hbar →ₐ[R] Ā) (hebar : Function.Injective ebar)
    (hsq : ∀ h : H, ebar (q h) = π (e h)) :
    (HopfAlgebra.hopfKer q).map e = S ⊓ (HopfAlgebra.hopfKer π).restrictScalars R := by
  classical

  obtain ⟨Φ, hΦdef⟩ : ∃ Φ : H ⊗[R] Hbar →ₐ[R] A ⊗[K] Ā, Φ =
      Algebra.TensorProduct.productMap
        (((Algebra.TensorProduct.includeLeft : A →ₐ[K] A ⊗[K] Ā).restrictScalars R).comp e)
        (((Algebra.TensorProduct.includeRight : Ā →ₐ[K] A ⊗[K] Ā).restrictScalars R).comp ebar) :=
    ⟨_, rfl⟩
  have hΦ_tmul : ∀ (x : H) (y : Hbar), Φ (x ⊗ₜ[R] y) = e x ⊗ₜ[K] ebar y := by
    intro x y
    rw [hΦdef, Algebra.TensorProduct.productMap_apply_tmul]
    simp only [AlgHom.coe_comp, AlgHom.coe_restrictScalars', Function.comp_apply,
      Algebra.TensorProduct.includeLeft_apply, Algebra.TensorProduct.includeRight_apply,
      Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]

  have hsquare : ∀ h : H, HopfAlgebra.coaction π (e h) = Φ (HopfAlgebra.coaction q h) := by
    intro h
    have hmaps :
        ((Algebra.TensorProduct.map (AlgHom.id K A) (π : A →ₐ[K] Ā)).restrictScalars R).comp
          (Algebra.TensorProduct.productMap
            (((Algebra.TensorProduct.includeLeft : A →ₐ[K] A ⊗[K] A).restrictScalars R).comp e)
            (((Algebra.TensorProduct.includeRight : A →ₐ[K] A ⊗[K] A).restrictScalars R).comp e))
        = Φ.comp (Algebra.TensorProduct.map (AlgHom.id R H) (q : H →ₐ[R] Hbar)) := by
      ext x
      · simp [hΦ_tmul]
      · simp [hΦ_tmul, hsq]
    have happ := AlgHom.congr_fun hmaps (Coalgebra.comul (R := R) h)
    simp only [AlgHom.comp_apply, AlgHom.restrictScalars_apply] at happ
    rw [HopfAlgebra.coaction_apply, HopfAlgebra.coaction_apply, he_comul]
    exact happ

  have hΦinj : Function.Injective Φ := by
    obtain ⟨⟨ιH, bH⟩⟩ := Module.Free.exists_basis (R := R) (M := H)
    obtain ⟨⟨ιB, bB⟩⟩ := Module.Free.exists_basis (R := R) (M := Hbar)
    have hu : LinearIndependent K (fun i => e (bH i)) :=
      (LinearIndependent.iff_fractionRing R K).mp
        (bH.linearIndependent.map' e.toLinearMap (LinearMap.ker_eq_bot.mpr he))
    have hw : LinearIndependent K (fun j => ebar (bB j)) :=
      (LinearIndependent.iff_fractionRing R K).mp
        (bB.linearIndependent.map' ebar.toLinearMap (LinearMap.ker_eq_bot.mpr hebar))

    have hT' := (LinearIndependent.iff_fractionRing R K).mpr (hu.tmul_of_isDomain hw)
    have hT : LinearIndependent R (fun ij : ιH × ιB => e (bH ij.1) ⊗ₜ[K] ebar (bB ij.2)) := by
      exact hT'
    have hfam : (Φ.toLinearMap ∘ (bH.tensorProduct bB) : ιH × ιB → A ⊗[K] Ā) =
        fun ij => e (bH ij.1) ⊗ₜ[K] ebar (bB ij.2) := by
      funext ij
      simp only [Function.comp_apply, Module.Basis.tensorProduct_apply', AlgHom.toLinearMap_apply,
        hΦ_tmul]
    intro x y hxy
    have key : Φ.toLinearMap (Finsupp.linearCombination R (bH.tensorProduct bB)
          ((bH.tensorProduct bB).repr x)) =
        Φ.toLinearMap (Finsupp.linearCombination R (bH.tensorProduct bB)
          ((bH.tensorProduct bB).repr y)) := by
      simpa only [Module.Basis.linearCombination_repr, AlgHom.toLinearMap_apply] using hxy
    rw [Finsupp.apply_linearCombination, Finsupp.apply_linearCombination, hfam] at key
    exact (bH.tensorProduct bB).repr.injective
      ((linearIndependent_iff_injective_finsuppLinearCombination.mp hT) key)

  ext a
  simp only [Subalgebra.mem_map, Algebra.mem_inf, Subalgebra.mem_restrictScalars,
    HopfAlgebra.mem_hopfKer_iff]
  constructor
  · rintro ⟨h, hh, rfl⟩
    refine ⟨?_, ?_⟩
    · rw [← heS]; exact e.mem_range_self h
    · rw [hsquare, hh, hΦ_tmul, map_one]
  · rintro ⟨haS, ha⟩
    have haR : a ∈ e.range := by rw [heS]; exact haS
    obtain ⟨h, rfl⟩ := (AlgHom.mem_range e).mp haR
    refine ⟨h, ?_, rfl⟩
    apply hΦinj
    rw [← hsquare, ha, hΦ_tmul, map_one]
