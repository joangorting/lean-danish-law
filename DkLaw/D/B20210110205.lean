import DkLaw.Basic

namespace DkLaw.D.B20210110205
open DkLaw

def law : Law :=
  ⟨"B20210110205", "/eli/lta/2021/1102", "BEKH",
   "Bekendtgørelse om tilskud til privat skovrejsning", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 5, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 6, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 7, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 7, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 6, stk. 6", "6", 3⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 6, stk. 6", "6", 5⟩, ⟨"§ 6, stk. 7", "6", 2⟩, ⟨"§ 6, stk. 7", "6", 3⟩, ⟨"§ 6, stk. 7", "6", 4⟩, ⟨"§ 6, stk. 7", "6", 5⟩, ⟨"§ 6, stk. 7", "6", 6⟩, ⟨"§ 8, stk. 1", "11", 0⟩, ⟨"§ 8, stk. 1", "18", 0⟩, ⟨"§ 8, stk. 1", "14", 4⟩, ⟨"§ 8, stk. 1", "3", 2⟩, ⟨"§ 8, stk. 3", "9", 0⟩, ⟨"§ 8, stk. 3", "16", 0⟩, ⟨"§ 16, stk. 1", "3", 1⟩, ⟨"§ 18, stk. 1", "12", 0⟩, ⟨"§ 18, stk. 1", "6", 0⟩, ⟨"§ 18, stk. 1", "3", 2⟩, ⟨"§ 18, stk. 1", "8", 4⟩, ⟨"§ 18, stk. 2", "5", 3⟩, ⟨"§ 18, stk. 6", "21", 0⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 21, stk. 6", "21", 3⟩, ⟨"§ 21, stk. 7", "18", 6⟩, ⟨"§ 23", "24", 0⟩, ⟨"§ 23", "7", 0⟩, ⟨"§ 24", "8", 0⟩, ⟨"§ 24", "25", 0⟩, ⟨"§ 24", "27", 0⟩, ⟨"§ 25, stk. 1", "8", 1⟩, ⟨"§ 26", "8", 1⟩, ⟨"§ 27", "8", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210110205
