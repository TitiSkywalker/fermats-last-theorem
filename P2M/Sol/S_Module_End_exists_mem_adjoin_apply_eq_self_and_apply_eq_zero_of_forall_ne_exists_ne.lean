module
public import Mathlib.RingTheory.Adjoin.Basic
public import Mathlib.LinearAlgebra.Span.Basic
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Data.Fintype.Basic
public import P2M.Util
import all Aesop.Builder.Tactic
import all Aesop.EMap
import all Aesop.Forward.Substitution
import all Aesop.Index.Forward
import all Aesop.RuleTac.FVarIdSubst
import all Aesop.Tree.Data
import all Aesop.Tree.Data.ForwardRuleMatches
import all Aesop.Util.OrderedHashSet
import all Aesop.Util.UnorderedArraySet
import all Batteries.CodeAction.Attr
import all Batteries.Data.BinaryHeap.Basic
import all Batteries.Data.BinomialHeap.Basic
import all Batteries.Data.HashMap.Basic
import all Batteries.Data.PairingHeap
import all Batteries.Recycling.RBTree.Basic
import all Batteries.Recycling.RBTree.Lemmas
import all Batteries.Recycling.RBTree.WF
import all Mathlib.Algebra.Algebra.Subalgebra.Lattice
import all Mathlib.Algebra.Category.ModuleCat.Presheaf.Submodule
import all Mathlib.Algebra.Field.Defs
import all Mathlib.Algebra.Group.Defs
import all Mathlib.Algebra.Module.Defs
import all Mathlib.Algebra.Module.LinearMap.End
import all Mathlib.Algebra.Module.Submodule.Defs
import all Mathlib.Analysis.Asymptotics.Defs
import all Mathlib.Analysis.Asymptotics.TVS
import all Mathlib.Analysis.Calculus.ContDiff.Defs
import all Mathlib.CategoryTheory.Presentable.Type
import all Mathlib.Combinatorics.Matroid.Rank.Finite
import all Mathlib.Combinatorics.SetFamily.Intersecting
import all Mathlib.Combinatorics.SimpleGraph.Clique
import all Mathlib.Data.Finmap
import all Mathlib.Data.Finset.Defs
import all Mathlib.Data.Fintype.Defs
import all Mathlib.Data.List.AList
import all Mathlib.Data.List.Nodup
import all Mathlib.Data.Ordmap.Ordnode
import all Mathlib.Data.Ordmap.Ordset
import all Mathlib.Data.Rel.Separated
import all Mathlib.Data.Set.Countable
import all Mathlib.Data.Set.Defs
import all Mathlib.Data.Set.Finite.Basic
import all Mathlib.Data.Set.Function
import all Mathlib.Data.Set.Pairwise.Basic
import all Mathlib.Data.Vector3
import all Mathlib.Geometry.Manifold.ContMDiff.Defs
import all Mathlib.Geometry.Manifold.MFDeriv.Basic
import all Mathlib.Lean.Meta.RefinedDiscrTree.Initialize
import all Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import all Mathlib.Logic.Equiv.Set
import all Mathlib.MeasureTheory.MeasurableSpace.Defs
import all Mathlib.MeasureTheory.Measure.NullMeasurable
import all Mathlib.ModelTheory.Complexity
import all Mathlib.Order.Antichain
import all Mathlib.Order.Bounds.Basic
import all Mathlib.Order.Directed
import all Mathlib.Order.Preorder.Chain
import all Mathlib.Order.SupIndep
import all Mathlib.Order.WellFoundedSet
import all Mathlib.RingTheory.AlgebraicIndependent.Transcendental
import all Mathlib.SetTheory.ZFC.PSet
import all Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basis
import all Mathlib.Tactic.Linarith.Frontend
import all Mathlib.Tactic.Linter.DirectoryDependency
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Module_End_exists_mem_adjoin_apply_eq_self_and_apply_eq_zero_of_forall_ne_exists_ne

set_option autoImplicit false

namespace M7

variable {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V]
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (W : ι → Submodule K V) (𝒯 : Set (Module.End K V)) (c : Module.End K V → ι → K)
    (hT : ∀ T ∈ 𝒯, ∀ (i : ι), ∀ v ∈ W i, T v = c T i • v)
    (hsep : ∀ i j : ι, i ≠ j → ∃ T ∈ 𝒯, c T i ≠ c T j) (i : ι)

