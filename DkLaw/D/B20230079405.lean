import DkLaw.Basic

namespace DkLaw.D.B20230079405
open DkLaw

def law : Law :=
  ⟨"B20230079405", "/eli/lta/2023/794", "BEKH",
   "Bekendtgørelse om skaldyrvande", "Skaldyrvandebekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230079405
