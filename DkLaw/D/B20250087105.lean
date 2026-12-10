import DkLaw.Basic

namespace DkLaw.D.B20250087105
open DkLaw

def law : Law :=
  ⟨"B20250087105", "/eli/lta/2025/871", "BEKH",
   "Bekendtgørelse om kapacitetsfastsættelse og profilgymnasier på de gymnasiale uddannelser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "8", 0⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "6", 0⟩, ⟨"§ 9, stk. 3", "6", 0⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 16", "12", 0⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 17, stk. 3", "12", 0⟩, ⟨"§ 17, stk. 3", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250087105
