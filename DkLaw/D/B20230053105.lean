import DkLaw.Basic

namespace DkLaw.D.B20230053105
open DkLaw

def law : Law :=
  ⟨"B20230053105", "/eli/lta/2023/531", "BEKH",
   "Bekendtgørelse om ansøgningspuljen til frivilligt socialt arbejde", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 3, []⟩ .leaf)) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node .leaf "33" ⟨"active", 3, []⟩ .leaf))) "34" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 5, []⟩ .leaf) "36" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "15", 0⟩, ⟨"§ 4, stk. 1", "15", 0⟩, ⟨"§ 4, stk. 2", "15", 0⟩, ⟨"§ 4, stk. 3", "15", 0⟩, ⟨"§ 4, stk. 4", "15", 0⟩, ⟨"§ 4, stk. 5", "15", 0⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 6, stk. 2", "15", 0⟩, ⟨"§ 7", "2", 0⟩, ⟨"§ 7", "8", 0⟩, ⟨"§ 15, stk. 2", "30", 0⟩, ⟨"§ 28, stk. 2", "25", 0⟩, ⟨"§ 31, stk. 1", "30", 0⟩, ⟨"§ 32", "29", 0⟩, ⟨"§ 32", "31", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230053105
