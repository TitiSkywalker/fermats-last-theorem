import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.CategoryTheory.ExtremalEpi
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
import Mathlib.Data.FinEnum
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_exists_cocycle_forall_comp_eq_specMap_comp_of_forall_existsUnique_conv_eq

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

section torsorSchHelpers

open scoped TensorProduct

theorem torsorSch_exists_algHom {R P C : Type} [CommRing R] [CommRing P] [Algebra R P]
    [CommRing C] [Algebra R C]
    (q : Spec (CommRingCat.of P) ⟶ Spec (CommRingCat.of R))
    (hq : q = Spec.map (CommRingCat.ofHom (algebraMap R P)))
    (m : Spec (CommRingCat.of C) ⟶ Spec (CommRingCat.of P))
    (hm : m ≫ q = Spec.map (CommRingCat.ofHom (algebraMap R C))) :
    ∃ a : P →ₐ[R] C, Spec.map (CommRingCat.ofHom a.toRingHom) = m := by
  subst hq
  let ψ := Spec.preimage m
  have hψ : Spec.map ψ = m := Spec.map_preimage m
  have h1 : Spec.map (CommRingCat.ofHom (algebraMap R P) ≫ ψ) =
      Spec.map (CommRingCat.ofHom (algebraMap R C)) := by
    rw [Spec.map_comp, hψ, hm]
  have h2 := Spec.map_injective h1
  have hcomm : ∀ r : R, ψ.hom (algebraMap R P r) = algebraMap R C r := by
    intro r
    have h3 := congrArg (fun f => f.hom r) h2
    simpa using h3
  refine ⟨⟨ψ.hom, hcomm⟩, ?_⟩
  show Spec.map (CommRingCat.ofHom ψ.hom) = m
  rw [CommRingCat.ofHom_hom, hψ]

theorem torsorSch_exists_iso {R P : Type} [CommRing R] [CommRing P] [Algebra R P]
    (q : Spec (CommRingCat.of P) ⟶ Spec (CommRingCat.of R))
    (hq : q = Spec.map (CommRingCat.ofHom (algebraMap R P))) :
    ∃ e : pullback q q ≅ Spec (CommRingCat.of (P ⊗[R] P)),
      e.inv ≫ pullback.fst q q = Spec.map (CommRingCat.ofHom Algebra.TensorProduct.includeLeftRingHom) ∧
      e.inv ≫ pullback.snd q q =
        Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight : P →ₐ[R] P ⊗[R] P)) := by
  subst hq
  exact ⟨pullbackSpecIso R P P, pullbackSpecIso_inv_fst R P P, pullbackSpecIso_inv_snd R P P⟩

