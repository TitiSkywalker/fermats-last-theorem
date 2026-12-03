import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.GroupTheory.FiniteAbelian.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.PID
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.Projective.Preserves
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Rep_exists_hom_injective_finiteIndex_of_rat

set_option autoImplicit false
universe u
open CategoryTheory Rep

set_option maxHeartbeats 1600000

namespace P2mS26Cm

theorem exists_nsmul_mem_of_mem_span {V : Type*} [AddCommGroup V] [Module ℚ V] (R : AddSubgroup V) {v : V}
    (hv : v ∈ Submodule.span ℚ (R : Set V)) : ∃ n : ℕ, 0 < n ∧ n • v ∈ R := by
  induction hv using Submodule.span_induction with
  | mem x hx => exact ⟨1, one_pos, by simpa using hx⟩
  | zero => exact ⟨1, one_pos, by simp⟩
  | add x y _ _ hx hy =>
    obtain ⟨m, hm, hmx⟩ := hx
    obtain ⟨n, hn, hny⟩ := hy
    refine ⟨m * n, Nat.mul_pos hm hn, ?_⟩
    rw [smul_add]
    refine R.add_mem ?_ ?_
    · rw [mul_comm, ← smul_smul]; exact R.nsmul_mem hmx n
    · rw [← smul_smul]; exact R.nsmul_mem hny m
  | smul q x _ hx =>
    obtain ⟨n, hn, hnx⟩ := hx
    refine ⟨n * q.den, Nat.mul_pos hn q.den_pos, ?_⟩
    have : (q.den : ℕ) • (q • x) = q.num • x := by
      rw [← Nat.cast_smul_eq_nsmul ℚ, smul_smul, mul_comm, Rat.mul_den_eq_num, Int.cast_smul_eq_zsmul]
    rw [← smul_smul, this, smul_comm]
    exact R.zsmul_mem hnx q.num

theorem exists_nsmul_mem_of_fg {V : Type*} [AddCommGroup V] [Module ℚ V] (R : AddSubgroup V)
    {L : Type*} [AddCommGroup L] (hL : AddGroup.FG L) (i : L →+ V) (h : ∀ x, i x ∈ Submodule.span ℚ (R : Set V)) :
    ∃ N : ℕ, 0 < N ∧ ∀ x, N • i x ∈ R := by
  classical
  obtain ⟨S, hS⟩ := AddGroup.fg_def.1 hL
  choose n hn hmem using fun x : L => exists_nsmul_mem_of_mem_span R (h x)
  refine ⟨∏ s ∈ S, n s, Finset.prod_pos fun s _ => hn s, fun x => ?_⟩
  have hx : x ∈ AddSubgroup.closure (S : Set L) := by rw [hS]; trivial
  induction hx using AddSubgroup.closure_induction with
  | mem s hs =>
    obtain ⟨c, hc⟩ := Finset.dvd_prod_of_mem n hs
    rw [hc, mul_comm, ← smul_smul]
    exact R.nsmul_mem (hmem s) c
  | zero => simp
  | add x y _ _ hx hy => rw [map_add, smul_add]; exact R.add_mem hx hy
  | neg x _ hx => rw [map_neg, smul_neg]; exact R.neg_mem hx

theorem map_intModule_smul {M N : Type*} [AddCommGroup M] [AddCommGroup N] (instM : Module ℤ M) (instN : Module ℤ N)
    (g : M →+ N) (c : ℤ) (x : M) :
    g (@HSMul.hSMul ℤ M M (@instHSMul ℤ M instM.toSMul) c x) = @HSMul.hSMul ℤ N N (@instHSMul ℤ N instN.toSMul) c (g x) := by
  rw [Subsingleton.elim instM (AddCommGroup.toIntModule M), Subsingleton.elim instN (AddCommGroup.toIntModule N)]
  exact map_zsmul g c x

