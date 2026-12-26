module
public import Definitions.Def_LocalNewvector_AdelicSpanCarrier
public import P2M.Util
public import P2M.Sol.S_LocalNewvector_AdelicSpan_exists_hasNewvectorConductor_le_factorization
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem LocalNewvector.AdelicSpan.exists_hasNewvectorConductor_le_factorization
    (φ : AutomorphicForm.AdelicGL2 (NumberField.RingOfIntegers ℚ) ℚ → ℂ) (hφ : φ ≠ 0) {N : ℕ} (hN : N ≠ 0)
    (hlev : ∀ g ∈ NumberField.AdelicLevel.finiteLevelOne (NumberField.RingOfIntegers ℚ) ℚ (AdelicDock.ratLevel N),
      ∀ x, φ (x * AdelicDock.finEmbed (NumberField.RingOfIntegers ℚ) ℚ g) = φ x)
    (p : ℕ) [Fact p.Prime] :
    ∃ c : ℕ, c ≤ N.factorization p ∧
      LocalNewvector.HasNewvectorConductor p (LocalNewvector.AdelicSpan φ) c := by p2m_exact_reverting @_root_.P2MW.S_LocalNewvector_AdelicSpan_exists_hasNewvectorConductor_le_factorization.solution
