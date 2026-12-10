import DkLaw.Basic

namespace DkLaw.D.B20250148705
open DkLaw

def law : Law :=
  ⟨"B20250148705", "/eli/lta/2025/1487", "BEKH",
   "Bekendtgørelse om offentliggørelse af en række redegørelser efter årsregnskabsloven (redegørelsesbekendtgørelsen)", "Redegørelsesbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "77 a", 0⟩, ⟨"§ 1, stk. 1", "77 b", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 4", "1", 1⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 5", "2", 1⟩, ⟨"§ 5", "2", 2⟩, ⟨"§ 5", "2", 3⟩, ⟨"§ 5", "2", 4⟩, ⟨"§ 6", "2", 1⟩, ⟨"§ 6", "2", 2⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 7", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 77 a", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 77 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250148705
