import DkLaw.Basic

namespace DkLaw.D.B20100105205
open DkLaw

def law : Law :=
  ⟨"B20100105205", "/eli/lta/2010/1052", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om godtgørelse i forbindelse med indsamling og genanvendelse af hermetisk forseglede nikkel-cadmium-akkumulatorer (lukkede nikkel-cadmium-batterier)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100105205
