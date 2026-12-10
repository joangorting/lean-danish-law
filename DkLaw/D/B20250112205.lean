import DkLaw.Basic

namespace DkLaw.D.B20250112205
open DkLaw

def law : Law :=
  ⟨"B20250112205", "/eli/lta/2025/1122", "BEKH",
   "Bekendtgørelse om merit i universitetsuddannelser", "Meritbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 6, stk. 1", "2", 1⟩, ⟨"§ 7", "2", 1⟩, ⟨"§ 8, stk. 1", "6", 1⟩, ⟨"§ 8, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 2", "16", 0⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 14", "13", 2⟩, ⟨"§ 14", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250112205
