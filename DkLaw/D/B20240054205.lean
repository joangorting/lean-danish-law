import DkLaw.Basic

namespace DkLaw.D.B20240054205
open DkLaw

def law : Law :=
  ⟨"B20240054205", "/eli/lta/2024/542", "BEKH",
   "Bekendtgørelse om godkendelse af prøvningsinstanser og kontrolinstanser på det køretøjstekniske område", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 6, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 4, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 6, []⟩ .leaf))) "30" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "8", 0⟩, ⟨"§ 1, stk. 3", "29", 2⟩, ⟨"§ 2", "7", 0⟩, ⟨"§ 2", "10", 0⟩, ⟨"§ 2", "12", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 2", "10", 0⟩, ⟨"§ 3, stk. 2", "11", 0⟩, ⟨"§ 3, stk. 2", "12", 0⟩, ⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 3, stk. 4", "2", 0⟩, ⟨"§ 3, stk. 5", "2", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 0⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "5", 2⟩, ⟨"§ 10, stk. 1", "1", 2⟩, ⟨"§ 10, stk. 2", "12", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "12", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 3", "13", 2⟩, ⟨"§ 14, stk. 4", "13", 2⟩, ⟨"§ 14, stk. 5", "13", 2⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 15", "17", 0⟩, ⟨"§ 15", "10", 0⟩, ⟨"§ 16, stk. 1", "13", 0⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 2", "13", 0⟩, ⟨"§ 17, stk. 1", "10", 0⟩, ⟨"§ 17, stk. 2", "13", 1⟩, ⟨"§ 19", "13", 0⟩, ⟨"§ 19", "16", 2⟩, ⟨"§ 19", "17", 0⟩, ⟨"§ 25, stk. 1", "7", 1⟩, ⟨"§ 25, stk. 1", "7", 2⟩, ⟨"§ 25, stk. 1", "5", 2⟩, ⟨"§ 25, stk. 1", "16", 2⟩, ⟨"§ 25, stk. 1", "17", 2⟩, ⟨"§ 25, stk. 4", "26", 2⟩, ⟨"§ 25, stk. 4", "25", 3⟩, ⟨"§ 28, stk. 3", "28", 2⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 29, stk. 3", "29", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240054205
