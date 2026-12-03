import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_Projective_exists_linearEquiv_of_baseChange_quotient_of_squareZero_of_compat

universe u

set_option autoImplicit false

open TensorProduct

namespace Module p2m_export "Module" "Injective mk restrictScalars Finite.fg_top jacobson Projective projective_lifting_property" namespace Projective p2m_export "Module.Projective" "mk" end Module.Projective
p2m_open_scoped "Module Module.Projective" in

private lemma Module.Projective.le_jacobson_bot_of_sq_eq_bot_aux
    {R : Type u} [CommRing R] (I : Ideal R) (hI : I ^ 2 = ⊥) :
    I ≤ (⊥ : Ideal R).jacobson := by
  intro x hx
  rw [Ideal.mem_jacobson_bot]
  intro y
  have hxx : x * x = 0 := by
    have hmem : x * x ∈ I ^ 2 := by
      rw [pow_two]
      exact Ideal.mul_mem_mul hx hx
    rw [hI] at hmem
    simpa using hmem
  have hxy : IsNilpotent (x * y) := ⟨2, by
    calc (x * y) ^ 2 = (x * x) * (y * y) := by ring
      _ = 0 := by rw [hxx, zero_mul]⟩
  exact hxy.isUnit_add_one

p2m_open_scoped "Module Module.Projective" in

private lemma Module.Projective.surjective_of_one_tmul_aux
    {R : Type u} [CommRing R] (I : Ideal R) (hI : I ≤ (⊥ : Ideal R).jacobson)
    {N M : Type u} [AddCommGroup N] [AddCommGroup M] [Module R N] [Module R M]
    [Module.Finite R M] (f : N →ₗ[R] M)
    (hf : ∀ m : M, ∃ n : N, (1 : R ⧸ I) ⊗ₜ[R] f n = (1 : R ⧸ I) ⊗ₜ[R] m) :
    Function.Surjective f := by
  rw [← LinearMap.range_eq_top, eq_top_iff]
  refine Submodule.le_of_le_smul_of_le_jacobson_bot Module.Finite.fg_top hI ?_
  intro m _
  obtain ⟨n, hn⟩ := hf m
  have key : ∀ x : M, quotTensorEquivQuotSMul M I ((1 : R ⧸ I) ⊗ₜ[R] x) =
      Submodule.Quotient.mk x := by
    intro x
    rw [← map_one (Ideal.Quotient.mk I), quotTensorEquivQuotSMul_mk_tmul, one_smul]
  have hq : (Submodule.Quotient.mk (f n) : M ⧸ (I • ⊤ : Submodule R M)) =
      Submodule.Quotient.mk m := by
    rw [← key, ← key, hn]
  have hmem : f n - m ∈ I • (⊤ : Submodule R M) := (Submodule.Quotient.eq _).mp hq
  have hsplit : m = f n - (f n - m) := by abel
  rw [hsplit]
  exact Submodule.sub_mem _ (Submodule.mem_sup_left (LinearMap.mem_range_self f n))
    (Submodule.mem_sup_right hmem)

