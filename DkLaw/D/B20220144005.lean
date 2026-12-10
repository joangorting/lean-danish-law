import DkLaw.Basic

namespace DkLaw.D.B20220144005
open DkLaw

def law : Law :=
  ⟨"B20220144005", "/eli/lta/2022/1440", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om ibrugtagning af domstolenes skifteportal i sager om dødsboskifte", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220144005
