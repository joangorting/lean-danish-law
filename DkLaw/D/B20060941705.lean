import DkLaw.Basic

namespace DkLaw.D.B20060941705
open DkLaw

def law : Law :=
  ⟨"B20060941705", "/eli/retsinfo/2006/9417", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om rengøring og desinfektion af transportmidler, der har været anvendt til transport af svin i visse dele af Nordrhein- Westfalen i Tyskland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060941705
