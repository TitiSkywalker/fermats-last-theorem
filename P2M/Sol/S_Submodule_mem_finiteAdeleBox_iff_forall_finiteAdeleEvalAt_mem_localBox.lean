import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Data.FinEnum
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Tactic.Polynomial.Basic
import Mathlib
import Definitions.Def_Submodule_FiniteAdeleBox
import Definitions.Def_Submodule_LocalBox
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
namespace P2MW.S_Submodule_mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox

open scoped TensorProduct
open IsDedekindDomain NumberField

noncomputable section

local notation "𝔸f" => FiniteAdeleRing (𝓞 ℚ) ℚ
local notation "HOS" => HeightOneSpectrum (𝓞 ℚ)

def la_Zhat : Subring 𝔸f where
  carrier := {a | ∀ v : HOS, a v ∈ v.adicCompletionIntegers ℚ}
  mul_mem' := fun {a b} ha hb v => by
    show (a * b) v ∈ _
    have : (a * b) v = a v * b v := rfl
    rw [this]; exact mul_mem (ha v) (hb v)
  one_mem' := fun v => by
    have : (1 : 𝔸f) v = 1 := rfl
    rw [this]; exact one_mem _
  add_mem' := fun {a b} ha hb v => by
    have : (a + b) v = a v + b v := rfl
    rw [this]; exact add_mem (ha v) (hb v)
  zero_mem' := fun v => by
    have : (0 : 𝔸f) v = 0 := rfl
    rw [this]; exact zero_mem _
  neg_mem' := fun {a} ha v => by
    have : (-a) v = -(a v) := rfl
    rw [this]; exact neg_mem (ha v)

section Coord

variable {K : Type*} [Ring K] [Algebra ℚ K]
variable (S : Type*) [CommRing S] [Algebra ℚ S]

def la_coord {ι : Type*} (b : Module.Basis ι ℚ K) (i : ι) : K ⊗[ℚ] S →ₗ[ℚ] S :=
  TensorProduct.lift ((LinearMap.lsmul ℚ S).comp (b.coord i))

theorem la_coord_tmul {ι : Type*} (b : Module.Basis ι ℚ K) (i : ι) (z : K) (s : S) :
    la_coord S b i (z ⊗ₜ[ℚ] s) = (b.repr z i) • s := by
  unfold la_coord
  rw [TensorProduct.lift.tmul]
  rfl

theorem la_sum_tmul_coord {ι : Type*} [Fintype ι] (b : Module.Basis ι ℚ K) (t : K ⊗[ℚ] S) :
    ∑ i, (b i) ⊗ₜ[ℚ] (la_coord S b i t) = t := by
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero, TensorProduct.tmul_zero, Finset.sum_const_zero]
  | tmul z s =>
      simp only [la_coord_tmul]
      calc ∑ i, b i ⊗ₜ[ℚ] ((b.repr z) i • s)
          = ∑ i, ((b.repr z) i • b i) ⊗ₜ[ℚ] s := by
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [TensorProduct.smul_tmul]
        _ = (∑ i, (b.repr z) i • b i) ⊗ₜ[ℚ] s := by rw [TensorProduct.sum_tmul]
        _ = z ⊗ₜ[ℚ] s := by rw [b.sum_repr]
  | add x y hx hy =>
      simp only [map_add, TensorProduct.tmul_add, Finset.sum_add_distrib, hx, hy]

theorem la_coord_tmul_mem {ι : Type*} (b : Module.Basis ι ℚ K) (R : Subring S) (i : ι)
    {z : K} (hz : z ∈ Submodule.span ℤ (Set.range b)) {s : S} (hs : s ∈ R) :
    la_coord S b i (z ⊗ₜ[ℚ] s) ∈ R := by
  rw [la_coord_tmul]
  obtain ⟨m, hm⟩ := (Module.Basis.mem_span_iff_repr_mem ℤ b z).mp hz i
  rw [← hm, Algebra.smul_def]
  refine R.mul_mem ?_ hs
  have h1 : (algebraMap ℤ ℚ m) = ((m : ℤ) : ℚ) := by rw [algebraMap_int_eq, Int.coe_castRingHom]
  rw [h1, map_intCast]
  exact intCast_mem R m

