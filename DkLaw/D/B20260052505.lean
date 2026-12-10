import DkLaw.Basic

namespace DkLaw.D.B20260052505
open DkLaw

def law : Law :=
  ⟨"B20260052505", "/eli/lta/2026/525", "BEKH",
   "Bekendtgørelse om overgang til efterløn samt beregning og udbetaling af efterløn", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 6, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 9, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 7, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)))) "25" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 4, []⟩ .leaf) "28" ⟨"active", 3, []⟩ (.node .leaf "29" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 2, []⟩ .leaf) "31" ⟨"active", 2, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 7, stk. 2", "9", 0⟩, ⟨"§ 8, stk. 3", "9", 0⟩, ⟨"§ 9, stk. 1", "9", 2⟩, ⟨"§ 9, stk. 1", "9", 3⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 14, stk. 6", "14", 3⟩, ⟨"§ 15, stk. 2", "14", 3⟩, ⟨"§ 16, stk. 1", "14", 3⟩, ⟨"§ 16, stk. 1", "17", 0⟩, ⟨"§ 16, stk. 2", "17", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 1", "14", 3⟩, ⟨"§ 17, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 3⟩, ⟨"§ 17, stk. 6", "17", 5⟩, ⟨"§ 17, stk. 7", "17", 5⟩, ⟨"§ 17, stk. 8", "17", 5⟩, ⟨"§ 17, stk. 9", "17", 5⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 18, stk. 2", "14", 3⟩, ⟨"§ 18, stk. 2", "17", 0⟩, ⟨"§ 18, stk. 2", "17", 6⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 6", "16", 1⟩, ⟨"§ 18, stk. 6", "18", 7⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 2", "17", 3⟩, ⟨"§ 19, stk. 2", "17", 4⟩, ⟨"§ 19, stk. 2", "17", 5⟩, ⟨"§ 19, stk. 2", "17", 6⟩, ⟨"§ 19, stk. 2", "17", 7⟩, ⟨"§ 19, stk. 2", "17", 8⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 21, stk. 1", "18", 4⟩, ⟨"§ 21, stk. 1", "18", 7⟩, ⟨"§ 21, stk. 2", "18", 5⟩, ⟨"§ 21, stk. 2", "18", 7⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 23", "24", 0⟩, ⟨"§ 23", "28", 0⟩, ⟨"§ 26", "23", 0⟩, ⟨"§ 27, stk. 1", "23", 0⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 27, stk. 3", "27", 2⟩, ⟨"§ 28, stk. 1", "23", 0⟩, ⟨"§ 28, stk. 2", "23", 0⟩, ⟨"§ 28, stk. 3", "23", 0⟩, ⟨"§ 30, stk. 2", "29", 0⟩, ⟨"§ 31, stk. 2", "31", 1⟩, ⟨"§ 32", "29", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260052505
