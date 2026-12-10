import DkLaw.Basic

namespace DkLaw.D.B20260036805
open DkLaw

def law : Law :=
  ⟨"B20260036805", "/eli/lta/2026/368", "BEKH",
   "Bekendtgørelse om ansøgningspuljen til landsdækkende frivillige sociale organisationer (ULFRI)", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 10, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 4, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)))) "24" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)) "28" ⟨"active", 2, []⟩ (.node (.node .leaf "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf))) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "7", 0⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 16, stk. 2", "29", 1⟩, ⟨"§ 16, stk. 2", "30", 1⟩, ⟨"§ 19, stk. 1", "20", 0⟩, ⟨"§ 19, stk. 1", "25", 0⟩, ⟨"§ 21, stk. 1", "19", 0⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 27", "29", 0⟩, ⟨"§ 27", "31", 0⟩, ⟨"§ 30", "29", 1⟩, ⟨"§ 31", "30", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260036805
