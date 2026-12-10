import DkLaw.Basic

namespace DkLaw.D.B20240070705
open DkLaw

def law : Law :=
  ⟨"B20240070705", "/eli/lta/2024/707", "BEKH",
   "Bekendtgørelse om uddannelsen til professionsbachelor som lærer i folkeskolen", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 5, []⟩ (.node .leaf "16" ⟨"active", 6, []⟩ .leaf))) "17" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)))) "25" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 4, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "10", 1⟩, ⟨"§ 7, stk. 2", "15", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 12", "20", 0⟩, ⟨"§ 16, stk. 2", "9", 1⟩, ⟨"§ 16, stk. 3", "7", 1⟩, ⟨"§ 16, stk. 4", "7", 1⟩, ⟨"§ 21, stk. 1", "22", 0⟩, ⟨"§ 21, stk. 2", "25", 0⟩, ⟨"§ 22, stk. 2", "8", 0⟩, ⟨"§ 24", "9", 1⟩, ⟨"§ 24", "15", 2⟩, ⟨"§ 30", "9", 1⟩, ⟨"§ 30", "7", 1⟩, ⟨"§ 31", "30", 0⟩, ⟨"§ 33, stk. 1", "16", 3⟩, ⟨"§ 33, stk. 1", "16", 4⟩, ⟨"§ 33, stk. 1", "16", 6⟩, ⟨"§ 33, stk. 2", "19", 0⟩, ⟨"§ 33, stk. 3", "18", 0⟩, ⟨"§ 34", "1", 0⟩, ⟨"§ 34", "7", 1⟩, ⟨"§ 34", "9", 1⟩, ⟨"§ 34", "11", 0⟩, ⟨"§ 34", "13", 0⟩, ⟨"§ 34", "17", 0⟩, ⟨"§ 34", "22", 0⟩, ⟨"§ 34", "23", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240070705
