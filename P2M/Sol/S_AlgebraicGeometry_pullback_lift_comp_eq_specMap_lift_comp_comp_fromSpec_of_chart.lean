import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.Category.Ring.Epi
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Integral
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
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
namespace P2MW.S_AlgebraicGeometry_pullback_lift_comp_eq_specMap_lift_comp_comp_fromSpec_of_chart

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TensorProduct

universe u

theorem ActDict.ringHom_ext_tmul {R A B C : Type*} [CommRing R] [CommRing A] [CommRing B] [CommRing C]
    [Algebra R A] [Algebra R B] {F G : A ⊗[R] B →+* C}
    (h₁ : ∀ a, F (a ⊗ₜ 1) = G (a ⊗ₜ 1)) (h₂ : ∀ b, F (1 ⊗ₜ b) = G (1 ⊗ₜ b)) : F = G := by
  refine RingHom.ext fun x => ?_
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul a b =>
    rw [show a ⊗ₜ[R] b = (a ⊗ₜ[R] (1 : B)) * ((1 : A) ⊗ₜ[R] b) from by
      rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul], map_mul, map_mul, h₁, h₂]
  | add x y hx hy => rw [map_add, map_add, hx, hy]

theorem solution
    (K : Type u) [CommRing K] {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of K))
    (H : Type u) [CommRing H] [Algebra K H]
    (act : (pullback f (Spec.map (CommRingCat.ofHom (algebraMap K H)))) ⟶ A)
    (hact : act ≫ f = (pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap K H)))) ≫ f)
    (V : A.Opens) (hV : IsAffineOpen V)
    (hle : (pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap K H)))) ⁻¹ᵁ V ≤ act ⁻¹ᵁ V) :
    letI instK : ∀ V : A.Opens, Algebra K Γ(A, V) := fun V => Scheme.TwoAffineOpenCover.algebraOfHom f V
    letI instKP : ∀ W : (pullback f (Spec.map (CommRingCat.ofHom (algebraMap K H)))).Opens,
        Algebra K Γ((pullback f (Spec.map (CommRingCat.ofHom (algebraMap K H)))), W) := fun W =>
      Scheme.TwoAffineOpenCover.algebraOfHom ((pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap K H)))) ≫ f) W
    ∀ (ε : Γ((pullback f (Spec.map (CommRingCat.ofHom (algebraMap K H)))),
            (pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap K H)))) ⁻¹ᵁ V) ≃ₐ[K] Γ(A, V) ⊗[K] H)
      (hε_fst : ∀ a : Γ(A, V),
        ε (((pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap K H)))).app V).hom a) = a ⊗ₜ[K] (1 : H))
      (hε_snd : ∀ h : H,
        ε (((pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap K H)))).appLE ⊤
            ((pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap K H)))) ⁻¹ᵁ V) le_top).hom
          ((Scheme.ΓSpecIso (CommRingCat.of H)).inv.hom h)) = (1 : Γ(A, V)) ⊗ₜ[K] h)
      (ρ : Γ(A, V) →ₐ[K] Γ(A, V) ⊗[K] H)
      (hρ : ∀ s : Γ(A, V), ρ s = ε ((act.appLE V ((pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap K H)))) ⁻¹ᵁ V) hle).hom s))
      (T : Type u) [CommRing T] [Algebra K T] (α : Γ(A, V) →ₐ[K] T) (χ : H →ₐ[K] T),
    hV.fromSpec ≫ f = Spec.map (CommRingCat.ofHom (algebraMap K Γ(A, V))) ∧
    ∃ hx : (Spec.map (CommRingCat.ofHom α.toRingHom) ≫ hV.fromSpec) ≫ f =
        Spec.map (CommRingCat.ofHom χ.toRingHom) ≫ Spec.map (CommRingCat.ofHom (algebraMap K H)),
      pullback.lift (Spec.map (CommRingCat.ofHom α.toRingHom) ≫ hV.fromSpec) (Spec.map (CommRingCat.ofHom χ.toRingHom)) hx ≫ act =
        Spec.map (CommRingCat.ofHom ((Algebra.TensorProduct.lift α χ (fun _ _ => Commute.all _ _)).comp ρ).toRingHom) ≫
          hV.fromSpec := by
  letI instK : ∀ V : A.Opens, Algebra K Γ(A, V) := fun V => Scheme.TwoAffineOpenCover.algebraOfHom f V
  letI instKP : ∀ W : (pullback f (Spec.map (CommRingCat.ofHom (algebraMap K H)))).Opens,
      Algebra K Γ((pullback f (Spec.map (CommRingCat.ofHom (algebraMap K H)))), W) := fun W =>
    Scheme.TwoAffineOpenCover.algebraOfHom ((pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap K H)))) ≫ f) W
  intro ε hε_fst hε_snd ρ hρ T _ _ α χ

  let SKH := Spec.map (CommRingCat.ofHom (algebraMap K H))
  let P := pullback f SKH
  let p₁ := pullback.fst f SKH
  let p₂ := pullback.snd f SKH
  let W : P.Opens := p₁ ⁻¹ᵁ V
  haveI : IsAffineHom p₁ := MorphismProperty.pullback_fst (P := @IsAffineHom) _ _ inferInstance
  have hW : IsAffineOpen W := hV.preimage p₁

  have hfS : hV.fromSpec ≫ f = Spec.map (CommRingCat.ofHom (algebraMap K Γ(A, V))) := by
    have h := IsAffineOpen.SpecMap_appLE_fromSpec f (isAffineOpen_top (Spec (CommRingCat.of K))) hV
      (V := V) (U := ⊤) le_top
    rw [IsAffineOpen.fromSpec_top, Scheme.isoSpec_Spec_inv, ← Spec.map_comp] at h
    exact h.symm
  refine ⟨hfS, ?_⟩
  have hx : (Spec.map (CommRingCat.ofHom α.toRingHom) ≫ hV.fromSpec) ≫ f =
      Spec.map (CommRingCat.ofHom χ.toRingHom) ≫ Spec.map (CommRingCat.ofHom (algebraMap K H)) := by
    rw [Category.assoc, hfS, ← Spec.map_comp, ← Spec.map_comp, ← CommRingCat.ofHom_comp, ← CommRingCat.ofHom_comp,
      AlgHom.toRingHom_eq_coe, AlgHom.toRingHom_eq_coe, α.comp_algebraMap, χ.comp_algebraMap]
  refine ⟨hx, ?_⟩

  set z := pullback.lift (Spec.map (CommRingCat.ofHom α.toRingHom) ≫ hV.fromSpec) (Spec.map (CommRingCat.ofHom χ.toRingHom)) hx
    with hz
  have hz₁ : z ≫ p₁ = Spec.map (CommRingCat.ofHom α.toRingHom) ≫ hV.fromSpec := pullback.lift_fst _ _ _
  have hz₂ : z ≫ p₂ = Spec.map (CommRingCat.ofHom χ.toRingHom) := pullback.lift_snd _ _ _
  have hzW : Set.range z ⊆ Set.range W.ι := by
    rw [Scheme.Opens.range_ι]
    rintro _ ⟨t, rfl⟩
    show p₁ (z t) ∈ V
    rw [← Scheme.Hom.comp_apply, hz₁, Scheme.Hom.comp_apply]
    have hmem : hV.fromSpec (Spec.map (CommRingCat.ofHom α.toRingHom) t) ∈ Set.range hV.fromSpec := ⟨_, rfl⟩
    rw [hV.range_fromSpec] at hmem
    exact hmem
  let z' : Spec (CommRingCat.of T) ⟶ (W : Scheme.{u}) := IsOpenImmersion.lift W.ι z hzW
  have hz' : z' ≫ W.ι = z := IsOpenImmersion.lift_fac _ _ _

  let μ : Γ(P, W) ⟶ CommRingCat.of T := Spec.preimage (z' ≫ hW.isoSpec.hom)
  have hμ : Spec.map μ = z' ≫ hW.isoSpec.hom := Spec.map_preimage _

  have hμ₁ : p₁.app V ≫ μ = CommRingCat.ofHom α.toRingHom := by
    apply Spec.map_injective
    rw [Spec.map_comp, hμ, Category.assoc, IsAffineOpen.isoSpec_hom, Scheme.Opens.toSpecΓ_naturality,
      ← Category.assoc]
    have h1 : z' ≫ (p₁ ∣_ V) = Spec.map (CommRingCat.ofHom α.toRingHom) ≫ hV.isoSpec.inv := by
      rw [← cancel_mono V.ι, Category.assoc, morphismRestrict_ι, ← Category.assoc, hz', hz₁, Category.assoc,
        hV.isoSpec_inv_ι]
    rw [h1, Category.assoc, ← hV.isoSpec_hom, Iso.inv_hom_id, Category.comp_id]

  have hμ₂ : p₂.appLE ⊤ W le_top ≫ μ = (Scheme.ΓSpecIso (CommRingCat.of H)).hom ≫ CommRingCat.ofHom χ.toRingHom := by
    apply Spec.map_injective
    rw [Spec.map_comp, hμ, Category.assoc, IsAffineOpen.isoSpec_hom, Scheme.Opens.toSpecΓ_SpecMap_appLE,
      Scheme.Opens.toSpecΓ_top, ← SpecMap_ΓSpecIso_hom, Scheme.Hom.resLE_comp_ι_assoc, ← Category.assoc,
      ← Category.assoc, hz', hz₂, Spec.map_comp]

  have hμε : μ.hom = (Algebra.TensorProduct.lift α χ (fun _ _ => Commute.all _ _)).toRingHom.comp ε.toRingEquiv.toRingHom := by
    have : μ.hom.comp ε.symm.toRingEquiv.toRingHom =
        (Algebra.TensorProduct.lift α χ (fun _ _ => Commute.all _ _)).toRingHom := by
      apply ActDict.ringHom_ext_tmul
      · intro a
        show μ.hom (ε.symm (a ⊗ₜ 1)) = Algebra.TensorProduct.lift α χ _ (a ⊗ₜ 1)
        rw [Algebra.TensorProduct.lift_tmul, map_one, mul_one, ← hε_fst a, AlgEquiv.symm_apply_apply]
        exact congrArg (fun φ : Γ(A, V) ⟶ CommRingCat.of T => φ.hom a) hμ₁
      · intro h
        show μ.hom (ε.symm (1 ⊗ₜ h)) = Algebra.TensorProduct.lift α χ _ (1 ⊗ₜ h)
        rw [Algebra.TensorProduct.lift_tmul, map_one, one_mul, ← hε_snd h, AlgEquiv.symm_apply_apply]
        have := congrArg (fun φ : Γ(Spec (CommRingCat.of H), ⊤) ⟶ CommRingCat.of T =>
          φ.hom ((Scheme.ΓSpecIso (CommRingCat.of H)).inv.hom h)) hμ₂
        simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, CommRingCat.hom_ofHom] at this
        rw [this, ← CommRingCat.comp_apply, Iso.inv_hom_id, CommRingCat.id_apply]
        rfl
    ext w
    have := congrArg (fun F : Γ(A, V) ⊗[K] H →+* T => F (ε w)) this
    simpa using this

  have hfin : act.appLE V W hle ≫ μ =
      CommRingCat.ofHom ((Algebra.TensorProduct.lift α χ (fun _ _ => Commute.all _ _)).comp ρ).toRingHom := by
    ext s
    show μ.hom ((act.appLE V W hle).hom s) = (Algebra.TensorProduct.lift α χ (fun _ _ => Commute.all _ _)) (ρ s)
    rw [hρ, hμε]
    rfl
  have key : z' ≫ act.resLE V W hle = Spec.map (act.appLE V W hle ≫ μ) ≫ hV.isoSpec.inv := by
    rw [← cancel_mono hV.isoSpec.hom, Category.assoc, Category.assoc, Iso.inv_hom_id, Category.comp_id,
      hV.isoSpec_hom, ← Scheme.Opens.toSpecΓ_SpecMap_appLE, ← Category.assoc, ← hW.isoSpec_hom, ← hμ,
      Spec.map_comp]
  rw [← hz', Category.assoc, ← Scheme.Hom.resLE_comp_ι act hle, ← Category.assoc z', key, hfin, Category.assoc,
    hV.isoSpec_inv_ι]
