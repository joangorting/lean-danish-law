import DkLaw.Basic

namespace DkLaw.D.B20230068605
open DkLaw

def law : Law :=
  ⟨"B20230068605", "/eli/lta/2023/686", "BEKH",
   "Bekendtgørelse om erhvervsmæssig handel med dyr", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 6, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 5, []⟩ .leaf)) "26" ⟨"active", 3, []⟩ (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "26", 0⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "21", 0⟩, ⟨"§ 6, stk. 1", "26", 1⟩, ⟨"§ 6, stk. 1", "27", 0⟩, ⟨"§ 6, stk. 1", "26", 2⟩, ⟨"§ 6, stk. 2", "25", 0⟩, ⟨"§ 6, stk. 2", "27", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 11", "11", 0⟩, ⟨"§ 12", "14", 0⟩, ⟨"§ 12", "21", 0⟩, ⟨"§ 21", "11", 0⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 25, stk. 5", "25", 1⟩, ⟨"§ 25, stk. 5", "25", 2⟩, ⟨"§ 27, stk. 1", "3", 0⟩, ⟨"§ 27, stk. 1", "7", 0⟩, ⟨"§ 27, stk. 1", "24", 0⟩, ⟨"§ 27, stk. 1", "25", 1⟩, ⟨"§ 27, stk. 1", "25", 2⟩, ⟨"§ 27, stk. 1", "26", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230068605
