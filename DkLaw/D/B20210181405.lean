import DkLaw.Basic

namespace DkLaw.D.B20210181405
open DkLaw

def law : Law :=
  ⟨"B20210181405", "/eli/lta/2021/1814", "BEKH",
   "Bekendtgørelse om tilskud til rydning af tilgroede arealer og forberedelse til afgræsning 2021", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 5, []⟩ .leaf)) "15" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 9, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 7, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "15", 0⟩, ⟨"§ 4, stk. 1", "16", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 4⟩, ⟨"§ 5, stk. 6", "2", 0⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 1", "7", 3⟩, ⟨"§ 7, stk. 1", "7", 4⟩, ⟨"§ 7, stk. 1", "7", 5⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 2", "2", 0⟩, ⟨"§ 8, stk. 3", "2", 0⟩, ⟨"§ 9, stk. 1", "15", 0⟩, ⟨"§ 9, stk. 1", "17", 1⟩, ⟨"§ 9, stk. 1", "17", 2⟩, ⟨"§ 9, stk. 1", "17", 3⟩, ⟨"§ 9, stk. 1", "17", 4⟩, ⟨"§ 9, stk. 1", "17", 6⟩, ⟨"§ 9, stk. 3", "2", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "2", 0⟩, ⟨"§ 12", "10", 1⟩, ⟨"§ 12", "11", 1⟩, ⟨"§ 13, stk. 1", "2", 0⟩, ⟨"§ 13, stk. 2", "2", 0⟩, ⟨"§ 14, stk. 1", "2", 0⟩, ⟨"§ 14, stk. 2", "2", 0⟩, ⟨"§ 15, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 1", "8", 1⟩, ⟨"§ 16, stk. 2", "4", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 19", "8", 0⟩, ⟨"§ 20", "9", 0⟩, ⟨"§ 20", "21", 0⟩, ⟨"§ 20", "25", 0⟩, ⟨"§ 21", "9", 1⟩, ⟨"§ 22, stk. 1", "17", 6⟩, ⟨"§ 24", "9", 1⟩, ⟨"§ 25", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210181405
