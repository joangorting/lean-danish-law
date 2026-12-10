import DkLaw.Basic

namespace DkLaw.D.B20240077905
open DkLaw

def law : Law :=
  ⟨"B20240077905", "/eli/lta/2024/779", "BEKH",
   "Bekendtgørelse om forsøg med teknologiforståelse som fag på uddannelsen til professionsbachelor som lærer i folkeskolen", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240077905
