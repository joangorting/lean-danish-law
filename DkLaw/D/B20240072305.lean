import DkLaw.Basic

namespace DkLaw.D.B20240072305
open DkLaw

def law : Law :=
  ⟨"B20240072305", "/eli/lta/2024/723", "BEKH",
   "Bekendtgørelse om autorisation og godkendelse af fagligt ansvarlige på asbestområdet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 6, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 3, []⟩ (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "9", 1⟩, ⟨"§ 1", "6", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 3", "22", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "5", 1⟩, ⟨"§ 4", "5", 2⟩, ⟨"§ 4", "5", 3⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 10", "22", 0⟩, ⟨"§ 11", "12", 1⟩, ⟨"§ 11", "12", 2⟩, ⟨"§ 11", "12", 3⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 17, stk. 1", "18", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 1", "1", 0⟩, ⟨"§ 19, stk. 1", "9", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 20", "1", 1⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 21, stk. 5", "21", 1⟩, ⟨"§ 21, stk. 6", "21", 1⟩, ⟨"§ 21, stk. 6", "21", 5⟩, ⟨"§ 22", "3", 0⟩, ⟨"§ 22", "10", 0⟩, ⟨"§ 24", "1", 1⟩, ⟨"§ 25", "9", 1⟩, ⟨"§ 26", "1", 1⟩, ⟨"§ 27, stk. 1", "27", 1⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29, stk. 2", "19", 1⟩, ⟨"§ 30, stk. 1", "16", 0⟩, ⟨"§ 30, stk. 1", "24", 1⟩, ⟨"§ 30, stk. 1", "29", 2⟩, ⟨"§ 30, stk. 2", "30", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240072305
