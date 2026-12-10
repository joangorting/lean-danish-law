import DkLaw.Basic

namespace DkLaw.D.B20000080305
open DkLaw

def law : Law :=
  ⟨"B20000080305", "/eli/lta/2000/803", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelsen om fritagelse for at søge om dispensation efter ligebehandlingsloven", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000080305
