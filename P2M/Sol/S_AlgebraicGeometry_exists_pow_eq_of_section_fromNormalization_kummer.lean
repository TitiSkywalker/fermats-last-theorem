import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Normalization
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.IntegralClosure
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_pow_eq_of_section_fromNormalization_kummer

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry Opposite TopologicalSpace

namespace SecRoot

section thin

variable {Z : Scheme.{u}}

lemma map_op_congr {A B : Z.Opens} (i j : B ⟶ A) (s : Γ(Z, A)) :
    Z.presheaf.map i.op s = Z.presheaf.map j.op s := by
  rw [Subsingleton.elim i j]

lemma app_map_top {Z' : Scheme.{u}} (q : Z' ⟶ Z) (W : Z.Opens) (x : Γ(Z, ⊤)) :
    q.app W (Z.presheaf.map (homOfLE le_top).op x) =
      Z'.presheaf.map (homOfLE le_top).op (q.appTop x) := by
  have := congrArg (fun φ => φ.hom x) (q.naturality (homOfLE (le_top : W ≤ ⊤)).op)
  simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply] at this
  rw [this]
  exact map_op_congr _ _ _

lemma comp_app_apply {X Y : Scheme.{u}} (f : X ⟶ Y) (g : Y ⟶ Z) (U : Z.Opens) (x : Γ(Z, U)) :
    (f ≫ g).app U x = f.app (g ⁻¹ᵁ U) (g.app U x) := rfl

end thin

lemma root_pow {K : Type*} [CommRing K] (k : ℕ) (g : K) :
    AdjoinRoot.root (Polynomial.X ^ k - Polynomial.C g) ^ k =
      algebraMap K (AdjoinRoot (Polynomial.X ^ k - Polynomial.C g)) g := by
  have h := AdjoinRoot.mk_self (f := (Polynomial.X ^ k - Polynomial.C g))
  rw [map_sub, map_pow, AdjoinRoot.mk_X, AdjoinRoot.mk_C, sub_eq_zero] at h
  rw [h, AdjoinRoot.algebraMap_eq]

