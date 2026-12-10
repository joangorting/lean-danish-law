import DkLaw.Basic

namespace DkLaw.D.B20040029405
open DkLaw

def law : Law :=
  ⟨"B20040029405", "/eli/lta/2004/294", "BEKH",
   "Bekendtgørelse om skydebaners indretning, anlæggelse og anvendelse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node .leaf "25" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 9, stk. 2", "14", 0⟩, ⟨"§ 9, stk. 2", "16", 0⟩, ⟨"§ 9, stk. 4", "2", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 14, stk. 3", "3", 0⟩, ⟨"§ 14, stk. 3", "9", 0⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 22, stk. 1", "1", 0⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 22, stk. 2", "1", 0⟩, ⟨"§ 22, stk. 2", "21", 0⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 22, stk. 4", "18", 1⟩, ⟨"§ 23", "3", 0⟩, ⟨"§ 23", "9", 0⟩, ⟨"§ 24, stk. 1", "3", 1⟩, ⟨"§ 24, stk. 1", "7", 0⟩, ⟨"§ 24, stk. 1", "9", 1⟩, ⟨"§ 24, stk. 1", "9", 4⟩, ⟨"§ 24, stk. 1", "10", 0⟩, ⟨"§ 24, stk. 1", "16", 1⟩, ⟨"§ 24, stk. 1", "16", 3⟩, ⟨"§ 24, stk. 1", "18", 0⟩, ⟨"§ 24, stk. 1", "19", 0⟩, ⟨"§ 24, stk. 1", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20040029405
