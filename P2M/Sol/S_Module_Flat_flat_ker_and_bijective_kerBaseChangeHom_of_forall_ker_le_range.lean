import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.SmallObject.Construction
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.RelativeCellComplex.AttachCells
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_TwoChartCech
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
namespace P2MW.S_Module_Flat_flat_ker_and_bijective_kerBaseChangeHom_of_forall_ker_le_range

set_option autoImplicit false

universe u

open TensorProduct

namespace C1Body

open Function

section purity

variable {R : Type u} [CommRing R]
  {Z P Q : Type u} [AddCommGroup Z] [Module R Z] [AddCommGroup P] [Module R P] [AddCommGroup Q] [Module R Q]

theorem lTensor_injective_of_presentation (ι : Z →ₗ[R] P) (δ : P →ₗ[R] Q)
    (hι : Injective ι) (hex : Exact ι δ) (hδ : Surjective δ) [Module.Flat R Q]
    (K F N : Type u) [AddCommGroup K] [Module R K] [AddCommGroup F] [Module R F] [Module.Flat R F]
    [AddCommGroup N] [Module R N] (κ : K →ₗ[R] F) (τ : F →ₗ[R] N) (hκ : Injective κ)
    (hκτ : Exact κ τ) (hτ : Surjective τ) :
    Injective (ι.lTensor N) := by
  have hf : Exact (ι.lTensor K) (δ.lTensor K) := lTensor_exact K hex hδ
  have hg : Exact (ι.lTensor F) (δ.lTensor F) := lTensor_exact F hex hδ
  have hf₂ : Surjective (δ.lTensor K) := LinearMap.lTensor_surjective K hδ
  have hg₁ : Injective (ι.lTensor F) := Module.Flat.lTensor_preserves_injective_linearMap ι hι
  have h₁ : (ι.lTensor F).comp (κ.rTensor Z) = (κ.rTensor P).comp (ι.lTensor K) :=
    TensorProduct.ext' fun _ _ => rfl
  have h₂ : (δ.lTensor F).comp (κ.rTensor P) = (κ.rTensor Q).comp (δ.lTensor K) :=
    TensorProduct.ext' fun _ _ => rfl
  have hi₃ : Injective (κ.rTensor Q) := Module.Flat.rTensor_preserves_injective_linearMap κ hκ
  have hπ₁ : Exact (κ.rTensor Z) (τ.rTensor Z) := rTensor_exact Z hκτ hτ
  have hπ₂ : Exact (κ.rTensor P) (τ.rTensor P) := rTensor_exact P hκτ hτ
  have hπ₁s : Surjective (τ.rTensor Z) := LinearMap.rTensor_surjective Z hτ
  have hG : (ι.lTensor N).comp (τ.rTensor Z) = (τ.rTensor P).comp (ι.lTensor F) :=
    TensorProduct.ext' fun _ _ => rfl
  have hι₃ : Exact (LinearMap.ker (κ.rTensor Q)).subtype (κ.rTensor Q) := LinearMap.exact_subtype_ker_map _
  have hE : Exact (SnakeLemma.δ' (κ.rTensor Z) (κ.rTensor P) (κ.rTensor Q) (ι.lTensor K) (δ.lTensor K) hf
      (ι.lTensor F) (δ.lTensor F) hg h₁ h₂ (LinearMap.ker (κ.rTensor Q)).subtype hι₃
      (τ.rTensor Z) hπ₁ hf₂ hg₁) (ι.lTensor N) :=
    SnakeLemma.exact_δ'_left (κ.rTensor Z) (κ.rTensor P) (κ.rTensor Q) (ι.lTensor K) (δ.lTensor K) hf
      (ι.lTensor F) (δ.lTensor F) hg h₁ h₂ (LinearMap.ker (κ.rTensor Q)).subtype hι₃
      (τ.rTensor Z) hπ₁ (τ.rTensor P) hπ₂ hf₂ hg₁ (ι.lTensor N) hG hπ₁s
  refine (injective_iff_map_eq_zero _).mpr fun x hx => ?_
  obtain ⟨k, hk⟩ := (hE x).mp hx
  have hk0 : k = 0 := by
    apply Subtype.ext
    have h0 : (κ.rTensor Q) k.1 = 0 := k.2
    exact hi₃ (h0.trans (map_zero _).symm)
  rw [← hk, hk0, map_zero]

