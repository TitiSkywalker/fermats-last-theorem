import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.LinearIndependent.BaseChange
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.NumberTheory.Padics.PadicNumbers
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
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.TensorProduct.IsBaseChangeFree
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_DeligneSerre_OperatorAlgebra_exists_eigenvector_baseChange_of_algHom

set_option autoImplicit false

open scoped TensorProduct

namespace DeligneSerre
namespace OperatorAlgebra
namespace PointLemma

section Nilp

variable {R E : Type*} [CommRing R] [AddCommGroup E] [Module R E]

theorem pow_apply_mem (p : Submodule R E) (N : Module.End R E) (hmaps : ∀ x ∈ p, N x ∈ p)
    (x : E) (hx : x ∈ p) (j : ℕ) : (N ^ j) x ∈ p := by
  induction j with
  | zero => simpa using hx
  | succ j ih =>
    rw [pow_succ', Module.End.mul_apply]
    exact hmaps _ ih

theorem exists_ne_zero_mem_ker_of_isNilpotent (p : Submodule R E) (hp : p ≠ ⊥)
    (N : Module.End R E) (hN : IsNilpotent N) (hmaps : ∀ x ∈ p, N x ∈ p) :
    ∃ v ∈ p, v ≠ 0 ∧ N v = 0 := by
  classical
  obtain ⟨x, hxp, hx0⟩ := (Submodule.ne_bot_iff p).mp hp
  obtain ⟨k, hk⟩ := hN
  have hex : ∃ j : ℕ, (N ^ j) x = 0 := ⟨k, by rw [hk]; rfl⟩
  set j₀ := Nat.find hex with hj₀
  have hj₀spec : (N ^ j₀) x = 0 := Nat.find_spec hex
  have hj₀pos : 0 < j₀ := by
    rw [Nat.pos_iff_ne_zero]
    intro h0
    rw [h0, pow_zero, Module.End.one_apply] at hj₀spec
    exact hx0 hj₀spec
  refine ⟨(N ^ (j₀ - 1)) x, pow_apply_mem p N hmaps x hxp _, ?_, ?_⟩
  · intro h
    have := Nat.find_min hex (m := j₀ - 1) (by omega)
    exact this h
  · rw [← Module.End.mul_apply, ← pow_succ', Nat.sub_add_cancel hj₀pos]
    exact hj₀spec

theorem exists_common_ker_finset {ι : Type*} (N : ι → Module.End R E)
    (hcomm : ∀ i j, Commute (N i) (N j)) (hnil : ∀ i, IsNilpotent (N i)) (s : Finset ι) :
    ∀ (p : Submodule R E), p ≠ ⊥ → (∀ i, ∀ x ∈ p, N i x ∈ p) →
      ∃ v ∈ p, v ≠ 0 ∧ ∀ i ∈ s, N i v = 0 := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    intro p hp _
    obtain ⟨x, hxp, hx0⟩ := (Submodule.ne_bot_iff p).mp hp
    exact ⟨x, hxp, hx0, fun i hi => absurd hi (Finset.notMem_empty i)⟩
  | insert i₀ s hi₀ ih =>
    intro p hp hmaps
    set p' : Submodule R E := p ⊓ LinearMap.ker (N i₀) with hp'
    have hp'ne : p' ≠ ⊥ := by
      obtain ⟨v, hvp, hv0, hNv⟩ :=
        exists_ne_zero_mem_ker_of_isNilpotent p hp (N i₀) (hnil i₀) (hmaps i₀)
      rw [Submodule.ne_bot_iff]
      exact ⟨v, ⟨hvp, LinearMap.mem_ker.mpr hNv⟩, hv0⟩
    have hmaps' : ∀ i, ∀ x ∈ p', N i x ∈ p' := by
      intro i x hx
      refine ⟨hmaps i x hx.1, ?_⟩
      show N i x ∈ LinearMap.ker (N i₀)
      rw [LinearMap.mem_ker, ← Module.End.mul_apply, (hcomm i₀ i).eq, Module.End.mul_apply,
        LinearMap.mem_ker.mp hx.2, map_zero]
    obtain ⟨v, hvp', hv0, hv⟩ := ih p' hp'ne hmaps'
    refine ⟨v, hvp'.1, hv0, fun i hi => ?_⟩
    rcases Finset.mem_insert.mp hi with rfl | hi
    · exact LinearMap.mem_ker.mp hvp'.2
    · exact hv i hi

theorem exists_common_ker [IsArtinian R E] [Nontrivial E] {ι : Type*} (N : ι → Module.End R E)
    (hcomm : ∀ i j, Commute (N i) (N j)) (hnil : ∀ i, IsNilpotent (N i)) :
    ∃ v : E, v ≠ 0 ∧ ∀ i, N i v = 0 := by
  classical
  let K : Finset ι → Submodule R E := fun s => ⨅ i ∈ s, LinearMap.ker (N i)
  obtain ⟨m, ⟨s₀, rfl⟩, hmin⟩ :=
    (IsWellFounded.wf : WellFounded ((· < ·) : Submodule R E → Submodule R E → Prop)).has_min
      (Set.range K) ⟨K ∅, ∅, rfl⟩
  have hmemK : ∀ (s : Finset ι) (v : E), v ∈ K s ↔ ∀ i ∈ s, N i v = 0 := by
    intro s v
    simp only [K, Submodule.mem_iInf, LinearMap.mem_ker]

  obtain ⟨v, -, hv0, hv⟩ := exists_common_ker_finset N hcomm hnil s₀ ⊤ (by simp)
    (fun i x _ => Submodule.mem_top)
  have hle : ∀ i, K s₀ ≤ LinearMap.ker (N i) := by
    intro i
    have h1 : K (insert i s₀) ≤ K s₀ := by
      intro x hx
      rw [hmemK] at hx ⊢
      exact fun j hj => hx j (Finset.mem_insert_of_mem hj)
    have h2 : ¬ K (insert i s₀) < K s₀ := hmin _ ⟨insert i s₀, rfl⟩
    have h3 : K (insert i s₀) = K s₀ := (eq_or_lt_of_le h1).resolve_right h2
    intro x hx
    rw [← h3, hmemK] at hx
    exact LinearMap.mem_ker.mpr (hx i (Finset.mem_insert_self i s₀))
  refine ⟨v, hv0, fun i => ?_⟩
  exact LinearMap.mem_ker.mp (hle i ((hmemK s₀ v).mpr hv))

end Nilp

section Faithful

variable {𝒪 : Type*} [CommRing 𝒪] {M : Type*} [AddCommGroup M] [Module 𝒪 M]
  {T : Type*} [CommRing T] [Algebra 𝒪 T] {F : Type*} [Field F] [Algebra 𝒪 F]

theorem linearIndependent_coeff {I J : Type*} [Fintype I] [Fintype J]
    (b : Module.Basis I 𝒪 M) (β : Module.Basis J 𝒪 T)
    (act : T →ₐ[𝒪] Module.End 𝒪 M) (hact : Function.Injective act) :
    LinearIndependent 𝒪 (fun j : J => fun p : I × I => b.repr (act (β j) (b p.1)) p.2) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro y hy

  have hzero : act (∑ j, y j • β j) = 0 := by
    apply b.ext
    intro i
    rw [map_sum, LinearMap.sum_apply, LinearMap.zero_apply]
    apply b.repr.injective
    rw [map_sum, map_zero]
    ext k
    have := congr_fun hy (i, k)
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at this
    simp only [Finsupp.coe_finsetSum, Finset.sum_apply, Finsupp.coe_zero, Pi.zero_apply]
    convert this using 1
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [map_smul, LinearMap.smul_apply, map_smul, Finsupp.smul_apply, smul_eq_mul]
  have hsum : ∑ j, y j • β j = 0 := hact (by rw [hzero, map_zero])
  exact (Fintype.linearIndependent_iff.mp β.linearIndependent) y hsum

end Faithful

theorem main
    {𝒪 : Type*} [CommRing 𝒪] [IsDomain 𝒪] [IsPrincipalIdealRing 𝒪]
    {M : Type*} [AddCommGroup M] [Module 𝒪 M] [Module.Finite 𝒪 M] [Module.IsTorsionFree 𝒪 M]
    {T : Type*} [CommRing T] [Algebra 𝒪 T]
    (act : T →ₐ[𝒪] Module.End 𝒪 M) (hact : Function.Injective act)
    {G : Type*} [CommGroup G] (d : G →* Module.End 𝒪 M)
    (hd : ∀ (g : G) (t : T), d g * act t = act t * d g)
    {F : Type*} [Field F] [IsAlgClosed F] [Algebra 𝒪 F]
    (hF : Function.Injective (algebraMap 𝒪 F)) (lam : T →ₐ[𝒪] F) :
    ∃ (e : G →* Fˣ) (w : F ⊗[𝒪] M), w ≠ 0 ∧
      (∀ t : T, (act t).baseChange F w = lam t • w) ∧
      (∀ g : G, (d g).baseChange F w = ((e g : Fˣ) : F) • w) := by
  classical

  haveI : IsNoetherianRing 𝒪 := inferInstance
  haveI : Module.Free 𝒪 M := inferInstance
  haveI : Module.Finite 𝒪 T := Module.Finite.of_injective act.toLinearMap hact
  haveI : Module.IsTorsionFree 𝒪 T :=
    Function.Injective.moduleIsTorsionFree act hact (fun r t => map_smul act r t)
  haveI : Module.Free 𝒪 T := inferInstance
  haveI : FaithfulSMul 𝒪 F := (faithfulSMul_iff_algebraMap_injective 𝒪 F).mpr hF

  let ρT : T →ₐ[𝒪] Module.End F (F ⊗[𝒪] M) := (Module.End.baseChangeHom 𝒪 F M).comp act
  have hρT : ∀ t, ρT t = (act t).baseChange F := fun t => rfl
  let ρ : F ⊗[𝒪] T →ₐ[F] Module.End F (F ⊗[𝒪] M) :=
    Algebra.TensorProduct.lift (Algebra.ofId F _) ρT
      (fun x y => Algebra.commute_algebraMap_left x (ρT y))
  have hρ : ∀ (c : F) (t : T), ρ (c ⊗ₜ t) = c • (act t).baseChange F := by
    intro c t
    show Algebra.ofId F _ c * ρT t = _
    rw [Algebra.ofId_apply, ← Algebra.smul_def]
    rfl
  let lamF : F ⊗[𝒪] T →ₐ[F] F :=
    Algebra.TensorProduct.lift (AlgHom.id F F) lam (fun x y => Commute.all x _)
  have hlamF : ∀ (c : F) (t : T), lamF (c ⊗ₜ t) = c * lam t := fun c t => rfl

  have hρinj : Function.Injective ρ := by
    let b := Module.Free.chooseBasis 𝒪 M
    let β := Module.Free.chooseBasis 𝒪 T
    let bF := Algebra.TensorProduct.basis F b
    let βF := Algebra.TensorProduct.basis F β
    have hli := (linearIndependent_algebraMap_comp_iff (S := F)).mpr
      (linearIndependent_coeff b β act hact)
    rw [injective_iff_map_eq_zero]
    intro x hx

    have hxrepr : x = ∑ j, βF.repr x j • ((1 : F) ⊗ₜ β j) := by
      conv_lhs => rw [← βF.sum_repr x]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [Algebra.TensorProduct.basis_apply]

    have hcoef : ∑ j, βF.repr x j • (algebraMap 𝒪 F ∘ fun p : _ × _ =>
        b.repr (act (β j) (b p.1)) p.2) = 0 := by
      ext ⟨i, k⟩
      have h1 : ρ x (bF i) = 0 := by rw [hx, LinearMap.zero_apply]
      rw [hxrepr, map_sum, LinearMap.sum_apply] at h1
      have h2 : bF.repr (∑ j, ρ (βF.repr x j • ((1 : F) ⊗ₜ β j)) (bF i)) k = 0 := by
        rw [h1, map_zero, Finsupp.zero_apply]
      rw [map_sum, Finsupp.finsetSum_apply] at h2
      simp only [Finset.sum_apply, Pi.smul_apply, Function.comp_apply, smul_eq_mul,
        Pi.zero_apply]
      rw [← h2]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [map_smul, LinearMap.smul_apply, hρ, one_smul, Algebra.TensorProduct.basis_apply,
        LinearMap.baseChange_tmul, map_smul, Finsupp.smul_apply, smul_eq_mul,
        Algebra.TensorProduct.basis_repr_tmul, one_smul, Finsupp.mapRange_apply]
    have hd : ∀ j, βF.repr x j = 0 := fun j =>
      (Fintype.linearIndependent_iff.mp hli) (fun j => βF.repr x j) hcoef j
    rw [hxrepr]
    simp [hd]

  let f : T ⊕ G → Module.End F (F ⊗[𝒪] M) :=
    Sum.elim (fun t => (act t).baseChange F) (fun g => (d g).baseChange F)
  have hcommTT : ∀ s t : T, act s * act t = act t * act s := fun s t => by
    rw [← map_mul, ← map_mul, mul_comm]
  have hcommGG : ∀ g h : G, d g * d h = d h * d g := fun g h => by
    rw [← map_mul, ← map_mul, mul_comm]
  have hbc : ∀ (u v : Module.End 𝒪 M), u * v = v * u →
      Commute (u.baseChange F) (v.baseChange F) := by
    intro u v huv
    show u.baseChange F * v.baseChange F = v.baseChange F * u.baseChange F
    rw [← LinearMap.baseChange_mul, ← LinearMap.baseChange_mul, huv]
  have hfcomm : ∀ i j, Commute (f i) (f j) := by
    rintro (s | g) (t | h)
    · exact hbc _ _ (hcommTT s t)
    · exact hbc _ _ (hd h s).symm
    · exact hbc _ _ (hd g t)
    · exact hbc _ _ (hcommGG g h)
  let E : (T ⊕ G → F) → Submodule F (F ⊗[𝒪] M) := fun χ => ⨅ i, (f i).maxGenEigenspace (χ i)
  have hE : ∀ χ, E χ = ⨅ i, (f i).maxGenEigenspace (χ i) := fun χ => rfl
  have hmaps : ∀ i j (φ : F), Set.MapsTo (f i) ((f j).maxGenEigenspace φ)
      ((f j).maxGenEigenspace φ) :=
    fun i j φ => Module.End.mapsTo_maxGenEigenspace_of_comm (hfcomm j i) φ
  have htop : ⨆ χ, E χ = ⊤ :=
    Module.End.iSup_iInf_maxGenEigenspace_eq_top_of_forall_mapsTo f hmaps
      (fun i => Module.End.iSup_maxGenEigenspace_eq_top (f i))
  have hind : iSupIndep E := Module.End.independent_iInf_maxGenEigenspace_of_forall_mapsTo f hmaps

  have key : ∃ χ : T ⊕ G → F, (∀ t, χ (Sum.inl t) = lam t) ∧ E χ ≠ ⊥ := by
    by_contra hcon
    push Not at hcon
    letI : Fintype {χ // E χ ≠ ⊥} := hind.fintypeNeBotOfFiniteDimensional
    have hbad : ∀ χ : {χ // E χ ≠ ⊥}, ∃ t : T, χ.1 (Sum.inl t) ≠ lam t := by
      intro χ
      by_contra h
      push Not at h
      exact χ.2 (hcon χ.1 h)
    choose tχ htχ using hbad
    set n := Module.finrank F (F ⊗[𝒪] M) with hn
    let fac : {χ // E χ ≠ ⊥} → F ⊗[𝒪] T := fun χ =>
      ((1 : F) ⊗ₜ tχ χ - algebraMap F (F ⊗[𝒪] T) (χ.1 (Sum.inl (tχ χ)))) ^ n
    let p : F ⊗[𝒪] T := ∏ χ, fac χ

    have hfac : ∀ (χ : {χ // E χ ≠ ⊥}), ∀ v ∈ E χ.1, ρ (fac χ) v = 0 := by
      intro χ v hv
      have hv' : v ∈ (f (Sum.inl (tχ χ))).maxGenEigenspace (χ.1 (Sum.inl (tχ χ))) :=
        (iInf_le (fun i => (f i).maxGenEigenspace (χ.1 i)) (Sum.inl (tχ χ))) hv
      rw [Module.End.maxGenEigenspace_eq_genEigenspace_finrank,
        Module.End.mem_genEigenspace_nat, LinearMap.mem_ker] at hv'
      have hρfac : ρ (fac χ) = ((act (tχ χ)).baseChange F -
          algebraMap F (Module.End F (F ⊗[𝒪] M)) (χ.1 (Sum.inl (tχ χ)))) ^ n := by
        simp only [fac, map_pow, map_sub, AlgHom.commutes]
        rw [hρ, one_smul]
      rw [hρfac]
      convert hv' using 2
      rw [hn, Algebra.algebraMap_eq_smul_one]
      rfl
    have hkill : ∀ (χ : T ⊕ G → F), ∀ v ∈ E χ, ρ p v = 0 := by
      intro χ v hv
      by_cases hχ : E χ = ⊥
      · rw [hχ, Submodule.mem_bot] at hv
        rw [hv, map_zero]
      · let χ' : {χ // E χ ≠ ⊥} := ⟨χ, hχ⟩
        have hp : p = (∏ x ∈ Finset.univ.erase χ', fac x) * fac χ' :=
          (Finset.prod_erase_mul Finset.univ fac (Finset.mem_univ χ')).symm
        rw [hp, map_mul, Module.End.mul_apply, hfac χ' v hv, map_zero]
    have hρp : ρ p = 0 := by
      apply LinearMap.ext
      intro v
      have hv : v ∈ ⨆ χ, E χ := by rw [htop]; exact Submodule.mem_top
      rw [LinearMap.zero_apply]
      refine Submodule.iSup_induction E (motive := fun v => ρ p v = 0) hv hkill (map_zero _) ?_
      intro x y hx hy
      rw [map_add, hx, hy, add_zero]
    have hp0 : p = 0 := hρinj (by rw [hρp, map_zero])
    have hlamp : lamF p = ∏ χ, (lam (tχ χ) - χ.1 (Sum.inl (tχ χ))) ^ n := by
      simp only [p, fac, map_prod, map_pow, map_sub, AlgHom.commutes, Algebra.algebraMap_self,
        RingHom.id_apply]
      refine Finset.prod_congr rfl fun χ _ => ?_
      rw [hlamF, one_mul]
    have hne : lamF p ≠ 0 := by
      rw [hlamp, Finset.prod_ne_zero_iff]
      intro χ _
      exact pow_ne_zero _ (sub_ne_zero.mpr (htχ χ).symm)
    exact hne (by rw [hp0, map_zero])
  obtain ⟨χ, hχ, hEχ⟩ := key

  haveI : Nontrivial (E χ) := Submodule.nontrivial_iff_ne_bot.mpr hEχ
  have hmapsE : ∀ i, Set.MapsTo (f i - algebraMap F (Module.End F (F ⊗[𝒪] M)) (χ i))
      (E χ) (E χ) := by
    intro i v hv
    have hv' : v ∈ E χ := hv
    have hfi : f i v ∈ E χ := by
      rw [hE, Submodule.mem_iInf] at hv' ⊢
      exact fun j => hmaps i j (χ j) (hv' j)
    exact (E χ).sub_mem hfi ((E χ).smul_mem _ hv')
  let N : T ⊕ G → Module.End F (E χ) := fun i => (f i - algebraMap F _ (χ i)).restrict (hmapsE i)
  have hNcomm : ∀ i j, Commute (N i) (N j) := by
    intro i j
    have hc : Commute (f i - algebraMap F (Module.End F (F ⊗[𝒪] M)) (χ i))
        (f j - algebraMap F (Module.End F (F ⊗[𝒪] M)) (χ j)) :=
      Commute.sub_left (R := Module.End F (F ⊗[𝒪] M))
        (Commute.sub_right (R := Module.End F (F ⊗[𝒪] M)) (hfcomm i j)
          (Algebra.commute_algebraMap_right _ _))
        (Algebra.commute_algebraMap_left _ _)
    ext ⟨v, hv⟩
    exact congrArg Subtype.val (show (N i * N j) ⟨v, hv⟩ = (N j * N i) ⟨v, hv⟩ from
      Subtype.ext (LinearMap.congr_fun hc.eq v))
  have hNnil : ∀ i, IsNilpotent (N i) := by
    intro i
    exact Module.End.isNilpotent_restrict_of_le (q := (f i).maxGenEigenspace (χ i))
      (hq := Module.End.mapsTo_maxGenEigenspace_of_comm
        (Algebra.mul_sub_algebraMap_commutes (f i) (χ i)) (χ i))
      (iInf_le (fun j => (f j).maxGenEigenspace (χ j)) i)
      (Module.End.isNilpotent_restrict_maxGenEigenspace_sub_algebraMap (f i) (χ i))
  obtain ⟨v, hv0, hv⟩ := exists_common_ker (R := F) (E := ↥(E χ)) N hNcomm hNnil
  have hw0 : (v : F ⊗[𝒪] M) ≠ 0 := fun h => hv0 (Subtype.ext h)
  have heig : ∀ i, f i v = χ i • (v : F ⊗[𝒪] M) := by
    intro i
    have := congrArg Subtype.val (hv i)
    simp only [N, LinearMap.coe_restrict_apply, LinearMap.sub_apply,
      Module.algebraMap_end_apply, ZeroMemClass.coe_zero] at this
    exact sub_eq_zero.mp this

  have hunit : ∀ g, χ (Sum.inr g) ≠ 0 := by
    intro g h0
    have h1 : (d g).baseChange F v = 0 := by
      have := heig (Sum.inr g)
      simp only [f, Sum.elim_inr] at this
      rw [this, h0, zero_smul]
    have h2 : (d g⁻¹).baseChange F ((d g).baseChange F v) = (v : F ⊗[𝒪] M) := by
      rw [← Module.End.mul_apply, ← LinearMap.baseChange_mul, ← map_mul, inv_mul_cancel, map_one,
        LinearMap.baseChange_one, Module.End.one_apply]
    rw [h1, map_zero] at h2
    exact hw0 h2.symm
  have hmul : ∀ g h, χ (Sum.inr (g * h)) = χ (Sum.inr g) * χ (Sum.inr h) := by
    intro g h
    apply smul_left_injective F hw0
    have e1 := heig (Sum.inr (g * h))
    have e2 := heig (Sum.inr g)
    have e3 := heig (Sum.inr h)
    simp only [f, Sum.elim_inr] at e1 e2 e3
    show χ (Sum.inr (g * h)) • (v : F ⊗[𝒪] M) = (χ (Sum.inr g) * χ (Sum.inr h)) • (v : F ⊗[𝒪] M)
    rw [← e1, map_mul, LinearMap.baseChange_mul, Module.End.mul_apply, e3, map_smul, e2, smul_smul,
      mul_comm]
  have hone : χ (Sum.inr 1) = 1 := by
    apply smul_left_injective F hw0
    have e1 := heig (Sum.inr 1)
    simp only [f, Sum.elim_inr, map_one, LinearMap.baseChange_one, Module.End.one_apply] at e1
    show χ (Sum.inr 1) • (v : F ⊗[𝒪] M) = (1 : F) • (v : F ⊗[𝒪] M)
    rw [← e1, one_smul]
  let e : G →* Fˣ :=
    { toFun := fun g => Units.mk0 (χ (Sum.inr g)) (hunit g)
      map_one' := Units.ext hone
      map_mul' := fun g h => Units.ext (hmul g h) }
  refine ⟨e, v, hw0, fun t => ?_, fun g => ?_⟩
  · have := heig (Sum.inl t)
    simp only [f, Sum.elim_inl] at this
    rw [this, hχ t]
  · have := heig (Sum.inr g)
    simp only [f, Sum.elim_inr] at this
    rw [this]
    rfl

end DeligneSerre.OperatorAlgebra.PointLemma

theorem solution
    {𝒪 : Type*} [CommRing 𝒪] [IsDomain 𝒪] [IsPrincipalIdealRing 𝒪]
    {M : Type*} [AddCommGroup M] [Module 𝒪 M] [Module.Finite 𝒪 M] [Module.IsTorsionFree 𝒪 M]
    {T : Type*} [CommRing T] [Algebra 𝒪 T]
    (act : T →ₐ[𝒪] Module.End 𝒪 M) (hact : Function.Injective act)
    {G : Type*} [CommGroup G] (d : G →* Module.End 𝒪 M)
    (hd : ∀ (g : G) (t : T), d g * act t = act t * d g)
    {F : Type*} [Field F] [IsAlgClosed F] [Algebra 𝒪 F]
    (hF : Function.Injective (algebraMap 𝒪 F)) (lam : T →ₐ[𝒪] F) :
    ∃ (e : G →* Fˣ) (w : F ⊗[𝒪] M), w ≠ 0 ∧
      (∀ t : T, (act t).baseChange F w = lam t • w) ∧
      (∀ g : G, (d g).baseChange F w = ((e g : Fˣ) : F) • w) :=
  DeligneSerre.OperatorAlgebra.PointLemma.main act hact d hd hF lam

end S_DeligneSerre_OperatorAlgebra_exists_eigenvector_baseChange_of_algHom
end P2MW

-- merged from Theorems/Thm_DeligneSerre_OperatorAlgebra_exists_eigenvector_baseChange_of_algHom.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem DeligneSerre.OperatorAlgebra.exists_eigenvector_baseChange_of_algHom
    {𝒪 : Type*} [CommRing 𝒪] [IsDomain 𝒪] [IsPrincipalIdealRing 𝒪]
    {M : Type*} [AddCommGroup M] [Module 𝒪 M] [Module.Finite 𝒪 M] [Module.IsTorsionFree 𝒪 M]
    {T : Type*} [CommRing T] [Algebra 𝒪 T]
    (act : T →ₐ[𝒪] Module.End 𝒪 M) (hact : Function.Injective act)
    {G : Type*} [CommGroup G] (d : G →* Module.End 𝒪 M)
    (hd : ∀ (g : G) (t : T), d g * act t = act t * d g)
    {F : Type*} [Field F] [IsAlgClosed F] [Algebra 𝒪 F]
    (hF : Function.Injective (algebraMap 𝒪 F)) (lam : T →ₐ[𝒪] F) :
    ∃ (e : G →* Fˣ) (w : F ⊗[𝒪] M), w ≠ 0 ∧
      (∀ t : T, (act t).baseChange F w = lam t • w) ∧
      (∀ g : G, (d g).baseChange F w = ((e g : Fˣ) : F) • w) := by p2m_exact_reverting @_root_.P2MW.S_DeligneSerre_OperatorAlgebra_exists_eigenvector_baseChange_of_algHom.solution

end
