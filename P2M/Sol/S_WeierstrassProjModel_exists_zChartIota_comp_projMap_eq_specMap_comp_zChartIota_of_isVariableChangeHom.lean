import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Functor
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.PiTensorProduct
import Mathlib
import Definitions.Def_WeierstrassCurve_ProjModel
import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
import Definitions.Def_WeierstrassCurve_SectionAtOrigin
import Definitions.Def_WeierstrassCurve_PointChart
import Definitions.Def_WeierstrassCurve_DrinfeldTransportPin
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
namespace P2MW.S_WeierstrassProjModel_exists_zChartIota_comp_projMap_eq_specMap_comp_zChartIota_of_isVariableChangeHom

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory WeierstrassProjModel HomogeneousLocalization WeierstrassCurve.DrinfeldGlobal

attribute [local instance] MvPolynomial.gradedAlgebra

set_option maxHeartbeats 3200000
set_option synthInstance.maxHeartbeats 320000

namespace ChartVCAux

variable {T : Type u} [CommRing T]

noncomputable def zden (V : WeierstrassCurve.Projective T) : Submonoid.powers (coord V 2) :=
  ⟨coord V 2 ^ 1, (Submonoid.mem_powers_iff _ _).mpr ⟨1, rfl⟩⟩

theorem val_sc (V : WeierstrassCurve.Projective T) (b : T) :
    (fromZeroRingHom (projModelGradingCR V) (Submonoid.powers (coord V 2)) (algebraMap T ((projModelGradingCR V) 0) b)).val =
      algebraMap (ProjModelRingCR V) (Localization (Submonoid.powers (coord V 2))) (cls V (MvPolynomial.C b)) := rfl

