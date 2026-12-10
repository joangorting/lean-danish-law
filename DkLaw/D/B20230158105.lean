import DkLaw.Basic

namespace DkLaw.D.B20230158105
open DkLaw

def law : Law :=
  ⟨"B20230158105", "/eli/lta/2023/1581", "BEKH",
   "Bekendtgørelse om godkendelse af køretøjer på jernbaneområdet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 6, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)))) "23" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))) "30" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "5", 1⟩, ⟨"§ 1, stk. 2", "24", 4⟩, ⟨"§ 1, stk. 2", "25", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 7", "4", 2⟩, ⟨"§ 7", "4", 3⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "4", 2⟩, ⟨"§ 8, stk. 1", "4", 3⟩, ⟨"§ 8, stk. 3", "6", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 11, stk. 2", "12", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "12", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 1", "11", 1⟩, ⟨"§ 13, stk. 1", "11", 3⟩, ⟨"§ 14", "11", 1⟩, ⟨"§ 14", "22", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 1", "20", 0⟩, ⟨"§ 18, stk. 6", "18", 4⟩, ⟨"§ 19", "8", 1⟩, ⟨"§ 19", "8", 2⟩, ⟨"§ 19", "8", 3⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 22, stk. 3", "12", 0⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 23, stk. 1", "18", 0⟩, ⟨"§ 23, stk. 1", "22", 0⟩, ⟨"§ 23, stk. 1", "10", 0⟩, ⟨"§ 23, stk. 4", "23", 3⟩, ⟨"§ 30, stk. 1", "21", 1⟩, ⟨"§ 30, stk. 1", "24", 1⟩, ⟨"§ 30, stk. 1", "25", 1⟩, ⟨"§ 30, stk. 2", "11", 1⟩, ⟨"§ 30, stk. 3", "26", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230158105
