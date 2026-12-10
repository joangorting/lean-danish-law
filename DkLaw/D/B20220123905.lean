import DkLaw.Basic

namespace DkLaw.D.B20220123905
open DkLaw

def law : Law :=
  ⟨"B20220123905", "/eli/lta/2022/1239", "BEKH",
   "Bekendtgørelse om tilskud til rydning af tilgroede arealer og forberedelse til afgræsning 2022", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 10, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 9, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 6, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "14", 0⟩, ⟨"§ 4, stk. 1", "15", 0⟩, ⟨"§ 4, stk. 1", "16", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 4⟩, ⟨"§ 5, stk. 3", "5", 5⟩, ⟨"§ 5, stk. 3", "5", 6⟩, ⟨"§ 5, stk. 7", "2", 0⟩, ⟨"§ 5, stk. 8", "2", 0⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 1", "6", 4⟩, ⟨"§ 6, stk. 1", "6", 5⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 3", "2", 0⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 8, stk. 1", "14", 0⟩, ⟨"§ 8, stk. 1", "16", 1⟩, ⟨"§ 8, stk. 1", "16", 2⟩, ⟨"§ 8, stk. 1", "16", 3⟩, ⟨"§ 8, stk. 1", "16", 4⟩, ⟨"§ 8, stk. 1", "16", 6⟩, ⟨"§ 8, stk. 3", "2", 0⟩, ⟨"§ 8, stk. 4", "2", 0⟩, ⟨"§ 9, stk. 2", "2", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "2", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "7", 4⟩, ⟨"§ 12, stk. 2", "2", 0⟩, ⟨"§ 13, stk. 1", "2", 0⟩, ⟨"§ 13, stk. 2", "2", 0⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 15, stk. 1", "7", 1⟩, ⟨"§ 15, stk. 2", "4", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "2", 0⟩, ⟨"§ 18", "7", 0⟩, ⟨"§ 19", "8", 0⟩, ⟨"§ 19", "9", 0⟩, ⟨"§ 19", "20", 0⟩, ⟨"§ 19", "24", 0⟩, ⟨"§ 20", "8", 1⟩, ⟨"§ 21, stk. 1", "8", 1⟩, ⟨"§ 21, stk. 1", "16", 6⟩, ⟨"§ 23", "8", 1⟩, ⟨"§ 24", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220123905
