import DkLaw.Basic

namespace DkLaw.D.B20190145505
open DkLaw

def law : Law :=
  ⟨"B20190145505", "/eli/lta/2019/1455", "BEKH",
   "Bekendtgørelse om ornesæd", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 5, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 5, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 2, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf)) "29" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "30" ⟨"active", 3, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf))) "32" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 17, stk. 1", "18", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 1", "16", 0⟩, ⟨"§ 19, stk. 2", "23", 0⟩, ⟨"§ 19, stk. 2", "24", 0⟩, ⟨"§ 20, stk. 3", "19", 1⟩, ⟨"§ 20, stk. 3", "19", 2⟩, ⟨"§ 20, stk. 4", "19", 1⟩, ⟨"§ 20, stk. 5", "19", 1⟩, ⟨"§ 21, stk. 2", "19", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 22, stk. 1", "16", 0⟩, ⟨"§ 23", "25", 0⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 24, stk. 4", "24", 1⟩, ⟨"§ 25", "23", 0⟩, ⟨"§ 25", "24", 0⟩, ⟨"§ 27, stk. 2", "23", 0⟩, ⟨"§ 27, stk. 2", "24", 0⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 29", "16", 0⟩, ⟨"§ 30, stk. 3", "30", 2⟩, ⟨"§ 32, stk. 1", "6", 0⟩, ⟨"§ 32, stk. 1", "20", 0⟩, ⟨"§ 32, stk. 1", "22", 0⟩, ⟨"§ 32, stk. 1", "26", 0⟩, ⟨"§ 32, stk. 1", "29", 0⟩, ⟨"§ 32, stk. 1", "30", 0⟩, ⟨"§ 32, stk. 1", "5", 2⟩, ⟨"§ 32, stk. 1", "19", 3⟩, ⟨"§ 32, stk. 1", "25", 0⟩, ⟨"§ 32, stk. 1", "21", 0⟩, ⟨"§ 32, stk. 1", "27", 0⟩, ⟨"§ 32, stk. 1", "28", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190145505
