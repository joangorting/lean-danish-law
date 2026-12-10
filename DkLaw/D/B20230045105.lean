import DkLaw.Basic

namespace DkLaw.D.B20230045105
open DkLaw

def law : Law :=
  ⟨"B20230045105", "/eli/lta/2023/451", "BEKH",
   "Bekendtgørelse om tilskud til frugt og grønt til uddeling på skoler i skoleåret 2023-2024", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 2, []⟩ (.node .leaf "34" ⟨"active", 1, []⟩ .leaf))) "35" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 2, []⟩ .leaf) "37" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 2", "18", 0⟩, ⟨"§ 5, stk. 2", "19", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "18", 0⟩, ⟨"§ 5, stk. 3", "19", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 2", "5", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 19, stk. 1", "7", 0⟩, ⟨"§ 20", "5", 0⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 21, stk. 1", "4", 0⟩, ⟨"§ 21, stk. 1", "3", 2⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 24, stk. 1", "23", 0⟩, ⟨"§ 25, stk. 1", "24", 0⟩, ⟨"§ 25, stk. 1", "26", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 26", "25", 0⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 29", "31", 0⟩, ⟨"§ 30", "31", 0⟩, ⟨"§ 32, stk. 1", "29", 0⟩, ⟨"§ 32, stk. 1", "30", 0⟩, ⟨"§ 33, stk. 1", "28", 0⟩, ⟨"§ 33, stk. 1", "32", 0⟩, ⟨"§ 33, stk. 2", "33", 1⟩, ⟨"§ 35, stk. 1", "27", 0⟩, ⟨"§ 36, stk. 2", "8", 0⟩, ⟨"§ 36, stk. 2", "11", 0⟩, ⟨"§ 36, stk. 2", "12", 0⟩, ⟨"§ 36, stk. 2", "27", 1⟩, ⟨"§ 36, stk. 2", "9", 0⟩, ⟨"§ 36, stk. 2", "33", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230045105
