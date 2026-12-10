import DkLaw.Basic

namespace DkLaw.D.B20240113205
open DkLaw

def law : Law :=
  ⟨"B20240113205", "/eli/lta/2024/1132", "BEKH",
   "Bekendtgørelse om tilskud til etablering af anlæg til grøn bioraffinering", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 5, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "19", 1⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 1", "16", 0⟩, ⟨"§ 19, stk. 2", "9", 0⟩, ⟨"§ 19, stk. 3", "15", 1⟩, ⟨"§ 19, stk. 3", "15", 2⟩, ⟨"§ 19, stk. 3", "15", 3⟩, ⟨"§ 19, stk. 3", "15", 4⟩, ⟨"§ 19, stk. 3", "11", 1⟩, ⟨"§ 19, stk. 5", "19", 3⟩, ⟨"§ 20", "19", 2⟩, ⟨"§ 21, stk. 1", "14", 1⟩, ⟨"§ 21, stk. 1", "21", 2⟩, ⟨"§ 21, stk. 1", "21", 4⟩, ⟨"§ 21, stk. 1", "22", 0⟩, ⟨"§ 21, stk. 1", "19", 2⟩, ⟨"§ 21, stk. 2", "14", 0⟩, ⟨"§ 21, stk. 4", "14", 1⟩, ⟨"§ 22", "15", 0⟩, ⟨"§ 23, stk. 2", "16", 0⟩, ⟨"§ 23, stk. 2", "17", 0⟩, ⟨"§ 23, stk. 3", "5", 2⟩, ⟨"§ 23, stk. 3", "19", 3⟩, ⟨"§ 26, stk. 4", "14", 0⟩, ⟨"§ 26, stk. 4", "15", 0⟩, ⟨"§ 26, stk. 4", "21", 0⟩, ⟨"§ 26, stk. 4", "22", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240113205