noncomputable def factor (T : Module.End K V) (j : ι) : Module.End K V :=
  (c T i - c T j)⁻¹ • (T - c T j • (1 : Module.End K V))

include hT in
theorem factor_apply_of_mem (T : Module.End K V) (hTm : T ∈ 𝒯) (j l : ι) (v : V) (hv : v ∈ W l) :
    factor c i T j v = ((c T i - c T j)⁻¹ * (c T l - c T j)) • v := by
  simp only [factor, LinearMap.smul_apply, LinearMap.sub_apply, Module.End.one_apply, hT T hTm l v hv]
  rw [← sub_smul, smul_smul]

theorem factor_mem (T : Module.End K V) (hTm : T ∈ 𝒯) (j : ι) :
    factor c i T j ∈ Algebra.adjoin K 𝒯 := by
  unfold factor
  refine Subalgebra.smul_mem _ (Subalgebra.sub_mem _ (Algebra.subset_adjoin hTm) ?_) _
  exact Subalgebra.smul_mem _ (Subalgebra.one_mem _) _

include hT hsep in
theorem main_aux (s : Finset ι) (his : i ∉ s) :
    ∃ e ∈ Algebra.adjoin K 𝒯, (∀ v ∈ W i, e v = v) ∧ (∀ j ∈ s, ∀ v ∈ W j, e v = 0) ∧
      (∀ l : ι, ∀ v ∈ W l, ∃ a : K, e v = a • v) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    exact ⟨1, Subalgebra.one_mem _, fun v _ => rfl, fun j hj => absurd hj (Finset.notMem_empty j),
      fun l v _ => ⟨1, (one_smul K v).symm⟩⟩
  | insert j s hjs ih =>
    have hij : i ≠ j := fun h => his (h ▸ Finset.mem_insert_self j s)
    have his' : i ∉ s := fun h => his (Finset.mem_insert_of_mem h)
    obtain ⟨e, he, h1, h2, h3⟩ := ih his'
    obtain ⟨T, hTm, hcT⟩ := hsep i j hij
    refine ⟨factor c i T j * e, Subalgebra.mul_mem _ (factor_mem 𝒯 c i T hTm j) he, ?_, ?_, ?_⟩
    · intro v hv
      rw [Module.End.mul_apply, h1 v hv, factor_apply_of_mem W 𝒯 c hT i T hTm j i v hv,
        inv_mul_cancel₀ (sub_ne_zero.mpr hcT), one_smul]
    · intro l hl v hv
      rcases Finset.mem_insert.mp hl with rfl | hl
      · obtain ⟨a, ha⟩ := h3 l v hv
        rw [Module.End.mul_apply, ha, LinearMap.map_smul,
          factor_apply_of_mem W 𝒯 c hT i T hTm l l v hv, sub_self, mul_zero, zero_smul, smul_zero]
      · rw [Module.End.mul_apply, h2 l hl v hv, map_zero]
    · intro l v hv
      obtain ⟨a, ha⟩ := h3 l v hv
      refine ⟨(c T i - c T l)⁻¹ * (c T l - c T l) * a + ((c T i - c T j)⁻¹ * (c T l - c T j)) * a, ?_⟩
      rw [Module.End.mul_apply, ha, LinearMap.map_smul, factor_apply_of_mem W 𝒯 c hT i T hTm j l v hv,
        smul_smul]
      congr 1
      ring

end M7

theorem solution
    {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V]
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (W : ι → Submodule K V) (𝒯 : Set (Module.End K V)) (c : Module.End K V → ι → K)
    (hT : ∀ T ∈ 𝒯, ∀ (i : ι), ∀ v ∈ W i, T v = c T i • v)
    (hsep : ∀ i j : ι, i ≠ j → ∃ T ∈ 𝒯, c T i ≠ c T j) (i : ι) :
    ∃ e ∈ Algebra.adjoin K 𝒯, (∀ v ∈ W i, e v = v) ∧ ∀ j : ι, j ≠ i → ∀ v ∈ W j, e v = 0 := by
  obtain ⟨e, he, h1, h2, -⟩ := M7.main_aux W 𝒯 c hT hsep i (Finset.univ.erase i)
    (Finset.notMem_erase i Finset.univ)
  exact ⟨e, he, h1, fun j hj v hv => h2 j (Finset.mem_erase.mpr ⟨hj, Finset.mem_univ j⟩) v hv⟩
