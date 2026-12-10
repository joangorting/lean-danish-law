import DkLaw.Basic

namespace DkLaw.D.B20090080205
open DkLaw

def law : Law :=
  ⟨"B20090080205", "/eli/lta/2009/802", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse for Grønland om filialer m.v. af udenlandske forsikringsselskaber, der udøver genforsikringsvirksomhed i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090080205
