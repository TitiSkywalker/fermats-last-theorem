import Definitions.Def_AutomorphicForm_GL2ConjugacyCells
import Definitions.Def_AutomorphicForm_AdelicKernel
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.ModelTheory.Basic
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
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
namespace P2MW.S_AutomorphicForm_adelicKernel_eq_four_parts_of_localFiniteness

set_option autoImplicit false

open Matrix Polynomial AutomorphicForm

open scoped NumberField

noncomputable section

namespace M4aP3B
namespace Rows

variable {K : Type*} [Field K]

theorem charpoly_smul_one (c : K) :
    (c • (1 : Matrix (Fin 2) (Fin 2) K)).charpoly = (X - C c) ^ 2 := by
  rw [Matrix.charpoly_fin_two]
  simp only [Matrix.trace_smul, Matrix.trace_one, Matrix.det_smul, Matrix.det_one,
    Fintype.card_fin, smul_eq_mul, mul_one, Nat.cast_ofNat, map_mul, map_pow, map_ofNat]
  ring

theorem isRoot_iff_of_sq {p : K[X]} {a : K} (h : p = (X - C a) ^ 2) (x : K) :
    p.IsRoot x ↔ x = a := by
  subst h
  simp only [IsRoot, eval_pow, eval_sub, eval_X, eval_C, sq_eq_zero_iff, sub_eq_zero]

theorem isRoot_iff_of_pair {p : K[X]} {a b : K} (h : p = (X - C a) * (X - C b)) (x : K) :
    p.IsRoot x ↔ x = a ∨ x = b := by
  subst h
  simp only [IsRoot, eval_mul, eval_sub, eval_X, eval_C, mul_eq_zero, sub_eq_zero]

theorem classification_charpoly (M : Matrix (Fin 2) (Fin 2) K) :
    IsCentralType M ∨ IsEllipticType M ∨ IsHyperbolicType M ∨ IsUnipotentType M := by
  by_cases hroot : ∀ a : K, ¬M.charpoly.IsRoot a
  · exact Or.inr (Or.inl hroot)
  · push Not at hroot
    obtain ⟨a, ha⟩ := hroot
    obtain ⟨q, hq⟩ := dvd_iff_isRoot.mpr ha
    have hmonic : M.charpoly.Monic := Matrix.charpoly_monic M
    have hdeg : M.charpoly.natDegree = 2 := by
      rw [Matrix.charpoly_natDegree_eq_dim, Fintype.card_fin]
    have hXa : (X - C a).Monic := monic_X_sub_C a
    have hqmonic : q.Monic := by
      have hm := hmonic
      rw [hq] at hm
      exact hXa.of_mul_monic_left hm
    have hqdeg : q.natDegree = 1 := by
      have h2 : ((X - C a) * q).natDegree = 2 := by rw [← hq]; exact hdeg
      rw [hXa.natDegree_mul hqmonic, natDegree_X_sub_C] at h2
      omega
    obtain ⟨b, hqb⟩ : ∃ b : K, q = X - C b :=
      ⟨-(q.coeff 0), by rw [map_neg, sub_neg_eq_add]; exact hqmonic.eq_X_add_C hqdeg⟩
    have hfact : M.charpoly = (X - C a) * (X - C b) := by rw [hq, hqb]
    by_cases hab : a = b
    · rw [← hab] at hfact
      have hsq : M.charpoly = (X - C a) ^ 2 := by rw [hfact, sq]
      by_cases hc : IsCentralType M
      · exact Or.inl hc
      · exact Or.inr (Or.inr (Or.inr ⟨hc, a, hsq⟩))
    · exact Or.inr (Or.inr (Or.inl ⟨a, b, hab, hfact⟩))

theorem not_isUnipotentType_of_isCentralType {M : Matrix (Fin 2) (Fin 2) K}
    (h : IsCentralType M) : ¬IsUnipotentType M := fun hu => hu.1 h

theorem not_isHyperbolicType_of_isCentralType {M : Matrix (Fin 2) (Fin 2) K}
    (h : IsCentralType M) : ¬IsHyperbolicType M := by
  rintro ⟨a, b, hab, hfact⟩
  obtain ⟨c, hc⟩ := h
  have hsq : M.charpoly = (X - C c) ^ 2 := by rw [hc]; exact charpoly_smul_one c
  have ha : a = c := (isRoot_iff_of_sq hsq a).mp ((isRoot_iff_of_pair hfact a).mpr (Or.inl rfl))
  have hb : b = c := (isRoot_iff_of_sq hsq b).mp ((isRoot_iff_of_pair hfact b).mpr (Or.inr rfl))
  exact hab (ha.trans hb.symm)

theorem not_isEllipticType_of_isCentralType {M : Matrix (Fin 2) (Fin 2) K}
    (h : IsCentralType M) : ¬IsEllipticType M := by
  intro he
  obtain ⟨c, hc⟩ := h
  have hsq : M.charpoly = (X - C c) ^ 2 := by rw [hc]; exact charpoly_smul_one c
  exact he c ((isRoot_iff_of_sq hsq c).mpr rfl)

