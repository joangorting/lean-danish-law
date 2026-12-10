import DkLaw.Basic

namespace DkLaw.D.B20250155905
open DkLaw

def law : Law :=
  ⟨"B20250155905", "/eli/lta/2025/1559", "BEKH",
   "Bekendtgørelse om socialtilsyn", "Socialtilsynsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 5, []⟩ .leaf) "25" ⟨"active", 4, []⟩ (.node .leaf "26" ⟨"active", 4, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "10", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 10, stk. 1", "6", 2⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 13", "18", 1⟩, ⟨"§ 15, stk. 1", "1", 0⟩, ⟨"§ 15, stk. 1", "27", 0⟩, ⟨"§ 19, stk. 1", "1", 1⟩, ⟨"§ 22", "23", 0⟩, ⟨"§ 22", "24", 0⟩, ⟨"§ 22", "26", 0⟩, ⟨"§ 22", "1", 0⟩, ⟨"§ 22", "28", 0⟩, ⟨"§ 23, stk. 2", "1", 0⟩, ⟨"§ 24, stk. 1", "29", 1⟩, ⟨"§ 24, stk. 1", "29", 2⟩, ⟨"§ 24, stk. 1", "25", 2⟩, ⟨"§ 25, stk. 1", "24", 0⟩, ⟨"§ 25, stk. 2", "24", 0⟩, ⟨"§ 26, stk. 1", "25", 2⟩, ⟨"§ 27, stk. 1", "23", 0⟩, ⟨"§ 27, stk. 1", "26", 0⟩, ⟨"§ 27, stk. 2", "1", 0⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 28", "1", 0⟩, ⟨"§ 28", "29", 2⟩, ⟨"§ 29, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250155905
