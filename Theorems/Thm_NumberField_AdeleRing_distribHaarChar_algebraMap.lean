module
public import Definitions.Def_NumberField_AdelicHaar
public import Mathlib.MeasureTheory.Measure.Haar.DistribChar
public import P2M.Util
public import P2M.Sol.S_NumberField_AdeleRing_distribHaarChar_algebraMap
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open NumberField
theorem NumberField.AdeleRing.distribHaarChar_algebraMap (F : Type) [Field F] [NumberField F]
    [MeasurableSpace (AdeleRing (𝓞 F) F)] [BorelSpace (AdeleRing (𝓞 F) F)] (a : Fˣ) :
    MeasureTheory.distribHaarChar (AdeleRing (𝓞 F) F)
      (Units.map (algebraMap F (AdeleRing (𝓞 F) F)).toMonoidHom a) = 1 := by p2m_exact_reverting @_root_.P2MW.S_NumberField_AdeleRing_distribHaarChar_algebraMap.solution
