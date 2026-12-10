import DkLaw.Basic

namespace DkLaw.D.B20070073205
open DkLaw

def law : Law :=
  ⟨"B20070073205", "/eli/lta/2007/732", "BEKH",
   "Bekendtgørelse om tilskud til jordbrugere på visse småøer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 2", "1", 0⟩, ⟨"§ 8, stk. 2", "10", 0⟩, ⟨"§ 8, stk. 3", "1", 0⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 2", "14", 0⟩, ⟨"§ 14", "8", 1⟩, ⟨"§ 14", "8", 2⟩, ⟨"§ 14", "8", 3⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 15, stk. 1", "8", 2⟩, ⟨"§ 15, stk. 1", "8", 3⟩, ⟨"§ 15, stk. 2", "8", 3⟩, ⟨"§ 17, stk. 3", "17", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070073205
