import DkLaw.Basic

namespace DkLaw.D.B20110040805
open DkLaw

def law : Law :=
  ⟨"B20110040805", "/eli/lta/2011/408", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til projekter vedrørende investeringer i nye grønne processer og teknologier i den primære jordbrugsproduktion", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110040805
