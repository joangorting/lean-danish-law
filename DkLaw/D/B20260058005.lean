import DkLaw.Basic

namespace DkLaw.D.B20260058005
open DkLaw

def law : Law :=
  ⟨"B20260058005", "/eli/lta/2026/580", "BEKH",
   "Bekendtgørelse om konditionalitet og social konditionalitet for 2026", "Konditionalitetsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 7, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 8, []⟩ (.node .leaf "24" ⟨"active", 5, []⟩ .leaf)) "25" ⟨"active", 4, []⟩ (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "21", 0⟩, ⟨"§ 3, stk. 3", "4", 0⟩, ⟨"§ 3, stk. 3", "21", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 1", "10", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 10", "8", 1⟩, ⟨"§ 10", "8", 2⟩, ⟨"§ 10", "8", 3⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 1", "13", 0⟩, ⟨"§ 11, stk. 2", "12", 0⟩, ⟨"§ 11, stk. 2", "13", 0⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "11", 0⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 2", "11", 0⟩, ⟨"§ 17, stk. 1", "14", 0⟩, ⟨"§ 17, stk. 1", "6", 0⟩, ⟨"§ 17, stk. 1", "18", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 1", "17", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 1", "17", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "17", 1⟩, ⟨"§ 20", "17", 1⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 21, stk. 1", "17", 1⟩, ⟨"§ 21, stk. 3", "17", 0⟩, ⟨"§ 21, stk. 3", "20", 0⟩, ⟨"§ 21, stk. 3", "17", 1⟩, ⟨"§ 22, stk. 1", "4", 0⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 23, stk. 1", "4", 0⟩, ⟨"§ 23, stk. 1", "21", 0⟩, ⟨"§ 23, stk. 2", "1", 2⟩, ⟨"§ 23, stk. 3", "1", 1⟩, ⟨"§ 23, stk. 3", "1", 2⟩, ⟨"§ 23, stk. 3", "1", 3⟩, ⟨"§ 23, stk. 3", "35", 0⟩, ⟨"§ 23, stk. 4", "1", 0⟩, ⟨"§ 23, stk. 4", "23", 1⟩, ⟨"§ 23, stk. 4", "23", 2⟩, ⟨"§ 23, stk. 5", "1", 0⟩, ⟨"§ 23, stk. 6", "23", 1⟩, ⟨"§ 23, stk. 6", "23", 2⟩, ⟨"§ 23, stk. 6", "23", 3⟩, ⟨"§ 23, stk. 6", "23", 4⟩, ⟨"§ 23, stk. 6", "23", 5⟩, ⟨"§ 23, stk. 7", "1", 0⟩, ⟨"§ 23, stk. 8", "11", 0⟩, ⟨"§ 24, stk. 2", "1", 2⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 2⟩, ⟨"§ 24, stk. 4", "1", 0⟩, ⟨"§ 24, stk. 4", "24", 1⟩, ⟨"§ 24, stk. 4", "24", 2⟩, ⟨"§ 24, stk. 5", "24", 1⟩, ⟨"§ 24, stk. 5", "24", 2⟩, ⟨"§ 24, stk. 5", "24", 3⟩, ⟨"§ 24, stk. 5", "24", 4⟩, ⟨"§ 25, stk. 4", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 23, stk. 3", "§ 35", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260058005
