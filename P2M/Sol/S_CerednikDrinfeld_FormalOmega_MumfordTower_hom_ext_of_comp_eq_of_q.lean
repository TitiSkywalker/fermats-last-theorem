import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.CategoryTheory.ExtremalEpi
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib
import Definitions.Def_CerednikDrinfeld_MumfordTower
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_MumfordTower_hom_ext_of_comp_eq_of_q

set_option autoImplicit false

noncomputable section

open scoped TensorProduct MatrixGroups
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega

namespace U1aC

theorem ringHom_eq_of_spec_eq {R S : Type} [CommRing R] [CommRing S] (f g : R →+* S)
    (h : Spec.map (CommRingCat.ofHom f) = Spec.map (CommRingCat.ofHom g)) : f = g := by
  have := Spec.map_injective h
  exact congrArg CommRingCat.Hom.hom this |> fun e => by simpa using e

end U1aC

open U1aC in
theorem solution
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (K₀ : Type) [Field K₀] [Algebra 𝒪 K₀] (r : ℕ)
    (g₁ : Matrix.GeneralLinearGroup (Fin 2) K₀) (N : Subgroup (PGL(2, K₀)))
    (D : MumfordTower 𝒪 π K₀ r g₁ N) (n : ℕ)
    (C : Type) [CommRing C] [Algebra 𝒪 C] (hC : (algebraMap 𝒪 C π) ^ (n + 1) = 0)
    (X' : Scheme.{0}) (p₁ : X' ⟶ D.Z n) (p₂ : X' ⟶ Spec (CommRingCat.of C))
    (s : Spec (CommRingCat.of C) ⟶ Spec (CommRingCat.of (𝒪 ⧸ Ideal.span {π ^ (n + 1)})))
    (hs : s ≫ Spec.map (CommRingCat.ofHom (algebraMap 𝒪 (𝒪 ⧸ Ideal.span {π ^ (n + 1)}))) = Spec.map (CommRingCat.ofHom (algebraMap 𝒪 C)))
    (hX' : IsPullback p₁ p₂ (D.zb n) s)
    (T : Scheme.{0})
    (w w' : X' ⟶ T)
    (h : ∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (hB : (algebraMap 𝒪 B π) ^ (n + 1) = 0) (c : C →ₐ[𝒪] B)
      (P : (Omega K₀ π).obj B) (x : Spec (CommRingCat.of B) ⟶ X'),
      x ≫ p₁ = D.q n B hB P → x ≫ p₂ = Spec.map (CommRingCat.ofHom c.toRingHom) → x ≫ w = x ≫ w') :
    w = w' := by
  classical

  let A : Type := (chartERing 𝒪 π r) ⧸ Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1)}
  have hA : (algebraMap 𝒪 A π) ^ (n + 1) = 0 := by
    have e : algebraMap 𝒪 A π =
        Ideal.Quotient.mk (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1)}) (algebraMap 𝒪 (chartERing 𝒪 π r) π) := rfl
    rw [e, ← RingHom.map_pow, Ideal.Quotient.eq_zero_iff_mem]
    exact Ideal.subset_span rfl

  have hcov := fun z : ↥(D.Z n) => D.cover n hA z
  choose hh dd PP hchart hpb hx using hcov
  haveI hopen : ∀ z : ↥(D.Z n), IsOpenImmersion (D.q n A hA (PP z)) :=
    fun z => D.chart_isOpenImmersion (hh z) n hA (dd z) (PP z) (hchart z) (hpb z)

  let 𝒰 : (D.Z n).OpenCover := Scheme.Cover.mkOfCovers (↥(D.Z n)) (fun _ => Spec (CommRingCat.of A))
    (fun z => D.q n A hA (PP z)) (fun z => by obtain ⟨y, hy⟩ := hx z; exact ⟨z, y, hy⟩) (fun z => hopen z)

  haveI : IsAffineHom s := inferInstance
  haveI hp₁aff : IsAffineHom p₁ := MorphismProperty.of_isPullback hX'.flip inferInstance
  haveI hUaff : ∀ z, IsAffine (𝒰.X z) := fun _ => (inferInstance : IsAffine (Spec (CommRingCat.of A)))
  haveI hWaff : ∀ z, IsAffine ((𝒰.pullback₁ p₁).X z) := fun z => by
    haveI := hUaff z; exact (inferInstance : IsAffine (pullback p₁ (𝒰.f z)))

  let pbH : ∀ z, (𝒰.pullback₁ p₁).X z ⟶ Spec (CommRingCat.of A) := fun z => 𝒰.pullbackHom p₁ z
  have pc : ∀ z, pbH z ≫ D.q n A hA (PP z) = (𝒰.pullback₁ p₁).f z ≫ p₁ := fun z => Scheme.Cover.pullbackHom_map 𝒰 p₁ z
  let Γz : ↥(D.Z n) → CommRingCat := fun z => Γ((𝒰.pullback₁ p₁).X z, ⊤)
  let e : ∀ z, (𝒰.pullback₁ p₁).X z ≅ Spec (Γz z) := fun z => ((𝒰.pullback₁ p₁).X z).isoSpec
  let ψ : ∀ z, CommRingCat.of C ⟶ Γz z := fun z => Spec.preimage ((e z).inv ≫ (𝒰.pullback₁ p₁).f z ≫ p₂)
  let φ : ∀ z, CommRingCat.of A ⟶ Γz z := fun z => Spec.preimage ((e z).inv ≫ pbH z)
  have hψ : ∀ z, Spec.map (ψ z) = (e z).inv ≫ (𝒰.pullback₁ p₁).f z ≫ p₂ := fun z => Spec.map_preimage _
  have hφ : ∀ z, Spec.map (φ z) = (e z).inv ≫ pbH z := fun z => Spec.map_preimage _

  have hcompat : ∀ z, (φ z).hom.comp (algebraMap 𝒪 A) = (ψ z).hom.comp (algebraMap 𝒪 C) := by
    intro z
    apply ringHom_eq_of_spec_eq
    have e1 : CommRingCat.ofHom ((φ z).hom.comp (algebraMap 𝒪 A)) = CommRingCat.ofHom (algebraMap 𝒪 A) ≫ φ z := rfl
    have e2 : CommRingCat.ofHom ((ψ z).hom.comp (algebraMap 𝒪 C)) = CommRingCat.ofHom (algebraMap 𝒪 C) ≫ ψ z := rfl
    rw [e1, e2, Spec.map_comp, Spec.map_comp, hφ, hψ, ← D.q_over n A hA (PP z), ← hs]
    have key : pbH z ≫ D.q n A hA (PP z) ≫ D.zb n ≫
        Spec.map (CommRingCat.ofHom (algebraMap 𝒪 (𝒪 ⧸ Ideal.span {π ^ (n + 1)}))) =
        (𝒰.pullback₁ p₁).f z ≫ p₂ ≫ s ≫ Spec.map (CommRingCat.ofHom (algebraMap 𝒪 (𝒪 ⧸ Ideal.span {π ^ (n + 1)}))) := by
      rw [← Category.assoc, pc z, Category.assoc, hX'.w_assoc]
    simp only [Category.assoc] at key ⊢
    rw [key]

  letI algz : ∀ z, Algebra 𝒪 (Γz z) := fun z => ((ψ z).hom.comp (algebraMap 𝒪 C)).toAlgebra
  let cz : ∀ z, C →ₐ[𝒪] (Γz z) := fun z => { toRingHom := (ψ z).hom, commutes' := fun _ => rfl }
  let az : ∀ z, A →ₐ[𝒪] (Γz z) := fun z =>
    { toRingHom := (φ z).hom, commutes' := fun o => by
        show (φ z).hom (algebraMap 𝒪 A o) = (ψ z).hom (algebraMap 𝒪 C o)
        exact congrArg (fun f : 𝒪 →+* (Γz z) => f o) (hcompat z) }
  have hRz : ∀ z, (algebraMap 𝒪 (Γz z) π) ^ (n + 1) = 0 := by
    intro z; show ((ψ z).hom (algebraMap 𝒪 C π)) ^ (n + 1) = 0
    rw [← map_pow, hC, map_zero]
  let Pz : ∀ z, (Omega K₀ π).obj (Γz z) := fun z => (Omega K₀ π).map (az z) (PP z)

  have hqPz : ∀ z, D.q n (Γz z) (hRz z) (Pz z) = (e z).inv ≫ pbH z ≫ D.q n A hA (PP z) := by
    intro z
    show D.q n (Γz z) (hRz z) ((Omega K₀ π).map (az z) (PP z)) = _
    rw [D.q_natural n A (Γz z) hA (hRz z) (az z) (PP z), ← Category.assoc, ← hφ]; rfl

  refine Scheme.Cover.hom_ext (𝒰.pullback₁ p₁) w w' (fun z => ?_)
  have hx1 : ((e z).inv ≫ (𝒰.pullback₁ p₁).f z) ≫ p₁ = D.q n (Γz z) (hRz z) (Pz z) := by
    rw [hqPz z, Category.assoc, ← pc z]
  have hx2 : ((e z).inv ≫ (𝒰.pullback₁ p₁).f z) ≫ p₂ = Spec.map (CommRingCat.ofHom (cz z).toRingHom) := by
    rw [Category.assoc, ← hψ z]; rfl
  have key := h (Γz z) (hRz z) (cz z) (Pz z) ((e z).inv ≫ (𝒰.pullback₁ p₁).f z) hx1 hx2
  simp only [Category.assoc] at key
  exact (cancel_epi (e z).inv).1 key