theorem exists_hom_of_addMonoidHom {k G : Type*} [CommRing k] [Group G] {L L' : Rep k G} (g : L →+ L')
    (hsmul : ∀ (c : k) (x : L), g (c • x) = c • g x) (hG : ∀ (σ : G) (x : L), g (L.ρ σ x) = L'.ρ σ (g x)) :
    ∃ f : L ⟶ L', ∀ x, f.hom x = g x :=
  ⟨Rep.ofHom ⟨{ toFun := g, map_add' := g.map_add, map_smul' := hsmul }, fun σ => LinearMap.ext fun x => hG σ x⟩,
    fun _ => rfl⟩

end P2mS26Cm

theorem solution {G : Type} [Group G] [Finite G]
    {V : Type} [AddCommGroup V] [Module ℚ V] (τ : Representation ℚ G V)
    {L L' : Rep ℤ G} [hL : Module.Finite ℤ L] [hL' : Module.Finite ℤ L']
    (i : L →+ V) (hi : Function.Injective i) (hiG : ∀ (g : G) (x : L), i (L.ρ g x) = τ g (i x))
    (i' : L' →+ V) (hi' : Function.Injective i') (hi'G : ∀ (g : G) (x : L'), i' (L'.ρ g x) = τ g (i' x))
    (hfull : Submodule.span ℚ (Set.range i) = ⊤) (hfull' : Submodule.span ℚ (Set.range i') = ⊤) :
    ∃ f : L ⟶ L', Function.Injective f.hom ∧ (f.hom : L →+ L').range.FiniteIndex := by
  classical

  have hfg : AddGroup.FG L := Module.Finite.iff_addGroup_fg.1 (by convert hL <;> exact Subsingleton.elim _ _)
  have hfg' : AddGroup.FG L' := Module.Finite.iff_addGroup_fg.1 (by convert hL' <;> exact Subsingleton.elim _ _)

  obtain ⟨N, hN, hNmem⟩ := P2mS26Cm.exists_nsmul_mem_of_fg i'.range hfg i (fun x => by
    rw [AddMonoidHom.coe_range, hfull']; trivial)
  obtain ⟨M, hM, hMmem⟩ := P2mS26Cm.exists_nsmul_mem_of_fg i.range hfg' i' (fun x => by
    rw [AddMonoidHom.coe_range, hfull]; trivial)

  choose g hg using fun x => AddMonoidHom.mem_range.1 (hNmem x)
  have g_add : ∀ x y, g (x + y) = g x + g y := fun x y => hi' (by rw [map_add, hg, hg, hg, map_add, smul_add])
  let g' : L →+ L' := AddMonoidHom.mk' g g_add
  have hg' : ∀ x, i' (g' x) = N • i x := hg
  have g_equiv : ∀ (σ : G) (x : L), g' (L.ρ σ x) = L'.ρ σ (g' x) := fun σ x => hi' (by
    rw [hg', hi'G, hg', hiG, map_nsmul])
  obtain ⟨f, hf⟩ := P2mS26Cm.exists_hom_of_addMonoidHom g' (fun c x => P2mS26Cm.map_intModule_smul _ _ g' c x) g_equiv
  refine ⟨f, fun x y hxy => hi ?_, ?_⟩
  ·
    have : (N : ℚ) • i x = (N : ℚ) • i y := by
      rw [Nat.cast_smul_eq_nsmul, Nat.cast_smul_eq_nsmul, ← hg', ← hg', ← hf, ← hf, hxy]
    exact smul_right_injective V (Nat.cast_ne_zero.2 hN.ne') this
  ·
    have hsub : ∀ y : L', (N * M) • y ∈ (f.hom : L →+ L').range := fun y => by
      obtain ⟨z, hz⟩ := AddMonoidHom.mem_range.1 (hMmem y)
      refine ⟨z, hi' ?_⟩
      change i' (f.hom z) = i' ((N * M) • y)
      rw [hf, hg', hz, map_nsmul, smul_smul]
    let K : AddSubgroup L' := (zsmulAddGroupHom ((N * M : ℕ) : ℤ) : L' →+ L').range
    have hK : K ≤ (f.hom : L →+ L').range := by
      rintro _ ⟨y, rfl⟩
      change ((N * M : ℕ) : ℤ) • y ∈ _
      rw [natCast_zsmul]
      exact hsub y
    haveI : AddGroup.FG (L' ⧸ K) := QuotientAddGroup.fg K
    have htors : AddMonoid.IsTorsion (L' ⧸ K) := fun q => by
      induction q using QuotientAddGroup.induction_on with | H y => ?_
      refine isOfFinAddOrder_iff_nsmul_eq_zero.2 ⟨N * M, Nat.mul_pos hN hM, ?_⟩
      rw [← QuotientAddGroup.mk_nsmul, QuotientAddGroup.eq_zero_iff]
      exact ⟨y, by change ((N * M : ℕ) : ℤ) • y = _; rw [natCast_zsmul]⟩
    haveI : Finite (L' ⧸ K) := AddCommGroup.finite_of_fg_torsion (L' ⧸ K) htors
    haveI : K.FiniteIndex := AddSubgroup.finiteIndex_of_finite_quotient
    exact AddSubgroup.finiteIndex_of_le hK

end S_Rep_exists_hom_injective_finiteIndex_of_rat
end P2MW

-- merged from Theorems/Thm_Rep_exists_hom_injective_finiteIndex_of_rat.lean
section
set_option autoImplicit false
universe u
open CategoryTheory Rep
theorem Rep.exists_hom_injective_finiteIndex_of_rat {G : Type} [Group G] [Finite G]
    {V : Type} [AddCommGroup V] [Module ℚ V] (τ : Representation ℚ G V)
    {L L' : Rep ℤ G} [Module.Finite ℤ L] [Module.Finite ℤ L']
    (i : L →+ V) (hi : Function.Injective i) (hiG : ∀ (g : G) (x : L), i (L.ρ g x) = τ g (i x))
    (i' : L' →+ V) (hi' : Function.Injective i') (hi'G : ∀ (g : G) (x : L'), i' (L'.ρ g x) = τ g (i' x))
    (hfull : Submodule.span ℚ (Set.range i) = ⊤) (hfull' : Submodule.span ℚ (Set.range i') = ⊤) :
    ∃ f : L ⟶ L', Function.Injective f.hom ∧ (f.hom : L →+ L').range.FiniteIndex := by p2m_exact_reverting @_root_.P2MW.S_Rep_exists_hom_injective_finiteIndex_of_rat.solution

end
