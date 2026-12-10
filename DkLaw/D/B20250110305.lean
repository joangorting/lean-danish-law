import DkLaw.Basic

namespace DkLaw.D.B20250110305
open DkLaw

def law : Law :=
  ⟨"B20250110305", "/eli/lta/2025/1103", "BEKH",
   "Bekendtgørelse om Familieretshusets behandling af sager om forældreskab ved surrogataftaler", "Surrogatbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "3 d", 2⟩, ⟨"§ 3, stk. 1", "10", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 1", "3 d", 3⟩, ⟨"§ 4, stk. 1", "10", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 1", "10", 0⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "2", 2⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 6, stk. 1", "30", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 9", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 3 d", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 3 d", "missing_para"⟩, ⟨"§ 6, stk. 1", "§ 30", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250110305
