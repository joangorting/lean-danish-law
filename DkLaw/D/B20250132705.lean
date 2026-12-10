import DkLaw.Basic

namespace DkLaw.D.B20250132705
open DkLaw

def law : Law :=
  ⟨"B20250132705", "/eli/lta/2025/1327", "BEKH",
   "Bekendtgørelse om udlændinges adgang til Danmark på grundlag af visum", "Visumbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 4, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 3, []⟩ (.node (.node .leaf "28" ⟨"active", 5, []⟩ .leaf) "29" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 9, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 3", "19", 0⟩, ⟨"§ 3", "20", 0⟩, ⟨"§ 3", "21", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 5", "21", 0⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 1", "7", 3⟩, ⟨"§ 7, stk. 1", "7", 4⟩, ⟨"§ 7, stk. 1", "7", 5⟩, ⟨"§ 7, stk. 1", "7", 6⟩, ⟨"§ 7, stk. 1", "7", 7⟩, ⟨"§ 7, stk. 8", "9", 0⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 3", "9", 0⟩, ⟨"§ 8, stk. 5", "21", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 10, stk. 1", "8", 2⟩, ⟨"§ 11", "10", 1⟩, ⟨"§ 12", "10", 1⟩, ⟨"§ 13, stk. 1", "8", 2⟩, ⟨"§ 13, stk. 2", "7", 4⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 14, stk. 1", "8", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "8", 2⟩, ⟨"§ 16, stk. 1", "8", 2⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 17", "16", 4⟩, ⟨"§ 20, stk. 1", "8", 2⟩, ⟨"§ 20, stk. 1", "13", 1⟩, ⟨"§ 20, stk. 1", "14", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 3", "8", 2⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 4", "8", 0⟩, ⟨"§ 23, stk. 1", "8", 2⟩, ⟨"§ 27, stk. 2", "21", 1⟩, ⟨"§ 27, stk. 2", "21", 3⟩, ⟨"§ 27, stk. 3", "22", 1⟩, ⟨"§ 27, stk. 3", "22", 2⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 28, stk. 1", "21", 0⟩, ⟨"§ 28, stk. 1", "22", 0⟩, ⟨"§ 28, stk. 2", "14", 0⟩, ⟨"§ 28, stk. 2", "16", 7⟩, ⟨"§ 28, stk. 3", "19", 0⟩, ⟨"§ 28, stk. 3", "20", 3⟩, ⟨"§ 28, stk. 4", "9", 0⟩, ⟨"§ 28, stk. 5", "23", 0⟩, ⟨"§ 28, stk. 5", "25", 0⟩, ⟨"§ 29, stk. 1", "28", 1⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 29, stk. 3", "21", 4⟩, ⟨"§ 29, stk. 3", "22", 1⟩, ⟨"§ 29, stk. 3", "22", 2⟩, ⟨"§ 29, stk. 3", "28", 2⟩, ⟨"§ 29, stk. 3", "28", 3⟩, ⟨"§ 29, stk. 3", "28", 4⟩, ⟨"§ 29, stk. 3", "28", 5⟩, ⟨"§ 29, stk. 4", "23", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250132705
