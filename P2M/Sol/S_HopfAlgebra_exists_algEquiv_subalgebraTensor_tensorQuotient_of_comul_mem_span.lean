import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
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
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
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
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_HopfAlgebra_exists_algEquiv_subalgebraTensor_tensorQuotient_of_comul_mem_span

set_option autoImplicit false
set_option maxHeartbeats 1600000

open scoped TensorProduct

universe u v

namespace S17Torsor

variable {k : Type u} [CommRing k] {H : Type v} [CommRing H] [HopfAlgebra k H]
variable (K : Subalgebra k H)

def J : Ideal H := Ideal.span {x : H | x ∈ K ∧ Coalgebra.counit (R := k) x = 0}

abbrev Q : Type v := H ⧸ J K

def π : H →ₐ[k] Q K := Ideal.Quotient.mkₐ k (J K)

theorem π_eq_algebraMap_counit_of_mem {x : H} (hx : x ∈ K) :
    π K x = algebraMap k (Q K) (Coalgebra.counit (R := k) x) := by
  have hmem : x - algebraMap k H (Coalgebra.counit (R := k) x) ∈ J K := by
    apply Ideal.subset_span
    refine ⟨K.sub_mem hx (K.algebraMap_mem _), ?_⟩
    rw [map_sub, Bialgebra.counit_algebraMap]; simp
  have := (Ideal.Quotient.mkₐ_eq_mk k (J K)) ▸ (Ideal.Quotient.eq.mpr hmem : Ideal.Quotient.mk (J K) x = Ideal.Quotient.mk (J K) _)
  rw [π]
  show Ideal.Quotient.mkₐ k (J K) x = _
  rw [Ideal.Quotient.mkₐ_eq_mk] at *
  rw [this, ← Ideal.Quotient.mkₐ_eq_mk k, AlgHom.commutes]

