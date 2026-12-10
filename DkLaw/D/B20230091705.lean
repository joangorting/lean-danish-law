import DkLaw.Basic

namespace DkLaw.D.B20230091705
open DkLaw

def law : Law :=
  ⟨"B20230091705", "/eli/lta/2023/917", "BEKH",
   "Bekendtgørelse om anvendelse af underholdspligtforordningen", "Underholdspligtforordningsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node (.node .leaf "3" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 4⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 5", "4", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "2", 6⟩, ⟨"§ 6", "3", 2⟩, ⟨"§ 6", "4", 2⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230091705
