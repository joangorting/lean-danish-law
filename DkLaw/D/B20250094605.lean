import DkLaw.Basic

namespace DkLaw.D.B20250094605
open DkLaw

def law : Law :=
  ⟨"B20250094605", "/eli/lta/2025/946", "BEKH",
   "Bekendtgørelse om forvaltning af vejinfrastrukturens sikkerhed", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 7", "2", 0⟩, ⟨"§ 1, stk. 7", "6", 0⟩, ⟨"§ 1, stk. 7", "8", 0⟩, ⟨"§ 1, stk. 7", "9", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 1", "5", 4⟩, ⟨"§ 6, stk. 1", "5", 5⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 12, stk. 4", "12", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250094605
