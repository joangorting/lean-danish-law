import DkLaw.Basic

namespace DkLaw.D.B20230158805
open DkLaw

def law : Law :=
  ⟨"B20230158805", "/eli/lta/2023/1588", "BEKH",
   "Bekendtgørelse om tilskud til kvælstofreducerende virkemidler for planperioden 2024/2025 m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 7, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 2, []⟩ (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 2", "5", 1⟩, ⟨"§ 3", "24", 3⟩, ⟨"§ 4, stk. 2", "14", 1⟩, ⟨"§ 4, stk. 3", "15", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 2", "1", 3⟩, ⟨"§ 6, stk. 2", "1", 2⟩, ⟨"§ 7", "1", 3⟩, ⟨"§ 9, stk. 2", "1", 2⟩, ⟨"§ 9, stk. 3", "1", 2⟩, ⟨"§ 11", "5", 1⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 13", "1", 2⟩, ⟨"§ 14", "9", 2⟩, ⟨"§ 15, stk. 4", "23", 0⟩, ⟨"§ 16, stk. 1", "1", 2⟩, ⟨"§ 16, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 1", "11", 0⟩, ⟨"§ 16, stk. 2", "15", 5⟩, ⟨"§ 19", "3", 0⟩, ⟨"§ 21, stk. 1", "10", 0⟩, ⟨"§ 21, stk. 1", "14", 0⟩, ⟨"§ 21, stk. 2", "15", 0⟩, ⟨"§ 21, stk. 2", "18", 0⟩, ⟨"§ 24, stk. 1", "9", 1⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 2⟩, ⟨"§ 25", "8", 2⟩, ⟨"§ 25", "23", 0⟩, ⟨"§ 25", "24", 0⟩, ⟨"§ 26, stk. 2", "9", 2⟩, ⟨"§ 26, stk. 2", "9", 3⟩, ⟨"§ 26, stk. 2", "15", 5⟩, ⟨"§ 26, stk. 2", "16", 2⟩, ⟨"§ 26, stk. 2", "17", 0⟩, ⟨"§ 27, stk. 1", "28", 1⟩, ⟨"§ 27, stk. 2", "28", 2⟩, ⟨"§ 28, stk. 2", "28", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230158805
