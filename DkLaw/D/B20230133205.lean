import DkLaw.Basic

namespace DkLaw.D.B20230133205
open DkLaw

def law : Law :=
  ⟨"B20230133205", "/eli/lta/2023/1332", "BEKH",
   "Bekendtgørelse om adgang til at aftale undtagelse om den daglige arbejdstid, hvor der udføres natarbejde", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230133205
