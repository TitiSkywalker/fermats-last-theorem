module
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_exists_measurable_forall_integral_localCentralizer_toTensorGL_mul_eq_one_of_diagonal

set_option autoImplicit false
set_option linter.unusedSectionVars false

open NumberField IsDedekindDomain MeasureTheory Set Function
open scoped ENNReal NNReal TensorProduct TensorProduct.RightActions

noncomputable section

namespace KcTorusSectionFn

variable {K L : Type} [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
variable {v : HeightOneSpectrum (𝓞 K)}

local notation "F" => v.adicCompletion K
local notation "E" => L ⊗[K] v.adicCompletion K
local notation "G" => GL (Fin 2) (L ⊗[K] v.adicCompletion K)
local notation "GF" => GL (Fin 2) (v.adicCompletion K)

attribute [local instance 9999] Algebra.toModule

private theorem isTopologicalRing_E : IsTopologicalRing E := AutomorphicForm.isTopologicalRing_tensor K L F
private theorem t2Space_E : T2Space E := AutomorphicForm.t2Space_tensor K L F
private theorem continuousSMul_E : ContinuousSMul F E := IsModuleTopology.toContinuousSMul F E
private theorem isScalarTower_FEE : IsScalarTower F E E :=
  @IsScalarTower.right F E _ _ (TensorProduct.RightActions.instAlgebra_definitions K (v.adicCompletion K) L)
private theorem smulCommClass_FEE : SMulCommClass F E E :=
  @Algebra.to_smulCommClass F E _ _ (TensorProduct.RightActions.instAlgebra_definitions K (v.adicCompletion K) L)
theorem finite_KL : Module.Finite K L := Module.Finite.of_restrictScalars_finite ℚ K L

attribute [local instance] isTopologicalRing_E t2Space_E continuousSMul_E
  isScalarTower_FEE smulCommClass_FEE finite_KL

local notation "n" => Module.finrank K L

private theorem _root_.KcTorusSectionFn.finrank_pos : 0 < n := Module.finrank_pos

p2m_export "KcTorusSectionFn" "finrank_pos"

def InW (N : ℕ) (z : F) : Prop := ∃ k : ℕ, k < N ∧ Valued.v z = WithZero.exp (k : ℤ)

def e₀ (g : G) : E := (g : Matrix (Fin 2) (Fin 2) E) 0 0
def e₁ (g : G) : E := (g : Matrix (Fin 2) (Fin 2) E) 1 1

def Pset : Set G :=
  {g | InW (K := K) (v := v) n (Algebra.norm F (e₀ g)) ∧ InW (K := K) (v := v) n (Algebra.norm F (e₁ g))}

@[reducible] def measurableSpace_GL : MeasurableSpace G := AutomorphicForm.glBorelOf E

attribute [local instance] measurableSpace_GL

private theorem borelSpace_GL : BorelSpace G := AutomorphicForm.borelSpace_glBorelOf E

attribute [local instance] borelSpace_GL

def β (c : ℝ) (g : G) : ℝ := (Pset : Set G).indicator (fun _ => c) g

section Torus

variable {a b : v.adicCompletion K} {γ : GL (Fin 2) (v.adicCompletion K)}

local notation "T" => AutomorphicForm.localCentralizer K v γ

private theorem t2Space_GF : T2Space GF := by
  haveI : T2Space (Matrix (Fin 2) (Fin 2) F) := inferInstanceAs (T2Space (Fin 2 → Fin 2 → F))
  exact Units.isEmbedding_embedProduct.t2Space

private theorem secondCountableTopology_GF : SecondCountableTopology GF := by
  haveI : SecondCountableTopology (Matrix (Fin 2) (Fin 2) F) :=
    inferInstanceAs (SecondCountableTopology (Fin 2 → Fin 2 → F))
  haveI : SecondCountableTopology (Matrix (Fin 2) (Fin 2) F)ᵐᵒᵖ :=
    MulOpposite.opHomeomorph.symm.isEmbedding.secondCountableTopology
  exact Units.isEmbedding_embedProduct.secondCountableTopology

attribute [local instance] t2Space_GF secondCountableTopology_GF
  AutomorphicForm.locallyCompactSpace_localGL AutomorphicForm.localCentralizerBorel

private theorem borelSpace_T : @BorelSpace T _ (AutomorphicForm.localCentralizerBorel K v γ) :=
  @BorelSpace.mk _ _ (AutomorphicForm.localCentralizerBorel K v γ) rfl

private theorem isClosed_T : IsClosed ((AutomorphicForm.localCentralizer K v γ : Subgroup GF) : Set GF) :=
  Set.isClosed_centralizer _

private theorem locallyCompactSpace_T : LocallyCompactSpace T :=
  (isClosed_T (γ := γ)).isClosedEmbedding_subtypeVal.locallyCompactSpace

private theorem secondCountableTopology_T : SecondCountableTopology T :=
  TopologicalSpace.Subtype.secondCountableTopology _

attribute [local instance] borelSpace_T locallyCompactSpace_T secondCountableTopology_T

variable (τ : @Measure (AutomorphicForm.localCentralizer K v γ) (AutomorphicForm.localCentralizerBorel K v γ))
  [τ.IsHaarMeasure]

end Torus

end KcTorusSectionFn

end

