import DkLaw.Basic

namespace DkLaw.D.B20260013005
open DkLaw

def law : Law :=
  ⟨"B20260013005", "/eli/lta/2026/130", "BEKH",
   "Bekendtgørelse om tilskud til permanent ekstensivering", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 5, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ (.node .leaf "21" ⟨"active", 3, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 2, []⟩ (.node (.node .leaf "31" ⟨"active", 3, []⟩ .leaf) "32" ⟨"active", 2, []⟩ (.node .leaf "33" ⟨"active", 1, []⟩ .leaf))) "34" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "12", 2⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 4, stk. 2", "15", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 1", "1", 3⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 1", "1", 3⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8", "12", 2⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "12", 1⟩, ⟨"§ 11", "12", 0⟩, ⟨"§ 11", "12", 2⟩, ⟨"§ 13", "12", 2⟩, ⟨"§ 14, stk. 3", "19", 1⟩, ⟨"§ 15, stk. 5", "19", 1⟩, ⟨"§ 16, stk. 1", "12", 2⟩, ⟨"§ 16, stk. 1", "9", 1⟩, ⟨"§ 16, stk. 3", "19", 1⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 5", "19", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 2", "27", 0⟩, ⟨"§ 21, stk. 1", "4", 1⟩, ⟨"§ 21, stk. 2", "4", 1⟩, ⟨"§ 28", "27", 0⟩, ⟨"§ 28", "21", 0⟩, ⟨"§ 28", "22", 0⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 31, stk. 3", "31", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260013005
