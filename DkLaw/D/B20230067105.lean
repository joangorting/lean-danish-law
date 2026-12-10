import DkLaw.Basic

namespace DkLaw.D.B20230067105
open DkLaw

def law : Law :=
  ⟨"B20230067105", "/eli/lta/2023/671", "BEKH",
   "Bekendtgørelse om offentlig kontrol ved eksport af levende dyr og avlsmateriale til tredjelande", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 6, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 3", "6", 4⟩, ⟨"§ 6, stk. 5", "6", 3⟩, ⟨"§ 6, stk. 6", "6", 1⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 11, stk. 3", "3", 0⟩, ⟨"§ 11, stk. 3", "4", 0⟩, ⟨"§ 13, stk. 1", "6", 1⟩, ⟨"§ 13, stk. 1", "6", 3⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 1", "8", 0⟩, ⟨"§ 13, stk. 1", "10", 1⟩, ⟨"§ 13, stk. 1", "11", 1⟩, ⟨"§ 13, stk. 1", "12", 1⟩, ⟨"§ 13, stk. 1", "3", 3⟩, ⟨"§ 13, stk. 1", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230067105
