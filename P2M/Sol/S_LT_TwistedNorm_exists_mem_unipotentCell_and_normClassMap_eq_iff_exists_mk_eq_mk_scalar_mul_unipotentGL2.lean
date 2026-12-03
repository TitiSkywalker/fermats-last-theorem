import Definitions.Def_TwistedNormClasses
import Definitions.Def_AutomorphicForm_GL2ConjugacyCells
import Definitions.Def_AutomorphicForm_ConstantTerm
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.Tactic.ENatToNat
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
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
namespace P2MW.S_LT_TwistedNorm_exists_mem_unipotentCell_and_normClassMap_eq_iff_exists_mk_eq_mk_scalar_mul_unipotentGL2

set_option autoImplicit false

namespace R4UniCls

open Matrix Polynomial LT.TwistedNorm

section Poly

variable {K : Type*} [Field K]

theorem charpoly_of_upper (M : Matrix (Fin 2) (Fin 2) K) (h : M 1 0 = 0) :
    M.charpoly = (X - C (M 0 0)) * (X - C (M 1 1)) := by
  rw [Matrix.charpoly_fin_two, Matrix.trace_fin_two, Matrix.det_fin_two, h, mul_zero, sub_zero,
    map_add, map_mul]
  ring

theorem trace_det_of_charpoly_eq_sq (M : Matrix (Fin 2) (Fin 2) K) (a : K)
    (h : M.charpoly = (X - C a) ^ 2) : M.trace = a + a ∧ M.det = a * a := by
  rw [Matrix.charpoly_fin_two] at h
  have e : (X - C a) ^ 2 = X ^ 2 - C (a + a) * X + C (a * a) := by
    simp only [map_add, map_mul]; ring
  rw [e] at h
  have h0 := congrArg (fun p : K[X] => p.coeff 0) h
  have h1 := congrArg (fun p : K[X] => p.coeff 1) h
  simp only [coeff_add, coeff_sub, coeff_X_pow, coeff_C_mul, coeff_X, coeff_C] at h0 h1
  norm_num at h0 h1
  exact ⟨by linear_combination -h1, h0⟩

theorem isUnipotentType_of_upper {M : Matrix (Fin 2) (Fin 2) K} (h10 : M 1 0 = 0)
    (hdiag : M 0 0 = M 1 1) (h01 : M 0 1 ≠ 0) : AutomorphicForm.IsUnipotentType M := by
  refine ⟨?_, M 0 0, ?_⟩
  · rintro ⟨c, hc⟩
    apply h01
    rw [hc]
    simp
  · rw [charpoly_of_upper M h10, ← hdiag, sq]

theorem det_std (a : K) : Matrix.det !![a, a; 0, a] = a * a := by
  simp [Matrix.det_fin_two]