theorem torsorSch_point {R : Type} [CommRing R]
    (H : Type) [CommRing H] [Bialgebra R H]
    (H_W : Type) [CommRing H_W] [Bialgebra R H_W] (π : H →ₐc[R] H_W)
    (P : Type) [CommRing P] [Algebra R P] (qa : H →ₐ[R] P)
    (htors : ∀ (C : Type) [CommRing C] [Algebra R C] (a b : P →ₐ[R] C),
      ∃! c : H_W →ₐ[R] C,
        WithConv.toConv (a.comp qa) =
          WithConv.toConv (c.comp (π : H →ₐ[R] H_W)) * WithConv.toConv (b.comp qa))
    (q : Spec (CommRingCat.of P) ⟶ Spec (CommRingCat.of R))
    (e : pullback q q ≅ Spec (CommRingCat.of (P ⊗[R] P)))
    (he1 : e.inv ≫ pullback.fst q q = Spec.map (CommRingCat.ofHom Algebra.TensorProduct.includeLeftRingHom))
    (he2 : e.inv ≫ pullback.snd q q =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight : P →ₐ[R] P ⊗[R] P)))
    (cU : H_W →ₐ[R] P ⊗[R] P)
    (hcU : WithConv.toConv ((Algebra.TensorProduct.includeLeft : P →ₐ[R] P ⊗[R] P).comp qa) =
      WithConv.toConv (cU.comp (π : H →ₐ[R] H_W)) *
        WithConv.toConv ((Algebra.TensorProduct.includeRight : P →ₐ[R] P ⊗[R] P).comp qa))
    (C : Type) [CommRing C] [Algebra R C] (a b : P →ₐ[R] C) (c : H_W →ₐ[R] C)
    (habc : WithConv.toConv (a.comp qa) =
      WithConv.toConv (c.comp (π : H →ₐ[R] H_W)) * WithConv.toConv (b.comp qa))
    (ab : Spec (CommRingCat.of C) ⟶ pullback q q)
    (ha : ab ≫ pullback.fst q q = Spec.map (CommRingCat.ofHom a.toRingHom))
    (hb : ab ≫ pullback.snd q q = Spec.map (CommRingCat.ofHom b.toRingHom)) :
    ab ≫ e.hom ≫ Spec.map (CommRingCat.ofHom cU.toRingHom) = Spec.map (CommRingCat.ofHom c.toRingHom) := by
  let θ : P ⊗[R] P →ₐ[R] C := Algebra.TensorProduct.lift a b (fun x y => Commute.all _ _)

  have hθ : ab ≫ e.hom = Spec.map (CommRingCat.ofHom θ.toRingHom) := by
    rw [← cancel_mono e.inv, Category.assoc, Iso.hom_inv_id, Category.comp_id]
    apply pullback.hom_ext
    · rw [Category.assoc, he1, ← Spec.map_comp, ← CommRingCat.ofHom_comp, ha]
      congr 2
      ext x
      simp [θ]
    · rw [Category.assoc, he2, ← Spec.map_comp, ← CommRingCat.ofHom_comp, hb]
      congr 2
      ext x
      simp [θ]

  have hrel : WithConv.toConv (a.comp qa) =
      WithConv.toConv ((θ.comp cU).comp (π : H →ₐ[R] H_W)) * WithConv.toConv (b.comp qa) := by
    have hθL : θ.comp (Algebra.TensorProduct.includeLeft : P →ₐ[R] P ⊗[R] P) = a := by
      ext x
      simp [θ]
    have hθR : θ.comp (Algebra.TensorProduct.includeRight : P →ₐ[R] P ⊗[R] P) = b := by
      ext x
      simp [θ]
    have h1 := congrArg (fun w : WithConv (H →ₐ[R] P ⊗[R] P) => θ.comp w.ofConv) hcU
    simp only [AlgHom.comp_convMul_distrib, ← AlgHom.comp_assoc, hθL, hθR] at h1
    have h2 := congrArg WithConv.toConv h1
    rw [WithConv.toConv_ofConv] at h2
    exact h2
  have hθc : θ.comp cU = c := (htors C a b).unique hrel habc
  have hring : θ.toRingHom.comp cU.toRingHom = c.toRingHom := by
    rw [← hθc]; rfl
  rw [← Category.assoc, hθ, ← Spec.map_comp, ← CommRingCat.ofHom_comp, hring]

end torsorSchHelpers

