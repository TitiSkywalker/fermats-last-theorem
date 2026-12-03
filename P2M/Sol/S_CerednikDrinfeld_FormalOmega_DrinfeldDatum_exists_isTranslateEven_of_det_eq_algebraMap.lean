import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib
import Definitions.Def_CerednikDrinfeld_DrinfeldQuadrupleRelations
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_DrinfeldDatum_exists_isTranslateEven_of_det_eq_algebraMap

set_option autoImplicit false

open scoped TensorProduct Matrix
open LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega

namespace ReduceTE

end ReduceTE

namespace ReduceTE

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π : 𝒪}
variable {B : Type} [CommRing B] [Algebra 𝒪 B]

theorem mulVec_inv_mulVec (m : Matrix.GeneralLinearGroup (Fin 2) K) (v : Fin 2 → K) :
    (m : Matrix (Fin 2) (Fin 2) K) *ᵥ (((m⁻¹ : Matrix.GeneralLinearGroup (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) *ᵥ v) = v := by
  rw [Matrix.mulVec_mulVec, ← Units.val_mul, mul_inv_cancel, Units.val_one, Matrix.one_mulVec]

theorem inv_mulVec_mulVec (m : Matrix.GeneralLinearGroup (Fin 2) K) (v : Fin 2 → K) :
    (((m⁻¹ : Matrix.GeneralLinearGroup (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) *ᵥ ((m : Matrix (Fin 2) (Fin 2) K) *ᵥ v)) = v := by
  rw [Matrix.mulVec_mulVec, ← Units.val_mul, inv_mul_cancel, Units.val_one, Matrix.one_mulVec]

theorem inv_mulVec_mem_of_mem_latticeMap {m : Matrix.GeneralLinearGroup (Fin 2) K} {L : Submodule 𝒪 (Fin 2 → K)}
    {v : Fin 2 → K} (hv : v ∈ latticeMap m L) :
    (((m⁻¹ : Matrix.GeneralLinearGroup (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) *ᵥ v) ∈ L := by
  obtain ⟨w, hw, rfl⟩ := mem_latticeMap.mp hv
  rwa [inv_mulVec_mulVec]

theorem mem_latticeMap_iff_inv_mulVec_mem {m : Matrix.GeneralLinearGroup (Fin 2) K} {L : Submodule 𝒪 (Fin 2 → K)}
    {v : Fin 2 → K} :
    v ∈ latticeMap m L ↔ (((m⁻¹ : Matrix.GeneralLinearGroup (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) *ᵥ v) ∈ L :=
  ⟨inv_mulVec_mem_of_mem_latticeMap, fun h => by
    have := mulVec_mem_latticeMap (g := m) h; rwa [mulVec_inv_mulVec] at this⟩

theorem actBaseChange_symm_one_tmul (R : Type) [CommRing R] [Algebra 𝒪 R] (m : Matrix.GeneralLinearGroup (Fin 2) K)
    (M : FullLattice 𝒪 K) (v : Fin 2 → K) (hv : v ∈ (FullLattice.act m M).1) :
    (actBaseChange R m M).symm ((1 : R) ⊗ₜ[𝒪] (⟨v, hv⟩ : ↥(FullLattice.act m M).1)) =
      (1 : R) ⊗ₜ[𝒪] (⟨_, inv_mulVec_mem_of_mem_latticeMap hv⟩ : ↥M.1) := by
  rw [LinearEquiv.symm_apply_eq, actBaseChange_tmul]
  congr 1
  apply Subtype.ext
  rw [coe_latticeMapEquiv_apply]
  exact (mulVec_inv_mulVec m v).symm

theorem actBaseChange_smulInto (R : Type) [CommRing R] [Algebra 𝒪 R] (m : Matrix.GeneralLinearGroup (Fin 2) K)
    {L₀ L₁ : FullLattice 𝒪 K} (h : ∀ v ∈ L₁.1, algebraMap 𝒪 K π • v ∈ L₀.1)
    (h' : ∀ v ∈ (FullLattice.act m L₁).1, algebraMap 𝒪 K π • v ∈ (FullLattice.act m L₀).1)
    (y : latticeBaseChange 𝒪 K R L₁) :
    ((smulInto π h').baseChange R : latticeBaseChange 𝒪 K R (FullLattice.act m L₁) →ₗ[R] latticeBaseChange 𝒪 K R (FullLattice.act m L₀))
        (actBaseChange R m L₁ y) =
      actBaseChange R m L₀ (((smulInto π h).baseChange R : latticeBaseChange 𝒪 K R L₁ →ₗ[R] latticeBaseChange 𝒪 K R L₀) y) := by
  induction y using TensorProduct.induction_on with
  | zero => simp only [LinearEquiv.map_zero, LinearMap.map_zero]
  | add y z hy hz => simp only [LinearEquiv.map_add, LinearMap.map_add, hy, hz]
  | tmul b v =>
    rw [actBaseChange_tmul]
    change b ⊗ₜ[𝒪] (smulInto π h' (latticeMapEquiv m L₁.1 v)) = actBaseChange R m L₀ (b ⊗ₜ[𝒪] (smulInto π h v))
    rw [actBaseChange_tmul]
    congr 1
    apply Subtype.ext
    rw [coe_smulInto_apply, coe_latticeMapEquiv_apply, coe_latticeMapEquiv_apply, coe_smulInto_apply, Matrix.mulVec_smul]

theorem hasDetIndex_latticeMap_of_det_eq (π : 𝒪) {N : Submodule 𝒪 (Fin 2 → K)} {k : ℤ} (hN : HasDetIndex π N k)
    (m : Matrix.GeneralLinearGroup (Fin 2) K) {e : 𝒪ˣ}
    (hm : ((Matrix.GeneralLinearGroup.det m : Kˣ) : K) = algebraMap 𝒪 K e) :
    HasDetIndex π (latticeMap m N) k := by
  obtain ⟨g, hg, u, hu⟩ := hN
  refine ⟨m * g, by rw [latticeMap_mul, hg], e * u, ?_⟩
  rw [map_mul, Units.val_mul, hm, hu, Units.val_mul, map_mul, mul_assoc]

noncomputable def evenTranslate (Q : DrinfeldDatum (K := K) π B) (m : Matrix.GeneralLinearGroup (Fin 2) K) (e : 𝒪ˣ)
    (hm : ((Matrix.GeneralLinearGroup.det m : Kˣ) : K) = algebraMap 𝒪 K e) :
    DrinfeldDatum (K := K) π B where
  N₀ x := latticeMap m (Q.N₀ x)
  N₁ x := latticeMap m (Q.N₁ x)
  full₀ x := (Q.full₀ x).map m
  full₁ x := (Q.full₁ x).map m
  le x := latticeMap_mono m (Q.le x)
  smul_le x v hv := by
    obtain ⟨v₀, hv₀, rfl⟩ := mem_latticeMap.mp hv
    rw [← Matrix.mulVec_smul]
    exact mulVec_mem_latticeMap (Q.smul_le x v₀ hv₀)
  isOpen_setOf_mem₀ v := by
    have : {x : PrimeSpectrum B | v ∈ latticeMap m (Q.N₀ x)} =
        {x | (((m⁻¹ : Matrix.GeneralLinearGroup (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) *ᵥ v) ∈ Q.N₀ x} := by
      ext x; exact mem_latticeMap_iff_inv_mulVec_mem
    rw [this]; exact Q.isOpen_setOf_mem₀ _
  isOpen_setOf_mem₁ v := by
    have : {x : PrimeSpectrum B | v ∈ latticeMap m (Q.N₁ x)} =
        {x | (((m⁻¹ : Matrix.GeneralLinearGroup (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) *ᵥ v) ∈ Q.N₁ x} := by
      ext x; exact mem_latticeMap_iff_inv_mulVec_mem
    rw [this]; exact Q.isOpen_setOf_mem₁ _
  T₀ := Q.T₀
  T₁ := Q.T₁
  invertible₀ := Q.invertible₀
  invertible₁ := Q.invertible₁
  Pi₀ := Q.Pi₀
  Pi₁ := Q.Pi₁
  Pi₁_Pi₀ := Q.Pi₁_Pi₀
  Pi₀_Pi₁ := Q.Pi₀_Pi₁
  u₀ x := (Q.u₀ x).comp (actBaseChange (locRing B x) m (Q.L₀ x)).symm.toLinearMap
  u₁ x := (Q.u₁ x).comp (actBaseChange (locRing B x) m (Q.L₁ x)).symm.toLinearMap
  u₁_incl x w' := by
    show Q.u₁ x ((actBaseChange (locRing B x) m (Q.L₁ x)).symm (inclBaseChange (locRing B x) (latticeMap_mono m (Q.le x)) w')) =
      LocalizedModule.map x.asIdeal.primeCompl Q.Pi₀ (Q.u₀ x ((actBaseChange (locRing B x) m (Q.L₀ x)).symm w'))
    rw [← Q.u₁_incl x ((actBaseChange (locRing B x) m (Q.L₀ x)).symm w')]
    congr 1
    rw [LinearEquiv.symm_apply_eq]
    have h := actBaseChange_inclBaseChange (B := locRing B x) m (M' := Q.L₀ x) (M := Q.L₁ x) (Q.le x) ((actBaseChange (locRing B x) m (Q.L₀ x)).symm w')
    rw [LinearEquiv.coe_toLinearMap, LinearEquiv.coe_toLinearMap, LinearEquiv.apply_symm_apply] at h
    exact h.symm
  u₀_smul x w' := by
    show Q.u₀ x ((actBaseChange (locRing B x) m (Q.L₀ x)).symm
        (((smulInto π _).baseChange (locRing B x) : _ →ₗ[locRing B x] _) w')) =
      LocalizedModule.map x.asIdeal.primeCompl Q.Pi₁ (Q.u₁ x ((actBaseChange (locRing B x) m (Q.L₁ x)).symm w'))
    rw [← Q.u₀_smul x ((actBaseChange (locRing B x) m (Q.L₁ x)).symm w')]
    congr 1
    rw [LinearEquiv.symm_apply_eq]
    have h := actBaseChange_smulInto (π := π) (locRing B x) m (L₀ := Q.L₀ x) (L₁ := Q.L₁ x) (Q.smul_le x)
      (fun v hv => by
        obtain ⟨v₀, hv₀, rfl⟩ := mem_latticeMap.mp hv
        rw [← Matrix.mulVec_smul]
        exact mulVec_mem_latticeMap (Q.smul_le x v₀ hv₀))
      ((actBaseChange (locRing B x) m (Q.L₁ x)).symm w')
    rw [LinearEquiv.apply_symm_apply] at h
    exact h
  u₀_surjective x := (Q.u₀_surjective x).comp (actBaseChange (locRing B x) m (Q.L₀ x)).symm.surjective
  u₁_surjective x := (Q.u₁_surjective x).comp (actBaseChange (locRing B x) m (Q.L₁ x)).symm.surjective
  u₀_continuous x v hv := by
    obtain ⟨f, t, hf, hcont⟩ := Q.u₀_continuous x _ (inv_mulVec_mem_of_mem_latticeMap hv)
    refine ⟨f, t, hf, fun y hy => ?_⟩
    obtain ⟨hv₀, hu⟩ := hcont y hy
    refine ⟨mem_latticeMap_iff_inv_mulVec_mem.mpr hv₀, ?_⟩
    show Q.u₀ y ((actBaseChange (locRing B y) m (Q.L₀ y)).symm ((1 : locRing B y) ⊗ₜ[𝒪] ⟨v, _⟩)) = _
    rw [actBaseChange_symm_one_tmul]
    exact hu
  u₁_continuous x v hv := by
    obtain ⟨f, t, hf, hcont⟩ := Q.u₁_continuous x _ (inv_mulVec_mem_of_mem_latticeMap hv)
    refine ⟨f, t, hf, fun y hy => ?_⟩
    obtain ⟨hv₀, hu⟩ := hcont y hy
    refine ⟨mem_latticeMap_iff_inv_mulVec_mem.mpr hv₀, ?_⟩
    show Q.u₁ y ((actBaseChange (locRing B y) m (Q.L₁ y)).symm ((1 : locRing B y) ⊗ₜ[𝒪] ⟨v, _⟩)) = _
    rw [actBaseChange_symm_one_tmul]
    exact hu
  locallyConstant₀ x hx := by
    obtain ⟨U, hU, hxU, hloc⟩ := Q.locallyConstant₀ x hx
    exact ⟨U, hU, hxU, fun y hy hyS => by rw [hloc y hy hyS]⟩
  locallyConstant₁ x hx := by
    obtain ⟨U, hU, hxU, hloc⟩ := Q.locallyConstant₁ x hx
    exact ⟨U, hU, hxU, fun y hy hyS => by rw [hloc y hy hyS]⟩
  injective₀ x v hmem := by
    obtain ⟨v, hv⟩ := v
    have hv' := inv_mulVec_mem_of_mem_latticeMap hv
    have e : ((Q.u₀ x).comp (actBaseChange (locRing B x) m (Q.L₀ x)).symm.toLinearMap)
        ((1 : locRing B x) ⊗ₜ[𝒪] (⟨v, hv⟩ : ↥(latticeMap m (Q.N₀ x)))) =
        Q.u₀ x ((1 : locRing B x) ⊗ₜ[𝒪] (⟨_, hv'⟩ : ↥(Q.N₀ x))) := by
      show Q.u₀ x ((actBaseChange (locRing B x) m (Q.L₀ x)).symm ((1 : locRing B x) ⊗ₜ[𝒪] ⟨v, hv⟩)) = _
      rw [actBaseChange_symm_one_tmul]
    erw [e] at hmem
    obtain ⟨w, hw, hvw⟩ := Q.injective₀ x ⟨_, hv'⟩ hmem
    refine ⟨(m : Matrix (Fin 2) (Fin 2) K) *ᵥ w, mulVec_mem_latticeMap hw, ?_⟩
    show v = algebraMap 𝒪 K π • ((m : Matrix (Fin 2) (Fin 2) K) *ᵥ w)
    rw [← Matrix.mulVec_smul, ← hvw, mulVec_inv_mulVec]
  injective₁ x v hmem := by
    obtain ⟨v, hv⟩ := v
    have hv' := inv_mulVec_mem_of_mem_latticeMap hv
    have e : ((Q.u₁ x).comp (actBaseChange (locRing B x) m (Q.L₁ x)).symm.toLinearMap)
        ((1 : locRing B x) ⊗ₜ[𝒪] (⟨v, hv⟩ : ↥(latticeMap m (Q.N₁ x)))) =
        Q.u₁ x ((1 : locRing B x) ⊗ₜ[𝒪] (⟨_, hv'⟩ : ↥(Q.N₁ x))) := by
      show Q.u₁ x ((actBaseChange (locRing B x) m (Q.L₁ x)).symm ((1 : locRing B x) ⊗ₜ[𝒪] ⟨v, hv⟩)) = _
      rw [actBaseChange_symm_one_tmul]
    erw [e] at hmem
    have hw := Q.injective₁ x ⟨_, hv'⟩ hmem
    show v ∈ latticeMap m (Q.N₀ x)
    exact mem_latticeMap_iff_inv_mulVec_mem.mpr hw
  hasDetIndex₀ x hx := hasDetIndex_latticeMap_of_det_eq π (Q.hasDetIndex₀ x hx) m hm
  hasDetIndex₁ x hx := hasDetIndex_latticeMap_of_det_eq π (Q.hasDetIndex₁ x hx) m hm

end ReduceTE

namespace ReduceTE

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π : 𝒪}
variable {B : Type} [CommRing B] [Algebra 𝒪 B]

noncomputable def evenWitness (Q : DrinfeldDatum (K := K) π B) (g : Matrix.GeneralLinearGroup (Fin 2) K) (c : Kˣ) (e : 𝒪ˣ)
    (hdet : ((Matrix.GeneralLinearGroup.det (scalarGL c * g⁻¹) : Kˣ) : K) = algebraMap 𝒪 K e) :
    DrinfeldDatum.TranslateEven g c Q (evenTranslate Q (scalarGL c * g⁻¹) e hdet) where
  N₀_eq x := rfl
  N₁_eq x := rfl
  τ₀ := LinearEquiv.refl B Q.T₀
  τ₁ := LinearEquiv.refl B Q.T₁
  τ₁_Pi₀ t := rfl
  τ₀_Pi₁ t := rfl
  τ₀_u₀ x v hv hv' := by
    have hid : ∀ y, LocalizedModule.map x.asIdeal.primeCompl (LinearEquiv.refl B Q.T₀).toLinearMap y = y := fun y => by
      rw [LinearEquiv.refl_toLinearMap]
      exact congrArg (fun F : LocalizedModule x.asIdeal.primeCompl Q.T₀ →ₗ[B] LocalizedModule x.asIdeal.primeCompl Q.T₀ => F y)
        (IsLocalizedModule.map_id x.asIdeal.primeCompl (LocalizedModule.mkLinearMap x.asIdeal.primeCompl Q.T₀))
    refine Eq.trans ?_ (hid _).symm
    show Q.u₀ x ((actBaseChange (locRing B x) (scalarGL c * g⁻¹) (Q.L₀ x)).symm ((1 : locRing B x) ⊗ₜ[𝒪] ⟨_, hv'⟩)) =
      Q.u₀ x ((1 : locRing B x) ⊗ₜ[𝒪] ⟨v, hv⟩)
    rw [actBaseChange_symm_one_tmul]
    congr 2
    exact Subtype.ext (inv_mulVec_mulVec _ v)
  τ₁_u₁ x v hv hv' := by
    have hid : ∀ y, LocalizedModule.map x.asIdeal.primeCompl (LinearEquiv.refl B Q.T₁).toLinearMap y = y := fun y => by
      rw [LinearEquiv.refl_toLinearMap]
      exact congrArg (fun F : LocalizedModule x.asIdeal.primeCompl Q.T₁ →ₗ[B] LocalizedModule x.asIdeal.primeCompl Q.T₁ => F y)
        (IsLocalizedModule.map_id x.asIdeal.primeCompl (LocalizedModule.mkLinearMap x.asIdeal.primeCompl Q.T₁))
    refine Eq.trans ?_ (hid _).symm
    show Q.u₁ x ((actBaseChange (locRing B x) (scalarGL c * g⁻¹) (Q.L₁ x)).symm ((1 : locRing B x) ⊗ₜ[𝒪] ⟨_, hv'⟩)) =
      Q.u₁ x ((1 : locRing B x) ⊗ₜ[𝒪] ⟨v, hv⟩)
    rw [actBaseChange_symm_one_tmul]
    congr 2
    exact Subtype.ext (inv_mulVec_mulVec _ v)

end ReduceTE

theorem solution
    {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π : 𝒪}
    {B : Type} [CommRing B] [Algebra 𝒪 B]
    (Q : DrinfeldDatum (K := K) π B) (g : Matrix.GeneralLinearGroup (Fin 2) K) (c : Kˣ) (e : 𝒪ˣ)
    (hdet : ((Matrix.GeneralLinearGroup.det (scalarGL c * g⁻¹) : Kˣ) : K) = algebraMap 𝒪 K e) :
    ∃ Q' : DrinfeldDatum (K := K) π B, Q.IsTranslateEven g c Q' :=
  ⟨ReduceTE.evenTranslate Q (scalarGL c * g⁻¹) e hdet, ⟨ReduceTE.evenWitness Q g c e hdet⟩⟩

