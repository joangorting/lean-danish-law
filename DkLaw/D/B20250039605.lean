import DkLaw.Basic

namespace DkLaw.D.B20250039605
open DkLaw

def law : Law :=
  ⟨"B20250039605", "/eli/lta/2025/396", "BEKH",
   "Bekendtgørelse om adgang til låneoptag og direkte statslig garantistillelse for Danmarks Eksport- og Investeringsfond", "",
   (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2", "8", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "8", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "8", 0⟩, ⟨"§ 5, stk. 1", "10", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 8", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 8", "missing_para"⟩, ⟨"§ 4", "§ 8", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 10", "missing_para"⟩, ⟨"§ 6", "§ 8", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250039605
