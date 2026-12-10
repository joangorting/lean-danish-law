import DkLaw.Basic

namespace DkLaw.D.B20230166005
open DkLaw

def law : Law :=
  ⟨"B20230166005", "/eli/lta/2023/1660", "BEKH",
   "Bekendtgørelse om bovin virus diarré", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7", "5", 1⟩, ⟨"§ 7", "5", 2⟩, ⟨"§ 7", "5", 3⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 7", "6", 2⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 1", "4", 1⟩, ⟨"§ 13, stk. 1", "3", 2⟩, ⟨"§ 13, stk. 1", "4", 2⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230166005
