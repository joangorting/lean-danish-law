import DkLaw.Basic

namespace DkLaw.D.B20250010205
open DkLaw

def law : Law :=
  ⟨"B20250010205", "/eli/lta/2025/102", "BEKH",
   "Bekendtgørelse om Danmarks Eksport- og Investeringsfonds grønne matchfinansieringsordning", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 2", "2", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "2", 2⟩, ⟨"§ 4, stk. 4", "2", 2⟩, ⟨"§ 9", "5", 1⟩, ⟨"§ 9", "6", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 2", "§ 2, stk. 2", "stk_out_of_range"⟩, ⟨"§ 4, stk. 3", "§ 2, stk. 2", "stk_out_of_range"⟩, ⟨"§ 4, stk. 4", "§ 2, stk. 2", "stk_out_of_range"⟩, ⟨"§ 9", "§ 6, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250010205
