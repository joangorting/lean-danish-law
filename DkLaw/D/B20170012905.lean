import DkLaw.Basic

namespace DkLaw.D.B20170012905
open DkLaw

def law : Law :=
  ⟨"B20170012905", "/eli/lta/2017/129", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om registrering af og tilsyn med visse private sygehuse, klinikker og praksis", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170012905