theorem val_awaymk (V : WeierstrassCurve.Projective T) (x : ProjModelRingCR V) (hx : x ∈ projModelGradingCR V (1 • 1)) :
    (Away.mk (projModelGradingCR V) (coord_mem V 2) 1 x hx).val =
      IsLocalization.mk' (Localization (Submonoid.powers (coord V 2))) x (zden V) := by
  rw [Away.val_mk, Localization.mk_eq_mk']; rfl

theorem val_xOverZ (V : WeierstrassCurve.Projective T) :
    (xOverZ V).val = IsLocalization.mk' (Localization (Submonoid.powers (coord V 2))) (coord V 0) (zden V) :=
  val_awaymk V _ _

theorem val_yOverZ (V : WeierstrassCurve.Projective T) :
    (yOverZ V).val = IsLocalization.mk' (Localization (Submonoid.powers (coord V 2))) (coord V 1) (zden V) :=
  val_awaymk V _ _

theorem val_lin (V : WeierstrassCurve.Projective T) (c d : T) :
    (fromZeroRingHom (projModelGradingCR V) _ (algebraMap T ((projModelGradingCR V) 0) c) * xOverZ V +
      fromZeroRingHom (projModelGradingCR V) _ (algebraMap T ((projModelGradingCR V) 0) d)).val =
      IsLocalization.mk' (Localization (Submonoid.powers (coord V 2)))
        (cls V (MvPolynomial.C c * MvPolynomial.X 0 + MvPolynomial.C d * MvPolynomial.X 2)) (zden V) := by
  rw [HomogeneousLocalization.val_add, HomogeneousLocalization.val_mul, val_sc, val_sc, val_xOverZ]
  symm
  rw [eq_comm, IsLocalization.eq_mk'_iff_mul_eq, add_mul, mul_assoc, IsLocalization.mk'_spec]
  rw [← map_mul (algebraMap (ProjModelRingCR V) (Localization (Submonoid.powers (coord V 2)))),
    ← map_mul (algebraMap (ProjModelRingCR V) (Localization (Submonoid.powers (coord V 2)))),
    ← map_add (algebraMap (ProjModelRingCR V) (Localization (Submonoid.powers (coord V 2))))]
  congr 1
  show _ = Ideal.Quotient.mk _ _
  simp only [cls, coord, zden, map_add, map_mul, pow_one]

theorem val_lin3 (V : WeierstrassCurve.Projective T) (c d e : T) :
    (fromZeroRingHom (projModelGradingCR V) _ (algebraMap T ((projModelGradingCR V) 0) c) * yOverZ V +
      fromZeroRingHom (projModelGradingCR V) _ (algebraMap T ((projModelGradingCR V) 0) d) * xOverZ V +
      fromZeroRingHom (projModelGradingCR V) _ (algebraMap T ((projModelGradingCR V) 0) e)).val =
      IsLocalization.mk' (Localization (Submonoid.powers (coord V 2)))
        (cls V (MvPolynomial.C c * MvPolynomial.X 1 + MvPolynomial.C d * MvPolynomial.X 0 + MvPolynomial.C e * MvPolynomial.X 2))
        (zden V) := by
  rw [HomogeneousLocalization.val_add, HomogeneousLocalization.val_add, HomogeneousLocalization.val_mul,
    HomogeneousLocalization.val_mul, val_sc, val_sc, val_sc, val_xOverZ, val_yOverZ]
  symm
  rw [eq_comm, IsLocalization.eq_mk'_iff_mul_eq, add_mul, add_mul, mul_assoc, mul_assoc, IsLocalization.mk'_spec,
    IsLocalization.mk'_spec]
  rw [← map_mul (algebraMap (ProjModelRingCR V) (Localization (Submonoid.powers (coord V 2)))),
    ← map_mul (algebraMap (ProjModelRingCR V) (Localization (Submonoid.powers (coord V 2)))),
    ← map_mul (algebraMap (ProjModelRingCR V) (Localization (Submonoid.powers (coord V 2)))),
    ← map_add (algebraMap (ProjModelRingCR V) (Localization (Submonoid.powers (coord V 2)))),
    ← map_add (algebraMap (ProjModelRingCR V) (Localization (Submonoid.powers (coord V 2))))]
  congr 1
  show _ = Ideal.Quotient.mk _ _
  simp only [cls, coord, zden, map_add, map_mul, pow_one]

end ChartVCAux

open ChartVCAux in
theorem solution
    {T : Type u} [CommRing T] (W : WeierstrassCurve.Projective T) (C : WeierstrassCurve.VariableChange T)
    (φ : projModelGradingCR W →+*ᵍ projModelGradingCR (C • W))
    (hφ : HomogeneousIdeal.irrelevant (projModelGradingCR (C • W)) ≤
      (HomogeneousIdeal.irrelevant (projModelGradingCR W)).map φ)
    (hvc : IsVariableChangeHom W C φ) :
    ∃ a : ZChartRing W →+* ZChartRing (C • W),
      zChartι (C • W) ≫ Proj.map φ hφ = Spec.map (CommRingCat.ofHom a) ≫ zChartι W ∧
      (∀ b : T, a (fromZeroRingHom (projModelGradingCR W) _ (algebraMap T ((projModelGradingCR W) 0) b)) =
        fromZeroRingHom (projModelGradingCR (C • W)) _ (algebraMap T ((projModelGradingCR (C • W)) 0) b)) ∧
      a (xOverZ W) =
        fromZeroRingHom (projModelGradingCR (C • W)) _ (algebraMap T ((projModelGradingCR (C • W)) 0) ((C.u : T) ^ 2)) *
          xOverZ (C • W) +
        fromZeroRingHom (projModelGradingCR (C • W)) _ (algebraMap T ((projModelGradingCR (C • W)) 0) C.r) ∧
      a (yOverZ W) =
        fromZeroRingHom (projModelGradingCR (C • W)) _ (algebraMap T ((projModelGradingCR (C • W)) 0) ((C.u : T) ^ 3)) *
          yOverZ (C • W) +
        fromZeroRingHom (projModelGradingCR (C • W)) _
            (algebraMap T ((projModelGradingCR (C • W)) 0) ((C.u : T) ^ 2 * C.s)) * xOverZ (C • W) +
        fromZeroRingHom (projModelGradingCR (C • W)) _ (algebraMap T ((projModelGradingCR (C • W)) 0) C.t) := by
  obtain ⟨hC, hX, hY, hZ⟩ := hvc
  have key : ∀ (s : ProjModelRingCR (C • W)) (hs : s ∈ projModelGradingCR (C • W) 1)
      (e : φ (coord W 2) = s),
      ∃ a : ZChartRing W →+* Away (projModelGradingCR (C • W)) s,
        Proj.awayι (projModelGradingCR (C • W)) s hs one_pos ≫ Proj.map φ hφ =
          Spec.map (CommRingCat.ofHom a) ≫ zChartι W ∧
        (∀ b : T, a (fromZeroRingHom (projModelGradingCR W) _ (algebraMap T ((projModelGradingCR W) 0) b)) =
          fromZeroRingHom (projModelGradingCR (C • W)) _ (algebraMap T ((projModelGradingCR (C • W)) 0) b)) ∧
        a (xOverZ W) = Away.mk (projModelGradingCR (C • W)) hs 1 (φ (coord W 0))
          (by simpa using φ.map_mem (coord_mem W 0)) ∧
        a (yOverZ W) = Away.mk (projModelGradingCR (C • W)) hs 1 (φ (coord W 1))
          (by simpa using φ.map_mem (coord_mem W 1)) := by
    intro s hs e
    subst e
    refine ⟨Away.map φ (coord W 2), ?_, ?_, ?_, ?_⟩
    · exact Proj.awayι_comp_map φ hφ one_pos (coord W 2) (coord_mem W 2)
    · intro b
      apply HomogeneousLocalization.val_injective
      show (HomogeneousLocalization.map φ _ (HomogeneousLocalization.mk _)).val = (HomogeneousLocalization.mk _).val
      rw [HomogeneousLocalization.map_mk, HomogeneousLocalization.val_mk, HomogeneousLocalization.val_mk,
        Localization.mk_eq_mk', IsLocalization.mk'_eq_iff_eq']
      congr 1
      show φ (cls W (MvPolynomial.C b)) * ((1 : (projModelGradingCR (C • W)) 0) : ProjModelRingCR (C • W)) =
        cls (C • W) (MvPolynomial.C b) * φ ((1 : (projModelGradingCR W) 0) : ProjModelRingCR W)
      rw [hC b]
      simp
    · show Away.map φ (coord W 2) (Away.mk _ (coord_mem W 2) 1 (coord W 0) _) = _
      rw [Away.map_mk]
    · show Away.map φ (coord W 2) (Away.mk _ (coord_mem W 2) 1 (coord W 1) _) = _
      rw [Away.map_mk]
  obtain ⟨a, ha, hsc, hax, hay⟩ := key (coord (C • W) 2) (coord_mem (C • W) 2) hZ
  refine ⟨a, ha, hsc, ?_, ?_⟩
  · rw [hax]
    apply HomogeneousLocalization.val_injective
    rw [val_awaymk, val_lin, ← hX]
  · rw [hay]
    apply HomogeneousLocalization.val_injective
    rw [val_awaymk, val_lin3, ← hY]
