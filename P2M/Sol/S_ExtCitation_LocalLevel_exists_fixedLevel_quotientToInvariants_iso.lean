import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.FunctionField
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ConcreteCategory
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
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
import Mathlib.FieldTheory.RatFunc.IntermediateField
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Homological.Resolution
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Adjoin.Polynomial.Bivariate
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ExtCitation_LocalLevel_exists_fixedLevel_quotientToInvariants_iso

set_option autoImplicit false
set_option maxHeartbeats 1600000
set_option synthInstance.maxHeartbeats 1600000
open groupCohomology

set_option maxHeartbeats 3200000 in
theorem solution (q : ℕ) [Fact q.Prime]
    (L : IntermediateField ℚ_[q] (PadicAlgCl q)) [FiniteDimensional ℚ_[q] L]
    (G : Type) [Group G] [Finite G] [MulSemiringAction G L] [FaithfulSMul G L]
    (hG : ∀ (g : G) (x : ℚ_[q]), g • algebraMap ℚ_[q] L x = algebraMap ℚ_[q] L x)
    [MulDistribMulAction G (↥L)ˣ]
    (hcompat : ∀ (g : G) (u : (↥L)ˣ), ((g • u : (↥L)ˣ) : L) = g • (u : L))
    (N : Subgroup G) [N.Normal] :
    ∃ (L' : IntermediateField ℚ_[q] (PadicAlgCl q)) (_ : FiniteDimensional ℚ_[q] L')
      (_ : MulSemiringAction (G ⧸ N) L') (_ : FaithfulSMul (G ⧸ N) L')
      (_ : MulDistribMulAction (G ⧸ N) (↥L')ˣ),
      (∀ (g : G ⧸ N) (x : ℚ_[q]), g • algebraMap ℚ_[q] L' x = algebraMap ℚ_[q] L' x) ∧
      (∀ (g : G ⧸ N) (u : (↥L')ˣ), ((g • u : (↥L')ˣ) : L') = g • (u : L')) ∧
      Nonempty ((Rep.ofMulDistribMulAction G (↥L)ˣ).quotientToInvariants N ≅
        Rep.ofMulDistribMulAction (G ⧸ N) (↥L')ˣ) := by
  classical
  letI : SMulCommClass N ℚ_[q] L := ⟨fun n c x => by
    rw [Algebra.smul_def, Algebra.smul_def, smul_mul']
    congr 1
    exact hG n c⟩
  let E : IntermediateField ℚ_[q] L := FixedPoints.intermediateField N
  have hmemE : ∀ x : L, x ∈ E ↔ ∀ n : N, n • x = x := fun x => Iff.rfl
  have hstab : ∀ (g : G) (x : L), x ∈ E → g • x ∈ E := fun g x hx => by
    rw [hmemE] at hx ⊢
    intro n
    have h := hx ⟨g⁻¹ * n * g, Subgroup.Normal.conj_mem' inferInstance _ n.2 g⟩
    change (g⁻¹ * (n : G) * g) • x = x at h
    calc (n : G) • g • x = g • ((g⁻¹ * (n : G) * g) • x) := by
          rw [← mul_smul, ← mul_smul]; congr 1; group
      _ = g • x := by rw [h]

  let act : G ⧸ N → E → E := fun c x => Quotient.liftOn' c (fun g => (⟨g • (x : L), hstab g x x.2⟩ : E))
    (fun g₁ g₂ h12 => Subtype.ext (by
      have hn : g₁⁻¹ * g₂ ∈ N := QuotientGroup.leftRel_apply.mp h12
      change g₁ • (x : L) = g₂ • (x : L)
      have := (hmemE x).1 x.2 ⟨_, hn⟩
      change (g₁⁻¹ * g₂) • (x : L) = x at this
      calc g₁ • (x : L) = g₁ • ((g₁⁻¹ * g₂) • (x : L)) := by rw [this]
        _ = g₂ • (x : L) := by rw [← mul_smul, mul_inv_cancel_left]))
  have hact : ∀ (g : G) (x : E), ((act (g : G ⧸ N) x : E) : L) = g • (x : L) := fun _ _ => rfl
  letI instE : MulSemiringAction (G ⧸ N) E :=
    { smul := act
      one_smul := fun x => Subtype.ext (by
        change ((act ((1 : G) : G ⧸ N) x : E) : L) = x; rw [hact, one_smul])
      mul_smul := fun c₁ c₂ x => by
        induction c₁ using QuotientGroup.induction_on with | H g₁ =>
        induction c₂ using QuotientGroup.induction_on with | H g₂ =>
        apply Subtype.ext
        change ((act ((g₁ * g₂ : G) : G ⧸ N) x : E) : L) = ((act (g₁ : G ⧸ N) (act (g₂ : G ⧸ N) x) : E) : L)
        rw [hact, hact, hact, mul_smul]
      smul_zero := fun c => by
        induction c using QuotientGroup.induction_on with | H g =>
        apply Subtype.ext; change ((act (g : G ⧸ N) 0 : E) : L) = 0; rw [hact]; exact smul_zero g
      smul_add := fun c x y => by
        induction c using QuotientGroup.induction_on with | H g =>
        apply Subtype.ext; change ((act (g : G ⧸ N) (x + y) : E) : L) = ((act (g : G ⧸ N) x : E) : L) + ((act (g : G ⧸ N) y : E) : L)
        rw [hact, hact, hact]; exact smul_add g (x : L) (y : L)
      smul_one := fun c => by
        induction c using QuotientGroup.induction_on with | H g =>
        apply Subtype.ext; change ((act (g : G ⧸ N) 1 : E) : L) = 1; rw [hact]; exact smul_one g
      smul_mul := fun c x y => by
        induction c using QuotientGroup.induction_on with | H g =>
        apply Subtype.ext; change ((act (g : G ⧸ N) (x * y) : E) : L) = ((act (g : G ⧸ N) x : E) : L) * ((act (g : G ⧸ N) y : E) : L)
        rw [hact, hact, hact]; exact smul_mul' g (x : L) (y : L) }
  have hsmulE : ∀ (g : G) (x : E), (((g : G ⧸ N) • x : E) : L) = g • (x : L) := fun _ _ => rfl

  let L' : IntermediateField ℚ_[q] (PadicAlgCl q) := IntermediateField.lift E
  let ε : E ≃ₐ[ℚ_[q]] L' := IntermediateField.liftAlgEquiv E
  letI instL' : MulSemiringAction (G ⧸ N) L' :=
    { smul := fun c y => ε (c • ε.symm y)
      one_smul := fun y => by
        change ε ((1 : G ⧸ N) • ε.symm y) = y
        rw [one_smul, AlgEquiv.apply_symm_apply]
      mul_smul := fun c₁ c₂ y => by
        change ε ((c₁ * c₂) • ε.symm y) = ε (c₁ • ε.symm (ε (c₂ • ε.symm y)))
        rw [AlgEquiv.symm_apply_apply, mul_smul]
      smul_zero := fun c => by
        change ε (c • ε.symm 0) = 0
        rw [map_zero, smul_zero, map_zero]
      smul_add := fun c a b => by
        change ε (c • ε.symm (a + b)) = ε (c • ε.symm a) + ε (c • ε.symm b)
        rw [map_add, smul_add, map_add]
      smul_one := fun c => by
        change ε (c • ε.symm 1) = 1
        rw [map_one, smul_one, map_one]
      smul_mul := fun c a b => by
        change ε (c • ε.symm (a * b)) = ε (c • ε.symm a) * ε (c • ε.symm b)
        rw [map_mul, smul_mul', map_mul] }
  have hsmulL' : ∀ (c : G ⧸ N) (y : L'), c • y = ε (c • ε.symm y) := fun _ _ => rfl
  haveI instFD : FiniteDimensional ℚ_[q] L' := LinearEquiv.finiteDimensional ε.toLinearEquiv
  have hG' : ∀ (c : G ⧸ N) (x : ℚ_[q]), c • algebraMap ℚ_[q] L' x = algebraMap ℚ_[q] L' x := by
    intro c x
    induction c using QuotientGroup.induction_on with | H g =>
    rw [hsmulL', AlgEquiv.commutes]
    have : ((g : G ⧸ N) • algebraMap ℚ_[q] E x : E) = algebraMap ℚ_[q] E x := Subtype.ext (by
      rw [hsmulE]
      exact hG g x)
    rw [this, AlgEquiv.commutes]
  letI instU : MulDistribMulAction (G ⧸ N) (↥L')ˣ := Units.mulDistribMulActionRight
  have hcompat' : ∀ (c : G ⧸ N) (u : (↥L')ˣ), ((c • u : (↥L')ˣ) : L') = c • (u : L') := fun _ _ => rfl

  haveI instF : FaithfulSMul (G ⧸ N) L' := ⟨fun {c₁ c₂} h => by
    induction c₁ using QuotientGroup.induction_on with | H g₁ =>
    induction c₂ using QuotientGroup.induction_on with | H g₂ =>
    rw [QuotientGroup.eq]
    have hE : ∀ x : L, x ∈ E → (g₁⁻¹ * g₂) • x = x := by
      intro x hx
      have hy := h (ε ⟨x, hx⟩)
      rw [hsmulL', hsmulL', AlgEquiv.symm_apply_apply] at hy
      have hy'' := congrArg (fun z : E => (z : L)) (ε.injective hy)
      simp only [hsmulE] at hy''
      rw [mul_smul, ← hy'', ← mul_smul, inv_mul_cancel, one_smul]
    let θ := FixedPoints.toAlgAutMulEquiv G L
    have hθ : ∀ (g : G) (x : L), θ g x = g • x := fun _ _ => rfl
    let N' : Subgroup (L ≃ₐ[FixedPoints.subfield G L] L) := N.map θ.toMonoidHom
    have hfix : θ (g₁⁻¹ * g₂) ∈ IntermediateField.fixingSubgroup (IntermediateField.fixedField N') := by
      rw [IntermediateField.mem_fixingSubgroup_iff]
      intro x hx
      rw [hθ]
      apply hE
      rw [hmemE]
      intro n
      have := hx ⟨θ n, n, n.2, rfl⟩
      exact this
    rw [IntermediateField.fixingSubgroup_fixedField] at hfix
    obtain ⟨n, hn, hn'⟩ := hfix
    have : n = g₁⁻¹ * g₂ := θ.injective hn'
    rw [← this]
    exact hn⟩

  let A := Rep.ofMulDistribMulAction G (↥L)ˣ
  let ρN : Representation ℤ N (Additive (↥L)ˣ) := A.ρ.comp N.subtype
  let uof : ρN.invariants → (↥L)ˣ := fun x => Additive.toMul (show Additive (↥L)ˣ from x.1)
  have huN : ∀ (x : ρN.invariants) (n : N), (n : G) • uof x = uof x := fun x n => x.2 n
  have huE : ∀ x : ρN.invariants, ((uof x : (↥L)ˣ) : L) ∈ E := fun x => by
    rw [hmemE]; intro n
    change (n : G) • ((uof x : (↥L)ˣ) : L) = _
    rw [← hcompat, huN]
  have huE' : ∀ x : ρN.invariants, (((uof x)⁻¹ : (↥L)ˣ) : L) ∈ E := fun x => by
    rw [hmemE]; intro n
    change (n : G) • (((uof x)⁻¹ : (↥L)ˣ) : L) = _
    rw [← hcompat, smul_inv', huN]
  let uE : ρN.invariants → Eˣ := fun x =>
    ⟨⟨_, huE x⟩, ⟨_, huE' x⟩, Subtype.ext (uof x).mul_inv, Subtype.ext (uof x).inv_mul⟩
  let fwdU : ρN.invariants → (↥L')ˣ := fun x => Units.map (ε : E →* L') (uE x)
  have hfwdU : ∀ x, ((fwdU x : (↥L')ˣ) : L') = ε ⟨((uof x : (↥L)ˣ) : L), huE x⟩ := fun _ => rfl
  let ψ : L' →* L := (E.val : E →ₐ[ℚ_[q]] L).toRingHom.toMonoidHom.comp
    (ε.symm : L' ≃ₐ[ℚ_[q]] E).toRingEquiv.toRingHom.toMonoidHom
  have hψ : ∀ y : L', ψ y = ((ε.symm y : E) : L) := fun _ => rfl
  have hψE : ∀ y : L', ψ y ∈ E := fun y => (ε.symm y).2
  let bwd : Additive (↥L')ˣ → ρN.invariants := fun w =>
    ⟨(Additive.ofMul (Units.map ψ (Additive.toMul w)) : Additive (↥L)ˣ), fun n => by
      change Additive.ofMul ((n : G) • Units.map ψ (Additive.toMul w)) = Additive.ofMul (Units.map ψ (Additive.toMul w))
      congr 1
      apply Units.ext
      rw [hcompat, Units.coe_map, hψ]
      exact (hmemE _).1 (ε.symm _).2 n⟩
  have hfwd_add : ∀ x y, fwdU (x + y) = fwdU x * fwdU y := fun x y => by
    apply Units.ext
    rw [Units.val_mul, hfwdU (x + y), hfwdU x, hfwdU y, ← map_mul]
    congr 1
  let fwdL : ρN.invariants →ₗ[ℤ] Additive (↥L')ˣ :=
    (({ toFun := fun x => Additive.ofMul (fwdU x)
        map_zero' := by
          change Additive.ofMul (fwdU 0) = Additive.ofMul 1
          exact congrArg Additive.ofMul (Units.ext (by rw [hfwdU, Units.val_one, ← map_one ε]; rfl))
        map_add' := fun x y => by
          change Additive.ofMul (fwdU (x + y)) = Additive.ofMul (fwdU x) + Additive.ofMul (fwdU y)
          rw [hfwd_add]; rfl } : ρN.invariants →+ Additive (↥L')ˣ)).toIntLinearMap
  have hfwdL : ∀ x, fwdL x = Additive.ofMul (fwdU x) := fun _ => rfl
  have hleft : ∀ x, bwd (fwdL x) = x := fun x => by
    apply Subtype.ext
    change Additive.ofMul (Units.map ψ (fwdU x)) = x.1
    have : Units.map ψ (fwdU x) = uof x := Units.ext (by
      rw [Units.coe_map, hfwdU, hψ, AlgEquiv.symm_apply_apply])
    rw [this]
    rfl
  have hright : ∀ w, fwdL (bwd w) = w := fun w => by
    rw [hfwdL]
    change Additive.ofMul (fwdU (bwd w)) = Additive.ofMul (Additive.toMul w)
    refine congrArg Additive.ofMul (Units.ext ?_)
    rw [hfwdU]
    have : (⟨((uof (bwd w) : (↥L)ˣ) : L), huE (bwd w)⟩ : E) = ε.symm (Additive.toMul w : (↥L')ˣ) :=
      Subtype.ext (by change ψ _ = _; rw [hψ])
    rw [this, AlgEquiv.apply_symm_apply]
  have hinter : ∀ c : G ⧸ N, fwdL ∘ₗ (A.ρ.quotientToInvariants N) c
      = (Representation.ofMulDistribMulAction (G ⧸ N) (↥L')ˣ) c ∘ₗ fwdL := by
    intro c
    induction c using QuotientGroup.induction_on with | H g =>
    apply LinearMap.ext
    intro x
    show fwdL ((A.ρ.quotientToInvariants N) (g : G ⧸ N) x)
      = (Representation.ofMulDistribMulAction (G ⧸ N) (↥L')ˣ) (g : G ⧸ N) (fwdL x)
    rw [hfwdL, hfwdL, Representation.ofMulDistribMulAction_apply_apply]
    change Additive.ofMul (fwdU _) = Additive.ofMul ((g : G ⧸ N) • fwdU x)
    refine congrArg Additive.ofMul (Units.ext ?_)
    rw [hcompat', hsmulL', hfwdU, hfwdU, AlgEquiv.symm_apply_apply]
    refine congrArg ε (Subtype.ext ?_)
    rw [hsmulE]
    change ((uof ((A.ρ.quotientToInvariants N) (g : G ⧸ N) x) : (↥L)ˣ) : L) = g • ((uof x : (↥L)ˣ) : L)
    rw [← hcompat]
    rfl
  let EQ : (A.ρ.quotientToInvariants N).Equiv (Representation.ofMulDistribMulAction (G ⧸ N) (↥L')ˣ) :=
    Representation.Equiv.mk' ⟨fwdL, hinter⟩ bwd hleft hright
  exact ⟨L', instFD, instL', instF, instU, hG', hcompat', ⟨Rep.mkIso EQ⟩⟩

end S_ExtCitation_LocalLevel_exists_fixedLevel_quotientToInvariants_iso
end P2MW

-- merged from Theorems/Thm_ExtCitation_LocalLevel_exists_fixedLevel_quotientToInvariants_iso.lean
section
set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
open groupCohomology
theorem ExtCitation.LocalLevel.exists_fixedLevel_quotientToInvariants_iso (q : ℕ) [Fact q.Prime]
    (L : IntermediateField ℚ_[q] (PadicAlgCl q)) [FiniteDimensional ℚ_[q] L]
    (G : Type) [Group G] [Finite G] [MulSemiringAction G L] [FaithfulSMul G L]
    (hG : ∀ (g : G) (x : ℚ_[q]), g • algebraMap ℚ_[q] L x = algebraMap ℚ_[q] L x)
    [MulDistribMulAction G (↥L)ˣ]
    (hcompat : ∀ (g : G) (u : (↥L)ˣ), ((g • u : (↥L)ˣ) : L) = g • (u : L))
    (N : Subgroup G) [N.Normal] :
    ∃ (L' : IntermediateField ℚ_[q] (PadicAlgCl q)) (_ : FiniteDimensional ℚ_[q] L')
      (_ : MulSemiringAction (G ⧸ N) L') (_ : FaithfulSMul (G ⧸ N) L')
      (_ : MulDistribMulAction (G ⧸ N) (↥L')ˣ),
      (∀ (g : G ⧸ N) (x : ℚ_[q]), g • algebraMap ℚ_[q] L' x = algebraMap ℚ_[q] L' x) ∧
      (∀ (g : G ⧸ N) (u : (↥L')ˣ), ((g • u : (↥L')ˣ) : L') = g • (u : L')) ∧
      Nonempty ((Rep.ofMulDistribMulAction G (↥L)ˣ).quotientToInvariants N ≅
        Rep.ofMulDistribMulAction (G ⧸ N) (↥L')ˣ) := by p2m_exact_reverting @_root_.P2MW.S_ExtCitation_LocalLevel_exists_fixedLevel_quotientToInvariants_iso.solution

end
