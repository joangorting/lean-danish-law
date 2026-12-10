import DkLaw.Basic

namespace DkLaw.D.B20230113105
open DkLaw

def law : Law :=
  ⟨"B20230113105", "/eli/lta/2023/1131", "BEKH",
   "Bekendtgørelse om udbud af tilladelser til programvirksomhed i den regionalt opdelte DAB-blok 3 og DAB-blok 4", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 10, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 7, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 6, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "45", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "6", 0⟩, ⟨"§ 2, stk. 3", "9", 0⟩, ⟨"§ 4, stk. 2", "11", 0⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 5, stk. 3", "8", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 2", "9", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "7", 2⟩, ⟨"§ 8, stk. 1", "7", 3⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "11", 8⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 12, stk. 1", "42", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 45", "missing_para"⟩, ⟨"§ 8, stk. 1", "§ 7, stk. 3", "stk_out_of_range"⟩, ⟨"§ 9, stk. 1", "§ 11, stk. 8", "stk_out_of_range"⟩, ⟨"§ 12, stk. 1", "§ 42", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230113105
