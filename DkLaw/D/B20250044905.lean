import DkLaw.Basic

namespace DkLaw.D.B20250044905
open DkLaw

def law : Law :=
  ⟨"B20250044905", "/eli/lta/2025/449", "BEKH",
   "Bekendtgørelse om register over uafhængige erklæringsudbydere og verifikatorer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "9", 0⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4", "11", 0⟩, ⟨"§ 4", "19", 0⟩, ⟨"§ 4", "20", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "11", 0⟩, ⟨"§ 5, stk. 1", "19", 0⟩, ⟨"§ 5, stk. 1", "20", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 3⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 8, stk. 2", "1", 4⟩, ⟨"§ 8, stk. 3", "1", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 9", "missing_para"⟩, ⟨"§ 4", "§ 11", "missing_para"⟩, ⟨"§ 4", "§ 19", "missing_para"⟩, ⟨"§ 4", "§ 20", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 11", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 19", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 20", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250044905
