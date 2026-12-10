import DkLaw.Basic

namespace DkLaw.D.B20000062005
open DkLaw

def law : Law :=
  ⟨"B20000062005", "/eli/lta/2000/620", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til bortskaffelse af spildolie", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000062005
