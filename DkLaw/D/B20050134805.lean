import DkLaw.Basic

namespace DkLaw.D.B20050134805
open DkLaw

def law : Law :=
  ⟨"B20050134805", "/eli/lta/2005/1348", "BEKH",
   "Bekendtgørelse om indretning af byggepladser og lignende arbejdssteder", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050134805
