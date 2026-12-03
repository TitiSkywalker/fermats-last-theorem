import Mathlib.RingTheory.GradedAlgebra.Noetherian
import Mathlib
import Definitions.Def_GroupCohomology_LevelSubgroup
import Definitions.Def_GroupCohomology_ContinuousUnramified
import Definitions.Def_NumberField_SUnitsMax
import Definitions.Def_NumberField_LevelArithmeticModP
import Definitions.Def_M4aHerbrand_IdeleClassVocab
import Definitions.Def_GroupCohomology_RepPi
import Definitions.Def_NumberField_ArchimedeanIdeleModule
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
namespace P2MW.S_NumberField_LevelArith_exists_two_cochain_quotientToInvariants_sUnitsMaxRep_eq_d_of_transport

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 1600000
open CategoryTheory groupCohomology ExtCitation NumberField IsDedekindDomain M4aHerbrand NumberField.LevelArith
open scoped NumberField.LevelArith NumberField.PlaceDecomp
open scoped NumberField.InfPlaceDecomp

set_option maxHeartbeats 4000000 in
theorem solution
    (S : Finset Nat.Primes) (L : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ ↥L]
    (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ ↥F] [Normal ℚ ↥F]
    (F₂ : IntermediateField ℚ (AlgebraicClosure ℚ)) (hLF₂ : L ≤ F₂) [FiniteDimensional ℚ ↥F₂] [Normal ℚ ↥F₂] [IsGalois ↥L ↥(levelField L F₂ hLF₂)]
    (ι₂ : (↥(levelField L F₂ hLF₂) ≃ₐ[↥L] ↥(levelField L F₂ hLF₂)) →* (↥L.fixingSubgroup ⧸ F₂.fixingSubgroup.comap L.fixingSubgroup.subtype))
    (hι₂ : ∀ g : ↥L.fixingSubgroup, ι₂ (levelGal L F₂ hLF₂ g) = (g : (↥L.fixingSubgroup ⧸ F₂.fixingSubgroup.comap L.fixingSubgroup.subtype)))
    (φ₂ : Rep.res ι₂ ((sUnitsMaxRep S L).quotientToInvariants (F₂.fixingSubgroup.comap L.fixingSubgroup.subtype)) ⟶ (NumberField.SUnits.sUnitsRep ↥L ↥(levelField L F₂ hLF₂) (placesOverPrimesFinset ↥L S)))
    (hφ₂ : Function.Bijective φ₂.hom)
    (hφval₂ : ∀ x, ((NumberField.SUnits.val ↥L ↥(levelField L F₂ hLF₂) (placesOverPrimesFinset ↥L S) (φ₂.hom x) : ↥(levelField L F₂ hLF₂)) : AlgebraicClosure ℚ)
        = ((sUnitsMaxRep.val S L (x.1 : sUnitsMaxRep S L) : (AlgebraicClosure ℚ)ˣ) : AlgebraicClosure ℚ))
    (f : ((Fin 3 → (↥L.fixingSubgroup ⧸ F.fixingSubgroup.comap L.fixingSubgroup.subtype)) → ((sUnitsMaxRep S L).quotientToInvariants (F.fixingSubgroup.comap L.fixingSubgroup.subtype))))
    (e₂ : (Fin 2 → (↥(levelField L F₂ hLF₂) ≃ₐ[↥L] ↥(levelField L F₂ hLF₂))) → (NumberField.SUnits.sUnitsRep ↥L ↥(levelField L F₂ hLF₂) (placesOverPrimesFinset ↥L S)))
    (hfe₂ : ∀ g : Fin 3 → ↥L.fixingSubgroup,
        ((NumberField.SUnits.val ↥L ↥(levelField L F₂ hLF₂) (placesOverPrimesFinset ↥L S) (((inhomogeneousCochains (NumberField.SUnits.sUnitsRep ↥L ↥(levelField L F₂ hLF₂) (placesOverPrimesFinset ↥L S))).d 2 3).hom e₂ (fun i => levelGal L F₂ hLF₂ (g i))) : ↥(levelField L F₂ hLF₂)) : AlgebraicClosure ℚ)
          = ((sUnitsMaxRep.val S L ((f (fun i => (g i : (↥L.fixingSubgroup ⧸ F.fixingSubgroup.comap L.fixingSubgroup.subtype))) : ((sUnitsMaxRep S L).quotientToInvariants (F.fixingSubgroup.comap L.fixingSubgroup.subtype))) : sUnitsMaxRep S L) : (AlgebraicClosure ℚ)ˣ) : AlgebraicClosure ℚ)) :
    ∃ b : ((Fin 2 → (↥L.fixingSubgroup ⧸ F₂.fixingSubgroup.comap L.fixingSubgroup.subtype)) → ((sUnitsMaxRep S L).quotientToInvariants (F₂.fixingSubgroup.comap L.fixingSubgroup.subtype))),
      ∀ g : Fin 3 → ↥L.fixingSubgroup,
        ((f (fun i => (g i : (↥L.fixingSubgroup ⧸ F.fixingSubgroup.comap L.fixingSubgroup.subtype))) : ((sUnitsMaxRep S L).quotientToInvariants (F.fixingSubgroup.comap L.fixingSubgroup.subtype))) : sUnitsMaxRep S L)
          = ((((inhomogeneousCochains ((sUnitsMaxRep S L).quotientToInvariants (F₂.fixingSubgroup.comap L.fixingSubgroup.subtype))).d 2 3).hom b (fun i => (g i : (↥L.fixingSubgroup ⧸ F₂.fixingSubgroup.comap L.fixingSubgroup.subtype))) : ((sUnitsMaxRep S L).quotientToInvariants (F₂.fixingSubgroup.comap L.fixingSubgroup.subtype))) : sUnitsMaxRep S L) := by
  classical
  haveI : IsAlgClosure ℚ (AlgebraicClosure ℚ) := AlgebraicClosure.instIsAlgClosure ℚ
  haveI : Normal ℚ (AlgebraicClosure ℚ) := IsAlgClosure.normal ℚ (AlgebraicClosure ℚ)
  haveI : Normal ↥L (AlgebraicClosure ℚ) := Normal.tower_top_of_normal ℚ ↥L (AlgebraicClosure ℚ)

  have hsurjLG : Function.Surjective (levelGal L F₂ hLF₂) :=
    (AlgEquiv.restrictNormalHom_surjective _).comp (IntermediateField.fixingSubgroupEquiv L).surjective
  have hι₂inj : Function.Injective ι₂ := by
    intro a b hab
    obtain ⟨γa, rfl⟩ := hsurjLG a
    obtain ⟨γb, rfl⟩ := hsurjLG b
    rw [hι₂, hι₂, QuotientGroup.eq] at hab
    have h1 : levelGal L F₂ hLF₂ (γa⁻¹ * γb) = 1 :=
      levelGal_eq_one_of_mem L F₂ hLF₂ _ (Subgroup.mem_comap.mp hab)
    rwa [map_mul, map_inv, inv_mul_eq_one] at h1
  have hι₂surj : Function.Surjective ι₂ := by
    intro x
    obtain ⟨γ, rfl⟩ := QuotientGroup.mk_surjective x
    exact ⟨levelGal L F₂ hLF₂ γ, hι₂ γ⟩
  let κ := (MulEquiv.ofBijective ι₂ ⟨hι₂inj, hι₂surj⟩).symm
  have hκι : ∀ γ, κ (ι₂ γ) = γ := fun γ => (MulEquiv.ofBijective ι₂ ⟨hι₂inj, hι₂surj⟩).symm_apply_apply γ

  let ψ := (Equiv.ofBijective φ₂.hom hφ₂).symm
  have hψ : ∀ y, φ₂.hom (ψ y) = y := (Equiv.ofBijective φ₂.hom hφ₂).apply_symm_apply

  let T := groupCohomology.cochainsMap ι₂ φ₂
  have hcomm : ∀ (i j : ℕ) x,
      ((inhomogeneousCochains (NumberField.SUnits.sUnitsRep ↥L ↥(levelField L F₂ hLF₂)
        (placesOverPrimesFinset ↥L S))).d i j).hom ((T.f i).hom x) =
      (T.f j).hom (((inhomogeneousCochains ((sUnitsMaxRep S L).quotientToInvariants
        (F₂.fixingSubgroup.comap L.fixingSubgroup.subtype))).d i j).hom x) := fun i j x =>
    LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (T.comm i j)) x
  have hT : ∀ (n : ℕ) (c : (Fin n → (↥L.fixingSubgroup ⧸ F₂.fixingSubgroup.comap L.fixingSubgroup.subtype)) →
      ((sUnitsMaxRep S L).quotientToInvariants (F₂.fixingSubgroup.comap L.fixingSubgroup.subtype)))
      (γ : Fin n → (↥(levelField L F₂ hLF₂) ≃ₐ[↥L] ↥(levelField L F₂ hLF₂))),
      (T.f n).hom c γ = φ₂.hom (c (fun i => ι₂ (γ i))) := fun n c γ => rfl

  refine ⟨fun x => ψ (e₂ (fun i => κ (x i))), fun g => ?_⟩
  have hTb : (T.f 2).hom (fun x => ψ (e₂ (fun i => κ (x i)))) = e₂ := by
    funext γ
    rw [hT, hψ]
    congr 1
    funext i
    exact hκι (γ i)
  have hd := hcomm 2 3 (fun x => ψ (e₂ (fun i => κ (x i))))
  rw [hTb] at hd
  have key := congrFun hd (fun i => levelGal L F₂ hLF₂ (g i))
  rw [hT] at key
  have hg : (fun i => ι₂ (levelGal L F₂ hLF₂ (g i))) =
      fun i => (g i : ↥L.fixingSubgroup ⧸ F₂.fixingSubgroup.comap L.fixingSubgroup.subtype) :=
    funext fun i => hι₂ (g i)
  rw [hg] at key
  have h1 := congrArg (fun y => ((NumberField.SUnits.val ↥L ↥(levelField L F₂ hLF₂)
    (placesOverPrimesFinset ↥L S) y : ↥(levelField L F₂ hLF₂)) : AlgebraicClosure ℚ)) key
  simp only at h1
  rw [hφval₂, hfe₂ g] at h1

  exact Subtype.ext (Additive.toMul.injective (Units.val_injective h1))
