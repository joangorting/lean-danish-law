import DkLaw.Basic

namespace DkLaw.D.B20230115205
open DkLaw

def law : Law :=
  ⟨"B20230115205", "/eli/lta/2023/1152", "BEKH",
   "Bekendtgørelse om tilskud til rydning af tilgroede arealer og forberedelse til afgræsning 2023", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 6, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "16" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 6, []⟩ (.node .leaf "19" ⟨"active", 7, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 7, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 3, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 7, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 4⟩, ⟨"§ 3, stk. 3", "3", 5⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 4⟩, ⟨"§ 5, stk. 3", "5", 5⟩, ⟨"§ 7, stk. 4", "3", 3⟩, ⟨"§ 9, stk. 3", "5", 3⟩, ⟨"§ 10, stk. 1", "12", 2⟩, ⟨"§ 11", "1", 1⟩, ⟨"§ 12, stk. 1", "1", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 15, stk. 2", "1", 2⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "1", 2⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 1", "6", 0⟩, ⟨"§ 16, stk. 1", "11", 0⟩, ⟨"§ 16, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 6", "1", 2⟩, ⟨"§ 17, stk. 1", "1", 2⟩, ⟨"§ 17, stk. 3", "28", 2⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 4", "1", 2⟩, ⟨"§ 22", "11", 0⟩, ⟨"§ 22", "12", 0⟩, ⟨"§ 23", "13", 0⟩, ⟨"§ 23", "14", 1⟩, ⟨"§ 23", "15", 1⟩, ⟨"§ 24, stk. 1", "13", 1⟩, ⟨"§ 24, stk. 1", "14", 1⟩, ⟨"§ 26", "13", 1⟩, ⟨"§ 26", "14", 1⟩, ⟨"§ 27", "15", 1⟩, ⟨"§ 28, stk. 2", "3", 0⟩, ⟨"§ 28, stk. 2", "5", 0⟩, ⟨"§ 28, stk. 2", "16", 0⟩, ⟨"§ 28, stk. 2", "17", 0⟩, ⟨"§ 28, stk. 2", "18", 0⟩, ⟨"§ 28, stk. 2", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230115205
