import DkLaw.Basic

namespace DkLaw.D.B20240000805
open DkLaw

def law : Law :=
  ⟨"B20240000805", "/eli/lta/2024/8", "BEKH",
   "Bekendtgørelse om midlertidig fravigelse af dele af retsplejelovens bestemmelser om målrettet registrering og opbevaring af trafikdata", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240000805
