import DkLaw.Basic

namespace DkLaw.D.B20250010005
open DkLaw

def law : Law :=
  ⟨"B20250010005", "/eli/lta/2025/100", "BEKH",
   "Bekendtgørelse om Danmarks Eksport- og Investeringsfonds matchfinansieringsordning målrettet kvindelige iværksættere", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "4", 1⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 3, stk. 2", "4", 1⟩, ⟨"§ 3, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 4", "2", 2⟩, ⟨"§ 5, stk. 1", "8", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 8, stk. 2", "6", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250010005
