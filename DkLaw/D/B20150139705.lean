import DkLaw.Basic

namespace DkLaw.D.B20150139705
open DkLaw

def law : Law :=
  ⟨"B20150139705", "/eli/lta/2015/1397", "BEKH",
   "Bekendtgørelse om zoologiske haver m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 2, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)))) "25" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 6, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 4, []⟩ .leaf))) "33" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 6, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "11", 0⟩, ⟨"§ 5, stk. 2", "12", 0⟩, ⟨"§ 5, stk. 2", "15", 0⟩, ⟨"§ 5, stk. 2", "17", 0⟩, ⟨"§ 5, stk. 2", "20", 0⟩, ⟨"§ 6, stk. 1", "10", 0⟩, ⟨"§ 6, stk. 1", "14", 0⟩, ⟨"§ 6, stk. 1", "16", 0⟩, ⟨"§ 6, stk. 1", "18", 0⟩, ⟨"§ 6, stk. 1", "20", 0⟩, ⟨"§ 6, stk. 1", "22", 0⟩, ⟨"§ 6, stk. 1", "24", 0⟩, ⟨"§ 6, stk. 1", "27", 0⟩, ⟨"§ 6, stk. 1", "28", 0⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 6, stk. 6", "6", 3⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 10", "11", 0⟩, ⟨"§ 10", "13", 0⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 18", "21", 0⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 23", "11", 0⟩, ⟨"§ 23", "13", 0⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 29, stk. 3", "29", 1⟩, ⟨"§ 29, stk. 4", "29", 1⟩, ⟨"§ 30", "29", 0⟩, ⟨"§ 33, stk. 1", "4", 0⟩, ⟨"§ 33, stk. 1", "7", 0⟩, ⟨"§ 33, stk. 1", "9", 0⟩, ⟨"§ 33, stk. 1", "24", 0⟩, ⟨"§ 33, stk. 1", "26", 0⟩, ⟨"§ 33, stk. 1", "29", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150139705
