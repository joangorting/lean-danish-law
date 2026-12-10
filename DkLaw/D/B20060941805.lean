import DkLaw.Basic

namespace DkLaw.D.B20060941805
open DkLaw

def law : Law :=
  ⟨"B20060941805", "/eli/retsinfo/2006/9418", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod udførsel af svin til dele af Tyskland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060941805
