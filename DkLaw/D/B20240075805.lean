import DkLaw.Basic

namespace DkLaw.D.B20240075805
open DkLaw

def law : Law :=
  ⟨"B20240075805", "/eli/lta/2024/758", "BEKH",
   "Bekendtgørelse om efterbetaling af folkepensionens grundbeløb og pensionstillæg ved dødsfald i 2023", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "10", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 11", "1", 0⟩, ⟨"§ 11", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240075805