theorem la_mem_closure_iff_coord {ι : Type*} [Fintype ι] (b : Module.Basis ι ℚ K) (R : Subring S)
    (t : K ⊗[ℚ] S) :
    t ∈ AddSubgroup.closure
        {x : K ⊗[ℚ] S | ∃ z ∈ Submodule.span ℤ (Set.range b), ∃ s : S, s ∈ R ∧ x = z ⊗ₜ[ℚ] s}
      ↔ ∀ i, la_coord S b i t ∈ R := by
  constructor
  · intro ht i
    have hle : AddSubgroup.closure
        {x : K ⊗[ℚ] S | ∃ z ∈ Submodule.span ℤ (Set.range b), ∃ s : S, s ∈ R ∧ x = z ⊗ₜ[ℚ] s}
        ≤ (R.toAddSubgroup).comap (la_coord S b i).toAddMonoidHom := by
      rw [AddSubgroup.closure_le]
      rintro x ⟨z, hz, s, hs, rfl⟩
      rw [SetLike.mem_coe, AddSubgroup.mem_comap]
      exact la_coord_tmul_mem S b R i hz hs
    exact hle ht
  · intro h
    rw [← la_sum_tmul_coord S b t]
    refine AddSubgroup.sum_mem _ fun i _ => ?_
    exact AddSubgroup.subset_closure
      ⟨b i, Submodule.subset_span (Set.mem_range_self i), la_coord S b i t, h i, rfl⟩

end Coord

section Boxes

variable {K : Type*} [Ring K] [Algebra ℚ K]

theorem la_finiteAdeleBox_eq_closure (Λ : Submodule ℤ K) :
    Submodule.finiteAdeleBox Λ = AddSubgroup.closure
      {x : K ⊗[ℚ] 𝔸f | ∃ z ∈ Λ, ∃ s : 𝔸f, s ∈ la_Zhat ∧ x = z ⊗ₜ[ℚ] s} := rfl

theorem la_localBox_eq_closure (Λ : Submodule ℤ K) (v : HOS) :
    Submodule.localBox Λ v = AddSubgroup.closure
      {x : K ⊗[ℚ] v.adicCompletion ℚ | ∃ z ∈ Λ, ∃ s : v.adicCompletion ℚ,
        s ∈ (v.adicCompletionIntegers ℚ).toSubring ∧ x = z ⊗ₜ[ℚ] s} := rfl

theorem la_mem_finiteAdeleBox_iff_coord {ι : Type*} [Fintype ι] (b : Module.Basis ι ℚ K)
    (t : K ⊗[ℚ] 𝔸f) :
    t ∈ Submodule.finiteAdeleBox (Submodule.span ℤ (Set.range b)) ↔
      ∀ i, la_coord 𝔸f b i t ∈ la_Zhat := by
  rw [la_finiteAdeleBox_eq_closure]
  exact la_mem_closure_iff_coord 𝔸f b la_Zhat t

theorem la_mem_localBox_iff_coord {ι : Type*} [Fintype ι] (b : Module.Basis ι ℚ K) (v : HOS)
    (t : K ⊗[ℚ] v.adicCompletion ℚ) :
    t ∈ Submodule.localBox (Submodule.span ℤ (Set.range b)) v ↔
      ∀ i, la_coord (v.adicCompletion ℚ) b i t ∈ v.adicCompletionIntegers ℚ := by
  rw [la_localBox_eq_closure]
  exact la_mem_closure_iff_coord (v.adicCompletion ℚ) b (v.adicCompletionIntegers ℚ).toSubring t

