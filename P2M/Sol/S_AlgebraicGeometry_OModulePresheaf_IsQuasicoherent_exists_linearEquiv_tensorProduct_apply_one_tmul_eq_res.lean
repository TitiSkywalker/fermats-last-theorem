import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Affine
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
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
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddLat
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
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
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_IsQuasicoherent_exists_linearEquiv_tensorProduct_apply_one_tmul_eq_res

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry Opposite TopologicalSpace
open scoped TensorProduct

noncomputable section

namespace P2mQcSubAffine

section POU

variable {B : Type u} [CommRing B] {M : Type u} [AddCommGroup M] [Module B M]

theorem mem_of_forall_pow_smul_mem (T : Finset B) (hT : Ideal.span (T : Set B) = ⊤) (N' : Submodule B M) (y : M)
    (h : ∀ t ∈ T, ∃ n : ℕ, t ^ n • y ∈ N') : y ∈ N' := by
  classical
  choose n hn using h
  let e : ℕ := T.sup fun t => if ht : t ∈ T then n t ht else 0
  have hpow : ∀ t ∈ T, t ^ e • y ∈ N' := by
    intro t ht
    have hle : n t ht ≤ e := by
      have := Finset.le_sup (f := fun t => if ht : t ∈ T then n t ht else 0) ht
      simpa [ht] using this
    have : t ^ e = t ^ (e - n t ht) * t ^ n t ht := by rw [← pow_add, Nat.sub_add_cancel hle]
    rw [this, mul_smul]
    exact N'.smul_mem _ (hn t ht)
  let 𝔞 : Ideal B := N'.comap (LinearMap.toSpanSingleton B M y)
  have hsub : ((fun x : B => x ^ e) '' (T : Set B)) ⊆ (𝔞 : Set B) := by
    rintro _ ⟨t, ht, rfl⟩
    show (t ^ e) • y ∈ N'
    exact hpow t ht
  have htop : 𝔞 = ⊤ := by
    have h1 := Ideal.span_pow_eq_top (T : Set B) hT e
    exact eq_top_iff.mpr (h1 ▸ Ideal.span_le.mpr hsub)
  have : (1 : B) ∈ 𝔞 := htop ▸ Submodule.mem_top
  have h1 : (1 : B) • y ∈ N' := this
  rwa [one_smul] at h1

end POU

section RingFacts

variable {X : Scheme.{u}}

abbrev rf {A C : X.Opens} (h : C ≤ A) : Γ(X, A) →+* Γ(X, C) := (X.presheaf.map (homOfLE h).op).hom

theorem rf_rf {A C D : X.Opens} (hCA : C ≤ A) (hDC : D ≤ C) (a : Γ(X, A)) : rf hDC (rf hCA a) = rf (hDC.trans hCA) a := by
  change (X.presheaf.map (homOfLE hCA).op ≫ X.presheaf.map (homOfLE hDC).op).hom a = _
  rw [← Functor.map_comp]; rfl

theorem exists_pow_mul_eq_zero (A : X.affineOpens) (g : Γ(X, A.1)) (D : X.Opens) (hD : D ≤ A.1)
    (hDeq : D = X.basicOpen g) (b : Γ(X, A.1)) (hb : rf hD b = 0) : ∃ m : ℕ, g ^ m * b = 0 := by
  subst hDeq
  haveI : IsLocalization.Away g Γ(X, X.basicOpen g) := A.2.isLocalization_basicOpen g
  have halg : algebraMap Γ(X, A.1) Γ(X, X.basicOpen g) b = rf hD b := rfl
  rw [← halg] at hb
  obtain ⟨⟨_, m, rfl⟩, hm⟩ := (IsLocalization.map_eq_zero_iff (Submonoid.powers g) _ _).mp hb
  exact ⟨m, hm⟩

theorem exists_pow_mul_eq_rf (A : X.affineOpens) (g : Γ(X, A.1)) (z : Γ(X, X.basicOpen g)) :
    ∃ (m : ℕ) (a : Γ(X, A.1)), rf (X.basicOpen_le g) a = rf (X.basicOpen_le g) (g ^ m) * z := by
  haveI : IsLocalization.Away g Γ(X, X.basicOpen g) := A.2.isLocalization_basicOpen g
  obtain ⟨⟨a, ⟨_, m, rfl⟩⟩, h⟩ := IsLocalization.surj (Submonoid.powers g) z
  refine ⟨m, a, ?_⟩
  change algebraMap _ _ a = algebraMap _ _ (g ^ m) * z
  rw [← h, mul_comm]

end RingFacts

section DatumFacts

variable {R : Type u} [CommRing R] {X : Scheme.{u}} {π : X ⟶ Spec (.of R)} (G : OModulePresheaf π)
  (hG : G.IsQuasicoherent)

include hG in
theorem exists_pow_smul_eq_zero (A : X.affineOpens) (g : Γ(X, A.1)) (D : X.Opens) (hD : D ≤ A.1)
    (hDeq : D = X.basicOpen g) (y : G.obj A.1) (hy : G.res hD y = 0) : ∃ m : ℕ, (g ^ m) • y = 0 := by
  subst hDeq
  exact (hG A g).2 y hy

end DatumFacts

section Main

variable {R : Type u} [CommRing R] {X : Scheme.{u}} {π : X ⟶ Spec (.of R)} (G : OModulePresheaf π)
  (hG : G.IsQuasicoherent) (U V : X.affineOpens) (h : V.1 ≤ U.1)

def resLin : letI := Module.compHom (G.obj V.1) (rf h); G.obj U.1 →ₗ[Γ(X, U.1)] G.obj V.1 :=
  letI := Module.compHom (G.obj V.1) (rf h)
  { toFun := G.res h
    map_add' := fun x y => map_add _ x y
    map_smul' := fun a x => G.res_smul h a x }

def theta : letI := (rf h).toAlgebra; letI := Module.compHom (G.obj V.1) (rf h);
    Γ(X, V.1) ⊗[Γ(X, U.1)] G.obj U.1 →ₗ[Γ(X, V.1)] G.obj V.1 :=
  letI := (rf h).toAlgebra
  letI := Module.compHom (G.obj V.1) (rf h)
  haveI : IsScalarTower Γ(X, U.1) Γ(X, V.1) (G.obj V.1) := IsScalarTower.of_algebraMap_smul fun _ _ => rfl
  (resLin G U V h).liftBaseChange Γ(X, V.1)

theorem theta_tmul (b : Γ(X, V.1)) (x : G.obj U.1) :
    letI := (rf h).toAlgebra; theta G U V h (b ⊗ₜ x) = b • G.res h x := by
  letI := (rf h).toAlgebra
  letI := Module.compHom (G.obj V.1) (rf h)
  haveI : IsScalarTower Γ(X, U.1) Γ(X, V.1) (G.obj V.1) := IsScalarTower.of_algebraMap_smul fun _ _ => rfl
  exact LinearMap.liftBaseChange_tmul Γ(X, V.1) (resLin G U V h) b x

theorem span_eq_top :
    Ideal.span ((fun r => rf h r) '' {r : Γ(X, U.1) | X.basicOpen r ≤ V.1}) = ⊤ := by
  rw [← V.2.iSup_basicOpen_eq_self_iff]
  apply le_antisymm
  · exact iSup_le fun f => X.basicOpen_le _
  · intro x hx
    obtain ⟨r, hrV, hxr⟩ := U.2.exists_basicOpen_le ⟨x, hx⟩ (h hx)
    have hmem : rf h r ∈ (fun r => rf h r) '' {r : Γ(X, U.1) | X.basicOpen r ≤ V.1} := ⟨r, hrV, rfl⟩
    refine Opens.mem_iSup.mpr ⟨⟨rf h r, hmem⟩, ?_⟩
    show x ∈ X.basicOpen (X.presheaf.map (homOfLE h).op r)
    rw [Scheme.basicOpen_res]
    exact ⟨hx, hxr⟩

theorem exists_finset :
    ∃ T : Finset Γ(X, V.1), Ideal.span (T : Set Γ(X, V.1)) = ⊤ ∧
      ∀ t ∈ T, ∃ r : Γ(X, U.1), X.basicOpen r ≤ V.1 ∧ rf h r = t := by
  have h1 : (1 : Γ(X, V.1)) ∈ Ideal.span ((fun r => rf h r) '' {r : Γ(X, U.1) | X.basicOpen r ≤ V.1}) := by
    rw [span_eq_top U V h]; exact Submodule.mem_top
  obtain ⟨T, hTsub, hT1⟩ := Submodule.mem_span_finite_of_mem_span h1
  refine ⟨T, (Ideal.eq_top_iff_one _).mpr hT1, fun t ht => ?_⟩
  obtain ⟨r, hr, hrt⟩ := hTsub ht
  exact ⟨r, hr, hrt⟩

theorem exists_pow_mul_eq_res (r : Γ(X, U.1)) (hr : X.basicOpen r ≤ V.1) (b : Γ(X, V.1)) :
    ∃ (n : ℕ) (a : Γ(X, U.1)), rf h r ^ n * b = rf h a := by

  obtain ⟨m, a, ha⟩ := exists_pow_mul_eq_rf U r (rf hr b)

  have hzero : rf hr (rf h (r ^ m) * b - rf h a) = 0 := by
    rw [map_sub, map_mul, rf_rf, rf_rf, ha, sub_self]
  have hDeq : X.basicOpen r = X.basicOpen (rf h r) := by
    change _ = X.basicOpen (X.presheaf.map (homOfLE h).op r)
    rw [Scheme.basicOpen_res, inf_eq_right.mpr hr]
  obtain ⟨k, hk⟩ := exists_pow_mul_eq_zero V (rf h r) (X.basicOpen r) hr hDeq _ hzero
  refine ⟨k + m, r ^ k * a, ?_⟩
  have hk' : rf h r ^ k * (rf h r ^ m * b) - rf h r ^ k * rf h a = 0 := by
    rw [← mul_sub, ← map_pow (rf h) r m]; exact hk
  rw [map_mul, map_pow, ← sub_eq_zero, pow_add, mul_assoc]
  exact hk'

theorem exists_pow_smul_eq_one_tmul (r : Γ(X, U.1)) (hr : X.basicOpen r ≤ V.1) :
    letI := (rf h).toAlgebra
    ∀ t : Γ(X, V.1) ⊗[Γ(X, U.1)] G.obj U.1, ∃ (N : ℕ) (x' : G.obj U.1), rf h r ^ N • t = (1 : Γ(X, V.1)) ⊗ₜ x' := by
  letI := (rf h).toAlgebra
  have key : ∀ (m : ℕ) (x : G.obj U.1),
      rf h r ^ m • ((1 : Γ(X, V.1)) ⊗ₜ[Γ(X, U.1)] x) = (1 : Γ(X, V.1)) ⊗ₜ[Γ(X, U.1)] (r ^ m • x) := by
    intro m x
    rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one, TensorProduct.tmul_smul, TensorProduct.smul_tmul',
      Algebra.smul_def, mul_one, ← map_pow]
    rfl
  intro t
  induction t using TensorProduct.induction_on with
  | zero => exact ⟨0, 0, by rw [smul_zero, TensorProduct.tmul_zero]⟩
  | tmul b x =>
    obtain ⟨n, a, ha⟩ := exists_pow_mul_eq_res U V h r hr b
    refine ⟨n, a • x, ?_⟩
    rw [TensorProduct.smul_tmul', smul_eq_mul, ha, TensorProduct.tmul_smul, TensorProduct.smul_tmul', Algebra.smul_def,
      mul_one]
    rfl
  | add t₁ t₂ h₁ h₂ =>
    obtain ⟨N₁, x₁, hx₁⟩ := h₁
    obtain ⟨N₂, x₂, hx₂⟩ := h₂
    refine ⟨N₁ + N₂, r ^ N₂ • x₁ + r ^ N₁ • x₂, ?_⟩
    rw [smul_add, TensorProduct.tmul_add, ← key, ← key, ← hx₁, ← hx₂, ← mul_smul, ← mul_smul, ← pow_add, ← pow_add,
      Nat.add_comm N₂ N₁]

include hG in

theorem theta_injective : Function.Injective (theta G U V h) := by
  letI := (rf h).toAlgebra
  letI := Module.compHom (G.obj V.1) (rf h)
  haveI : IsScalarTower Γ(X, U.1) Γ(X, V.1) (G.obj V.1) := IsScalarTower.of_algebraMap_smul fun _ _ => rfl
  rw [← LinearMap.ker_eq_bot, eq_bot_iff]
  intro t ht
  rw [LinearMap.mem_ker] at ht
  obtain ⟨T, hT, hTr⟩ := exists_finset U V h
  refine mem_of_forall_pow_smul_mem T hT ⊥ t fun s hs => ?_
  obtain ⟨r, hr, rfl⟩ := hTr s hs
  obtain ⟨N, x', hx'⟩ := exists_pow_smul_eq_one_tmul G U V h r hr t

  have hres : G.res h x' = 0 := by
    have := congrArg (theta G U V h) hx'
    rw [map_smul, ht, smul_zero, theta_tmul, one_smul] at this
    exact this.symm

  have hresD : G.res (X.basicOpen_le r) x' = 0 := by
    have : G.res hr (G.res h x') = G.res (X.basicOpen_le r) x' := G.res_res hr h x'
    rw [← this, hres, map_zero]
  obtain ⟨M, hM⟩ := (hG U r).2 x' hresD
  refine ⟨N + M, ?_⟩
  rw [Submodule.mem_bot, pow_add, mul_comm, mul_smul, hx', TensorProduct.smul_tmul', smul_eq_mul, mul_one,
    ← map_pow]
  change (algebraMap Γ(X, U.1) Γ(X, V.1) (r ^ M)) ⊗ₜ[Γ(X, U.1)] x' = 0
  rw [Algebra.algebraMap_eq_smul_one, ← TensorProduct.smul_tmul', ← TensorProduct.tmul_smul, hM, TensorProduct.tmul_zero]

include hG in

theorem theta_surjective : Function.Surjective (theta G U V h) := by
  letI := (rf h).toAlgebra
  letI := Module.compHom (G.obj V.1) (rf h)
  haveI : IsScalarTower Γ(X, U.1) Γ(X, V.1) (G.obj V.1) := IsScalarTower.of_algebraMap_smul fun _ _ => rfl
  rw [← LinearMap.range_eq_top, eq_top_iff]
  intro y _
  obtain ⟨T, hT, hTr⟩ := exists_finset U V h
  refine mem_of_forall_pow_smul_mem T hT _ y fun s hs => ?_
  obtain ⟨r, hr, rfl⟩ := hTr s hs

  obtain ⟨n, x, hx⟩ := (hG U r).1 (G.res hr y)

  have hzero : G.res hr (theta G U V h ((1 : Γ(X, V.1)) ⊗ₜ x) - rf h r ^ n • y) = 0 := by
    rw [map_sub, theta_tmul, one_smul, G.res_res hr h x, G.res_smul, ← map_pow]
    have e1 : G.res (hr.trans h) x = G.res (X.basicOpen_le r) x := rfl
    rw [e1, hx, sub_eq_zero]
    congr 1
    change _ = rf hr (rf h (r ^ n))
    rw [rf_rf]
  have hDeq : X.basicOpen r = X.basicOpen (rf h r) := by
    change _ = X.basicOpen (X.presheaf.map (homOfLE h).op r)
    rw [Scheme.basicOpen_res, inf_eq_right.mpr hr]
  obtain ⟨m, hm⟩ := exists_pow_smul_eq_zero G hG V (rf h r) (X.basicOpen r) hr hDeq _ hzero
  refine ⟨m + n, ?_⟩
  rw [smul_sub, sub_eq_zero, ← mul_smul, ← pow_add, ← map_smul] at hm
  rw [← hm]
  exact LinearMap.mem_range_self _ _

include hG in
theorem main :
    letI := (X.presheaf.map (homOfLE h).op).hom.toAlgebra
    ∃ β : Γ(X, V.1) ⊗[Γ(X, U.1)] G.obj U.1 ≃ₗ[Γ(X, V.1)] G.obj V.1,
      ∀ x : G.obj U.1, β (1 ⊗ₜ x) = G.res h x := by
  letI := (rf h).toAlgebra
  refine ⟨LinearEquiv.ofBijective (theta G U V h) ⟨theta_injective G hG U V h, theta_surjective G hG U V h⟩,
    fun x => ?_⟩
  rw [LinearEquiv.ofBijective_apply, theta_tmul, one_smul]

end Main

end P2mQcSubAffine

end

theorem solution
    {R : Type u} [CommRing R] {X : Scheme.{u}} {π : X ⟶ Spec (.of R)} (G : OModulePresheaf π)
    (hG : G.IsQuasicoherent) (U V : X.affineOpens) (h : V.1 ≤ U.1) :
    letI := (X.presheaf.map (homOfLE h).op).hom.toAlgebra
    ∃ β : Γ(X, V.1) ⊗[Γ(X, U.1)] G.obj U.1 ≃ₗ[Γ(X, V.1)] G.obj V.1,
      ∀ x : G.obj U.1, β (1 ⊗ₜ x) = G.res h x :=
  P2mQcSubAffine.main G hG U V h
