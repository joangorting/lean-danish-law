import DkLaw.Basic

namespace DkLaw.D.B20220146205
open DkLaw

def law : Law :=
  ⟨"B20220146205", "/eli/lta/2022/1462", "BEKH",
   "Bekendtgørelse om tilskud til projektmodning af anlæg til grøn bioraffinering", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 3, []⟩ (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 3", "10", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "5", 2⟩, ⟨"§ 14", "12", 0⟩, ⟨"§ 14", "13", 1⟩, ⟨"§ 16", "20", 2⟩, ⟨"§ 16", "21", 1⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 1", "7", 0⟩, ⟨"§ 18, stk. 3", "21", 2⟩, ⟨"§ 19, stk. 3", "3", 0⟩, ⟨"§ 19, stk. 3", "7", 0⟩, ⟨"§ 21, stk. 2", "9", 0⟩, ⟨"§ 21, stk. 3", "11", 0⟩, ⟨"§ 22", "21", 2⟩, ⟨"§ 24, stk. 1", "3", 0⟩, ⟨"§ 24, stk. 1", "16", 0⟩, ⟨"§ 24, stk. 1", "24", 2⟩, ⟨"§ 24, stk. 1", "25", 0⟩, ⟨"§ 24, stk. 1", "21", 2⟩, ⟨"§ 24, stk. 2", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220146205