theorem exists_pow_eq {X : Scheme.{u}} [IsIntegral X] (k : ℕ) (g : X.functionField)
    {X' : Scheme.{u}} (φ : X' ⟶ X) [QuasiCompact φ] [QuasiSeparated φ]
    (s : X ⟶ φ.normalization) (hs : s ≫ φ.fromNormalization = 𝟙 X)
    (V : X.Opens) (hV : IsAffineOpen V) (hηV : genericPoint X ∈ V)
    (θ : AdjoinRoot (Polynomial.X ^ k - Polynomial.C g : Polynomial X.functionField) →+* Γ(X', φ ⁻¹ᵁ V))
    (hθ : ∀ c : Γ(X, V), φ.app V c =
      θ (algebraMap X.functionField _ (X.presheaf.germ V (genericPoint X) hηV c))) :
    ∃ f : X.functionField, f ^ k = g := by
  haveI : Nonempty V := ⟨⟨_, hηV⟩⟩
  haveI := functionField_isFractionRing_of_isAffineOpen X V hV

  letI alg : Algebra Γ(X, V) Γ(X', φ ⁻¹ᵁ V) := (φ.app V).hom.toAlgebra
  have halg : ∀ c : Γ(X, V), algebraMap Γ(X, V) Γ(X', φ ⁻¹ᵁ V) c = φ.app V c := fun c => rfl

  have hgerm : ∀ c : Γ(X, V),
      X.presheaf.germ V (genericPoint X) hηV c = algebraMap Γ(X, V) X.functionField c := fun c => rfl

  obtain ⟨a, b, hb, hab⟩ := IsFractionRing.div_surjective (A := Γ(X, V)) g
  have hb' : algebraMap Γ(X, V) X.functionField b ≠ 0 :=
    IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors hb

  let e := φ.normalizationObjIso hV
  have hπ := φ.fromNormalization_app hV

  have hW : genericPoint X ∈ s ⁻¹ᵁ (φ.fromNormalization ⁻¹ᵁ V) := by
    rw [← Scheme.Hom.comp_preimage, hs]; exact hηV

  let χ : integralClosure Γ(X, V) Γ(X', φ ⁻¹ᵁ V) →+* X.functionField :=
    (X.presheaf.germ _ (genericPoint X) hW).hom.comp ((s.app (φ.fromNormalization ⁻¹ᵁ V)).hom.comp e.inv.hom)
  have hχ : ∀ c : Γ(X, V),
      χ (algebraMap Γ(X, V) (integralClosure Γ(X, V) Γ(X', φ ⁻¹ᵁ V)) c) =
        algebraMap Γ(X, V) X.functionField c := by
    intro c
    have h1 : e.inv (algebraMap Γ(X, V) (integralClosure Γ(X, V) Γ(X', φ ⁻¹ᵁ V)) c) =
        φ.fromNormalization.app V c := by
      rw [hπ]; rfl
    have h2 : s.app (φ.fromNormalization ⁻¹ᵁ V) (φ.fromNormalization.app V c) =
        X.presheaf.map (eqToHom (by rw [← Scheme.Hom.comp_preimage, hs]; rfl)).op c := by
      rw [← comp_app_apply, Scheme.Hom.congr_app hs V, CommRingCat.comp_apply, Scheme.Hom.id_app]
      exact map_op_congr _ _ _
    simp only [χ, RingHom.coe_comp, Function.comp_apply]
    rw [h1, h2, TopCat.Presheaf.germ_res_apply]
    rfl

  rcases Nat.eq_zero_or_pos k with hk | hk
  ·
    subst hk
    refine ⟨1, ?_⟩
    have hL : (1 : AdjoinRoot (Polynomial.X ^ 0 - Polynomial.C g : Polynomial X.functionField)) =
        algebraMap _ _ g := (pow_zero _).symm.trans (root_pow 0 g)
    have hga : X.presheaf.germ V (genericPoint X) hηV a =
        g * X.presheaf.germ V (genericPoint X) hηV b := by
      rw [hgerm, hgerm, ← hab, div_mul_cancel₀ _ hb']
    have hφab : φ.app V a = φ.app V b := by
      rw [hθ, hθ, hga, map_mul, map_mul, ← hL, map_one, one_mul]
    have hIC : algebraMap Γ(X, V) (integralClosure Γ(X, V) Γ(X', φ ⁻¹ᵁ V)) a =
        algebraMap Γ(X, V) (integralClosure Γ(X, V) Γ(X', φ ⁻¹ᵁ V)) b := by
      apply Subtype.ext
      change algebraMap Γ(X, V) Γ(X', φ ⁻¹ᵁ V) a = algebraMap Γ(X, V) Γ(X', φ ⁻¹ᵁ V) b
      rw [halg, halg, hφab]
    have := congrArg χ hIC
    rw [hχ, hχ] at this
    rw [pow_zero, ← hab, this, div_self hb']
  ·
    obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
    have hK : algebraMap Γ(X, V) X.functionField b ^ (m + 1) * g =
        algebraMap Γ(X, V) X.functionField (b ^ m * a) := by
      rw [← hab, map_mul, map_pow]
      field_simp
      ring
    let tb : AdjoinRoot (Polynomial.X ^ (m + 1) - Polynomial.C g : Polynomial X.functionField) :=
      algebraMap X.functionField _ (algebraMap Γ(X, V) X.functionField b) *
        AdjoinRoot.root (Polynomial.X ^ (m + 1) - Polynomial.C g)
    have htb : tb ^ (m + 1) =
        algebraMap X.functionField _ (algebraMap Γ(X, V) X.functionField (b ^ m * a)) := by
      simp only [tb]
      rw [mul_pow, ← map_pow, root_pow, ← map_mul, hK]
    have he₀ : θ tb ^ (m + 1) = φ.app V (b ^ m * a) := by
      rw [← map_pow, htb, ← hgerm, ← hθ]
    have hint : IsIntegral Γ(X, V) (θ tb) := by
      refine ⟨Polynomial.X ^ (m + 1) - Polynomial.C (b ^ m * a), Polynomial.monic_X_pow_sub_C _ (by omega), ?_⟩
      simp only [Polynomial.eval₂_sub, Polynomial.eval₂_X_pow, Polynomial.eval₂_C, he₀, halg, sub_self]
    let y : integralClosure Γ(X, V) Γ(X', φ ⁻¹ᵁ V) := ⟨θ tb, hint⟩
    have hy : y ^ (m + 1) = algebraMap Γ(X, V) (integralClosure Γ(X, V) Γ(X', φ ⁻¹ᵁ V)) (b ^ m * a) := by
      apply Subtype.ext
      change θ tb ^ (m + 1) = algebraMap Γ(X, V) Γ(X', φ ⁻¹ᵁ V) (b ^ m * a)
      rw [he₀, halg]
    have hF : χ y ^ (m + 1) = algebraMap Γ(X, V) X.functionField (b ^ m * a) := by
      rw [← map_pow, hy, hχ]
    refine ⟨χ y / algebraMap Γ(X, V) X.functionField b, ?_⟩
    rw [div_pow, hF, ← hab, map_mul, map_pow]
    field_simp
    ring

end SecRoot

open SecRoot in
theorem solution
    {X : Scheme.{u}} [IsIntegral X] (k : ℕ) (g : X.functionField) (hg : g ≠ 0)
    (s : X ⟶ (Spec.map (CommRingCat.ofHom (algebraMap X.functionField
        (AdjoinRoot (Polynomial.X ^ k - Polynomial.C g : Polynomial X.functionField)))) ≫
      X.fromSpecStalk (genericPoint X)).normalization)
    (hs : s ≫ (Spec.map (CommRingCat.ofHom (algebraMap X.functionField
        (AdjoinRoot (Polynomial.X ^ k - Polynomial.C g : Polynomial X.functionField)))) ≫
      X.fromSpecStalk (genericPoint X)).fromNormalization = 𝟙 X) :
    ∃ f : X.functionField, f ^ k = g := by

  let V : X.Opens := (X.affineCover.f (X.affineCover.idx (genericPoint X))).opensRange
  have hV : IsAffineOpen V := isAffineOpen_opensRange _
  have hηV : genericPoint X ∈ V := X.affineCover.covers _

  refine exists_pow_eq k g _ s hs V hV hηV
    (((Spec (CommRingCat.of (AdjoinRoot (Polynomial.X ^ k - Polynomial.C g : Polynomial X.functionField)))).presheaf.map
        (homOfLE le_top).op).hom.comp
      (Scheme.ΓSpecIso (CommRingCat.of
        (AdjoinRoot (Polynomial.X ^ k - Polynomial.C g : Polynomial X.functionField)))).inv.hom) ?_
  intro c
  rw [comp_app_apply, Scheme.fromSpecStalk_app hηV, CommRingCat.comp_apply, CommRingCat.comp_apply]
  erw [app_map_top]
  have hnat := congrArg (fun ψ => ψ.hom (X.presheaf.germ V (genericPoint X) hηV c))
    (Scheme.ΓSpecIso_inv_naturality (CommRingCat.ofHom (algebraMap X.functionField
      (AdjoinRoot (Polynomial.X ^ k - Polynomial.C g : Polynomial X.functionField)))))
  simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, CommRingCat.hom_ofHom] at hnat
  simp only [RingHom.coe_comp, Function.comp_apply]
  erw [← hnat]
  exact map_op_congr _ _ _

end S_AlgebraicGeometry_exists_pow_eq_of_section_fromNormalization_kummer
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_pow_eq_of_section_fromNormalization_kummer.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry Polynomial

theorem AlgebraicGeometry.exists_pow_eq_of_section_fromNormalization_kummer
    {X : Scheme.{u}} [IsIntegral X] (k : ℕ) (g : X.functionField) (hg : g ≠ 0)
    (s : X ⟶ (Spec.map (CommRingCat.ofHom (algebraMap X.functionField
        (AdjoinRoot (Polynomial.X ^ k - Polynomial.C g : Polynomial X.functionField)))) ≫
      X.fromSpecStalk (genericPoint X)).normalization)
    (hs : s ≫ (Spec.map (CommRingCat.ofHom (algebraMap X.functionField
        (AdjoinRoot (Polynomial.X ^ k - Polynomial.C g : Polynomial X.functionField)))) ≫
      X.fromSpecStalk (genericPoint X)).fromNormalization = 𝟙 X) :
    ∃ f : X.functionField, f ^ k = g := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_pow_eq_of_section_fromNormalization_kummer.solution

end