theorem exists_conj_eq_std_of_isUnipotentType (γ : GL (Fin 2) K)
    (hγ : AutomorphicForm.IsUnipotentType ((γ : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K)) :
    ∃ (a : K) (ha : a * a ≠ 0) (Q : GL (Fin 2) K),
      Matrix.GeneralLinearGroup.mkOfDetNeZero !![a, a; 0, a] (by rwa [det_std]) = Q⁻¹ * γ * Q := by
  obtain ⟨hnc, a, hchar⟩ := hγ
  obtain ⟨htr, hdet⟩ := trace_det_of_charpoly_eq_sq _ a hchar
  have ha : a * a ≠ 0 := by
    rw [← hdet]
    exact (Matrix.isUnits_det_units γ).ne_zero
  have ha' : a ≠ 0 := fun h => ha (by rw [h, mul_zero])
  refine ⟨a, ha, ?_⟩
  have hA : ∀ c : K, ((γ : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) ≠ c • (1 : Matrix (Fin 2) (Fin 2) K) :=
    fun c hc => hnc ⟨c, hc⟩
  have hJ : ∀ c : K, ((Matrix.GeneralLinearGroup.mkOfDetNeZero !![a, a; 0, a]
      (by rwa [det_std]) : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) ≠
        c • (1 : Matrix (Fin 2) (Fin 2) K) := by
    intro c hc
    have h01 := congrFun (congrFun hc 0) 1
    simp [Matrix.GeneralLinearGroup.mkOfDetNeZero] at h01
    exact ha' h01
  obtain ⟨Q, hQ⟩ := GL2.exists_conj_of_trace_eq_det_eq γ _ hA hJ
    (by simp [Matrix.GeneralLinearGroup.mkOfDetNeZero, Matrix.trace_fin_two, htr])
    (by simp [Matrix.GeneralLinearGroup.mkOfDetNeZero, Matrix.det_fin_two, hdet])
  exact ⟨Q, hQ⟩

end Poly

section Galois

variable {F L : Type*} [Field F] [Field L] [Algebra F L] [FiniteDimensional F L] [IsGalois F L]
  {σ : L ≃ₐ[F] L}

theorem prod_range_iterate_eq_algebraMap_norm (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ)
    (a : L) :
    ∏ i ∈ Finset.range (Module.finrank F L), (⇑σ)^[i] a = algebraMap F L (Algebra.norm F a) := by
  rw [Algebra.norm_eq_prod_automorphisms, prod_algEquiv_eq_prod_range_of_generator hgen]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [AlgEquiv.coe_pow]

theorem sum_range_iterate_eq_algebraMap_trace (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ)
    (b : L) :
    ∑ i ∈ Finset.range (Module.finrank F L), (⇑σ)^[i] b = algebraMap F L (Algebra.trace F L b) := by
  rw [trace_eq_sum_automorphisms]
  have h := prod_algEquiv_eq_prod_range_of_generator hgen (fun τ => Multiplicative.ofAdd (τ b))
  have h' := congrArg Multiplicative.toAdd h
  simp only [toAdd_prod, toAdd_ofAdd] at h'
  rw [h']
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [AlgEquiv.coe_pow]

omit [FiniteDimensional F L] [IsGalois F L] in

theorem map_map_algebraMap (γ : GL (Fin 2) F) :
    Matrix.GeneralLinearGroup.map (σ : L →+* L) (Matrix.GeneralLinearGroup.map (algebraMap F L) γ) =
      Matrix.GeneralLinearGroup.map (algebraMap F L) γ := by
  ext i j
  simp only [Matrix.GeneralLinearGroup.map_apply]
  exact σ.commutes _

end Galois

section NormOfStandard

variable {L : Type*} [Field L] (τ : L →+* L)

theorem coe_scalar_mul_unipotentGL2 (ζ : Lˣ) (b : L) :
    ((Matrix.GeneralLinearGroup.scalar (Fin 2) ζ * AutomorphicForm.unipotentGL2 b : GL (Fin 2) L) :
        Matrix (Fin 2) (Fin 2) L) = !![(ζ : L), (ζ : L) * b; 0, (ζ : L)] := by
  rw [Units.val_mul, Matrix.GeneralLinearGroup.coe_scalar, AutomorphicForm.unipotentGL2_coe]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem coe_iterate_map_scalar_mul_unipotentGL2 (ζ : Lˣ) (b : L) (k : ℕ) :
    (((Matrix.GeneralLinearGroup.map (n := Fin 2) τ)^[k]
        (Matrix.GeneralLinearGroup.scalar (Fin 2) ζ * AutomorphicForm.unipotentGL2 b) : GL (Fin 2) L) :
        Matrix (Fin 2) (Fin 2) L) =
      !![(⇑τ)^[k] (ζ : L), (⇑τ)^[k] (ζ : L) * (⇑τ)^[k] b; 0, (⇑τ)^[k] (ζ : L)] := by
  ext i j
  rw [iterate_generalLinearGroup_map_apply, coe_scalar_mul_unipotentGL2]
  fin_cases i <;> fin_cases j
  · rfl
  · simp only [Fin.zero_eta, Fin.isValue, Fin.mk_one, of_apply, cons_val', cons_val_one,
      cons_val_fin_one, cons_val_zero]
    rw [← RingHom.coe_pow, map_mul]
  · simp only [Fin.mk_one, Fin.isValue, Fin.zero_eta, of_apply, cons_val', cons_val_zero,
      cons_val_fin_one, cons_val_one]
    rw [← RingHom.coe_pow, map_zero]
  · rfl

theorem coe_sigmaPartialNorm_scalar_mul_unipotentGL2 (ζ : Lˣ) (b : L) (r : ℕ) :
    ((sigmaPartialNorm (Matrix.GeneralLinearGroup.map τ)
        (Matrix.GeneralLinearGroup.scalar (Fin 2) ζ * AutomorphicForm.unipotentGL2 b) r : GL (Fin 2) L) :
        Matrix (Fin 2) (Fin 2) L) =
      !![∏ i ∈ Finset.range r, (⇑τ)^[i] (ζ : L),
          (∏ i ∈ Finset.range r, (⇑τ)^[i] (ζ : L)) * ∑ i ∈ Finset.range r, (⇑τ)^[i] b;
        0, ∏ i ∈ Finset.range r, (⇑τ)^[i] (ζ : L)] := by
  induction r with
  | zero =>
      rw [sigmaPartialNorm_zero]
      ext i j
      fin_cases i <;> fin_cases j <;> simp
  | succ r ih =>
      rw [sigmaPartialNorm_succ, Units.val_mul, ih, coe_iterate_map_scalar_mul_unipotentGL2,
        Finset.prod_range_succ, Finset.sum_range_succ]
      ext i j
      fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
      ring

end NormOfStandard

section Main

variable {F L : Type*} [Field F] [Field L] [Algebra F L] [FiniteDimensional F L] [IsGalois F L]
  {σ : L ≃ₐ[F] L}

theorem coe_sigmaNormPow_scalar_mul_unipotentGL2 (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ)
    (ζ : Lˣ) (b : L) :
    ((sigmaNormPow (Matrix.GeneralLinearGroup.map (σ : L →+* L)) (Module.finrank F L)
        (Matrix.GeneralLinearGroup.scalar (Fin 2) ζ * AutomorphicForm.unipotentGL2 b) : GL (Fin 2) L) :
        Matrix (Fin 2) (Fin 2) L) =
      !![algebraMap F L (Algebra.norm F (ζ : L)),
          algebraMap F L (Algebra.norm F (ζ : L)) * algebraMap F L (Algebra.trace F L b);
        0, algebraMap F L (Algebra.norm F (ζ : L))] := by
  rw [sigmaNormPow_def, coe_sigmaPartialNorm_scalar_mul_unipotentGL2]
  have e1 : ∏ i ∈ Finset.range (Module.finrank F L), (⇑(σ : L →+* L))^[i] (ζ : L) =
      algebraMap F L (Algebra.norm F (ζ : L)) := prod_range_iterate_eq_algebraMap_norm hgen _
  have e2 : ∑ i ∈ Finset.range (Module.finrank F L), (⇑(σ : L →+* L))^[i] b =
      algebraMap F L (Algebra.trace F L b) := sum_range_iterate_eq_algebraMap_trace hgen _
  rw [e1, e2]

theorem isNormRep_of_normClassMap_eq (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ)
    {δ : GL (Fin 2) L} {γ : GL (Fin 2) F}
    (h : normClassMap hgen (SigmaConjClasses.mk σ δ) = ConjClasses.mk γ) : IsNormRep σ γ δ := by
  rw [normClassMap_mk, ConjClasses.mk_eq_mk_iff_isConj, isConj_iff] at h
  obtain ⟨c, hc⟩ := h
  obtain ⟨P, hP⟩ := isNormRep_normRep hgen δ
  refine ⟨P * Matrix.GeneralLinearGroup.map (algebraMap F L) c⁻¹, ?_⟩
  rw [← hc, map_mul, map_mul, map_inv, ← hP]
  group

omit [FiniteDimensional F L] [IsGalois F L] in

theorem isNormRep_conj {δ : GL (Fin 2) L} {γ : GL (Fin 2) F} (h : IsNormRep σ γ δ)
    (Q : GL (Fin 2) F) : IsNormRep σ (Q⁻¹ * γ * Q) δ := by
  obtain ⟨P, hP⟩ := h
  refine ⟨P * Matrix.GeneralLinearGroup.map (algebraMap F L) Q, ?_⟩
  rw [map_mul, map_mul, map_inv, ← hP]
  group

theorem commute_of_isNormRep (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ)
    {δ : GL (Fin 2) L} {γ : GL (Fin 2) F} {P : GL (Fin 2) L}
    (hP : P⁻¹ * sigmaNormPow (Matrix.GeneralLinearGroup.map (σ : L →+* L)) (Module.finrank F L) δ * P
      = Matrix.GeneralLinearGroup.map (algebraMap F L) γ) :
    (P⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) P) *
        Matrix.GeneralLinearGroup.map (algebraMap F L) γ =
      Matrix.GeneralLinearGroup.map (algebraMap F L) γ *
        (P⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) P) := by
  set δ' := P⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) P with hδ'
  have hσ : ∀ a : L, (⇑(σ : L →+* L))^[Module.finrank F L] a = a :=
    fun a => iterate_finrank_apply_of_generator hgen a
  have hN : sigmaNormPow (Matrix.GeneralLinearGroup.map (σ : L →+* L)) (Module.finrank F L) δ' =
      Matrix.GeneralLinearGroup.map (algebraMap F L) γ := by
    rw [hδ', sigmaNormPow_sigmaConj_generalLinearGroup (n := Fin 2) hσ P δ, hP]
  have hmap := map_sigmaNormPow_generalLinearGroup (n := Fin 2) hσ δ'
  rw [hN, map_map_algebraMap] at hmap

  calc δ' * Matrix.GeneralLinearGroup.map (algebraMap F L) γ
      = δ' * (δ'⁻¹ * Matrix.GeneralLinearGroup.map (algebraMap F L) γ * δ') := by rw [← hmap]
    _ = Matrix.GeneralLinearGroup.map (algebraMap F L) γ * δ' := by group

theorem exists_eq_scalar_mul_unipotentGL2_of_commute {a : L} (ha : a ≠ 0) (g : GL (Fin 2) L)
    (h : ((g : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) * !![a, a; 0, a] =
      !![a, a; 0, a] * ((g : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L)) :
    ∃ (ζ : Lˣ) (b : L), g = Matrix.GeneralLinearGroup.scalar (Fin 2) ζ * AutomorphicForm.unipotentGL2 b := by
  set M : Matrix (Fin 2) (Fin 2) L := (g : Matrix (Fin 2) (Fin 2) L) with hM
  have h00 := congrFun (congrFun h 0) 0
  have h01 := congrFun (congrFun h 0) 1
  simp [Matrix.mul_apply, Fin.sum_univ_two] at h00 h01

  have h10 : M 1 0 = 0 := by
    have : a * M 1 0 = 0 := by linear_combination h00.symm
    exact (mul_eq_zero.mp this).resolve_left ha
  have hdiag : M 0 0 = M 1 1 := by
    have : a * (M 0 0 - M 1 1) = 0 := by linear_combination h01
    exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_left ha)
  have hp : M 0 0 ≠ 0 := by
    have hdet := (Matrix.isUnits_det_units g).ne_zero
    rw [Matrix.det_fin_two] at hdet
    change M 0 0 * M 1 1 - M 0 1 * M 1 0 ≠ 0 at hdet
    rw [h10, mul_zero, sub_zero, ← hdiag] at hdet
    exact left_ne_zero_of_mul hdet
  refine ⟨Units.mk0 (M 0 0) hp, M 0 1 / M 0 0, ?_⟩
  apply Units.ext
  rw [coe_scalar_mul_unipotentGL2]
  change M = _
  ext i j
  fin_cases i <;> fin_cases j
  · simp
  · simp [mul_div_cancel₀ _ hp]
  · simp [h10]
  · simp [hdiag]

theorem det_ratStd (n t : F) : Matrix.det !![n, n * t; 0, n] = n * n := by
  simp [Matrix.det_fin_two]

theorem forward (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ) (δ : GL (Fin 2) L)
    (γ : GL (Fin 2) F) (hγ : γ ∈ AutomorphicForm.unipotentCell F)
    (hclass : normClassMap hgen (SigmaConjClasses.mk σ δ) = ConjClasses.mk γ) :
    ∃ (ζ : Lˣ) (b : L), Algebra.trace F L b = 1 ∧
      SigmaConjClasses.mk σ δ =
        SigmaConjClasses.mk σ (Matrix.GeneralLinearGroup.scalar (Fin 2) ζ * AutomorphicForm.unipotentGL2 b) := by

  obtain ⟨a, ha, Q, hQ⟩ := exists_conj_eq_std_of_isUnipotentType γ hγ
  have ha' : a ≠ 0 := fun h => ha (by rw [h, mul_zero])
  set J : GL (Fin 2) F := Matrix.GeneralLinearGroup.mkOfDetNeZero !![a, a; 0, a] (by rwa [det_std])
    with hJ
  have hrep : IsNormRep σ J δ := by
    rw [hQ]
    exact isNormRep_conj (isNormRep_of_normClassMap_eq hgen hclass) Q
  obtain ⟨P, hP⟩ := hrep

  set δ' := P⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) P with hδ'
  have hcomm := commute_of_isNormRep hgen hP
  have hcommM : ((δ' : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) * !![algebraMap F L a, algebraMap F L a;
      0, algebraMap F L a] = !![algebraMap F L a, algebraMap F L a; 0, algebraMap F L a] *
        ((δ' : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) := by
    have hιJ : ((Matrix.GeneralLinearGroup.map (algebraMap F L) J : GL (Fin 2) L) :
        Matrix (Fin 2) (Fin 2) L) = !![algebraMap F L a, algebraMap F L a; 0, algebraMap F L a] := by
      ext i j
      rw [Matrix.GeneralLinearGroup.map_apply]
      fin_cases i <;> fin_cases j <;> simp [hJ, Matrix.GeneralLinearGroup.mkOfDetNeZero]
    have := congrArg (fun g : GL (Fin 2) L => (g : Matrix (Fin 2) (Fin 2) L)) hcomm
    simp only [Units.val_mul, hιJ] at this
    exact this

  have hιa : algebraMap F L a ≠ 0 := (_root_.map_ne_zero _).mpr ha'
  obtain ⟨ζ, b, hζb⟩ := exists_eq_scalar_mul_unipotentGL2_of_commute hιa δ' hcommM

  have hσ : ∀ x : L, (⇑(σ : L →+* L))^[Module.finrank F L] x = x :=
    fun x => iterate_finrank_apply_of_generator hgen x
  have hN : sigmaNormPow (Matrix.GeneralLinearGroup.map (σ : L →+* L)) (Module.finrank F L) δ' =
      Matrix.GeneralLinearGroup.map (algebraMap F L) J := by
    rw [hδ', sigmaNormPow_sigmaConj_generalLinearGroup (n := Fin 2) hσ P δ, hP]
  rw [hζb] at hN
  have hNM := congrArg (fun g : GL (Fin 2) L => (g : Matrix (Fin 2) (Fin 2) L)) hN
  beta_reduce at hNM
  rw [coe_sigmaNormPow_scalar_mul_unipotentGL2 hgen] at hNM
  have h00 := congrFun (congrFun hNM 0) 0
  have h01 := congrFun (congrFun hNM 0) 1
  rw [Matrix.GeneralLinearGroup.map_apply] at h00 h01
  simp [hJ, Matrix.GeneralLinearGroup.mkOfDetNeZero] at h00 h01

  have htr : Algebra.trace F L b = 1 := by
    rw [h00] at h01
    have h1 : algebraMap F L (Algebra.trace F L b) = 1 := by
      have := mul_left_cancel₀ hιa (h01.trans (mul_one _).symm)
      exact this
    have h2 : algebraMap F L (Algebra.trace F L b) = algebraMap F L 1 := by rw [h1, map_one]
    exact (algebraMap F L).injective h2
  refine ⟨ζ, b, htr, ?_⟩
  rw [SigmaConjClasses.mk_eq_mk_iff_exists_eq_inv_mul_mul_map, ← hζb]
  exact ⟨P, rfl⟩

theorem backward (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ) (δ : GL (Fin 2) L)
    (ζ : Lˣ) (b : L) (hb : Algebra.trace F L b ≠ 0)
    (hclass : SigmaConjClasses.mk σ δ =
      SigmaConjClasses.mk σ (Matrix.GeneralLinearGroup.scalar (Fin 2) ζ * AutomorphicForm.unipotentGL2 b)) :
    ∃ γ : GL (Fin 2) F, γ ∈ AutomorphicForm.unipotentCell F ∧
      normClassMap hgen (SigmaConjClasses.mk σ δ) = ConjClasses.mk γ := by
  set n : F := Algebra.norm F (ζ : L) with hn
  set t : F := Algebra.trace F L b with ht
  have hn0 : n ≠ 0 := Algebra.norm_ne_zero_iff.mpr ζ.ne_zero
  have hdet : Matrix.det !![n, n * t; 0, n] ≠ 0 := by
    rw [det_ratStd]; exact mul_ne_zero hn0 hn0
  set γ₀ : GL (Fin 2) F := Matrix.GeneralLinearGroup.mkOfDetNeZero !![n, n * t; 0, n] hdet with hγ₀
  refine ⟨γ₀, ?_, ?_⟩
  · change AutomorphicForm.IsUnipotentType ((γ₀ : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F)
    apply isUnipotentType_of_upper
    · simp [hγ₀, Matrix.GeneralLinearGroup.mkOfDetNeZero]
    · simp [hγ₀, Matrix.GeneralLinearGroup.mkOfDetNeZero]
    · simp [hγ₀, Matrix.GeneralLinearGroup.mkOfDetNeZero]
      exact ⟨hn0, hb⟩
  · rw [hclass]
    apply normClassMap_mk_eq_of_isNormRep
    refine ⟨1, ?_⟩
    rw [inv_one, one_mul, mul_one]
    apply Units.ext
    rw [coe_sigmaNormPow_scalar_mul_unipotentGL2 hgen]
    ext i j
    rw [Matrix.GeneralLinearGroup.map_apply]
    fin_cases i <;> fin_cases j <;> simp [hγ₀, Matrix.GeneralLinearGroup.mkOfDetNeZero, hn, ht]

theorem main (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ) (δ : GL (Fin 2) L) :
    (∃ γ : GL (Fin 2) F, γ ∈ AutomorphicForm.unipotentCell F ∧
        normClassMap hgen (SigmaConjClasses.mk σ δ) = ConjClasses.mk γ) ↔
      ∃ (ζ : Lˣ) (b : L), Algebra.trace F L b ≠ 0 ∧
        SigmaConjClasses.mk σ δ =
          SigmaConjClasses.mk σ
            (Matrix.GeneralLinearGroup.scalar (Fin 2) ζ * AutomorphicForm.unipotentGL2 b) := by
  constructor
  · rintro ⟨γ, hγ, hclass⟩
    obtain ⟨ζ, b, htr, h⟩ := forward hgen δ γ hγ hclass
    exact ⟨ζ, b, by rw [htr]; exact one_ne_zero, h⟩
  · rintro ⟨ζ, b, hb, hclass⟩
    exact backward hgen δ ζ b hb hclass

end Main

end R4UniCls

theorem solution
    {F L : Type*} [Field F] [Field L] [Algebra F L] [FiniteDimensional F L] [IsGalois F L]
    {σ : L ≃ₐ[F] L} (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ)
    (δ : Matrix.GeneralLinearGroup (Fin 2) L) :
    (∃ γ : Matrix.GeneralLinearGroup (Fin 2) F, γ ∈ AutomorphicForm.unipotentCell F ∧
        LT.TwistedNorm.normClassMap hgen (LT.TwistedNorm.SigmaConjClasses.mk σ δ) = ConjClasses.mk γ) ↔
      ∃ (ζ : Lˣ) (b : L), Algebra.trace F L b ≠ 0 ∧
        LT.TwistedNorm.SigmaConjClasses.mk σ δ =
          LT.TwistedNorm.SigmaConjClasses.mk σ
            (Matrix.GeneralLinearGroup.scalar (Fin 2) ζ * AutomorphicForm.unipotentGL2 b) :=
  R4UniCls.main hgen δ