theorem solution
    {R : Type u} [CommRing R] (I : Ideal R) (hI : I ^ 2 = ⊥)
    (P₁ P₂ : Type u) [AddCommGroup P₁] [AddCommGroup P₂] [Module R P₁] [Module R P₂]
    [Module.Projective R P₁] [Module.Finite R P₁]
    [Module.Projective R P₂] [Module.Finite R P₂]
    (e : ((R ⧸ I) ⊗[R] P₁) ≃ₗ[R ⧸ I] ((R ⧸ I) ⊗[R] P₂)) :
    ∃ σ' : P₁ ≃ₗ[R] P₂, ∀ p : P₁, (1 : R ⧸ I) ⊗ₜ[R] σ' p = e ((1 : R ⧸ I) ⊗ₜ[R] p) := by

  have hmk₁ : Function.Surjective (TensorProduct.mk R (R ⧸ I) P₁ 1) :=
    TensorProduct.mk_surjective R P₁ (R ⧸ I) Ideal.Quotient.mk_surjective
  have hmk₂ : Function.Surjective (TensorProduct.mk R (R ⧸ I) P₂ 1) :=
    TensorProduct.mk_surjective R P₂ (R ⧸ I) Ideal.Quotient.mk_surjective

  obtain ⟨f, hf⟩ := Module.projective_lifting_property (TensorProduct.mk R (R ⧸ I) P₂ 1)
    ((e.restrictScalars R).toLinearMap ∘ₗ TensorProduct.mk R (R ⧸ I) P₁ 1) hmk₂
  obtain ⟨g, hg⟩ := Module.projective_lifting_property (TensorProduct.mk R (R ⧸ I) P₁ 1)
    ((e.symm.restrictScalars R).toLinearMap ∘ₗ TensorProduct.mk R (R ⧸ I) P₂ 1) hmk₁
  have hf' : ∀ p : P₁, (1 : R ⧸ I) ⊗ₜ[R] f p = e ((1 : R ⧸ I) ⊗ₜ[R] p) := fun p =>
    LinearMap.congr_fun hf p
  have hg' : ∀ q : P₂, (1 : R ⧸ I) ⊗ₜ[R] g q = e.symm ((1 : R ⧸ I) ⊗ₜ[R] q) := fun q =>
    LinearMap.congr_fun hg q

  have hgf : ∀ p : P₁, (1 : R ⧸ I) ⊗ₜ[R] (g ∘ₗ f) p = (1 : R ⧸ I) ⊗ₜ[R] p := fun p => by
    rw [LinearMap.comp_apply, hg', hf', LinearEquiv.symm_apply_apply]
  have hfg : ∀ q : P₂, (1 : R ⧸ I) ⊗ₜ[R] (f ∘ₗ g) q = (1 : R ⧸ I) ⊗ₜ[R] q := fun q => by
    rw [LinearMap.comp_apply, hf', hg', LinearEquiv.apply_symm_apply]

  have hJ := Module.Projective.le_jacobson_bot_of_sq_eq_bot_aux I hI
  have sgf : Function.Surjective (g ∘ₗ f) :=
    Module.Projective.surjective_of_one_tmul_aux I hJ (g ∘ₗ f) fun p => ⟨p, hgf p⟩
  have sfg : Function.Surjective (f ∘ₗ g) :=
    Module.Projective.surjective_of_one_tmul_aux I hJ (f ∘ₗ g) fun q => ⟨q, hfg q⟩

  have igf : Function.Injective (g ∘ₗ f) :=
    OrzechProperty.injective_of_surjective_endomorphism _ sgf
  rw [LinearMap.coe_comp] at igf sfg
  have hbij : Function.Bijective f := ⟨igf.of_comp, sfg.of_comp⟩
  exact ⟨LinearEquiv.ofBijective f hbij, fun p => hf' p⟩

end S_Module_Projective_exists_linearEquiv_of_baseChange_quotient_of_squareZero_of_compat
end P2MW

-- merged from Theorems/Thm_Module_Projective_exists_linearEquiv_of_baseChange_quotient_of_squareZero_of_compat.lean
section
universe u

set_option autoImplicit false

open TensorProduct

theorem Module.Projective.exists_linearEquiv_of_baseChange_quotient_of_squareZero_of_compat
    {R : Type u} [CommRing R] (I : Ideal R) (hI : I ^ 2 = ⊥)
    (P₁ P₂ : Type u) [AddCommGroup P₁] [AddCommGroup P₂] [Module R P₁] [Module R P₂]
    [Module.Projective R P₁] [Module.Finite R P₁]
    [Module.Projective R P₂] [Module.Finite R P₂]
    (e : ((R ⧸ I) ⊗[R] P₁) ≃ₗ[R ⧸ I] ((R ⧸ I) ⊗[R] P₂)) :
    ∃ σ' : P₁ ≃ₗ[R] P₂, ∀ p : P₁, (1 : R ⧸ I) ⊗ₜ[R] σ' p = e ((1 : R ⧸ I) ⊗ₜ[R] p) := by p2m_exact_reverting @_root_.P2MW.S_Module_Projective_exists_linearEquiv_of_baseChange_quotient_of_squareZero_of_compat.solution

end
