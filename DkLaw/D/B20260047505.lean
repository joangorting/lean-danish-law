import DkLaw.Basic

namespace DkLaw.D.B20260047505
open DkLaw

def law : Law :=
  ⟨"B20260047505", "/eli/lta/2026/475", "BEKH",
   "Bekendtgørelse om ledelse og styring af fondsmæglerselskaber m.fl.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 6, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 8, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 7, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 12, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 6", "4", 3⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "6", 3⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 2", "6", 0⟩, ⟨"§ 8, stk. 7", "13", 1⟩, ⟨"§ 8, stk. 11", "17", 0⟩, ⟨"§ 8, stk. 11", "18", 0⟩, ⟨"§ 9, stk. 3", "4", 0⟩, ⟨"§ 9, stk. 3", "13", 0⟩, ⟨"§ 11, stk. 2", "2", 0⟩, ⟨"§ 11, stk. 3", "2", 0⟩, ⟨"§ 13, stk. 2", "4", 0⟩, ⟨"§ 13, stk. 2", "6", 0⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 15, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 3", "6", 3⟩, ⟨"§ 15, stk. 4", "6", 0⟩, ⟨"§ 16, stk. 1", "6", 3⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 2", "11", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 17, stk. 1", "4", 0⟩, ⟨"§ 17, stk. 1", "6", 0⟩, ⟨"§ 17, stk. 1", "15", 0⟩, ⟨"§ 17, stk. 4", "15", 0⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 2⟩, ⟨"§ 17, stk. 4", "17", 3⟩, ⟨"§ 17, stk. 6", "15", 0⟩, ⟨"§ 18, stk. 1", "6", 0⟩, ⟨"§ 18, stk. 1", "15", 0⟩, ⟨"§ 19, stk. 2", "4", 0⟩, ⟨"§ 19, stk. 2", "13", 0⟩, ⟨"§ 20, stk. 1", "2", 0⟩, ⟨"§ 20, stk. 1", "7", 0⟩, ⟨"§ 20, stk. 1", "8", 1⟩, ⟨"§ 20, stk. 1", "8", 2⟩, ⟨"§ 20, stk. 1", "8", 3⟩, ⟨"§ 20, stk. 1", "8", 4⟩, ⟨"§ 20, stk. 1", "8", 6⟩, ⟨"§ 20, stk. 1", "8", 7⟩, ⟨"§ 20, stk. 1", "8", 8⟩, ⟨"§ 20, stk. 1", "8", 9⟩, ⟨"§ 20, stk. 1", "8", 10⟩, ⟨"§ 20, stk. 1", "8", 11⟩, ⟨"§ 20, stk. 1", "8", 12⟩, ⟨"§ 20, stk. 1", "9", 0⟩, ⟨"§ 20, stk. 1", "11", 1⟩, ⟨"§ 20, stk. 1", "11", 3⟩, ⟨"§ 20, stk. 1", "12", 0⟩, ⟨"§ 20, stk. 1", "13", 1⟩, ⟨"§ 20, stk. 1", "14", 0⟩, ⟨"§ 20, stk. 1", "18", 0⟩, ⟨"§ 20, stk. 1", "19", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260047505
