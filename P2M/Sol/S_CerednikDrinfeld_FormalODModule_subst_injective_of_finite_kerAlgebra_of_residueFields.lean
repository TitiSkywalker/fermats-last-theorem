module
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Projective
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Quotient
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Time.DateTime.Timestamp
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalODModule_subst_injective_of_finite_kerAlgebra_of_residueFields

set_option autoImplicit false

universe u

open MvPowerSeries CerednikDrinfeld CerednikDrinfeld.SpecialFormal

namespace H2Aux

theorem finite_kerAlgebra_map {B C : Type u} [CommRing B] [CommRing C] (φ : Series B)
    (hφ : Module.Finite B (FormalODModule.KerAlgebra φ)) (g : B →+* C) (hg : Function.Surjective g) :
    Module.Finite C (FormalODModule.KerAlgebra (φ.map g)) := by
  classical
  let I : Ideal (MvPowerSeries (Fin 2) B) := Ideal.span (Set.range φ)
  let J : Ideal (MvPowerSeries (Fin 2) C) := Ideal.span (Set.range (φ.map g))

  have hIJ : ∀ a ∈ I, (Ideal.Quotient.mk J).comp (MvPowerSeries.map g) a = 0 := by
    intro a ha
    rw [RingHom.comp_apply, Ideal.Quotient.eq_zero_iff_mem]
    refine Submodule.span_induction (p := fun a _ => (MvPowerSeries.map g) a ∈ J) ?_ ?_ ?_ ?_ ha
    · rintro x ⟨i, rfl⟩
      exact Ideal.subset_span ⟨i, rfl⟩
    · simp
    · intro x y _ _ hx hy; simpa using J.add_mem hx hy
    · intro r x _ hx; simpa using J.mul_mem_left ((MvPowerSeries.map g) r) hx
  let Ψ : FormalODModule.KerAlgebra φ →+* FormalODModule.KerAlgebra (φ.map g) :=
    Ideal.Quotient.lift I ((Ideal.Quotient.mk J).comp (MvPowerSeries.map g)) hIJ
  have hmapsurj : Function.Surjective (MvPowerSeries.map (σ := Fin 2) g) := by
    intro F
    refine ⟨fun e => Function.surjInv hg (F e), ?_⟩
    ext e
    rw [MvPowerSeries.coeff_map]
    exact Function.surjInv_eq hg _
  have hΨsurj : Function.Surjective Ψ := by
    intro y
    obtain ⟨Fy, rfl⟩ := Ideal.Quotient.mk_surjective y
    obtain ⟨Fx, rfl⟩ := hmapsurj Fy
    exact ⟨Ideal.Quotient.mk I Fx, rfl⟩

  letI algBC : Algebra B C := g.toAlgebra
  have hΨalg : ∀ b : B, Ψ (algebraMap B (FormalODModule.KerAlgebra φ) b) =
      algebraMap B (FormalODModule.KerAlgebra (φ.map g)) b := by
    intro b
    change Ideal.Quotient.mk J (MvPowerSeries.map g (algebraMap B (MvPowerSeries (Fin 2) B) b)) =
      Ideal.Quotient.mk J (algebraMap B (MvPowerSeries (Fin 2) C) b)
    rw [MvPowerSeries.algebraMap_apply, MvPowerSeries.algebraMap_apply, MvPowerSeries.map_C]
    rfl
  let ΨB : FormalODModule.KerAlgebra φ →ₐ[B] FormalODModule.KerAlgebra (φ.map g) :=
    { toRingHom := Ψ, commutes' := hΨalg }
  haveI : Module.Finite B (FormalODModule.KerAlgebra (φ.map g)) :=
    Module.Finite.of_surjective ΨB.toLinearMap hΨsurj
  exact Module.Finite.of_restrictScalars_finite B C (FormalODModule.KerAlgebra (φ.map g))

theorem eq_zero_of_subst_eq_zero_local {L : Type u} [CommRing L] [IsNoetherianRing L] [IsLocalRing L]
    (φ : Series L) (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0)
    (hinj : ∀ f' : MvPowerSeries (Fin 2) (IsLocalRing.ResidueField L),
      MvPowerSeries.subst (φ.map (IsLocalRing.residue L)) f' = 0 → f' = 0)
    (d : MvPowerSeries (Fin 2) L) (hd : MvPowerSeries.subst φ d = 0) : d = 0 := by
  classical
  have hφs : MvPowerSeries.HasSubst φ := MvPowerSeries.hasSubst_of_constantCoeff_zero hφ0
  have hφks : MvPowerSeries.HasSubst (φ.map (IsLocalRing.residue L)) :=
    MvPowerSeries.hasSubst_of_constantCoeff_zero fun i => by
      show MvPowerSeries.constantCoeff (MvPowerSeries.map (IsLocalRing.residue L) (φ i)) = 0
      rw [← MvPowerSeries.coeff_zero_eq_constantCoeff_apply, MvPowerSeries.coeff_map,
        MvPowerSeries.coeff_zero_eq_constantCoeff_apply, hφ0, map_zero]
  set 𝔪 : Ideal L := IsLocalRing.maximalIdeal L with h𝔪

  have step : ∀ n : ℕ, ∀ e, MvPowerSeries.coeff e d ∈ 𝔪 ^ n := by
    intro n
    induction n with
    | zero => intro e; simp
    | succ n ih =>

      let M : Submodule L L := 𝔪 ^ n
      let N' : Submodule L M := Submodule.comap M.subtype (𝔪 ^ (n + 1))
      let V := M ⧸ N'
      let π : M →ₗ[L] V := N'.mkQ
      have hmemN : ∀ (a : L) (m : M), a ∈ 𝔪 → a • m ∈ N' := by
        intro a m ha
        show (a • m : M).1 ∈ 𝔪 ^ (n + 1)
        rw [pow_succ']
        exact Ideal.mul_mem_mul ha m.2
      have hV : Module.IsTorsionBySet L V (↑(IsLocalRing.maximalIdeal L) : Set L) := by
        rintro x ⟨a, ha⟩
        obtain ⟨m, rfl⟩ := N'.mkQ_surjective x
        show a • N'.mkQ m = 0
        rw [← map_smul, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
        exact hmemN a m (by rw [h𝔪]; exact ha)
      letI modk : Module (IsLocalRing.ResidueField L) V := hV.module

      have hfun : ∀ (lam : Module.Dual (IsLocalRing.ResidueField L) V) (e : Fin 2 →₀ ℕ),
          lam (π ⟨MvPowerSeries.coeff e d, ih e⟩) = 0 := by
        intro lam
        let dl : MvPowerSeries (Fin 2) (IsLocalRing.ResidueField L) := fun e => lam (π ⟨MvPowerSeries.coeff e d, ih e⟩)
        have hdl : ∀ e, MvPowerSeries.coeff e dl = lam (π ⟨MvPowerSeries.coeff e d, ih e⟩) := fun e => rfl
        suffices hz : MvPowerSeries.subst (φ.map (IsLocalRing.residue L)) dl = 0 by
          intro e; rw [← hdl, hinj dl hz, MvPowerSeries.coeff_zero]
        ext e
        rw [MvPowerSeries.coeff_zero, MvPowerSeries.coeff_subst hφks]

        let fam : (Fin 2 →₀ ℕ) → M := fun e' =>
          MvPowerSeries.coeff e (e'.prod fun s m => φ s ^ m) • (⟨MvPowerSeries.coeff e' d, ih e'⟩ : M)
        have hprodmap : ∀ e' : Fin 2 →₀ ℕ,
            MvPowerSeries.coeff e (e'.prod fun s m => (φ.map (IsLocalRing.residue L)) s ^ m) =
              IsLocalRing.residue L (MvPowerSeries.coeff e (e'.prod fun s m => φ s ^ m)) := by
          intro e'
          rw [← MvPowerSeries.coeff_map]
          congr 1
          simp only [Finsupp.prod, map_prod, map_pow]
          rfl
        have hterm : ∀ e', MvPowerSeries.coeff e' dl • MvPowerSeries.coeff e (e'.prod fun s m => (φ.map (IsLocalRing.residue L)) s ^ m)
            = lam (π (fam e')) := by
          intro e'
          rw [hdl, hprodmap, smul_eq_mul, mul_comm, ← smul_eq_mul, ← map_smul]
          rfl
        simp_rw [hterm]

        have hfamval : ∀ e', (fam e').1 =
            MvPowerSeries.coeff e' d • MvPowerSeries.coeff e (e'.prod fun s m => φ s ^ m) := by
          intro e'
          show MvPowerSeries.coeff e (e'.prod fun s m => φ s ^ m) * MvPowerSeries.coeff e' d = _
          rw [smul_eq_mul, mul_comm]
        have hfam : (Function.support fam).Finite := by
          refine (MvPowerSeries.coeff_subst_finite hφs d e).subset fun e' he' => ?_
          rw [Function.mem_support] at he' ⊢
          intro h0; apply he'
          apply Subtype.ext; rw [hfamval, h0]; rfl
        have hexch : lam (π (∑ᶠ e', fam e')) = ∑ᶠ e', lam (π (fam e')) :=
          AddMonoidHom.map_finsum (lam.toAddMonoidHom.comp π.toAddMonoidHom) hfam
        rw [← hexch]
        have hsum : (∑ᶠ e', fam e') = 0 := by
          apply Subtype.ext
          have h1 : ((∑ᶠ e', fam e') : M).1 = ∑ᶠ e', (fam e').1 :=
            AddMonoidHom.map_finsum M.subtype.toAddMonoidHom hfam
          have h2 : ∑ᶠ e', (fam e').1 = MvPowerSeries.coeff e (MvPowerSeries.subst φ d) := by
            rw [MvPowerSeries.coeff_subst hφs]; exact finsum_congr hfamval
          rw [h1, h2, hd, MvPowerSeries.coeff_zero]; rfl
        rw [hsum, map_zero, map_zero]
      intro e
      have hzero : π ⟨MvPowerSeries.coeff e d, ih e⟩ = 0 :=
        (Module.forall_dual_apply_eq_zero_iff (IsLocalRing.ResidueField L) _).mp (fun lam => hfun lam e)
      have : (⟨MvPowerSeries.coeff e d, ih e⟩ : M) ∈ N' := by
        rwa [← Submodule.Quotient.mk_eq_zero, ← Submodule.mkQ_apply]
      exact this
  ext e
  rw [MvPowerSeries.coeff_zero]
  have hmem : MvPowerSeries.coeff e d ∈ ⨅ n : ℕ, 𝔪 ^ n := Submodule.mem_iInf _ |>.mpr fun n => step n e
  rwa [Ideal.iInf_pow_eq_bot_of_isLocalRing 𝔪 (by rw [h𝔪]; exact Ideal.IsPrime.ne_top inferInstance),
    Submodule.mem_bot] at hmem

end H2Aux

theorem solution
    {B : Type u} [CommRing B] [IsNoetherianRing B] (φ : Series B)
    (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0)
    (hφ : Module.Finite B (FormalODModule.KerAlgebra φ))
    (hres : ∀ (κ : Type u) [Field κ] (g : B →+* κ), Function.Surjective g →
      Module.Finite κ (FormalODModule.KerAlgebra (φ.map g)) →
      ∀ f' g' : MvPowerSeries (Fin 2) κ,
        MvPowerSeries.subst (φ.map g) f' = MvPowerSeries.subst (φ.map g) g' → f' = g')
    (f g : MvPowerSeries (Fin 2) B) (h : MvPowerSeries.subst φ f = MvPowerSeries.subst φ g) : f = g := by
  classical
  have hφs : MvPowerSeries.HasSubst φ := MvPowerSeries.hasSubst_of_constantCoeff_zero hφ0

  suffices key : ∀ d : MvPowerSeries (Fin 2) B, MvPowerSeries.subst φ d = 0 → d = 0 by
    have := key (f - g) (by rw [MvPowerSeries.subst_sub hφs, h, sub_self])
    exact sub_eq_zero.mp this
  intro d hd
  ext e
  rw [MvPowerSeries.coeff_zero]
  refine eq_zero_of_localization _ fun 𝔪 h𝔪 => ?_

  let L := Localization.AtPrime 𝔪
  let ι : B →+* L := algebraMap B L
  have hdL : MvPowerSeries.subst (φ.map ι) (MvPowerSeries.map ι d) = 0 := by
    have := congrArg (MvPowerSeries.map ι) hd
    rwa [MvPowerSeries.map_subst hφs, map_zero] at this
  have hφL0 : ∀ i, MvPowerSeries.constantCoeff ((φ.map ι) i) = 0 := fun i => by
    show MvPowerSeries.constantCoeff (MvPowerSeries.map ι (φ i)) = 0
    rw [← MvPowerSeries.coeff_zero_eq_constantCoeff_apply, MvPowerSeries.coeff_map,
      MvPowerSeries.coeff_zero_eq_constantCoeff_apply, hφ0, map_zero]

  have hsurj : Function.Surjective ((IsLocalRing.residue L).comp ι) := by
    haveI := h𝔪
    intro y
    obtain ⟨xbar, hx⟩ := (IsLocalization.AtPrime.equivQuotMaximalIdeal 𝔪 L).surjective y
    obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective xbar
    exact ⟨x, by rw [← hx, IsLocalization.AtPrime.equivQuotMaximalIdeal_apply_mk]; rfl⟩
  have hinj : ∀ f' : MvPowerSeries (Fin 2) (IsLocalRing.ResidueField L),
      MvPowerSeries.subst ((φ.map ι).map (IsLocalRing.residue L)) f' = 0 → f' = 0 := by
    intro f' hf'
    have hmm : (φ.map ι).map (IsLocalRing.residue L) = φ.map ((IsLocalRing.residue L).comp ι) := by
      funext i; show MvPowerSeries.map _ (MvPowerSeries.map _ (φ i)) = MvPowerSeries.map _ (φ i)
      rw [MvPowerSeries.map_map]
    rw [hmm] at hf'
    have hφκ : MvPowerSeries.HasSubst (φ.map ((IsLocalRing.residue L).comp ι)) :=
      MvPowerSeries.hasSubst_of_constantCoeff_zero fun i => by
        show MvPowerSeries.constantCoeff (MvPowerSeries.map ((IsLocalRing.residue L).comp ι) (φ i)) = 0
        rw [← MvPowerSeries.coeff_zero_eq_constantCoeff_apply, MvPowerSeries.coeff_map,
          MvPowerSeries.coeff_zero_eq_constantCoeff_apply, hφ0, map_zero]
    refine hres _ ((IsLocalRing.residue L).comp ι) hsurj
      (H2Aux.finite_kerAlgebra_map φ hφ _ hsurj) f' 0 ?_
    rw [hf', ← MvPowerSeries.coe_substAlgHom hφκ, map_zero]
  have := H2Aux.eq_zero_of_subst_eq_zero_local (φ.map ι) hφL0 hinj (MvPowerSeries.map ι d) hdL
  have := congrArg (MvPowerSeries.coeff e) this
  rwa [MvPowerSeries.coeff_map, MvPowerSeries.coeff_zero] at this
