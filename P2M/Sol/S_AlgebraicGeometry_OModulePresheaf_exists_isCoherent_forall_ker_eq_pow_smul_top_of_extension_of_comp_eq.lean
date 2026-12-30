module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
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
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Nucleus
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_AlgebraicGeometry_OModulePresheafHom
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
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_exists_isCoherent_forall_ker_eq_pow_smul_top_of_extension_of_comp_eq

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u

theorem solution
    {A : Type u} [CommRing A] [IsNoetherianRing A] (I : Ideal A) [IsAdicComplete I A]
    {P : Scheme.{u}} (q : P ⟶ Spec (CommRingCat.of A)) [IsProper q]
    (F : ℕ → OModulePresheaf q) (hFc : ∀ k, (F k).IsCoherent) (hFq : ∀ k, (F k).IsQuasicoherent)
    (φ : ∀ k, OModulePresheaf.AffHom (F (k + 1)) (F k))
    (hφs : ∀ (k : ℕ) (U : P.affineOpens), Function.Surjective ((φ k).app U))
    (hφk : ∀ (k : ℕ) (U : P.affineOpens),
      LinearMap.ker ((φ k).app U) = I ^ (k + 1) • (⊤ : Submodule A ((F (k + 1)).obj U.1)))
    (E : ℕ → OModulePresheaf q) (hEc : ∀ k, (E k).IsCoherent) (hEq : ∀ k, (E k).IsQuasicoherent)
    (τ : ∀ k, OModulePresheaf.AffHom (E (k + 1)) (E k))
    (hτs : ∀ (k : ℕ) (U : P.affineOpens), Function.Surjective ((τ k).app U))
    (hτk : ∀ (k : ℕ) (U : P.affineOpens),
      LinearMap.ker ((τ k).app U) = I ^ (k + 1) • (⊤ : Submodule A ((E (k + 1)).obj U.1)))
    (ε : ∀ k, OModulePresheaf.AffHom (F k) (E k))
    (hεs : ∀ (k : ℕ) (U : P.affineOpens), Function.Surjective ((ε k).app U))
    (hεc : ∀ (k : ℕ) (U : P.affineOpens),
      (τ k).app U ∘ₗ (ε (k + 1)).app U = (ε k).app U ∘ₗ (φ k).app U)
    (GE : OModulePresheaf q) (hGEc : GE.IsCoherent) (hGEq : GE.IsQuasicoherent)
    (ψE : ∀ k, OModulePresheaf.AffHom GE (E k))
    (hψEs : ∀ (k : ℕ) (U : P.affineOpens), Function.Surjective ((ψE k).app U))
    (hψEk : ∀ (k : ℕ) (U : P.affineOpens),
      LinearMap.ker ((ψE k).app U) = I ^ (k + 1) • (⊤ : Submodule A (GE.obj U.1)))
    (hψEc : ∀ (k : ℕ) (U : P.affineOpens), (τ k).app U ∘ₗ (ψE (k + 1)).app U = (ψE k).app U)
    (GK : OModulePresheaf q) (hGKc : GK.IsCoherent) (hGKq : GK.IsQuasicoherent)
    (lam : ∀ k, OModulePresheaf.AffHom GK (F k))
    (hlamc : ∀ (k : ℕ) (U : P.affineOpens), (φ k).app U ∘ₗ (lam (k + 1)).app U = (lam k).app U)
    (hlamr : ∀ (k : ℕ) (U : P.affineOpens),
      LinearMap.range ((lam k).app U) = LinearMap.ker ((ε k).app U))
    (hlami : ∀ U : P.affineOpens, ∃ c : ℕ, ∀ k : ℕ,
      LinearMap.ker ((lam (k + c)).app U) ≤ I ^ (k + 1) • (⊤ : Submodule A (GK.obj U.1)))
    (G : OModulePresheaf q) (hGc : G.IsCoherent) (hGq : G.IsQuasicoherent)
    (α : OModulePresheaf.AffHom GK G) (β : OModulePresheaf.AffHom G GE)
    (hαβ : ∀ U : P.affineOpens, LinearMap.range (α.app U) = LinearMap.ker (β.app U))
    (hβs : ∀ U : P.affineOpens, Function.Surjective (β.app U))
    (ψ : ∀ k, OModulePresheaf.AffHom G (F k))
    (hψc : ∀ (k : ℕ) (U : P.affineOpens), (φ k).app U ∘ₗ (ψ (k + 1)).app U = (ψ k).app U)
    (hψα : ∀ (k : ℕ) (U : P.affineOpens), (ψ k).app U ∘ₗ α.app U = (lam k).app U)
    (hψβ : ∀ (k : ℕ) (U : P.affineOpens), (ε k).app U ∘ₗ (ψ k).app U = (ψE k).app U ∘ₗ β.app U) :
    ∃ (G : OModulePresheaf q) (ψ : ∀ k, OModulePresheaf.AffHom G (F k)),
      G.IsCoherent ∧ G.IsQuasicoherent ∧
      (∀ (k : ℕ) (U : P.affineOpens), Function.Surjective ((ψ k).app U)) ∧
      (∀ (k : ℕ) (U : P.affineOpens),
        LinearMap.ker ((ψ k).app U) = I ^ (k + 1) • (⊤ : Submodule A (G.obj U.1))) ∧
      (∀ (k : ℕ) (U : P.affineOpens), (φ k).app U ∘ₗ (ψ (k + 1)).app U = (ψ k).app U) := by
  classical
  refine ⟨G, ψ, hGc, hGq, ?_, ?_, hψc⟩
  ·
    intro k U f
    obtain ⟨g₀, hg₀⟩ := (hψEs k U).comp (hβs U) ((ε k).app U f)
    have hmem : f - (ψ k).app U g₀ ∈ LinearMap.range ((lam k).app U) := by
      rw [hlamr, LinearMap.mem_ker, map_sub, sub_eq_zero, ← LinearMap.comp_apply, hψβ, LinearMap.comp_apply]
      exact hg₀.symm
    obtain ⟨y, hy⟩ := hmem
    refine ⟨g₀ + α.app U y, ?_⟩
    rw [map_add, ← LinearMap.comp_apply, hψα, hy, add_sub_cancel]
  ·

    have hbot : ∀ (k : ℕ) (U : P.affineOpens), I ^ (k + 1) • (⊤ : Submodule A ((F k).obj U.1)) = ⊥ := by
      intro k U
      have h1 : Submodule.map ((φ k).app U) ⊤ = ⊤ := by rw [Submodule.map_top, LinearMap.range_eq_top]; exact hφs k U
      rw [← h1, ← Submodule.map_smul'', ← hφk k U]
      exact (Submodule.eq_bot_iff _).2 (by rintro x ⟨y, hy, rfl⟩; exact LinearMap.mem_ker.1 hy)

    have hmapI : ∀ {M N : Type u} [AddCommGroup M] [AddCommGroup N] [Module A M] [Module A N] (f : M →ₗ[A] N)
        (hf : Function.Surjective f) (n : ℕ), Submodule.map f (I ^ n • ⊤) = I ^ n • ⊤ := by
      intro M N _ _ _ _ f hf n
      rw [Submodule.map_smul'', Submodule.map_top, LinearMap.range_eq_top.2 hf]
    intro k U

    have aux : ∀ c : ℕ, ∃ Φ : (F (k + c)).obj U.1 →ₗ[A] (F k).obj U.1,
        Φ ∘ₗ (ψ (k + c)).app U = (ψ k).app U ∧ LinearMap.ker Φ = I ^ (k + 1) • ⊤ := by
      intro c
      induction c with
      | zero => exact ⟨LinearMap.id, rfl, by rw [LinearMap.ker_id, hbot]⟩
      | succ c ih =>
        obtain ⟨Φ, hΦψ, hΦk⟩ := ih
        refine ⟨Φ ∘ₗ (φ (k + c)).app U, ?_, ?_⟩
        · show (Φ ∘ₗ (φ (k + c)).app U) ∘ₗ (ψ (k + c + 1)).app U = (ψ k).app U
          rw [LinearMap.comp_assoc, hψc (k + c) U, hΦψ]
        · rw [LinearMap.ker_comp, hΦk, ← hmapI ((φ (k + c)).app U) (hφs (k + c) U) (k + 1), Submodule.comap_map_eq, hφk]
          apply le_antisymm
          · exact sup_le le_rfl (Submodule.smul_mono (Ideal.pow_le_pow_right (by omega)) le_rfl)
          · exact le_sup_left

    have hsurj : ∀ m : ℕ, Function.Surjective ((ψ m).app U) := by
      intro m f
      obtain ⟨g₀, hg₀⟩ := (hψEs m U).comp (hβs U) ((ε m).app U f)
      have hmem : f - (ψ m).app U g₀ ∈ LinearMap.range ((lam m).app U) := by
        rw [hlamr, LinearMap.mem_ker, map_sub, sub_eq_zero, ← LinearMap.comp_apply, hψβ, LinearMap.comp_apply]
        exact hg₀.symm
      obtain ⟨y, hy⟩ := hmem
      exact ⟨g₀ + α.app U y, by rw [map_add, ← LinearMap.comp_apply, hψα, hy, add_sub_cancel]⟩
    apply le_antisymm
    ·
      intro g hg
      rw [LinearMap.mem_ker] at hg
      obtain ⟨c, hc⟩ := hlami U
      obtain ⟨Φ, hΦψ, hΦk⟩ := aux c

      have h1 : (ψ (k + c)).app U g ∈ Submodule.map ((ψ (k + c)).app U) (I ^ (k + 1) • ⊤) := by
        rw [hmapI _ (hsurj (k + c)), ← hΦk, LinearMap.mem_ker, ← LinearMap.comp_apply, hΦψ, hg]
      obtain ⟨x', hx', hx'g⟩ := h1

      have h2 : β.app U (g - x') ∈ Submodule.map (β.app U) (I ^ (k + c + 1) • ⊤) := by
        rw [hmapI _ (hβs U), ← hψEk (k + c) U, LinearMap.mem_ker, ← LinearMap.comp_apply, ← hψβ, LinearMap.comp_apply,
          map_sub, hx'g, sub_self, map_zero]
      obtain ⟨x'', hx'', hx''g⟩ := h2

      have h3 : g - x' - x'' ∈ LinearMap.range (α.app U) := by
        rw [hαβ, LinearMap.mem_ker, map_sub, hx''g, sub_self]
      obtain ⟨y, hy⟩ := h3

      have hx''0 : (ψ (k + c)).app U x'' = 0 := by
        have : (ψ (k + c)).app U x'' ∈ Submodule.map ((ψ (k + c)).app U) (I ^ (k + c + 1) • ⊤) := ⟨x'', hx'', rfl⟩
        rwa [hmapI _ (hsurj (k + c)), hbot, Submodule.mem_bot] at this
      have h4 : y ∈ LinearMap.ker ((lam (k + c)).app U) := by
        rw [LinearMap.mem_ker, ← hψα, LinearMap.comp_apply, hy, map_sub, map_sub, hx'g, sub_self, zero_sub, hx''0, neg_zero]
      have h5 : α.app U y ∈ I ^ (k + 1) • (⊤ : Submodule A (G.obj U.1)) := by
        have : α.app U y ∈ Submodule.map (α.app U) (I ^ (k + 1) • ⊤) := ⟨y, hc k h4, rfl⟩
        rw [Submodule.map_smul''] at this
        exact Submodule.smul_mono le_rfl le_top this
      have hx''1 : x'' ∈ I ^ (k + 1) • (⊤ : Submodule A (G.obj U.1)) :=
        Submodule.smul_mono (Ideal.pow_le_pow_right (by omega)) le_rfl hx''
      have : g = x' + x'' + α.app U y := by rw [hy]; abel
      rw [this]
      exact Submodule.add_mem _ (Submodule.add_mem _ hx' hx''1) h5
    ·
      intro g hg
      rw [LinearMap.mem_ker]
      have : (ψ k).app U g ∈ Submodule.map ((ψ k).app U) (I ^ (k + 1) • ⊤) := ⟨g, hg, rfl⟩
      rwa [hmapI _ (hsurj k), hbot, Submodule.mem_bot] at this
