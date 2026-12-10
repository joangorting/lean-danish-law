import DkLaw.Basic

namespace DkLaw.D.B20250077105
open DkLaw

def law : Law :=
  ⟨"B20250077105", "/eli/lta/2025/771", "BEKH",
   "Bekendtgørelse om opførelse af spejderhytter, skovbørnehaver mv. og byggeri til det offentlige friluftsliv og den offentlige forsyning og infrastruktur i fredskov", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "8", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 5", "2", 1⟩, ⟨"§ 3, stk. 5", "2", 2⟩, ⟨"§ 4", "2", 1⟩, ⟨"§ 5", "2", 1⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250077105
