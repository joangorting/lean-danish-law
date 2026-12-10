import DkLaw.Basic

namespace DkLaw.D.B19821400105
open DkLaw

def law : Law :=
  ⟨"B19821400105", "/eli/retsinfo/1982/14001", "BEKH",
   "Bekendtgørelse om Norsminde Fjord Vildtreservat", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19821400105
