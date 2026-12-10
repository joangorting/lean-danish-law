import DkLaw.Basic

namespace DkLaw.D.B20250167705
open DkLaw

def law : Law :=
  ⟨"B20250167705", "/eli/lta/2025/1677", "BEKH",
   "Bekendtgørelse om netvirksomheders reguleringsregnskaber", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 9, []⟩ .leaf)) "5" ⟨"active", 6, []⟩ (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 7, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "4", 1⟩, ⟨"§ 3, stk. 2", "4", 3⟩, ⟨"§ 3, stk. 2", "4", 4⟩, ⟨"§ 3, stk. 2", "4", 5⟩, ⟨"§ 3, stk. 2", "4", 6⟩, ⟨"§ 3, stk. 2", "4", 7⟩, ⟨"§ 3, stk. 2", "4", 8⟩, ⟨"§ 3, stk. 2", "4", 2⟩, ⟨"§ 3, stk. 2", "5", 5⟩, ⟨"§ 3, stk. 2", "6", 3⟩, ⟨"§ 3, stk. 4", "4", 3⟩, ⟨"§ 3, stk. 4", "4", 4⟩, ⟨"§ 3, stk. 4", "4", 5⟩, ⟨"§ 3, stk. 4", "4", 6⟩, ⟨"§ 3, stk. 4", "4", 7⟩, ⟨"§ 3, stk. 4", "4", 9⟩, ⟨"§ 4, stk. 1", "29", 2⟩, ⟨"§ 4, stk. 2", "21", 0⟩, ⟨"§ 4, stk. 2", "23", 0⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 1", "3", 4⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 1", "5", 5⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 1", "§ 29", "missing_para"⟩, ⟨"§ 4, stk. 2", "§ 21", "missing_para"⟩, ⟨"§ 4, stk. 2", "§ 23", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250167705