theorem not_isHyperbolicType_of_isUnipotentType {M : Matrix (Fin 2) (Fin 2) K}
    (h : IsUnipotentType M) : ¬IsHyperbolicType M := by
  rintro ⟨a, b, hab, hfact⟩
  obtain ⟨-, c, hsq⟩ := h
  have ha : a = c := (isRoot_iff_of_sq hsq a).mp ((isRoot_iff_of_pair hfact a).mpr (Or.inl rfl))
  have hb : b = c := (isRoot_iff_of_sq hsq b).mp ((isRoot_iff_of_pair hfact b).mpr (Or.inr rfl))
  exact hab (ha.trans hb.symm)

theorem not_isEllipticType_of_isUnipotentType {M : Matrix (Fin 2) (Fin 2) K}
    (h : IsUnipotentType M) : ¬IsEllipticType M := by
  intro he
  obtain ⟨-, a, hsq⟩ := h
  exact he a ((isRoot_iff_of_sq hsq a).mpr rfl)

theorem not_isEllipticType_of_isHyperbolicType {M : Matrix (Fin 2) (Fin 2) K}
    (h : IsHyperbolicType M) : ¬IsEllipticType M := by
  intro he
  obtain ⟨a, b, -, hfact⟩ := h
  exact he a ((isRoot_iff_of_pair hfact a).mpr (Or.inl rfl))

theorem union_cells_eq_univ :
    centralCell K ∪ (ellipticCell K ∪ (hyperbolicCell K ∪ unipotentCell K)) = Set.univ := by
  ext γ
  simp only [Set.mem_union, Set.mem_univ, iff_true, centralCell, ellipticCell,
    hyperbolicCell, unipotentCell, Set.mem_setOf_eq]
  exact classification_charpoly _

theorem disjoint_central_rest :
    Disjoint (centralCell K) (ellipticCell K ∪ (hyperbolicCell K ∪ unipotentCell K)) := by
  rw [Set.disjoint_left]
  rintro γ hc (he | hh | hu)
  · exact not_isEllipticType_of_isCentralType hc he
  · exact not_isHyperbolicType_of_isCentralType hc hh
  · exact not_isUnipotentType_of_isCentralType hc hu

theorem disjoint_elliptic_rest :
    Disjoint (ellipticCell K) (hyperbolicCell K ∪ unipotentCell K) := by
  rw [Set.disjoint_left]
  rintro γ he (hh | hu)
  · exact not_isEllipticType_of_isHyperbolicType hh he
  · exact not_isEllipticType_of_isUnipotentType hu he

theorem disjoint_hyperbolic_unipotent :
    Disjoint (hyperbolicCell K) (unipotentCell K) := by
  rw [Set.disjoint_left]
  exact fun γ hh hu => not_isHyperbolicType_of_isUnipotentType hu hh

section Split

variable (F : Type) [Field F] [NumberField F] {M : Type*} [AddCommMonoid M]

theorem adelicKernel_eq_four_parts_impl
    (h : AdelicKernelLocalFiniteness F)
    {f : AdelicGL2 (𝓞 F) F → M} {C : Set (AdelicGL2 (𝓞 F) F)}
    (hC : IsCompact C) (hsupp : Function.support f ⊆ C)
    (x y : AdelicGL2 (𝓞 F) F) :
    adelicKernel F f x y
      = adelicKernelCentralPart F f x y + adelicKernelEllipticPart F f x y
        + adelicKernelHyperbolicPart F f x y + adelicKernelUnipotentPart F f x y := by
  have hfin : (Function.support fun γ : GL (Fin 2) F =>
      f (x⁻¹ * globalPoints (𝓞 F) F γ * y)).Finite := by
    apply Set.Finite.subset (h C hC x y)
    intro γ hγ
    exact hsupp hγ
  unfold adelicKernel adelicKernelCentralPart adelicKernelEllipticPart
    adelicKernelHyperbolicPart adelicKernelUnipotentPart
  rw [← finsum_mem_univ, ← union_cells_eq_univ (K := F),
    finsum_mem_union' (disjoint_central_rest (K := F)) (hfin.inter_of_right _)
      (hfin.inter_of_right _),
    finsum_mem_union' (disjoint_elliptic_rest (K := F)) (hfin.inter_of_right _)
      (hfin.inter_of_right _),
    finsum_mem_union' (disjoint_hyperbolic_unipotent (K := F)) (hfin.inter_of_right _)
      (hfin.inter_of_right _)]
  abel

end Split

end M4aP3B.Rows

set_option autoImplicit false
open Matrix
open scoped NumberField

theorem solution
    (F : Type) [Field F] [NumberField F] {M : Type*} [AddCommMonoid M]
    (h : AutomorphicForm.AdelicKernelLocalFiniteness F)
    {f : AutomorphicForm.AdelicGL2 (𝓞 F) F → M}
    {C : Set (AutomorphicForm.AdelicGL2 (𝓞 F) F)}
    (hC : IsCompact C) (hsupp : Function.support f ⊆ C)
    (x y : AutomorphicForm.AdelicGL2 (𝓞 F) F) :
    AutomorphicForm.adelicKernel F f x y
      = AutomorphicForm.adelicKernelCentralPart F f x y
        + AutomorphicForm.adelicKernelEllipticPart F f x y
        + AutomorphicForm.adelicKernelHyperbolicPart F f x y
        + AutomorphicForm.adelicKernelUnipotentPart F f x y := by
  exact M4aP3B.Rows.adelicKernel_eq_four_parts_impl F h hC hsupp x y