noncomputable def mapK : H ⊗[k] H →ₗ[k] H ⊗[↥K] H :=
  TensorProduct.lift
    (LinearMap.mk₂ k (fun x y : H => x ⊗ₜ[↥K] y)
      (fun x₁ x₂ y => TensorProduct.add_tmul x₁ x₂ y)
      (fun c x y => by show (c • x) ⊗ₜ[↥K] y = c • (x ⊗ₜ[↥K] y); exact (TensorProduct.smul_tmul' c x y).symm)
      (fun x y₁ y₂ => TensorProduct.tmul_add x y₁ y₂)
      (fun c x y => by show x ⊗ₜ[↥K] (c • y) = c • (x ⊗ₜ[↥K] y); exact TensorProduct.tmul_smul c x y))

@[scoped simp] theorem mapK_tmul (x y : H) : mapK K (x ⊗ₜ[k] y) = x ⊗ₜ[↥K] y := rfl

theorem mapK_mul (s t : H ⊗[k] H) : mapK K (s * t) = mapK K s * mapK K t := by
  induction s using TensorProduct.induction_on with
  | zero => simp
  | tmul a b =>
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul c d => simp [Algebra.TensorProduct.tmul_mul_tmul]
    | add x y hx hy => simp [mul_add, hx, hy]
  | add x y hx hy => simp [add_mul, hx, hy]

noncomputable def mapKₐ : H ⊗[k] H →ₐ[k] H ⊗[↥K] H :=
  AlgHom.ofLinearMap (mapK K) (by simp [Algebra.TensorProduct.one_def]) (mapK_mul K)

noncomputable def Sₐ : H →ₐ[k] H :=
  AlgHom.ofLinearMap (HopfAlgebra.antipode k) HopfAlgebra.antipode_one
    (fun a b => by rw [HopfAlgebra.antipode_mul, mul_comm])

noncomputable def ψ₀ : H →ₐ[k] H ⊗[↥K] H :=
  (mapKₐ K).comp ((Algebra.TensorProduct.map (Sₐ (k := k) (H := H)) (AlgHom.id k H)).comp (Bialgebra.comulAlgHom k H))

theorem ψ₀_apply (c : H) :
    ψ₀ K c = mapK K ((HopfAlgebra.antipode k).rTensor H (Coalgebra.comul (R := k) c)) := by
  simp only [ψ₀, AlgHom.comp_apply, Bialgebra.comulAlgHom_apply]
  show mapK K (Algebra.TensorProduct.map (Sₐ (k := k)) (AlgHom.id k H) (Coalgebra.comul c)) = _
  congr 1

theorem ψ₀_eq_zero_of_mem {a : H} (ha : a ∈ K) (hε : Coalgebra.counit (R := k) a = 0)
    (hΔ : ∀ x ∈ K, Coalgebra.comul (R := k) x ∈
      Submodule.span k {t : H ⊗[k] H | ∃ a ∈ K, ∃ b ∈ K, t = a ⊗ₜ[k] b}) :
    ψ₀ K a = 0 := by

  have key : ∀ t ∈ Submodule.span k {t : H ⊗[k] H | ∃ a ∈ K, ∃ b ∈ K, t = a ⊗ₜ[k] b},
      mapK K ((HopfAlgebra.antipode k).rTensor H t)
        = (LinearMap.mul' k H ((HopfAlgebra.antipode k).rTensor H t)) ⊗ₜ[↥K] (1 : H) := by
    intro t ht
    induction ht using Submodule.span_induction with
    | mem t ht =>
      obtain ⟨x, hx, y, hy, rfl⟩ := ht
      simp only [LinearMap.rTensor_tmul, mapK_tmul, LinearMap.mul'_apply]
      rw [show (HopfAlgebra.antipode k x) ⊗ₜ[↥K] y = (HopfAlgebra.antipode k x) ⊗ₜ[↥K] ((⟨y, hy⟩ : ↥K) • (1 : H)) by
        simp [Subalgebra.smul_def]]
      rw [TensorProduct.tmul_smul, TensorProduct.smul_tmul', Subalgebra.smul_def, smul_eq_mul, mul_comm]
    | zero => simp
    | add s t _ _ hs ht => simp [map_add, TensorProduct.add_tmul, hs, ht]
    | smul c t _ ht => simp [map_smul, ht, TensorProduct.smul_tmul']
  rw [ψ₀_apply, key _ (hΔ a ha), HopfAlgebra.mul_antipode_rTensor_comul_apply, hε, map_zero,
    TensorProduct.zero_tmul]

variable (hΔ : ∀ x ∈ K, Coalgebra.comul (R := k) x ∈
  Submodule.span k {t : H ⊗[k] H | ∃ a ∈ K, ∃ b ∈ K, t = a ⊗ₜ[k] b})

abbrev C : Type v := H ⊗[k] Q K

noncomputable def θ : H ⊗[k] H →ₐ[k] C K := Algebra.TensorProduct.map (AlgHom.id k H) (π K)

@[scoped simp] theorem θ_tmul (x y : H) : θ K (x ⊗ₜ[k] y) = x ⊗ₜ[k] π K y := rfl

theorem θ_eq_of_mem_span (t : H ⊗[k] H)
    (ht : t ∈ Submodule.span k {t : H ⊗[k] H | ∃ a ∈ K, ∃ b ∈ K, t = a ⊗ₜ[k] b}) :
    θ K t = (TensorProduct.rid k H ((Coalgebra.counit (R := k) (A := H)).lTensor H t)) ⊗ₜ[k] (1 : Q K) := by
  induction ht using Submodule.span_induction with
  | mem t ht =>
    obtain ⟨x, hx, y, hy, rfl⟩ := ht
    simp only [θ_tmul, LinearMap.lTensor_tmul, TensorProduct.rid_tmul]
    rw [π_eq_algebraMap_counit_of_mem K hy, Algebra.algebraMap_eq_smul_one, TensorProduct.tmul_smul,
      TensorProduct.smul_tmul']
  | zero => simp
  | add s t _ _ hs ht => simp [map_add, TensorProduct.add_tmul, hs, ht]
  | smul c t _ ht => simp [map_smul, ht, TensorProduct.smul_tmul']

include hΔ in
theorem θ_comul_of_mem {a : H} (ha : a ∈ K) : θ K (Coalgebra.comul (R := k) a) = a ⊗ₜ[k] (1 : Q K) := by
  rw [θ_eq_of_mem_span K _ (hΔ a ha), Coalgebra.lTensor_counit_comul, TensorProduct.rid_tmul, one_smul]

noncomputable def g : H →ₐ[↥K] C K :=
  { ((θ K).comp (Bialgebra.comulAlgHom k H)).toRingHom with
    commutes' := fun a => by
      show θ K (Coalgebra.comul (R := k) (a : H)) = algebraMap (↥K) (C K) a
      rw [θ_comul_of_mem K hΔ a.2]
      rfl }

noncomputable def β : H ⊗[↥K] H →ₐ[H] C K :=
  Algebra.TensorProduct.lift (Algebra.ofId H (C K)) (g K hΔ) (fun _ _ => Commute.all _ _)

theorem β_tmul (x y : H) : β K hΔ (x ⊗ₜ[↥K] y) = (x ⊗ₜ[k] (1 : Q K)) * θ K (Coalgebra.comul (R := k) y) := by
  rw [β, Algebra.TensorProduct.lift_tmul]
  rfl

noncomputable def ψ : Q K →ₐ[k] H ⊗[↥K] H :=
  Ideal.Quotient.liftₐ (J K) (ψ₀ K) (fun a ha => by
    have hle : J K ≤ RingHom.ker (ψ₀ K).toRingHom := by
      rw [J, Ideal.span_le]
      rintro x ⟨hxK, hxε⟩
      exact ψ₀_eq_zero_of_mem K hxK hxε hΔ
    exact hle ha)

theorem ψ_π (c : H) : ψ K hΔ (π K c) = ψ₀ K c := rfl

noncomputable def δ : C K →ₐ[H] H ⊗[↥K] H :=
  Algebra.TensorProduct.lift (Algebra.ofId H (H ⊗[↥K] H)) (ψ K hΔ) (fun _ _ => Commute.all _ _)

theorem δ_tmul (x c : H) : δ K hΔ (x ⊗ₜ[k] π K c) = x • ψ₀ K c := by
  rw [δ, Algebra.TensorProduct.lift_tmul, ψ_π, Algebra.ofId_apply]
  exact (Algebra.smul_def x (ψ₀ K c)).symm

omit [HopfAlgebra k H] in

theorem assoc_symm_lTensor_rTensor_assoc [AddCommGroup H] [Module k H] (f : H →ₗ[k] H) :
    (TensorProduct.assoc k H H H).symm.toLinearMap ∘ₗ (f.rTensor H).lTensor H ∘ₗ
      (TensorProduct.assoc k H H H).toLinearMap = (f.lTensor H).rTensor H := by
  apply TensorProduct.ext_threefold
  intro x y z
  rfl

theorem smul_mapK (x : H) (s : H ⊗[k] H) :
    x • mapK K s = mapK K ((LinearMap.mul' k H).rTensor H ((TensorProduct.assoc k H H H).symm (x ⊗ₜ[k] s))) := by
  induction s using TensorProduct.induction_on with
  | zero => simp
  | tmul a b =>
    simp only [mapK_tmul, TensorProduct.assoc_symm_tmul, LinearMap.rTensor_tmul, LinearMap.mul'_apply]
    rw [TensorProduct.smul_tmul', smul_eq_mul]
  | add s t hs ht => simp only [map_add, smul_add, hs, ht, TensorProduct.tmul_add]

theorem δ_θ (t : H ⊗[k] H) :
    δ K hΔ (θ K t) = mapK K ((LinearMap.mul' k H).rTensor H ((TensorProduct.assoc k H H H).symm
      ((((HopfAlgebra.antipode k).rTensor H) ∘ₗ Coalgebra.comul).lTensor H t))) := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul x y =>
    rw [θ_tmul, δ_tmul, ψ₀_apply, smul_mapK]
    rfl
  | add s t hs ht => simp only [map_add, hs, ht]

theorem sweedler₁ (h : H) :
    (LinearMap.mul' k H).rTensor H ((TensorProduct.assoc k H H H).symm
      ((((HopfAlgebra.antipode k).rTensor H) ∘ₗ Coalgebra.comul).lTensor H (Coalgebra.comul (R := k) h)))
      = (1 : H) ⊗ₜ[k] h := by
  rw [LinearMap.lTensor_comp, LinearMap.comp_apply, ← Coalgebra.coassoc_apply]
  have h1 := LinearMap.congr_fun (assoc_symm_lTensor_rTensor_assoc (k := k) (H := H) (HopfAlgebra.antipode k))
    ((Coalgebra.comul (R := k)).rTensor H (Coalgebra.comul (R := k) h))
  simp only [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap] at h1
  rw [h1, ← LinearMap.comp_apply (f := (LinearMap.mul' k H).rTensor H), ← LinearMap.rTensor_comp,
    ← LinearMap.comp_apply (f := ((LinearMap.mul' k H) ∘ₗ (HopfAlgebra.antipode k).lTensor H).rTensor H),
    ← LinearMap.rTensor_comp, LinearMap.comp_assoc, HopfAlgebra.mul_antipode_lTensor_comul,
    LinearMap.rTensor_comp, LinearMap.comp_apply, Coalgebra.rTensor_counit_comul]
  simp

theorem δ_β_includeRight (h : H) : δ K hΔ (β K hΔ ((1 : H) ⊗ₜ[↥K] h)) = (1 : H) ⊗ₜ[↥K] h := by
  rw [β_tmul, show ((1 : H) ⊗ₜ[k] (1 : Q K)) = 1 from rfl, one_mul, δ_θ, sweedler₁, mapK_tmul]

theorem sweedler₂ (c : H) :
    (LinearMap.mul' k H).rTensor H ((TensorProduct.assoc k H H H).symm
      ((Coalgebra.comul (R := k)).lTensor H (((HopfAlgebra.antipode k).rTensor H) (Coalgebra.comul (R := k) c))))
      = (1 : H) ⊗ₜ[k] c := by

  have e1 : (Coalgebra.comul (R := k)).lTensor H (((HopfAlgebra.antipode k).rTensor H) (Coalgebra.comul (R := k) c))
      = ((HopfAlgebra.antipode k).rTensor (H ⊗[k] H)) ((Coalgebra.comul (R := k)).lTensor H (Coalgebra.comul (R := k) c)) := by
    rw [← LinearMap.comp_apply, ← LinearMap.comp_apply (g := (Coalgebra.comul (R := k)).lTensor H),
      LinearMap.rTensor_comp_lTensor, ← LinearMap.lTensor_comp_rTensor]
  rw [e1, ← Coalgebra.coassoc_apply]
  have e2 : ∀ t : (H ⊗[k] H) ⊗[k] H, (TensorProduct.assoc k H H H).symm
      (((HopfAlgebra.antipode k).rTensor (H ⊗[k] H)) (TensorProduct.assoc k H H H t))
      = ((HopfAlgebra.antipode k).rTensor H).rTensor H t := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul s z =>
      induction s using TensorProduct.induction_on with
      | zero => simp
      | tmul x y => rfl
      | add a b ha hb => simp only [TensorProduct.add_tmul, map_add, ha, hb]
    | add a b ha hb => simp only [map_add, ha, hb]
  rw [e2, ← LinearMap.comp_apply (f := (LinearMap.mul' k H).rTensor H), ← LinearMap.rTensor_comp,
    ← LinearMap.comp_apply (f := ((LinearMap.mul' k H) ∘ₗ (HopfAlgebra.antipode k).rTensor H).rTensor H),
    ← LinearMap.rTensor_comp, LinearMap.comp_assoc, HopfAlgebra.mul_antipode_rTensor_comul,
    LinearMap.rTensor_comp, LinearMap.comp_apply, Coalgebra.rTensor_counit_comul]
  simp

theorem β_mapK (x y : H) : β K hΔ (mapK K (x ⊗ₜ[k] y)) = (x ⊗ₜ[k] (1 : Q K)) * θ K (Coalgebra.comul (R := k) y) := by
  rw [mapK_tmul, β_tmul]

theorem β_ψ₀ (c : H) : β K hΔ (ψ₀ K c) = (1 : H) ⊗ₜ[k] π K c := by
  rw [ψ₀_apply]

  have hgen : ∀ s : H ⊗[k] H, β K hΔ (mapK K s)
      = θ K ((LinearMap.mul' k H).rTensor H ((TensorProduct.assoc k H H H).symm
          ((Coalgebra.comul (R := k)).lTensor H s))) := by
    intro s
    induction s using TensorProduct.induction_on with
    | zero => simp
    | tmul x y =>
      rw [β_mapK, LinearMap.lTensor_tmul]

      have : ∀ w : H ⊗[k] H, (x ⊗ₜ[k] (1 : Q K)) * θ K w
          = θ K ((LinearMap.mul' k H).rTensor H ((TensorProduct.assoc k H H H).symm (x ⊗ₜ[k] w))) := by
        intro w
        induction w using TensorProduct.induction_on with
        | zero => simp
        | tmul a b => simp [Algebra.TensorProduct.tmul_mul_tmul]
        | add a b ha hb => simp only [map_add, mul_add, ha, hb, TensorProduct.tmul_add]
      exact this _
    | add s t hs ht => simp only [map_add, hs, ht]
  rw [hgen, sweedler₂, θ_tmul]

theorem β_δ_includeRight (c : H) : β K hΔ (δ K hΔ ((1 : H) ⊗ₜ[k] π K c)) = (1 : H) ⊗ₜ[k] π K c := by
  rw [δ_tmul, one_smul, β_ψ₀]

theorem δ_comp_β : (δ K hΔ).comp (β K hΔ) = AlgHom.id H (H ⊗[↥K] H) := by
  apply Algebra.TensorProduct.ext
  · ext
  · apply AlgHom.ext
    intro h
    simpa using δ_β_includeRight K hΔ h

theorem β_comp_δ : (β K hΔ).comp (δ K hΔ) = AlgHom.id H (C K) := by
  apply Algebra.TensorProduct.ext
  · ext
  · apply Ideal.Quotient.algHom_ext
    apply AlgHom.ext
    intro c
    simpa [π] using β_δ_includeRight K hΔ c

noncomputable def βEquiv : (H ⊗[↥K] H) ≃ₐ[H] C K :=
  AlgEquiv.ofAlgHom (β K hΔ) (δ K hΔ) (β_comp_δ K hΔ) (δ_comp_β K hΔ)

end S17Torsor
p2m_reactivate "P2MW.S_HopfAlgebra_exists_algEquiv_subalgebraTensor_tensorQuotient_of_comul_mem_span.S17Torsor"

theorem solution
    {k : Type u} [CommRing k] {H : Type v} [CommRing H] [HopfAlgebra k H]
    (K : Subalgebra k H)
    (hΔ : ∀ x ∈ K, Coalgebra.comul (R := k) x ∈
      Submodule.span k {t : H ⊗[k] H | ∃ a ∈ K, ∃ b ∈ K, t = a ⊗ₜ[k] b}) :
    ∃ β : (H ⊗[↥K] H) ≃ₐ[H]
        (H ⊗[k] (H ⧸ Ideal.span {x : H | x ∈ K ∧ Coalgebra.counit (R := k) x = 0})),
      ∀ h₁ h₂ : H, β (h₁ ⊗ₜ[↥K] h₂) =
        (h₁ ⊗ₜ[k] (1 : H ⧸ Ideal.span {x : H | x ∈ K ∧ Coalgebra.counit (R := k) x = 0})) *
          Algebra.TensorProduct.map (AlgHom.id k H)
            (Ideal.Quotient.mkₐ k (Ideal.span {x : H | x ∈ K ∧ Coalgebra.counit (R := k) x = 0}))
            (Coalgebra.comul (R := k) h₂) :=
  ⟨S17Torsor.βEquiv K hΔ, fun h₁ h₂ => S17Torsor.β_tmul K hΔ h₁ h₂⟩

end S_HopfAlgebra_exists_algEquiv_subalgebraTensor_tensorQuotient_of_comul_mem_span
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_exists_algEquiv_subalgebraTensor_tensorQuotient_of_comul_mem_span.lean
section
set_option autoImplicit false

open scoped TensorProduct

universe u v w

theorem HopfAlgebra.exists_algEquiv_subalgebraTensor_tensorQuotient_of_comul_mem_span
    {k : Type u} [CommRing k] {H : Type v} [CommRing H] [HopfAlgebra k H]
    (K : Subalgebra k H)
    (hΔ : ∀ x ∈ K, Coalgebra.comul (R := k) x ∈
      Submodule.span k {t : H ⊗[k] H | ∃ a ∈ K, ∃ b ∈ K, t = a ⊗ₜ[k] b}) :
    ∃ β : (H ⊗[↥K] H) ≃ₐ[H]
        (H ⊗[k] (H ⧸ Ideal.span {x : H | x ∈ K ∧ Coalgebra.counit (R := k) x = 0})),
      ∀ h₁ h₂ : H, β (h₁ ⊗ₜ[↥K] h₂) =
        (h₁ ⊗ₜ[k] (1 : H ⧸ Ideal.span {x : H | x ∈ K ∧ Coalgebra.counit (R := k) x = 0})) *
          Algebra.TensorProduct.map (AlgHom.id k H)
            (Ideal.Quotient.mkₐ k (Ideal.span {x : H | x ∈ K ∧ Coalgebra.counit (R := k) x = 0}))
            (Coalgebra.comul (R := k) h₂) := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_exists_algEquiv_subalgebraTensor_tensorQuotient_of_comul_mem_span.solution

end
