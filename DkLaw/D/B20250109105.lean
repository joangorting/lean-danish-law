import DkLaw.Basic

namespace DkLaw.D.B20250109105
open DkLaw

def law : Law :=
  ⟨"B20250109105", "/eli/lta/2025/1091", "BEKH",
   "Bekendtgørelse om godkendelse af projekter for kollektive varmeforsyningsanlæg", "Projektbekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 8, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 2, []⟩ .leaf)) "29" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "30" ⟨"active", 4, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf))) "32" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "7", 2⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 6", "22", 2⟩, ⟨"§ 6", "12", 0⟩, ⟨"§ 6", "13", 0⟩, ⟨"§ 6", "19", 5⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 8", "17", 0⟩, ⟨"§ 9, stk. 1", "17", 0⟩, ⟨"§ 9, stk. 2", "17", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 1", "22", 2⟩, ⟨"§ 12, stk. 2", "6", 0⟩, ⟨"§ 12, stk. 2", "22", 2⟩, ⟨"§ 13", "6", 0⟩, ⟨"§ 13", "22", 2⟩, ⟨"§ 13", "11", 1⟩, ⟨"§ 15, stk. 1", "17", 0⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 16", "17", 0⟩, ⟨"§ 17", "14", 0⟩, ⟨"§ 19, stk. 1", "3", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 19, stk. 5", "19", 1⟩, ⟨"§ 19, stk. 6", "12", 0⟩, ⟨"§ 19, stk. 6", "15", 0⟩, ⟨"§ 19, stk. 6", "19", 1⟩, ⟨"§ 19, stk. 7", "27", 0⟩, ⟨"§ 19, stk. 7", "19", 1⟩, ⟨"§ 22, stk. 1", "19", 1⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 22, stk. 2", "12", 0⟩, ⟨"§ 22, stk. 2", "13", 0⟩, ⟨"§ 22, stk. 2", "19", 5⟩, ⟨"§ 28, stk. 1", "19", 7⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29", "28", 1⟩, ⟨"§ 30, stk. 3", "30", 2⟩, ⟨"§ 30, stk. 4", "22", 3⟩, ⟨"§ 31", "30", 0⟩, ⟨"§ 32, stk. 1", "5", 0⟩, ⟨"§ 33, stk. 5", "18", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250109105
