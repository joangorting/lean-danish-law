import DkLaw.Basic

namespace DkLaw.D.B20150087805
open DkLaw

def law : Law :=
  ⟨"B20150087805", "/eli/lta/2015/878", "BEKH",
   "Bekendtgørelse om straffebestemmelser for overtrædelse af forordning om definition, beskrivelse, præsentation, mærkning og beskyttelse af geografiske betegnelser for aromatiserede vinprodukter", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150087805
