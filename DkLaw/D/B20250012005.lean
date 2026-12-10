import DkLaw.Basic

namespace DkLaw.D.B20250012005
open DkLaw

def law : Law :=
  ⟨"B20250012005", "/eli/lta/2025/120", "BEKH",
   "Bekendtgørelse om Den Danske Filmskole", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node (.node .leaf "23" ⟨"active", 6, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 4, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)))) "30" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node (.node .leaf "34" ⟨"active", 5, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf)) "36" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 5, []⟩ .leaf) "39" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf))) "41" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "42" ⟨"active", 7, []⟩ .leaf) "43" ⟨"active", 4, []⟩ .leaf) "44" ⟨"active", 2, []⟩ (.node (.node .leaf "45" ⟨"active", 4, []⟩ .leaf) "46" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "32", 1⟩, ⟨"§ 6, stk. 2", "32", 2⟩, ⟨"§ 10, stk. 2", "17", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 17, stk. 1", "16", 1⟩, ⟨"§ 17, stk. 1", "17", 2⟩, ⟨"§ 17, stk. 3", "9", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 2", "32", 2⟩, ⟨"§ 21, stk. 1", "22", 0⟩, ⟨"§ 23, stk. 2", "16", 1⟩, ⟨"§ 23, stk. 4", "23", 1⟩, ⟨"§ 23, stk. 5", "17", 0⟩, ⟨"§ 23, stk. 6", "23", 1⟩, ⟨"§ 23, stk. 6", "23", 2⟩, ⟨"§ 23, stk. 6", "23", 3⟩, ⟨"§ 28, stk. 4", "32", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250012005
