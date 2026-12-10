import DkLaw.Basic

namespace DkLaw.D.B20260034805
open DkLaw

def law : Law :=
  ⟨"B20260034805", "/eli/lta/2026/348", "BEKH",
   "Bekendtgørelse om godkendelse af udbydere af de obligatoriske arbejdsmiljøuddannelser", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 3, []⟩ (.node (.node .leaf "22" ⟨"active", 5, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 3, []⟩ (.node .leaf "32" ⟨"active", 3, []⟩ .leaf))) "33" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 9", "5", 0⟩, ⟨"§ 14, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 1", "1", 0⟩, ⟨"§ 15, stk. 4", "15", 3⟩, ⟨"§ 16", "15", 1⟩, ⟨"§ 22, stk. 3", "14", 0⟩, ⟨"§ 22, stk. 3", "15", 0⟩, ⟨"§ 22, stk. 5", "19", 0⟩, ⟨"§ 25", "30", 0⟩, ⟨"§ 27, stk. 2", "30", 0⟩, ⟨"§ 29, stk. 1", "27", 2⟩, ⟨"§ 31, stk. 1", "16", 0⟩, ⟨"§ 31, stk. 1", "22", 5⟩, ⟨"§ 31, stk. 2", "31", 1⟩, ⟨"§ 32, stk. 1", "22", 5⟩, ⟨"§ 32, stk. 3", "32", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260034805