theorem lTensor_injective_of_flat_right (ι : Z →ₗ[R] P) (δ : P →ₗ[R] Q)
    (hι : Injective ι) (hex : Exact ι δ) (hδ : Surjective δ) [Module.Flat R Q]
    (N : Type u) [AddCommGroup N] [Module R N] :
    Injective (ι.lTensor N) := by
  classical
  have hτ : Surjective (Finsupp.linearCombination R (id : N → N)) :=
    Finsupp.linearCombination_surjective R surjective_id
  have hκτ : Exact (LinearMap.ker (Finsupp.linearCombination R (id : N → N))).subtype
      (Finsupp.linearCombination R (id : N → N)) := LinearMap.exact_subtype_ker_map _
  exact lTensor_injective_of_presentation ι δ hι hex hδ
    (↥(LinearMap.ker (Finsupp.linearCombination R (id : N → N)))) (N →₀ R) N
    (LinearMap.ker (Finsupp.linearCombination R (id : N → N))).subtype
    (Finsupp.linearCombination R (id : N → N)) Subtype.val_injective hκτ hτ

end purity

section complex

variable {R : Type u} [CommRing R]
  (C : ℕ → Type u) [∀ i, AddCommGroup (C i)] [∀ i, Module R (C i)]
  (d : ∀ i, C i →ₗ[R] C (i + 1)) (hdd : ∀ i, d (i + 1) ∘ₗ d i = 0)

abbrev Z (i : ℕ) : Submodule R (C i) := LinearMap.ker (d i)

def δ (i : ℕ) : C i →ₗ[R] Z C d (i + 1) :=
  (d i).codRestrict _ (fun c => by
    show d (i + 1) (d i c) = 0
    rw [← LinearMap.comp_apply, hdd]; rfl)

theorem subtype_comp_δ (i : ℕ) : (Z C d (i + 1)).subtype ∘ₗ δ C d hdd i = d i :=
  LinearMap.subtype_comp_codRestrict _ _ _

theorem exact_subtype_δ (i : ℕ) : Exact (Z C d i).subtype (δ C d hdd i) := by
  rw [LinearMap.exact_iff, δ, LinearMap.ker_codRestrict, Submodule.range_subtype]

theorem δ_surjective (i : ℕ) (hex : LinearMap.ker (d (i + 1)) ≤ LinearMap.range (d i)) :
    Surjective (δ C d hdd i) := by
  intro z
  obtain ⟨c, hc⟩ := hex z.2
  exact ⟨c, Subtype.ext hc⟩

def Inv (i : ℕ) : Prop :=
  Module.Flat R (Z C d i) ∧
    ∀ (N : Type u) [AddCommGroup N] [Module R N], Injective ((Z C d i).subtype.lTensor N)

theorem inv_of_subsingleton [∀ i, Module.Flat R (C i)] (i : ℕ) (h : Subsingleton (C i)) :
    Inv C d i := by
  haveI : Subsingleton (Z C d i) := ⟨fun a b => Subtype.ext (Subsingleton.elim _ _)⟩
  refine ⟨Module.Flat.of_linearEquiv (LinearEquiv.ofSubsingleton (Z C d i) (C i)), fun N _ _ => ?_⟩
  have hz : ∀ w : N ⊗[R] Z C d i, w = 0 := fun w => by
    induction w with
    | zero => rfl
    | tmul a z => rw [Subsingleton.elim z 0, tmul_zero]
    | add a b ha hb => rw [ha, hb, add_zero]
  intro x y _
  rw [hz x, hz y]

