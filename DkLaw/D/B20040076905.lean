import DkLaw.Basic

namespace DkLaw.D.B20040076905
open DkLaw

def law : Law :=
  ⟨"B20040076905", "/eli/lta/2004/769", "BEKH",
   "Bekendtgørelse om fredningsbælter og om ophævelse af lov om saltvandsfiskeri", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 6", "4", 1⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 2", "4", 1⟩, ⟨"§ 8, stk. 3", "5", 1⟩, ⟨"§ 9, stk. 1", "2", 1⟩, ⟨"§ 9, stk. 1", "2", 2⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 9, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20040076905
