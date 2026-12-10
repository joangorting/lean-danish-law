import DkLaw.Basic

namespace DkLaw.D.B20220116305
open DkLaw

def law : Law :=
  ⟨"B20220116305", "/eli/lta/2022/1163", "BEKH",
   "Bekendtgørelse om brødhvede", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "6", 1⟩, ⟨"§ 2", "8", 0⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 3", "9", 0⟩, ⟨"§ 4, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "9", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "6", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220116305
