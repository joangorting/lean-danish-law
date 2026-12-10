import DkLaw.Basic

namespace DkLaw.D.B20240155105
open DkLaw

def law : Law :=
  ⟨"B20240155105", "/eli/lta/2024/1551", "BEKH",
   "Bekendtgørelse om fremme af god orden i folkeskolen", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 4, stk. 2", "17", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 6", "9", 0⟩, ⟨"§ 6", "10", 0⟩, ⟨"§ 6", "11", 0⟩, ⟨"§ 6", "12", 0⟩, ⟨"§ 6", "13", 0⟩, ⟨"§ 6", "14", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "6", 0⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 11", "6", 0⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 2", "6", 0⟩, ⟨"§ 15", "1", 0⟩, ⟨"§ 15", "2", 0⟩, ⟨"§ 15", "7", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240155105
