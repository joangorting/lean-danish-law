import DkLaw.Basic

namespace DkLaw.D.B20170076105
open DkLaw

def law : Law :=
  ⟨"B20170076105", "/eli/lta/2017/761", "BEKH",
   "Bekendtgørelse om anvendelse af administrative bødeforelæg ved overtrædelse af markedsføringslovens § 10, stk. 1", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170076105