theorem solution
    {R : Type} [CommRing R]
    {N : Scheme.{0}} (gN : N ⟶ Spec (CommRingCat.of R)) (L : RelativeGroupLaw R gN)
    (H : Type) [CommRing H] [Bialgebra R H]
    (H_W : Type) [CommRing H_W] [Bialgebra R H_W] (π : H →ₐc[R] H_W)
    (P : Type) [CommRing P] [Algebra R P] (qa : H →ₐ[R] P)
    (htors : ∀ (C : Type) [CommRing C] [Algebra R C] (a b : P →ₐ[R] C),
      ∃! c : H_W →ₐ[R] C,
        WithConv.toConv (a.comp qa) =
          WithConv.toConv (c.comp (π : H →ₐ[R] H_W)) * WithConv.toConv (b.comp qa))
    (u : Spec (CommRingCat.of H_W) ⟶ N) (hu : u ≫ gN = Spec.map (CommRingCat.ofHom (algebraMap R H_W)))
    (hmul : ∀ (C : Type) [CommRing C] [Algebra R C] (φ ψ : H_W →ₐ[R] C)
        (x y : SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap R C))) gN),
      x.1 = Spec.map (CommRingCat.ofHom φ.toRingHom) ≫ u →
      y.1 = Spec.map (CommRingCat.ofHom ψ.toRingHom) ≫ u →
      (L.mul _ x y).1 =
        Spec.map (CommRingCat.ofHom (WithConv.ofConv (WithConv.toConv φ * WithConv.toConv ψ)).toRingHom) ≫ u)
    (q : Spec (CommRingCat.of P) ⟶ Spec (CommRingCat.of R)) (hq : q = Spec.map (CommRingCat.ofHom (algebraMap R P))) :
    ∃ g : SchemeHomOver (pullback.fst q q ≫ q) gN,
      L.mul (pullback.fst (pullback.snd q q) (pullback.fst q q) ≫ (pullback.fst q q ≫ q))
        (GoodReductionJacobian.schemeHomOverComp (pullback.fst (pullback.snd q q) (pullback.fst q q)) rfl g)
        (GoodReductionJacobian.schemeHomOverComp (pullback.snd (pullback.snd q q) (pullback.fst q q))
          (by rw [← Category.assoc, ← pullback.condition (f := pullback.snd q q) (g := pullback.fst q q),
                Category.assoc, ← pullback.condition (f := q) (g := q)]) g) =
      GoodReductionJacobian.schemeHomOverComp
        (pullback.lift (pullback.fst (pullback.snd q q) (pullback.fst q q) ≫ pullback.fst q q) (pullback.snd (pullback.snd q q) (pullback.fst q q) ≫ pullback.snd q q)
          (by
            simp only [Category.assoc]
            rw [← pullback.condition (f := q) (g := q),
              ← Category.assoc (pullback.snd (pullback.snd q q) (pullback.fst q q)),
              ← pullback.condition (f := pullback.snd q q) (g := pullback.fst q q), Category.assoc,
              ← pullback.condition (f := q) (g := q)]))
        (by rw [← Category.assoc, pullback.lift_fst, Category.assoc]) g ∧
      ∀ (C : Type) [CommRing C] [Algebra R C] (a b : P →ₐ[R] C) (c : H_W →ₐ[R] C),
        WithConv.toConv (a.comp qa) =
          WithConv.toConv (c.comp (π : H →ₐ[R] H_W)) * WithConv.toConv (b.comp qa) →
        ∀ ab : Spec (CommRingCat.of C) ⟶ pullback q q,
          ab ≫ pullback.fst q q = Spec.map (CommRingCat.ofHom a.toRingHom) →
          ab ≫ pullback.snd q q = Spec.map (CommRingCat.ofHom b.toRingHom) →
          ab ≫ g.1 = Spec.map (CommRingCat.ofHom c.toRingHom) ≫ u := by
  classical
  obtain ⟨cU, hcU⟩ := (htors (TensorProduct R P P)
    (Algebra.TensorProduct.includeLeft : P →ₐ[R] TensorProduct R P P)
    (Algebra.TensorProduct.includeRight : P →ₐ[R] TensorProduct R P P)).exists
  obtain ⟨e, he1, he2⟩ := torsorSch_exists_iso q hq

  let g1 : pullback q q ⟶ N := e.hom ≫ Spec.map (CommRingCat.ofHom cU.toRingHom) ≫ u
  have hg1 : g1 ≫ gN = pullback.fst q q ≫ q := by
    have hcUalg : cU.toRingHom.comp (algebraMap R H_W) = algebraMap R (TensorProduct R P P) :=
      RingHom.ext fun r => cU.commutes r
    have halg : Algebra.TensorProduct.includeLeftRingHom.comp (algebraMap R P) =
        algebraMap R (TensorProduct R P P) := by
      ext r
      simp [Algebra.TensorProduct.algebraMap_apply]
    simp only [g1, Category.assoc]
    rw [hu, ← Spec.map_comp, ← CommRingCat.ofHom_comp, hcUalg, ← cancel_epi e.inv, e.inv_hom_id_assoc,
      ← Category.assoc, he1, hq, ← Spec.map_comp, ← CommRingCat.ofHom_comp, halg]

  have hpts : ∀ (C : Type) [CommRing C] [Algebra R C] (a b : P →ₐ[R] C) (c : H_W →ₐ[R] C),
      WithConv.toConv (a.comp qa) =
        WithConv.toConv (c.comp (π : H →ₐ[R] H_W)) * WithConv.toConv (b.comp qa) →
      ∀ ab : Spec (CommRingCat.of C) ⟶ pullback q q,
        ab ≫ pullback.fst q q = Spec.map (CommRingCat.ofHom a.toRingHom) →
        ab ≫ pullback.snd q q = Spec.map (CommRingCat.ofHom b.toRingHom) →
        ab ≫ g1 = Spec.map (CommRingCat.ofHom c.toRingHom) ≫ u := by
    intro C _ _ a b c habc ab ha hb
    have hP := torsorSch_point H H_W π P qa htors q e he1 he2 cU hcU C a b c habc ab ha hb
    show ab ≫ (e.hom ≫ Spec.map (CommRingCat.ofHom cU.toRingHom) ≫ u) = _
    rw [← Category.assoc e.hom, ← Category.assoc ab, hP]
  refine ⟨⟨g1, hg1⟩, ?_, hpts⟩

  haveI : IsAffine (pullback (pullback.snd q q) (pullback.fst q q)) := inferInstance
  obtain ⟨Γ3, em, hiso⟩ : ∃ (Γ3 : CommRingCat.{0}) (em : Spec Γ3 ⟶ pullback (pullback.snd q q) (pullback.fst q q)), IsIso em :=
    ⟨_, (pullback (pullback.snd q q) (pullback.fst q q)).isoSpec.inv, inferInstance⟩
  let φ0 : CommRingCat.of R ⟶ Γ3 := Spec.preimage (em ≫ (pullback.fst (pullback.snd q q) (pullback.fst q q) ≫ (pullback.fst q q ≫ q)))
  letI : Algebra R Γ3 := φ0.hom.toAlgebra
  have hem : em ≫ (pullback.fst (pullback.snd q q) (pullback.fst q q) ≫ (pullback.fst q q ≫ q)) = Spec.map (CommRingCat.ofHom (algebraMap R Γ3)) := by
    rw [RingHom.algebraMap_toAlgebra, CommRingCat.ofHom_hom, Spec.map_preimage]

  have hm1 : (em ≫ pullback.fst (pullback.snd q q) (pullback.fst q q) ≫ pullback.fst q q) ≫ q = Spec.map (CommRingCat.ofHom (algebraMap R Γ3)) := by
    rw [← hem]; simp only [Category.assoc]
  have hm2 : (em ≫ pullback.fst (pullback.snd q q) (pullback.fst q q) ≫ pullback.snd q q) ≫ q = Spec.map (CommRingCat.ofHom (algebraMap R Γ3)) := by
    rw [← hem]; simp only [Category.assoc]; rw [← pullback.condition]
  have hm3 : (em ≫ pullback.snd (pullback.snd q q) (pullback.fst q q) ≫ pullback.snd q q) ≫ q = Spec.map (CommRingCat.ofHom (algebraMap R Γ3)) := by
    rw [← hem]; simp only [Category.assoc]
    rw [← pullback.condition, ← Category.assoc (pullback.snd (pullback.snd q q) (pullback.fst q q)), ← pullback.condition, Category.assoc,
      ← pullback.condition]
  obtain ⟨a1, ha1⟩ := torsorSch_exists_algHom q hq (em ≫ pullback.fst (pullback.snd q q) (pullback.fst q q) ≫ pullback.fst q q) hm1
  obtain ⟨a2, ha2⟩ := torsorSch_exists_algHom q hq (em ≫ pullback.fst (pullback.snd q q) (pullback.fst q q) ≫ pullback.snd q q) hm2
  obtain ⟨a3, ha3⟩ := torsorSch_exists_algHom q hq (em ≫ pullback.snd (pullback.snd q q) (pullback.fst q q) ≫ pullback.snd q q) hm3
  obtain ⟨c12, hc12⟩ := (htors Γ3 a1 a2).exists
  obtain ⟨c23, hc23⟩ := (htors Γ3 a2 a3).exists

  have hc13 : WithConv.toConv (a1.comp qa) =
      WithConv.toConv ((WithConv.ofConv (WithConv.toConv c12 * WithConv.toConv c23)).comp (π : H →ₐ[R] H_W)) *
        WithConv.toConv (a3.comp qa) := by
    rw [AlgHom.convMul_comp_bialgHom_distrib, WithConv.toConv_ofConv, hc12, hc23, mul_assoc]

  have hg12 : (em ≫ pullback.fst (pullback.snd q q) (pullback.fst q q)) ≫ g1 = Spec.map (CommRingCat.ofHom c12.toRingHom) ≫ u :=
    hpts _ a1 a2 c12 hc12 _ (by rw [Category.assoc, ha1]) (by rw [Category.assoc, ha2])
  have hg23 : (em ≫ pullback.snd (pullback.snd q q) (pullback.fst q q)) ≫ g1 = Spec.map (CommRingCat.ofHom c23.toRingHom) ≫ u :=
    hpts _ a2 a3 c23 hc23 _ (by rw [Category.assoc, ← pullback.condition, ha2]) (by rw [Category.assoc, ha3])
  have hg13 : (em ≫ pullback.lift (pullback.fst (pullback.snd q q) (pullback.fst q q) ≫ pullback.fst q q) (pullback.snd (pullback.snd q q) (pullback.fst q q) ≫ pullback.snd q q)
      (by
        simp only [Category.assoc]
        rw [← pullback.condition (f := q) (g := q),
          ← Category.assoc (pullback.snd (pullback.snd q q) (pullback.fst q q)),
          ← pullback.condition (f := pullback.snd q q) (g := pullback.fst q q), Category.assoc,
          ← pullback.condition (f := q) (g := q)])) ≫ g1 =
      Spec.map (CommRingCat.ofHom (WithConv.ofConv (WithConv.toConv c12 * WithConv.toConv c23)).toRingHom) ≫ u :=
    hpts _ a1 a3 _ hc13 _ (by rw [Category.assoc, pullback.lift_fst, ha1])
      (by rw [Category.assoc, pullback.lift_snd, ha3])

  have h12 : (schemeHomOverComp em hem (schemeHomOverComp (pullback.fst (pullback.snd q q) (pullback.fst q q)) rfl ⟨g1, hg1⟩)).1 =
      Spec.map (CommRingCat.ofHom c12.toRingHom) ≫ u := by
    show em ≫ (pullback.fst (pullback.snd q q) (pullback.fst q q) ≫ g1) = _
    rw [← Category.assoc]; exact hg12
  have h23 : (schemeHomOverComp em hem (schemeHomOverComp (pullback.snd (pullback.snd q q) (pullback.fst q q))
      (by rw [← Category.assoc, ← pullback.condition (f := pullback.snd q q) (g := pullback.fst q q),
            Category.assoc, ← pullback.condition (f := q) (g := q)]) ⟨g1, hg1⟩)).1 =
      Spec.map (CommRingCat.ofHom c23.toRingHom) ≫ u := by
    show em ≫ (pullback.snd (pullback.snd q q) (pullback.fst q q) ≫ g1) = _
    rw [← Category.assoc]; exact hg23
  have hL := congrArg Subtype.val (L.mul_natural (pullback.fst (pullback.snd q q) (pullback.fst q q) ≫ (pullback.fst q q ≫ q)) _ em hem (schemeHomOverComp (pullback.fst (pullback.snd q q) (pullback.fst q q)) rfl ⟨g1, hg1⟩) (schemeHomOverComp (pullback.snd (pullback.snd q q) (pullback.fst q q))
      (by rw [← Category.assoc, ← pullback.condition (f := pullback.snd q q) (g := pullback.fst q q),
            Category.assoc, ← pullback.condition (f := q) (g := q)]) ⟨g1, hg1⟩))
  rw [schemeHomOverComp_coe] at hL
  have hM := hmul _ c12 c23 _ _ h12 h23
  apply Subtype.ext
  rw [← cancel_epi em, hL, hM, ← hg13, Category.assoc]
  rfl
