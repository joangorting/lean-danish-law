import DkLaw.Basic

namespace DkLaw.D.B20010110405
open DkLaw

def law : Law :=
  ⟨"B20010110405", "/eli/lta/2001/1104", "BEKH",
   "Bekendtgørelse om regulering af ydelser i henhold til anordning om ikrafttræden af lov om sikring mod følger af arbejdsskade i Grønland", "Regulering af ydelser",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010110405
