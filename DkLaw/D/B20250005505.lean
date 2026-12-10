import DkLaw.Basic

namespace DkLaw.D.B20250005505
open DkLaw

def law : Law :=
  ⟨"B20250005505", "/eli/lta/2025/55", "BEKH",
   "Bekendtgørelse om syn og certificering af skibe, der anvender ballastvand, og om ballastvandplaner og -journaler", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 2", "10", 0⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 3", "4", 0⟩, ⟨"§ 7, stk. 4", "10", 0⟩, ⟨"§ 7, stk. 5", "4", 0⟩, ⟨"§ 7, stk. 5", "10", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 3", "4", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 2", "12", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250005505