theorem la_coord_finiteAdeleEvalAt {ι : Type*} (b : Module.Basis ι ℚ K) (i : ι) (v : HOS)
    (t : K ⊗[ℚ] 𝔸f) :
    la_coord (v.adicCompletion ℚ) b i (Submodule.finiteAdeleEvalAt K v t) = (la_coord 𝔸f b i t) v := by
  induction t using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero, map_zero]; rfl
  | tmul z a =>
      rw [Submodule.finiteAdeleEvalAt_tmul, la_coord_tmul, la_coord_tmul, Algebra.smul_def,
        Algebra.smul_def]
      rfl
  | add x y hx hy =>
      rw [map_add, map_add, map_add, hx, hy]
      rfl

end Boxes

section LatticeBasis

variable {K : Type*} [Ring K] [Algebra ℚ K]

theorem la_exists_basis_of_isLattice (M : Submodule ℤ K) [Submodule.IsLattice ℚ M] :
    ∃ (n : ℕ) (bM : Module.Basis (Fin n) ℚ K), Submodule.span ℤ (Set.range bM) = M := by
  classical
  haveI : Module.Finite ℤ ↥M := Submodule.IsLattice.finite ℚ _
  haveI : Module.Free ℤ ↥M := Submodule.IsLattice.free ℚ _
  let n := Module.finrank ℤ ↥M
  let bZ : Module.Basis (Fin n) ℤ ↥M := Module.finBasis ℤ ↥M
  refine ⟨n, bZ.extendOfIsLattice ℚ, ?_⟩
  have hrange : Set.range (bZ.extendOfIsLattice ℚ) = M.subtype '' Set.range bZ := by
    ext x
    simp only [Set.mem_range, Module.Basis.extendOfIsLattice_apply, Set.mem_image,
      Submodule.coe_subtype]
    exact ⟨fun ⟨k, hk⟩ => ⟨bZ k, ⟨k, rfl⟩, hk⟩, fun ⟨y, ⟨k, hk⟩, hy⟩ => ⟨k, by rw [hk]; exact hy⟩⟩
  rw [hrange, ← Submodule.map_span, bZ.span_eq, Submodule.map_top, Submodule.range_subtype]

theorem la_exists_basis (Λ : Submodule ℤ K) (hfg : Λ.FG) (hspan : Submodule.span ℚ (Λ : Set K) = ⊤) :
    ∃ (n : ℕ) (bM : Module.Basis (Fin n) ℚ K), Submodule.span ℤ (Set.range bM) = Λ := by
  haveI : Submodule.IsLattice ℚ Λ := ⟨hfg, hspan⟩
  exact la_exists_basis_of_isLattice Λ

end LatticeBasis

section Main

variable {D : Type*} [Ring D] [Algebra ℚ D]

theorem la_L1 (Λ : Submodule ℤ D) (hfg : Λ.FG) (hspan : Submodule.span ℚ (Λ : Set D) = ⊤)
    (x : D ⊗[ℚ] 𝔸f) :
    x ∈ Submodule.finiteAdeleBox Λ ↔ ∀ v : HOS, Submodule.finiteAdeleEvalAt D v x ∈ Submodule.localBox Λ v := by
  obtain ⟨n, b, hb⟩ := la_exists_basis Λ hfg hspan
  rw [← hb, la_mem_finiteAdeleBox_iff_coord]
  constructor
  · intro h v
    rw [la_mem_localBox_iff_coord]
    intro i
    rw [la_coord_finiteAdeleEvalAt]
    exact h i v
  · intro h i v
    have hv := (la_mem_localBox_iff_coord b v _).mp (h v) i
    rwa [la_coord_finiteAdeleEvalAt] at hv

end Main

end

section Solution
open scoped TensorProduct
open IsDedekindDomain NumberField

theorem solution
    {D : Type*} [Ring D] [Algebra ℚ D]
    (Λ : Submodule ℤ D) (hfg : Λ.FG) (hspan : Submodule.span ℚ (Λ : Set D) = ⊤)
    (x : D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) :
    x ∈ Submodule.finiteAdeleBox Λ ↔
      ∀ v : HeightOneSpectrum (𝓞 ℚ), Submodule.finiteAdeleEvalAt D v x ∈ Submodule.localBox Λ v :=
  la_L1 Λ hfg hspan x

end Solution
