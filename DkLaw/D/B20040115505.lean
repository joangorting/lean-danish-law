import DkLaw.Basic

namespace DkLaw.D.B20040115505
open DkLaw

def law : Law :=
  ⟨"B20040115505", "/eli/lta/2004/1155", "BEKH",
   "Bekendtgørelse af samarbejdsaftale mellem den danske regering og det grønlandske landsstyre om kontrol af varer", "Dansk-grønlandsk toldaftale",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040115505
