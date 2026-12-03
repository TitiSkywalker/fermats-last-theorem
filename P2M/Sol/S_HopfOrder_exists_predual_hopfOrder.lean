import Mathlib.AlgebraicGeometry.Properties
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Tactic.ENatToNat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib
import Definitions.Def_HopfAlgebra_CartierDual
import Definitions.Def_HopfAlgebra_HopfOrderData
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
namespace P2MW.S_HopfOrder_exists_predual_hopfOrder

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000

open scoped TensorProduct

namespace S17Dual

section DualOrder

variable {R : Type*} [CommRing R] {K : Type*} [Field K] [Algebra R K]
variable {A : Type*} [CommRing A] [HopfAlgebra K A] [Algebra R A] [IsScalarTower R K A]
variable [Module.Finite K A] [Coalgebra.IsCocomm K A]
variable [Algebra R (CartierDual K A)] [IsScalarTower R K (CartierDual K A)]

end DualOrder

section Bases

variable {R : Type*} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
variable {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
variable {A : Type*} [CommRing A] [HopfAlgebra K A] [Algebra R A] [IsScalarTower R K A]

noncomputable def basisA (S : Subalgebra R A) [Module.Finite R ↥S]
    (hspan : Submodule.span K (S : Set A) = ⊤) {ι : Type*} (b : Module.Basis ι R ↥S) : Module.Basis ι K A :=
  haveI := HopfOrder.moduleFlat_of_finite (K := K) S
  (Algebra.TensorProduct.basis K b).map (HopfOrder.baseChangeEquiv S hspan).toLinearEquiv

theorem basisA_apply (S : Subalgebra R A) [Module.Finite R ↥S]
    (hspan : Submodule.span K (S : Set A) = ⊤) {ι : Type*} (b : Module.Basis ι R ↥S) (i : ι) :
    basisA S hspan b i = (b i : A) := by
  haveI := HopfOrder.moduleFlat_of_finite (K := K) S
  rw [basisA, Module.Basis.map_apply, Algebra.TensorProduct.basis_apply]
  show HopfOrder.baseChangeEquiv S hspan ((1 : K) ⊗ₜ[R] b i) = _
  rw [HopfOrder.baseChangeEquiv_tmul, one_smul]

theorem basisA_repr_coe (S : Subalgebra R A) [Module.Finite R ↥S]
    (hspan : Submodule.span K (S : Set A) = ⊤) {ι : Type*} [Finite ι] (b : Module.Basis ι R ↥S) (s : ↥S) (i : ι) :
    (basisA S hspan b).repr (s : A) i = algebraMap R K (b.repr s i) := by
  classical

  let f : ↥S →ₗ[R] K := ((basisA S hspan b).coord i).restrictScalars R ∘ₗ (S.val.toLinearMap)
  let g : ↥S →ₗ[R] K := (Algebra.linearMap R K) ∘ₗ (b.coord i)
  have hfg : f = g := by
    apply b.ext
    intro j
    show (basisA S hspan b).repr (S.val (b j)) i = algebraMap R K (b.repr (b j) i)
    rw [Module.Basis.repr_self]
    have : S.val (b j) = basisA S hspan b j := by rw [basisA_apply]; rfl
    rw [this, Module.Basis.repr_self]
    by_cases h : j = i
    · subst h; simp
    · simp [Finsupp.single_apply, h]
  have := LinearMap.congr_fun hfg s
  simpa [f, g] using this

variable [Module.Finite K A] [Coalgebra.IsCocomm K A]
variable [Algebra R (CartierDual K A)] [IsScalarTower R K (CartierDual K A)]

end Bases

section DualIsOrder

variable {R : Type*} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
variable {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
variable {A : Type*} [CommRing A] [HopfAlgebra K A] [Algebra R A] [IsScalarTower R K A]
variable [Module.Finite K A] [Coalgebra.IsCocomm K A]
variable [Algebra R (CartierDual K A)] [IsScalarTower R K (CartierDual K A)]

variable (S : Subalgebra R A) (hfin : Module.Finite R ↥S) (hspan : Submodule.span K (S : Set A) = ⊤)
    (hcomul : ∀ x ∈ S, Coalgebra.comul (R := K) x ∈
      (Algebra.TensorProduct.productMap
          (((Algebra.TensorProduct.includeLeft : A →ₐ[K] A ⊗[K] A).restrictScalars R).comp S.val)
          (((Algebra.TensorProduct.includeRight : A →ₐ[K] A ⊗[K] A).restrictScalars R).comp S.val)).range)
    (hanti : ∀ x ∈ S, HopfAlgebra.antipode K (A := A) x ∈ S)
    (hcounit : ∀ x ∈ S, Coalgebra.counit (R := K) (A := A) x ∈ (algebraMap R K).range)

end DualIsOrder

end S17Dual

namespace S17Dual

section PredualOrder

variable {R : Type*} [CommRing R] {K : Type*} [Field K] [Algebra R K]
variable {A : Type*} [CommRing A] [HopfAlgebra K A] [Algebra R A] [IsScalarTower R K A]
variable [Module.Finite K A] [Coalgebra.IsCocomm K A]
variable [Algebra R (CartierDual K A)] [IsScalarTower R K (CartierDual K A)]

theorem dualDistrib_map_tensorSqHom_mem (T : Subalgebra R (CartierDual K A)) (a c : A)
    (ha : ∀ φ ∈ T, φ a ∈ (algebraMap R K).range) (hc : ∀ φ ∈ T, φ c ∈ (algebraMap R K).range)
    (z : ↥T ⊗[R] ↥T) :
    TensorProduct.dualDistrib K A A
      (TensorProduct.map (CartierDual.toDual K A).toLinearMap (CartierDual.toDual K A).toLinearMap
        (HopfOrder.tensorSqHom (K := K) T z)) (a ⊗ₜ[K] c) ∈ (algebraMap R K).range := by
  induction z with
  | zero => rw [map_zero, map_zero, map_zero, LinearMap.zero_apply]; exact zero_mem _
  | tmul s t =>
      rw [HopfOrder.tensorSqHom_tmul, TensorProduct.map_tmul, TensorProduct.dualDistrib_apply]
      exact mul_mem (ha s s.2) (hc t t.2)
  | add x y hx hy => rw [map_add, map_add, map_add, LinearMap.add_apply]; exact add_mem hx hy

def predualOrder (T : Subalgebra R (CartierDual K A))
    (hcomul : ∀ x ∈ T, Coalgebra.comul (R := K) x ∈
      (Algebra.TensorProduct.productMap
          (((Algebra.TensorProduct.includeLeft : CartierDual K A →ₐ[K] CartierDual K A ⊗[K] CartierDual K A).restrictScalars R).comp T.val)
          (((Algebra.TensorProduct.includeRight : CartierDual K A →ₐ[K] CartierDual K A ⊗[K] CartierDual K A).restrictScalars R).comp T.val)).range)
    (hcounit : ∀ x ∈ T, Coalgebra.counit (R := K) (A := CartierDual K A) x ∈ (algebraMap R K).range) :
    Subalgebra R A where
  carrier := {a | ∀ φ ∈ T, φ a ∈ (algebraMap R K).range}
  mul_mem' {a c} ha hc := by
    intro φ hφ
    rw [← CartierDual.comul_pairing φ a c]
    obtain ⟨z, hz⟩ := (AlgHom.mem_range _).mp (hcomul φ hφ)
    rw [← hz]
    exact dualDistrib_map_tensorSqHom_mem T a c ha hc z
  one_mem' := by
    intro φ hφ
    rw [← CartierDual.counit_apply]
    exact hcounit φ hφ
  add_mem' {a c} ha hc := by
    intro φ hφ
    rw [map_add]
    exact add_mem (ha φ hφ) (hc φ hφ)
  zero_mem' := by
    intro φ _
    rw [map_zero]
    exact zero_mem _
  algebraMap_mem' r := by
    intro φ hφ
    rw [IsScalarTower.algebraMap_apply R K A, Algebra.algebraMap_eq_smul_one, map_smul, smul_eq_mul,
      ← CartierDual.counit_apply]
    exact mul_mem ⟨r, rfl⟩ (hcounit φ hφ)

theorem mem_predualOrder_iff (T : Subalgebra R (CartierDual K A))
    (hcomul : ∀ x ∈ T, Coalgebra.comul (R := K) x ∈
      (Algebra.TensorProduct.productMap
          (((Algebra.TensorProduct.includeLeft : CartierDual K A →ₐ[K] CartierDual K A ⊗[K] CartierDual K A).restrictScalars R).comp T.val)
          (((Algebra.TensorProduct.includeRight : CartierDual K A →ₐ[K] CartierDual K A ⊗[K] CartierDual K A).restrictScalars R).comp T.val)).range)
    (hcounit : ∀ x ∈ T, Coalgebra.counit (R := K) (A := CartierDual K A) x ∈ (algebraMap R K).range) (a : A) :
    a ∈ predualOrder T hcomul hcounit ↔ ∀ φ ∈ T, φ a ∈ (algebraMap R K).range := Iff.rfl

end PredualOrder

section PredualBases

variable {R : Type*} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
variable {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
variable {A : Type*} [CommRing A] [HopfAlgebra K A] [Algebra R A] [IsScalarTower R K A]
variable [Module.Finite K A] [Coalgebra.IsCocomm K A]
variable [Algebra R (CartierDual K A)] [IsScalarTower R K (CartierDual K A)]

noncomputable def basisP (T : Subalgebra R (CartierDual K A)) [Module.Finite R ↥T]
    (hspan : Submodule.span K (T : Set (CartierDual K A)) = ⊤) {ι : Type*} [Finite ι] [DecidableEq ι]
    (β : Module.Basis ι R ↥T) : Module.Basis ι K A :=
  (((basisA T hspan β).map (CartierDual.toDual K A)).dualBasis).map (Module.evalEquiv K A).symm

theorem apply_basisP (T : Subalgebra R (CartierDual K A)) [Module.Finite R ↥T]
    (hspan : Submodule.span K (T : Set (CartierDual K A)) = ⊤) {ι : Type*} [Finite ι] [DecidableEq ι]
    (β : Module.Basis ι R ↥T) (φ : CartierDual K A) (i : ι) :
    φ (basisP T hspan β i) = (basisA T hspan β).repr φ i := by
  rw [basisP, Module.Basis.map_apply]
  have h := Module.apply_evalEquiv_symm_apply K A (CartierDual.toDual K A φ)
    (((basisA T hspan β).map (CartierDual.toDual K A)).dualBasis i)
  rw [CartierDual.toDual_apply] at h
  rw [h, Module.Basis.dualBasis_apply, Module.Basis.map_repr, LinearEquiv.trans_apply,
    LinearEquiv.symm_apply_apply]

theorem basisP_repr (T : Subalgebra R (CartierDual K A)) [Module.Finite R ↥T]
    (hspan : Submodule.span K (T : Set (CartierDual K A)) = ⊤) {ι : Type*} [Fintype ι] [DecidableEq ι]
    (β : Module.Basis ι R ↥T) (a : A) (i : ι) :
    (basisP T hspan β).repr a i = (β i : CartierDual K A) a := by

  have ha : a = ∑ j, (basisP T hspan β).repr a j • basisP T hspan β j := ((basisP T hspan β).sum_repr a).symm
  have key : (β i : CartierDual K A) a = ∑ j, (basisP T hspan β).repr a j * (β i : CartierDual K A) (basisP T hspan β j) := by
    conv_lhs => rw [ha]
    rw [map_sum]
    simp only [map_smul, smul_eq_mul]
  rw [key]
  have hδ : ∀ j, (β i : CartierDual K A) (basisP T hspan β j) = if j = i then 1 else 0 := by
    intro j
    rw [apply_basisP, ← basisA_apply T hspan β i, Module.Basis.repr_self, Finsupp.single_apply]
    by_cases h : j = i
    · subst h; simp
    · simp [h, Ne.symm h]
  simp only [hδ, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]

theorem basisP_mem (T : Subalgebra R (CartierDual K A)) [Module.Finite R ↥T]
    (hspan : Submodule.span K (T : Set (CartierDual K A)) = ⊤) {ι : Type*} [Finite ι] [DecidableEq ι]
    (β : Module.Basis ι R ↥T) (i : ι) :
    ∀ φ ∈ T, φ (basisP T hspan β i) ∈ (algebraMap R K).range := by
  intro φ hφ
  rw [apply_basisP, basisA_repr_coe T hspan β ⟨φ, hφ⟩ i]
  exact ⟨_, rfl⟩

theorem mem_span_basisP (T : Subalgebra R (CartierDual K A)) [Module.Finite R ↥T]
    (hspan : Submodule.span K (T : Set (CartierDual K A)) = ⊤) {ι : Type*} [Fintype ι] [DecidableEq ι]
    (β : Module.Basis ι R ↥T) (a : A) (ha : ∀ φ ∈ T, φ a ∈ (algebraMap R K).range) :
    a ∈ Submodule.span R (Set.range (basisP T hspan β)) := by
  have ha' : a = ∑ i, (basisP T hspan β).repr a i • basisP T hspan β i := ((basisP T hspan β).sum_repr a).symm
  rw [ha']
  refine Submodule.sum_mem _ fun i _ => ?_
  obtain ⟨r, hr⟩ := ha (β i : CartierDual K A) (β i).2
  rw [basisP_repr, ← hr, algebraMap_smul]
  exact Submodule.smul_mem _ r (Submodule.subset_span ⟨i, rfl⟩)

end PredualBases

section PredualIsOrder

variable {R : Type*} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
variable {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
variable {A : Type*} [CommRing A] [HopfAlgebra K A] [Algebra R A] [IsScalarTower R K A]
variable [Module.Finite K A] [Coalgebra.IsCocomm K A]
variable [Algebra R (CartierDual K A)] [IsScalarTower R K (CartierDual K A)]

variable (T : Subalgebra R (CartierDual K A)) (hfin : Module.Finite R ↥T)
    (hspan : Submodule.span K (T : Set (CartierDual K A)) = ⊤)
    (hcomul : ∀ x ∈ T, Coalgebra.comul (R := K) x ∈
      (Algebra.TensorProduct.productMap
          (((Algebra.TensorProduct.includeLeft : CartierDual K A →ₐ[K] CartierDual K A ⊗[K] CartierDual K A).restrictScalars R).comp T.val)
          (((Algebra.TensorProduct.includeRight : CartierDual K A →ₐ[K] CartierDual K A ⊗[K] CartierDual K A).restrictScalars R).comp T.val)).range)
    (hanti : ∀ x ∈ T, HopfAlgebra.antipode K (A := CartierDual K A) x ∈ T)
    (hcounit : ∀ x ∈ T, Coalgebra.counit (R := K) (A := CartierDual K A) x ∈ (algebraMap R K).range)

theorem toSubmodule_predualOrder_eq [Module.Finite R ↥T] {ι : Type*} [Fintype ι] [DecidableEq ι]
    (β : Module.Basis ι R ↥T) :
    Subalgebra.toSubmodule (predualOrder T hcomul hcounit) = Submodule.span R (Set.range (basisP T hspan β)) := by
  apply le_antisymm
  · intro a ha
    exact mem_span_basisP T hspan β a ha
  · refine Submodule.span_le.mpr ?_
    rintro _ ⟨i, rfl⟩
    exact basisP_mem T hspan β i

include hfin hspan in
theorem finite_predualOrder : Module.Finite R ↥(predualOrder T hcomul hcounit) := by
  classical
  haveI := hfin
  haveI := HopfOrder.moduleFree_of_finite (K := K) T
  have hfg : (Subalgebra.toSubmodule (predualOrder T hcomul hcounit)).FG := by
    rw [toSubmodule_predualOrder_eq T hspan hcomul hcounit (Module.Free.chooseBasis R ↥T)]
    exact Submodule.fg_span (Set.finite_range _)
  exact Module.Finite.iff_fg.mpr hfg

include hfin hspan in
theorem span_predualOrder : Submodule.span K ((predualOrder T hcomul hcounit : Subalgebra R A) : Set A) = ⊤ := by
  classical
  haveI := hfin
  haveI := HopfOrder.moduleFree_of_finite (K := K) T
  apply eq_top_iff.mpr
  exact (basisP T hspan (Module.Free.chooseBasis R ↥T)).span_eq.ge.trans
    (Submodule.span_mono (by rintro _ ⟨i, rfl⟩; exact basisP_mem T hspan _ i))

theorem counit_predualOrder : ∀ a ∈ predualOrder T hcomul hcounit,
    Coalgebra.counit (R := K) (A := A) a ∈ (algebraMap R K).range := by
  intro a ha
  rw [← CartierDual.one_apply (R := K) (A := A) a]
  exact ha 1 T.one_mem

include hanti in
theorem antipode_predualOrder : ∀ a ∈ predualOrder T hcomul hcounit,
    HopfAlgebra.antipode K (A := A) a ∈ predualOrder T hcomul hcounit := by
  intro a ha φ hφ
  rw [← CartierDual.antipode_apply]
  exact ha _ (hanti φ hφ)

theorem tensorP_repr_eq_pairing {ι : Type*} [Fintype ι] [DecidableEq ι] [Module.Finite R ↥T] (β : Module.Basis ι R ↥T)
    (w : A ⊗[K] A) (i j : ι) :
    ((basisP T hspan β).tensorProduct (basisP T hspan β)).repr w (i, j) =
      TensorProduct.dualDistrib K A A
        (CartierDual.toDual K A (β i : CartierDual K A) ⊗ₜ[K] CartierDual.toDual K A (β j : CartierDual K A)) w := by
  induction w with
  | zero => simp
  | add x y hx hy => simp only [map_add, Finsupp.add_apply, hx, hy]
  | tmul a c =>
      rw [Module.Basis.tensorProduct_repr_tmul_apply, TensorProduct.dualDistrib_apply]
      simp only [CartierDual.toDual_apply, basisP_repr, smul_eq_mul]
      exact mul_comm _ _

include hfin hspan in
theorem comul_predualOrder : ∀ a ∈ predualOrder T hcomul hcounit, Coalgebra.comul (R := K) a ∈
    (Algebra.TensorProduct.productMap
          (((Algebra.TensorProduct.includeLeft : A →ₐ[K] A ⊗[K] A).restrictScalars R).comp (predualOrder T hcomul hcounit).val)
          (((Algebra.TensorProduct.includeRight : A →ₐ[K] A ⊗[K] A).restrictScalars R).comp (predualOrder T hcomul hcounit).val)).range := by
  intro a ha
  classical
  haveI := hfin
  haveI := HopfOrder.moduleFree_of_finite (K := K) T
  let β := Module.Free.chooseBasis R ↥T
  let B := (basisP T hspan β).tensorProduct (basisP T hspan β)
  set w := Coalgebra.comul (R := K) a with hw
  have hcoord : ∀ ij : _ × _, B.repr w ij ∈ (algebraMap R K).range := by
    rintro ⟨i, j⟩
    have h1 : B.repr w (i, j) = ((β i : CartierDual K A) * (β j : CartierDual K A)) a := by
      refine (tensorP_repr_eq_pairing T hspan β w i j).trans ?_
      rw [hw]
      exact (CartierDual.mul_apply _ _ a).symm
    rw [h1]
    exact ha _ (T.mul_mem (β i).2 (β j).2)
  choose r hr using hcoord
  have hw' : w = ∑ ij, B.repr w ij • B ij := (B.sum_repr w).symm
  rw [hw']
  refine Subalgebra.sum_mem _ fun ij _ => ?_
  obtain ⟨i, j⟩ := ij
  rw [← hr, algebraMap_smul, Module.Basis.tensorProduct_apply]
  refine Subalgebra.smul_mem _ ?_ _
  exact (AlgHom.mem_range _).mpr
    ⟨(⟨basisP T hspan β i, basisP_mem T hspan β i⟩ : ↥(predualOrder T hcomul hcounit)) ⊗ₜ[R]
      (⟨basisP T hspan β j, basisP_mem T hspan β j⟩ : ↥(predualOrder T hcomul hcounit)),
     HopfOrder.tensorSqHom_tmul (K := K) (predualOrder T hcomul hcounit) _ _⟩

end PredualIsOrder

end S17Dual

namespace S17Dual

section Packaging

variable {R : Type*} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
variable {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
variable {A : Type*} [CommRing A] [HopfAlgebra K A] [Algebra R A] [IsScalarTower R K A]
variable [Module.Finite K A] [Coalgebra.IsCocomm K A]
variable [Algebra R (CartierDual K A)] [IsScalarTower R K (CartierDual K A)]

theorem childII (T : Subalgebra R (CartierDual K A))
    (hfin : Module.Finite R ↥T) (hspan : Submodule.span K (T : Set (CartierDual K A)) = ⊤)
    (hcomul : ∀ x ∈ T, Coalgebra.comul (R := K) x ∈
        (Algebra.TensorProduct.productMap
          (((Algebra.TensorProduct.includeLeft : CartierDual K A →ₐ[K] CartierDual K A ⊗[K] CartierDual K A).restrictScalars R).comp T.val)
          (((Algebra.TensorProduct.includeRight : CartierDual K A →ₐ[K] CartierDual K A ⊗[K] CartierDual K A).restrictScalars R).comp T.val)).range)
    (hanti : ∀ x ∈ T, HopfAlgebra.antipode K (A := CartierDual K A) x ∈ T)
    (hcounit : ∀ x ∈ T, Coalgebra.counit (R := K) (A := CartierDual K A) x ∈ (algebraMap R K).range) :
    ∃ S : Subalgebra R A,
      (∀ a : A, a ∈ S ↔ ∀ φ ∈ T, φ a ∈ (algebraMap R K).range) ∧
      Module.Finite R ↥S ∧ Submodule.span K (S : Set A) = ⊤ ∧
      (∀ x ∈ S, Coalgebra.comul (R := K) x ∈
        (Algebra.TensorProduct.productMap
          (((Algebra.TensorProduct.includeLeft : A →ₐ[K] A ⊗[K] A).restrictScalars R).comp S.val)
          (((Algebra.TensorProduct.includeRight : A →ₐ[K] A ⊗[K] A).restrictScalars R).comp S.val)).range) ∧
      (∀ x ∈ S, HopfAlgebra.antipode K (A := A) x ∈ S) ∧
      (∀ x ∈ S, Coalgebra.counit (R := K) (A := A) x ∈ (algebraMap R K).range) :=
  ⟨predualOrder T hcomul hcounit, mem_predualOrder_iff T hcomul hcounit, finite_predualOrder T hfin hspan hcomul hcounit,
    span_predualOrder T hfin hspan hcomul hcounit, comul_predualOrder T hfin hspan hcomul hcounit,
    antipode_predualOrder T hcomul hanti hcounit, counit_predualOrder T hcomul hcounit⟩

end Packaging

end S17Dual

theorem solution
    {R : Type*} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
    {A : Type*} [CommRing A] [HopfAlgebra K A] [Algebra R A] [IsScalarTower R K A]
    [Module.Finite K A] [Coalgebra.IsCocomm K A]
    [Algebra R (CartierDual K A)] [IsScalarTower R K (CartierDual K A)]
    (T : Subalgebra R (CartierDual K A))
    (hfin : Module.Finite R ↥T) (hspan : Submodule.span K (T : Set (CartierDual K A)) = ⊤)
    (hcomul : ∀ x ∈ T, Coalgebra.comul (R := K) x ∈
        (Algebra.TensorProduct.productMap
          (((Algebra.TensorProduct.includeLeft : CartierDual K A →ₐ[K] CartierDual K A ⊗[K] CartierDual K A).restrictScalars R).comp T.val)
          (((Algebra.TensorProduct.includeRight : CartierDual K A →ₐ[K] CartierDual K A ⊗[K] CartierDual K A).restrictScalars R).comp T.val)).range)
    (hanti : ∀ x ∈ T, HopfAlgebra.antipode K (A := CartierDual K A) x ∈ T)
    (hcounit : ∀ x ∈ T, Coalgebra.counit (R := K) (A := CartierDual K A) x ∈ (algebraMap R K).range) :
    ∃ S : Subalgebra R A,
      (∀ a : A, a ∈ S ↔ ∀ φ ∈ T, φ a ∈ (algebraMap R K).range) ∧
      Module.Finite R ↥S ∧ Submodule.span K (S : Set A) = ⊤ ∧
      (∀ x ∈ S, Coalgebra.comul (R := K) x ∈
        (Algebra.TensorProduct.productMap
          (((Algebra.TensorProduct.includeLeft : A →ₐ[K] A ⊗[K] A).restrictScalars R).comp S.val)
          (((Algebra.TensorProduct.includeRight : A →ₐ[K] A ⊗[K] A).restrictScalars R).comp S.val)).range) ∧
      (∀ x ∈ S, HopfAlgebra.antipode K (A := A) x ∈ S) ∧
      (∀ x ∈ S, Coalgebra.counit (R := K) (A := A) x ∈ (algebraMap R K).range) :=
  S17Dual.childII T hfin hspan hcomul hanti hcounit