include hdd in
theorem step [∀ i, Module.Flat R (C i)] (i : ℕ)
    (hex : LinearMap.ker (d (i + 1)) ≤ LinearMap.range (d i)) (h : Inv C d (i + 1)) :
    Inv C d i := by
  haveI : Module.Flat R (Z C d (i + 1)) := h.1
  have hδ := δ_surjective C d hdd i hex
  have hexact := exact_subtype_δ C d hdd i
  have pure : ∀ (N : Type u) [AddCommGroup N] [Module R N],
      Injective ((Z C d i).subtype.lTensor N) := fun N _ _ =>
    lTensor_injective_of_flat_right _ _ Subtype.val_injective hexact hδ N
  refine ⟨?_, pure⟩
  refine (Module.Flat.iff_rTensor_preserves_injective_linearMap').mpr ?_
  intro N N' _ _ _ _ f hf
  have hcomp : ((Z C d i).subtype.lTensor N') ∘ₗ (f.rTensor (Z C d i)) =
      (f.rTensor (C i)) ∘ₗ ((Z C d i).subtype.lTensor N) :=
    TensorProduct.ext' fun _ _ => rfl
  have hinj : Injective (((Z C d i).subtype.lTensor N') ∘ (f.rTensor (Z C d i))) := by
    rw [← LinearMap.coe_comp, hcomp, LinearMap.coe_comp]
    exact (Module.Flat.rTensor_preserves_injective_linearMap f hf).comp (pure N)
  exact hinj.of_comp

include hdd in
theorem inv_all [∀ i, Module.Flat R (C i)] (n : ℕ) (hbd : ∀ i, n ≤ i → Subsingleton (C i))
    (hex : ∀ i : ℕ, LinearMap.ker (d (i + 1)) ≤ LinearMap.range (d i)) (i : ℕ) : Inv C d i := by
  suffices H : ∀ t i, n ≤ i + t → Inv C d i from H n i (Nat.le_add_left n i)
  intro t
  induction t with
  | zero => intro i hi; exact inv_of_subsingleton C d i (hbd i (by omega))
  | succ t ih =>
    intro i hi
    by_cases hni : n ≤ i
    · exact inv_of_subsingleton C d i (hbd i hni)
    · exact step C d hdd i (hex i) (ih (i + 1) (by omega))

include hdd in
theorem range_lTensor_subtype_eq [∀ i, Module.Flat R (C i)] (n : ℕ) (hbd : ∀ i, n ≤ i → Subsingleton (C i))
    (hex : ∀ i : ℕ, LinearMap.ker (d (i + 1)) ≤ LinearMap.range (d i)) (i : ℕ)
    (N : Type u) [AddCommGroup N] [Module R N] :
    LinearMap.range ((Z C d i).subtype.lTensor N) = LinearMap.ker ((d i).lTensor N) := by
  have hδ := δ_surjective C d hdd i (hex i)
  have hexact := exact_subtype_δ C d hdd i
  have h1 : LinearMap.ker ((δ C d hdd i).lTensor N) = LinearMap.range ((Z C d i).subtype.lTensor N) :=
    (LinearMap.exact_iff.mp (lTensor_exact N hexact hδ))
  have h2 : (d i).lTensor N = ((Z C d (i + 1)).subtype.lTensor N) ∘ₗ ((δ C d hdd i).lTensor N) := by
    rw [← LinearMap.lTensor_comp, subtype_comp_δ]
  rw [← h1, h2, LinearMap.ker_comp_of_ker_eq_bot]
  exact LinearMap.ker_eq_bot.mpr ((inv_all C d hdd n hbd hex (i + 1)).2 N)

end complex

end C1Body

open C1Body in
theorem solution
    {R : Type u} [CommRing R]
    (C : ℕ → Type u) [∀ i, AddCommGroup (C i)] [∀ i, Module R (C i)] [∀ i, Module.Flat R (C i)]
    (d : ∀ i, C i →ₗ[R] C (i + 1)) (hdd : ∀ i, d (i + 1) ∘ₗ d i = 0)
    (n : ℕ) (hbd : ∀ i, n ≤ i → Subsingleton (C i))
    (hex : ∀ i : ℕ, LinearMap.ker (d (i + 1)) ≤ LinearMap.range (d i)) :
    Module.Flat R (LinearMap.ker (d 0)) ∧
      (∀ (A : Type u) [CommRing A] [Algebra R A],
        Function.Bijective (TwoChartCech.kerBaseChangeHom (d 0) A)) ∧
      ∀ (A : Type u) [CommRing A] [Algebra R A] (i : ℕ),
        LinearMap.ker ((d (i + 1)).baseChange A) ≤ LinearMap.range ((d i).baseChange A) := by
  have hinv := inv_all C d hdd n hbd hex
  have hbc : ∀ {M M' : Type u} [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R M']
      (f : M →ₗ[R] M') (A : Type u) [CommRing A] [Algebra R A] (z : A ⊗[R] M),
      f.baseChange A z = f.lTensor A z := fun f A _ _ z =>
    congrFun (LinearMap.baseChange_eq_ltensor (A := A) (f := f)) z
  refine ⟨(hinv 0).1, fun A _ _ => ⟨?_, ?_⟩, fun A _ _ i => ?_⟩
  · refine (injective_iff_map_eq_zero _).mpr fun x hx => ?_
    have hx' : ((LinearMap.ker (d 0)).subtype.baseChange A) x = 0 := by
      rw [← TwoChartCech.kerBaseChangeHom_apply_coe, hx]; rfl
    rw [hbc] at hx'
    exact (hinv 0).2 A (hx'.trans (map_zero _).symm)
  · intro y
    have hy : (y : A ⊗[R] C 0) ∈ LinearMap.ker ((d 0).lTensor A) := by
      rw [LinearMap.mem_ker, ← hbc]; exact y.2
    rw [← range_lTensor_subtype_eq C d hdd n hbd hex 0 A] at hy
    obtain ⟨x, hx⟩ := hy
    refine ⟨x, Subtype.ext ?_⟩
    rw [TwoChartCech.kerBaseChangeHom_apply_coe, hbc, hx]
  · intro y hy
    have hy' : y ∈ LinearMap.ker ((d (i + 1)).lTensor A) := by
      rw [LinearMap.mem_ker, ← hbc]; exact hy
    rw [← range_lTensor_subtype_eq C d hdd n hbd hex (i + 1) A] at hy'
    obtain ⟨x, rfl⟩ := hy'
    obtain ⟨w, rfl⟩ := LinearMap.lTensor_surjective A (δ_surjective C d hdd i (hex i)) x
    refine ⟨w, ?_⟩
    rw [hbc, ← LinearMap.comp_apply, ← LinearMap.lTensor_comp, subtype_comp_δ]
