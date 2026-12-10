import DkLaw.Basic

namespace DkLaw.D.B20240026505
open DkLaw

def law : Law :=
  ⟨"B20240026505", "/eli/lta/2024/265", "BEKH",
   "Bekendtgørelse om tilskud til privat skovrejsning 2024 og 2025", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 5, []⟩ (.node .leaf "21" ⟨"active", 4, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 6, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)))) "27" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 7, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf)) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 2, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 7, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 3", "12", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 4", "10", 2⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 7", "7", 2⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 3", "6", 4⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 12, stk. 1", "24", 4⟩, ⟨"§ 15, stk. 1", "5", 1⟩, ⟨"§ 15, stk. 1", "4", 2⟩, ⟨"§ 15, stk. 4", "16", 0⟩, ⟨"§ 15, stk. 4", "22", 0⟩, ⟨"§ 15, stk. 4", "23", 0⟩, ⟨"§ 19, stk. 5", "19", 1⟩, ⟨"§ 22", "4", 1⟩, ⟨"§ 22", "5", 1⟩, ⟨"§ 25, stk. 1", "25", 0⟩, ⟨"§ 25, stk. 1", "8", 0⟩, ⟨"§ 25, stk. 1", "12", 0⟩, ⟨"§ 25, stk. 1", "14", 0⟩, ⟨"§ 25, stk. 1", "4", 2⟩, ⟨"§ 25, stk. 2", "15", 5⟩, ⟨"§ 25, stk. 3", "6", 3⟩, ⟨"§ 25, stk. 3", "6", 4⟩, ⟨"§ 27, stk. 1", "4", 0⟩, ⟨"§ 27, stk. 1", "5", 0⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 28, stk. 2", "12", 1⟩, ⟨"§ 28, stk. 2", "14", 0⟩, ⟨"§ 28, stk. 2", "15", 1⟩, ⟨"§ 28, stk. 2", "24", 1⟩, ⟨"§ 28, stk. 2", "24", 2⟩, ⟨"§ 28, stk. 2", "24", 3⟩, ⟨"§ 28, stk. 3", "28", 2⟩, ⟨"§ 28, stk. 4", "10", 2⟩, ⟨"§ 28, stk. 6", "28", 2⟩, ⟨"§ 30, stk. 1", "12", 0⟩, ⟨"§ 30, stk. 1", "14", 0⟩, ⟨"§ 32", "15", 1⟩, ⟨"§ 32", "16", 0⟩, ⟨"§ 32", "22", 0⟩, ⟨"§ 32", "23", 1⟩, ⟨"§ 33, stk. 1", "15", 1⟩, ⟨"§ 34, stk. 1", "24", 0⟩, ⟨"§ 35", "23", 1⟩, ⟨"§ 36, stk. 2", "6", 0⟩, ⟨"§ 36, stk. 2", "25", 0⟩, ⟨"§ 36, stk. 2", "26", 0⟩, ⟨"§ 36, stk. 2", "27", 0⟩, ⟨"§ 36, stk. 2", "28", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240026505
