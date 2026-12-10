import DkLaw.Basic

namespace DkLaw.D.B20170042505
open DkLaw

def law : Law :=
  ⟨"B20170042505", "/eli/lta/2017/425", "BEKH",
   "Bekendtgørelse om aftale af 29. april 2017 mellem Kongeriget Danmark og Den Europæiske Politienhed om operativt og strategisk samarbejde", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170042505
