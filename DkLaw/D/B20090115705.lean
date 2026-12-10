import DkLaw.Basic

namespace DkLaw.D.B20090115705
open DkLaw

def law : Law :=
  ⟨"B20090115705", "/eli/lta/2009/1157", "BEKH",
   "Bekendtgørelse om udgang til indsatte i kriminalforsorgens institutioner (udgangsbekendtgørelsen)", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 3, []⟩ .leaf)) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 6, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 1, []⟩ .leaf))) "35" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 2", "18", 0⟩, ⟨"§ 6, stk. 2", "18", 1⟩, ⟨"§ 6, stk. 2", "25", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "15", 0⟩, ⟨"§ 10, stk. 2", "3", 0⟩, ⟨"§ 10, stk. 3", "3", 0⟩, ⟨"§ 10, stk. 5", "10", 2⟩, ⟨"§ 10, stk. 5", "10", 3⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 11, stk. 3", "15", 0⟩, ⟨"§ 12, stk. 1", "22", 0⟩, ⟨"§ 12, stk. 1", "26", 0⟩, ⟨"§ 12, stk. 1", "29", 0⟩, ⟨"§ 13, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "16", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "16", 0⟩, ⟨"§ 15, stk. 3", "14", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 22, stk. 3", "6", 0⟩, ⟨"§ 22, stk. 3", "8", 0⟩, ⟨"§ 23", "21", 0⟩, ⟨"§ 23", "22", 0⟩, ⟨"§ 26, stk. 1", "25", 0⟩, ⟨"§ 26, stk. 3", "6", 0⟩, ⟨"§ 26, stk. 3", "8", 0⟩, ⟨"§ 28, stk. 1", "3", 0⟩, ⟨"§ 29, stk. 1", "27", 0⟩, ⟨"§ 29, stk. 3", "6", 0⟩, ⟨"§ 29, stk. 3", "8", 0⟩, ⟨"§ 31", "28", 0⟩, ⟨"§ 32", "6", 0⟩, ⟨"§ 32", "7", 0⟩, ⟨"§ 33", "27", 0⟩, ⟨"§ 34", "27", 0⟩, ⟨"§ 34", "18", 0⟩, ⟨"§ 34", "25", 0⟩, ⟨"§ 35, stk. 1", "6", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090115705
