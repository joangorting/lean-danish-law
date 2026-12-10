import DkLaw.Basic

namespace DkLaw.D.B20240055605
open DkLaw

def law : Law :=
  ⟨"B20240055605", "/eli/lta/2024/556", "BEKH",
   "Bekendtgørelse om tilskud under programmet SMV:Digital", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 2", "2", 0⟩, ⟨"§ 12, stk. 1", "10", 3⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 3", "8", 0⟩, ⟨"§ 12, stk. 3", "9", 0⟩, ⟨"§ 12, stk. 5", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240055605
